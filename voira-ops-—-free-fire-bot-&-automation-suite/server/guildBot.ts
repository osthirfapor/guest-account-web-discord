import { EventEmitter } from 'events';
import net from 'net';
import {
  AES_IV,
  AES_KEY,
  COUNTRY_CODE,
} from './constants.ts';
import {
  AuthSession,
  chooseNewbieChoice,
  fetchClanInfoLive,
  guestOAuthGrant,
  LiveClanInfo,
  loginAccount,
  majorRegister,
  registerGarenaGuest,
  requestJoinClan,
} from './ffClient.ts';
import { aesEncryptCbc, pbBytes, pbStr, pbVarint } from './ffCrypto.ts';
import {
  buildAuthPacket,
  buildC2sFrame,
  buildHeartbeat1dFrame,
  buildSquadCreatePb,
  parseHostPort,
  TcpFrameReader,
} from './ffTcpUdpBot.ts';
import {
  addOrUpdateAccount,
  appendLog,
  ClanGloryHistoryRecord,
  GuildSquadBotRecord,
  GuildSquadRecord,
  loadAccounts,
  loadClanHistory,
  loadGuildSquads,
  nextVoiraNickname,
  saveClanHistory,
  saveGuildSquads,
} from './store.ts';

export type GuildBotStatus =
  | 'IDLE'
  | 'CONNECTING'
  | 'ONLINE'
  | 'IN_QUEUE'
  | 'IN_MATCH'
  | 'PAUSED'
  | 'ERROR';

export interface GuildBotRuntime {
  uid: string;
  account_id: number;
  nickname: string;
  region: string;
  level: number;
  exp: number;
  join_ok: boolean;
  join_detail: string;
  status: GuildBotStatus;
  paused: boolean;
  matches_played: number;
  last_error: string;
}

export interface GuildSquadView {
  group_id: string;
  clan_id: string;
  clan_name: string;
  region: string;
  created_at_utc: string;
  team_code: string;
  bots: GuildBotRuntime[];
}

export interface GuildStateSnapshot {
  launching: boolean;
  launch_step: number;
  launch_done: number;
  launch_total: number;
  launch_text: string;
  squads: GuildSquadView[];
  clans: Record<
    string,
    LiveClanInfo & {
      gained_total_glory: number;
      gained_weekly_glory: number;
      initial_total_glory: number | null;
      initial_weekly_glory: number | null;
    }
  >;
}

interface BotWorkerHandle {
  uid: string;
  groupId: string;
  clanId: string;
  region: string;
  paused: boolean;
  stopped: boolean;
  status: GuildBotStatus;
  matches_played: number;
  last_error: string;
  socket: net.Socket | null;
  kaTimer: ReturnType<typeof setInterval> | null;
  coordTimer: ReturnType<typeof setInterval> | null;
}

function squadProtoFlagForRegion(region: string): number {
  const reg = region.toUpperCase();
  if (reg === 'IND') return 0x14;
  if (reg === 'BD') return 0x19;
  return 0x15;
}

function buildEncryptedRegionFrame(
  msgId: number,
  region: string,
  pbPayload: Buffer
): Buffer {
  const enc = aesEncryptCbc(pbPayload, AES_KEY, AES_IV);
  return buildC2sFrame(msgId, enc, squadProtoFlagForRegion(region));
}

function buildInvitePlayerPb(targetAccountId: number, region: string): Buffer {
  return Buffer.concat([
    pbVarint(1, 2),
    pbBytes(
      2,
      Buffer.concat([
        pbVarint(1, targetAccountId),
        pbBytes(3, Buffer.concat([pbStr(1, 'IDC1'), pbVarint(2, 500), pbStr(3, region)])),
      ])
    ),
  ]);
}

function buildReadyPb(accountId: number, region: string): Buffer {
  return Buffer.concat([
    pbVarint(1, 5),
    pbBytes(
      2,
      Buffer.concat([
        pbVarint(1, accountId),
        pbVarint(2, 1),
        pbBytes(3, Buffer.concat([pbStr(1, 'IDC1'), pbVarint(2, 500), pbStr(3, region)])),
      ])
    ),
  ]);
}

function buildBrStartMatchPb(accountId: number, region: string): Buffer {
  return Buffer.concat([
    pbVarint(1, 9),
    pbBytes(
      2,
      Buffer.concat([
        pbVarint(1, accountId),
        pbBytes(7, Buffer.concat([pbStr(1, 'IDC3'), pbVarint(2, 410), pbStr(3, region)])),
      ])
    ),
  ]);
}

