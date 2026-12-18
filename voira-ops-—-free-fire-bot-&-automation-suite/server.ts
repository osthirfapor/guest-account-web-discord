import 'dotenv/config';
import express, { Request, Response } from 'express';
import path from 'path';
import fs from 'fs';
import {
  CHARACTER_NAMES,
  LIKE_SERVERS,
  MATCH_MODE_PRESETS,
  MatchModeKey,
  SKILL_NAMES,
} from './server/constants.ts';
import {
  checkDirtyWords,
  chooseAccountAvatar,
  claimAllAccountRewards,
  fetchPlayerInfo,
  getAccountFriends,
  getAccountInbox,
  getAccountProfiles,
  getAccountSummary,
  loginAccount,
  modifyNickname,
  sendLikeRequest,
  selectAccountLoadout,
  updateBio,
} from './server/ffClient.ts';
import { engine } from './server/ffTcpUdpBot.ts';
import { githubSync } from './server/githubSync.ts';
import { guildManager } from './server/guildBot.ts';
import { saveProtocolConfig } from './server/protocolConfig.ts';
import {
  addOrUpdateAccount,
  appendLog,
  clearLogs,
  initStore,
  loadAccounts,
  maskSecret,
  nextVoiraNickname,
  readLogs,
  removeAccount,
} from './server/store.ts';

initStore();

const app = express();
app.use(express.json({ limit: '1mb' }));

function isNumericUid(val: unknown): boolean {
  return typeof val === 'string' || typeof val === 'number'
    ? /^\d{4,20}$/.test(String(val).trim())
    : false;
}

function resolveSessionCreds(body: {
  uid?: string;
  password?: string;
}): { uid: string; password: string } | null {
  const uid = String(body.uid || '').trim();
  const pw = String(body.password || '').trim();
  if (uid && pw) return { uid, password: pw };
  const accounts = loadAccounts();
  if (uid) {
    const match = accounts.find((a) => String(a.uid) === uid);
    if (match) return { uid: match.uid, password: match.password };
  }
  const st = engine.getState();
  if (st.ff_uid) {
    const match = accounts.find((a) => String(a.uid) === st.ff_uid);
    if (match) return { uid: match.uid, password: match.password };
  }
  const latest = accounts[accounts.length - 1];
  return latest ? { uid: latest.uid, password: latest.password } : null;
}

// ── State & SSE Stream ────────────────────────────────────────────────────────

app.get('/api/health', (_req: Request, res: Response) => {
  res.json({ ok: true, time: new Date().toISOString() });
});

app.get('/api/state', (_req: Request, res: Response) => {
  const accounts = loadAccounts();
  res.json({
    state: engine.getState(),
    vault: {
      totalAccounts: accounts.length,
      nextSerialName: nextVoiraNickname(accounts),
    },
    catalog: {
      characters: CHARACTER_NAMES,
      skills: SKILL_NAMES,
      servers: LIKE_SERVERS,
      modes: MATCH_MODE_PRESETS,
    },
  });
});

app.get('/api/stream', (req: Request, res: Response) => {
  res.setHeader('Content-Type', 'text/event-stream');
  res.setHeader('Cache-Control', 'no-cache');
  res.setHeader('Connection', 'keep-alive');
  res.flushHeaders();

  const sendEvent = (event: string, data: unknown) => {
    res.write(`event: ${event}\ndata: ${JSON.stringify(data)}\n\n`);
  };

  sendEvent('state', engine.getState());
  sendEvent('guild', guildManager.getSnapshot());
  sendEvent('sync', githubSync.getState());
  sendEvent('logs', readLogs(120));

  const onState = (s: unknown) => sendEvent('state', s);
  const onGuild = (g: unknown) => sendEvent('guild', g);
  const onSync = (sy: unknown) => sendEvent('sync', sy);
  const onLog = (line: string) => sendEvent('log', { line });

  engine.on('state', onState);
  engine.on('log', onLog);
  guildManager.on('guild', onGuild);
  guildManager.on('log', onLog);
  githubSync.on('sync', onSync);
  githubSync.on('log', onLog);

  const keepalive = setInterval(() => {
    res.write(': ping\n\n');
  }, 15000);

  req.on('close', () => {
    clearInterval(keepalive);
    engine.off('state', onState);
    engine.off('log', onLog);
    guildManager.off('guild', onGuild);
    guildManager.off('log', onLog);
    githubSync.off('sync', onSync);
    githubSync.off('log', onLog);
  });
});

