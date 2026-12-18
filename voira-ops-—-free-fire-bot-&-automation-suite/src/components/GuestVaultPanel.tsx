import { useMemo, useState } from 'react';
import { AnimatePresence, motion } from 'framer-motion';
import {
  Check,
  Copy,
  Download,
  Eye,
  Infinity as InfinityIcon,
  Plus,
  Search,
  Sparkles,
  Square,
  Tag,
  Trash2,
  Upload,
  UserPlus,
  X,
} from 'lucide-react';
import type { BotStateSnapshot, SavedAccountSummary, ToastItem } from '../types';
import { renderFreeFireBio } from '../utils/ffFormat';

interface GuestVaultPanelProps {
  state: BotStateSnapshot;
  accounts: SavedAccountSummary[];
  nextSerialName: string;
  onRefreshAccounts: () => Promise<void>;
  onRefreshState: () => Promise<void>;
  onInspectUid: (uid: string) => void;
  addToast: (toast: Omit<ToastItem, 'id'>) => void;
}

export function GuestVaultPanel({
  state,
  accounts,
  nextSerialName,
  onRefreshAccounts,
  onRefreshState,
  onInspectUid,
  addToast,
}: GuestVaultPanelProps) {
  const [count, setCount] = useState(1);
  const [infiniteMode, setInfiniteMode] = useState(false);
  const [customNickname, setCustomNickname] = useState('');
  const [customBio, setCustomBio] = useState('[b][c][FF0000]IG: osthir.fapor');

  // Quick Nickname / Bio Tools
  const [toolTargetUid, setToolTargetUid] = useState('');
  const [nickInput, setNickInput] = useState('');
  const [bioInput, setBioInput] = useState('[b][c][FF0000]IG: osthir.fapor');
  const [toolBusy, setToolBusy] = useState<string | null>(null);
  const [dirtyStatus, setDirtyStatus] = useState<string | null>(null);

  // Vault Search & Import Modal
  const [searchQuery, setSearchQuery] = useState('');
  const [copiedUid, setCopiedUid] = useState<string | null>(null);
  const [importOpen, setImportOpen] = useState(false);
  const [importRaw, setImportRaw] = useState('');

  const filteredAccounts = useMemo(() => {
    const q = searchQuery.trim().toLowerCase();
    const list = [...accounts].reverse();
    if (!q) return list;
    return list.filter(
      (a) =>
        a.uid.toLowerCase().includes(q) ||
        a.nickname.toLowerCase().includes(q) ||
        String(a.account_id).includes(q) ||
        a.region.toLowerCase().includes(q)
    );
  }, [accounts, searchQuery]);

  async function handleStartGenerate(e: React.FormEvent) {
    e.preventDefault();
    try {
      const res = await fetch('/api/accounts/create', {
        method: 'POST',
        headers: { 'Content-Type': 'application/json' },
        body: JSON.stringify({
          count: infiniteMode ? 0 : count,
          nickname: customNickname.trim(),
          bio: customBio.trim(),
        }),
      });
      const data = await res.json();
      if (!res.ok || data.ok === false) {
        throw new Error(data.message || 'Could not start guest creation');
      }
      addToast({
        kind: 'success',
        title: infiniteMode ? 'Infinite Guest Loop Started' : `Creating ${count} Guest(s)`,
        detail: customNickname.trim() || `Serial prefix: ${nextSerialName}`,
      });
      await onRefreshState();
    } catch (err) {
      addToast({
        kind: 'error',
        title: 'Generator Error',
        detail: err instanceof Error ? err.message : String(err),
      });
    }
  }

  async function handleStopGenerate() {
    try {
      const res = await fetch('/api/accounts/stop-create', { method: 'POST' });
      const data = await res.json();
      addToast({ kind: 'info', title: data.message || 'Stopping guest generator' });
      await onRefreshState();
    } catch (err) {
      addToast({
        kind: 'error',
        title: 'Stop Error',
        detail: err instanceof Error ? err.message : String(err),
      });
    }
  }

  async function handleCheckNick() {
    if (!nickInput.trim()) {
      addToast({ kind: 'error', title: 'Enter a nickname to check' });
      return;
    }
    setToolBusy('check');
    setDirtyStatus(null);
    try {
      const res = await fetch('/api/tools/check-nick', {
        method: 'POST',
        headers: { 'Content-Type': 'application/json' },
        body: JSON.stringify({
          uid: toolTargetUid || state.ff_uid || undefined,
          name: nickInput.trim(),
        }),
      });
      const data = await res.json();
      if (!res.ok || data.ok === false) throw new Error(data.message || 'Check failed');
      const verdict = data.clean ? 'CLEAN (Allowed)' : `BLOCKED / DIRTY (HTTP ${data.status})`;
      setDirtyStatus(verdict);
      addToast({
        kind: data.clean ? 'success' : 'error',
        title: `Dirty Word Check: ${nickInput.trim()}`,
        detail: verdict,
      });
    } catch (err) {
      addToast({
        kind: 'error',
        title: 'Check Failed',
        detail: err instanceof Error ? err.message : String(err),
      });
    } finally {
      setToolBusy(null);
    }
  }

  async function handleRename() {
    if (!nickInput.trim()) {
      addToast({ kind: 'error', title: 'Enter a new nickname' });
      return;
    }
    setToolBusy('rename');
    try {
      const res = await fetch('/api/tools/rename', {
        method: 'POST',
        headers: { 'Content-Type': 'application/json' },
        body: JSON.stringify({
          uid: toolTargetUid || state.ff_uid || undefined,
          newName: nickInput.trim(),
        }),
      });
      const data = await res.json();
      if (!res.ok || data.ok === false) {
        throw new Error(data.detail || data.message || 'Rename failed');
      }
      addToast({
        kind: 'success',
        title: 'Nickname Updated',
        detail: `Renamed to ${data.newName}`,
      });
      await onRefreshAccounts();
    } catch (err) {
      addToast({
        kind: 'error',
        title: 'Rename Failed',
        detail: err instanceof Error ? err.message : String(err),
      });
    } finally {
      setToolBusy(null);
    }
  }

  async function handleUpdateBio() {
    if (!bioInput.trim()) {
      addToast({ kind: 'error', title: 'Enter bio text' });
      return;
    }
    setToolBusy('bio');
    try {
      const res = await fetch('/api/tools/update-bio', {
        method: 'POST',
        headers: { 'Content-Type': 'application/json' },
        body: JSON.stringify({
          uid: toolTargetUid || state.ff_uid || undefined,
          bio: bioInput.trim(),
        }),
      });
      const data = await res.json();
      if (!res.ok || data.ok === false) {
        throw new Error(data.message || 'Bio update failed');
      }
      addToast({
        kind: 'success',
        title: 'Signature Updated',
        detail: `Status ${data.status}`,
      });
      await onRefreshAccounts();
    } catch (err) {
      addToast({
        kind: 'error',
        title: 'Bio Update Failed',
        detail: err instanceof Error ? err.message : String(err),
      });
    } finally {
      setToolBusy(null);
    }
  }

  async function handleSetActiveBot(uid: string) {
    try {
      const res = await fetch('/api/bot/credentials', {
        method: 'POST',
        headers: { 'Content-Type': 'application/json' },
        body: JSON.stringify({ uid }),
      });
      const data = await res.json();
      if (!res.ok || !data.ok) throw new Error(data.message || 'Failed to assign');
      addToast({ kind: 'success', title: 'Assigned Active Bot Guest', detail: `UID ${uid}` });
      await onRefreshState();
    } catch (err) {
      addToast({
        kind: 'error',
        title: 'Assign Failed',
        detail: err instanceof Error ? err.message : String(err),
      });
    }
  }

  async function handleDeleteAccount(uid: string) {
    try {
      const res = await fetch(`/api/accounts/${encodeURIComponent(uid)}`, {
        method: 'DELETE',
      });
      const data = await res.json();
      if (!res.ok || !data.ok) throw new Error(data.message || 'Delete failed');
      addToast({ kind: 'info', title: `Removed UID ${uid}` });
      await onRefreshAccounts();
    } catch (err) {
      addToast({
        kind: 'error',
        title: 'Delete Failed',
        detail: err instanceof Error ? err.message : String(err),
      });
    }
  }

  async function handleImportSubmit(e: React.FormEvent) {
    e.preventDefault();
    if (!importRaw.trim()) return;
    try {
      const res = await fetch('/api/accounts/import', {
        method: 'POST',
        headers: { 'Content-Type': 'application/json' },
        body: JSON.stringify({ raw: importRaw }),
      });
      const data = await res.json();
      if (!res.ok || !data.ok) throw new Error(data.message || 'Import failed');
      addToast({
        kind: 'success',
        title: `Imported ${data.added} Account(s)`,
      });
      setImportRaw('');
      setImportOpen(false);
      await onRefreshAccounts();
    } catch (err) {
      addToast({
        kind: 'error',
        title: 'Import Failed',
        detail: err instanceof Error ? err.message : String(err),
      });
    }
  }

  async function handleCopyUid(uid: string) {
    try {
      await navigator.clipboard.writeText(uid);
      setCopiedUid(uid);
      setTimeout(() => setCopiedUid(null), 1400);
    } catch {
      addToast({ kind: 'error', title: 'Clipboard blocked' });
    }
  }

  const job = state.guest_job;
  const jobPct =
    job.running && !job.infinite && job.target_count > 0
      ? Math.min(100, Math.round((job.created_count / job.target_count) * 100))
      : 0;

  return (
    <div className="space-y-6">
      {/* Top Grid: Guest Generator + Nickname & Bio Tools */}
      <div className="grid grid-cols-1 gap-4 xl:grid-cols-12">
        {/* Guest Account Generator */}
        <motion.section
          initial={{ opacity: 0, y: 10 }}
          animate={{ opacity: 1, y: 0 }}
          transition={{ duration: 0.2 }}
          className="xl:col-span-6 rounded-xl border border-slate-800/90 bg-[#111827]/90 p-5"
        >
          <div className="flex items-center justify-between border-b border-slate-800/80 pb-3.5">
            <div className="flex items-center gap-2">
              <UserPlus className="h-4 w-4 text-emerald-400" />
              <h3 className="font-display text-base font-semibold text-slate-100">
                BD Guest Account Generator
              </h3>
            </div>
            <span className="font-mono text-xs text-slate-400">
              Next Serial: {nextSerialName}
            </span>
          </div>

          <form onSubmit={handleStartGenerate} className="mt-4 space-y-4">
            <div className="grid grid-cols-1 gap-3 sm:grid-cols-2">
              <div>
                <label className="block text-xs font-medium text-slate-300">
                  Batch Size (1–20)
                </label>
                <div className="mt-1.5 flex items-center gap-2">
                  <input
                    type="number"
                    min={1}
                    max={20}
                    disabled={infiniteMode || job.running}
                    value={count}
                    onChange={(e) => setCount(Math.max(1, Math.min(20, Number(e.target.value) || 1)))}
                    className="w-full rounded-lg border border-slate-700 bg-[#090D16] px-3 py-2 font-mono text-sm text-slate-100 focus:border-emerald-500 focus:outline-none disabled:opacity-45"
                  />
                  <button
                    type="button"
                    disabled={job.running}
                    onClick={() => setInfiniteMode((v) => !v)}
                    className={`inline-flex shrink-0 items-center gap-1.5 rounded-lg border px-3 py-2 text-xs font-medium transition ${
                      infiniteMode
                        ? 'border-amber-500/50 bg-amber-500/15 text-amber-300'
                        : 'border-slate-700 bg-[#090D16] text-slate-400 hover:text-slate-200'
                    }`}
                  >
                    <InfinityIcon className="h-4 w-4" />
                    Infinite
                  </button>
                </div>
              </div>

              <div>
                <label className="block text-xs font-medium text-slate-300">
                  Nickname Override (optional)
                </label>
                <input
                  type="text"
                  disabled={job.running}
                  value={customNickname}
                  onChange={(e) => setCustomNickname(e.target.value)}
                  placeholder={`Auto: ${nextSerialName}`}
                  className="mt-1.5 w-full rounded-lg border border-slate-700 bg-[#090D16] px-3 py-2 text-sm text-slate-100 placeholder:text-slate-500 focus:border-emerald-500 focus:outline-none disabled:opacity-50"
                />
              </div>
            </div>

            <div>
              <label className="block text-xs font-medium text-slate-300">
                Signature / Bio (Supports Free Fire Color Tags)
              </label>
              <input
                type="text"
                disabled={job.running}
                value={customBio}
                onChange={(e) => setCustomBio(e.target.value)}
                className="mt-1.5 w-full rounded-lg border border-slate-700 bg-[#090D16] px-3 py-2 font-mono text-xs text-slate-100 focus:border-emerald-500 focus:outline-none disabled:opacity-50"
              />
              <div className="mt-1.5 flex items-center gap-2 text-xs text-slate-400">
                <span className="text-[11px] uppercase tracking-wider text-slate-500">Preview:</span>
                <span className="truncate">{renderFreeFireBio(customBio)}</span>
              </div>
            </div>

            {/* Live Progress Bar when creating */}
            {(job.running || job.created_count > 0 || job.last_error) && (
              <div className="rounded-lg border border-slate-800 bg-[#090D16]/80 p-3">
                <div className="flex items-center justify-between text-xs font-mono">
                  <span className={job.running ? 'text-emerald-400' : 'text-slate-300'}>
                    {job.running
                      ? job.infinite
                        ? `INFINITE LOOP · Created ${job.created_count}`
                        : `CREATING ${job.created_count}/${job.target_count} (${jobPct}%)`
                      : `LAST RUN · Created ${job.created_count}`}
                  </span>
                  <span className="text-slate-400">
                    {job.latest_nickname || 'Initializing...'}
                  </span>
                </div>
                {job.running && (
                  <div className="mt-2 h-1.5 w-full overflow-hidden rounded-sm bg-slate-800">
                    <motion.div
                      initial={{ width: 0 }}
                      animate={{ width: job.infinite ? '100%' : `${Math.max(8, jobPct)}%` }}
                      transition={{ duration: 0.35 }}
                      className={`h-full ${
                        job.infinite ? 'bg-amber-400 animate-pulse' : 'bg-emerald-400'
                      }`}
                    />
                  </div>
                )}
                {job.last_error && (
                  <div className="mt-1.5 text-xs text-rose-400">{job.last_error}</div>
                )}
              </div>
            )}

            <div className="flex items-center gap-2.5">
              {!job.running ? (
                <button
                  type="submit"
                  className="inline-flex items-center gap-2 rounded-lg bg-emerald-500 px-4 py-2.5 text-sm font-semibold text-slate-950 transition hover:bg-emerald-400"
                >
                  <Plus className="h-4 w-4" />
                  {infiniteMode ? 'Start Infinite Creation' : `Create ${count} Guest(s)`}
                </button>
              ) : (
                <button
                  type="button"
                  onClick={handleStopGenerate}
                  className="inline-flex items-center gap-2 rounded-lg bg-rose-500 px-4 py-2.5 text-sm font-semibold text-white transition hover:bg-rose-400"
                >
                  <Square className="h-4 w-4" />
                  Stop Creation
                </button>
              )}
            </div>
          </form>
        </motion.section>

        {/* Nickname Checker, Rename & Bio Changer */}
        <motion.section
          initial={{ opacity: 0, y: 10 }}
          animate={{ opacity: 1, y: 0 }}
          transition={{ duration: 0.24, delay: 0.05 }}
          className="xl:col-span-6 rounded-xl border border-slate-800/90 bg-[#111827]/90 p-5"
        >
          <div className="flex items-center justify-between border-b border-slate-800/80 pb-3.5">
            <div className="flex items-center gap-2">
              <Tag className="h-4 w-4 text-sky-400" />
              <h3 className="font-display text-base font-semibold text-slate-100">
                Nickname & Bio Studio
              </h3>
            </div>
            <span className="font-mono text-xs text-slate-400">
              Target: {toolTargetUid || state.ff_uid || 'Latest Vault'}
            </span>
          </div>

          <div className="mt-4 space-y-4">
            <div>
              <label className="block text-xs font-medium text-slate-300">
                Guest Account Target
              </label>
              <select
                value={toolTargetUid}
                onChange={(e) => setToolTargetUid(e.target.value)}
                className="mt-1.5 w-full rounded-lg border border-slate-700 bg-[#090D16] px-3 py-2 font-mono text-xs text-slate-100 focus:border-sky-500 focus:outline-none"
              >
                <option value="">
                  Active / Latest Vault Guest ({state.ff_uid || accounts[accounts.length - 1]?.uid || 'None'})
                </option>
                {[...accounts].reverse().map((acc) => (
                  <option key={acc.uid} value={acc.uid}>
                    {acc.nickname} · {acc.uid}
                  </option>
                ))}
              </select>
            </div>

            {/* Check Nickname & Rename */}
            <div className="border-t border-slate-800/80 pt-3">
              <label className="block text-xs font-medium text-slate-300">
                Check Dirty Words / Rename Account
              </label>
              <div className="mt-1.5 flex flex-wrap gap-2">
                <input
                  type="text"
                  value={nickInput}
                  onChange={(e) => setNickInput(e.target.value)}
                  placeholder="Enter nickname to verify or apply..."
                  className="min-w-[180px] flex-1 rounded-lg border border-slate-700 bg-[#090D16] px-3 py-2 text-sm text-slate-100 placeholder:text-slate-500 focus:border-sky-500 focus:outline-none"
                />
                <button
                  type="button"
                  disabled={toolBusy !== null}
                  onClick={handleCheckNick}
                  className="rounded-lg border border-slate-700 bg-slate-800 px-3.5 py-2 text-xs font-semibold text-slate-200 transition hover:bg-slate-700 disabled:opacity-50"
                >
                  {toolBusy === 'check' ? 'Checking...' : 'Check Nick'}
                </button>
                <button
                  type="button"
                  disabled={toolBusy !== null}
                  onClick={handleRename}
                  className="rounded-lg bg-sky-500 px-3.5 py-2 text-xs font-semibold text-slate-950 transition hover:bg-sky-400 disabled:opacity-50"
                >
                  {toolBusy === 'rename' ? 'Renaming...' : 'Rename Guest'}
                </button>
              </div>
              {dirtyStatus && (
                <div className="mt-1.5 font-mono text-xs text-slate-300">{dirtyStatus}</div>
              )}
            </div>

            {/* Bio Changer */}
            <div className="border-t border-slate-800/80 pt-3">
              <label className="block text-xs font-medium text-slate-300">
                Update Social Signature (/UpdateSocialBasicInfo)
              </label>
              <div className="mt-1.5 flex flex-wrap gap-2">
                <input
                  type="text"
                  value={bioInput}
                  onChange={(e) => setBioInput(e.target.value)}
                  className="min-w-[180px] flex-1 rounded-lg border border-slate-700 bg-[#090D16] px-3 py-2 font-mono text-xs text-slate-100 focus:border-emerald-500 focus:outline-none"
                />
                <button
                  type="button"
                  disabled={toolBusy !== null}
                  onClick={handleUpdateBio}
                  className="inline-flex items-center gap-1.5 rounded-lg bg-emerald-500 px-3.5 py-2 text-xs font-semibold text-slate-950 transition hover:bg-emerald-400 disabled:opacity-50"
                >
                  <Sparkles className="h-3.5 w-3.5" />
                  {toolBusy === 'bio' ? 'Updating...' : 'Apply Bio'}
                </button>
              </div>
              <div className="mt-2 rounded-md border border-slate-800/80 bg-[#090D16]/70 px-3 py-2 text-xs">
                <span className="mr-2 font-mono text-[11px] text-slate-500">PREVIEW</span>
                {renderFreeFireBio(bioInput)}
              </div>
            </div>
          </div>
        </motion.section>
      </div>

      {/* Saved Guest Vault Table */}
      <motion.section
        initial={{ opacity: 0, y: 12 }}
        animate={{ opacity: 1, y: 0 }}
        transition={{ duration: 0.25, delay: 0.08 }}
        className="rounded-xl border border-slate-800/90 bg-[#111827]/90 p-5"
      >
        <div className="flex flex-wrap items-center justify-between gap-3 border-b border-slate-800/80 pb-4">
          <div>
            <h3 className="font-display text-base font-semibold text-slate-100">
              Guest Account Vault ({accounts.length})
            </h3>
            <p className="text-xs text-slate-400">
              Saved BD/Global guest credentials used by Likes, Visits, Lobby Bot, and Manager
            </p>
          </div>

          <div className="flex flex-wrap items-center gap-2">
            <div className="relative">
              <Search className="pointer-events-none absolute top-2.5 left-3 h-3.5 w-3.5 text-slate-500" />
              <input
                type="text"
                value={searchQuery}
                onChange={(e) => setSearchQuery(e.target.value)}
                placeholder="Search UID or nickname..."
                className="w-52 rounded-lg border border-slate-700 bg-[#090D16] py-1.5 pr-3 pl-8 text-xs text-slate-100 placeholder:text-slate-500 focus:border-emerald-500 focus:outline-none"
              />
            </div>

            <button
              type="button"
              onClick={() => setImportOpen(true)}
              className="inline-flex items-center gap-1.5 rounded-lg border border-slate-700 bg-slate-800/80 px-3 py-1.5 text-xs font-medium text-slate-200 transition hover:bg-slate-800"
            >
              <Upload className="h-3.5 w-3.5 text-sky-400" />
              Import UID:PW
            </button>

            <a
              href="/api/accounts/export?format=txt"
              download="account_bd.txt"
              className="inline-flex items-center gap-1.5 rounded-lg border border-slate-700 bg-slate-800/80 px-3 py-1.5 text-xs font-medium text-slate-200 transition hover:bg-slate-800"
            >
              <Download className="h-3.5 w-3.5 text-emerald-400" />
              .TXT
            </a>

            <a
              href="/api/accounts/export?format=json"
              download="accounts.json"
              className="inline-flex items-center gap-1.5 rounded-lg border border-slate-700 bg-slate-800/80 px-3 py-1.5 text-xs font-medium text-slate-200 transition hover:bg-slate-800"
            >
              <Download className="h-3.5 w-3.5 text-emerald-400" />
              .JSON
            </a>
          </div>
        </div>

        <div className="mt-4 overflow-x-auto">
          <table className="w-full min-w-[780px] text-left text-xs">
            <thead>
              <tr className="border-b border-slate-800 text-[11px] uppercase tracking-wider text-slate-400">
                <th className="py-2.5 pr-3 font-medium">Nickname</th>
                <th className="py-2.5 px-3 font-medium">Guest UID</th>
                <th className="py-2.5 px-3 font-medium">Account ID</th>
                <th className="py-2.5 px-3 font-medium">Region</th>
                <th className="py-2.5 px-3 font-medium">Bio Preview</th>
                <th className="py-2.5 px-3 font-medium">Created</th>
                <th className="py-2.5 pl-3 text-right font-medium">Actions</th>
              </tr>
            </thead>
            <tbody className="divide-y divide-slate-800/70">
              {filteredAccounts.length === 0 ? (
                <tr>
                  <td colSpan={7} className="py-8 text-center text-slate-500">
                    No matching guest accounts found.
                  </td>
                </tr>
              ) : (
                filteredAccounts.map((acc) => {
                  const isActive = state.ff_uid === acc.uid;
                  return (
                    <tr
                      key={acc.uid}
                      className={`transition-colors hover:bg-slate-800/35 ${
                        isActive ? 'bg-emerald-500/5' : ''
                      }`}
                    >
                      <td className="py-2.5 pr-3 font-medium text-slate-100">
                        <div className="flex items-center gap-2">
                          <span>{acc.nickname}</span>
                          {isActive && (
                            <span className="font-mono text-[10px] font-semibold text-emerald-400">
                              ACTIVE BOT
                            </span>
                          )}
                        </div>
                      </td>
                      <td className="py-2.5 px-3 font-mono text-slate-300">
                        <button
                          type="button"
                          onClick={() => handleCopyUid(acc.uid)}
                          className="inline-flex items-center gap-1.5 hover:text-emerald-300"
                          title="Copy Guest UID"
                        >
                          <span>{acc.uid}</span>
                          {copiedUid === acc.uid ? (
                            <Check className="h-3 w-3 text-emerald-400" />
                          ) : (
                            <Copy className="h-3 w-3 text-slate-500" />
                          )}
                        </button>
                      </td>
                      <td className="py-2.5 px-3 font-mono text-slate-400">
                        {acc.account_id || '—'}
                      </td>
                      <td className="py-2.5 px-3 font-mono text-slate-400">{acc.region}</td>
                      <td className="max-w-[200px] truncate py-2.5 px-3">
                        {acc.bio ? renderFreeFireBio(acc.bio) : <span className="text-slate-600">—</span>}
                      </td>
                      <td className="py-2.5 px-3 font-mono text-[11px] text-slate-500">
                        {acc.created_at_utc ? acc.created_at_utc.slice(0, 10) : '—'}
                      </td>
                      <td className="py-2.5 pl-3 text-right">
                        <div className="inline-flex items-center gap-1.5">
                          <button
                            type="button"
                            onClick={() => handleSetActiveBot(acc.uid)}
                            className="rounded-md border border-slate-700 bg-slate-800/80 px-2.5 py-1 text-[11px] font-medium text-emerald-300 hover:border-emerald-500/40"
                          >
                            Use Bot
                          </button>
                          <button
                            type="button"
                            onClick={() => onInspectUid(acc.uid)}
                            className="inline-flex items-center gap-1 rounded-md border border-slate-700 bg-slate-800/80 px-2.5 py-1 text-[11px] font-medium text-sky-300 hover:border-sky-500/40"
                            title="Inspect & Manage Account"
                          >
                            <Eye className="h-3 w-3" />
                            Manage
                          </button>
                          <button
                            type="button"
                            onClick={() => handleDeleteAccount(acc.uid)}
                            className="rounded-md border border-slate-800 p-1 text-slate-500 hover:border-rose-500/40 hover:text-rose-400"
                            title="Delete from Vault"
                          >
                            <Trash2 className="h-3.5 w-3.5" />
                          </button>
                        </div>
                      </td>
                    </tr>
                  );
                })
              )}
            </tbody>
          </table>
        </div>
      </motion.section>

      {/* Import Modal */}
      <AnimatePresence>
        {importOpen && (
          <motion.div
            initial={{ opacity: 0 }}
            animate={{ opacity: 1 }}
            exit={{ opacity: 0 }}
            className="fixed inset-0 z-50 flex items-center justify-center bg-black/70 p-4 backdrop-blur-sm"
            onClick={() => setImportOpen(false)}
          >
            <motion.form
              initial={{ opacity: 0, scale: 0.96, y: 8 }}
              animate={{ opacity: 1, scale: 1, y: 0 }}
              exit={{ opacity: 0, scale: 0.96, y: 8 }}
              onClick={(e) => e.stopPropagation()}
              onSubmit={handleImportSubmit}
              className="w-full max-w-lg rounded-xl border border-slate-800 bg-[#111827] p-6 shadow-2xl"
            >
              <div className="flex items-center justify-between border-b border-slate-800 pb-3">
                <h4 className="font-display text-lg font-semibold text-slate-100">
                  Import Guest Accounts (UID:PASSWORD)
                </h4>
                <button
                  type="button"
                  onClick={() => setImportOpen(false)}
                  className="text-slate-400 hover:text-slate-200"
                >
                  <X className="h-4 w-4" />
                </button>
              </div>
              <textarea
                rows={7}
                value={importRaw}
                onChange={(e) => setImportRaw(e.target.value)}
                placeholder={'4526982078:0D48EA4F99...\n4526982297:EA36F1F181...'}
                className="mt-4 w-full rounded-lg border border-slate-700 bg-[#090D16] p-3 font-mono text-xs text-slate-100 placeholder:text-slate-600 focus:border-emerald-500 focus:outline-none"
              />
              <div className="mt-4 flex justify-end gap-2.5">
                <button
                  type="button"
                  onClick={() => setImportOpen(false)}
                  className="rounded-lg border border-slate-700 px-3.5 py-2 text-xs font-medium text-slate-300 hover:bg-slate-800"
                >
                  Cancel
                </button>
                <button
                  type="submit"
                  className="rounded-lg bg-emerald-500 px-4 py-2 text-xs font-semibold text-slate-950 hover:bg-emerald-400"
                >
                  Import Accounts
                </button>
              </div>
            </motion.form>
          </motion.div>
        )}
      </AnimatePresence>
    </div>
  );
}
