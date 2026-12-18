import { EventEmitter } from 'events';
import dgram from 'dgram';
import net from 'net';
import {
  AES_IV,
  AES_KEY,
  COUNTRY_CODE,
  MATCH_MODE_PRESETS,
  MatchModeKey,
  OB55_1D19_HELLO_HEX,
  OB55_1D19_INIT_HEX,
  OB55_CLIENT_RPT_465_HEX,
  OB55_CLIENT_RPT11_HEX,
  OB55_MATCH_ENV_HEX,
  OB55_MATCH_TAIL20_HEX,
  OB55_SQUAD_ENV_HEX,
} from './constants.ts';
import { getProtocolConfig } from './protocolConfig.ts';
import {
  aesEncryptCbc,
  buildC2sMove2001,
  buildMatchLoadingPayload,
  buildUdpPacket,
  decodePb,
  decodePbList,
  decodeUdpS2c,
  encodeVarint,
  parseS2cDamage2010,
  parseS2cEntities,
  pbBytes,
  pbInt,
  pbStr,
  pbStrVal,
  pbVarint,
} from './ffCrypto.ts';
import {
  AuthSession,
  chooseNewbieChoice,
  fetchPlayerInfo,
  guestOAuthGrant,
  loginAccount,
  majorRegister,
  registerGarenaGuest,
  updateBio,
} from './ffClient.ts';
import {
  addOrUpdateAccount,
  appendLog,
  loadAccounts,
  loadConfig,
  loadSessionRecord,
  nextVoiraNum,
  formatVoiraSerial,
  saveConfig,
  saveSessionRecord,
  SavedAccount,
} from './store.ts';

// ── TCP Packet Framing ────────────────────────────────────────────────────────

export function parseHostPort(addr: string): { host: string; port: number } {
  const idx = addr.lastIndexOf(':');
  return {
    host: addr.slice(0, idx).trim(),
    port: Number(addr.slice(idx + 1).trim()),
  };
}

export function buildC2sFrame(msgId: number, payload: Buffer, protoFlag = 0x19): Buffer {
  const hdr = Buffer.alloc(6);
  hdr[0] = msgId & 0xff;
  hdr[1] = protoFlag & 0xff;
  hdr.writeUInt32BE(payload.length, 2);
  return Buffer.concat([hdr, payload]);
}

export function buildEncryptedC2sFrame(
  msgId: number,
  pbPayload: Buffer,
  tcpKey: Buffer,
  tcpIv: Buffer
): Buffer {
  return buildC2sFrame(msgId, aesEncryptCbc(pbPayload, tcpKey, tcpIv), 0x19);
}

export function buildAuthPacket(opts: {
  accountId: number;
  jwtToken: string;
  tcpKey: Buffer;
  tcpIv: Buffer;
  isChat?: boolean;
  loginTs?: number;
  authCmd?: number;
}): Buffer {
  const ts = opts.loginTs ?? Math.floor(Date.now() / 1000);
  const encJwt = aesEncryptCbc(
    Buffer.from(opts.jwtToken, 'utf8'),
    opts.tcpKey,
    opts.tcpIv
  );
  if (opts.isChat) {
    const cmd = opts.authCmd ?? 0x8f;
    const hdr = Buffer.alloc(18);
    hdr[0] = cmd & 0xff;
    hdr[1] = 0x19;
    hdr.writeBigUInt64BE(BigInt(opts.accountId), 2);
    hdr.writeUInt32BE(ts >>> 0, 10);
    hdr.writeUInt16BE(0, 14);
    hdr.writeUInt16BE(encJwt.length, 16);
    return Buffer.concat([hdr, encJwt]);
  }
  const cmd = opts.authCmd ?? 0x85;
  const hdr = Buffer.alloc(22);
  hdr[0] = cmd & 0xff;
  hdr[1] = 0x19;
  hdr.writeBigUInt64BE(BigInt(opts.accountId), 2);
  hdr.writeUInt32BE(ts >>> 0, 10);
  hdr.writeUInt32BE(0, 14);
  hdr.writeUInt32BE(encJwt.length, 18);
  return Buffer.concat([hdr, encJwt]);
}

export function buildHeartbeat1dFrame(tcpKey: Buffer, tcpIv: Buffer): Buffer {
  const pb = Buffer.concat([
    pbVarint(1, 6),
    pbBytes(
      2,
      Buffer.concat([
        pbVarint(1, 3),
        pbStr(2, getProtocolConfig().client_version_code),
        pbVarint(3, 2),
        pbVarint(4, 1),
      ])
    ),
  ]);
  return buildEncryptedC2sFrame(0x1d, pb, tcpKey, tcpIv);
}

export function buildSquadCreatePb(modeByte = 1, squadMode = 3, subMode = 1): Buffer {
  const tail = Buffer.from(
    OB55_MATCH_TAIL20_HEX.replace(/a201/g, 'c201'),
    'hex'
  );
  return Buffer.concat([
    pbVarint(1, 1),
    pbBytes(
      2,
      Buffer.concat([
        pbBytes(2, Buffer.from([modeByte & 0xff])),
        pbVarint(3, subMode),
        pbVarint(4, squadMode),
        pbStr(5, 'en'),
        pbBytes(
          8,
          Buffer.concat([pbStr(1, 'IDC1'), pbVarint(2, 70), pbStr(3, COUNTRY_CODE)])
        ),
        pbBytes(
          8,
          Buffer.concat([pbStr(1, 'IDC2'), pbVarint(2, 130), pbStr(3, COUNTRY_CODE)])
        ),
        pbBytes(
          8,
          Buffer.concat([pbStr(1, 'IDC3'), pbVarint(2, 140), pbStr(3, COUNTRY_CODE)])
        ),
        pbVarint(9, 1),
        pbBytes(10, Buffer.from('0107090a0b12191a202729', 'hex')),
        pbVarint(11, 1),
        pbVarint(13, 1),
        pbBytes(14, Buffer.from(OB55_SQUAD_ENV_HEX, 'hex')),
        pbVarint(19, 329),
        pbBytes(21, Buffer.from('374f5219', 'hex')),
        tail,
      ])
    ),
  ]);
}

function buildMatchStartPb(
  modeByte = 1,
  subMode = 15,
  queueType = 6
): Buffer {
  return Buffer.concat([
    pbVarint(1, 1),
    pbBytes(
      2,
      Buffer.concat([
        pbBytes(1, Buffer.from([modeByte & 0xff])),
        pbVarint(2, subMode),
        pbBytes(
          7,
          Buffer.concat([pbStr(1, 'IDC1'), pbVarint(2, 75), pbStr(3, COUNTRY_CODE)])
        ),
        pbBytes(
          7,
          Buffer.concat([pbStr(1, 'IDC2'), pbVarint(2, 130), pbStr(3, COUNTRY_CODE)])
        ),
        pbBytes(
          7,
          Buffer.concat([pbStr(1, 'IDC3'), pbVarint(2, 140), pbStr(3, COUNTRY_CODE)])
        ),
        pbVarint(8, queueType),
        pbBytes(9, Buffer.from('0107090a0b12191a202729', 'hex')),
        pbVarint(11, 1),
        pbBytes(12, Buffer.from(OB55_MATCH_ENV_HEX, 'hex')),
        Buffer.from(OB55_MATCH_TAIL20_HEX, 'hex'),
      ])
    ),
  ]);
}