class GuildBotManager extends EventEmitter {
  private squads: GuildSquadRecord[] = [];
  private clanHistory: Record<string, ClanGloryHistoryRecord> = {};
  private liveClans: Record<string, LiveClanInfo> = {};
  private workers = new Map<string, BotWorkerHandle>();
  private teamCodes = new Map<string, string>();

  private launching = false;
  private launchStep = 0;
  private launchDone = 0;
  private launchTotal = 0;
  private launchText = '';

  constructor() {
    super();
    this.squads = loadGuildSquads();
    this.clanHistory = loadClanHistory();
    for (const sq of this.squads) {
      for (const acc of sq.accounts) {
        this.workers.set(acc.uid, {
          uid: acc.uid,
          groupId: sq.group_id,
          clanId: sq.clan_id,
          region: sq.region,
          paused: false,
          stopped: true,
          status: 'IDLE',
          matches_played: 0,
          last_error: '',
          socket: null,
          kaTimer: null,
          coordTimer: null,
        });
      }
    }
  }

  private log(msg: string): void {
    const line = appendLog(`[GUILD] ${msg}`);
    this.emit('log', line);
  }

  private emitState(): void {
    this.emit('guild', this.getSnapshot());
  }

  getSnapshot(): GuildStateSnapshot {
    const squadsView: GuildSquadView[] = this.squads.map((sq) => ({
      group_id: sq.group_id,
      clan_id: sq.clan_id,
      clan_name:
        this.liveClans[sq.clan_id]?.clan_name ||
        sq.clan_name ||
        `Guild ${sq.clan_id}`,
      region: sq.region,
      created_at_utc: sq.created_at_utc,
      team_code: this.teamCodes.get(sq.group_id) || '',
      bots: sq.accounts.map((acc) => {
        const w = this.workers.get(acc.uid);
        return {
          uid: acc.uid,
          account_id: acc.account_id,
          nickname: acc.nickname,
          region: acc.region,
          level: acc.level,
          exp: acc.exp,
          join_ok: acc.join_ok,
          join_detail: acc.join_detail,
          status: w?.status || 'IDLE',
          paused: Boolean(w?.paused),
          matches_played: w?.matches_played || 0,
          last_error: w?.last_error || '',
        };
      }),
    }));

    const clansView: GuildStateSnapshot['clans'] = {};
    for (const [cid, info] of Object.entries(this.liveClans)) {
      const hist = this.clanHistory[cid];
      const initTotal = hist?.initial_total_glory ?? info.total_glory;
      const initWeekly = hist?.initial_weekly_glory ?? info.weekly_glory;
      clansView[cid] = {
        ...info,
        initial_total_glory: initTotal,
        initial_weekly_glory: initWeekly,
        gained_total_glory: Math.max(0, info.total_glory - (initTotal ?? info.total_glory)),
        gained_weekly_glory: Math.max(0, info.weekly_glory - (initWeekly ?? info.weekly_glory)),
      };
    }

    return {
      launching: this.launching,
      launch_step: this.launchStep,
      launch_done: this.launchDone,
      launch_total: this.launchTotal,
      launch_text: this.launchText,
      squads: squadsView,
      clans: clansView,
    };
  }

  private async getAuthSessionForQuery(region = 'BD'): Promise<AuthSession> {
    const accounts = loadAccounts();
    const preferred =
      [...accounts].reverse().find((a) => a.region.toUpperCase() === region.toUpperCase()) ||
      accounts[accounts.length - 1];
    if (!preferred) {
      throw new Error('No Vault guest accounts available to query Guild info.');
    }
    return loginAccount(preferred.uid, preferred.password);
  }

