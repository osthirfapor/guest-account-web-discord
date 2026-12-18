import crypto from 'crypto';
import {
  AES_IV,
  AES_KEY,
  CARRIER,
  CHARACTER_NAMES,
  COUNTRY_CODE,
  DEVICE_MODEL,
  GARENA_APP_ID,
  GARENA_CLIENT_ID,
  GARENA_CLIENT_SECRET,
  GARENA_GUEST_GRANT_V1_URL,
  GARENA_GUEST_GRANT_V2_URLS,
  GARENA_GUEST_REGISTER_URLS,
  LOGIN_BASE_URLS,
  MAJOR_LOGIN_PROFILES,
  MajorLoginProfile,
  NETWORK_TYPE,
  OB55_REG_F22_GGRE_HEX,
  OS_INFO,
  SKILL_NAMES,
} from './constants.ts';
import { getProtocolConfig } from './protocolConfig.ts';
import {
  aesEncryptCbc,
  decodePb,
  decodePbList,
  decodePbTree,
  encodeVarint,
  pbBytes,
  pbInt,
  pbStr,
  pbStrVal,
  PbTreeNode,
  pbVarint,
  xorEncryptOpenId,
} from './ffCrypto.ts';
import type { SavedAccount } from './store.ts';

export interface AuthSession {
  uid: string;
  password: string;
  accessToken: string;
  openId: string;
  accountId: number;
  jwtToken: string;
  serverUrl: string;
  region: string;
  sessionBlobF22: Buffer;
  sessionBlobF23: Buffer;
  lobbyTcp: string;
  chatTcp: string;
  loginTs: number;
}

const SESSION_CACHE = new Map<string, AuthSession>();

function unityHeaders(jwtToken = ''): Record<string, string> {
  return {
    'User-Agent': 'UnityPlayer/2018.4.12f1 (UnityWebRequest/1.0, libcurl/8.5.0-DEV)',
    Accept: '*/*',
    'Accept-Encoding': 'deflate, gzip',
    'X-GA-SV': String(Math.floor(Date.now() / 1000)),
    Authorization: jwtToken ? `Bearer ${jwtToken}` : 'Bearer ',
    'X-GA': 'v1 1',
    ReleaseVersion: getProtocolConfig().release_version,
    'Content-Type': 'application/x-www-form-urlencoded',
    'X-Unity-Version': '2018.4.12f1',
  };
}

function garenaJsonHeaders(signature = ''): Record<string, string> {
  const hdrs: Record<string, string> = {
    'Content-Type': 'application/json; charset=utf-8',
    Accept: 'application/json',
    'Accept-Encoding': 'gzip',
    'User-Agent': `GarenaMSDK/4.0.19P10(I2404 ;Android 15;en;${COUNTRY_CODE};)`,
  };
  if (signature) {
    hdrs.Authorization = `Signature ${signature}`;
  }
  return hdrs;
}

async function httpPost(
  url: string,
  body: Buffer | string,
  headers: Record<string, string>,
  timeoutMs = 18000
): Promise<{ status: number; data: Buffer }> {
  const res = await fetch(url, {
    method: 'POST',
    headers,
    body: typeof body === 'string' ? body : new Uint8Array(body),
    signal: AbortSignal.timeout(timeoutMs),
  });
  const ab = await res.arrayBuffer();
  return { status: res.status, data: Buffer.from(ab) };
}

function garenaSignature(rawJson: string): string {
  return crypto
    .createHmac('sha256', GARENA_CLIENT_SECRET)
    .update(rawJson, 'utf8')
    .digest('hex');
}

function fmtUtc(ts: number): string {
  if (!ts || ts <= 0) return '-';
  const d = new Date(ts * 1000);
  if (Number.isNaN(d.getTime())) return String(ts);
  return d.toISOString().replace('T', ' ').slice(0, 19) + ' UTC';
}

export function getCharacterName(charId: number): string {
  if (!charId) return '-';
  return CHARACTER_NAMES[charId] || `Char #${charId}`;
}

export function getSkillName(skillId: number): string {
  return SKILL_NAMES[skillId] || `Skill #${skillId}`;
}

// ── Guest Register & OAuth ────────────────────────────────────────────────────

export async function registerGarenaGuest(
  password?: string
): Promise<{ uid: string; password: string }> {
  const rawPw = password || `FF_OB55_${crypto.randomBytes(6).toString('hex')}`;
  const pwHash = crypto
    .createHash('sha256')
    .update(rawPw, 'utf8')
    .digest('hex')
    .toUpperCase();
  const payload = JSON.stringify({
    app_id: GARENA_APP_ID,
    client_type: 2,
    source: 2,
    password: pwHash,
  });
  const hdrs = garenaJsonHeaders(garenaSignature(payload));

  let lastStatus = 0;
  let lastBody = '';
  for (const url of GARENA_GUEST_REGISTER_URLS) {
    try {
      const { status, data } = await httpPost(url, payload, hdrs);
      lastStatus = status;
      lastBody = data.toString('utf8').slice(0, 300);
      if (status === 200 && data.length > 0) {
        const parsed = JSON.parse(data.toString('utf8')) as {
          uid?: string | number;
          data?: { uid?: string | number };
        };
        const uidVal = parsed?.data?.uid ?? parsed?.uid;
        if (uidVal) {
          return { uid: String(uidVal), password: pwHash };
        }
      }
    } catch (err) {
      lastBody = err instanceof Error ? err.message : String(err);
    }
  }
  throw new Error(`Garena guest register HTTP ${lastStatus}: ${lastBody}`);
}