// ── Bot & Squad Control ───────────────────────────────────────────────────────

app.post('/api/bot/start', async (req: Request, res: Response) => {
  try {
    const fresh = Boolean(req.body?.fresh);
    const result = await engine.startBot(fresh);
    res.json(result);
  } catch (err) {
    res.status(500).json({
      ok: false,
      message: err instanceof Error ? err.message : String(err),
    });
  }
});

app.post('/api/bot/stop', (_req: Request, res: Response) => {
  res.json(engine.stopBot());
});

app.post('/api/bot/new-team', (_req: Request, res: Response) => {
  res.json(engine.newTeamCode());
});

app.post('/api/bot/start-match', (_req: Request, res: Response) => {
  res.json(engine.startMatch());
});

app.post('/api/bot/cancel-match', (_req: Request, res: Response) => {
  res.json(engine.cancelMatch());
});

app.post('/api/bot/settings', (req: Request, res: Response) => {
  const { mode, auto_start, damage_escape } = req.body || {};
  if (mode !== undefined && !(String(mode) in MATCH_MODE_PRESETS)) {
    res.status(400).json({ ok: false, message: 'Invalid match mode.' });
    return;
  }
  const updated = engine.updateSettings({
    mode: mode as MatchModeKey | undefined,
    auto_start: typeof auto_start === 'boolean' ? auto_start : undefined,
    damage_escape: typeof damage_escape === 'boolean' ? damage_escape : undefined,
  });
  res.json({ ok: true, state: updated });
});

app.post('/api/bot/credentials', (req: Request, res: Response) => {
  const uid = String(req.body?.uid || '').trim();
  const password = String(req.body?.password || '').trim();
  const nickname = String(req.body?.nickname || '').trim();
  if (!isNumericUid(uid)) {
    res.status(400).json({ ok: false, message: 'Valid numeric Guest UID is required.' });
    return;
  }
  const accounts = loadAccounts();
  const found = accounts.find((a) => String(a.uid) === uid);
  const resolvedPw = password || found?.password || '';
  if (!resolvedPw) {
    res.status(400).json({ ok: false, message: 'Guest password is required.' });
    return;
  }
  const state = engine.setCredentials(uid, resolvedPw, nickname || found?.nickname || '');
  res.json({ ok: true, state });
});

// ── Guest Account Vault & Generator ───────────────────────────────────────────

app.get('/api/accounts', (_req: Request, res: Response) => {
  const accounts = loadAccounts();
  res.json({
    total: accounts.length,
    nextSerialName: nextVoiraNickname(accounts),
    accounts: accounts.map((a) => ({
      uid: a.uid,
      password_masked: maskSecret(a.password),
      account_id: a.account_id,
      nickname: a.nickname,
      region: a.region,
      server_url: a.server_url,
      created_at_utc: a.created_at_utc,
      bio: a.bio || '',
      bio_updated: Boolean(a.bio_updated),
    })),
  });
});

app.get('/api/accounts/export', (req: Request, res: Response) => {
  const format = String(req.query.format || 'txt').toLowerCase();
  const accounts = loadAccounts();
  if (format === 'json') {
    res.setHeader('Content-Disposition', 'attachment; filename="accounts.json"');
    res.setHeader('Content-Type', 'application/json; charset=utf-8');
    res.send(JSON.stringify(accounts, null, 2));
    return;
  }
  const txt = accounts.map((a) => `${a.uid}:${a.password}`).join('\n') + '\n';
  res.setHeader('Content-Disposition', 'attachment; filename="account_bd.txt"');
  res.setHeader('Content-Type', 'text/plain; charset=utf-8');
  res.send(txt);
});

app.post('/api/accounts/create', (req: Request, res: Response) => {
  const count = Number(req.body?.count ?? 1);
  if (!Number.isFinite(count) || count < 0 || count > 20) {
    res.status(400).json({ ok: false, message: 'Count must be 0 (infinite) or 1–20.' });
    return;
  }
  const result = engine.startGuestCreation({
    count,
    customNick: String(req.body?.nickname || '').trim(),
    customBio: String(req.body?.bio || '').trim(),
  });
  res.json(result);
});

app.post('/api/accounts/stop-create', (_req: Request, res: Response) => {
  res.json(engine.stopGuestCreation());
});