interface ParsedSquadMember {
  account_id: number;
  nickname: string;
  region: string;
  level: number;
  avatar_id: number;
  character_id: number;
}

function parseSquadMembers(body: Buffer): ParsedSquadMember[] {
  const members: ParsedSquadMember[] = [];
  for (const item of decodePbList(body)) {
    if (item.field === 6 && item.wire === 'bytes') {
      const mf = decodePb(item.value);
      members.push({
        account_id: pbInt(mf, 1),
        nickname: pbStrVal(mf, 2),
        region: pbStrVal(mf, 3),
        character_id: pbInt(mf, 6),
        level: pbInt(mf, 7),
        avatar_id: pbInt(mf, 10),
      });
    }
  }
  return members;
}

export interface ParsedTcpFrame {
  frame_type: number;
  sub?: number;
  squad?: {
    event: string;
    sub: number;
    team_code?: string;
    members?: ParsedSquadMember[];
    error_code?: number;
  };
  match?: {
    event: string;
    sub: number;
    match_id?: number;
    udp_server?: string;
    udp_key_hex?: string;
    match_jwt?: string;
    mode_byte?: number;
    sub_mode?: number;
    queue_type?: number;
    f21?: number;
    mask?: string;
    error_code?: number;
  };
}

export class TcpFrameReader {
  private buf = Buffer.alloc(0);

  feed(chunk: Buffer): ParsedTcpFrame[] {
    this.buf = Buffer.concat([this.buf, chunk]);
    const out: ParsedTcpFrame[] = [];
    while (this.buf.length >= 5) {
      const msgType = this.buf[0];
      const ln = (this.buf[2] << 16) | (this.buf[3] << 8) | this.buf[4];
      if (ln > 2_000_000) {
        this.buf = this.buf.subarray(1);
        continue;
      }
      const total = 5 + ln;
      if (this.buf.length < total) break;
      const body = this.buf.subarray(5, total);
      this.buf = this.buf.subarray(total);

      const entry: ParsedTcpFrame = { frame_type: msgType };
      if ([0x03, 0x05, 0x08, 0x0a, 0x0d, 0x0e, 0x12, 0x19, 0x1d, 0x27, 0x28].includes(msgType)) {
        try {
          const pbMap = decodePb(body);
          const sub = pbInt(pbMap, 4);
          entry.sub = sub;
          const f5 = pbMap.get(5);
          const f3 = pbMap.get(3);
          if (msgType === 0x05) {
            if (Buffer.isBuffer(f5)) {
              const p5 = decodePb(f5);
              if (sub === 6 || sub === 8 || sub === 58) {
                const f3Inner = p5.get(3);
                const innerRaw = Buffer.isBuffer(f3Inner) ? f3Inner : f5;
                const inner = Buffer.isBuffer(f3Inner) ? decodePb(f3Inner) : p5;
                const members = parseSquadMembers(innerRaw);
                entry.squad = {
                  event: 'SQUAD_UPDATE',
                  sub,
                  team_code: pbStrVal(inner, 11),
                  members: members.length > 0 ? members : parseSquadMembers(f5),
                };
              } else if (sub === 10) {
                const f1Inner = p5.get(1);
                const innerRaw = Buffer.isBuffer(f1Inner) ? f1Inner : f5;
                const inner = Buffer.isBuffer(f1Inner) ? decodePb(f1Inner) : p5;
                entry.squad = {
                  event: 'SQUAD_MATCH_ACK',
                  sub,
                  team_code: pbStrVal(inner, 11),
                  members: parseSquadMembers(innerRaw),
                };
              } else if (sub === 71 && Buffer.isBuffer(p5.get(13))) {
                const f13 = p5.get(13) as Buffer;
                const members: ParsedSquadMember[] = [];
                for (const item of decodePbList(f13)) {
                  if (item.field === 8 && item.wire === 'bytes') {
                    const aid = pbInt(decodePb(item.value), 1);
                    if (aid) {
                      members.push({
                        account_id: aid,
                        nickname: '',
                        region: '',
                        level: 0,
                        avatar_id: 0,
                        character_id: 0,
                      });
                    }
                  }
                }
                entry.squad = { event: 'SQUAD_MEMBER_SYNC', sub, members };
              } else if (sub === 13) {
                entry.squad = { event: 'SQUAD_LEFT', sub };
              } else {
                entry.squad = {
                  event: sub === 1 ? 'SQUAD_CREATED' : `SQUAD_SUB_${sub}`,
                  sub,
                  team_code: pbStrVal(p5, 11),
                  members: parseSquadMembers(f5),
                };
              }
            } else if (typeof f3 === 'number' && f3 !== 0) {
              entry.squad = { event: 'SQUAD_ERROR', sub, error_code: f3 };
            }
          } else if (msgType === 0x03) {
            if (Buffer.isBuffer(f5)) {
              const p5 = decodePb(f5);
              if (sub === 5) {
                entry.match = {
                  event: 'MATCH_FOUND',
                  sub,
                  match_id: pbInt(p5, 1),
                  udp_server: pbStrVal(p5, 2),
                  udp_key_hex: pbStrVal(p5, 3),
                  match_jwt: pbStrVal(p5, 4),
                  mode_byte: pbInt(p5, 6, 1),
                  sub_mode: pbInt(p5, 7, 15),
                  queue_type: pbInt(p5, 8, 6),
                  f21: pbInt(p5, 21, 0),
                  mask: pbStrVal(p5, 42) || '01324',
                };
              } else if (sub === 11) {
                entry.match = {
                  event: 'QUEUE_ENTERED',
                  sub,
                  sub_mode: pbInt(p5, 2),
                  queue_type: pbInt(p5, 4),
                };
              } else {
                entry.match = { event: `MATCH_SUB_${sub}`, sub };
              }
            } else if (sub === 14) {
              entry.match = { event: 'QUEUE_REJECTED_14', sub: 14 };
            } else if (typeof f3 === 'number' && f3 !== 0) {
              entry.match = { event: 'MATCH_ERROR', sub, error_code: f3 };
            }
          }
        } catch {
          // ignore malformed subframes
        }
      }
      out.push(entry);
    }
    return out;
  }
}

// ── Live Bot Controller State & Jobs ──────────────────────────────────────────

export interface BotStateSnapshot {
  running: boolean;
  phase: 'idle' | 'starting' | 'lobby' | 'queue' | 'in_match';
  ff_uid: string;
  ff_nickname: string;
  account_id: number;
  region: string;
  team_code: string;
  lobby_tcp: string;
  chat_tcp: string;
  mode: MatchModeKey;
  auto_start: boolean;
  damage_escape: boolean;
  members: string[];
  teammates: number;
  queue: boolean;
  bot_level: number;
  matches_played: number;
  match_id: number;
  own_slot: number | null;
  move_mode: string;
  xyz: [number, number, number];
  zone: [number, number];
  zone_dist: number;
  entities: number;
  tracked_entities: Array<{ slot: number; x: number; y: number; z: number }>;
  locked_slot: number | null;
  damage_hits: number;
  damage_total: number;
  moves: number;
  s2c: number;
  acks: number;
  last_error: string;
  guest_job: {
    running: boolean;
    infinite: boolean;
    target_count: number;
    created_count: number;
    latest_nickname: string;
    last_error: string;
  };
  visit_job: {
    running: boolean;
    target_uid: string;
    player_name: string;
    done: number;
    total: number;
    ok: number;
    elapsed_sec: number;
  };
  spam_job: {
    running: boolean;
    target_uid: string;
    threads: number;
    sent: number;
    ok: number;
    last_status: string;
  };
}

