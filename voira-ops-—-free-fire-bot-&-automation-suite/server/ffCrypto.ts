import crypto from 'crypto';
import {
  AES_IV,
  AES_KEY,
  COUNTRY_CODE,
  CRC7_TABLE,
  OPENID_XOR_KEY,
} from './constants.ts';
import { getProtocolConfig } from './protocolConfig.ts';

// ── AES-128-CBC ───────────────────────────────────────────────────────────────

export function aesEncryptCbc(
  raw: Buffer,
  key: Buffer = AES_KEY,
  iv: Buffer = AES_IV
): Buffer {
  const cipher = crypto.createCipheriv('aes-128-cbc', key, iv);
  cipher.setAutoPadding(true);
  return Buffer.concat([cipher.update(raw), cipher.final()]);
}

export function aesDecryptCbc(
  ciphertext: Buffer,
  key: Buffer = AES_KEY,
  iv: Buffer = AES_IV
): Buffer {
  const decipher = crypto.createDecipheriv('aes-128-cbc', key, iv);
  decipher.setAutoPadding(true);
  return Buffer.concat([decipher.update(ciphertext), decipher.final()]);
}

export function xorEncryptOpenId(openId: string): Buffer {
  const raw = Buffer.from(openId, 'utf8');
  const out = Buffer.alloc(raw.length);
  for (let i = 0; i < raw.length; i++) {
    out[i] = raw[i] ^ OPENID_XOR_KEY[i % OPENID_XOR_KEY.length] ^ 48;
  }
  return out;
}

// ── Protobuf Wire Helpers ─────────────────────────────────────────────────────

export function encodeVarint(n: number | bigint): Buffer {
  let v = typeof n === 'bigint' ? n : BigInt(Math.trunc(n));
  if (v < 0n) {
    v = BigInt.asUintN(64, v);
  }
  const bytes: number[] = [];
  while (true) {
    const b = Number(v & 0x7fn);
    v >>= 7n;
    if (v > 0n) {
      bytes.push(b | 0x80);
    } else {
      bytes.push(b);
      break;
    }
  }
  return Buffer.from(bytes);
}

export function zzEnc(n: number): number {
  const v = Math.trunc(n);
  return v >= 0 ? v * 2 : -v * 2 - 1;
}

export function zzDec(u: number): number {
  const v = Math.trunc(u);
  return (v & 1) === 0 ? Math.floor(v / 2) : -Math.floor((v + 1) / 2);
}

export function pbVarint(fieldNum: number, val: number | bigint): Buffer {
  return Buffer.concat([
    encodeVarint((fieldNum << 3) | 0),
    encodeVarint(val),
  ]);
}

export function pbBytes(fieldNum: number, val: Buffer): Buffer {
  return Buffer.concat([
    encodeVarint((fieldNum << 3) | 2),
    encodeVarint(val.length),
    val,
  ]);
}

export function pbStr(fieldNum: number, val: string): Buffer {
  return pbBytes(fieldNum, Buffer.from(val, 'utf8'));
}

export function readVarintBig(buf: Buffer, idx: number): [bigint, number] {
  let res = 0n;
  let shift = 0n;
  let pos = idx;
  while (pos < buf.length) {
    const b = buf[pos++];
    res |= BigInt(b & 0x7f) << shift;
    if ((b & 0x80) === 0) {
      return [res, pos];
    }
    shift += 7n;
    if (shift > 70n) {
      throw new Error('Malformed varint');
    }
  }
  throw new Error('Truncated varint');
}

export function readVarint(buf: Buffer, idx: number): [number, number] {
  const [big, next] = readVarintBig(buf, idx);
  return [Number(big), next];
}

export type PbWireItem =
  | { field: number; wire: 'varint'; value: number; bigValue: bigint }
  | { field: number; wire: 'fixed64' | 'fixed32' | 'bytes'; value: Buffer };