export async function guestOAuthGrant(
  uid: string,
  password: string
): Promise<{ access_token: string; open_id: string }> {
  const uidVal: string | number = /^\d+$/.test(uid.trim())
    ? Number(uid.trim())
    : uid.trim();
  const v2Body = JSON.stringify({
    client_id: GARENA_APP_ID,
    client_secret: GARENA_CLIENT_SECRET,
    client_type: 2,
    password,
    response_type: 'token',
    uid: uidVal,
  });
  const v2Hdrs = garenaJsonHeaders();
  let lastErr = '';

  for (const url of GARENA_GUEST_GRANT_V2_URLS) {
    try {
      const { status, data } = await httpPost(url, v2Body, v2Hdrs);
      if (status === 200 && data.length > 0) {
        const parsed = JSON.parse(data.toString('utf8')) as Record<string, unknown>;
        const inner =
          parsed.data && typeof parsed.data === 'object'
            ? (parsed.data as Record<string, unknown>)
            : parsed;
        if (inner.access_token && inner.open_id) {
          return {
            access_token: String(inner.access_token),
            open_id: String(inner.open_id),
          };
        }
        lastErr = `${url} -> ${JSON.stringify(parsed).slice(0, 180)}`;
      } else {
        lastErr = `${url} HTTP ${status}`;
      }
    } catch (err) {
      lastErr = `${url}: ${err instanceof Error ? err.message : String(err)}`;
    }
  }

  const form = new URLSearchParams({
    uid: uid.trim(),
    password,
    response_type: 'token',
    client_type: '2',
    client_id: GARENA_CLIENT_ID,
    client_secret: GARENA_CLIENT_SECRET,
  }).toString();

  const { status, data } = await httpPost(GARENA_GUEST_GRANT_V1_URL, form, {
    'Content-Type': 'application/x-www-form-urlencoded',
    'User-Agent': `GarenaMSDK/4.0.19P8(${DEVICE_MODEL} ;Android 15;en;${COUNTRY_CODE};)`,
    'Accept-Encoding': 'gzip',
  });
  if (status !== 200) {
    throw new Error(
      `Guest OAuth HTTP ${status}: ${data.toString('utf8').slice(0, 200)} (${lastErr})`
    );
  }
  const parsed = JSON.parse(data.toString('utf8')) as Record<string, unknown>;
  if (!parsed.access_token || !parsed.open_id) {
    throw new Error(`Guest OAuth failed: ${JSON.stringify(parsed)}`);
  }
  return {
    access_token: String(parsed.access_token),
    open_id: String(parsed.open_id),
  };
}

// ── LoginBP Helpers ───────────────────────────────────────────────────────────

async function postLoginBp(
  path: string,
  pbPayload: Buffer,
  jwtToken = ''
): Promise<{ status: number; data: Buffer }> {
  const enc = aesEncryptCbc(pbPayload, AES_KEY, AES_IV);
  const hdrs = unityHeaders(jwtToken);
  let last: { status: number; data: Buffer } = { status: 0, data: Buffer.alloc(0) };
  for (const base of LOGIN_BASE_URLS) {
    try {
      const res = await httpPost(`${base}${path}`, enc, hdrs);
      last = res;
      if (res.status === 200 && res.data.length > 0) return res;
    } catch {
      // try next base URL
    }
  }
  return last;
}

export async function generateNickname(openId: string, lang = 'en'): Promise<string> {
  const pb = Buffer.concat([pbStr(1, lang), pbStr(2, openId)]);
  const { status, data } = await postLoginBp('/GenerateNickname', pb);
  if (status !== 200 || data.length === 0) {
    return `Player_${crypto.randomBytes(3).toString('hex')}`;
  }
  return pbStrVal(decodePb(data), 1) || `Player_${crypto.randomBytes(3).toString('hex')}`;
}

export async function majorRegister(
  nickname: string,
  accessToken: string,
  openId: string,
  characterId = 102000007
): Promise<number> {
  const f14Enc = xorEncryptOpenId(openId);
  const pb = Buffer.concat([
    pbStr(1, nickname),
    pbStr(2, accessToken),
    pbStr(3, openId),
    pbVarint(5, characterId),
    pbVarint(6, 4),
    pbVarint(7, 1),
    pbVarint(13, 1),
    pbBytes(14, f14Enc),
    pbStr(15, 'en'),
    pbVarint(16, 1),
    pbStr(20, getProtocolConfig().client_version),
    pbVarint(21, 1),
    pbBytes(22, Buffer.from(OB55_REG_F22_GGRE_HEX, 'hex')),
  ]);
  const { status, data } = await postLoginBp('/MajorRegister', pb);
  if (status !== 200 || data.length === 0) {
    throw new Error(`/MajorRegister HTTP ${status}`);
  }
  const resp = decodePb(data);
  const accountId = pbInt(resp, 3);
  if (!accountId) {
    const suggested = pbStrVal(resp, 9);
    throw new Error(
      suggested
        ? `Nickname conflict (suggested: ${suggested})`
        : `/MajorRegister rejected registration (fields: ${Array.from(resp.keys()).join(',')})`
    );
  }
  return accountId;
}

export async function chooseNewbieChoice(accountId: number, choice = 1): Promise<boolean> {
  const pb = Buffer.concat([
    pbVarint(1, accountId),
    pbVarint(2, choice),
    pbVarint(3, 3),
  ]);
  const { status } = await postLoginBp('/ChooseNewbieChoice', pb);
  return status === 200;
}

