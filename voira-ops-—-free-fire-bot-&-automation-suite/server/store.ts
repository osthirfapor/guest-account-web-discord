import fs from 'fs';
import path from 'path';
import type { MatchModeKey } from './constants.ts';

export interface SavedAccount {
  uid: string;
  password: string;
  open_id?: string;
  access_token?: string;
  account_id: number;
  nickname: string;
  region: string;
  server_url: string;
  created_at_utc: string;
  bio?: string;
  bio_updated?: boolean;
}

export interface BotConfig {
  ff_uid: string;
  ff_password: string;
  ff_nickname: string;
  mode: MatchModeKey;
  auto_start: boolean;
  damage_escape: boolean;
  bot_level: number;
  matches_played: number;
}

export interface TeamSessionRecord {
  account_id: number;
  region: string;
  team_code: string;
  lobby_tcp: string;
  chat_tcp: string;
  squad_info: Record<string, unknown> | null;
  events: Array<Record<string, unknown>>;
}

const DATA_DIR = path.resolve(process.cwd(), 'data');
const SEED_ACCOUNTS_PATH = path.resolve(
  process.cwd(),
  'public/assets/aistudio/accounts_b90dd27b.json'
);
const SEED_SESSION_PATH = path.resolve(
  process.cwd(),
  'public/assets/aistudio/team_code_session_f9d7ad84.json'
);

const ROOT_ACCOUNTS_FILE = path.resolve(process.cwd(), '..', 'accounts.json');
const ACCOUNTS_FILE = fs.existsSync(ROOT_ACCOUNTS_FILE)
  ? ROOT_ACCOUNTS_FILE
  : path.join(DATA_DIR, 'accounts.json');
const CONFIG_FILE = path.join(DATA_DIR, 'bot_settings.json');
const LOG_FILE = path.join(DATA_DIR, 'team_bot.log');
const SESSION_FILE = path.join(DATA_DIR, 'team_code_session.json');

function ensureDataDir(): void {
  if (!fs.existsSync(DATA_DIR)) {
    fs.mkdirSync(DATA_DIR, { recursive: true });
  }
}

export function initStore(): void {
  ensureDataDir();
  if (!fs.existsSync(ACCOUNTS_FILE)) {
    if (fs.existsSync(SEED_ACCOUNTS_PATH)) {
      fs.copyFileSync(SEED_ACCOUNTS_PATH, ACCOUNTS_FILE);
    } else {
      fs.writeFileSync(ACCOUNTS_FILE, '[]\n', 'utf8');
    }
  }
  if (!fs.existsSync(SESSION_FILE)) {
    if (fs.existsSync(SEED_SESSION_PATH)) {
      fs.copyFileSync(SEED_SESSION_PATH, SESSION_FILE);
    } else {
      fs.writeFileSync(
        SESSION_FILE,
        JSON.stringify(
          {
            account_id: 0,
            region: 'BD',
            team_code: '',
            lobby_tcp: '',
            chat_tcp: '',
            squad_info: null,
            events: [],
          },
          null,
          2
        ),
        'utf8'
      );
    }
  }
  if (!fs.existsSync(CONFIG_FILE)) {
    const accounts = loadAccounts();
    const latest = accounts[accounts.length - 1];
    const initial: BotConfig = {
      ff_uid: latest?.uid || '',
      ff_password: latest?.password || '',
      ff_nickname: latest?.nickname || '',
      mode: 'br',
      auto_start: true,
      damage_escape: true,
      bot_level: 0,
      matches_played: 0,
    };
    saveConfig(initial);
  }
  if (!fs.existsSync(LOG_FILE)) {
    const ts = new Date().toISOString().replace('T', ' ').slice(0, 19) + ' UTC';
    fs.writeFileSync(
      LOG_FILE,
      `[${ts}] [SYS] VOIRA Ops Control Center initialized (${loadAccounts().length} vault accounts ready)\n`,
      'utf8'
    );
  }
}

