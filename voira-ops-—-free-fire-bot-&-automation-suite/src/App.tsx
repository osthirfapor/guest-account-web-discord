import { useCallback, useEffect, useRef, useState } from 'react';
import { AnimatePresence, motion } from 'framer-motion';
import {
  Crosshair,
  HeartHandshake,
  Menu,
  Play,
  Radio,
  SearchCode,
  Settings,
  Shield,
  Square,
  Terminal,
  Users,
  X,
} from 'lucide-react';
import { BotControlPanel } from './components/BotControlPanel';
import { EngagementPanel } from './components/EngagementPanel';
import { GuestVaultPanel } from './components/GuestVaultPanel';
import { GuildBotPanel } from './components/GuildBotPanel';
import { InspectorManagerPanel } from './components/InspectorManagerPanel';
import { LiveConsolePanel } from './components/LiveConsolePanel';
import { SettingsSyncPanel } from './components/SettingsSyncPanel';
import type {
  ActiveTab,
  BotStateSnapshot,
  CatalogData,
  GitHubSyncState,
  GuildStateSnapshot,
  SavedAccountSummary,
  ToastItem,
} from './types';

const INITIAL_STATE: BotStateSnapshot = {
  running: false,
  phase: 'idle',
  ff_uid: '',
  ff_nickname: '',
  account_id: 0,
  region: 'BD',
  team_code: '',
  lobby_tcp: '',
  chat_tcp: '',
  mode: 'br',
  auto_start: true,
  damage_escape: true,
  members: [],
  teammates: 0,
  queue: false,
  bot_level: 1,
  matches_played: 0,
  match_id: 0,
  own_slot: null,
  move_mode: 'idle',
  xyz: [0, 0, 0],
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
    threads: 0,
    sent: 0,
    ok: 0,
    last_status: '',
  },
};

const INITIAL_CATALOG: CatalogData = {
  characters: {},
  skills: {},
  servers: ['BD', 'IND', 'BR', 'US', 'SAC', 'NA', 'RU', 'ME', 'ID'],
  modes: {
    br: { modeByte: 68, subMode: 1, queueType: 1, label: 'BR Ranked (Duo)' },
    classic: { modeByte: 1, subMode: 1, queueType: 1, label: 'Classic Bermuda (Duo)' },
    cs: { modeByte: 4, subMode: 1, queueType: 1, label: 'Clash Squad (Duo)' },
  },
};

const INITIAL_GUILD_STATE: GuildStateSnapshot = {
  launching: false,
  launch_step: 0,
  launch_done: 0,
  launch_total: 0,
  launch_text: '',
  squads: [],
  clans: {},
};

const INITIAL_SYNC_STATE: GitHubSyncState = {
  repo_url: 'https://github.com/osthirfapor/guest-account-web-discord.git',
  branch: 'main',
  auto_sync_enabled: true,
  auto_sync_interval_min: 15,
  syncing: false,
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
  tracked_scripts_count: 0,
  protocol: {
    release_version: 'OB55',
    client_version: '1.132.21',
    client_version_code: '2019121229',
    signature_md5: '7428b253defc164018c604a1ebbfebdf',
    source_note: 'Built-in OB55 default',
    updated_at_utc: '',
  },
  history: [],
};

const NAV_ITEMS: Array<{
  id: ActiveTab;
  label: string;
  subtitle: string;
  icon: typeof Crosshair;
}> = [
  {
    id: 'bot',
    label: 'Bot & Radar',
    subtitle: 'Lobby TCP, Team Code & UDP Match Engine',
    icon: Crosshair,
  },
  {
    id: 'guild',
    label: 'Guild Bot',
    subtitle: 'Guild Glory Squads, Clan Join & Live Monitor',
    icon: Shield,
  },
  {
    id: 'vault',
    label: 'Guest Vault',
    subtitle: 'Batch/Infinite Creator, Nickname, Bio & Vault',
    icon: Users,
  },
  {
    id: 'engagement',
    label: 'Likes & Visits',
    subtitle: 'Profile Likes, Async Visits & Streamer Spam',
    icon: HeartHandshake,
  },
  {
    id: 'inspector',
    label: 'UID & Manager',
    subtitle: 'Player Lookup & UID:Password Account Manager',
    icon: SearchCode,
  },
  {
    id: 'logs',
    label: 'Live Console',
    subtitle: 'Real-Time TCP/UDP/HTTP Engine Telemetry',
    icon: Terminal,
  },
  {
    id: 'settings',
    label: 'Settings',
    subtitle: 'GitHub Repo Auto-Sync, Timestamps & Protocol Config',
    icon: Settings,
  },
];