export function buildMajorLoginPb(
  accessToken: string,
  openId: string,
  clientTs?: number,
  profile?: MajorLoginProfile,
  clientIp = '37.111.214.254'
): Buffer {
  const ts = clientTs ?? Math.floor(Date.now() / 1000);
  const nowStr = new Date(ts * 1000).toISOString().replace('T', ' ').slice(0, 19);
  const prof = profile || MAJOR_LOGIN_PROFILES[0];

  const proto = getProtocolConfig();
  const parts: Buffer[] = [
    pbStr(3, nowStr),
    pbStr(4, 'free fire'),
    pbVarint(5, 1),
    pbStr(7, proto.client_version),
    pbStr(8, OS_INFO),
    pbStr(9, 'Handheld'),
    pbStr(10, CARRIER),
    pbStr(11, NETWORK_TYPE),
    pbVarint(12, 1639),
    pbVarint(13, 720),
    pbStr(14, '320'),
    pbStr(15, 'ARM64 FP ASIMD AES | 1820 | 8'),
    pbVarint(16, 3794),
    pbStr(17, 'Mali-G57'),
    pbStr(18, 'OpenGL ES 3.2 v1.r49p1-04eac0.c82d7dfafb554e451d70465a9a21fa98'),
    pbStr(19, 'Google|f2e2780d-889e-48dc-8895-694577b25098'),
    pbStr(20, clientIp),
    pbStr(21, 'en'),
    pbStr(22, openId),
    pbStr(23, '4'),
    pbStr(24, 'Handheld'),
    pbStr(25, DEVICE_MODEL),
    pbStr(26, COUNTRY_CODE),
    pbStr(29, accessToken),
    pbVarint(30, 1),
    pbStr(41, CARRIER),
    pbStr(42, NETWORK_TYPE),
    pbStr(57, proto.signature_md5),
    pbStr(81, '64'),
    pbStr(83, proto.client_version_code),
    pbStr(93, 'android'),
  ];

  if (prof.include_env) {
    parts.push(
      pbVarint(60, 50839),
      pbVarint(61, prof.f61 ?? 12427),
      pbVarint(62, 1325),
      pbVarint(64, prof.f64 ?? 12555),
      pbVarint(65, 50839),
      pbVarint(66, prof.f66 ?? 12555),
      pbVarint(67, 50839),
      pbVarint(73, 2),
      pbStr(
        74,
        '/data/app/~~OzuwJyb-yMDTzeAAgAnMSQ==/com.dts.freefireth-T86yvy51mxKWTW0ZF6A5bQ==/lib/arm64'
      ),
      pbVarint(76, 1),
      pbStr(
        77,
        'b8e0cd5e295eee42f5860d3c86e483dd|/data/app/~~OzuwJyb-yMDTzeAAgAnMSQ==/com.dts.freefireth-T86yvy51mxKWTW0ZF6A5bQ==/base.apk'
      ),
      pbVarint(78, 3),
      pbVarint(79, 2),
      pbVarint(85, 3),
      pbStr(86, 'OpenGLES2'),
      pbVarint(87, 8191),
      pbVarint(88, 4),
      pbVarint(92, prof.f92 ?? 10524),
      pbStr(94, prof.f94 || ''),
      pbVarint(95, 111207),
      pbStr(96, '{"cur_rate":[60,90,120],"support_etc2":false}'),
      pbVarint(97, 1),
      pbVarint(98, 1),
      pbStr(99, '4'),
      pbStr(100, '4'),
      pbBytes(102, Buffer.from(prof.f102 || '4552464307555b5433', 'hex')),
      pbVarint(104, prof.f104 ?? 96475),
      pbVarint(105, 1),
      pbStr(
        106,
        'https://dl-bs.ggpolarbear.com/live/ABHotUpdates/|https://core-bs.ggpolarbear.com/live/ABHotUpdates/|ac2c27398b1d5d95a4b6b6e04fa94066'
      ),
      pbStr(107, prof.f107 || '1.7808b26c4b1c200c')
    );
  }
  return Buffer.concat(parts);
}

function extractMajorLoginError(raw: Buffer): string {
  if (!raw || raw.length === 0) return 'empty response';
  const pbData = raw.length > 64 ? raw.subarray(64) : raw;
  try {
    const f = decodePb(pbData);
    const f13 = f.get(13);
    if (Buffer.isBuffer(f13)) {
      const sub13 = decodePb(f13);
      const msg = pbStrVal(sub13, 4);
      const code = pbInt(sub13, 2);
      if (msg) return code ? `${msg} (code=${code})` : msg;
    }
    for (const fn of [4, 13, 14]) {
      const s = pbStrVal(f, fn);
      if (s) return s;
    }
  } catch {
    // ignore
  }
  const txt = raw.toString('utf8');
  if (txt.includes('Protection Bypass')) return 'Protection Bypass';
  return `raw(${raw.length}B)`;
}

export async function loginAccount(
  uid: string,
  password: string,
  options: { freshLogin?: boolean; needTcp?: boolean } = {}
): Promise<AuthSession> {
  if (!options.freshLogin) {
    const cached = SESSION_CACHE.get(uid);
    if (
      cached &&
      Date.now() - cached.loginTs * 1000 < 3600_000 &&
      (!options.needTcp || cached.lobbyTcp)
    ) {
      return cached;
    }
  }

  const oauth = await guestOAuthGrant(uid, password);
  const accessToken = oauth.access_token;
  const openId = oauth.open_id;

  let lastErr = '';
  let gotRaw: Buffer | null = null;
  let usedMajorPb: Buffer = Buffer.alloc(0);

  for (let i = 0; i < MAJOR_LOGIN_PROFILES.length; i++) {
    const prof = MAJOR_LOGIN_PROFILES[i];
    const majorPb = buildMajorLoginPb(
      accessToken,
      openId,
      Math.floor(Date.now() / 1000),
      prof
    );
    const encBody = aesEncryptCbc(majorPb, AES_KEY, AES_IV);
    for (const base of LOGIN_BASE_URLS) {
      try {
        const { status, data } = await httpPost(
          `${base}/MajorLogin`,
          encBody,
          unityHeaders()
        );
        if (status === 200 && data.length > 0) {
          const pbTry = decodePb(data.length > 64 ? data.subarray(64) : data);
          if (pbStrVal(pbTry, 8)) {
            gotRaw = data;
            usedMajorPb = majorPb;
            break;
          }
          const errTxt = extractMajorLoginError(data);
          lastErr = `${base} [${prof.name}]: ${errTxt}`;
          if (errTxt.includes('Protection Bypass')) break;
        } else {
          lastErr = `${base} HTTP ${status}`;
        }
      } catch (err) {
        lastErr = `${base}: ${err instanceof Error ? err.message : String(err)}`;
      }
    }
    if (gotRaw) break;
    if (i < MAJOR_LOGIN_PROFILES.length - 1) {
      await new Promise((r) => setTimeout(r, 400));
    }
  }

  if (!gotRaw) {
    throw new Error(`/MajorLogin failed (${lastErr})`);
  }

  const pbData = gotRaw.length > 64 ? gotRaw.subarray(64) : gotRaw;
  const f = decodePb(pbData);
  const accountId = pbInt(f, 1);
  const region = pbStrVal(f, 2) || pbStrVal(f, 7) || COUNTRY_CODE;
  const jwtToken = pbStrVal(f, 8);
  const serverUrl = (
    pbStrVal(f, 10) || 'https://clientbp.ppmainecoonghj.com'
  ).replace(/\/+$/, '');
  const loginTs = pbInt(f, 21) || Math.floor(Date.now() / 1000);
  const f22Val = f.get(22);
  const f23Val = f.get(23);
  const sessionBlobF22 = Buffer.isBuffer(f22Val) ? f22Val : Buffer.alloc(0);
  const sessionBlobF23 = Buffer.isBuffer(f23Val) ? f23Val : Buffer.alloc(0);

  if (!jwtToken || !serverUrl) {
    throw new Error(`/MajorLogin returned incomplete session (uid=${accountId})`);
  }

  let lobbyTcp = '';
  let chatTcp = '';
  if (options.needTcp) {
    const ldRes = await httpPost(
      `${serverUrl}/GetLoginData`,
      aesEncryptCbc(usedMajorPb, AES_KEY, AES_IV),
      unityHeaders(jwtToken)
    );
    if (ldRes.status !== 200 || ldRes.data.length === 0) {
      throw new Error(`/GetLoginData failed HTTP ${ldRes.status}`);
    }
    const ld = decodePb(ldRes.data);
    lobbyTcp = pbStrVal(ld, 14);
    chatTcp = pbStrVal(ld, 32) || pbStrVal(ld, 15);
    if (!lobbyTcp) {
      throw new Error('/GetLoginData missing lobby_tcp (f14)');
    }
  }

  const sess: AuthSession = {
    uid,
    password,
    accessToken,
    openId,
    accountId,
    jwtToken,
    serverUrl,
    region,
    sessionBlobF22,
    sessionBlobF23,
    lobbyTcp,
    chatTcp,
    loginTs,
  };
  SESSION_CACHE.set(uid, sess);
  return sess;
}

