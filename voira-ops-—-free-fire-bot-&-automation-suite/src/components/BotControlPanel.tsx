import { useState } from 'react';
import { AnimatePresence, motion } from 'framer-motion';
import {
  Check,
  Copy,
  Crosshair,
  Play,
  RefreshCw,
  ShieldAlert,
  Square,
  Swords,
  UserCheck,
  Users,
  X,
  Zap,
} from 'lucide-react';
import type {
  BotStateSnapshot,
  CatalogData,
  MatchModeKey,
  SavedAccountSummary,
  ToastItem,
} from '../types';
import { TacticalRadar } from './TacticalRadar';

interface BotControlPanelProps {
  state: BotStateSnapshot;
  accounts: SavedAccountSummary[];
  catalog: CatalogData;
  onRefreshState: () => Promise<void>;
  addToast: (toast: Omit<ToastItem, 'id'>) => void;
}

const PHASE_META: Record<
  BotStateSnapshot['phase'],
  { label: string; dot: string; text: string }
> = {
  idle: { label: 'OFFLINE', dot: 'bg-slate-500', text: 'text-slate-400' },
  starting: { label: 'BOOTING', dot: 'bg-amber-400', text: 'text-amber-300' },
  lobby: { label: 'IN LOBBY', dot: 'bg-emerald-400', text: 'text-emerald-300' },
  queue: { label: 'MATCHMAKING', dot: 'bg-sky-400', text: 'text-sky-300' },
  in_match: { label: 'IN MATCH (UDP)', dot: 'bg-emerald-400', text: 'text-emerald-300' },
};

