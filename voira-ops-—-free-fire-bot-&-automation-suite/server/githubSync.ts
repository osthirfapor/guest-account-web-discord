import { execFile } from 'child_process';
import { EventEmitter } from 'events';
import fs from 'fs';
import path from 'path';
import { promisify } from 'util';
import {
  getProtocolConfig,
  RuntimeProtocolConfig,
  saveProtocolConfig,
} from './protocolConfig.ts';
import { addOrUpdateAccount, appendLog, loadAccounts } from './store.ts';

const execFileAsync = promisify(execFile);

export interface SyncChangedFile {
  status: string;
  path: string;
}

export interface SyncHistoryItem {
  at_utc: string;
  status: 'UPDATED' | 'UP_TO_DATE' | 'ERROR';
  commit_sha: string;
  commit_message: string;
  changed_count: number;
  summary: string;
}

export interface GitHubSyncState {
  repo_url: string;
  branch: string;
  auto_sync_enabled: boolean;
  auto_sync_interval_min: number;
  syncing: boolean;
  last_status: 'NEVER' | 'UP_TO_DATE' | 'UPDATED' | 'ERROR';
  last_checked_at_utc: string;
  last_synced_at_utc: string;
  last_commit_sha: string;
  last_commit_short: string;
  last_commit_message: string;
  last_commit_author: string;
  last_commit_date_utc: string;
  last_error: string;
  changed_files: SyncChangedFile[];
  tracked_scripts_count: number;
  protocol: RuntimeProtocolConfig;
  history: SyncHistoryItem[];
}

const DATA_DIR = path.resolve(process.cwd(), 'data');
const SYNC_STATE_FILE = path.join(DATA_DIR, 'github_sync.json');
const MIRROR_DIR = path.join(DATA_DIR, 'github_mirror');

const DEFAULT_REPO = 'https://github.com/osthirfapor/guest-account-web-discord.git';
const GITHUB_URL_RE =
  /^https:\/\/github\.com\/[A-Za-z0-9_.-]+\/[A-Za-z0-9_.-]+(?:\.git)?\/?$/;
const BRANCH_RE = /^[A-Za-z0-9_./-]{1,64}$/;

function nowUtc(): string {
  return new Date().toISOString().replace('T', ' ').slice(0, 19) + ' UTC';
}

export function validateRepoUrl(url: string): string {
  const clean = url.trim();
  if (!GITHUB_URL_RE.test(clean)) {
    throw new Error(
      'Repository URL must be a valid https://github.com/owner/repo(.git) URL.'
    );
  }
  return clean;
}

export function validateBranch(branch: string): string {
  const clean = branch.trim() || 'main';
  if (!BRANCH_RE.test(clean)) {
    throw new Error('Invalid branch name.');
  }
  return clean;
}

async function runGit(args: string[], cwd?: string): Promise<string> {
  const { stdout } = await execFileAsync('git', args, {
    cwd,
    timeout: 25000,
    maxBuffer: 2 * 1024 * 1024,
  });
  return stdout.trim();
}

function listMirrorScripts(): number {
  if (!fs.existsSync(MIRROR_DIR)) return 0;
  let count = 0;
  const walk = (dir: string) => {
    for (const entry of fs.readdirSync(dir, { withFileTypes: true })) {
      if (entry.name === '.git' || entry.name === 'node_modules') continue;
      const full = path.join(dir, entry.name);
      if (entry.isDirectory()) walk(full);
      else if (/\.(py|json|ts|tsx|js|bat)$/i.test(entry.name)) count++;
    }
  };
  try {
    walk(MIRROR_DIR);
  } catch {
    // ignore
  }
  return count;
}

