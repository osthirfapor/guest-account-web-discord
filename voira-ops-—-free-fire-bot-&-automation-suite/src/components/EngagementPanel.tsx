import { useState } from 'react';
import { motion } from 'framer-motion';
import { Activity, Eye, Flame, Heart, Play, Square, Users } from 'lucide-react';
import type { BotStateSnapshot, CatalogData, ToastItem } from '../types';

interface EngagementPanelProps {
  state: BotStateSnapshot;
  catalog: CatalogData;
  vaultCount: number;
  onRefreshState: () => Promise<void>;
  addToast: (toast: Omit<ToastItem, 'id'>) => void;
}

interface LikeResult {
  ok: boolean;
  error?: string;
  targetUid: number;
  playerNickname: string;
  playerRegion: string;
  likesBefore: number;
  likesAfter: number;
  likesGiven: number;
  accountsTried: number;
  status: number;
}

export function EngagementPanel({
  state,
  catalog,
  vaultCount,
  onRefreshState,
  addToast,
}: EngagementPanelProps) {
  // Likes
  const [likeUid, setLikeUid] = useState('');
  const [likeServer, setLikeServer] = useState(catalog.servers[0] || 'BD');
  const [likeBusy, setLikeBusy] = useState(false);
  const [likeResult, setLikeResult] = useState<LikeResult | null>(null);

  // Visits
  const [visitUid, setVisitUid] = useState('');
  const [visitMultiplier, setVisitMultiplier] = useState(100);
  const [visitConcurrency, setVisitConcurrency] = useState(40);
  const [visitBusy, setVisitBusy] = useState(false);

  // Streamer Spam
  const [spamUid, setSpamUid] = useState('');
  const [spamThreads, setSpamThreads] = useState(8);
  const [spamBusy, setSpamBusy] = useState(false);

  async function handleSendLikes(e: React.FormEvent) {
    e.preventDefault();
    if (!likeUid.trim()) {
      addToast({ kind: 'error', title: 'Enter a Target Player UID' });
      return;
    }
    setLikeBusy(true);
    setLikeResult(null);
    try {
      const res = await fetch('/api/like/send', {
        method: 'POST',
        headers: { 'Content-Type': 'application/json' },
        body: JSON.stringify({ targetUid: likeUid.trim(), server: likeServer }),
      });
      const data = (await res.json()) as LikeResult;
      setLikeResult(data);
      if (!res.ok || !data.ok) {
        throw new Error(data.error || 'Like request failed');
      }
      addToast({
        kind: 'success',
        title: `Likes Sent to ${data.playerNickname || likeUid}`,
        detail: `${data.likesBefore} → ${data.likesAfter} (+${data.likesGiven})`,
      });
    } catch (err) {
      addToast({
        kind: 'error',
        title: 'Like Request Failed',
        detail: err instanceof Error ? err.message : String(err),
      });
    } finally {
      setLikeBusy(false);
    }
  }

  async function handleStartVisit(e: React.FormEvent) {
    e.preventDefault();
    if (!visitUid.trim()) {
      addToast({ kind: 'error', title: 'Enter a Target Player UID' });
      return;
    }
    setVisitBusy(true);
    try {
      const res = await fetch('/api/visit/send', {
        method: 'POST',
        headers: { 'Content-Type': 'application/json' },
        body: JSON.stringify({
          targetUid: visitUid.trim(),
          multiplier: visitMultiplier,
          concurrency: visitConcurrency,
        }),
      });
      const data = await res.json();
      if (!res.ok || !data.ok) {
        throw new Error(data.message || 'Could not start visit burst');
      }
      addToast({
        kind: 'success',
        title: 'Visit Burst Started',
        detail: `Sending ${visitMultiplier} async profile requests`,
      });
      await onRefreshState();
    } catch (err) {
      addToast({
        kind: 'error',
        title: 'Visit Error',
        detail: err instanceof Error ? err.message : String(err),
      });
    } finally {
      setVisitBusy(false);
    }
  }

  async function handleStopVisit() {
    try {
      await fetch('/api/visit/stop', { method: 'POST' });
      addToast({ kind: 'info', title: 'Stopping Visit Burst' });
      await onRefreshState();
    } catch {
      addToast({ kind: 'error', title: 'Failed to stop visit burst' });
    }
  }

  async function handleStartSpam(e: React.FormEvent) {
    e.preventDefault();
    if (!spamUid.trim()) {
      addToast({ kind: 'error', title: 'Enter a Streamer / Target UID' });
      return;
    }
    setSpamBusy(true);
    try {
      const res = await fetch('/api/streamer-spam/start', {
        method: 'POST',
        headers: { 'Content-Type': 'application/json' },
        body: JSON.stringify({
          targetUid: spamUid.trim(),
          threads: spamThreads,
        }),
      });
      const data = await res.json();
      if (!res.ok || !data.ok) throw new Error(data.message || 'Could not start spam');
      addToast({
        kind: 'success',
        title: 'Streamer Spam Active',
        detail: `Workers: ${spamThreads} · Target: ${spamUid.trim()}`,
      });
      await onRefreshState();
    } catch (err) {
      addToast({
        kind: 'error',
        title: 'Spam Error',
        detail: err instanceof Error ? err.message : String(err),
      });
    } finally {
      setSpamBusy(false);
    }
  }

  async function handleStopSpam() {
    try {
      await fetch('/api/streamer-spam/stop', { method: 'POST' });
      addToast({ kind: 'info', title: 'Streamer Spam Stopped' });
      await onRefreshState();
    } catch {
      addToast({ kind: 'error', title: 'Failed to stop spam' });
    }
  }

  const vj = state.visit_job;
  const visitPct =
    vj.total > 0 ? Math.min(100, Math.round((vj.done / vj.total) * 100)) : 0;
  const sj = state.spam_job;

  return (
    <div className="grid grid-cols-1 gap-5 lg:grid-cols-3">
      {/* 1. Send Likes */}
      <motion.section
        initial={{ opacity: 0, y: 10 }}
        animate={{ opacity: 1, y: 0 }}
        transition={{ duration: 0.2 }}
        className="rounded-xl border border-slate-800/90 bg-[#111827]/90 p-5 flex flex-col justify-between"
      >
        <div>
          <div className="flex items-center justify-between border-b border-slate-800/80 pb-3.5">
            <div className="flex items-center gap-2">
              <Heart className="h-4 w-4 text-rose-400" />
              <h3 className="font-display text-base font-semibold text-slate-100">
                Profile Likes Engine
              </h3>
            </div>
            <span className="font-mono text-xs text-slate-400">{vaultCount} Vault Keys</span>
          </div>

          <p className="mt-3 text-xs text-slate-400">
            Dispatches signed <span className="font-mono text-slate-300">/LikeProfile</span> bursts
            across your Vault accounts and measures live before/after totals.
          </p>

          <form onSubmit={handleSendLikes} className="mt-4 space-y-3.5">
            <div>
              <label className="block text-xs font-medium text-slate-300">
                Target Player UID
              </label>
              <input
                type="text"
                value={likeUid}
                onChange={(e) => setLikeUid(e.target.value)}
                placeholder="e.g. 2070894318"
                className="mt-1.5 w-full rounded-lg border border-slate-700 bg-[#090D16] px-3 py-2 font-mono text-sm text-slate-100 placeholder:text-slate-600 focus:border-rose-500 focus:outline-none"
              />
            </div>

            <div>
              <label className="block text-xs font-medium text-slate-300">Region Server</label>
              <select
                value={likeServer}
                onChange={(e) => setLikeServer(e.target.value)}
                className="mt-1.5 w-full rounded-lg border border-slate-700 bg-[#090D16] px-3 py-2 font-mono text-xs text-slate-100 focus:border-rose-500 focus:outline-none"
              >
                {catalog.servers.map((srv) => (
                  <option key={srv} value={srv}>
                    {srv}
                  </option>
                ))}
              </select>
            </div>

            <button
              type="submit"
              disabled={likeBusy}
              className="w-full inline-flex items-center justify-center gap-2 rounded-lg bg-rose-500 px-4 py-2.5 text-sm font-semibold text-white transition hover:bg-rose-400 disabled:opacity-50"
            >
              <Heart className="h-4 w-4" />
              {likeBusy ? 'Dispatching Likes...' : 'Send Likes'}
            </button>
          </form>
        </div>

        {likeResult && (
          <div className="mt-5 rounded-lg border border-slate-800 bg-[#090D16]/80 p-3.5 text-xs">
            {likeResult.ok ? (
              <div className="space-y-1.5">
                <div className="flex items-center justify-between font-medium text-slate-100">
                  <span>{likeResult.playerNickname}</span>
                  <span className="font-mono text-slate-400">{likeResult.playerRegion}</span>
                </div>
                <div className="flex items-center justify-between font-mono text-slate-300">
                  <span>Before → After</span>
                  <span>
                    {likeResult.likesBefore.toLocaleString()} →{' '}
                    <strong className="text-emerald-400">
                      {likeResult.likesAfter.toLocaleString()}
                    </strong>
                  </span>
                </div>
                <div className="flex items-center justify-between font-mono text-slate-400">
                  <span>Added Likes</span>
                  <span className="text-emerald-400">+{likeResult.likesGiven}</span>
                </div>
                <div className="flex items-center justify-between font-mono text-slate-500">
                  <span>Accounts Tried</span>
                  <span>{likeResult.accountsTried}</span>
                </div>
              </div>
            ) : (
              <div className="text-rose-400">{likeResult.error}</div>
            )}
          </div>
        )}
      </motion.section>

      {/* 2. Send Visits Burst */}
      <motion.section
        initial={{ opacity: 0, y: 10 }}
        animate={{ opacity: 1, y: 0 }}
        transition={{ duration: 0.24, delay: 0.05 }}
        className="rounded-xl border border-slate-800/90 bg-[#111827]/90 p-5 flex flex-col justify-between"
      >
        <div>
          <div className="flex items-center justify-between border-b border-slate-800/80 pb-3.5">
            <div className="flex items-center gap-2">
              <Eye className="h-4 w-4 text-sky-400" />
              <h3 className="font-display text-base font-semibold text-slate-100">
                Async Profile Visits
              </h3>
            </div>
            <span className="font-mono text-xs text-slate-400">
              {vj.running ? 'ACTIVE' : 'READY'}
            </span>
          </div>

          <p className="mt-3 text-xs text-slate-400">
            Concurrent <span className="font-mono text-slate-300">/GetPlayerPersonalShow</span>{' '}
            burst across rotating Vault tokens (1–500 visits per run).
          </p>

          <form onSubmit={handleStartVisit} className="mt-4 space-y-3.5">
            <div>
              <label className="block text-xs font-medium text-slate-300">
                Target Player UID
              </label>
              <input
                type="text"
                value={visitUid}
                onChange={(e) => setVisitUid(e.target.value)}
                placeholder="e.g. 2070894318"
                className="mt-1.5 w-full rounded-lg border border-slate-700 bg-[#090D16] px-3 py-2 font-mono text-sm text-slate-100 placeholder:text-slate-600 focus:border-sky-500 focus:outline-none"
              />
            </div>

            <div className="grid grid-cols-2 gap-3">
              <div>
                <label className="block text-xs font-medium text-slate-300">
                  Visits (1–500)
                </label>
                <input
                  type="number"
                  min={1}
                  max={500}
                  value={visitMultiplier}
                  onChange={(e) =>
                    setVisitMultiplier(Math.max(1, Math.min(500, Number(e.target.value) || 1)))
                  }
                  className="mt-1.5 w-full rounded-lg border border-slate-700 bg-[#090D16] px-3 py-2 font-mono text-sm text-slate-100 focus:border-sky-500 focus:outline-none"
                />
              </div>
              <div>
                <label className="block text-xs font-medium text-slate-300">
                  Workers (5–80)
                </label>
                <input
                  type="number"
                  min={5}
                  max={80}
                  value={visitConcurrency}
                  onChange={(e) =>
                    setVisitConcurrency(Math.max(5, Math.min(80, Number(e.target.value) || 5)))
                  }
                  className="mt-1.5 w-full rounded-lg border border-slate-700 bg-[#090D16] px-3 py-2 font-mono text-sm text-slate-100 focus:border-sky-500 focus:outline-none"
                />
              </div>
            </div>

            {!vj.running ? (
              <button
                type="submit"
                disabled={visitBusy}
                className="w-full inline-flex items-center justify-center gap-2 rounded-lg bg-sky-500 px-4 py-2.5 text-sm font-semibold text-slate-950 transition hover:bg-sky-400 disabled:opacity-50"
              >
                <Play className="h-4 w-4" />
                {visitBusy ? 'Launching...' : `Send ${visitMultiplier} Visits`}
              </button>
            ) : (
              <button
                type="button"
                onClick={handleStopVisit}
                className="w-full inline-flex items-center justify-center gap-2 rounded-lg bg-rose-500 px-4 py-2.5 text-sm font-semibold text-white transition hover:bg-rose-400"
              >
                <Square className="h-4 w-4" />
                Stop Visit Burst
              </button>
            )}
          </form>
        </div>

        {(vj.running || vj.total > 0) && (
          <div className="mt-5 rounded-lg border border-slate-800 bg-[#090D16]/80 p-3.5 text-xs">
            <div className="flex items-center justify-between font-mono">
              <span className="text-slate-200">{vj.player_name || vj.target_uid}</span>
              <span className="text-sky-400">{visitPct}%</span>
            </div>
            <div className="mt-2 h-1.5 w-full overflow-hidden rounded-sm bg-slate-800">
              <motion.div
                initial={{ width: 0 }}
                animate={{ width: `${visitPct}%` }}
                transition={{ duration: 0.25 }}
                className="h-full bg-sky-400"
              />
            </div>
            <div className="mt-2 flex items-center justify-between font-mono text-[11px] text-slate-400">
              <span>
                Done: {vj.done}/{vj.total} (OK: {vj.ok})
              </span>
              <span>{vj.elapsed_sec.toFixed(1)}s</span>
            </div>
          </div>
        )}
      </motion.section>

      {/* 3. Streamer Spam Launcher */}
      <motion.section
        initial={{ opacity: 0, y: 10 }}
        animate={{ opacity: 1, y: 0 }}
        transition={{ duration: 0.28, delay: 0.1 }}
        className="rounded-xl border border-slate-800/90 bg-[#111827]/90 p-5 flex flex-col justify-between"
      >
        <div>
          <div className="flex items-center justify-between border-b border-slate-800/80 pb-3.5">
            <div className="flex items-center gap-2">
              <Flame className="h-4 w-4 text-amber-400" />
              <h3 className="font-display text-base font-semibold text-slate-100">
                Streamer Spam Burst
              </h3>
            </div>
            <span
              className={`font-mono text-xs ${
                sj.running ? 'text-amber-300' : 'text-slate-400'
              }`}
            >
              {sj.running ? 'RUNNING' : 'IDLE'}
            </span>
          </div>

          <p className="mt-3 text-xs text-slate-400">
            Sustained multi-worker profile telemetry loop over active Vault sessions until stopped.
          </p>

          <form onSubmit={handleStartSpam} className="mt-4 space-y-3.5">
            <div>
              <label className="block text-xs font-medium text-slate-300">
                Target / Streamer UID
              </label>
              <input
                type="text"
                value={spamUid}
                onChange={(e) => setSpamUid(e.target.value)}
                placeholder="e.g. 2070894318"
                className="mt-1.5 w-full rounded-lg border border-slate-700 bg-[#090D16] px-3 py-2 font-mono text-sm text-slate-100 placeholder:text-slate-600 focus:border-amber-500 focus:outline-none"
              />
            </div>

            <div>
              <label className="block text-xs font-medium text-slate-300">
                Concurrent Workers (1–32)
              </label>
              <div className="mt-1.5 flex items-center gap-3">
                <Users className="h-4 w-4 text-slate-500" />
                <input
                  type="number"
                  min={1}
                  max={32}
                  value={spamThreads}
                  onChange={(e) =>
                    setSpamThreads(Math.max(1, Math.min(32, Number(e.target.value) || 1)))
                  }
                  className="w-full rounded-lg border border-slate-700 bg-[#090D16] px-3 py-2 font-mono text-sm text-slate-100 focus:border-amber-500 focus:outline-none"
                />
              </div>
            </div>

            {!sj.running ? (
              <button
                type="submit"
                disabled={spamBusy}
                className="w-full inline-flex items-center justify-center gap-2 rounded-lg bg-amber-500 px-4 py-2.5 text-sm font-semibold text-slate-950 transition hover:bg-amber-400 disabled:opacity-50"
              >
                <Activity className="h-4 w-4" />
                {spamBusy ? 'Starting...' : 'Launch Streamer Spam'}
              </button>
            ) : (
              <button
                type="button"
                onClick={handleStopSpam}
                className="w-full inline-flex items-center justify-center gap-2 rounded-lg bg-rose-500 px-4 py-2.5 text-sm font-semibold text-white transition hover:bg-rose-400"
              >
                <Square className="h-4 w-4" />
                Stop Streamer Spam
              </button>
            )}
          </form>
        </div>

        {(sj.running || sj.sent > 0) && (
          <div className="mt-5 rounded-lg border border-slate-800 bg-[#090D16]/80 p-3.5 text-xs">
            <div className="flex items-center justify-between font-mono text-slate-300">
              <span>Target UID</span>
              <span>{sj.target_uid}</span>
            </div>
            <div className="mt-1.5 flex items-center justify-between font-mono text-slate-300">
              <span>Packets Sent / OK</span>
              <span className="text-amber-300">
                {sj.sent} / {sj.ok}
              </span>
            </div>
            <div className="mt-1.5 truncate font-mono text-[11px] text-slate-500">
              {sj.last_status}
            </div>
          </div>
        )}
      </motion.section>
    </div>
  );
}