  async lookupClan(
    clanId: string,
    region = 'BD',
    resetBaseline = false
  ): Promise<LiveClanInfo & { gained_total_glory: number; gained_weekly_glory: number }> {
    const cid = clanId.trim();
    if (!/^\d{4,20}$/.test(cid)) {
      throw new Error('Valid numeric Guild / Clan ID is required.');
    }
    const sess = await this.getAuthSessionForQuery(region);
    const info = await fetchClanInfoLive(sess, Number(cid));
    if (info.ok) {
      this.liveClans[cid] = info;
      const prev = this.clanHistory[cid];
      if (!prev || resetBaseline) {
        this.clanHistory[cid] = {
          clan_id: cid,
          region: info.region || region,
          initial_total_glory: info.total_glory,
          initial_weekly_glory: info.weekly_glory,
          started_at_utc: new Date().toISOString().replace('T', ' ').slice(0, 19) + ' UTC',
          last_info: info as unknown as Record<string, unknown>,
        };
      } else {
        this.clanHistory[cid] = {
          ...prev,
          last_info: info as unknown as Record<string, unknown>,
        };
      }
      saveClanHistory(this.clanHistory);
      this.log(
        `Clan ${info.clan_name} (${cid}): Lv.${info.level} · Members ${info.member_count}/${info.capacity} · Total Glory ${info.total_glory} · Weekly ${info.weekly_glory}`
      );
      this.emitState();
    }
    const hist = this.clanHistory[cid];
    const gainedTotal = Math.max(
      0,
      info.total_glory - (hist?.initial_total_glory ?? info.total_glory)
    );
    const gainedWeekly = Math.max(
      0,
      info.weekly_glory - (hist?.initial_weekly_glory ?? info.weekly_glory)
    );
    return {
      ...info,
      gained_total_glory: gainedTotal,
      gained_weekly_glory: gainedWeekly,
    };
  }

  async launchGuildSquad(opts: {
    clanId: string;
    region: string;
    count: number;
    source: 'fresh' | 'vault';
    vaultUids?: string[];
  }): Promise<{ ok: boolean; group_id?: string; message?: string }> {
    if (this.launching) {
      return { ok: false, message: 'Another Guild Squad launch is already running.' };
    }
    const cid = opts.clanId.trim();
    if (!/^\d{4,20}$/.test(cid)) {
      return { ok: false, message: 'Valid numeric Guild / Clan ID is required.' };
    }
    const count = Math.max(1, Math.min(4, Math.trunc(opts.count || 4)));
    const region = (opts.region || COUNTRY_CODE).toUpperCase();

    this.launching = true;
    this.launchStep = 1;
    this.launchDone = 0;
    this.launchTotal = count;
    this.launchText = `Preparing ${count} bot(s) for Guild ${cid} (${region})...`;
    this.emitState();

    // Run async launch in background so HTTP response is immediate
    void this.executeSquadLaunch({
      clanId: cid,
      region,
      count,
      source: opts.source,
      vaultUids: opts.vaultUids,
    });

    return { ok: true, message: `Launching ${count}-bot Guild Squad for Clan ${cid}...` };
  }