app.post('/api/accounts/import', (req: Request, res: Response) => {
  const raw = String(req.body?.raw || '').trim();
  if (!raw) {
    res.status(400).json({ ok: false, message: 'Provide UID:PASSWORD lines to import.' });
    return;
  }
  let added = 0;
  for (const line of raw.split(/\r?\n/)) {
    const trimmed = line.trim();
    if (!trimmed || trimmed.startsWith('#') || !trimmed.includes(':')) continue;
    const [u, p] = trimmed.split(':', 2);
    if (isNumericUid(u) && p.trim()) {
      addOrUpdateAccount({
        uid: u.trim(),
        password: p.trim(),
        account_id: 0,
        nickname: `Imported_${u.trim().slice(-4)}`,
        region: 'BD',
        server_url: 'https://clientbp.ppmainecoonghj.com',
        created_at_utc:
          new Date().toISOString().replace('T', ' ').slice(0, 19) + ' UTC',
      });
      added++;
    }
  }
  appendLog(`[VAULT] Imported ${added} guest credential(s).`);
  res.json({ ok: true, added });
});

app.delete('/api/accounts/:uid', (req: Request, res: Response) => {
  const uid = String(req.params.uid || '').trim();
  if (!isNumericUid(uid)) {
    res.status(400).json({ ok: false, message: 'Invalid UID.' });
    return;
  }
  const remaining = removeAccount(uid);
  appendLog(`[VAULT] Removed guest UID ${uid} (${remaining.length} remaining).`);
  res.json({ ok: true, total: remaining.length });
});

// ── Nickname & Bio Tools ──────────────────────────────────────────────────────

app.post('/api/tools/check-nick', async (req: Request, res: Response) => {
  try {
    const name = String(req.body?.name || '').trim();
    if (!name) {
      res.status(400).json({ ok: false, message: 'Nickname is required.' });
      return;
    }
    const creds = resolveSessionCreds(req.body || {});
    if (!creds) {
      res.status(400).json({ ok: false, message: 'No guest credentials available.' });
      return;
    }
    const sess = await loginAccount(creds.uid, creds.password);
    const result = await checkDirtyWords(sess, name);
    res.json({ ok: true, clean: result.ok, status: result.status, name });
  } catch (err) {
    res.status(500).json({
      ok: false,
      message: err instanceof Error ? err.message : String(err),
    });
  }
});

app.post('/api/tools/rename', async (req: Request, res: Response) => {
  try {
    const newName = String(req.body?.newName || '').trim();
    if (!newName) {
      res.status(400).json({ ok: false, message: 'New nickname is required.' });
      return;
    }
    const creds = resolveSessionCreds(req.body || {});
    if (!creds) {
      res.status(400).json({ ok: false, message: 'No guest credentials available.' });
      return;
    }
    const sess = await loginAccount(creds.uid, creds.password);
    const dirty = await checkDirtyWords(sess, newName);
    const result = await modifyNickname(sess, newName);
    if (result.ok) {
      const accounts = loadAccounts();
      const found = accounts.find((a) => a.uid === creds.uid);
      if (found) {
        addOrUpdateAccount({ ...found, nickname: newName });
      }
      appendLog(`[NICK] Renamed UID ${creds.uid} -> ${newName}`);
    }
    res.json({
      ok: result.ok,
      cleanCheck: dirty.ok,
      status: result.status,
      detail: result.detail,
      newName,
    });
  } catch (err) {
    res.status(500).json({
      ok: false,
      message: err instanceof Error ? err.message : String(err),
    });
  }
});

app.post('/api/tools/update-bio', async (req: Request, res: Response) => {
  try {
    const bio = String(req.body?.bio || '').trim();
    if (!bio) {
      res.status(400).json({ ok: false, message: 'Bio text is required.' });
      return;
    }
    const creds = resolveSessionCreds(req.body || {});
    if (!creds) {
      res.status(400).json({ ok: false, message: 'No guest credentials available.' });
      return;
    }
    const sess = await loginAccount(creds.uid, creds.password);
    const result = await updateBio(sess, bio);
    const accounts = loadAccounts();
    const found = accounts.find((a) => a.uid === creds.uid);
    if (found) {
      addOrUpdateAccount({ ...found, bio, bio_updated: true });
    }
    appendLog(`[BIO] Updated bio on UID ${creds.uid}: ${bio}`);
    res.json({ ...result, ok: true, status: 200 });
  } catch (err) {
    res.status(500).json({
      ok: false,
      message: err instanceof Error ? err.message : String(err),
    });
  }
});

// ── Player Lookup & Account Manager ───────────────────────────────────────────