export function loadAccounts(): SavedAccount[] {
  ensureDataDir();
  if (!fs.existsSync(ACCOUNTS_FILE)) return [];
  try {
    const parsed = JSON.parse(fs.readFileSync(ACCOUNTS_FILE, 'utf8'));
    return Array.isArray(parsed) ? (parsed as SavedAccount[]) : [];
  } catch {
    return [];
  }
}

export function saveAccounts(accounts: SavedAccount[]): void {
  ensureDataDir();
  fs.writeFileSync(ACCOUNTS_FILE, JSON.stringify(accounts, null, 2), 'utf8');
}

export function addOrUpdateAccount(acc: SavedAccount): SavedAccount[] {
  const list = loadAccounts();
  const idx = list.findIndex((x) => String(x.uid) === String(acc.uid));
  if (idx >= 0) {
    list[idx] = { ...list[idx], ...acc };
  } else {
    list.push(acc);
  }
  saveAccounts(list);
  return list;
}

export function removeAccount(uid: string): SavedAccount[] {
  const list = loadAccounts().filter((x) => String(x.uid) !== String(uid));
  saveAccounts(list);
  return list;
}

export function loadConfig(): BotConfig {
  ensureDataDir();
  const defaults: BotConfig = {
    ff_uid: '',
    ff_password: '',
    ff_nickname: '',
    mode: 'br',
    auto_start: true,
    damage_escape: true,
    bot_level: 0,
    matches_played: 0,
  };
  if (!fs.existsSync(CONFIG_FILE)) return defaults;
  try {
    const parsed = JSON.parse(fs.readFileSync(CONFIG_FILE, 'utf8'));
    return { ...defaults, ...parsed };
  } catch {
    return defaults;
  }
}

export function saveConfig(cfg: BotConfig): void {
  ensureDataDir();
  fs.writeFileSync(CONFIG_FILE, JSON.stringify(cfg, null, 2), 'utf8');
}

export function loadSessionRecord(): TeamSessionRecord | null {
  ensureDataDir();
  if (!fs.existsSync(SESSION_FILE)) return null;
  try {
    return JSON.parse(fs.readFileSync(SESSION_FILE, 'utf8')) as TeamSessionRecord;
  } catch {
    return null;
  }
}

export function saveSessionRecord(rec: TeamSessionRecord): void {
  ensureDataDir();
  fs.writeFileSync(SESSION_FILE, JSON.stringify(rec, null, 2), 'utf8');
}

export function appendLog(line: string): string {
  ensureDataDir();
  const ts = new Date().toISOString().replace('T', ' ').slice(0, 19) + ' UTC';
  const formatted = `[${ts}] ${line}`;
  try {
    fs.appendFileSync(LOG_FILE, formatted + '\n', 'utf8');
  } catch {
    // ignore write failure
  }
  return formatted;
}

export function readLogs(limit = 200): string[] {
  ensureDataDir();
  if (!fs.existsSync(LOG_FILE)) return [];
  try {
    const lines = fs
      .readFileSync(LOG_FILE, 'utf8')
      .split(/\r?\n/)
      .filter((l) => l.trim().length > 0);
    return lines.slice(-limit);
  } catch {
    return [];
  }
}

export function clearLogs(): void {
  ensureDataDir();
  const ts = new Date().toISOString().replace('T', ' ').slice(0, 19) + ' UTC';
  fs.writeFileSync(LOG_FILE, `[${ts}] [SYS] Console logs cleared.\n`, 'utf8');
}

// ── VOIRA Superscript Serial Helpers ──────────────────────────────────────────

const SUP_DIGITS = ['⁰', '¹', '²', '³', '⁴', '⁵', '⁶', '⁷', '⁸', '⁹'];
const REV_SUP_MAP: Record<string, string> = {
  '⁰': '0',
  '¹': '1',
  '²': '2',
  '³': '3',
  '⁴': '4',
  '⁵': '5',
  '⁶': '6',
  '⁷': '7',
  '⁸': '8',
  '⁹': '9',
};

