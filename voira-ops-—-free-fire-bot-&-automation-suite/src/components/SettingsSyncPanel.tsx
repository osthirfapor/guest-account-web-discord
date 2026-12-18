import { useEffect, useState } from 'react';
import { motion } from 'framer-motion';
import {
  CheckCircle2,
  Clock,
  Cpu,
  FileDiff,
  GitBranch,
  GitCommitHorizontal,
  History,
  RefreshCw,
  Save,
  ShieldAlert,
} from 'lucide-react';
import type { GitHubSyncState, ToastItem } from '../types';

interface SettingsSyncPanelProps {
  syncState: GitHubSyncState;
  onRefreshSync: () => Promise<void>;
  onRefreshAccounts: () => Promise<void>;
  addToast: (toast: Omit<ToastItem, 'id'>) => void;
}

const STATUS_STYLE: Record<
  GitHubSyncState['last_status'],
  { label: string; text: string }
> = {
  NEVER: { label: 'NOT SYNCED YET', text: 'text-slate-400' },
  UP_TO_DATE: { label: 'UP TO DATE', text: 'text-emerald-400' },
  UPDATED: { label: 'UPDATED FROM GITHUB', text: 'text-sky-400' },
  ERROR: { label: 'SYNC ERROR', text: 'text-rose-400' },
};