export function decodePbList(buf: Buffer): PbWireItem[] {
  let idx = 0;
  const len = buf.length;
  const out: PbWireItem[] = [];
  while (idx < len) {
    let tag: number;
    try {
      [tag, idx] = readVarint(buf, idx);
    } catch {
      break;
    }
    const fieldNum = tag >>> 3;
    const wireType = tag & 7;
    if (fieldNum === 0) break;
    if (wireType === 0) {
      try {
        const [bigVal, nextIdx] = readVarintBig(buf, idx);
        idx = nextIdx;
        out.push({
          field: fieldNum,
          wire: 'varint',
          value: Number(bigVal),
          bigValue: bigVal,
        });
      } catch {
        break;
      }
    } else if (wireType === 1) {
      if (idx + 8 > len) break;
      out.push({
        field: fieldNum,
        wire: 'fixed64',
        value: buf.subarray(idx, idx + 8),
      });
      idx += 8;
    } else if (wireType === 2) {
      try {
        const [ln, nextIdx] = readVarint(buf, idx);
        idx = nextIdx;
        if (ln < 0 || idx + ln > len) break;
        out.push({
          field: fieldNum,
          wire: 'bytes',
          value: buf.subarray(idx, idx + ln),
        });
        idx += ln;
      } catch {
        break;
      }
    } else if (wireType === 5) {
      if (idx + 4 > len) break;
      out.push({
        field: fieldNum,
        wire: 'fixed32',
        value: buf.subarray(idx, idx + 4),
      });
      idx += 4;
    } else {
      break;
    }
  }
  return out;
}

export type PbMap = Map<number, number | Buffer>;

export function decodePb(buf: Buffer): PbMap {
  const m: PbMap = new Map();
  for (const item of decodePbList(buf)) {
    m.set(item.field, item.value);
  }
  return m;
}

export function pbInt(d: PbMap, fn: number, def = 0): number {
  const v = d.get(fn);
  return typeof v === 'number' ? v : def;
}

export function pbStrVal(d: PbMap, fn: number, def = ''): string {
  const v = d.get(fn);
  return Buffer.isBuffer(v) ? v.toString('utf8') : def;
}

export interface PbTreeNode {
  field: number;
  type: 'varint' | 'fixed32' | 'fixed64' | 'string' | 'message' | 'bytes';
  value?: number | string;
  hex?: string;
  size?: number;
  fields?: PbTreeNode[];
}

export function decodePbTree(buf: Buffer, depth = 0, maxDepth = 4): PbTreeNode[] {
  const items = decodePbList(buf);
  const nodes: PbTreeNode[] = [];
  for (const item of items) {
    if (item.wire === 'varint') {
      nodes.push({ field: item.field, type: 'varint', value: item.value });
    } else if (item.wire === 'fixed32' || item.wire === 'fixed64') {
      nodes.push({
        field: item.field,
        type: item.wire,
        hex: item.value.toString('hex'),
      });
    } else {
      const raw = item.value;
      let txt: string | null = null;
      if (raw.length > 0) {
        const s = raw.toString('utf8');
        if (!s.includes('\ufffd')) {
          let printable = true;
          for (let i = 0; i < s.length; i++) {
            const c = s.charCodeAt(i);
            if (!((c >= 32 && c !== 127) || c === 9 || c === 10 || c === 13)) {
              printable = false;
              break;
            }
          }
          if (printable) txt = s;
        }
      }
      let sub: PbTreeNode[] | null = null;
      if (txt === null && depth < maxDepth && raw.length >= 2) {
        const cand = decodePbTree(raw, depth + 1, maxDepth);
        if (cand.length > 0) sub = cand;
      }
      if (txt !== null) {
        nodes.push({ field: item.field, type: 'string', value: txt });
      } else if (sub !== null) {
        nodes.push({ field: item.field, type: 'message', fields: sub });
      } else {
        nodes.push({
          field: item.field,
          type: 'bytes',
          size: raw.length,
          hex: raw.toString('hex'),
        });
      }
    }
  }
  return nodes;
}

// ── UDP RUDP + TEA-CBC + OICQ + CRC7 ──────────────────────────────────────────