app.post('/api/player/info', async (req: Request, res: Response) => {
  try {
    const targetUid = String(req.body?.targetUid || '').trim();
    if (!isNumericUid(targetUid)) {
      res.status(400).json({ ok: false, message: 'Valid numeric Target Player UID required.' });
      return;
    }
    const creds = resolveSessionCreds(req.body || {});
    if (!creds) {
      res.status(400).json({ ok: false, message: 'No guest session account available.' });
      return;
    }
    const sess = await loginAccount(creds.uid, creds.password);
    const info = await fetchPlayerInfo(sess, Number(targetUid));
    res.json(info);
  } catch (err) {
    res.status(500).json({
      ok: false,
      error: err instanceof Error ? err.message : String(err),
    });
  }
});

app.post('/api/manager/inspect', async (req: Request, res: Response) => {
  try {
    const creds = resolveSessionCreds(req.body || {});
    if (!creds) {
      res.status(400).json({ ok: false, message: 'Select a Vault account or enter UID + Password.' });
      return;
    }
    const sess = await loginAccount(creds.uid, creds.password);
    const [summary, inbox, friends, profilesInfo] = await Promise.all([
      getAccountSummary(sess),
      getAccountInbox(sess).catch(() => []),
      getAccountFriends(sess).catch(() => ({
        friends: [],
        friend_requests_bytes: 0,
        visitors_bytes: 0,
      })),
      getAccountProfiles(sess).catch(() => ({
        profiles: [],
        proficiency_char_ids: [],
      })),
    ]);
    res.json({
      ok: true,
      session: {
        uid: sess.uid,
        account_id: sess.accountId,
        region: sess.region,
        server_url: sess.serverUrl,
      },
      summary,
      inbox,
      friends,
      profiles: profilesInfo.profiles,
      proficiency_char_ids: profilesInfo.proficiency_char_ids,
    });
  } catch (err) {
    res.status(500).json({
      ok: false,
      message: err instanceof Error ? err.message : String(err),
    });
  }
});

app.post('/api/manager/avatar', async (req: Request, res: Response) => {
  try {
    const avatarId = Number(req.body?.avatarId);
    if (!Number.isFinite(avatarId) || avatarId <= 0) {
      res.status(400).json({ ok: false, message: 'Numeric Avatar / HeadPic ID required.' });
      return;
    }
    const creds = resolveSessionCreds(req.body || {});
    if (!creds) {
      res.status(400).json({ ok: false, message: 'No account credentials provided.' });
      return;
    }
    const sess = await loginAccount(creds.uid, creds.password);
    const result = await chooseAccountAvatar(sess, avatarId);
    appendLog(`[MGR] Set Avatar ${avatarId} on UID ${creds.uid} (ok=${result.ok})`);
    res.json(result);
  } catch (err) {
    res.status(500).json({
      ok: false,
      message: err instanceof Error ? err.message : String(err),
    });
  }
});

app.post('/api/manager/loadout', async (req: Request, res: Response) => {
  try {
    const charId = Number(req.body?.charId);
    if (!Number.isFinite(charId) || charId <= 0) {
      res.status(400).json({ ok: false, message: 'Valid Character ID required.' });
      return;
    }
    const skills = Array.isArray(req.body?.skills)
      ? req.body.skills.map((s: unknown) => Number(s)).filter((n: number) => n > 0)
      : undefined;
    const creds = resolveSessionCreds(req.body || {});
    if (!creds) {
      res.status(400).json({ ok: false, message: 'No account credentials provided.' });
      return;
    }
    const sess = await loginAccount(creds.uid, creds.password);
    const result = await selectAccountLoadout(
      sess,
      charId,
      skills,
      String(req.body?.presetName || 'PRESET 1'),
      Number(req.body?.presetSlot || 1)
    );
    appendLog(
      `[MGR] SelectPresetLoadout char=${charId} on UID ${creds.uid} (ok=${result.ok})`
    );
    res.json(result);
  } catch (err) {
    res.status(500).json({
      ok: false,
      message: err instanceof Error ? err.message : String(err),
    });
  }
});

app.post('/api/manager/claim-all', async (req: Request, res: Response) => {
  try {
    const creds = resolveSessionCreds(req.body || {});
    if (!creds) {
      res.status(400).json({ ok: false, message: 'No account credentials provided.' });
      return;
    }
    const sess = await loginAccount(creds.uid, creds.password);
    const charId = req.body?.charId ? Number(req.body.charId) : undefined;
    const results = await claimAllAccountRewards(sess, charId);
    appendLog(`[MGR] Claimed Sign-in / Spark / Proficiency awards on UID ${creds.uid}`);
    res.json({ ok: true, results });
  } catch (err) {
    res.status(500).json({
      ok: false,
      message: err instanceof Error ? err.message : String(err),
    });
  }
});