export default function App() {
  const [activeTab, setActiveTab] = useState<ActiveTab>('bot');
  const [mobileNavOpen, setMobileNavOpen] = useState(false);
  const [botState, setBotState] = useState<BotStateSnapshot>(INITIAL_STATE);
  const [guildState, setGuildState] = useState<GuildStateSnapshot>(INITIAL_GUILD_STATE);
  const [syncState, setSyncState] = useState<GitHubSyncState>(INITIAL_SYNC_STATE);
  const [accounts, setAccounts] = useState<SavedAccountSummary[]>([]);
  const [nextSerialName, setNextSerialName] = useState('VOIRA_DIBO');
  const [catalog, setCatalog] = useState<CatalogData>(INITIAL_CATALOG);
  const [logs, setLogs] = useState<string[]>([]);
  const [sseConnected, setSseConnected] = useState(false);
  const [headerBusy, setHeaderBusy] = useState(false);
  const [initialInspectUid, setInitialInspectUid] = useState<string | null>(null);
  const [toasts, setToasts] = useState<ToastItem[]>([]);
  const prevCreatedCountRef = useRef<number>(0);

  const addToast = useCallback((toast: Omit<ToastItem, 'id'>) => {
    const id = `${Date.now()}-${Math.random().toString(36).slice(2, 7)}`;
    setToasts((prev) => [...prev.slice(-3), { ...toast, id }]);
    setTimeout(() => {
      setToasts((prev) => prev.filter((t) => t.id !== id));
    }, 3600);
  }, []);

  const refreshAccounts = useCallback(async () => {
    try {
      const res = await fetch('/api/accounts');
      if (!res.ok) return;
      const data = await res.json();
      setAccounts(data.accounts || []);
      if (data.nextSerialName) setNextSerialName(data.nextSerialName);
    } catch {
      // ignore transient network errors
    }
  }, []);

  const refreshState = useCallback(async () => {
    try {
      const res = await fetch('/api/state');
      if (!res.ok) return;
      const data = await res.json();
      if (data.state) setBotState(data.state);
      if (data.vault?.nextSerialName) setNextSerialName(data.vault.nextSerialName);
      if (data.catalog) setCatalog(data.catalog);
    } catch {
      // ignore transient network errors
    }
  }, []);

  const refreshGuild = useCallback(async () => {
    try {
      const res = await fetch('/api/guild/state');
      if (!res.ok) return;
      const data = (await res.json()) as GuildStateSnapshot;
      setGuildState(data);
    } catch {
      // ignore transient network errors
    }
  }, []);

  const refreshSync = useCallback(async () => {
    try {
      const res = await fetch('/api/settings/sync');
      if (!res.ok) return;
      const data = (await res.json()) as GitHubSyncState;
      setSyncState(data);
    } catch {
      // ignore transient network errors
    }
  }, []);

  useEffect(() => {
    refreshState();
    refreshAccounts();
    refreshGuild();
    refreshSync();
  }, [refreshState, refreshAccounts, refreshGuild, refreshSync]);

  // Live SSE Subscription
  useEffect(() => {
    let es: EventSource | null = null;
    let reconnectTimer: ReturnType<typeof setTimeout> | null = null;

    const connect = () => {
      es = new EventSource('/api/stream');
      es.onopen = () => setSseConnected(true);
      es.onerror = () => {
        setSseConnected(false);
        es?.close();
        reconnectTimer = setTimeout(connect, 2500);
      };
      es.addEventListener('state', (ev) => {
        try {
          const next = JSON.parse((ev as MessageEvent).data) as BotStateSnapshot;
          setBotState(next);
          if (next.guest_job.created_count !== prevCreatedCountRef.current) {
            prevCreatedCountRef.current = next.guest_job.created_count;
            refreshAccounts();
          }
        } catch {
          // ignore malformed event
        }
      });
      es.addEventListener('guild', (ev) => {
        try {
          const next = JSON.parse((ev as MessageEvent).data) as GuildStateSnapshot;
          setGuildState(next);
        } catch {
          // ignore malformed event
        }
      });
      es.addEventListener('sync', (ev) => {
        try {
          const next = JSON.parse((ev as MessageEvent).data) as GitHubSyncState;
          setSyncState(next);
        } catch {
          // ignore malformed event
        }
      });
      es.addEventListener('logs', (ev) => {
        try {
          const list = JSON.parse((ev as MessageEvent).data) as string[];
          if (Array.isArray(list)) setLogs(list);
        } catch {
          // ignore
        }
      });
      es.addEventListener('log', (ev) => {
        try {
          const payload = JSON.parse((ev as MessageEvent).data) as { line?: string };
          if (payload.line) {
            setLogs((prev) => [...prev.slice(-249), payload.line!]);
          }
        } catch {
          // ignore
        }
      });
    };

    connect();
    return () => {
      if (reconnectTimer) clearTimeout(reconnectTimer);
      es?.close();
    };
  }, [refreshAccounts]);

  async function handleQuickToggleBot() {
    setHeaderBusy(true);
    try {
      const endpoint = botState.running ? '/api/bot/stop' : '/api/bot/start';
      const res = await fetch(endpoint, {
        method: 'POST',
        headers: { 'Content-Type': 'application/json' },
        body: '{}',
      });
      const data = await res.json();
      if (!res.ok || data.ok === false) {
        throw new Error(data.message || 'Action failed');
      }
      addToast({
        kind: botState.running ? 'info' : 'success',
        title: botState.running ? 'Bot Disconnected' : 'Bot Connected',
        detail: data.message,
      });
      await refreshState();
    } catch (err) {
      addToast({
        kind: 'error',
        title: 'Bot Command Failed',
        detail: err instanceof Error ? err.message : String(err),
      });
    } finally {
      setHeaderBusy(false);
    }
  }

  async function handleClearLogs() {
    try {
      const res = await fetch('/api/logs', { method: 'DELETE' });
      const data = await res.json();
      if (Array.isArray(data.logs)) setLogs(data.logs);
      addToast({ kind: 'info', title: 'Console logs cleared' });
    } catch {
      addToast({ kind: 'error', title: 'Could not clear logs' });
    }
  }

  function handleInspectFromVault(uid: string) {
    setInitialInspectUid(uid);
    setActiveTab('inspector');
  }

  const currentNav = NAV_ITEMS.find((n) => n.id === activeTab) || NAV_ITEMS[0];

  return (
    <div className="flex min-h-screen bg-[#090D16] text-slate-100">
      {/* Desktop Sidebar */}
      <aside className="hidden w-64 shrink-0 flex-col justify-between border-r border-slate-800/80 bg-[#0B101B] lg:flex">
        <div>
          <div className="flex h-16 items-center gap-3 border-b border-slate-800/80 px-5">
            <div className="flex h-8 w-8 items-center justify-center rounded-lg bg-emerald-500 font-display text-sm font-bold text-slate-950">
              VO
            </div>
            <div>
              <div className="font-display text-sm font-bold tracking-tight text-slate-50">
                VOIRA Ops
              </div>
              <div className="font-mono text-[11px] text-slate-400">Free Fire Command</div>
            </div>
          </div>

          <nav className="mt-4 space-y-1 px-3">
            {NAV_ITEMS.map((item) => {
              const Icon = item.icon;
              const active = activeTab === item.id;
              return (
                <button
                  key={item.id}
                  type="button"
                  onClick={() => setActiveTab(item.id)}
                  className={`relative flex w-full items-center gap-3 rounded-lg px-3.5 py-2.5 text-left text-sm font-medium transition-colors ${
                    active ? 'text-slate-50' : 'text-slate-400 hover:bg-slate-800/40 hover:text-slate-200'
                  }`}
                >
                  {active && (
                    <motion.span
                      layoutId="sidebar-active-bg"
                      transition={{ type: 'spring', stiffness: 420, damping: 32 }}
                      className="absolute inset-0 rounded-lg border border-slate-700/80 bg-slate-800/80"
                    />
                  )}
                  <Icon
                    className={`relative z-10 h-4 w-4 shrink-0 ${
                      active ? 'text-emerald-400' : 'text-slate-500'
                    }`}
                  />
                  <span className="relative z-10">{item.label}</span>
                </button>
              );
            })}
          </nav>
        </div>

        {/* Clean Sidebar Footer Telemetry */}
        <div className="border-t border-slate-800/80 p-4 font-mono text-[11px] text-slate-400 space-y-1.5">
          <div className="flex items-center justify-between">
            <span>Stream Link</span>
            <span className={sseConnected ? 'text-emerald-400' : 'text-amber-400'}>
              {sseConnected ? 'LIVE SSE' : 'RECONNECT'}
            </span>
          </div>
          <div className="flex items-center justify-between">
            <span>Vault Accounts</span>
            <span className="text-slate-200">{accounts.length}</span>
          </div>
          <div className="flex items-center justify-between">
            <span>Team Code</span>
            <span className="text-slate-200">{botState.team_code || '—'}</span>
          </div>
          <div className="flex items-center justify-between">
            <span>GitHub Sync</span>
            <span className="text-slate-200">
              {syncState.last_synced_at_utc ? syncState.last_synced_at_utc.slice(5, 16) : 'Pending'}
            </span>
          </div>
        </div>
      </aside>

      {/* Mobile Drawer */}
      <AnimatePresence>
        {mobileNavOpen && (
          <motion.div
            initial={{ opacity: 0 }}
            animate={{ opacity: 1 }}
            exit={{ opacity: 0 }}
            className="fixed inset-0 z-50 bg-black/70 lg:hidden"
            onClick={() => setMobileNavOpen(false)}
          >
            <motion.aside
              initial={{ x: -260 }}
              animate={{ x: 0 }}
              exit={{ x: -260 }}
              transition={{ type: 'spring', stiffness: 360, damping: 34 }}
              onClick={(e) => e.stopPropagation()}
              className="flex h-full w-64 flex-col border-r border-slate-800 bg-[#0B101B] p-4"
            >
              <div className="flex items-center justify-between border-b border-slate-800 pb-3">
                <span className="font-display text-base font-bold text-slate-50">VOIRA Ops</span>
                <button
                  type="button"
                  onClick={() => setMobileNavOpen(false)}
                  className="text-slate-400 hover:text-slate-200"
                >
                  <X className="h-5 w-5" />
                </button>
              </div>
              <nav className="mt-4 space-y-1">
                {NAV_ITEMS.map((item) => {
                  const Icon = item.icon;
                  const active = activeTab === item.id;
                  return (
                    <button
                      key={item.id}
                      type="button"
                      onClick={() => {
                        setActiveTab(item.id);
                        setMobileNavOpen(false);
                      }}
                      className={`flex w-full items-center gap-3 rounded-lg px-3 py-2.5 text-sm font-medium ${
                        active
                          ? 'bg-slate-800 text-emerald-300'
                          : 'text-slate-400 hover:text-slate-200'
                      }`}
                    >
                      <Icon className="h-4 w-4" />
                      <span>{item.label}</span>
                    </button>
                  );
                })}
              </nav>
            </motion.aside>
          </motion.div>
        )}
      </AnimatePresence>

      {/* Main Content Shell */}
      <div className="flex min-w-0 flex-1 flex-col">
        {/* Top Bar */}
        <header className="sticky top-0 z-30 flex h-16 items-center justify-between gap-4 border-b border-slate-800/80 bg-[#090D16]/90 px-4 backdrop-blur-md sm:px-6">
          <div className="flex min-w-0 items-center gap-3">
            <button
              type="button"
              onClick={() => setMobileNavOpen(true)}
              className="rounded-lg border border-slate-800 p-2 text-slate-300 lg:hidden"
              aria-label="Open menu"
            >
              <Menu className="h-4 w-4" />
            </button>
            <div className="min-w-0">
              <h1 className="truncate font-display text-base font-semibold text-slate-50 sm:text-lg">
                {currentNav.label}
              </h1>
              <p className="hidden truncate text-xs text-slate-400 sm:block">
                {currentNav.subtitle}
              </p>
            </div>
          </div>

          <div className="flex shrink-0 items-center gap-3">
            <div className="hidden items-center gap-2 font-mono text-xs text-slate-400 md:flex">
              <Radio
                className={`h-3.5 w-3.5 ${
                  botState.running ? 'text-emerald-400' : 'text-slate-500'
                }`}
              />
              <span>
                {botState.running
                  ? `${botState.phase.toUpperCase()} · ${botState.team_code || 'SYNC'}`
                  : 'BOT IDLE'}
              </span>
            </div>

            <button
              type="button"
              disabled={headerBusy}
              onClick={handleQuickToggleBot}
              className={`inline-flex shrink-0 items-center gap-1.5 rounded-lg px-3.5 py-2 text-xs font-semibold transition whitespace-nowrap disabled:opacity-50 ${
                botState.running
                  ? 'bg-rose-500 text-white hover:bg-rose-400'
                  : 'bg-emerald-500 text-slate-950 hover:bg-emerald-400'
              }`}
            >
              {botState.running ? (
                <>
                  <Square className="h-3.5 w-3.5" />
                  Stop Bot
                </>
              ) : (
                <>
                  <Play className="h-3.5 w-3.5" />
                  {headerBusy ? 'Starting...' : 'Start Bot'}
                </>
              )}
            </button>
          </div>
        </header>

        {/* Active Module Viewport */}
        <main className="mx-auto w-full max-w-[1440px] flex-1 p-4 sm:p-6">
          <AnimatePresence mode="wait">
            <motion.div
              key={activeTab}
              initial={{ opacity: 0, y: 8 }}
              animate={{ opacity: 1, y: 0 }}
              exit={{ opacity: 0, y: -6 }}
              transition={{ duration: 0.18 }}
            >
              {activeTab === 'bot' && (
                <BotControlPanel
                  state={botState}
                  accounts={accounts}
                  catalog={catalog}
                  onRefreshState={refreshState}
                  addToast={addToast}
                />
              )}

              {activeTab === 'guild' && (
                <GuildBotPanel
                  guildState={guildState}
                  accounts={accounts}
                  catalog={catalog}
                  onRefreshGuild={refreshGuild}
                  onRefreshAccounts={refreshAccounts}
                  addToast={addToast}
                />
              )}

              {activeTab === 'vault' && (
                <GuestVaultPanel
                  state={botState}
                  accounts={accounts}
                  nextSerialName={nextSerialName}
                  onRefreshAccounts={refreshAccounts}
                  onRefreshState={refreshState}
                  onInspectUid={handleInspectFromVault}
                  addToast={addToast}
                />
              )}

              {activeTab === 'engagement' && (
                <EngagementPanel
                  state={botState}
                  catalog={catalog}
                  vaultCount={accounts.length}
                  onRefreshState={refreshState}
                  addToast={addToast}
                />
              )}

              {activeTab === 'inspector' && (
                <InspectorManagerPanel
                  accounts={accounts}
                  catalog={catalog}
                  initialInspectUid={initialInspectUid}
                  onClearInitialInspectUid={() => setInitialInspectUid(null)}
                  onRefreshAccounts={refreshAccounts}
                  addToast={addToast}
                />
              )}

              {activeTab === 'logs' && (
                <LiveConsolePanel
                  logs={logs}
                  onClearLogs={handleClearLogs}
                  addToast={addToast}
                />
              )}

              {activeTab === 'settings' && (
                <SettingsSyncPanel
                  syncState={syncState}
                  onRefreshSync={refreshSync}
                  onRefreshAccounts={refreshAccounts}
                  addToast={addToast}
                />
              )}
            </motion.div>
          </AnimatePresence>
        </main>
      </div>

      {/* Animated Toast Stack */}
      <div className="pointer-events-none fixed right-4 bottom-4 z-50 flex w-full max-w-xs flex-col gap-2">
        <AnimatePresence>
          {toasts.map((toast) => (
            <motion.div
              key={toast.id}
              initial={{ opacity: 0, y: 16, scale: 0.96 }}
              animate={{ opacity: 1, y: 0, scale: 1 }}
              exit={{ opacity: 0, y: 10, scale: 0.96 }}
              transition={{ duration: 0.18 }}
              className={`pointer-events-auto rounded-lg border px-4 py-3 shadow-xl backdrop-blur-md ${
                toast.kind === 'error'
                  ? 'border-rose-500/40 bg-[#1A1016]/95 text-rose-100'
                  : toast.kind === 'success'
                    ? 'border-emerald-500/40 bg-[#0D1A16]/95 text-emerald-100'
                    : 'border-slate-700 bg-[#111827]/95 text-slate-100'
              }`}
            >
              <div className="text-xs font-semibold">{toast.title}</div>
              {toast.detail && (
                <div className="mt-0.5 text-[11px] text-slate-300/90">{toast.detail}</div>
              )}
            </motion.div>
          ))}
        </AnimatePresence>
      </div>
    </div>
  );
}