export async function postEncrypted(
  sess: AuthSession,
  apiPath: string,
  pbPayload: Buffer = Buffer.alloc(0)
): Promise<Buffer> {
  const { status, data } = await httpPost(
    `${sess.serverUrl}${apiPath}`,
    aesEncryptCbc(pbPayload, AES_KEY, AES_IV),
    unityHeaders(sess.jwtToken)
  );
  if (status !== 200) {
    throw new Error(`POST ${apiPath} returned HTTP ${status}`);
  }
  return data;
}

// ── Nickname, Bio, Player Lookup & Account Manager ────────────────────────────

export async function checkDirtyWords(
  sess: AuthSession,
  name: string
): Promise<{ ok: boolean; status: number }> {
  const pb = Buffer.concat([pbStr(1, name), pbVarint(2, 1)]);
  const { status } = await httpPost(
    `${sess.serverUrl}/CheckDirtyWords`,
    aesEncryptCbc(pb),
    unityHeaders(sess.jwtToken)
  );
  return { ok: status === 200, status };
}

export async function modifyNickname(
  sess: AuthSession,
  newName: string
): Promise<{ ok: boolean; status: number; detail: string }> {
  const pb = Buffer.concat([pbStr(1, newName), pbVarint(2, 1)]);
  const { status, data } = await httpPost(
    `${sess.serverUrl}/MajorModifyNickname`,
    aesEncryptCbc(pb),
    unityHeaders(sess.jwtToken)
  );
  return {
    ok: status === 200,
    status,
    detail: data.toString('utf8').replace(/[^\x20-\x7e]/g, '').slice(0, 120),
  };
}

export async function updateBio(
  sess: AuthSession,
  bio: string
): Promise<{ ok: boolean; bio: string; raw_bytes: number }> {
  const pb = Buffer.concat([
    pbVarint(2, 1),
    pbStr(8, bio),
    pbVarint(9, 1),
    pbVarint(11, 1),
  ]);
  const raw = await postEncrypted(sess, '/UpdateSocialBasicInfo', pb);
  return { ok: true, bio, raw_bytes: raw.length };
}

export interface PlayerLookupResult {
  ok: boolean;
  error?: string;
  basic_info?: {
    account_id: number;
    nickname: string;
    region: string;
    level: number;
    exp: number;
    br_rank: number;
    br_rank_points: number;
    badge_cnt: number;
    likes: number;
    cs_rank: number;
    cs_rank_points: number;
    max_br_rank: number;
    max_cs_rank: number;
    release_version: string;
    create_at: number;
    create_at_utc: string;
    last_login_at: number;
    last_login_utc: string;
  };
  social_info?: { bio: string };
  credit_score?: number | null;
  clan_info?: {
    clan_id: number;
    clan_name: string;
    captain_id: number;
    clan_level: number;
    capacity: number;
    member_num: number;
  };
  pet_info?: {
    pet_id: number;
    pet_name: string;
    level: number;
    exp: number;
  };
  profile_loadout?: {
    character_id: number;
    character_name: string;
    equipped_skills: Array<{ slot_id: number; skill_id: number; name: string }>;
    equipped_clothes_ids: number[];
  };
  cs_ranking_extra?: {
    account_id: number;
    cs_level_or_tier: number;
    cs_rank: number;
    cs_max_rank: number;
    cs_points: number;
  };
  raw_tree?: PbTreeNode[];
}