  private async executeSquadLaunch(opts: {
    clanId: string;
    region: string;
    count: number;
    source: 'fresh' | 'vault';
    vaultUids?: string[];
  }): Promise<void> {
    try {
      const credsList: Array<{ uid: string; password: string; nickname?: string }> = [];

      if (opts.source === 'vault') {
        const all = loadAccounts();
        const picked =
          opts.vaultUids && opts.vaultUids.length > 0
            ? all.filter((a) => opts.vaultUids!.includes(a.uid))
            : [...all].reverse().slice(0, opts.count);
        if (picked.length === 0) {
          throw new Error('No Vault guest accounts available.');
        }
        for (const a of picked.slice(0, opts.count)) {
          credsList.push({ uid: a.uid, password: a.password, nickname: a.nickname });
        }
      } else {
        for (let i = 0; i < opts.count; i++) {
          this.launchStep = 1;
          this.launchText = `Creating guest ${i + 1}/${opts.count}...`;
          this.emitState();
          const currentAccounts = loadAccounts();
          const nick = nextVoiraNickname(currentAccounts);
          const reg = await registerGarenaGuest();
          const oauth = await guestOAuthGrant(reg.uid, reg.password);
          const accountId = await majorRegister(nick, oauth.access_token, oauth.open_id);
          await chooseNewbieChoice(accountId, 1);
          addOrUpdateAccount({
            uid: reg.uid,
            password: reg.password,
            open_id: oauth.open_id,
            access_token: oauth.access_token,
            account_id: accountId,
            nickname: nick,
            region: opts.region,
            server_url: 'https://clientbp.ppmainecoonghj.com',
            created_at_utc: new Date().toISOString().replace('T', ' ').slice(0, 19) + ' UTC',
          });
          credsList.push({ uid: reg.uid, password: reg.password, nickname: nick });
          this.launchDone = i + 1;
          this.log(`Created active guest ${nick} (UID ${reg.uid}, AID ${accountId})`);
          this.emitState();
        }
      }

      // Step 2: Login & Join Clan
      this.launchStep = 2;
      this.launchDone = 0;
      this.launchTotal = credsList.length;
      this.launchText = `Authenticating & requesting join for Guild ${opts.clanId}...`;
      this.emitState();

      const botRecords: GuildSquadBotRecord[] = [];
      const sessions = new Map<string, AuthSession>();

      for (let i = 0; i < credsList.length; i++) {
        const c = credsList[i];
        try {
          const sess = await loginAccount(c.uid, c.password, { needTcp: true });
          sessions.set(c.uid, sess);
          const joinRes = await requestJoinClan(sess, Number(opts.clanId));
          this.log(
            `Join Request UID ${c.uid} -> Clan ${opts.clanId}: ${joinRes.ok ? 'SENT' : `HTTP ${joinRes.status}`}`
          );
          botRecords.push({
            uid: c.uid,
            password: c.password,
            account_id: sess.accountId,
            nickname: c.nickname || `FTC_${c.uid.slice(-4)}`,
            region: sess.region || opts.region,
            level: 2,
            exp: 48,
            join_ok: joinRes.ok,
            join_detail: joinRes.ok ? 'Join Request Sent' : `HTTP ${joinRes.status}`,
          });
        } catch (err) {
          const msg = err instanceof Error ? err.message : String(err);
          this.log(`Bot ${c.uid} auth/join error: ${msg}`);
          botRecords.push({
            uid: c.uid,
            password: c.password,
            account_id: 0,
            nickname: c.nickname || `FTC_${c.uid.slice(-4)}`,
            region: opts.region,
            level: 1,
            exp: 0,
            join_ok: false,
            join_detail: msg.slice(0, 80),
          });
        }
        this.launchDone = i + 1;
        this.emitState();
      }

      // Refresh Clan info baseline if possible
      const firstSess = Array.from(sessions.values())[0];
      let clanName = this.liveClans[opts.clanId]?.clan_name || `Guild ${opts.clanId}`;
      if (firstSess) {
        try {
          const cInfo = await fetchClanInfoLive(firstSess, Number(opts.clanId));
          if (cInfo.ok) {
            clanName = cInfo.clan_name;
            this.liveClans[opts.clanId] = cInfo;
            if (!this.clanHistory[opts.clanId]) {
              this.clanHistory[opts.clanId] = {
                clan_id: opts.clanId,
                region: cInfo.region,
                initial_total_glory: cInfo.total_glory,
                initial_weekly_glory: cInfo.weekly_glory,
                started_at_utc:
                  new Date().toISOString().replace('T', ' ').slice(0, 19) + ' UTC',
                last_info: cInfo as unknown as Record<string, unknown>,
              };
              saveClanHistory(this.clanHistory);
            }
          }
        } catch {
          // ignore clan fetch error during launch
        }
      }

      const groupId = `${opts.clanId}_${Date.now().toString().slice(-4)}`;
      const squadRecord: GuildSquadRecord = {
        group_id: groupId,
        clan_id: opts.clanId,
        clan_name: clanName,
        region: opts.region,
        created_at_utc: new Date().toISOString().replace('T', ' ').slice(0, 19) + ' UTC',
        accounts: botRecords,
      };
      this.squads.push(squadRecord);
      saveGuildSquads(this.squads);

      // Step 3: Spawn TCP Squad Coordinator Workers
      this.launchStep = 3;
      this.launchText = `Connecting ${botRecords.length} bot(s) to TCP Lobby...`;
      this.emitState();

      const peerAccountIds = botRecords.map((b) => b.account_id).filter((id) => id > 0);
      botRecords.forEach((b, idx) => {
        const sess = sessions.get(b.uid);
        this.spawnBotWorker(squadRecord, b, idx === 0, peerAccountIds, sess);
      });

      this.log(`Launched Squad #${groupId} (${botRecords.length} bots -> Guild ${clanName})`);
    } catch (err) {
      const msg = err instanceof Error ? err.message : String(err);
      this.launchText = `Error: ${msg}`;
      this.log(`Squad launch failed: ${msg}`);
    } finally {
      this.launching = false;
      this.emitState();
    }
  }