// ── Likes, Visits & Streamer Spam ─────────────────────────────────────────────

app.post('/api/like/send', async (req: Request, res: Response) => {
  try {
    const targetUid = String(req.body?.targetUid || '').trim();
    const server = String(req.body?.server || 'BD').trim().toUpperCase();
    if (!isNumericUid(targetUid)) {
      res.status(400).json({ ok: false, error: 'Valid numeric Target Player UID required.' });
      return;
    }
    const accounts = loadAccounts();
    appendLog(`[LIKE] Sending Likes -> UID ${targetUid} (${server}) using ${accounts.length} vault accounts...`);
    const result = await sendLikeRequest(accounts, Number(targetUid), server);
    appendLog(
      `[LIKE] Result for ${result.playerNickname} (${targetUid}): ${result.likesBefore} -> ${result.likesAfter} (+${result.likesGiven})`
    );
    res.json({
      ...result,
      targetUid: result.uid,
      playerRegion: result.server,
      accountsTried: result.accountsUsed,
      status: 200,
    });
  } catch (err) {
    res.status(500).json({
      ok: false,
      error: err instanceof Error ? err.message : String(err),
    });
  }
});

app.post('/api/visit/send', (req: Request, res: Response) => {
  const targetUid = String(req.body?.targetUid || '').trim();
  if (!isNumericUid(targetUid)) {
    res.status(400).json({ ok: false, message: 'Valid numeric Target Player UID required.' });
    return;
  }
  const multiplier = Number(req.body?.multiplier ?? 100);
  const concurrency = Number(req.body?.concurrency ?? 40);
  const result = engine.startVisitBurst({
    targetUid: Number(targetUid),
    multiplier,
    concurrency,
  });
  res.json(result);
});

app.post('/api/visit/stop', (_req: Request, res: Response) => {
  res.json(engine.stopVisitBurst());
});

app.post('/api/streamer-spam/start', (req: Request, res: Response) => {
  const targetUid = String(req.body?.targetUid || '').trim();
  if (!isNumericUid(targetUid)) {
    res.status(400).json({ ok: false, message: 'Valid numeric Target Player UID required.' });
    return;
  }
  const threads = Number(req.body?.threads ?? 8);
  res.json(engine.startStreamerSpam({ targetUid, threads }));
});

app.post('/api/streamer-spam/stop', (_req: Request, res: Response) => {
  res.json(engine.stopStreamerSpam());
});

// ── Guild Bot & Glory Squads ──────────────────────────────────────────────────

app.get('/api/guild/state', (_req: Request, res: Response) => {
  res.json(guildManager.getSnapshot());
});

app.get('/api/guild/clan', async (req: Request, res: Response) => {
  try {
    const clanId = String(req.query.clan_id || '').trim();
    const region = String(req.query.region || 'BD').trim().toUpperCase();
    const info = await guildManager.lookupClan(clanId, region, false);
    res.json(info);
  } catch (err) {
    res.status(400).json({
      ok: false,
      error: err instanceof Error ? err.message : String(err),
    });
  }
});

app.post('/api/guild/clan/reset-baseline', async (req: Request, res: Response) => {
  try {
    const clanId = String(req.body?.clan_id || '').trim();
    const region = String(req.body?.region || 'BD').trim().toUpperCase();
    const info = await guildManager.lookupClan(clanId, region, true);
    res.json(info);
  } catch (err) {
    res.status(400).json({
      ok: false,
      error: err instanceof Error ? err.message : String(err),
    });
  }
});

app.post('/api/guild/launch', async (req: Request, res: Response) => {
  try {
    const clanId = String(req.body?.clan_id || '').trim();
    const region = String(req.body?.region || 'BD').trim().toUpperCase();
    const count = Number(req.body?.count ?? 4);
    const source = req.body?.source === 'vault' ? 'vault' : 'fresh';
    const vaultUids = Array.isArray(req.body?.vault_uids)
      ? req.body.vault_uids.map((u: unknown) => String(u).trim()).filter(Boolean)
      : undefined;
    const result = await guildManager.launchGuildSquad({
      clanId,
      region,
      count,
      source,
      vaultUids,
    });
    if (!result.ok) {
      res.status(400).json(result);
      return;
    }
    res.json(result);
  } catch (err) {
    res.status(500).json({
      ok: false,
      message: err instanceof Error ? err.message : String(err),
    });
  }
});