export function parsePlayerPersonalShow(raw: Buffer): PlayerLookupResult {
  if (!raw || raw.length === 0) {
    return {
      ok: false,
      error: 'Empty response (account not found or wrong region)',
    };
  }
  const outer = decodePb(raw);
  const basicRaw = outer.get(1);
  if (!Buffer.isBuffer(basicRaw) || basicRaw.length === 0) {
    return {
      ok: false,
      error: 'No basic_info (field 1) in response',
      raw_tree: decodePbTree(raw),
    };
  }
  const basic = decodePb(basicRaw);
  const accountId = pbInt(basic, 1);
  if (accountId === 0) {
    return {
      ok: false,
      error: 'Target UID returned account_id=0 (not found in this region)',
    };
  }

  let charId = 0;
  const skills: Array<{ slot_id: number; skill_id: number; name: string }> = [];
  const clothes: number[] = [];
  const profRaw = outer.get(2);
  if (Buffer.isBuffer(profRaw) && profRaw.length > 0) {
    for (const item of decodePbList(profRaw)) {
      if (item.field === 4 && item.wire === 'bytes') {
        for (const skItem of decodePbList(item.value)) {
          if (skItem.wire === 'varint') {
            skills.push({
              slot_id: skItem.field,
              skill_id: skItem.value,
              name: getSkillName(skItem.value),
            });
          }
        }
      } else if (item.field === 5 && item.wire === 'bytes') {
        const subC = decodePb(item.value);
        const cid = pbInt(subC, 2);
        if (cid) clothes.push(cid);
      } else if (item.field === 1 && item.wire === 'varint') {
        charId = item.value;
      }
    }
  }

  let clanInfo: PlayerLookupResult['clan_info'] | undefined;
  const clanRaw = outer.get(6);
  if (Buffer.isBuffer(clanRaw) && clanRaw.length >= 2) {
    const cd = decodePb(clanRaw);
    if (cd.size > 0) {
      clanInfo = {
        clan_id: pbInt(cd, 1),
        clan_name: pbStrVal(cd, 2),
        captain_id: pbInt(cd, 3),
        clan_level: pbInt(cd, 4),
        capacity: pbInt(cd, 5),
        member_num: pbInt(cd, 6),
      };
    }
  }

  let petInfo: PlayerLookupResult['pet_info'] | undefined;
  const petRaw = outer.get(8);
  if (Buffer.isBuffer(petRaw) && petRaw.length >= 2) {
    const pd = decodePb(petRaw);
    if (pd.size > 0) {
      petInfo = {
        pet_id: pbInt(pd, 1),
        pet_name: pbStrVal(pd, 2),
        level: pbInt(pd, 3),
        exp: pbInt(pd, 4),
      };
    }
  }

  let bio = '';
  const socialRaw = outer.get(9);
  if (Buffer.isBuffer(socialRaw) && socialRaw.length >= 2) {
    bio = pbStrVal(decodePb(socialRaw), 9);
  }

  let creditScore: number | null = null;
  const credRaw = outer.get(11);
  if (Buffer.isBuffer(credRaw) && credRaw.length >= 2) {
    const cr = decodePb(credRaw);
    if (cr.has(1)) creditScore = pbInt(cr, 1);
  }

  const createAt = pbInt(basic, 44);
  const lastLoginAt = pbInt(basic, 24);

  return {
    ok: true,
    basic_info: {
      account_id: accountId,
      nickname: pbStrVal(basic, 3),
      region: pbStrVal(basic, 5),
      level: pbInt(basic, 6),
      exp: pbInt(basic, 7),
      br_rank: pbInt(basic, 14),
      br_rank_points: pbInt(basic, 15),
      badge_cnt: pbInt(basic, 18),
      likes: pbInt(basic, 21),
      cs_rank: pbInt(basic, 30),
      cs_rank_points: pbInt(basic, 31),
      max_br_rank: pbInt(basic, 35),
      max_cs_rank: pbInt(basic, 36),
      release_version: pbStrVal(basic, 50),
      create_at: createAt,
      create_at_utc: fmtUtc(createAt),
      last_login_at: lastLoginAt,
      last_login_utc: fmtUtc(lastLoginAt),
    },
    social_info: { bio },
    credit_score: creditScore,
    clan_info: clanInfo,
    pet_info: petInfo,
    profile_loadout: {
      character_id: charId,
      character_name: getCharacterName(charId),
      equipped_skills: skills,
      equipped_clothes_ids: clothes,
    },
    raw_tree: decodePbTree(raw),
  };
}

export async function fetchPlayerInfo(
  sess: AuthSession,
  targetUid: number
): Promise<PlayerLookupResult> {
  const showPb = Buffer.concat([
    pbVarint(1, targetUid),
    pbVarint(2, 9),
    pbVarint(3, 1),
    pbVarint(4, 1),
  ]);
  const rawShow = await postEncrypted(sess, '/GetPlayerPersonalShow', showPb);
  const info = parsePlayerPersonalShow(rawShow);
  if (info.ok) {
    try {
      const csPb = Buffer.concat([pbVarint(1, targetUid), pbVarint(2, 1)]);
      const rawCs = await postEncrypted(
        sess,
        '/GetPlayerCSRankingInfoByAccountIDEx',
        csPb
      );
      if (rawCs.length > 0) {
        const outer = decodePb(rawCs);
        const inner = outer.get(1);
        if (Buffer.isBuffer(inner) && inner.length > 0) {
          const d = decodePb(inner);
          info.cs_ranking_extra = {
            account_id: pbInt(d, 1),
            cs_level_or_tier: pbInt(d, 2),
            cs_rank: pbInt(d, 3),
            cs_max_rank: pbInt(d, 4),
            cs_points: pbInt(d, 17),
          };
        }
      }
    } catch {
      // optional CS ranking
    }
  }
  return info;
}

export interface ProfileEntry {
  character_id: number;
  character_name: string;
  level: number;
  skills: number[];
  skill_names: string[];
  is_selected: boolean;
  unlocked_at_utc: string;
}

function parseProfilesResponse(raw: Buffer): ProfileEntry[] {
  const profiles: ProfileEntry[] = [];
  for (const item of decodePbList(raw)) {
    if (item.field === 1 && item.wire === 'bytes') {
      const pf = decodePb(item.value);
      const charId = pbInt(pf, 1);
      const skills: number[] = [];
      for (const sItem of decodePbList(item.value)) {
        if (sItem.field === 5 && sItem.wire === 'bytes') {
          const skD = decodePb(sItem.value);
          const sid = pbInt(skD, 2);
          if (sid) skills.push(sid);
        }
      }
      profiles.push({
        character_id: charId,
        character_name: getCharacterName(charId),
        level: pbInt(pf, 3),
        skills,
        skill_names: skills.map(getSkillName),
        is_selected: pbInt(pf, 6) === 1,
        unlocked_at_utc: fmtUtc(pbInt(pf, 11)),
      });
    }
  }
  return profiles;
}