class VoiraEngine extends EventEmitter {
  private state: BotStateSnapshot;
  private lobbySock: net.Socket | null = null;
  private chatSock: net.Socket | null = null;
  private udpSock: dgram.Socket | null = null;
  private activeSess: AuthSession | null = null;
  private botAbort = false;
  private guestAbort = false;
  private visitAbort = false;
  private spamAbort = false;
  private hbTimer: NodeJS.Timeout | null = null;
  private mrpcsTimer: NodeJS.Timeout | null = null;
  private udpLoopTimers: NodeJS.Timeout[] = [];
  private teammateIds: number[] = [];

  constructor() {
    super();
    const cfg = loadConfig();
    const sessRec = loadSessionRecord();
    this.state = {
      running: false,
      phase: 'idle',
      ff_uid: cfg.ff_uid,
      ff_nickname: cfg.ff_nickname,
      account_id: sessRec?.account_id || 0,
      region: sessRec?.region || 'BD',
      team_code: '',
      lobby_tcp: sessRec?.lobby_tcp || '',
      chat_tcp: sessRec?.chat_tcp || '',
      mode: cfg.mode || 'br',
      auto_start: cfg.auto_start,
      damage_escape: cfg.damage_escape,
      members: [],
      teammates: 0,
      queue: false,
      bot_level: cfg.bot_level,
      matches_played: cfg.matches_played,
      match_id: 0,
      own_slot: null,
      move_mode: '-',
      xyz: [0, 15000, 0],
      zone: [0, 0],
      zone_dist: 0,
      entities: 0,
      tracked_entities: [],
      locked_slot: null,
      damage_hits: 0,
      damage_total: 0,
      moves: 0,
      s2c: 0,
      acks: 0,
      last_error: '',
      guest_job: {
        running: false,
        infinite: false,
        target_count: 0,
        created_count: 0,
        latest_nickname: '',
        last_error: '',
      },
      visit_job: {
        running: false,
        target_uid: '',
        player_name: '',
        done: 0,
        total: 0,
        ok: 0,
        elapsed_sec: 0,
      },
      spam_job: {
        running: false,
        target_uid: '',
        threads: 8,
        sent: 0,
        ok: 0,
        last_status: 'Idle',
      },
    };
  }

  getState(): BotStateSnapshot {
    return this.state;
  }

  private patchState(patch: Partial<BotStateSnapshot>): void {
    this.state = { ...this.state, ...patch };
    this.emit('state', this.state);
  }

  private log(msg: string): void {
    const line = appendLog(msg);
    this.emit('log', line);
  }

  setCredentials(uid: string, password: string, nickname = ''): BotStateSnapshot {
    const cfg = loadConfig();
    const accounts = loadAccounts();
    const found = accounts.find((a) => String(a.uid) === String(uid).trim());
    const resolvedNick = nickname || found?.nickname || uid.trim();
    const nextCfg = {
      ...cfg,
      ff_uid: uid.trim(),
      ff_password: password.trim(),
      ff_nickname: resolvedNick,
    };
    saveConfig(nextCfg);
    this.patchState({
      ff_uid: nextCfg.ff_uid,
      ff_nickname: nextCfg.ff_nickname,
      account_id: found?.account_id || this.state.account_id,
    });
    this.log(`[AUTH] Active bot account set -> ${resolvedNick} (UID ${nextCfg.ff_uid})`);
    return this.state;
  }

  updateSettings(opts: {
    mode?: MatchModeKey;
    auto_start?: boolean;
    damage_escape?: boolean;
  }): BotStateSnapshot {
    const cfg = loadConfig();
    const nextCfg = {
      ...cfg,
      mode: opts.mode ?? cfg.mode,
      auto_start: opts.auto_start ?? cfg.auto_start,
      damage_escape: opts.damage_escape ?? cfg.damage_escape,
    };
    saveConfig(nextCfg);
    this.patchState({
      mode: nextCfg.mode,
      auto_start: nextCfg.auto_start,
      damage_escape: nextCfg.damage_escape,
    });
    this.log(
      `[CFG] Mode=${nextCfg.mode.toUpperCase()} | AutoStart=${nextCfg.auto_start ? 'ON' : 'OFF'} | DmgEscape=${nextCfg.damage_escape ? 'ON' : 'OFF'}`
    );
    return this.state;
  }

  // ── Start / Stop FF TCP Lobby & UDP Match Bot ───────────────────────────────

  async startBot(freshLogin = false): Promise<{ ok: boolean; message: string }> {
    if (this.state.running) {
      return { ok: false, message: 'Bot is already running.' };
    }
    const cfg = loadConfig();
    if (!cfg.ff_uid || !cfg.ff_password) {
      const accounts = loadAccounts();
      const latest = accounts[accounts.length - 1];
      if (!latest) {
        return {
          ok: false,
          message: 'No Guest Account configured. Create or select one from the Vault first.',
        };
      }
      this.setCredentials(latest.uid, latest.password, latest.nickname);
    }

    const activeCfg = loadConfig();
    this.botAbort = false;
    this.teammateIds = [];
    this.patchState({
      running: true,
      phase: 'starting',
      team_code: '',
      members: [],
      teammates: 0,
      queue: false,
      last_error: '',
      moves: 0,
      s2c: 0,
      acks: 0,
      damage_hits: 0,
      damage_total: 0,
      move_mode: '-',
      tracked_entities: [],
    });

    this.runBotLifecycle(activeCfg.ff_uid, activeCfg.ff_password, freshLogin).catch(
      (err) => {
        const msg = err instanceof Error ? err.message : String(err);
        this.log(`[ERR] Bot error: ${msg}`);
        this.patchState({
          running: false,
          phase: 'idle',
          team_code: '',
          last_error: msg,
        });
      }
    );

    return { ok: true, message: 'Starting Free Fire TCP Lobby session...' };
  }

  stopBot(): { ok: boolean; message: string } {
    if (!this.state.running) {
      return { ok: false, message: 'Bot is already stopped.' };
    }
    this.botAbort = true;
    this.cleanupSockets();
    this.patchState({
      running: false,
      phase: 'idle',
      team_code: '',
      queue: false,
      members: [],
      teammates: 0,
    });
    this.log('[BOT] Stopped cleanly and returned to IDLE.');
    return { ok: true, message: 'Bot stopped cleanly.' };
  }