app.post('/api/guild/squad/action', (req: Request, res: Response) => {
  const groupId = String(req.body?.group_id || '').trim();
  const action = String(req.body?.action || '').trim().toLowerCase();
  if (!groupId || !['pause', 'resume', 'toggle_pause', 'restart'].includes(action)) {
    res.status(400).json({ ok: false, message: 'Invalid group_id or action.' });
    return;
  }
  res.json(
    guildManager.teamAction(
      groupId,
      action as 'pause' | 'resume' | 'toggle_pause' | 'restart'
    )
  );
});

app.delete('/api/guild/squad/:groupId', (req: Request, res: Response) => {
  const groupId = String(req.params.groupId || '').trim();
  res.json(guildManager.deleteSquad(groupId));
});

app.post('/api/guild/bot/toggle-pause', (req: Request, res: Response) => {
  const uid = String(req.body?.uid || '').trim();
  res.json(guildManager.toggleBotPause(uid));
});

app.post('/api/guild/bot/restart', (req: Request, res: Response) => {
  const uid = String(req.body?.uid || '').trim();
  res.json(guildManager.restartBot(uid));
});

// ── Settings & GitHub Auto-Sync ───────────────────────────────────────────────

app.get('/api/settings/sync', (_req: Request, res: Response) => {
  res.json(githubSync.getState());
});

app.post('/api/settings/sync/config', (req: Request, res: Response) => {
  try {
    const updated = githubSync.updateSettings({
      repo_url: req.body?.repo_url !== undefined ? String(req.body.repo_url) : undefined,
      branch: req.body?.branch !== undefined ? String(req.body.branch) : undefined,
      auto_sync_enabled:
        typeof req.body?.auto_sync_enabled === 'boolean'
          ? req.body.auto_sync_enabled
          : undefined,
      auto_sync_interval_min:
        req.body?.auto_sync_interval_min !== undefined
          ? Number(req.body.auto_sync_interval_min)
          : undefined,
    });
    res.json({ ok: true, state: updated });
  } catch (err) {
    res.status(400).json({
      ok: false,
      message: err instanceof Error ? err.message : String(err),
    });
  }
});

app.post('/api/settings/sync/now', async (req: Request, res: Response) => {
  const force = Boolean(req.body?.force);
  const result = await githubSync.syncNow(force);
  res.json(result);
});

app.post('/api/settings/protocol', (req: Request, res: Response) => {
  const next = saveProtocolConfig({
    release_version: req.body?.release_version ? String(req.body.release_version) : undefined,
    client_version: req.body?.client_version ? String(req.body.client_version) : undefined,
    client_version_code: req.body?.client_version_code
      ? String(req.body.client_version_code)
      : undefined,
    signature_md5: req.body?.signature_md5 ? String(req.body.signature_md5) : undefined,
    source_note: 'Manual override in Settings',
  });
  appendLog(
    `[SYNC] Protocol updated manually: ${next.release_version} (${next.client_version} / ${next.client_version_code})`
  );
  res.json({ ok: true, protocol: next, state: githubSync.getState() });
});

// ── Logs ──────────────────────────────────────────────────────────────────────

app.get('/api/logs', (_req: Request, res: Response) => {
  res.json({ logs: readLogs(250) });
});

app.delete('/api/logs', (_req: Request, res: Response) => {
  clearLogs();
  res.json({ ok: true, logs: readLogs(50) });
});

// ── Vite / Production Static Serving ──────────────────────────────────────────

async function bootstrap() {
  const port = Number(process.env.PORT) || 3000;
  if (process.env.NODE_ENV !== 'production') {
    const { createServer: createViteServer } = await import('vite');
    const vite = await createViteServer({
      server: { middlewareMode: true },
      appType: 'spa',
    });
    app.use(vite.middlewares);
  } else {
    const distDir = path.resolve(process.cwd(), 'dist');
    if (fs.existsSync(distDir)) {
      app.use(express.static(distDir));
      app.get('*', (_req, res) => {
        res.sendFile(path.join(distDir, 'index.html'));
      });
    }
  }

  app.listen(port, '0.0.0.0', () => {
    console.log(`VOIRA Ops Control Center running on http://0.0.0.0:${port}`);
  });
}

bootstrap();