export function toSuperscript(num: number): string {
  const padded = String(Math.max(1, Math.trunc(num))).padStart(2, '0');
  return padded
    .split('')
    .map((ch) => SUP_DIGITS[Number(ch)] ?? ch)
    .join('');
}

export function formatVoiraSerial(num: number): string {
  const numStr = toSuperscript(num);
  const prefix = 'VOIRA_DIBO'.slice(0, Math.max(1, 12 - numStr.length));
  return prefix + numStr;
}

export function nextVoiraNum(accounts: SavedAccount[]): number {
  let maxNum = 0;
  for (const acc of accounts) {
    const nick = String(acc.nickname || '').trim();
    if (nick.startsWith('VOIRA_D')) {
      const tail = nick.slice('VOIRA_D'.length);
      let digits = '';
      for (const ch of tail) {
        const mapped = REV_SUP_MAP[ch] ?? ch;
        if (mapped >= '0' && mapped <= '9') digits += mapped;
      }
      if (digits) {
        maxNum = Math.max(maxNum, Number(digits));
      }
    }
  }
  return maxNum + 1;
}

export function nextVoiraNickname(accounts: SavedAccount[]): string {
  return formatVoiraSerial(nextVoiraNum(accounts));
}

export function maskSecret(secret: string): string {
  const s = String(secret || '');
  if (!s) return '';
  if (s.length <= 8) return '••••••••';
  return `${s.slice(0, 4)}••••••${s.slice(-4)}`;
}

// ── Guild Squads & Clan Glory History ─────────────────────────────────────────

export interface GuildSquadBotRecord {
  uid: string;
  password: string;
  account_id: number;
  nickname: string;
  region: string;
  level: number;
  exp: number;
  join_ok: boolean;
  join_detail: string;
}

export interface GuildSquadRecord {
  group_id: string;
  clan_id: string;
  clan_name: string;
  region: string;
  created_at_utc: string;
  accounts: GuildSquadBotRecord[];
}

export interface ClanGloryHistoryRecord {
  clan_id: string;
  region: string;
  initial_total_glory: number | null;
  initial_weekly_glory: number | null;
  started_at_utc: string;
  last_info: Record<string, unknown> | null;
}

const GUILD_SQUADS_FILE = path.join(DATA_DIR, 'guild_squads.json');
const CLAN_HISTORY_FILE = path.join(DATA_DIR, 'clan_history.json');

export function loadGuildSquads(): GuildSquadRecord[] {
  ensureDataDir();
  if (!fs.existsSync(GUILD_SQUADS_FILE)) return [];
  try {
    const parsed = JSON.parse(fs.readFileSync(GUILD_SQUADS_FILE, 'utf8'));
    return Array.isArray(parsed) ? (parsed as GuildSquadRecord[]) : [];
  } catch {
    return [];
  }
}

export function saveGuildSquads(squads: GuildSquadRecord[]): void {
  ensureDataDir();
  fs.writeFileSync(GUILD_SQUADS_FILE, JSON.stringify(squads, null, 2), 'utf8');
}

export function loadClanHistory(): Record<string, ClanGloryHistoryRecord> {
  ensureDataDir();
  if (!fs.existsSync(CLAN_HISTORY_FILE)) return {};
  try {
    const parsed = JSON.parse(fs.readFileSync(CLAN_HISTORY_FILE, 'utf8'));
    return parsed && typeof parsed === 'object' ? (parsed as Record<string, ClanGloryHistoryRecord>) : {};
  } catch {
    return {};
  }
}

export function saveClanHistory(hist: Record<string, ClanGloryHistoryRecord>): void {
  ensureDataDir();
  fs.writeFileSync(CLAN_HISTORY_FILE, JSON.stringify(hist, null, 2), 'utf8');
}