  private cleanupSockets(): void {
    if (this.hbTimer) {
      clearInterval(this.hbTimer);
      this.hbTimer = null;
    }
    if (this.mrpcsTimer) {
      clearInterval(this.mrpcsTimer);
      this.mrpcsTimer = null;
    }
    for (const t of this.udpLoopTimers) {
      clearInterval(t);
    }
    this.udpLoopTimers = [];

    if (this.activeSess && this.lobbySock && !this.lobbySock.destroyed) {
      try {
        const leavePb = Buffer.concat([
          pbVarint(1, 7),
          pbBytes(2, pbVarint(1, this.activeSess.accountId)),
        ]);
        this.lobbySock.write(
          buildEncryptedC2sFrame(
            0x05,
            leavePb,
            this.activeSess.sessionBlobF22,
            this.activeSess.sessionBlobF23
          )
        );
      } catch {
        // ignore
      }
    }
    try {
      this.lobbySock?.destroy();
    } catch {
      // ignore
    }
    try {
      this.chatSock?.destroy();
    } catch {
      // ignore
    }
    try {
      this.udpSock?.close();
    } catch {
      // ignore
    }
    this.lobbySock = null;
    this.chatSock = null;
    this.udpSock = null;
  }

  private async connectTcpSocket(
    host: string,
    port: number,
    initialData: Buffer,
    timeoutMs = 7000
  ): Promise<{ sock: net.Socket; reader: TcpFrameReader; firstFrames: ParsedTcpFrame[] }> {
    return new Promise((resolve, reject) => {
      const sock = net.createConnection({ host, port });
      const reader = new TcpFrameReader();
      let settled = false;

      const timer = setTimeout(() => {
        if (!settled) {
          settled = true;
          sock.destroy();
          reject(new Error(`TCP timeout connecting to ${host}:${port}`));
        }
      }, timeoutMs);

      sock.once('connect', () => {
        sock.write(initialData);
      });

      const onData = (chunk: Buffer) => {
        const frames = reader.feed(chunk);
        if (!settled && frames.length > 0) {
          settled = true;
          clearTimeout(timer);
          sock.off('data', onData);
          resolve({ sock, reader, firstFrames: frames });
        }
      };
      sock.on('data', onData);

      sock.once('error', (err) => {
        if (!settled) {
          settled = true;
          clearTimeout(timer);
          reject(err);
        }
      });

      sock.once('close', () => {
        if (!settled) {
          settled = true;
          clearTimeout(timer);
          reject(new Error(`Connection closed by ${host}:${port}`));
        }
      });
    });
  }

  private async runBotLifecycle(
    uid: string,
    password: string,
    freshLogin: boolean
  ): Promise<void> {
    this.log(`[BOT] Authenticating UID=${uid} (${this.state.mode.toUpperCase()})...`);
    const sess = await loginAccount(uid, password, {
      freshLogin,
      needTcp: true,
    });
    if (this.botAbort) return;

    this.activeSess = sess;
    this.patchState({
      account_id: sess.accountId,
      region: sess.region,
      lobby_tcp: sess.lobbyTcp,
      chat_tcp: sess.chatTcp,
    });
    this.log(
      `[AUTH] Connected -> ID=${sess.accountId} | Region=${sess.region} | Lobby=${sess.lobbyTcp}`
    );

    const { host: lHost, port: lPort } = parseHostPort(sess.lobbyTcp);
    const key = sess.sessionBlobF22;
    const iv = sess.sessionBlobF23;
    const ts = sess.loginTs || Math.floor(Date.now() / 1000);
    const rptBytes = Buffer.from(OB55_CLIENT_RPT_465_HEX, 'hex');
    const rpt11Bytes = Buffer.from(OB55_CLIENT_RPT11_HEX, 'hex');
    const mrpcsInitBytes = Buffer.from(OB55_1D19_INIT_HEX, 'hex');

    let connectedLobby: {
      sock: net.Socket;
      reader: TcpFrameReader;
    } | null = null;
    let lastConnErr = '';

    for (const cmd of [0x85, 0x75, 0x84, 0x6d, 0x8e]) {
      if (this.botAbort) return;
      try {
        const pktAuth = buildAuthPacket({
          accountId: sess.accountId,
          jwtToken: sess.jwtToken,
          tcpKey: key,
          tcpIv: iv,
          isChat: false,
          loginTs: ts,
          authCmd: cmd,
        });
        const pkt18 = buildEncryptedC2sFrame(
          0x18,
          Buffer.concat([pbVarint(1, 2), pbBytes(2, pbVarint(2, ts + 1))]),
          key,
          iv
        );
        const pkt282 = buildEncryptedC2sFrame(
          0x28,
          Buffer.concat([pbVarint(1, 2), pbBytes(2, pbBytes(1, rptBytes))]),
          key,
          iv
        );
        const pkt2811 = buildEncryptedC2sFrame(0x28, rpt11Bytes, key, iv);
        const pkt1d6 = buildHeartbeat1dFrame(key, iv);

        const conn = await this.connectTcpSocket(
          lHost,
          lPort,
          Buffer.concat([pktAuth, pkt18, pkt282, pkt2811, pkt1d6]),
          5000
        );
        connectedLobby = { sock: conn.sock, reader: conn.reader };
        break;
      } catch (err) {
        lastConnErr = err instanceof Error ? err.message : String(err);
      }
    }

    if (!connectedLobby) {
      throw new Error(`Lobby TCP auth failed (${sess.lobbyTcp}): ${lastConnErr}`);
    }

    this.lobbySock = connectedLobby.sock;
    const lobbyReader = connectedLobby.reader;

    const pkt037 = buildEncryptedC2sFrame(
      0x03,
      Buffer.concat([
        pbVarint(1, 7),
        pbBytes(2, Buffer.concat([pbStr(2, 'en'), pbBytes(3, rptBytes)])),
      ]),
      key,
      iv
    );
    const pkt0e = buildEncryptedC2sFrame(0x0e, pbVarint(1, 32), key, iv);
    const pkt0567 = buildEncryptedC2sFrame(
      0x05,
      Buffer.concat([
        pbVarint(1, 67),
        pbBytes(
          2,
          Buffer.concat([
            pbStr(1, 'en'),
            pbVarint(6, 301),
            pbVarint(10, 1),
            pbVarint(12, 1),
            pbStr(13, ''),
            pbStr(14, ''),
            pbBytes(18, Buffer.concat([pbVarint(1, 2), pbVarint(2, 4)])),
          ])
        ),
      ]),
      key,
      iv
    );
    const pkt1d1 = buildEncryptedC2sFrame(0x1d, mrpcsInitBytes, key, iv);
    this.lobbySock.write(Buffer.concat([pkt037, pkt0e, pkt0567, pkt1d1]));

    // Create Squad & wait for Team Code
    const sqM = this.state.mode === 'cs' ? 11 : 1;
    const sqS = this.state.mode === 'cs' ? 43 : 1;
    this.lobbySock.write(
      buildEncryptedC2sFrame(0x05, buildSquadCreatePb(sqM, 3, sqS), key, iv)
    );

    let joinTriggered = false;

    this.lobbySock.on('data', (chunk: Buffer) => {
      const frames = lobbyReader.feed(chunk);
      for (const fr of frames) {
        if (fr.squad) {
          const sq = fr.squad;
          if (sq.team_code && sq.team_code !== this.state.team_code) {
            this.patchState({
              phase: 'lobby',
              team_code: sq.team_code,
            });
            this.log(`[TEAM] Bot ONLINE | Team Code: ${sq.team_code}`);
            saveSessionRecord({
              account_id: sess.accountId,
              region: sess.region,
              team_code: sq.team_code,
              lobby_tcp: sess.lobbyTcp,
              chat_tcp: sess.chatTcp,
              squad_info: sq,
              events: [sq],
            });
          }
          if (sq.members && sq.members.length > 0) {
            this.teammateIds = sq.members
              .map((m) => m.account_id)
              .filter((id) => id && id !== sess.accountId);
            const names = sq.members.map(
              (m) => `${m.nickname || m.account_id} (Lv.${m.level || 0})`
            );
            const selfMember = sq.members.find(
              (m) => m.account_id === sess.accountId
            );
            if (selfMember?.level) {
              const cfg = loadConfig();
              saveConfig({ ...cfg, bot_level: selfMember.level });
            }
            this.patchState({
              members: names,
              teammates: this.teammateIds.length,
              bot_level: selfMember?.level || this.state.bot_level,
            });
            this.log(
              `[SQUAD] ${sq.event} (${names.length} members): ${names.join(', ')}`
            );
            if (this.state.auto_start && !joinTriggered && this.teammateIds.length > 0) {
              joinTriggered = true;
              this.log('[AUTO] Teammate joined — auto-starting match in 2.5s...');
              setTimeout(() => {
                if (!this.botAbort && this.state.phase === 'lobby') {
                  this.startMatch();
                }
              }, 2500);
            }
          }
        }
        if (fr.match) {
          const mt = fr.match;
          if (mt.event === 'QUEUE_ENTERED') {
            this.patchState({ phase: 'queue', queue: true });
            this.log('[MATCH] Squad entered matchmaking queue...');
          } else if (mt.event === 'QUEUE_REJECTED_14' || mt.event === 'MATCH_ERROR') {
            this.patchState({ phase: 'lobby', queue: false });
            this.log(`[MATCH] Queue notice: ${mt.event} (code=${mt.error_code ?? mt.sub})`);
          } else if (
            mt.event === 'MATCH_FOUND' &&
            mt.udp_server &&
            mt.udp_key_hex
          ) {
            const cfg = loadConfig();
            const nextPlayed = (cfg.matches_played || 0) + 1;
            saveConfig({ ...cfg, matches_played: nextPlayed });
            this.patchState({
              phase: 'in_match',
              queue: false,
              match_id: mt.match_id || 0,
              matches_played: nextPlayed,
            });
            this.log(
              `[MATCH FOUND] id=${mt.match_id} | udp=${mt.udp_server} | mask=${mt.mask}`
            );
            this.startUdpMatchLoop(sess, {
              matchId: mt.match_id || 0,
              udpServer: mt.udp_server,
              udpKeyHex: mt.udp_key_hex,
              matchJwt: mt.match_jwt || '',
              modeByte: mt.mode_byte ?? 1,
              subMode: mt.sub_mode ?? 15,
              queueType: mt.queue_type ?? 6,
              f21: mt.f21 ?? 0,
              mask: mt.mask || '01324',
            });
          }
        }
      }
    });

    this.lobbySock.on('close', () => {
      if (!this.botAbort && this.state.running) {
        this.log('[LOBBY] TCP connection closed by remote server.');
        this.stopBot();
      }
    });

    this.lobbySock.on('error', (err) => {
      if (!this.botAbort) {
        this.log(`[LOBBY] Socket error: ${err.message}`);
        this.patchState({ last_error: err.message });
      }
    });

    // Heartbeat & MRPCS keepalive
    this.hbTimer = setInterval(() => {
      if (this.lobbySock && !this.lobbySock.destroyed) {
        this.lobbySock.write(Buffer.from([0x02, 0x19]));
      }
    }, 5000);

    const mrpcsHello = Buffer.from(OB55_1D19_HELLO_HEX, 'hex');
    this.mrpcsTimer = setInterval(() => {
      if (this.lobbySock && !this.lobbySock.destroyed) {
        this.lobbySock.write(buildEncryptedC2sFrame(0x1d, mrpcsHello, key, iv));
        this.lobbySock.write(buildHeartbeat1dFrame(key, iv));
      }
    }, 12000);
  }