const TEA_M = 0xffffffffn;
const TEA_DELTA = 0x9e3779b9n;
const TEA_ROUNDS = 16;

export function crc7(buf: Buffer, init = 0): number {
  let c = init & 0x7f;
  for (let i = 0; i < buf.length; i++) {
    c = CRC7_TABLE[((2 * c) ^ buf[i]) & 0xff] & 0x7f;
  }
  return c;
}

function teaEnc(
  v0In: number,
  v1In: number,
  k: [bigint, bigint, bigint, bigint]
): [number, number] {
  let v0 = BigInt(v0In >>> 0);
  let v1 = BigInt(v1In >>> 0);
  let s = 0n;
  for (let r = 0; r < TEA_ROUNDS; r++) {
    s = (s + TEA_DELTA) & TEA_M;
    const p1 = (((v1 << 4n) + k[0]) & TEA_M) ^ ((v1 + s) & TEA_M) ^ (((v1 >> 5n) + k[1]) & TEA_M);
    v0 = (v0 + p1) & TEA_M;
    const p2 = (((v0 << 4n) + k[2]) & TEA_M) ^ ((v0 + s) & TEA_M) ^ (((v0 >> 5n) + k[3]) & TEA_M);
    v1 = (v1 + p2) & TEA_M;
  }
  return [Number(v0), Number(v1)];
}

function teaDec(
  v0In: number,
  v1In: number,
  k: [bigint, bigint, bigint, bigint]
): [number, number] {
  let v0 = BigInt(v0In >>> 0);
  let v1 = BigInt(v1In >>> 0);
  let s = (TEA_DELTA * BigInt(TEA_ROUNDS)) & TEA_M;
  for (let r = 0; r < TEA_ROUNDS; r++) {
    const p2 = (((v0 << 4n) + k[2]) & TEA_M) ^ ((v0 + s) & TEA_M) ^ (((v0 >> 5n) + k[3]) & TEA_M);
    v1 = (v1 - p2) & TEA_M;
    const p1 = (((v1 << 4n) + k[0]) & TEA_M) ^ ((v1 + s) & TEA_M) ^ (((v1 >> 5n) + k[1]) & TEA_M);
    v0 = (v0 - p1) & TEA_M;
    s = (s - TEA_DELTA) & TEA_M;
  }
  return [Number(v0), Number(v1)];
}

function readKey4(key: Buffer): [bigint, bigint, bigint, bigint] {
  return [
    BigInt(key.readUInt32LE(0)),
    BigInt(key.readUInt32LE(4)),
    BigInt(key.readUInt32LE(8)),
    BigInt(key.readUInt32LE(12)),
  ];
}

export function teaCbcEncrypt(padded: Buffer, key: Buffer): Buffer {
  const k = readKey4(key);
  const out = Buffer.alloc(padded.length);
  const prevC = Buffer.alloc(8);
  const prevI = Buffer.alloc(8);
  const x = Buffer.alloc(8);
  const e = Buffer.alloc(8);
  for (let i = 0; i < padded.length; i += 8) {
    for (let j = 0; j < 8; j++) x[j] = padded[i + j] ^ prevC[j];
    const [e0, e1] = teaEnc(x.readUInt32LE(0), x.readUInt32LE(4), k);
    e.writeUInt32LE(e0 >>> 0, 0);
    e.writeUInt32LE(e1 >>> 0, 4);
    for (let j = 0; j < 8; j++) {
      const c = e[j] ^ prevI[j];
      out[i + j] = c;
      prevC[j] = c;
      prevI[j] = x[j];
    }
  }
  return out;
}