export async function getAccountSummary(sess: AuthSession) {
  const showPb = Buffer.concat([
    pbVarint(1, sess.accountId),
    pbVarint(2, 9),
    pbVarint(3, 1),
    pbVarint(4, 1),
  ]);
  const rawShow = await postEncrypted(sess, '/GetPlayerPersonalShow', showPb);
  const top = decodePb(rawShow);
  const b = Buffer.isBuffer(top.get(1))
    ? decodePb(top.get(1) as Buffer)
    : new Map();
  const s = Buffer.isBuffer(top.get(9))
    ? decodePb(top.get(9) as Buffer)
    : new Map();
  const prof = Buffer.isBuffer(top.get(2))
    ? decodePb(top.get(2) as Buffer)
    : new Map();

  let creditScore: number | null = null;
  try {
    const rawCs = await postEncrypted(sess, '/GetCreditScoreInfo');
    if (rawCs.length > 0) {
      creditScore = pbInt(decodePb(rawCs), 2, 100);
    }
  } catch {
    // optional
  }

  let profiles: ProfileEntry[] = [];
  try {
    const rawP = await postEncrypted(sess, '/GetProfiles');
    if (rawP.length > 0) profiles = parseProfilesResponse(rawP);
  } catch {
    // optional
  }

  const activeCharId = pbInt(prof, 1);
  return {
    account_id: sess.accountId,
    uid: sess.uid,
    nickname: pbStrVal(b, 3),
    region: pbStrVal(b, 5) || sess.region,
    level: pbInt(b, 6),
    exp: pbInt(b, 7),
    avatar_id: pbInt(b, 12),
    banner_id: pbInt(b, 11),
    likes: pbInt(b, 21),
    br_rank: pbInt(b, 14),
    cs_rank: pbInt(b, 30),
    bio: pbStrVal(s, 9),
    active_character_id: activeCharId,
    active_character_name: getCharacterName(activeCharId),
    credit_score: creditScore,
    unlocked_characters: profiles.length,
    profiles,
  };
}

export async function getAccountInbox(sess: AuthSession) {
  const pb = Buffer.concat([
    pbStr(1, 'en'),
    pbVarint(2, 2),
    pbVarint(3, 1),
    pbVarint(4, 2),
  ]);
  const raw = await postEncrypted(sess, '/GetMailList', pb);
  const mails: Array<{
    mail_id: number;
    title: string;
    body: string;
    sender: string;
    sent_at_utc: string;
  }> = [];
  for (const item of decodePbList(raw)) {
    if (item.field === 1 && item.wire === 'bytes') {
      const mf = decodePb(item.value);
      mails.push({
        mail_id: pbInt(mf, 1),
        title: pbStrVal(mf, 3),
        body: pbStrVal(mf, 4),
        sender: pbStrVal(mf, 5),
        sent_at_utc: fmtUtc(pbInt(mf, 6)),
      });
    }
  }
  return mails;
}

export async function getAccountFriends(sess: AuthSession) {
  const pb = Buffer.concat([pbVarint(1, 1), pbVarint(7, 1), pbVarint(9, 1)]);
  const [rawF, rawReq, rawVis] = await Promise.all([
    postEncrypted(sess, '/GetFriend', pb),
    postEncrypted(sess, '/GetFriendRequestList').catch(() => Buffer.alloc(0)),
    postEncrypted(sess, '/GetVisitors').catch(() => Buffer.alloc(0)),
  ]);
  const friends: Array<{
    account_id: number;
    nickname: string;
    region: string;
    level: number;
    avatar_id: number;
    banner_id: number;
    release_version: string;
  }> = [];
  for (const item of decodePbList(rawF)) {
    if (item.field === 1 && item.wire === 'bytes') {
      const ff = decodePb(item.value);
      friends.push({
        account_id: pbInt(ff, 1),
        nickname: pbStrVal(ff, 3),
        region: pbStrVal(ff, 6),
        level: pbInt(ff, 9),
        avatar_id: pbInt(ff, 22),
        banner_id: pbInt(ff, 23),
        release_version: pbStrVal(ff, 57),
      });
    }
  }
  return {
    friends,
    friend_requests_bytes: rawReq.length,
    visitors_bytes: rawVis.length,
  };
}

export async function getAccountProfiles(sess: AuthSession) {
  const [rawP, rawProf] = await Promise.all([
    postEncrypted(sess, '/GetProfiles'),
    postEncrypted(sess, '/GetAvatarProficiencyInfos').catch(() =>
      Buffer.alloc(0)
    ),
  ]);
  const profIds: number[] = [];
  for (const item of decodePbList(rawProf)) {
    if (item.field === 1 && item.wire === 'bytes') {
      profIds.push(pbInt(decodePb(item.value), 1));
    }
  }
  return {
    profiles: parseProfilesResponse(rawP),
    proficiency_char_ids: profIds,
  };
}

export async function chooseAccountAvatar(
  sess: AuthSession,
  avatarId: number
): Promise<{ ok: boolean; avatar_id: number }> {
  const raw = await postEncrypted(
    sess,
    '/ChooseHeadPic',
    pbVarint(1, avatarId)
  );
  if (raw.length === 0) return { ok: false, avatar_id: 0 };
  const top = decodePb(raw);
  const f1 = top.get(1);
  const inner = Buffer.isBuffer(f1) ? decodePb(f1) : new Map();
  const resId = pbInt(inner, 6);
  return { ok: resId > 0, avatar_id: resId || avatarId };
}

export async function selectAccountLoadout(
  sess: AuthSession,
  charId: number,
  skills?: number[],
  presetName = 'PRESET 1',
  presetSlot = 1
) {
  let skillList = (skills && skills.length > 0 ? skills : [706, 5506, 4806, 4106]).slice(0, 4);
  if (skillList.length === 0) skillList = [706];
  const slotIndices = Buffer.from(skillList.map((_, i) => i));
  const packedSkills = Buffer.concat(skillList.map((s) => encodeVarint(s)));

  const f2Inner = Buffer.concat([
    pbVarint(1, charId),
    pbBytes(2, slotIndices),
    pbBytes(3, packedSkills),
    pbBytes(4, Buffer.from([0, 0, 0, 0])),
  ]);

  const f6Nested: Buffer[] = [
    pbVarint(1, presetSlot),
    pbVarint(2, charId),
    pbBytes(3, pbVarint(2, skillList[0])),
  ];
  for (let i = 1; i < skillList.length; i++) {
    f6Nested.push(
      pbBytes(3, Buffer.concat([pbVarint(1, i), pbVarint(2, skillList[i])]))
    );
  }
  f6Nested.push(pbStr(6, presetName));

  const payload = Buffer.concat([
    pbBytes(1, pbVarint(1, charId)),
    pbBytes(2, f2Inner),
    pbBytes(6, pbBytes(1, Buffer.concat(f6Nested))),
    pbVarint(11, 1),
  ]);

  const raw = await postEncrypted(sess, '/SelectPresetLoadout', payload);
  if (raw.length === 0) {
    return {
      ok: false,
      status: 0,
      character_id: charId,
      character_name: getCharacterName(charId),
      updated_profiles: [],
      reason: 'Server returned empty response (Character/Skills may not be unlocked).',
    };
  }
  const top = decodePb(raw);
  const status = pbInt(top, 1);
  const updated: ProfileEntry[] = [];
  for (const item of decodePbList(raw)) {
    if ((item.field === 2 || item.field === 3) && item.wire === 'bytes') {
      updated.push(...parseProfilesResponse(item.value));
    }
  }
  return {
    ok: status === 1,
    status,
    character_id: charId,
    character_name: getCharacterName(charId),
    updated_profiles: updated,
    reason:
      status !== 1
        ? 'Server rejected loadout switch (make sure Character & Skill IDs are unlocked).'
        : undefined,
  };
}