  newTeamCode(): { ok: boolean; message: string } {
    if (!this.state.running || !this.lobbySock || !this.activeSess) {
      return { ok: false, message: 'Start the Bot first before cycling Team Code.' };
    }
    const sess = this.activeSess;
    const key = sess.sessionBlobF22;
    const iv = sess.sessionBlobF23;
    const leavePb = Buffer.concat([
      pbVarint(1, 7),
      pbBytes(2, pbVarint(1, sess.accountId)),
    ]);
    this.lobbySock.write(buildEncryptedC2sFrame(0x05, leavePb, key, iv));
    setTimeout(() => {
      if (this.lobbySock && !this.lobbySock.destroyed) {
        const sqM = this.state.mode === 'cs' ? 11 : 1;
        const sqS = this.state.mode === 'cs' ? 43 : 1;
        this.lobbySock.write(
          buildEncryptedC2sFrame(0x05, buildSquadCreatePb(sqM, 3, sqS), key, iv)
        );
      }
    }, 350);
    this.log('[TEAM] Generating new Squad & Team Code...');
    return { ok: true, message: 'New Team Code requested.' };
  }

  startMatch(): { ok: boolean; message: string } {
    if (!this.state.running || !this.lobbySock || !this.activeSess) {
      return { ok: false, message: 'Bot must be online in Lobby first.' };
    }
    const sess = this.activeSess;
    const key = sess.sessionBlobF22;
    const iv = sess.sessionBlobF23;
    const preset = MATCH_MODE_PRESETS[this.state.mode];
    if (this.teammateIds.length > 0) {
      const readyPb = Buffer.concat([
        pbVarint(1, 72),
        pbBytes(2, pbVarint(1, sess.accountId)),
      ]);
      const startPb = Buffer.concat([
        pbVarint(1, 9),
        pbBytes(
          2,
          Buffer.concat([
            pbVarint(1, sess.accountId),
            pbBytes(
              7,
              Buffer.concat([
                pbStr(1, 'IDC2'),
                pbVarint(2, 60),
                pbStr(3, sess.region || COUNTRY_CODE),
              ])
            ),
            pbBytes(
              7,
              Buffer.concat([
                pbStr(1, 'IDC1'),
                pbVarint(2, 40),
                pbStr(3, sess.region || COUNTRY_CODE),
              ])
            ),
          ])
        ),
      ]);
      this.lobbySock.write(buildEncryptedC2sFrame(0x05, readyPb, key, iv));
      setTimeout(() => {
        if (this.lobbySock && !this.lobbySock.destroyed) {
          this.lobbySock.write(buildEncryptedC2sFrame(0x05, startPb, key, iv));
        }
      }, 60);
    } else {
      this.lobbySock.write(
        buildEncryptedC2sFrame(
          0x03,
          buildMatchStartPb(preset.modeByte, preset.subMode, preset.queueType),
          key,
          iv
        )
      );
    }
    this.log(`[MATCH] Match start sent (${preset.label})`);
    return { ok: true, message: `Match start sent (${preset.label}).` };
  }