export function teaCbcDecrypt(body: Buffer, key: Buffer): Buffer {
  const k = readKey4(key);
  const out = Buffer.alloc(body.length);
  const prevC = Buffer.alloc(8);
  const prevI = Buffer.alloc(8);
  const x = Buffer.alloc(8);
  const d = Buffer.alloc(8);
  for (let i = 0; i < body.length; i += 8) {
    for (let j = 0; j < 8; j++) x[j] = body[i + j] ^ prevI[j];
    const [d0, d1] = teaDec(x.readUInt32LE(0), x.readUInt32LE(4), k);
    d.writeUInt32LE(d0 >>> 0, 0);
    d.writeUInt32LE(d1 >>> 0, 4);
    for (let j = 0; j < 8; j++) {
      out[i + j] = d[j] ^ prevC[j];
      prevC[j] = body[i + j];
      prevI[j] = d[j];
    }
  }
  return out;
}

export function oicqPad(plain: Buffer): Buffer {
  const padLen = (8 - ((plain.length + 10) % 8)) % 8;
  const randHead = crypto.randomInt(0, 32);
  const firstByte = (padLen & 0x07) | (randHead << 3);
  const rnd = crypto.randomBytes(2 + padLen);
  return Buffer.concat([
    Buffer.from([firstByte]),
    rnd,
    plain,
    Buffer.alloc(7, 0),
  ]);
}

export function oicqUnpad(padded: Buffer): Buffer | null {
  if (padded.length < 8) return null;
  for (let i = padded.length - 7; i < padded.length; i++) {
    if (padded[i] !== 0) return null;
  }
  const s = 3 + (padded[0] & 0x07);
  const e = padded.length - 7;
  return s <= e ? padded.subarray(s, e) : null;
}

const UDP_FIELD_SIZES: Record<number, number> = { 0: 1, 1: 2, 2: 2, 3: 1, 4: 2 };
const UDP_FIELD_NAMES: Record<number, string> = {
  0: 'sendOption',
  1: 'cmd',
  2: 'orderId',
  3: 'flags',
  4: 'length',
};

export function buildUdpPacket(
  cmd: number,
  sendOption: number,
  flags: number,
  orderId: number | null,
  plain: Buffer,
  key: Buffer,
  mask = '01324',
  b0 = 0x5e
): Buffer {
  const k0 = key[0];
  const body = (flags & 1) !== 0 ? teaCbcEncrypt(oicqPad(plain), key) : plain;
  let lay = mask.split('').map((c) => Number(c));
  const vals: Record<number, number> = {
    0: sendOption & 0xff,
    1: cmd & 0xffff,
    2: (orderId ?? 0) & 0xffff,
    3: flags & 0xff,
    4: body.length & 0xffff,
  };
  if (orderId === null) {
    lay = lay.filter((c) => c !== 2);
  }
  const hdr: number[] = [];
  for (const code of lay) {
    const sz = UDP_FIELD_SIZES[code];
    const v = vals[code];
    if (sz === 1) {
      hdr.push((v ^ k0) & 0xff);
    } else {
      hdr.push(((v & 0xff) ^ k0) & 0xff);
      hdr.push((((v >> 8) & 0xff) ^ k0) & 0xff);
    }
  }
  const payloadAfterCrc = Buffer.concat([Buffer.from(hdr), body]);
  const c7 = crc7(payloadAfterCrc) & 0x7f;
  return Buffer.concat([Buffer.from([b0 & 0xff, c7]), payloadAfterCrc]);
}

export interface UdpHeader {
  sendOption: number;
  cmd: number;
  orderId?: number;
  flags: number;
  length: number;
  is_rudp: boolean;
}