function parseClaimRewards(raw: Buffer, kind: 'signin' | 'proficiency' | 'spark') {
  const rewards: Array<{ item_id: number; count: number }> = [];
  for (const item of decodePbList(raw)) {
    if (item.wire !== 'bytes') continue;
    const subD = decodePb(item.value);
    if (kind === 'signin' && item.field === 2) {
      const id = pbInt(subD, 2);
      if (id) rewards.push({ item_id: id, count: pbInt(subD, 3, 1) });
    } else if (kind === 'proficiency' && item.field === 1) {
      const rRaw = subD.get(2);
      if (Buffer.isBuffer(rRaw)) {
        const r = decodePb(rRaw);
        rewards.push({ item_id: pbInt(r, 1), count: pbInt(r, 2, 1) });
      }
    } else if (kind === 'spark' && item.field === 12) {
      for (const mItem of decodePbList(item.value)) {
        if (mItem.field === 2 && mItem.wire === 'bytes') {
          const m = decodePb(mItem.value);
          const id = pbInt(m, 2);
          if (id) rewards.push({ item_id: id, count: pbInt(m, 3, 1) });
        }
      }
    }
  }
  return { kind, ok: true, rewards, raw_bytes: raw.length };
}

export async function claimAllAccountRewards(
  sess: AuthSession,
  charId?: number,
  signinDay = 1
) {
  const results: Record<string, unknown> = {};
  try {
    const rawSi = await postEncrypted(
      sess,
      '/ClaimFreshSigninRewards',
      pbVarint(1, signinDay)
    );
    results.fresh_signin = parseClaimRewards(rawSi, 'signin');
  } catch (err) {
    results.fresh_signin = {
      ok: false,
      error: err instanceof Error ? err.message : String(err),
    };
  }

  try {
    const rawSp = await postEncrypted(sess, '/ClaimSpark');
    results.spark = parseClaimRewards(rawSp, 'spark');
  } catch (err) {
    results.spark = {
      ok: false,
      error: err instanceof Error ? err.message : String(err),
    };
  }

  const profClaims: Array<Record<string, unknown>> = [];
  let targetChars: number[] = charId ? [charId] : [];
  if (targetChars.length === 0) {
    try {
      const pinfo = await getAccountProfiles(sess);
      targetChars =
        pinfo.proficiency_char_ids.length > 0
          ? pinfo.proficiency_char_ids
          : pinfo.profiles.map((p) => p.character_id).filter(Boolean);
    } catch {
      targetChars = [];
    }
  }
  for (const cid of targetChars.slice(0, 8)) {
    try {
      const rawPr = await postEncrypted(
        sess,
        '/ClaimAvatarProficiencyAward',
        Buffer.concat([pbVarint(1, cid), pbVarint(2, 1)])
      );
      profClaims.push({
        character_id: cid,
        ...parseClaimRewards(rawPr, 'proficiency'),
      });
    } catch (err) {
      profClaims.push({
        character_id: cid,
        ok: false,
        error: err instanceof Error ? err.message : String(err),
      });
    }
  }
  results.avatar_proficiency = profClaims;
  return results;
}

// ── Likes & Visits Burst Runners ──────────────────────────────────────────────

export async function sendLikeRequest(
  accounts: SavedAccount[],
  targetUid: number,
  serverName: string
): Promise<{
  ok: boolean;
  uid: number;
  server: string;
  playerNickname: string;
  likesBefore: number;
  likesAfter: number;
  likesGiven: number;
  accountsUsed: number;
  error?: string;
}> {
  if (accounts.length === 0) {
    return {
      ok: false,
      uid: targetUid,
      server: serverName,
      playerNickname: '-',
      likesBefore: 0,
      likesAfter: 0,
      likesGiven: 0,
      accountsUsed: 0,
      error: 'No vault accounts available to send likes.',
    };
  }

  // Authenticate up to 25 accounts concurrently for speed
  const batch = accounts.slice(-40).reverse();
  const sessions: AuthSession[] = [];
  const concurrency = 8;
  let idx = 0;
  async function worker() {
    while (idx < batch.length) {
      const acc = batch[idx++];
      try {
        const s = await loginAccount(acc.uid, acc.password);
        sessions.push(s);
      } catch {
        // skip failed token
      }
    }
  }
  await Promise.all(Array.from({ length: Math.min(concurrency, batch.length) }, worker));

  if (sessions.length === 0) {
    return {
      ok: false,
      uid: targetUid,
      server: serverName,
      playerNickname: '-',
      likesBefore: 0,
      likesAfter: 0,
      likesGiven: 0,
      accountsUsed: 0,
      error: 'Could not authenticate any vault accounts against Garena.',
    };
  }

  let playerNickname = '-';
  let likesBefore = 0;
  let likesAfter = 0;

  try {
    const infoBefore = await fetchPlayerInfo(sessions[0], targetUid);
    if (infoBefore.ok && infoBefore.basic_info) {
      playerNickname = infoBefore.basic_info.nickname || '-';
      likesBefore = infoBefore.basic_info.likes || 0;
    }
  } catch {
    // ignore initial fetch error
  }

  const likePb = Buffer.concat([pbVarint(1, targetUid), pbStr(2, serverName)]);
  const encLike = aesEncryptCbc(likePb, AES_KEY, AES_IV);

  let sIdx = 0;
  let ackedCount = 0;
  async function likeWorker() {
    while (sIdx < sessions.length) {
      const s = sessions[sIdx++];
      try {
        const { status } = await httpPost(
          `${s.serverUrl}/LikeProfile`,
          encLike,
          unityHeaders(s.jwtToken),
          8000
        );
        if (status === 200) ackedCount++;
      } catch {
        // ignore individual like failure
      }
    }
  }
  await Promise.all(Array.from({ length: Math.min(12, sessions.length) }, likeWorker));

  try {
    const infoAfter = await fetchPlayerInfo(sessions[0], targetUid);
    if (infoAfter.ok && infoAfter.basic_info) {
      if (playerNickname === '-') {
        playerNickname = infoAfter.basic_info.nickname || '-';
      }
      likesAfter = infoAfter.basic_info.likes || likesBefore;
    }
  } catch {
    likesAfter = likesBefore;
  }

  const likesGiven = Math.max(0, likesAfter - likesBefore);
  return {
    ok: ackedCount > 0 || likesGiven > 0,
    uid: targetUid,
    server: serverName,
    playerNickname,
    likesBefore,
    likesAfter,
    likesGiven,
    accountsUsed: sessions.length,
  };
}