  cancelMatch(): { ok: boolean; message: string } {
    if (!this.state.running || !this.lobbySock || !this.activeSess) {
      return { ok: false, message: 'Bot is not running.' };
    }
    const { sessionBlobF22: key, sessionBlobF23: iv } = this.activeSess;
    this.lobbySock.write(buildEncryptedC2sFrame(0x03, pbVarint(1, 2), key, iv));
    this.patchState({ phase: 'lobby', queue: false });
    this.log('[MATCH] Matchmaking cancelled.');
    return { ok: true, message: 'Matchmaking cancelled.' };
  }

  private startUdpMatchLoop(
    sess: AuthSession,
    mt: {
      matchId: number;
      udpServer: string;
      udpKeyHex: string;
      matchJwt: string;
      modeByte: number;
      subMode: number;
      queueType: number;
      f21: number;
      mask: string;
    }
  ): void {
    const key = Buffer.from(mt.udpKeyHex, 'hex');
    const mask = mt.mask || '01324';
    const { host, port } = parseHostPort(mt.udpServer);
    const sock = dgram.createSocket('udp4');
    this.udpSock = sock;

    const tag = Buffer.from(`${sess.accountId}_2505`, 'utf8');
    const lenBuf = Buffer.alloc(4);
    lenBuf.writeUInt32LE(tag.length, 0);
    const helloPlain = Buffer.concat([lenBuf, tag, Buffer.from([1]), Buffer.alloc(8)]);

    sock.send(buildUdpPacket(1, 1, 1, 0, helloPlain, key, mask, 0x5b), port, host);

    const jwtBytes = Buffer.from(mt.matchJwt, 'utf8');
    const splitIdx = Math.min(1060, Math.max(0, jwtBytes.length - 67));
    const procPlain = Buffer.concat([
      encodeVarint(splitIdx * 2),
      jwtBytes.subarray(0, splitIdx),
    ]);
    const loadPlain = buildMatchLoadingPayload({
      accountId: sess.accountId,
      matchId: mt.matchId,
      region: sess.region,
      jwtTail: jwtBytes.subarray(splitIdx).toString('utf8'),
      modeByte: mt.modeByte,
      subMode: mt.subMode,
      queueType: mt.queueType,
      f21: mt.f21,
      teammateIds: this.teammateIds,
    });

    sock.send(buildUdpPacket(447, 2, 1, 0, procPlain, key, mask, 0x62), port, host);
    setTimeout(() => {
      try {
        sock.send(buildUdpPacket(448, 2, 1, 1, loadPlain, key, mask, 0x5d), port, host);
      } catch {
        // ignore
      }
    }, 60);

    const tStart = Date.now();
    let syncTick = 180;
    let highestAck = 0;
    let s2cCount = 0;
    let ackCount = 0;
    let moveCount = 0;
    let ownSlotId: number | null = null;
    let botSx = 0;
    let botSy = 15000;
    let botSz = 0;
    let zoneX = 0;
    let zoneZ = 0;
    let headingRad = Math.random() * Math.PI * 2;
    let damageHits = 0;
    let totalDamage = 0;
    let damageEvadeUntil = 0;
    let movePhase = 'WAIT_SPAWN';
    const tracked = new Map<number, [number, number, number, number]>();

    sock.on('message', (pkt) => {
      s2cCount++;
      const [hdr, plain] = decodeUdpS2c(pkt, key, mask);
      if (!hdr) return;
      if (plain) {
        if (hdr.cmd === 2010) {
          const hit = parseS2cDamage2010(plain, ownSlotId);
          if (hit) {
            damageHits++;
            totalDamage += hit[1];
            damageEvadeUntil = Date.now() + 5500;
            this.log(`[UDP] Damage hit (-${hit[1]} HP from slot=${hit[0]}) -> SafeZone Escape!`);
          }
        }
        const parsed = parseS2cEntities(hdr.cmd, plain);
        if (parsed.ownSlotId !== null) {
          ownSlotId = parsed.ownSlotId;
          if (parsed.ownPos) {
            [botSx, botSy, botSz] = parsed.ownPos;
          }
        }
        for (const [eslot, ex, ey, ez] of parsed.entities) {
          if (ownSlotId !== null && eslot === ownSlotId) continue;
          tracked.set(eslot || 999, [ex, ey, ez, Date.now()]);
        }
      }
      if (hdr.is_rudp && [1, 2, 5].includes(hdr.sendOption) && hdr.orderId !== undefined) {
        const oid = hdr.orderId;
        const seq = (oid & 0xff) === 1 && oid >> 8 > 0 ? oid >> 8 : oid;
        const ackVal = (seq + 1) & 0xffff;
        if (ackVal > highestAck || highestAck - ackVal > 32768) highestAck = ackVal;
        const ackBuf = Buffer.alloc(2);
        ackBuf.writeUInt16LE(highestAck, 0);
        try {
          sock.send(buildUdpPacket(2, 0, 1, null, ackBuf, key, mask, 0x60), port, host);
          ackCount++;
        } catch {
          // ignore
        }
      }
    });

    const tMove = setInterval(() => {
      if (this.botAbort || !this.udpSock) return;
      const now = Date.now();
      const elapsedS = (now - tStart) / 1000;
      if (ownSlotId !== null) {
        if (botSy > 500_000) {
          movePhase = 'WAIT_ISLAND';
        } else if (botSy >= 250_000) {
          movePhase = 'PLANE_RIDE';
        } else {
          if (this.state.damage_escape && now < damageEvadeUntil) {
            movePhase = 'DAMAGE_SAFE_ESCAPE';
            headingRad = Math.atan2(zoneZ - botSz, zoneX - botSx);
          } else {
            movePhase = 'SERPENTINE_WEAVE';
            headingRad = (headingRad + Math.sin(elapsedS * 2.4) * 0.08) % (Math.PI * 2);
          }
          botSx += Math.round(Math.cos(headingRad) * 420);
          botSz += Math.round(Math.sin(headingRad) * 420);
          const movePlain = buildC2sMove2001({
            sx: botSx,
            sy: botSy,
            sz: botSz,
            headingRad,
            matchMs: 10_000 + Math.floor(elapsedS * 1000),
            entitySlotId: ownSlotId,
            speed: 440,
            moving: true,
            stepSeq: (76 + moveCount) & 0x3ff,
          });
          try {
            sock.send(buildUdpPacket(2001, 0, 0, null, movePlain, key, mask, 0x66), port, host);
            moveCount++;
          } catch {
            // ignore
          }
        }
      }
    }, 100);

    const tSync = setInterval(() => {
      if (this.botAbort || !this.udpSock) return;
      syncTick += 40;
      const dtBuf = Buffer.alloc(8);
      dtBuf.writeUInt32LE((Date.now() - tStart) >>> 0, 0);
      try {
        sock.send(buildUdpPacket(3, 0, 0, null, dtBuf, key, mask, 0x64), port, host);
        sock.send(buildUdpPacket(2000, 0, 0, null, encodeVarint(syncTick), key, mask, 0x5f), port, host);
      } catch {
        // ignore
      }
    }, 1200);

    const tBroadcast = setInterval(() => {
      if (this.botAbort || !this.udpSock) return;
      const ents = Array.from(tracked.entries()).map(([slot, [x, y, z]]) => ({
        slot,
        x,
        y,
        z,
      }));
      if (ents.length >= 2) {
        zoneX = ents.reduce((acc, e) => acc + e.x, 0) / ents.length;
        zoneZ = ents.reduce((acc, e) => acc + e.z, 0) / ents.length;
      }
      this.patchState({
        own_slot: ownSlotId,
        move_mode: movePhase,
        xyz: [botSx, botSy, botSz],
        zone: [Math.round(zoneX), Math.round(zoneZ)],
        zone_dist: Math.round(Math.hypot(zoneX - botSx, zoneZ - botSz)),
        entities: ents.length,
        tracked_entities: ents.slice(0, 24),
        damage_hits: damageHits,
        damage_total: totalDamage,
        moves: moveCount,
        s2c: s2cCount,
        acks: ackCount,
      });
    }, 500);

    this.udpLoopTimers.push(tMove, tSync, tBroadcast);
  }