export function decodeUdpS2c(
  data: Buffer,
  key: Buffer,
  mask = '01324'
): [UdpHeader | null, Buffer | null] {
  if (data.length < 8) return [null, null];
  const k0 = key[0];
  const v80 = ((k0 << 8) | k0) & 0xffff;
  const baseLay = mask.split('').map((c) => Number(c));
  const nonRudpLay = baseLay.filter((c) => c !== 2);

  for (const [isRudp, lay] of [
    [true, baseLay],
    [false, nonRudpLay],
  ] as const) {
    let off = 2;
    const f: Record<string, number> = {};
    let ok = true;
    for (const code of lay) {
      const sz = UDP_FIELD_SIZES[code];
      if (off + sz > data.length) {
        ok = false;
        break;
      }
      f[UDP_FIELD_NAMES[code]] =
        sz === 1
          ? data[off] ^ k0
          : ((data[off] | (data[off + 1] << 8)) ^ v80) & 0xffff;
      off += sz;
    }
    if (!ok || f.flags > 7 || f.sendOption > 7) continue;
    const rem = data.length - off;
    let bodyStart: number | null = null;
    if (f.length === rem) {
      bodyStart = off;
    } else if ((f.sendOption & 4) !== 0 && rem >= 3) {
      const extCnt = data[off + 2] ^ k0;
      const extTotal = 3 + extCnt;
      if (rem === extTotal + f.length) {
        bodyStart = off + extTotal;
      }
    }
    if (bodyStart === null) continue;
    const body = data.subarray(bodyStart);
    let plain: Buffer | null = body;
    if ((f.flags & 1) !== 0) {
      if (body.length < 8 || body.length % 8 !== 0) continue;
      plain = oicqUnpad(teaCbcDecrypt(body, key));
      if (!plain) continue;
    }
    return [
      {
        sendOption: f.sendOption,
        cmd: f.cmd,
        orderId: f.orderId,
        flags: f.flags,
        length: f.length,
        is_rudp: isRudp,
      },
      plain,
    ];
  }
  return [null, null];
}

function float32Bits(val: number): number {
  const b = Buffer.alloc(4);
  b.writeFloatLE(val, 0);
  return b.readUInt32LE(0);
}

export function buildC2sMove2001(opts: {
  sx: number;
  sy: number;
  sz: number;
  headingRad: number;
  matchMs: number;
  entitySlotId?: number;
  speed?: number;
  moving?: boolean;
  stepSeq?: number;
  moveState?: 'run' | 'idle' | 'skydive' | 'parachute' | 'jump';
  vy?: number;
}): Buffer {
  const entitySlotId = opts.entitySlotId ?? 7;
  const speed = opts.speed ?? 500;
  const moving = opts.moving ?? true;
  const stepSeq = opts.stepSeq ?? 76;
  const state = opts.moveState ?? (moving ? 'run' : 'idle');
  const vy = opts.vy ?? 0;

  const cx = Math.cos(opts.headingRad);
  const szDir = Math.sin(opts.headingRad);
  const fx = zzEnc(Math.round(cx * 100));
  const fz = zzEnc(Math.round(szDir * 100));

  let v12 = 0;
  let v13 = 1;
  let gx = 0;
  let gz = 0;
  let vx = 0;
  let vz = 0;
  let vyEnc = 0;

  if (state === 'skydive') {
    v12 = 4;
    v13 = 0;
    gx = 0;
    gz = 200;
    vx = zzEnc(Math.round(cx * speed));
    vz = zzEnc(Math.round(szDir * speed));
    vyEnc = zzEnc(vy || -1200);
  } else if (state === 'parachute') {
    v12 = 2;
    v13 = 0;
    gx = 0;
    gz = 200;
    vx = zzEnc(Math.round(cx * speed));
    vz = zzEnc(Math.round(szDir * speed));
    vyEnc = zzEnc(vy || -1000);
  } else if (state === 'jump') {
    v12 = 1;
    v13 = 11;
    vx = moving ? zzEnc(Math.round(cx * speed)) : 0;
    vz = moving ? zzEnc(Math.round(szDir * speed)) : 0;
    vyEnc = zzEnc(vy);
  } else if (state === 'run' && moving) {
    v12 = 0;
    v13 = 2;
    gx = fx;
    gz = fz;
    vx = zzEnc(Math.round(cx * speed));
    vz = zzEnc(Math.round(szDir * speed));
  }

  const entityTag = encodeVarint((1 << 24) | (entitySlotId & 0xffffff));
  const vars23 = [
    zzEnc(opts.sx),
    zzEnc(opts.sy),
    zzEnc(opts.sz),
    fx,
    0,
    fz,
    gx,
    gz,
    vx,
    vyEnc,
    vz,
    v12,
    v13,
    float32Bits(cx),
    float32Bits(0),
    float32Bits(szDir),
    0,
    0,
    stepSeq & 0x3ff,
    0,
    0,
    0,
    Math.max(1, Math.trunc(opts.matchMs)),
  ];
  return Buffer.concat([entityTag, ...vars23.map((v) => encodeVarint(v))]);
}