export function BotControlPanel({
  state,
  accounts,
  catalog,
  onRefreshState,
  addToast,
}: BotControlPanelProps) {
  const [busyAction, setBusyAction] = useState<string | null>(null);
  const [copiedCode, setCopiedCode] = useState(false);
  const [credModalOpen, setCredModalOpen] = useState(false);
  const [selectedVaultUid, setSelectedVaultUid] = useState(state.ff_uid || '');
  const [customUid, setCustomUid] = useState('');
  const [customPassword, setCustomPassword] = useState('');

  const phaseInfo = PHASE_META[state.phase] || PHASE_META.idle;

  async function postJson<T = Record<string, unknown>>(
    url: string,
    body?: Record<string, unknown>
  ): Promise<T> {
    const res = await fetch(url, {
      method: 'POST',
      headers: { 'Content-Type': 'application/json' },
      body: body ? JSON.stringify(body) : '{}',
    });
    const data = await res.json();
    if (!res.ok) {
      throw new Error(data.message || data.error || `Request failed (${res.status})`);
    }
    return data as T;
  }

  async function runAction(
    key: string,
    fn: () => Promise<{ ok?: boolean; message?: string }>,
    successTitle: string
  ) {
    setBusyAction(key);
    try {
      const res = await fn();
      if (res && res.ok === false) {
        addToast({
          kind: 'error',
          title: 'Action Rejected',
          detail: res.message || 'Operation could not complete.',
        });
      } else {
        addToast({
          kind: 'success',
          title: successTitle,
          detail: res?.message,
        });
      }
      await onRefreshState();
    } catch (err) {
      addToast({
        kind: 'error',
        title: 'Request Error',
        detail: err instanceof Error ? err.message : String(err),
      });
    } finally {
      setBusyAction(null);
    }
  }

  async function handleCopyTeamCode() {
    if (!state.team_code) return;
    try {
      await navigator.clipboard.writeText(state.team_code);
      setCopiedCode(true);
      addToast({ kind: 'success', title: 'Team Code Copied', detail: state.team_code });
      setTimeout(() => setCopiedCode(false), 1600);
    } catch {
      addToast({ kind: 'error', title: 'Clipboard unavailable' });
    }
  }

  async function handleApplyCredentials(e: React.FormEvent) {
    e.preventDefault();
    const uidToUse = customUid.trim() || selectedVaultUid;
    if (!uidToUse) {
      addToast({ kind: 'error', title: 'Select a Vault account or enter a UID' });
      return;
    }
    await runAction(
      'creds',
      () =>
        postJson('/api/bot/credentials', {
          uid: uidToUse,
          password: customPassword.trim() || undefined,
        }),
      'Bot Credentials Updated'
    );
    setCredModalOpen(false);
    setCustomPassword('');
  }

  const modeKeys = Object.keys(catalog.modes) as MatchModeKey[];

  return (
    <div className="space-y-6">
      {/* Primary Command Strip */}
      <div className="grid grid-cols-1 gap-4 xl:grid-cols-12">
        {/* Team Code & Lobby Command Card */}
        <motion.section
          initial={{ opacity: 0, y: 10 }}
          animate={{ opacity: 1, y: 0 }}
          transition={{ duration: 0.2 }}
          className="xl:col-span-7 rounded-xl border border-slate-800/90 bg-[#111827]/90 p-5"
        >
          <div className="flex flex-wrap items-center justify-between gap-3 border-b border-slate-800/80 pb-4">
            <div className="flex items-center gap-2.5">
              <span
                className={`h-2.5 w-2.5 rounded-full ${phaseInfo.dot} ${
                  state.running ? 'animate-pulse' : ''
                }`}
              />
              <span className={`font-mono text-xs font-semibold tracking-wider ${phaseInfo.text}`}>
                {phaseInfo.label}
              </span>
              <span className="text-slate-600">·</span>
              <span className="font-mono text-xs text-slate-400">
                {state.region || 'BD'} · {state.ff_nickname || 'No Active Guest'}
              </span>
            </div>

            <button
              type="button"
              onClick={() => {
                setSelectedVaultUid(state.ff_uid || accounts[accounts.length - 1]?.uid || '');
                setCredModalOpen(true);
              }}
              className="inline-flex items-center gap-1.5 rounded-lg border border-slate-700/80 bg-slate-800/60 px-3 py-1.5 text-xs font-medium text-slate-200 transition hover:border-slate-600 hover:bg-slate-800"
            >
              <UserCheck className="h-3.5 w-3.5 text-emerald-400" />
              Switch Guest ({state.ff_uid ? `...${state.ff_uid.slice(-4)}` : 'None'})
            </button>
          </div>

          {/* Big Team Code Display */}
          <div className="mt-5 flex flex-col gap-5 sm:flex-row sm:items-center sm:justify-between">
            <div>
              <div className="text-xs font-medium uppercase tracking-wider text-slate-400">
                Active Squad Team Code
              </div>
              <div className="mt-1.5 flex items-center gap-3">
                <span className="font-mono text-4xl font-bold tracking-[0.14em] text-slate-50 sm:text-5xl">
                  {state.team_code || '-------'}
                </span>
                {state.team_code && (
                  <button
                    type="button"
                    onClick={handleCopyTeamCode}
                    className="inline-flex h-10 w-10 items-center justify-center rounded-lg border border-slate-700/80 bg-slate-800/70 text-slate-300 transition hover:border-emerald-500/50 hover:text-emerald-300"
                    title="Copy Team Code"
                  >
                    {copiedCode ? (
                      <Check className="h-4 w-4 text-emerald-400" />
                    ) : (
                      <Copy className="h-4 w-4" />
                    )}
                  </button>
                )}
              </div>
              <div className="mt-2 font-mono text-xs text-slate-400">
                UID: {state.ff_uid || '—'} · Account ID: {state.account_id || '—'} · Lobby:{' '}
                {state.lobby_tcp || 'Disconnected'}
              </div>
            </div>

            {/* Mode Switcher */}
            <div className="flex flex-col items-start sm:items-end gap-2">
              <span className="text-[11px] font-medium uppercase tracking-wider text-slate-400">
                Queue Mode
              </span>
              <div className="inline-flex rounded-lg border border-slate-800 bg-[#090D16] p-1">
                {modeKeys.map((modeKey) => {
                  const active = state.mode === modeKey;
                  return (
                    <button
                      key={modeKey}
                      type="button"
                      onClick={() =>
                        runAction(
                          `mode-${modeKey}`,
                          () => postJson('/api/bot/settings', { mode: modeKey }),
                          `Mode switched to ${catalog.modes[modeKey].label}`
                        )
                      }
                      className={`relative rounded-md px-3 py-1.5 text-xs font-semibold transition-colors ${
                        active ? 'text-slate-950' : 'text-slate-400 hover:text-slate-200'
                      }`}
                    >
                      {active && (
                        <motion.span
                          layoutId="bot-mode-indicator"
                          transition={{ type: 'spring', stiffness: 450, damping: 32 }}
                          className="absolute inset-0 rounded-md bg-emerald-400"
                        />
                      )}
                      <span className="relative z-10 uppercase">{modeKey}</span>
                    </button>
                  );
                })}
              </div>
              <span className="text-xs text-slate-400">
                {catalog.modes[state.mode]?.label || state.mode}
              </span>
            </div>
          </div>

          {/* Primary Action Bar */}
          <div className="mt-6 flex flex-wrap items-center gap-2.5">
            {!state.running ? (
              <>
                <button
                  type="button"
                  disabled={busyAction !== null}
                  onClick={() =>
                    runAction(
                      'start',
                      () => postJson('/api/bot/start', { fresh: false }),
                      'Bot Connected to Lobby'
                    )
                  }
                  className="inline-flex items-center gap-2 rounded-lg bg-emerald-500 px-4 py-2.5 text-sm font-semibold text-slate-950 transition hover:bg-emerald-400 disabled:opacity-50 whitespace-nowrap"
                >
                  <Play className="h-4 w-4" />
                  {busyAction === 'start' ? 'Connecting...' : 'Start Bot'}
                </button>
                <button
                  type="button"
                  disabled={busyAction !== null}
                  onClick={() =>
                    runAction(
                      'start-fresh',
                      () => postJson('/api/bot/start', { fresh: true }),
                      'Fresh Guest Created & Bot Started'
                    )
                  }
                  className="inline-flex items-center gap-2 rounded-lg border border-sky-500/40 bg-sky-500/10 px-4 py-2.5 text-sm font-medium text-sky-300 transition hover:bg-sky-500/20 disabled:opacity-50 whitespace-nowrap"
                >
                  <Zap className="h-4 w-4" />
                  {busyAction === 'start-fresh' ? 'Registering Guest...' : 'Fresh Guest & Start'}
                </button>
              </>
            ) : (
              <>
                <button
                  type="button"
                  disabled={busyAction !== null}
                  onClick={() =>
                    runAction('stop', () => postJson('/api/bot/stop'), 'Bot Stopped')
                  }
                  className="inline-flex items-center gap-2 rounded-lg bg-rose-500 px-4 py-2.5 text-sm font-semibold text-white transition hover:bg-rose-400 disabled:opacity-50 whitespace-nowrap"
                >
                  <Square className="h-4 w-4" />
                  Stop Bot
                </button>
                <button
                  type="button"
                  disabled={busyAction !== null}
                  onClick={() =>
                    runAction(
                      'new-team',
                      () => postJson('/api/bot/new-team'),
                      'Requested New Team Code'
                    )
                  }
                  className="inline-flex items-center gap-2 rounded-lg border border-slate-700 bg-slate-800/80 px-3.5 py-2.5 text-sm font-medium text-slate-200 transition hover:border-slate-600 hover:bg-slate-800 disabled:opacity-50 whitespace-nowrap"
                >
                  <RefreshCw className="h-4 w-4 text-sky-400" />
                  New Team Code
                </button>
                {!state.queue && state.phase !== 'in_match' ? (
                  <button
                    type="button"
                    disabled={busyAction !== null}
                    onClick={() =>
                      runAction(
                        'start-match',
                        () => postJson('/api/bot/start-match'),
                        'Matchmaking Started'
                      )
                    }
                    className="inline-flex items-center gap-2 rounded-lg border border-emerald-500/40 bg-emerald-500/15 px-4 py-2.5 text-sm font-semibold text-emerald-300 transition hover:bg-emerald-500/25 disabled:opacity-50 whitespace-nowrap"
                  >
                    <Swords className="h-4 w-4" />
                    Start Match
                  </button>
                ) : (
                  <button
                    type="button"
                    disabled={busyAction !== null}
                    onClick={() =>
                      runAction(
                        'cancel-match',
                        () => postJson('/api/bot/cancel-match'),
                        'Match Queue Cancelled'
                      )
                    }
                    className="inline-flex items-center gap-2 rounded-lg border border-amber-500/40 bg-amber-500/15 px-4 py-2.5 text-sm font-semibold text-amber-300 transition hover:bg-amber-500/25 disabled:opacity-50 whitespace-nowrap"
                  >
                    <X className="h-4 w-4" />
                    Cancel Queue
                  </button>
                )}
              </>
            )}
          </div>

          {state.last_error && (
            <div className="mt-4 flex items-start gap-2.5 rounded-lg border border-rose-500/30 bg-rose-500/10 px-3.5 py-2.5 text-xs text-rose-200">
              <ShieldAlert className="mt-0.5 h-4 w-4 shrink-0 text-rose-400" />
              <span>{state.last_error}</span>
            </div>
          )}
        </motion.section>

        {/* Squad Roster & Automation Toggles */}
        <motion.section
          initial={{ opacity: 0, y: 10 }}
          animate={{ opacity: 1, y: 0 }}
          transition={{ duration: 0.24, delay: 0.05 }}
          className="xl:col-span-5 rounded-xl border border-slate-800/90 bg-[#111827]/90 p-5 flex flex-col justify-between"
        >
          <div>
            <div className="flex items-center justify-between border-b border-slate-800/80 pb-3.5">
              <div className="flex items-center gap-2">
                <Users className="h-4 w-4 text-sky-400" />
                <h3 className="font-display text-base font-semibold text-slate-100">
                  Squad & Lobby Rules
                </h3>
              </div>
              <span className="font-mono text-xs text-slate-400">
                Teammates: {state.teammates} · Matches: {state.matches_played}
              </span>
            </div>

            {/* Toggles */}
            <div className="mt-4 space-y-3">
              <label className="flex cursor-pointer items-center justify-between rounded-lg border border-slate-800/80 bg-[#090D16]/70 px-3.5 py-2.5 transition hover:border-slate-700">
                <div>
                  <div className="text-sm font-medium text-slate-200">Auto-Start Match</div>
                  <div className="text-xs text-slate-400">
                    Automatically queue when a player joins the squad
                  </div>
                </div>
                <input
                  type="checkbox"
                  checked={state.auto_start}
                  onChange={(e) =>
                    runAction(
                      'toggle-auto',
                      () => postJson('/api/bot/settings', { auto_start: e.target.checked }),
                      `Auto-Start ${e.target.checked ? 'Enabled' : 'Disabled'}`
                    )
                  }
                  className="h-4 w-4 accent-emerald-500"
                />
              </label>

              <label className="flex cursor-pointer items-center justify-between rounded-lg border border-slate-800/80 bg-[#090D16]/70 px-3.5 py-2.5 transition hover:border-slate-700">
                <div>
                  <div className="text-sm font-medium text-slate-200">
                    Damage → SafeZone Escape
                  </div>
                  <div className="text-xs text-slate-400">
                    Evade toward zone center on incoming damage packets
                  </div>
                </div>
                <input
                  type="checkbox"
                  checked={state.damage_escape}
                  onChange={(e) =>
                    runAction(
                      'toggle-escape',
                      () =>
                        postJson('/api/bot/settings', { damage_escape: e.target.checked }),
                      `Damage Escape ${e.target.checked ? 'Enabled' : 'Disabled'}`
                    )
                  }
                  className="h-4 w-4 accent-emerald-500"
                />
              </label>
            </div>
          </div>

          {/* Squad Roster */}
          <div className="mt-5">
            <div className="text-xs font-medium uppercase tracking-wider text-slate-400">
              Current Squad Slots ({state.members.length || 1}/4)
            </div>
            <div className="mt-2 divide-y divide-slate-800/80 rounded-lg border border-slate-800/80 bg-[#090D16]/60">
              {(state.members.length > 0 ? state.members : [state.ff_nickname || 'Bot Slot']).map(
                (member, idx) => (
                  <div
                    key={`${member}-${idx}`}
                    className="flex items-center justify-between px-3 py-2 text-xs"
                  >
                    <span className="font-medium text-slate-200">{member}</span>
                    <span className="font-mono text-slate-500">SLOT {idx + 1}</span>
                  </div>
                )
              )}
            </div>
          </div>
        </motion.section>
      </div>

      {/* Live UDP Match Companion Telemetry + Tactical Radar */}
      <motion.section
        initial={{ opacity: 0, y: 12 }}
        animate={{ opacity: 1, y: 0 }}
        transition={{ duration: 0.25, delay: 0.08 }}
        className="rounded-xl border border-slate-800/90 bg-[#111827]/90 p-5"
      >
        <div className="flex flex-wrap items-center justify-between gap-3 border-b border-slate-800/80 pb-3.5">
          <div className="flex items-center gap-2">
            <Crosshair className="h-4 w-4 text-emerald-400" />
            <h3 className="font-display text-base font-semibold text-slate-100">
              UDP Match Companion & Live Tactical Radar
            </h3>
          </div>
          <div className="font-mono text-xs text-slate-400">
            MATCH ID: {state.match_id || '—'} · OWN SLOT: {state.own_slot ?? '—'} · BOT LVL:{' '}
            {state.bot_level}
          </div>
        </div>

        {/* 4 Clean KPI Metrics */}
        <div className="mt-4 grid grid-cols-2 gap-3 lg:grid-cols-4">
          <div className="rounded-lg border border-slate-800/80 bg-[#090D16]/75 px-4 py-3">
            <div className="text-[11px] uppercase tracking-wider text-slate-400">Move State</div>
            <div className="mt-1 font-mono text-lg font-semibold text-emerald-400 uppercase">
              {state.move_mode}
            </div>
            <div className="mt-0.5 font-mono text-[11px] text-slate-500">
              Locked Slot: {state.locked_slot ?? 'None'}
            </div>
          </div>

          <div className="rounded-lg border border-slate-800/80 bg-[#090D16]/75 px-4 py-3">
            <div className="text-[11px] uppercase tracking-wider text-slate-400">
              Safe Zone Vector
            </div>
            <div className="mt-1 font-mono text-lg font-semibold text-sky-400">
              {state.zone_dist}m
            </div>
            <div className="mt-0.5 font-mono text-[11px] text-slate-500">
              Zone ({state.zone[0]}, {state.zone[1]})
            </div>
          </div>

          <div className="rounded-lg border border-slate-800/80 bg-[#090D16]/75 px-4 py-3">
            <div className="text-[11px] uppercase tracking-wider text-slate-400">
              Tracked Entities
            </div>
            <div className="mt-1 font-mono text-lg font-semibold text-slate-100">
              {state.entities}
            </div>
            <div className="mt-0.5 font-mono text-[11px] text-slate-500">
              Damage Hits: {state.damage_hits} ({state.damage_total} HP)
            </div>
          </div>

          <div className="rounded-lg border border-slate-800/80 bg-[#090D16]/75 px-4 py-3">
            <div className="text-[11px] uppercase tracking-wider text-slate-400">
              RUDP Packet Flow
            </div>
            <div className="mt-1 font-mono text-lg font-semibold text-slate-100">
              {state.moves.toLocaleString()}
            </div>
            <div className="mt-0.5 font-mono text-[11px] text-slate-500">
              S2C: {state.s2c} · ACKs: {state.acks}
            </div>
          </div>
        </div>

        {/* Radar Canvas */}
        <div className="mt-4">
          <TacticalRadar state={state} />
        </div>
      </motion.section>

      {/* Switch Guest Credentials Modal */}
      <AnimatePresence>
        {credModalOpen && (
          <motion.div
            initial={{ opacity: 0 }}
            animate={{ opacity: 1 }}
            exit={{ opacity: 0 }}
            className="fixed inset-0 z-50 flex items-center justify-center bg-black/70 p-4 backdrop-blur-sm"
            onClick={() => setCredModalOpen(false)}
          >
            <motion.form
              initial={{ opacity: 0, scale: 0.96, y: 8 }}
              animate={{ opacity: 1, scale: 1, y: 0 }}
              exit={{ opacity: 0, scale: 0.96, y: 8 }}
              transition={{ duration: 0.16 }}
              onClick={(e) => e.stopPropagation()}
              onSubmit={handleApplyCredentials}
              className="w-full max-w-md rounded-xl border border-slate-800 bg-[#111827] p-6 shadow-2xl"
            >
              <div className="flex items-center justify-between border-b border-slate-800 pb-3">
                <h4 className="font-display text-lg font-semibold text-slate-100">
                  Assign Bot Guest Account
                </h4>
                <button
                  type="button"
                  onClick={() => setCredModalOpen(false)}
                  className="text-slate-400 hover:text-slate-200"
                >
                  <X className="h-4 w-4" />
                </button>
              </div>

              <div className="mt-4 space-y-4">
                <div>
                  <label className="block text-xs font-medium text-slate-300">
                    Choose from Vault ({accounts.length} saved)
                  </label>
                  <select
                    value={selectedVaultUid}
                    onChange={(e) => {
                      setSelectedVaultUid(e.target.value);
                      setCustomUid('');
                    }}
                    className="mt-1.5 w-full rounded-lg border border-slate-700 bg-[#090D16] px-3 py-2 font-mono text-xs text-slate-100 focus:border-emerald-500 focus:outline-none"
                  >
                    <option value="">-- Select saved guest --</option>
                    {[...accounts].reverse().map((acc) => (
                      <option key={acc.uid} value={acc.uid}>
                        {acc.nickname} · {acc.uid} ({acc.region})
                      </option>
                    ))}
                  </select>
                </div>

                <div className="border-t border-slate-800 pt-3">
                  <div className="text-xs font-medium text-slate-400">
                    Or enter custom Guest UID + Password
                  </div>
                  <div className="mt-2 grid grid-cols-1 gap-2.5">
                    <input
                      type="text"
                      value={customUid}
                      onChange={(e) => setCustomUid(e.target.value)}
                      placeholder="Guest UID (numeric)"
                      className="rounded-lg border border-slate-700 bg-[#090D16] px-3 py-2 font-mono text-xs text-slate-100 placeholder:text-slate-500 focus:border-emerald-500 focus:outline-none"
                    />
                    <input
                      type="password"
                      value={customPassword}
                      onChange={(e) => setCustomPassword(e.target.value)}
                      placeholder="Guest Password (leave blank if in Vault)"
                      className="rounded-lg border border-slate-700 bg-[#090D16] px-3 py-2 font-mono text-xs text-slate-100 placeholder:text-slate-500 focus:border-emerald-500 focus:outline-none"
                    />
                  </div>
                </div>
              </div>

              <div className="mt-5 flex justify-end gap-2.5">
                <button
                  type="button"
                  onClick={() => setCredModalOpen(false)}
                  className="rounded-lg border border-slate-700 px-3.5 py-2 text-xs font-medium text-slate-300 hover:bg-slate-800"
                >
                  Cancel
                </button>
                <button
                  type="submit"
                  disabled={busyAction === 'creds'}
                  className="rounded-lg bg-emerald-500 px-4 py-2 text-xs font-semibold text-slate-950 hover:bg-emerald-400 disabled:opacity-50"
                >
                  {busyAction === 'creds' ? 'Applying...' : 'Use Account'}
                </button>
              </div>
            </motion.form>
          </motion.div>
        )}
      </AnimatePresence>
    </div>
  );
}