  // ── Guest Account Generator (Batch 1–20 or Infinite) ────────────────────────

  startGuestCreation(opts: {
    count: number;
    customNick?: string;
    customBio?: string;
  }): { ok: boolean; message: string } {
    if (this.state.guest_job.running) {
      return {
        ok: false,
        message: 'Guest creation job is already running. Stop it first.',
      };
    }
    const rawCnt = Math.trunc(opts.count);
    const infinite = rawCnt === 0;
    const targetCount = infinite ? 0 : Math.max(1, Math.min(rawCnt, 20));
    const bioText =
      (opts.customBio || '[b][c][FF0000]IG: osthir.fapor').trim() ||
      '[b][c][FF0000]IG: osthir.fapor';
    const customNick = (opts.customNick || '').trim();

    this.guestAbort = false;
    this.patchState({
      guest_job: {
        running: true,
        infinite,
        target_count: targetCount,
        created_count: 0,
        latest_nickname: '',
        last_error: '',
      },
    });

    this.log(
      `[GUEST] Starting generator (${infinite ? 'Infinite Loop' : `${targetCount} account(s)`}) | Bio: ${bioText}`
    );

    (async () => {
      let existing = loadAccounts();
      let serialNum = nextVoiraNum(existing);
      let created = 0;
      try {
        while (!this.guestAbort && (infinite || created < targetCount)) {
          if (created > 0) {
            await new Promise((r) => setTimeout(r, 1800));
          }
          if (this.guestAbort) break;

          const { uid, password } = await registerGarenaGuest();
          const oauth = await guestOAuthGrant(uid, password);
          const useCustom = !infinite && targetCount === 1 && customNick.length > 0;
          let nickArg = useCustom ? customNick : formatVoiraSerial(serialNum);

          let accountId = 0;
          for (let attempt = 0; attempt < 20; attempt++) {
            try {
              accountId = await majorRegister(
                nickArg,
                oauth.access_token,
                oauth.open_id
              );
              break;
            } catch (err) {
              const msg = err instanceof Error ? err.message : String(err);
              if (msg.includes('Nickname conflict') && !useCustom) {
                serialNum++;
                nickArg = formatVoiraSerial(serialNum);
                continue;
              }
              throw err;
            }
          }
          if (!accountId) {
            throw new Error(`Could not register nickname near ${nickArg}`);
          }

          await chooseNewbieChoice(accountId, 1);

          let region = COUNTRY_CODE;
          let serverUrl = '';
          let bioUpdated = false;
          try {
            const sess = await loginAccount(uid, password, { freshLogin: true });
            region = sess.region || COUNTRY_CODE;
            serverUrl = sess.serverUrl;
            await updateBio(sess, bioText);
            bioUpdated = true;
          } catch {
            // bio / verify optional if rate-limited
          }

          const newAcc: SavedAccount = {
            uid,
            password,
            open_id: oauth.open_id,
            access_token: oauth.access_token,
            account_id: accountId,
            nickname: nickArg,
            region,
            server_url: serverUrl,
            created_at_utc:
              new Date().toISOString().replace('T', ' ').slice(0, 19) + ' UTC',
            bio: bioText,
            bio_updated: bioUpdated,
          };

          existing = addOrUpdateAccount(newAcc);
          created++;
          serialNum++;
          this.setCredentials(newAcc.uid, newAcc.password, newAcc.nickname);
          this.log(
            `[GUEST] Created #${created}: ${newAcc.nickname} (UID=${newAcc.uid}, ID=${newAcc.account_id})`
          );
          this.patchState({
            guest_job: {
              running: true,
              infinite,
              target_count: targetCount,
              created_count: created,
              latest_nickname: newAcc.nickname,
              last_error: '',
            },
          });
        }
      } catch (err) {
        const msg = err instanceof Error ? err.message : String(err);
        this.log(`[GUEST] Stopped after ${created} account(s): ${msg}`);
        this.patchState({
          guest_job: {
            ...this.state.guest_job,
            running: false,
            last_error: msg,
          },
        });
        return;
      }

      this.log(`[GUEST] Finished! Created ${created} guest account(s).`);
      this.patchState({
        guest_job: {
          ...this.state.guest_job,
          running: false,
        },
      });
    })();

    return { ok: true, message: 'Guest creation started.' };
  }

  stopGuestCreation(): { ok: boolean; message: string } {
    if (!this.state.guest_job.running) {
      return { ok: false, message: 'Guest creator is not running.' };
    }
    this.guestAbort = true;
    this.log('[GUEST] Stop requested — finishing current step...');
    return { ok: true, message: 'Stopping guest creation...' };
  }

  // ── Profile Visit Burst Engine ──────────────────────────────────────────────