function tryParseSignedXyz(
  buf: Buffer,
  offset: number
): [number, number, number] | null {
  try {
    let idx = offset;
    let rx: number;
    let ry: number;
    let rz: number;
    [rx, idx] = readVarint(buf, idx);
    [ry, idx] = readVarint(buf, idx);
    [rz] = readVarint(buf, idx);
    const sx = zzDec(rx);
    const sy = zzDec(ry);
    const sz = zzDec(rz);
    if (
      Math.abs(sx) <= 1_500_000 &&
      sy >= -5_000 &&
      sy <= 1_600_000 &&
      Math.abs(sz) <= 1_500_000
    ) {
      if ((Math.abs(sx) > 1000 || Math.abs(sz) > 1000) && !(sx === 0 && sy === 0)) {
        return [sx, sy, sz];
      }
    }
  } catch {
    return null;
  }
  return null;
}

export function parseS2cEntities(
  cmd: number,
  plain: Buffer
): {
  ownSlotId: number | null;
  ownPos: [number, number, number] | null;
  entities: Array<[number, number, number, number]>;
} {
  if (!plain || plain.length < 10) {
    return { ownSlotId: null, ownPos: null, entities: [] };
  }
  if (cmd === 2001 && plain[0] === 0x00 && plain[1] === 0x02) {
    try {
      const [slotId, idx] = readVarint(plain, 2);
      const pos = tryParseSignedXyz(plain, idx);
      if (slotId > 0 && slotId < 10_000) {
        return { ownSlotId: slotId, ownPos: pos, entities: [] };
      }
    } catch {
      // ignore
    }
    return { ownSlotId: null, ownPos: null, entities: [] };
  }

  const entities: Array<[number, number, number, number]> = [];
  if ((cmd === 2012 || cmd === 2038) && plain[0] === 0x00 && plain.length >= 10) {
    try {
      let [cntRaw, idx] = readVarint(plain, 1);
      const cntHint = Math.max(1, Math.floor(cntRaw / 2));
      const vs: number[] = [];
      while (idx < plain.length) {
        let v: number;
        [v, idx] = readVarint(plain, idx);
        vs.push(v);
      }
      let i = 0;
      const n = vs.length;
      while (i + 9 < n && entities.length < cntHint) {
        const slot = vs[i];
        if (slot >= 1 && slot <= 150) {
          const sx = zzDec(vs[i + 1]);
          const sy = zzDec(vs[i + 2]);
          const sz = zzDec(vs[i + 3]);
          const valid =
            Math.abs(sx) <= 1_500_000 &&
            sy >= -5_000 &&
            sy <= 1_600_000 &&
            Math.abs(sz) <= 1_500_000 &&
            (Math.abs(sx) > 1000 || Math.abs(sz) > 1000) &&
            !(sx === 0 && sy === 0);
          if (valid) {
            entities.push([slot, sx, sy, sz]);
            let j = i + 9;
            while (j < n && vs[j] === 0 && j - i < 15) j++;
            i = j;
            continue;
          }
        }
        i++;
      }
    } catch {
      // ignore
    }
    return { ownSlotId: null, ownPos: null, entities };
  }

  if (cmd === 2011 && plain.length >= 16) {
    for (const off of [4, 5, 6, 7, 8]) {
      try {
        const [slotCand] = readVarint(plain, off - 1);
        const pos = tryParseSignedXyz(plain, off);
        if (pos) {
          const sid = slotCand >= 1 && slotCand <= 150 ? slotCand : 0;
          entities.push([sid, pos[0], pos[1], pos[2]]);
          break;
        }
      } catch {
        // ignore
      }
    }
  }
  return { ownSlotId: null, ownPos: null, entities };
}

