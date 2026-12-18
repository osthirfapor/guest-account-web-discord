import { useState } from 'react';
import { AnimatePresence, motion } from 'framer-motion';
import {
  ChevronDown,
  ChevronRight,
  Flame,
  Pause,
  Play,
  RefreshCw,
  RotateCcw,
  Search,
  Shield,
  Trash2,
  Trophy,
  Users,
} from 'lucide-react';
import type {
  CatalogData,
  GuildStateSnapshot,
  LiveClanInfo,
  SavedAccountSummary,
  ToastItem,
} from '../types';
import { renderFreeFireBio } from '../utils/ffFormat';

interface GuildBotPanelProps {
  guildState: GuildStateSnapshot;
  accounts: SavedAccountSummary[];
  catalog: CatalogData;
  onRefreshGuild: () => Promise<void>;
  onRefreshAccounts: () => Promise<void>;
  addToast: (toast: Omit<ToastItem, 'id'>) => void;
}

const STATUS_TEXT: Record<string, string> = {
  IDLE: 'text-slate-400',
  CONNECTING: 'text-amber-300',
  ONLINE: 'text-emerald-400',
  IN_QUEUE: 'text-sky-400',
  IN_MATCH: 'text-emerald-300',
  PAUSED: 'text-amber-400',
  ERROR: 'text-rose-400',
};