  startVisitBurst(opts: {
    targetUid: number;
    multiplier: number;
    concurrency?: number;
  }): { ok: boolean; message: string } {
    if (this.state.visit_job.running) {
      return { ok: false, message: 'Visit burst is already running.' };
    }
    const accounts = loadAccounts();
    if (accounts.length === 0) {
      return { ok: false, message: 'No accounts in vault to send visits.' };
    }

    const mult = Math.max(1, Math.min(Math.trunc(opts.multiplier || 100), 500));
    const concurrency = Math.max(5, Math.min(Math.trunc(opts.concurrency || 40), 80));
    const targetStr = String(opts.targetUid);

    this.visitAbort = false;
    this.patchState({
      visit_job: {
        running: true,
        target_uid: targetStr,
        player_name: '',
        done: 0,
        total: accounts.length * mult,
        ok: 0,
        elapsed_sec: 0,
      },
    });
    this.log(
      `[VISIT] Preparing tokens for ${accounts.length} vault accounts -> Target UID ${targetStr} (${mult}x)`
    );

    (async () => {
      const startedAt = Date.now();
      const tokens: AuthSession[] = [];
      let authIdx = 0;
      async function authWorker() {
        while (authIdx < accounts.length) {
          const acc = accounts[authIdx++];
          try {
            tokens.push(await loginAccount(acc.uid, acc.password));
          } catch {
            // skip
          }
        }
      }
      await Promise.all(Array.from({ length: 12 }, authWorker));

      if (tokens.length === 0 || this.visitAbort) {
        this.log('[VISIT] Failed: could not obtain valid JWT tokens from Garena.');
        this.patchState({
          visit_job: { ...this.state.visit_job, running: false },
        });
        return;
      }

      let playerName = '';
      try {
        const info = await fetchPlayerInfo(tokens[0], opts.targetUid);
        if (info.ok && info.basic_info?.nickname) {
          playerName = info.basic_info.nickname;
        }
      } catch {
        // ignore
      }

      const totalVisits = tokens.length * mult;
      let done = 0;
      let ok = 0;

      const payloadPb = Buffer.concat([
        pbVarint(1, opts.targetUid),
        pbVarint(2, 7),
      ]);
      const encPayload = aesEncryptCbc(payloadPb, AES_KEY, AES_IV);

      this.log(
        `[VISIT] Blasting ${totalVisits} visits (${tokens.length} tokens × ${mult}) -> ${playerName || targetStr}`
      );

      let cursor = 0;
      const visitWorker = async () => {
        while (!this.visitAbort && cursor < totalVisits) {
          const myIdx = cursor++;
          const sess = tokens[myIdx % tokens.length];
          try {
            const res = await fetch(`${sess.serverUrl}/GetPlayerPersonalShow`, {
              method: 'POST',
              headers: {
                Authorization: `Bearer ${sess.jwtToken}`,
                'X-Unity-Version': '2018.4.11f1',
                'X-GA': 'v1 1',
                ReleaseVersion: 'OB55',
                'Content-Type': 'application/x-www-form-urlencoded',
                'User-Agent':
                  'Dalvik/2.1.0 (Linux; U; Android 11; SM-A305F Build/RP1A.200720.012)',
              },
              body: new Uint8Array(encPayload),
              signal: AbortSignal.timeout(6000),
            });
            if (res.status === 200) ok++;
          } catch {
            // ignore
          } finally {
            done++;
          }
        }
      };

      const progressTimer = setInterval(() => {
        this.patchState({
          visit_job: {
            running: true,
            target_uid: targetStr,
            player_name: playerName,
            done,
            total: totalVisits,
            ok,
            elapsed_sec: Number(((Date.now() - startedAt) / 1000).toFixed(1)),
          },
        });
      }, 450);

      await Promise.all(
        Array.from({ length: Math.min(concurrency, totalVisits) }, visitWorker)
      );
      clearInterval(progressTimer);

      const elapsed = Number(((Date.now() - startedAt) / 1000).toFixed(1));
      this.log(
        `[VISIT] Completed ${ok}/${totalVisits} successful visits in ${elapsed}s.`
      );
      this.patchState({
        visit_job: {
          running: false,
          target_uid: targetStr,
          player_name: playerName,
          done,
          total: totalVisits,
          ok,
          elapsed_sec: elapsed,
        },
      });
    })();

    return { ok: true, message: 'Visit burst initiated.' };
  }

  stopVisitBurst(): { ok: boolean; message: string } {
    if (!this.state.visit_job.running) {
      return { ok: false, message: 'No active visit burst.' };
    }
    this.visitAbort = true;
    this.log('[VISIT] Stopping visit burst...');
    return { ok: true, message: 'Stopping visit burst...' };
  }

  // ── Streamer Spam Controller ────────────────────────────────────────────────

  startStreamerSpam(opts: {
    targetUid: string;
    threads?: number;
  }): { ok: boolean; message: string } {
    if (this.state.spam_job.running) {
      return { ok: false, message: 'Streamer Spam is already active.' };
    }
    const accounts = loadAccounts();
    if (accounts.length === 0) {
      return { ok: false, message: 'No vault accounts available for Streamer Spam.' };
    }
    const threads = Math.max(1, Math.min(Math.trunc(opts.threads || 8), 32));
    this.spamAbort = false;
    this.patchState({
      spam_job: {
        running: true,
        target_uid: opts.targetUid.trim(),
        threads,
        sent: 0,
        ok: 0,
        last_status: 'Authenticating vault pool...',
      },
    });
    this.log(
      `[SPAM] Streamer Spam launched -> Target=${opts.targetUid.trim()} (${threads} workers)`
    );

    (async () => {
      const pool: AuthSession[] = [];
      for (const acc of accounts.slice(-Math.max(threads, 12))) {
        if (this.spamAbort) break;
        try {
          pool.push(await loginAccount(acc.uid, acc.password));
        } catch {
          // ignore
        }
      }
      if (pool.length === 0) {
        this.log('[SPAM] Stopped: no valid sessions acquired.');
        this.patchState({
          spam_job: {
            ...this.state.spam_job,
            running: false,
            last_status: 'No valid auth sessions',
          },
        });
        return;
      }

      let sent = 0;
      let ok = 0;
      const targetNum = Number(opts.targetUid.trim());
      const showPb = aesEncryptCbc(
        Buffer.concat([pbVarint(1, targetNum), pbVarint(2, 9), pbVarint(3, 1), pbVarint(4, 1)]),
        AES_KEY,
        AES_IV
      );

      this.patchState({
        spam_job: {
          ...this.state.spam_job,
          last_status: `Streaming (${pool.length} live sessions)`,
        },
      });

      const worker = async (idx: number) => {
        while (!this.spamAbort) {
          const sess = pool[idx % pool.length];
          try {
            const res = await fetch(`${sess.serverUrl}/GetPlayerPersonalShow`, {
              method: 'POST',
              headers: {
                Authorization: `Bearer ${sess.jwtToken}`,
                ReleaseVersion: 'OB55',
                'Content-Type': 'application/x-www-form-urlencoded',
              },
              body: new Uint8Array(showPb),
              signal: AbortSignal.timeout(5000),
            });
            if (res.status === 200) ok++;
          } catch {
            // ignore
          }
          sent++;
          if (sent % 10 === 0) {
            this.patchState({
              spam_job: {
                running: !this.spamAbort,
                target_uid: opts.targetUid.trim(),
                threads,
                sent,
                ok,
                last_status: `Active · ${ok}/${sent} packets ACK`,
              },
            });
          }
          await new Promise((r) => setTimeout(r, 350));
        }
      };

      await Promise.all(
        Array.from({ length: Math.min(threads, pool.length) }, (_, i) => worker(i))
      );

      this.patchState({
        spam_job: {
          ...this.state.spam_job,
          running: false,
          sent,
          ok,
          last_status: `Stopped (${ok}/${sent} OK)`,
        },
      });
      this.log(`[SPAM] Streamer Spam stopped (${ok}/${sent} OK).`);
    })();

    return { ok: true, message: 'Streamer Spam started.' };
  }

  stopStreamerSpam(): { ok: boolean; message: string } {
    if (!this.state.spam_job.running) {
      return { ok: false, message: 'Streamer Spam is not active.' };
    }
    this.spamAbort = true;
    return { ok: true, message: 'Stopping Streamer Spam...' };
  }
}

export const engine = new VoiraEngine();