function extractProtocolFromMirror(): {
  updated: boolean;
  found: Partial<RuntimeProtocolConfig>;
} {
  const candidates = [
    path.join(MIRROR_DIR, 'bot.py'),
    path.join(MIRROR_DIR, 'FTC_account_generator.py'),
    path.join(MIRROR_DIR, 'guild bot', 'Habib-main', 'app.py'),
    path.join(MIRROR_DIR, 'guild bot', 'Habib-main', 'guest_generator.py'),
  ];
  const found: Partial<RuntimeProtocolConfig> = {};

  for (const file of candidates) {
    if (!fs.existsSync(file)) continue;
    try {
      const text = fs.readFileSync(file, 'utf8').slice(0, 120000);
      if (!found.release_version) {
        const m = text.match(/RELEASE_VERSION\s*=\s*["'](OB\d+[A-Za-z0-9._-]*)["']/);
        if (m) found.release_version = m[1];
      }
      if (!found.client_version) {
        const m = text.match(/(?:CLIENT_VERSION|GAME_VERSION)\s*=\s*["'](\d+\.\d+\.\d+)["']/);
        if (m) found.client_version = m[1];
      }
      if (!found.client_version_code) {
        const m = text.match(
          /(?:CLIENT_VERSION_CODE|GAME_VERSION_CODE)\s*=\s*["'](\d{6,14})["']/
        );
        if (m) found.client_version_code = m[1];
      }
      if (!found.signature_md5) {
        const m = text.match(/SIGNATURE_MD5\s*=\s*["']([a-fA-F0-9]{32})["']/);
        if (m) found.signature_md5 = m[1];
      }
    } catch {
      // ignore read errors
    }
  }

  const cur = getProtocolConfig();
  const changed =
    (found.release_version && found.release_version !== cur.release_version) ||
    (found.client_version && found.client_version !== cur.client_version) ||
    (found.client_version_code && found.client_version_code !== cur.client_version_code) ||
    (found.signature_md5 && found.signature_md5 !== cur.signature_md5);

  return { updated: Boolean(changed), found };
}

function mergeAccountsFromMirror(): number {
  const candidates = [
    path.join(MIRROR_DIR, 'accounts.json'),
    path.join(MIRROR_DIR, 'guild bot', 'Habib-main', 'accounts.json'),
  ];
  const existingUids = new Set(loadAccounts().map((a) => String(a.uid)));
  let added = 0;

  for (const file of candidates) {
    if (!fs.existsSync(file)) continue;
    try {
      const parsed = JSON.parse(fs.readFileSync(file, 'utf8'));
      if (!Array.isArray(parsed)) continue;
      for (const item of parsed) {
        if (!item || typeof item !== 'object') continue;
        const uid = String(item.uid || '').trim();
        const password = String(item.password || '').trim();
        if (!/^\d{4,20}$/.test(uid) || !password || existingUids.has(uid)) continue;
        addOrUpdateAccount({
          uid,
          password,
          account_id: Number(item.account_id || 0),
          nickname: String(item.nickname || `Synced_${uid.slice(-4)}`),
          region: String(item.region || 'BD'),
          server_url: String(item.server_url || 'https://clientbp.ppmainecoonghj.com'),
          created_at_utc: String(item.created_at_utc || nowUtc()),
          bio: typeof item.bio === 'string' ? item.bio : undefined,
          bio_updated: Boolean(item.bio_updated),
        });
        existingUids.add(uid);
        added++;
      }
    } catch {
      // ignore invalid json
    }
  }
  return added;
}

class GitHubSyncManager extends EventEmitter {
  private state: Omit<GitHubSyncState, 'syncing' | 'protocol'>;
  private syncing = false;
  private timer: ReturnType<typeof setInterval> | null = null;

  constructor() {
    super();
    this.state = this.loadState();
    this.scheduleAutoSync();
  }

  private loadState(): Omit<GitHubSyncState, 'syncing' | 'protocol'> {
    if (!fs.existsSync(DATA_DIR)) {
      fs.mkdirSync(DATA_DIR, { recursive: true });
    }
    const defaults: Omit<GitHubSyncState, 'syncing' | 'protocol'> = {
      repo_url: DEFAULT_REPO,
      branch: 'main',
      auto_sync_enabled: true,
      auto_sync_interval_min: 15,
      last_status: 'NEVER',
      last_checked_at_utc: '',
      last_synced_at_utc: '',
      last_commit_sha: '',
      last_commit_short: '',
      last_commit_message: '',
      last_commit_author: '',
      last_commit_date_utc: '',
      last_error: '',
      changed_files: [],
      tracked_scripts_count: listMirrorScripts(),
      history: [],
    };
    if (!fs.existsSync(SYNC_STATE_FILE)) return defaults;
    try {
      const parsed = JSON.parse(fs.readFileSync(SYNC_STATE_FILE, 'utf8'));
      return { ...defaults, ...parsed };
    } catch {
      return defaults;
    }
  }

  private saveState(): void {
    if (!fs.existsSync(DATA_DIR)) {
      fs.mkdirSync(DATA_DIR, { recursive: true });
    }
    fs.writeFileSync(SYNC_STATE_FILE, JSON.stringify(this.state, null, 2), 'utf8');
  }

  private log(msg: string): void {
    const line = appendLog(`[SYNC] ${msg}`);
    this.emit('log', line);
  }

  private emitSync(): void {
    this.emit('sync', this.getState());
  }

  getState(): GitHubSyncState {
    return {
      ...this.state,
      syncing: this.syncing,
      protocol: getProtocolConfig(),
    };
  }

  private scheduleAutoSync(): void {
    if (this.timer) {
      clearInterval(this.timer);
      this.timer = null;
    }
    if (!this.state.auto_sync_enabled) return;
    const ms = Math.max(1, this.state.auto_sync_interval_min) * 60_000;
    this.timer = setInterval(() => {
      void this.syncNow(false);
    }, ms);
    // Run an initial background sync shortly after boot if never synced
    if (this.state.last_status === 'NEVER') {
      setTimeout(() => {
        void this.syncNow(false);
      }, 3500);
    }
  }

  updateSettings(opts: {
    repo_url?: string;
    branch?: string;
    auto_sync_enabled?: boolean;
    auto_sync_interval_min?: number;
  }): GitHubSyncState {
    if (opts.repo_url !== undefined) {
      const validUrl = validateRepoUrl(opts.repo_url);
      if (validUrl !== this.state.repo_url && fs.existsSync(MIRROR_DIR)) {
        fs.rmSync(MIRROR_DIR, { recursive: true, force: true });
      }
      this.state.repo_url = validUrl;
    }
    if (opts.branch !== undefined) {
      this.state.branch = validateBranch(opts.branch);
    }
    if (typeof opts.auto_sync_enabled === 'boolean') {
      this.state.auto_sync_enabled = opts.auto_sync_enabled;
    }
    if (opts.auto_sync_interval_min !== undefined) {
      const mins = Math.max(1, Math.min(1440, Math.trunc(opts.auto_sync_interval_min)));
      this.state.auto_sync_interval_min = mins;
    }
    this.saveState();
    this.scheduleAutoSync();
    this.log(
      `Updated GitHub sync settings (${this.state.repo_url} · ${this.state.branch} · Auto=${this.state.auto_sync_enabled ? `${this.state.auto_sync_interval_min}m` : 'OFF'})`
    );
    this.emitSync();
    return this.getState();
  }

  async syncNow(force = false): Promise<{
    ok: boolean;
    updated: boolean;
    accountsAdded: number;
    state: GitHubSyncState;
  }> {
    if (this.syncing) {
      return { ok: false, updated: false, accountsAdded: 0, state: this.getState() };
    }
    this.syncing = true;
    this.state.last_error = '';
    this.emitSync();

    let updated = false;
    let accountsAdded = 0;

    try {
      const repoUrl = validateRepoUrl(this.state.repo_url);
      const branch = validateBranch(this.state.branch);
      const checkedAt = nowUtc();
      this.state.last_checked_at_utc = checkedAt;

      const mirrorGit = path.join(MIRROR_DIR, '.git');
      let prevSha = '';
      let diffFiles: SyncChangedFile[] = [];

      if (!fs.existsSync(mirrorGit)) {
        fs.rmSync(MIRROR_DIR, { recursive: true, force: true });
        await runGit(['clone', '--depth', '2', '--branch', branch, repoUrl, MIRROR_DIR]);
        updated = true;
      } else {
        // Check remote HEAD first
        prevSha = await runGit(['rev-parse', 'HEAD'], MIRROR_DIR).catch(() => '');
        const remoteLine = await runGit(['ls-remote', repoUrl, `refs/heads/${branch}`]);
        const remoteSha = remoteLine.split(/\s+/)[0]?.trim() || '';

        if (force || !remoteSha || remoteSha !== prevSha) {
          await runGit(['fetch', '--depth', '2', 'origin', branch], MIRROR_DIR);
          const fetchedSha = await runGit(['rev-parse', 'FETCH_HEAD'], MIRROR_DIR);
          if (prevSha && fetchedSha !== prevSha) {
            const diffOut = await runGit(
              ['diff', '--name-status', prevSha, fetchedSha],
              MIRROR_DIR
            ).catch(() => '');
            diffFiles = diffOut
              .split(/\r?\n/)
              .filter(Boolean)
              .map((line) => {
                const [status, ...rest] = line.split(/\t+/);
                return { status: status.trim(), path: rest.join('\t').trim() };
              });
          }
          await runGit(['reset', '--hard', 'FETCH_HEAD'], MIRROR_DIR);
          updated = force || fetchedSha !== prevSha;
        }
      }

      const logLine = await runGit(
        ['log', '-1', '--format=%H|%h|%an|%ai|%s'],
        MIRROR_DIR
      );
      const [fullSha = '', shortSha = '', author = '', commitDate = '', ...msgParts] =
        logLine.split('|');
      const commitMsg = msgParts.join('|').trim();

      if (updated && diffFiles.length === 0) {
        const showOut = await runGit(
          ['diff-tree', '--no-commit-id', '--name-status', '-r', 'HEAD'],
          MIRROR_DIR
        ).catch(() => '');
        diffFiles = showOut
          .split(/\r?\n/)
          .filter(Boolean)
          .map((line) => {
            const [status, ...rest] = line.split(/\t+/);
            return { status: status.trim(), path: rest.join('\t').trim() };
          });
      }

      // Extract updated protocol constants & accounts from mirror if updated
      const protoCheck = extractProtocolFromMirror();
      if (protoCheck.updated) {
        saveProtocolConfig({
          ...protoCheck.found,
          source_note: `Synced from ${shortSha || 'GitHub'}`,
        });
      }
      accountsAdded = mergeAccountsFromMirror();

      this.state.last_commit_sha = fullSha;
      this.state.last_commit_short = shortSha;
      this.state.last_commit_author = author;
      this.state.last_commit_date_utc = commitDate;
      this.state.last_commit_message = commitMsg;
      this.state.tracked_scripts_count = listMirrorScripts();

      if (updated || !this.state.last_synced_at_utc) {
        this.state.last_synced_at_utc = checkedAt;
        this.state.changed_files = diffFiles.slice(0, 40);
      }

      const statusTag: 'UPDATED' | 'UP_TO_DATE' = updated ? 'UPDATED' : 'UP_TO_DATE';
      this.state.last_status = statusTag;

      const summary = updated
        ? `Synced ${shortSha}: ${diffFiles.length} file(s), +${accountsAdded} account(s)`
        : `No new commits (${shortSha})`;

      this.state.history = [
        {
          at_utc: checkedAt,
          status: statusTag,
          commit_sha: shortSha,
          commit_message: commitMsg,
          changed_count: diffFiles.length,
          summary,
        },
        ...this.state.history,
      ].slice(0, 25);

      this.saveState();
      this.log(summary);
      return {
        ok: true,
        updated,
        accountsAdded,
        state: this.getState(),
      };
    } catch (err) {
      const msg = err instanceof Error ? err.message : String(err);
      const checkedAt = nowUtc();
      this.state.last_checked_at_utc = checkedAt;
      this.state.last_status = 'ERROR';
      this.state.last_error = msg;
      this.state.history = [
        {
          at_utc: checkedAt,
          status: 'ERROR' as const,
          commit_sha: this.state.last_commit_short || '-',
          commit_message: '',
          changed_count: 0,
          summary: msg.slice(0, 140),
        },
        ...this.state.history,
      ].slice(0, 25);
      this.saveState();
      this.log(`Sync error: ${msg}`);
      return { ok: false, updated: false, accountsAdded: 0, state: this.getState() };
    } finally {
      this.syncing = false;
      this.emitSync();
    }
  }
}

export const githubSync = new GitHubSyncManager();