export function parseS2cDamage2010(
  plain: Buffer,
  ownSlotId: number | null
): [number, number] | null {
  if (ownSlotId === null || !plain || plain.length < 8) return null;
  try {
    let idx = 0;
    const vs: number[] = [];
    while (idx < plain.length && vs.length < 10) {
      let v: number;
      [v, idx] = readVarint(plain, idx);
      vs.push(v);
    }
    if (vs.length >= 4) {
      const attackerSlot = vs[0] & 0xffffff;
      const victimSlot = vs[1] & 0xffffff;
      if (victimSlot === ownSlotId && attackerSlot !== ownSlotId) {
        const dmg = vs.length > 5 && vs[5] > 0 && vs[5] < 1000 ? vs[5] : 1;
        return [attackerSlot, dmg];
      }
    }
  } catch {
    return null;
  }
  return null;
}

export function buildMatchLoadingPayload(opts: {
  accountId: number;
  matchId: number;
  region: string;
  jwtTail: string;
  modeByte?: number;
  subMode?: number;
  queueType?: number;
  f21?: number | null;
  teammateIds?: number[];
}): Buffer {
  const proto = getProtocolConfig();
  const regB = Buffer.from(opts.region || COUNTRY_CODE, 'utf8');
  const verB = Buffer.from(proto.client_version, 'utf8');
  const vcodeB = Buffer.from(proto.client_version_code, 'utf8');
  const hostsB = Buffer.from(
    'csoversea.stronghold.freefiremobile.com;0.0.0.0;34.126.76.45;34.87.177.14;34.87.170.230;35.185.183.57',
    'utf8'
  );
  const ticks2 =
    (BigInt(Math.floor(Date.now() * 10_000)) + 621355968000000000n) * 2n;
  const sessionHash = crypto
    .createHash('sha256')
    .update(`${opts.accountId}:${opts.matchId}:${ticks2.toString()}`)
    .digest('hex');
  const hashB = Buffer.from(sessionHash, 'ascii');
  const ipB = Buffer.from('127.0.0.1', 'ascii');
  const tailB = Buffer.from(opts.jwtTail || '', 'utf8');
  const mates = (opts.teammateIds || []).filter(
    (x) => x && x !== opts.accountId
  );
  const mateBlock =
    mates.length > 0
      ? Buffer.concat([
          encodeVarint(mates.length * 2),
          ...mates.map((tid) =>
            Buffer.concat([encodeVarint(tid), Buffer.from([1])])
          ),
        ])
      : Buffer.from([0]);
  const subMode = opts.subMode ?? 15;
  const flag21 = opts.f21 ?? (subMode === 15 ? 3 : 0);

  return Buffer.concat([
    encodeVarint(opts.accountId),
    encodeVarint(opts.matchId),
    encodeVarint(opts.modeByte ?? 1),
    encodeVarint(subMode),
    encodeVarint(opts.matchId),
    Buffer.from('010000000000000102030101', 'hex'),
    encodeVarint(regB.length * 2),
    regB,
    Buffer.from('0001030001000004', 'hex'),
    encodeVarint(verB.length * 2),
    verB,
    encodeVarint(vcodeB.length * 2),
    vcodeB,
    encodeVarint(hostsB.length * 2),
    hostsB,
    Buffer.from([0, 0, mates.length > 0 ? 1 : 0]),
    Buffer.from('0000000100000000000000000000', 'hex'),
    mateBlock,
    Buffer.from('000100000000000100000000', 'hex'),
    Buffer.from([flag21 & 0xff, (opts.queueType ?? 6) & 0xff, 0]),
    encodeVarint(ticks2),
    Buffer.from('0200', 'hex'),
    encodeVarint(ipB.length * 2),
    ipB,
    encodeVarint(hashB.length * 2),
    hashB,
    encodeVarint(tailB.length * 2),
    tailB,
  ]);
}