  private spawnBotWorker(
    squad: GuildSquadRecord,
    bot: GuildSquadBotRecord,
    isLeader: boolean,
    peerAccountIds: number[],
    preloadedSess?: AuthSession
  ): void {
    this.stopWorkerHandle(bot.uid);

    const handle: BotWorkerHandle = {
      uid: bot.uid,
      groupId: squad.group_id,
      clanId: squad.clan_id,
      region: bot.region || squad.region,
      paused: false,
      stopped: false,
      status: 'CONNECTING',
      matches_played: 0,
      last_error: '',
      socket: null,
      kaTimer: null,
      coordTimer: null,
    };
    this.workers.set(bot.uid, handle);
    this.emitState();

    void (async () => {
      try {
        const sess =
          preloadedSess || (await loginAccount(bot.uid, bot.password, { needTcp: true }));
        if (handle.stopped) return;
        if (!sess.lobbyTcp) {
          throw new Error('No lobby TCP endpoint returned by /GetLoginData');
        }
        const { host, port } = parseHostPort(sess.lobbyTcp);
        const sock = new net.Socket();
        handle.socket = sock;
        const reader = new TcpFrameReader();

        sock.setNoDelay(true);
        sock.connect(port, host, () => {
          if (handle.stopped) {
            sock.destroy();
            return;
          }
          const authPkt = buildAuthPacket({
            accountId: sess.accountId,
            jwtToken: sess.jwtToken,
            tcpKey: AES_KEY,
            tcpIv: AES_IV,
            loginTs: sess.loginTs,
          });
          sock.write(authPkt);
          sock.write(buildHeartbeat1dFrame(AES_KEY, AES_IV));
          handle.status = handle.paused ? 'PAUSED' : 'ONLINE';
          this.log(`TCP Gateway Online: ${bot.nickname} (${host}:${port})`);
          this.emitState();

          handle.kaTimer = setInterval(() => {
            if (handle.stopped || sock.destroyed || handle.paused) return;
            sock.write(buildHeartbeat1dFrame(AES_KEY, AES_IV));
          }, 4000);

          if (isLeader) {
            setTimeout(() => {
              if (handle.stopped || sock.destroyed || handle.paused) return;
              const createPb = buildSquadCreatePb(68, 3, 1);
              sock.write(buildEncryptedRegionFrame(0x05, handle.region, createPb));
              this.log(`Squad #${squad.group_id} Leader requested BR Ranked room`);

              setTimeout(() => {
                if (handle.stopped || sock.destroyed || handle.paused) return;
                for (const peerId of peerAccountIds) {
                  if (peerId && peerId !== sess.accountId) {
                    sock.write(
                      buildEncryptedRegionFrame(
                        0x05,
                        handle.region,
                        buildInvitePlayerPb(peerId, handle.region)
                      )
                    );
                  }
                }
              }, 1200);
            }, 900);

            handle.coordTimer = setInterval(() => {
              if (handle.stopped || sock.destroyed || handle.paused) return;
              sock.write(
                buildEncryptedRegionFrame(
                  0x05,
                  handle.region,
                  buildReadyPb(sess.accountId, handle.region)
                )
              );
              setTimeout(() => {
                if (handle.stopped || sock.destroyed || handle.paused) return;
                sock.write(
                  buildEncryptedRegionFrame(
                    0x05,
                    handle.region,
                    buildBrStartMatchPb(sess.accountId, handle.region)
                  )
                );
                if (handle.status !== 'IN_MATCH') {
                  handle.status = 'IN_QUEUE';
                  this.emitState();
                }
              }, 200);
            }, 14000);
          }
        });

        sock.on('data', (chunk) => {
          for (const frame of reader.feed(chunk)) {
            if (frame.squad?.team_code) {
              this.teamCodes.set(squad.group_id, frame.squad.team_code);
              this.emitState();
            }
            if (frame.match?.event === 'QUEUE_ENTERED') {
              handle.status = handle.paused ? 'PAUSED' : 'IN_QUEUE';
              this.emitState();
            } else if (frame.match?.event === 'MATCH_FOUND') {
              handle.status = handle.paused ? 'PAUSED' : 'IN_MATCH';
              handle.matches_played += 1;
              this.log(
                `Squad #${squad.group_id} bot ${bot.nickname} entered BR match #${handle.matches_played}`
              );
              this.emitState();
            }
          }
        });

        sock.on('error', (err) => {
          handle.last_error = err.message;
          handle.status = 'ERROR';
          this.emitState();
        });

        sock.on('close', () => {
          if (!handle.stopped && !handle.paused) {
            handle.status = 'IDLE';
            this.emitState();
          }
        });
      } catch (err) {
        handle.status = 'ERROR';
        handle.last_error = err instanceof Error ? err.message : String(err);
        this.log(`Bot ${bot.nickname} worker error: ${handle.last_error}`);
        this.emitState();
      }
    })();
  }