// ── Guild / Clan APIs ─────────────────────────────────────────────────────────

export interface ClanMemberInfo {
  uid: number;
  nickname: string;
  region: string;
  level: number;
  role: number;
  weekly_glory: number;
  total_glory: number;
  contribution: number;
}

export interface LiveClanInfo {
  ok: boolean;
  clan_id: string;
  clan_name: string;
  captain_uid: number;
  level: number;
  capacity: number;
  member_count: number;
  slogan: string;
  region: string;
  honor_points: number;
  total_glory: number;
  weekly_glory: number;
  next_reward_at: number;
  members: ClanMemberInfo[];
  error?: string;
}

export async function requestJoinClan(
  sess: AuthSession,
  clanId: number
): Promise<{ ok: boolean; status: number; detail: string }> {
  const pb = pbVarint(1, clanId);
  const enc = aesEncryptCbc(pb, AES_KEY, AES_IV);
  const { status, data } = await httpPost(
    `${sess.serverUrl}/RequestJoinClan`,
    enc,
    unityHeaders(sess.jwtToken),
    12000
  );
  return {
    ok: status === 200,
    status,
    detail: data.toString('utf8').replace(/[^\x20-\x7e]/g, '').slice(0, 140),
  };
}

function tryDecodeGuildInfoChunk(raw: Buffer, fallbackCid: string, fallbackRegion: string): LiveClanInfo | null {
  for (const off of [0, 64, 48, 32, 16]) {
    if (raw.length <= off + 6) continue;
    const chunk = raw.subarray(off);
    try {
      const root = decodePb(chunk);
      const giRaw = root.get(1);
      if (!Buffer.isBuffer(giRaw)) continue;
      const gi = decodePb(giRaw);
      const clanId = pbInt(gi, 1);
      const clanName = pbStrVal(gi, 2);
      if (!clanName && !clanId) continue;

      const members: ClanMemberInfo[] = [];
      for (const item of decodePbList(chunk)) {
        if (item.field === 2 && item.wire === 'bytes') {
          const m = decodePb(item.value);
          const basicRaw = m.get(1);
          const basic = Buffer.isBuffer(basicRaw) ? decodePb(basicRaw) : new Map();
          const mUid = pbInt(basic, 1);
          if (!mUid) continue;
          const weekly = pbInt(m, 10);
          const total = pbInt(m, 11);
          const contrib = pbInt(m, 13);
          members.push({
            uid: mUid,
            nickname: pbStrVal(basic, 3) || `Player_${String(mUid).slice(-4)}`,
            region: pbStrVal(basic, 5) || fallbackRegion,
            level: pbInt(basic, 6, 1),
            role: pbInt(m, 4, 0),
            weekly_glory: weekly || contrib || total,
            total_glory: total,
            contribution: contrib,
          });
        }
      }

      return {
        ok: true,
        clan_id: String(clanId || fallbackCid),
        clan_name: clanName || `Guild ${fallbackCid}`,
        captain_uid: pbInt(gi, 4),
        level: pbInt(gi, 5, 1),
        capacity: pbInt(gi, 6, 55),
        member_count: pbInt(gi, 7, members.length),
        slogan: pbStrVal(gi, 12) || pbStrVal(gi, 11) || '',
        region: pbStrVal(gi, 13) || fallbackRegion,
        honor_points: pbInt(gi, 39),
        total_glory: pbInt(gi, 36),
        weekly_glory: pbInt(gi, 37),
        next_reward_at: pbInt(root, 4),
        members,
      };
    } catch {
      // try next offset
    }
  }
  return null;
}

export async function fetchClanInfoLive(
  sess: AuthSession,
  clanId: number
): Promise<LiveClanInfo> {
  const pb = Buffer.concat([pbVarint(1, clanId), pbVarint(2, 1)]);
  const enc = aesEncryptCbc(pb, AES_KEY, AES_IV);
  const res = await httpPost(
    `${sess.serverUrl}/GetClanMainPageInfo`,
    enc,
    unityHeaders(sess.jwtToken),
    15000
  );
  if (res.status !== 200 || res.data.length < 10) {
    return {
      ok: false,
      clan_id: String(clanId),
      clan_name: `Guild ${clanId}`,
      captain_uid: 0,
      level: 1,
      capacity: 55,
      member_count: 0,
      slogan: '',
      region: sess.region,
      honor_points: 0,
      total_glory: 0,
      weekly_glory: 0,
      next_reward_at: 0,
      members: [],
      error: `GetClanMainPageInfo HTTP ${res.status}`,
    };
  }
  const parsed = tryDecodeGuildInfoChunk(res.data, String(clanId), sess.region);
  if (!parsed) {
    return {
      ok: false,
      clan_id: String(clanId),
      clan_name: `Guild ${clanId}`,
      captain_uid: 0,
      level: 1,
      capacity: 55,
      member_count: 0,
      slogan: '',
      region: sess.region,
      honor_points: 0,
      total_glory: 0,
      weekly_glory: 0,
      next_reward_at: 0,
      members: [],
      error: 'Unable to decode GuildInfoResponse payload.',
    };
  }
  return parsed;
}