export function GuildBotPanel({
  guildState,
  accounts,
  catalog,
  onRefreshGuild,
  onRefreshAccounts,
  addToast,
}: GuildBotPanelProps) {
  const [clanIdInput, setClanIdInput] = useState('');
  const [regionInput, setRegionInput] = useState(catalog.servers[0] || 'BD');
  const [botCount, setBotCount] = useState(4);
  const [sourceMode, setSourceMode] = useState<'fresh' | 'vault'>('vault');
  const [launchBusy, setLaunchBusy] = useState(false);

  const [lookupClanId, setLookupClanId] = useState('');
  const [lookupRegion, setLookupRegion] = useState(catalog.servers[0] || 'BD');
  const [clanBusy, setClanBusy] = useState(false);
  const [activeClanInfo, setActiveClanInfo] = useState<LiveClanInfo | null>(null);
  const [showMembers, setShowMembers] = useState(false);
  const [squadBusy, setSquadBusy] = useState<string | null>(null);

  async function handleLaunchSquad(e: React.FormEvent) {
    e.preventDefault();
    const cid = clanIdInput.trim();
    if (!/^\d{4,20}$/.test(cid)) {
      addToast({ kind: 'error', title: 'Enter a valid numeric Guild / Clan ID' });
      return;
    }
    setLaunchBusy(true);
    try {
      const res = await fetch('/api/guild/launch', {
        method: 'POST',
        headers: { 'Content-Type': 'application/json' },
        body: JSON.stringify({
          clan_id: cid,
          region: regionInput,
          count: botCount,
          source: sourceMode,
        }),
      });
      const data = await res.json();
      if (!res.ok || data.ok === false) {
        throw new Error(data.message || 'Launch failed');
      }
      addToast({
        kind: 'success',
        title: `Launching ${botCount}-Bot Guild Squad`,
        detail: `Clan ${cid} (${regionInput})`,
      });
      if (!lookupClanId) setLookupClanId(cid);
      await onRefreshGuild();
      await onRefreshAccounts();
    } catch (err) {
      addToast({
        kind: 'error',
        title: 'Guild Launch Error',
        detail: err instanceof Error ? err.message : String(err),
      });
    } finally {
      setLaunchBusy(false);
    }
  }

  async function handleFetchClan(resetBaseline = false, cidOverride?: string, regOverride?: string) {
    const cid = (cidOverride || lookupClanId || clanIdInput).trim();
    const reg = (regOverride || lookupRegion || regionInput).trim();
    if (!/^\d{4,20}$/.test(cid)) {
      addToast({ kind: 'error', title: 'Enter a valid numeric Guild / Clan ID' });
      return;
    }
    setClanBusy(true);
    try {
      const res = resetBaseline
        ? await fetch('/api/guild/clan/reset-baseline', {
            method: 'POST',
            headers: { 'Content-Type': 'application/json' },
            body: JSON.stringify({ clan_id: cid, region: reg }),
          })
        : await fetch(
            `/api/guild/clan?clan_id=${encodeURIComponent(cid)}&region=${encodeURIComponent(reg)}`
          );
      const data = (await res.json()) as LiveClanInfo;
      if (!res.ok || !data.ok) {
        throw new Error(data.error || 'Could not fetch Guild info');
      }
      setActiveClanInfo(data);
      setLookupClanId(cid);
      addToast({
        kind: 'success',
        title: resetBaseline ? 'Glory Baseline Reset' : `Loaded ${data.clan_name}`,
        detail: `Total Glory ${data.total_glory.toLocaleString()} · Weekly ${data.weekly_glory.toLocaleString()}`,
      });
      await onRefreshGuild();
    } catch (err) {
      addToast({
        kind: 'error',
        title: 'Guild Lookup Failed',
        detail: err instanceof Error ? err.message : String(err),
      });
    } finally {
      setClanBusy(false);
    }
  }

  async function handleSquadAction(
    groupId: string,
    action: 'pause' | 'resume' | 'toggle_pause' | 'restart'
  ) {
    setSquadBusy(groupId);
    try {
      const res = await fetch('/api/guild/squad/action', {
        method: 'POST',
        headers: { 'Content-Type': 'application/json' },
        body: JSON.stringify({ group_id: groupId, action }),
      });
      const data = await res.json();
      if (!res.ok || !data.ok) throw new Error(data.message || 'Squad action failed');
      addToast({ kind: 'info', title: data.message || 'Updated Squad' });
      await onRefreshGuild();
    } catch (err) {
      addToast({
        kind: 'error',
        title: 'Squad Action Failed',
        detail: err instanceof Error ? err.message : String(err),
      });
    } finally {
      setSquadBusy(null);
    }
  }

  async function handleDeleteSquad(groupId: string) {
    setSquadBusy(groupId);
    try {
      const res = await fetch(`/api/guild/squad/${encodeURIComponent(groupId)}`, {
        method: 'DELETE',
      });
      const data = await res.json();
      if (!res.ok || !data.ok) throw new Error(data.message || 'Delete failed');
      addToast({ kind: 'info', title: data.message || `Deleted Squad #${groupId}` });
      await onRefreshGuild();
    } catch (err) {
      addToast({
        kind: 'error',
        title: 'Delete Failed',
        detail: err instanceof Error ? err.message : String(err),
      });
    } finally {
      setSquadBusy(null);
    }
  }

  async function handleBotPause(uid: string) {
    try {
      await fetch('/api/guild/bot/toggle-pause', {
        method: 'POST',
        headers: { 'Content-Type': 'application/json' },
        body: JSON.stringify({ uid }),
      });
      await onRefreshGuild();
    } catch {
      addToast({ kind: 'error', title: 'Could not toggle bot pause' });
    }
  }

  async function handleBotRestart(uid: string) {
    try {
      await fetch('/api/guild/bot/restart', {
        method: 'POST',
        headers: { 'Content-Type': 'application/json' },
        body: JSON.stringify({ uid }),
      });
      addToast({ kind: 'info', title: `Restarting bot ${uid}` });
      await onRefreshGuild();
    } catch {
      addToast({ kind: 'error', title: 'Could not restart bot' });
    }
  }

  const displayedClan =
    activeClanInfo ||
    (lookupClanId && guildState.clans[lookupClanId]) ||
    Object.values(guildState.clans)[0] ||
    null;

  const launchPct =
    guildState.launch_total > 0
      ? Math.min(100, Math.round((guildState.launch_done / guildState.launch_total) * 100))
      : 0;

  return (
    <div className="space-y-6">
      {/* Top Grid: Squad Launcher + Live Guild Glory Monitor */}
      <div className="grid grid-cols-1 gap-4 xl:grid-cols-12">
        {/* Guild Squad Launcher */}
        <motion.section
          initial={{ opacity: 0, y: 10 }}
          animate={{ opacity: 1, y: 0 }}
          transition={{ duration: 0.2 }}
          className="xl:col-span-6 rounded-xl border border-slate-800/90 bg-[#111827]/90 p-5"
        >
          <div className="flex items-center justify-between border-b border-slate-800/80 pb-3.5">
            <div className="flex items-center gap-2">
              <Shield className="h-4 w-4 text-emerald-400" />
              <h3 className="font-display text-base font-semibold text-slate-100">
                Guild Glory Squad Launcher
              </h3>
            </div>
            <span className="font-mono text-xs text-slate-400">
              {accounts.length} Vault Guests
            </span>
          </div>

          <form onSubmit={handleLaunchSquad} className="mt-4 space-y-4">
            <div className="grid grid-cols-1 gap-3 sm:grid-cols-2">
              <div>
                <label className="block text-xs font-medium text-slate-300">
                  Target Guild / Clan ID
                </label>
                <input
                  type="text"
                  value={clanIdInput}
                  onChange={(e) => setClanIdInput(e.target.value)}
                  placeholder="e.g. 3061234567"
                  className="mt-1.5 w-full rounded-lg border border-slate-700 bg-[#090D16] px-3 py-2 font-mono text-sm text-slate-100 placeholder:text-slate-600 focus:border-emerald-500 focus:outline-none"
                />
              </div>

              <div>
                <label className="block text-xs font-medium text-slate-300">Region</label>
                <select
                  value={regionInput}
                  onChange={(e) => setRegionInput(e.target.value)}
                  className="mt-1.5 w-full rounded-lg border border-slate-700 bg-[#090D16] px-3 py-2 font-mono text-xs text-slate-100 focus:border-emerald-500 focus:outline-none"
                >
                  {catalog.servers.map((srv) => (
                    <option key={srv} value={srv}>
                      {srv}
                    </option>
                  ))}
                </select>
              </div>
            </div>

            <div className="grid grid-cols-1 gap-3 sm:grid-cols-2">
              <div>
                <span className="block text-xs font-medium text-slate-300">
                  Squad Bot Count (1–4)
                </span>
                <div className="mt-1.5 grid grid-cols-4 rounded-lg border border-slate-800 bg-[#090D16] p-1">
                  {[1, 2, 3, 4].map((n) => {
                    const active = botCount === n;
                    return (
                      <button
                        key={n}
                        type="button"
                        onClick={() => setBotCount(n)}
                        className={`relative rounded-md py-1.5 font-mono text-xs font-semibold transition-colors ${
                          active ? 'text-slate-950' : 'text-slate-400 hover:text-slate-200'
                        }`}
                      >
                        {active && (
                          <motion.span
                            layoutId="guild-bot-count"
                            transition={{ type: 'spring', stiffness: 450, damping: 32 }}
                            className="absolute inset-0 rounded-md bg-emerald-400"
                          />
                        )}
                        <span className="relative z-10">{n}</span>
                      </button>
                    );
                  })}
                </div>
              </div>

              <div>
                <span className="block text-xs font-medium text-slate-300">Account Source</span>
                <div className="mt-1.5 grid grid-cols-2 rounded-lg border border-slate-800 bg-[#090D16] p-1">
                  {[
                    { id: 'vault' as const, label: 'Vault Guests' },
                    { id: 'fresh' as const, label: 'Create Fresh' },
                  ].map((opt) => {
                    const active = sourceMode === opt.id;
                    return (
                      <button
                        key={opt.id}
                        type="button"
                        onClick={() => setSourceMode(opt.id)}
                        className={`relative rounded-md py-1.5 text-xs font-semibold transition-colors ${
                          active ? 'text-slate-950' : 'text-slate-400 hover:text-slate-200'
                        }`}
                      >
                        {active && (
                          <motion.span
                            layoutId="guild-source-mode"
                            transition={{ type: 'spring', stiffness: 450, damping: 32 }}
                            className="absolute inset-0 rounded-md bg-sky-400"
                          />
                        )}
                        <span className="relative z-10">{opt.label}</span>
                      </button>
                    );
                  })}
                </div>
              </div>
            </div>

            {(guildState.launching || guildState.launch_text) && (
              <div className="rounded-lg border border-slate-800 bg-[#090D16]/80 p-3 text-xs">
                <div className="flex items-center justify-between font-mono">
                  <span className={guildState.launching ? 'text-emerald-400' : 'text-slate-300'}>
                    STEP {guildState.launch_step || 1}/3 · {guildState.launch_done}/
                    {guildState.launch_total || botCount}
                  </span>
                  <span className="text-slate-400">{launchPct}%</span>
                </div>
                <div className="mt-1 text-slate-300">{guildState.launch_text}</div>
                {guildState.launching && (
                  <div className="mt-2 h-1.5 w-full overflow-hidden rounded-sm bg-slate-800">
                    <motion.div
                      initial={{ width: 0 }}
                      animate={{ width: `${Math.max(10, launchPct)}%` }}
                      className="h-full bg-emerald-400"
                    />
                  </div>
                )}
              </div>
            )}

            <button
              type="submit"
              disabled={launchBusy || guildState.launching}
              className="inline-flex items-center gap-2 rounded-lg bg-emerald-500 px-4 py-2.5 text-sm font-semibold text-slate-950 transition hover:bg-emerald-400 disabled:opacity-50"
            >
              <Flame className="h-4 w-4" />
              {guildState.launching
                ? 'Launching Squad...'
                : `Launch ${botCount}-Bot Guild Squad`}
            </button>
          </form>
        </motion.section>

        {/* Live Guild Info & Glory Tracker */}
        <motion.section
          initial={{ opacity: 0, y: 10 }}
          animate={{ opacity: 1, y: 0 }}
          transition={{ duration: 0.24, delay: 0.05 }}
          className="xl:col-span-6 rounded-xl border border-slate-800/90 bg-[#111827]/90 p-5 flex flex-col justify-between"
        >
          <div>
            <div className="flex items-center justify-between border-b border-slate-800/80 pb-3.5">
              <div className="flex items-center gap-2">
                <Trophy className="h-4 w-4 text-amber-400" />
                <h3 className="font-display text-base font-semibold text-slate-100">
                  Live Guild & Glory Inspector
                </h3>
              </div>
              {displayedClan && (
                <button
                  type="button"
                  disabled={clanBusy}
                  onClick={() =>
                    handleFetchClan(true, displayedClan.clan_id, displayedClan.region)
                  }
                  className="inline-flex items-center gap-1 rounded-md border border-slate-700 bg-slate-800/70 px-2.5 py-1 text-[11px] font-medium text-slate-300 hover:text-amber-300 disabled:opacity-50"
                >
                  <RotateCcw className="h-3 w-3" />
                  Reset Baseline
                </button>
              )}
            </div>

            <div className="mt-4 flex flex-wrap gap-2">
              <input
                type="text"
                value={lookupClanId}
                onChange={(e) => setLookupClanId(e.target.value)}
                placeholder="Clan ID to inspect..."
                className="min-w-[160px] flex-1 rounded-lg border border-slate-700 bg-[#090D16] px-3 py-2 font-mono text-xs text-slate-100 placeholder:text-slate-600 focus:border-amber-500 focus:outline-none"
              />
              <select
                value={lookupRegion}
                onChange={(e) => setLookupRegion(e.target.value)}
                className="rounded-lg border border-slate-700 bg-[#090D16] px-2.5 py-2 font-mono text-xs text-slate-100 focus:border-amber-500 focus:outline-none"
              >
                {catalog.servers.map((srv) => (
                  <option key={srv} value={srv}>
                    {srv}
                  </option>
                ))}
              </select>
              <button
                type="button"
                disabled={clanBusy}
                onClick={() => handleFetchClan(false)}
                className="inline-flex items-center gap-1.5 rounded-lg bg-amber-500 px-3.5 py-2 text-xs font-semibold text-slate-950 transition hover:bg-amber-400 disabled:opacity-50"
              >
                <Search className="h-3.5 w-3.5" />
                {clanBusy ? 'Fetching...' : 'Fetch Glory'}
              </button>
            </div>
          </div>

          {displayedClan ? (
            <div className="mt-4 space-y-3">
              <div className="flex flex-wrap items-center justify-between gap-2 rounded-lg border border-slate-800/80 bg-[#090D16]/75 px-3.5 py-2.5">
                <div>
                  <div className="font-display text-base font-bold text-slate-50">
                    {displayedClan.clan_name}
                  </div>
                  <div className="font-mono text-[11px] text-slate-400">
                    ID {displayedClan.clan_id} · Lv.{displayedClan.level} ·{' '}
                    {displayedClan.region} · Members {displayedClan.member_count}/
                    {displayedClan.capacity}
                  </div>
                </div>
                <div className="text-right font-mono text-[11px] text-slate-400">
                  <div>Honor: {displayedClan.honor_points.toLocaleString()}</div>
                  <div>Leader: {displayedClan.captain_uid || '—'}</div>
                </div>
              </div>

              <div className="grid grid-cols-2 gap-3">
                <div className="rounded-lg border border-slate-800/80 bg-[#090D16]/75 p-3">
                  <div className="text-[11px] uppercase text-slate-400">Total Glory</div>
                  <div className="mt-1 font-mono text-xl font-bold text-amber-300">
                    {displayedClan.total_glory.toLocaleString()}
                  </div>
                  <div className="font-mono text-[11px] text-emerald-400">
                    +{displayedClan.gained_total_glory ?? 0} gained
                  </div>
                </div>

                <div className="rounded-lg border border-slate-800/80 bg-[#090D16]/75 p-3">
                  <div className="text-[11px] uppercase text-slate-400">Weekly Glory</div>
                  <div className="mt-1 font-mono text-xl font-bold text-sky-400">
                    {displayedClan.weekly_glory.toLocaleString()}
                  </div>
                  <div className="font-mono text-[11px] text-emerald-400">
                    +{displayedClan.gained_weekly_glory ?? 0} weekly delta
                  </div>
                </div>
              </div>

              {displayedClan.slogan && (
                <div className="rounded-lg border border-slate-800/70 bg-[#090D16]/60 px-3 py-2 text-xs">
                  {renderFreeFireBio(displayedClan.slogan)}
                </div>
              )}

              {displayedClan.members.length > 0 && (
                <div>
                  <button
                    type="button"
                    onClick={() => setShowMembers((v) => !v)}
                    className="inline-flex items-center gap-1.5 text-xs font-medium text-slate-400 hover:text-slate-200"
                  >
                    {showMembers ? (
                      <ChevronDown className="h-3.5 w-3.5" />
                    ) : (
                      <ChevronRight className="h-3.5 w-3.5" />
                    )}
                    Guild Member Contributions ({displayedClan.members.length})
                  </button>
                  {showMembers && (
                    <div className="mt-2 max-h-44 overflow-y-auto divide-y divide-slate-800/70 rounded-lg border border-slate-800 bg-[#090D16] text-xs">
                      {displayedClan.members.slice(0, 20).map((m) => (
                        <div
                          key={m.uid}
                          className="flex items-center justify-between px-3 py-1.5"
                        >
                          <span className="text-slate-200">
                            {m.nickname}{' '}
                            <span className="font-mono text-[11px] text-slate-500">
                              ({m.uid})
                            </span>
                          </span>
                          <span className="font-mono text-amber-300">
                            {m.weekly_glory} weekly
                          </span>
                        </div>
                      ))}
                    </div>
                  )}
                </div>
              )}
            </div>
          ) : (
            <div className="mt-6 rounded-lg border border-dashed border-slate-800 p-6 text-center text-xs text-slate-500">
              Enter any Guild / Clan ID and click Fetch Glory to monitor live member count,
              honor points, and weekly/total glory progress.
            </div>
          )}
        </motion.section>
      </div>

      {/* Launched Guild Squads */}
      <section className="space-y-4">
        <div className="flex items-center justify-between">
          <div className="flex items-center gap-2">
            <Users className="h-4 w-4 text-sky-400" />
            <h3 className="font-display text-base font-semibold text-slate-100">
              Active Guild Squads ({guildState.squads.length})
            </h3>
          </div>
          <span className="font-mono text-xs text-slate-400">
            Coordinated BR Ranked Lobby & Auto-Join Units
          </span>
        </div>

        {guildState.squads.length === 0 ? (
          <div className="rounded-xl border border-slate-800/90 bg-[#111827]/70 p-8 text-center text-sm text-slate-500">
            No Guild Squads launched yet. Enter a Target Guild ID above to create and connect a
            1–4 bot squad.
          </div>
        ) : (
          <div className="space-y-4">
            <AnimatePresence>
              {[...guildState.squads].reverse().map((sq) => {
                const allPaused = sq.bots.every((b) => b.paused);
                const totalMatches = sq.bots.reduce((acc, b) => acc + b.matches_played, 0);
                return (
                  <motion.div
                    key={sq.group_id}
                    initial={{ opacity: 0, y: 8 }}
                    animate={{ opacity: 1, y: 0 }}
                    exit={{ opacity: 0, y: -6 }}
                    className="rounded-xl border border-slate-800/90 bg-[#111827]/90 p-5"
                  >
                    <div className="flex flex-wrap items-center justify-between gap-3 border-b border-slate-800/80 pb-3.5">
                      <div>
                        <div className="flex items-center gap-2.5">
                          <span className="font-display text-base font-semibold text-slate-100">
                            {sq.clan_name}
                          </span>
                          <span className="font-mono text-xs text-emerald-400">
                            #{sq.group_id}
                          </span>
                        </div>
                        <div className="mt-0.5 font-mono text-xs text-slate-400">
                          Clan {sq.clan_id} · {sq.region} · Team Code: {sq.team_code || '—'} ·
                          Matches: {totalMatches}
                        </div>
                      </div>

                      <div className="flex flex-wrap items-center gap-2">
                        <button
                          type="button"
                          onClick={() => handleFetchClan(false, sq.clan_id, sq.region)}
                          className="inline-flex items-center gap-1 rounded-lg border border-slate-700 bg-slate-800/80 px-3 py-1.5 text-xs font-medium text-amber-300 hover:bg-slate-800"
                        >
                          <Trophy className="h-3.5 w-3.5" />
                          Sync Glory
                        </button>

                        <button
                          type="button"
                          disabled={squadBusy === sq.group_id}
                          onClick={() => handleSquadAction(sq.group_id, 'toggle_pause')}
                          className="inline-flex items-center gap-1 rounded-lg border border-slate-700 bg-slate-800/80 px-3 py-1.5 text-xs font-medium text-slate-200 hover:bg-slate-800"
                        >
                          {allPaused ? (
                            <>
                              <Play className="h-3.5 w-3.5 text-emerald-400" />
                              Resume Squad
                            </>
                          ) : (
                            <>
                              <Pause className="h-3.5 w-3.5 text-amber-400" />
                              Pause Squad
                            </>
                          )}
                        </button>

                        <button
                          type="button"
                          disabled={squadBusy === sq.group_id}
                          onClick={() => handleSquadAction(sq.group_id, 'restart')}
                          className="inline-flex items-center gap-1 rounded-lg border border-slate-700 bg-slate-800/80 px-3 py-1.5 text-xs font-medium text-sky-300 hover:bg-slate-800"
                        >
                          <RefreshCw className="h-3.5 w-3.5" />
                          Restart
                        </button>

                        <button
                          type="button"
                          disabled={squadBusy === sq.group_id}
                          onClick={() => handleDeleteSquad(sq.group_id)}
                          className="inline-flex items-center gap-1 rounded-lg border border-rose-500/30 bg-rose-500/10 px-3 py-1.5 text-xs font-medium text-rose-300 hover:bg-rose-500/20"
                        >
                          <Trash2 className="h-3.5 w-3.5" />
                          Delete
                        </button>
                      </div>
                    </div>

                    <div className="mt-3 overflow-x-auto">
                      <table className="w-full min-w-[680px] text-left text-xs">
                        <thead>
                          <tr className="border-b border-slate-800 text-[11px] uppercase tracking-wider text-slate-500">
                            <th className="py-2 pr-3 font-medium">Bot Nickname</th>
                            <th className="py-2 px-3 font-medium">UID / Account ID</th>
                            <th className="py-2 px-3 font-medium">Guild Join</th>
                            <th className="py-2 px-3 font-medium">Live Status</th>
                            <th className="py-2 px-3 font-medium">Matches</th>
                            <th className="py-2 pl-3 text-right font-medium">Controls</th>
                          </tr>
                        </thead>
                        <tbody className="divide-y divide-slate-800/60">
                          {sq.bots.map((b, idx) => (
                            <tr key={b.uid} className="hover:bg-slate-800/30">
                              <td className="py-2 pr-3 font-medium text-slate-100">
                                {b.nickname}
                                {idx === 0 && (
                                  <span className="ml-2 font-mono text-[10px] text-sky-400">
                                    LEADER
                                  </span>
                                )}
                              </td>
                              <td className="py-2 px-3 font-mono text-slate-400">
                                {b.uid} · {b.account_id || '—'}
                              </td>
                              <td className="py-2 px-3 font-mono">
                                <span
                                  className={
                                    b.join_ok ? 'text-emerald-400' : 'text-amber-400'
                                  }
                                >
                                  {b.join_detail}
                                </span>
                              </td>
                              <td className="py-2 px-3 font-mono font-semibold">
                                <span className={STATUS_TEXT[b.status] || 'text-slate-300'}>
                                  {b.status}
                                </span>
                              </td>
                              <td className="py-2 px-3 font-mono text-slate-200">
                                {b.matches_played}
                              </td>
                              <td className="py-2 pl-3 text-right">
                                <div className="inline-flex items-center gap-1.5">
                                  <button
                                    type="button"
                                    onClick={() => handleBotPause(b.uid)}
                                    className="rounded-md border border-slate-700 bg-slate-800/70 px-2 py-1 text-[11px] text-slate-200 hover:border-slate-600"
                                  >
                                    {b.paused ? 'Resume' : 'Pause'}
                                  </button>
                                  <button
                                    type="button"
                                    onClick={() => handleBotRestart(b.uid)}
                                    className="rounded-md border border-slate-700 bg-slate-800/70 px-2 py-1 text-[11px] text-sky-300 hover:border-sky-500/40"
                                  >
                                    Restart
                                  </button>
                                </div>
                              </td>
                            </tr>
                          ))}
                        </tbody>
                      </table>
                    </div>
                  </motion.div>
                );
              })}
            </AnimatePresence>
          </div>
        )}
      </section>
    </div>
  );
}