  private stopWorkerHandle(uid: string): void {
    const existing = this.workers.get(uid);
    if (!existing) return;
    existing.stopped = true;
    if (existing.kaTimer) clearInterval(existing.kaTimer);
    if (existing.coordTimer) clearInterval(existing.coordTimer);
    if (existing.socket && !existing.socket.destroyed) {
      existing.socket.destroy();
    }
    existing.kaTimer = null;
    existing.coordTimer = null;
    existing.socket = null;
  }

  teamAction(
    groupId: string,
    action: 'pause' | 'resume' | 'toggle_pause' | 'restart'
  ): { ok: boolean; affected: number; message: string } {
    const sq = this.squads.find((s) => s.group_id === groupId);
    if (!sq) return { ok: false, affected: 0, message: 'Guild Squad not found.' };

    if (action === 'restart') {
      const peerIds = sq.accounts.map((a) => a.account_id).filter((id) => id > 0);
      sq.accounts.forEach((b, idx) => {
        this.spawnBotWorker(sq, b, idx === 0, peerIds);
      });
      this.log(`Restarted Squad #${groupId} (${sq.accounts.length} bots)`);
      this.emitState();
      return { ok: true, affected: sq.accounts.length, message: 'Squad restarted.' };
    }

    const allPaused = sq.accounts.every((a) => this.workers.get(a.uid)?.paused);
    const nextPaused = action === 'toggle_pause' ? !allPaused : action === 'pause';

    let affected = 0;
    for (const acc of sq.accounts) {
      const w = this.workers.get(acc.uid);
      if (w) {
        w.paused = nextPaused;
        w.status = nextPaused ? 'PAUSED' : w.socket && !w.socket.destroyed ? 'ONLINE' : 'IDLE';
        affected++;
      }
    }
    this.log(`Squad #${groupId} ${nextPaused ? 'PAUSED' : 'RESUMED'} (${affected} bots)`);
    this.emitState();
    return {
      ok: true,
      affected,
      message: `Squad ${nextPaused ? 'paused' : 'resumed'}.`,
    };
  }

  deleteSquad(groupId: string): { ok: boolean; message: string } {
    const sq = this.squads.find((s) => s.group_id === groupId);
    if (!sq) return { ok: false, message: 'Guild Squad not found.' };
    for (const acc of sq.accounts) {
      this.stopWorkerHandle(acc.uid);
      this.workers.delete(acc.uid);
    }
    this.teamCodes.delete(groupId);
    this.squads = this.squads.filter((s) => s.group_id !== groupId);
    saveGuildSquads(this.squads);
    this.log(`Deleted Guild Squad #${groupId}`);
    this.emitState();
    return { ok: true, message: `Deleted Squad #${groupId}` };
  }

  toggleBotPause(uid: string): { ok: boolean; paused: boolean } {
    const w = this.workers.get(uid);
    if (!w) return { ok: false, paused: false };
    w.paused = !w.paused;
    w.status = w.paused ? 'PAUSED' : w.socket && !w.socket.destroyed ? 'ONLINE' : 'IDLE';
    this.log(`Bot ${uid} ${w.paused ? 'paused' : 'resumed'}`);
    this.emitState();
    return { ok: true, paused: w.paused };
  }

  restartBot(uid: string): { ok: boolean; message: string } {
    for (const sq of this.squads) {
      const idx = sq.accounts.findIndex((a) => a.uid === uid);
      if (idx >= 0) {
        const peerIds = sq.accounts.map((a) => a.account_id).filter((id) => id > 0);
        this.spawnBotWorker(sq, sq.accounts[idx], idx === 0, peerIds);
        this.log(`Restarted bot ${sq.accounts[idx].nickname} (${uid})`);
        this.emitState();
        return { ok: true, message: 'Bot worker restarted.' };
      }
    }
    return { ok: false, message: 'Bot not found in any squad.' };
  }
}

export const guildManager = new GuildBotManager();