export function SettingsSyncPanel({
  syncState,
  onRefreshSync,
  onRefreshAccounts,
  addToast,
}: SettingsSyncPanelProps) {
  const [repoUrl, setRepoUrl] = useState(syncState.repo_url);
  const [branch, setBranch] = useState(syncState.branch);
  const [autoEnabled, setAutoEnabled] = useState(syncState.auto_sync_enabled);
  const [intervalMin, setIntervalMin] = useState(syncState.auto_sync_interval_min);
  const [savingRepo, setSavingRepo] = useState(false);

  const [releaseVer, setReleaseVer] = useState(syncState.protocol.release_version);
  const [clientVer, setClientVer] = useState(syncState.protocol.client_version);
  const [clientCode, setClientCode] = useState(syncState.protocol.client_version_code);
  const [sigMd5, setSigMd5] = useState(syncState.protocol.signature_md5);
  const [savingProto, setSavingProto] = useState(false);

  useEffect(() => {
    setRepoUrl(syncState.repo_url);
    setBranch(syncState.branch);
    setAutoEnabled(syncState.auto_sync_enabled);
    setIntervalMin(syncState.auto_sync_interval_min);
    setReleaseVer(syncState.protocol.release_version);
    setClientVer(syncState.protocol.client_version);
    setClientCode(syncState.protocol.client_version_code);
    setSigMd5(syncState.protocol.signature_md5);
  }, [syncState]);

  async function handleSaveRepo(e: React.FormEvent) {
    e.preventDefault();
    setSavingRepo(true);
    try {
      const res = await fetch('/api/settings/sync/config', {
        method: 'POST',
        headers: { 'Content-Type': 'application/json' },
        body: JSON.stringify({
          repo_url: repoUrl.trim(),
          branch: branch.trim() || 'main',
          auto_sync_enabled: autoEnabled,
          auto_sync_interval_min: intervalMin,
        }),
      });
      const data = await res.json();
      if (!res.ok || !data.ok) {
        throw new Error(data.message || 'Could not save repository settings');
      }
      addToast({
        kind: 'success',
        title: 'Repository Settings Saved',
        detail: `${repoUrl.trim()} (${branch.trim() || 'main'})`,
      });
      await onRefreshSync();
    } catch (err) {
      addToast({
        kind: 'error',
        title: 'Save Failed',
        detail: err instanceof Error ? err.message : String(err),
      });
    } finally {
      setSavingRepo(false);
    }
  }

  async function handleSyncNow(force = false) {
    try {
      const res = await fetch('/api/settings/sync/now', {
        method: 'POST',
        headers: { 'Content-Type': 'application/json' },
        body: JSON.stringify({ force }),
      });
      const data = await res.json();
      if (!data.ok) {
        throw new Error(data.state?.last_error || 'Sync failed');
      }
      addToast({
        kind: data.updated ? 'success' : 'info',
        title: data.updated ? 'Scripts Synced from GitHub' : 'Repository Up to Date',
        detail:
          data.accountsAdded > 0
            ? `Merged +${data.accountsAdded} new guest account(s) into Vault`
            : `Commit ${data.state?.last_commit_short || ''}`,
      });
      await onRefreshSync();
      if (data.accountsAdded > 0) {
        await onRefreshAccounts();
      }
    } catch (err) {
      addToast({
        kind: 'error',
        title: 'GitHub Sync Failed',
        detail: err instanceof Error ? err.message : String(err),
      });
    }
  }

  async function handleSaveProtocol(e: React.FormEvent) {
    e.preventDefault();
    setSavingProto(true);
    try {
      const res = await fetch('/api/settings/protocol', {
        method: 'POST',
        headers: { 'Content-Type': 'application/json' },
        body: JSON.stringify({
          release_version: releaseVer.trim(),
          client_version: clientVer.trim(),
          client_version_code: clientCode.trim(),
          signature_md5: sigMd5.trim(),
        }),
      });
      const data = await res.json();
      if (!res.ok || !data.ok) throw new Error('Could not update protocol version');
      addToast({
        kind: 'success',
        title: 'Live Protocol Config Updated',
        detail: `${releaseVer.trim()} · ${clientVer.trim()}`,
      });
      await onRefreshSync();
    } catch (err) {
      addToast({
        kind: 'error',
        title: 'Update Failed',
        detail: err instanceof Error ? err.message : String(err),
      });
    } finally {
      setSavingProto(false);
    }
  }

  const st = STATUS_STYLE[syncState.last_status] || STATUS_STYLE.NEVER;

  return (
    <div className="space-y-6">
      {/* Top Grid: GitHub Repo Config + Live Sync Status */}
      <div className="grid grid-cols-1 gap-4 xl:grid-cols-12">
        {/* Repository Config */}
        <motion.section
          initial={{ opacity: 0, y: 10 }}
          animate={{ opacity: 1, y: 0 }}
          transition={{ duration: 0.2 }}
          className="xl:col-span-6 rounded-xl border border-slate-800/90 bg-[#111827]/90 p-5"
        >
          <div className="flex items-center justify-between border-b border-slate-800/80 pb-3.5">
            <div className="flex items-center gap-2">
              <GitBranch className="h-4 w-4 text-emerald-400" />
              <h3 className="font-display text-base font-semibold text-slate-100">
                GitHub Script Repository & Auto-Sync
              </h3>
            </div>
            <span className="font-mono text-xs text-slate-400">
              {syncState.tracked_scripts_count} Script Files
            </span>
          </div>

          <form onSubmit={handleSaveRepo} className="mt-4 space-y-4">
            <div>
              <label className="block text-xs font-medium text-slate-300">
                GitHub Repository URL
              </label>
              <input
                type="url"
                value={repoUrl}
                onChange={(e) => setRepoUrl(e.target.value)}
                placeholder="https://github.com/owner/repo.git"
                className="mt-1.5 w-full rounded-lg border border-slate-700 bg-[#090D16] px-3 py-2 font-mono text-xs text-slate-100 focus:border-emerald-500 focus:outline-none"
              />
            </div>

            <div className="grid grid-cols-1 gap-3 sm:grid-cols-2">
              <div>
                <label className="block text-xs font-medium text-slate-300">Branch</label>
                <input
                  type="text"
                  value={branch}
                  onChange={(e) => setBranch(e.target.value)}
                  placeholder="main"
                  className="mt-1.5 w-full rounded-lg border border-slate-700 bg-[#090D16] px-3 py-2 font-mono text-xs text-slate-100 focus:border-emerald-500 focus:outline-none"
                />
              </div>

              <div>
                <label className="block text-xs font-medium text-slate-300">
                  Check Interval
                </label>
                <select
                  value={intervalMin}
                  disabled={!autoEnabled}
                  onChange={(e) => setIntervalMin(Number(e.target.value))}
                  className="mt-1.5 w-full rounded-lg border border-slate-700 bg-[#090D16] px-3 py-2 font-mono text-xs text-slate-100 focus:border-emerald-500 focus:outline-none disabled:opacity-45"
                >
                  <option value={5}>Every 5 minutes</option>
                  <option value={15}>Every 15 minutes</option>
                  <option value={30}>Every 30 minutes</option>
                  <option value={60}>Every 60 minutes</option>
                </select>
              </div>
            </div>

            <label className="flex cursor-pointer items-center justify-between rounded-lg border border-slate-800/80 bg-[#090D16]/70 px-3.5 py-2.5">
              <div>
                <div className="text-sm font-medium text-slate-200">
                  Automatic Background Sync
                </div>
                <div className="text-xs text-slate-400">
                  Watches the repo for new commits and auto-applies script updates
                </div>
              </div>
              <input
                type="checkbox"
                checked={autoEnabled}
                onChange={(e) => setAutoEnabled(e.target.checked)}
                className="h-4 w-4 accent-emerald-500"
              />
            </label>

            <div className="flex flex-wrap items-center gap-2.5">
              <button
                type="submit"
                disabled={savingRepo}
                className="inline-flex items-center gap-1.5 rounded-lg border border-slate-700 bg-slate-800 px-3.5 py-2 text-xs font-semibold text-slate-100 hover:bg-slate-700 disabled:opacity-50"
              >
                <Save className="h-3.5 w-3.5 text-emerald-400" />
                {savingRepo ? 'Saving...' : 'Save Config'}
              </button>

              <button
                type="button"
                disabled={syncState.syncing}
                onClick={() => handleSyncNow(false)}
                className="inline-flex items-center gap-1.5 rounded-lg bg-emerald-500 px-4 py-2 text-xs font-semibold text-slate-950 hover:bg-emerald-400 disabled:opacity-50"
              >
                <RefreshCw className={`h-3.5 w-3.5 ${syncState.syncing ? 'animate-spin' : ''}`} />
                {syncState.syncing ? 'Syncing...' : 'Check & Sync Now'}
              </button>

              <button
                type="button"
                disabled={syncState.syncing}
                onClick={() => handleSyncNow(true)}
                className="inline-flex items-center gap-1.5 rounded-lg border border-sky-500/40 bg-sky-500/10 px-3.5 py-2 text-xs font-medium text-sky-300 hover:bg-sky-500/20 disabled:opacity-50"
              >
                Force Re-Sync
              </button>
            </div>
          </form>
        </motion.section>

        {/* Sync Status & Timestamps */}
        <motion.section
          initial={{ opacity: 0, y: 10 }}
          animate={{ opacity: 1, y: 0 }}
          transition={{ duration: 0.24, delay: 0.05 }}
          className="xl:col-span-6 rounded-xl border border-slate-800/90 bg-[#111827]/90 p-5 flex flex-col justify-between"
        >
          <div>
            <div className="flex items-center justify-between border-b border-slate-800/80 pb-3.5">
              <div className="flex items-center gap-2">
                <Clock className="h-4 w-4 text-sky-400" />
                <h3 className="font-display text-base font-semibold text-slate-100">
                  Last Sync & Commit Telemetry
                </h3>
              </div>
              <span className={`font-mono text-xs font-semibold ${st.text}`}>
                {syncState.syncing ? 'SYNCING...' : st.label}
              </span>
            </div>

            <div className="mt-4 grid grid-cols-1 gap-3 sm:grid-cols-2">
              <div className="rounded-lg border border-slate-800/80 bg-[#090D16]/75 p-3.5">
                <div className="text-[11px] uppercase tracking-wider text-slate-400">
                  Last Synced Time
                </div>
                <div className="mt-1 font-mono text-sm font-semibold text-emerald-300">
                  {syncState.last_synced_at_utc || 'Not synced yet'}
                </div>
              </div>

              <div className="rounded-lg border border-slate-800/80 bg-[#090D16]/75 p-3.5">
                <div className="text-[11px] uppercase tracking-wider text-slate-400">
                  Last Update Check
                </div>
                <div className="mt-1 font-mono text-sm font-semibold text-slate-200">
                  {syncState.last_checked_at_utc || 'Pending'}
                </div>
              </div>
            </div>

            <div className="mt-3 rounded-lg border border-slate-800/80 bg-[#090D16]/75 p-3.5 text-xs space-y-1.5">
              <div className="flex items-center justify-between">
                <span className="inline-flex items-center gap-1.5 font-medium text-slate-300">
                  <GitCommitHorizontal className="h-3.5 w-3.5 text-sky-400" />
                  Latest Commit
                </span>
                <span className="font-mono text-sky-300">
                  {syncState.last_commit_short || '—'}
                </span>
              </div>
              <div className="text-slate-200">
                {syncState.last_commit_message || 'No commit metadata loaded yet'}
              </div>
              <div className="font-mono text-[11px] text-slate-500">
                Author: {syncState.last_commit_author || '—'} · Committed:{' '}
                {syncState.last_commit_date_utc || '—'}
              </div>
            </div>

            {syncState.last_error && (
              <div className="mt-3 flex items-start gap-2 rounded-lg border border-rose-500/30 bg-rose-500/10 p-3 text-xs text-rose-200">
                <ShieldAlert className="mt-0.5 h-4 w-4 shrink-0 text-rose-400" />
                <span>{syncState.last_error}</span>
              </div>
            )}
          </div>

          <div className="mt-4 flex items-center gap-2 font-mono text-[11px] text-slate-400">
            <CheckCircle2 className="h-3.5 w-3.5 text-emerald-400" />
            <span>
              Protocol Active: {syncState.protocol.release_version} ({syncState.protocol.client_version}
              ) · {syncState.protocol.source_note}
            </span>
          </div>
        </motion.section>
      </div>

      {/* Bottom Grid: Live Protocol Config + Changed Files + Sync History */}
      <div className="grid grid-cols-1 gap-4 xl:grid-cols-12">
        {/* Hot-Reload Protocol Config */}
        <motion.section
          initial={{ opacity: 0, y: 12 }}
          animate={{ opacity: 1, y: 0 }}
          transition={{ duration: 0.25, delay: 0.08 }}
          className="xl:col-span-5 rounded-xl border border-slate-800/90 bg-[#111827]/90 p-5"
        >
          <div className="flex items-center justify-between border-b border-slate-800/80 pb-3.5">
            <div className="flex items-center gap-2">
              <Cpu className="h-4 w-4 text-amber-400" />
              <h3 className="font-display text-base font-semibold text-slate-100">
                Live Protocol Version Config
              </h3>
            </div>
            <span className="font-mono text-[11px] text-slate-400">Hot-Reloaded</span>
          </div>

          <form onSubmit={handleSaveProtocol} className="mt-4 space-y-3">
            <div className="grid grid-cols-2 gap-3">
              <div>
                <label className="block text-xs font-medium text-slate-300">
                  Release Version
                </label>
                <input
                  type="text"
                  value={releaseVer}
                  onChange={(e) => setReleaseVer(e.target.value)}
                  className="mt-1 w-full rounded-lg border border-slate-700 bg-[#090D16] px-3 py-2 font-mono text-xs text-slate-100 focus:border-amber-500 focus:outline-none"
                />
              </div>
              <div>
                <label className="block text-xs font-medium text-slate-300">
                  Client Version
                </label>
                <input
                  type="text"
                  value={clientVer}
                  onChange={(e) => setClientVer(e.target.value)}
                  className="mt-1 w-full rounded-lg border border-slate-700 bg-[#090D16] px-3 py-2 font-mono text-xs text-slate-100 focus:border-amber-500 focus:outline-none"
                />
              </div>
            </div>

            <div>
              <label className="block text-xs font-medium text-slate-300">
                Client Version Code
              </label>
              <input
                type="text"
                value={clientCode}
                onChange={(e) => setClientCode(e.target.value)}
                className="mt-1 w-full rounded-lg border border-slate-700 bg-[#090D16] px-3 py-2 font-mono text-xs text-slate-100 focus:border-amber-500 focus:outline-none"
              />
            </div>

            <div>
              <label className="block text-xs font-medium text-slate-300">
                APK Signature MD5
              </label>
              <input
                type="text"
                value={sigMd5}
                onChange={(e) => setSigMd5(e.target.value)}
                className="mt-1 w-full rounded-lg border border-slate-700 bg-[#090D16] px-3 py-2 font-mono text-xs text-slate-100 focus:border-amber-500 focus:outline-none"
              />
            </div>

            <button
              type="submit"
              disabled={savingProto}
              className="rounded-lg bg-amber-500 px-4 py-2 text-xs font-semibold text-slate-950 hover:bg-amber-400 disabled:opacity-50"
            >
              {savingProto ? 'Applying...' : 'Apply Protocol Version'}
            </button>
          </form>
        </motion.section>

        {/* Changed Files & Sync History */}
        <motion.section
          initial={{ opacity: 0, y: 12 }}
          animate={{ opacity: 1, y: 0 }}
          transition={{ duration: 0.25, delay: 0.1 }}
          className="xl:col-span-7 rounded-xl border border-slate-800/90 bg-[#111827]/90 p-5 space-y-5"
        >
          <div>
            <div className="flex items-center justify-between border-b border-slate-800/80 pb-3">
              <div className="flex items-center gap-2">
                <FileDiff className="h-4 w-4 text-sky-400" />
                <h3 className="font-display text-base font-semibold text-slate-100">
                  Last Synced Script Files ({syncState.changed_files.length})
                </h3>
              </div>
            </div>
            <div className="mt-3 max-h-40 overflow-y-auto divide-y divide-slate-800/60 rounded-lg border border-slate-800 bg-[#090D16] text-xs font-mono">
              {syncState.changed_files.length === 0 ? (
                <div className="p-4 text-center text-slate-500">
                  No file changes recorded yet. Click Check & Sync Now.
                </div>
              ) : (
                syncState.changed_files.map((f, i) => (
                  <div key={`${f.path}-${i}`} className="flex items-center gap-3 px-3 py-1.5">
                    <span className="w-5 text-emerald-400">{f.status}</span>
                    <span className="truncate text-slate-300">{f.path}</span>
                  </div>
                ))
              )}
            </div>
          </div>

          <div>
            <div className="flex items-center gap-2 border-b border-slate-800/80 pb-3">
              <History className="h-4 w-4 text-emerald-400" />
              <h3 className="font-display text-base font-semibold text-slate-100">
                Sync Check History
              </h3>
            </div>
            <div className="mt-3 max-h-44 overflow-y-auto divide-y divide-slate-800/60 rounded-lg border border-slate-800 bg-[#090D16] text-xs">
              {syncState.history.length === 0 ? (
                <div className="p-4 text-center text-slate-500">No sync runs logged yet.</div>
              ) : (
                syncState.history.map((item, idx) => (
                  <div
                    key={`${item.at_utc}-${idx}`}
                    className="flex flex-wrap items-center justify-between gap-2 px-3 py-2"
                  >
                    <div className="min-w-0">
                      <span
                        className={`mr-2 font-mono text-[11px] font-semibold ${
                          item.status === 'UPDATED'
                            ? 'text-sky-400'
                            : item.status === 'ERROR'
                              ? 'text-rose-400'
                              : 'text-emerald-400'
                        }`}
                      >
                        {item.status}
                      </span>
                      <span className="text-slate-200">{item.summary}</span>
                    </div>
                    <span className="font-mono text-[11px] text-slate-500">{item.at_utc}</span>
                  </div>
                ))
              )}
            </div>
          </div>
        </motion.section>
      </div>
    </div>
  );
}
