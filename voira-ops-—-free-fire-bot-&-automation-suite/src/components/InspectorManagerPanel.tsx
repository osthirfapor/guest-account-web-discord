import { useEffect, useState } from 'react';
import { AnimatePresence, motion } from 'framer-motion';
import {
  Award,
  ChevronDown,
  ChevronRight,
  Download,
  Gift,
  Mail,
  Search,
  Shield,
  Sliders,
  Sparkles,
  User,
  Users,
} from 'lucide-react';
import type {
  CatalogData,
  ManagerInspectResult,
  PbTreeNode,
  PlayerLookupResult,
  SavedAccountSummary,
  ToastItem,
} from '../types';
import { renderFreeFireBio } from '../utils/ffFormat';

interface InspectorManagerPanelProps {
  accounts: SavedAccountSummary[];
  catalog: CatalogData;
  initialInspectUid: string | null;
  onClearInitialInspectUid: () => void;
  onRefreshAccounts: () => Promise<void>;
  addToast: (toast: Omit<ToastItem, 'id'>) => void;
}

function PbNodeRow({ node, depth = 0 }: { node: PbTreeNode; depth?: number }) {
  const [open, setOpen] = useState(depth < 1);
  const hasChildren = node.type === 'message' && Array.isArray(node.fields) && node.fields.length > 0;

  return (
    <div className="font-mono text-[11px]">
      <div
        onClick={() => hasChildren && setOpen((v) => !v)}
        style={{ paddingLeft: `${depth * 14 + 6}px` }}
        className={`flex items-center gap-2 rounded py-0.5 pr-2 ${
          hasChildren ? 'cursor-pointer hover:bg-slate-800/50' : ''
        }`}
      >
        {hasChildren ? (
          open ? (
            <ChevronDown className="h-3 w-3 shrink-0 text-slate-400" />
          ) : (
            <ChevronRight className="h-3 w-3 shrink-0 text-slate-400" />
          )
        ) : (
          <span className="inline-block w-3 shrink-0" />
        )}
        <span className="text-sky-400">#{node.field}</span>
        <span className="text-slate-500">{node.type}</span>
        {node.value !== undefined && (
          <span className="truncate text-emerald-300">{String(node.value)}</span>
        )}
        {node.hex && <span className="truncate text-amber-300/80">hex:{node.hex}</span>}
        {hasChildren && (
          <span className="text-slate-500">({node.fields?.length} fields)</span>
        )}
      </div>
      {hasChildren && open && (
        <div>
          {node.fields!.map((child, idx) => (
            <PbNodeRow key={`${child.field}-${idx}`} node={child} depth={depth + 1} />
          ))}
        </div>
      )}
    </div>
  );
}

function downloadJsonFile(filename: string, data: unknown) {
  const blob = new Blob([JSON.stringify(data, null, 2)], { type: 'application/json' });
  const url = URL.createObjectURL(blob);
  const a = document.createElement('a');
  a.href = url;
  a.download = filename;
  document.body.appendChild(a);
  a.click();
  a.remove();
  URL.revokeObjectURL(url);
}

export function InspectorManagerPanel({
  accounts,
  catalog,
  initialInspectUid,
  onClearInitialInspectUid,
  onRefreshAccounts,
  addToast,
}: InspectorManagerPanelProps) {
  const [subTab, setSubTab] = useState<'lookup' | 'manager'>('lookup');

  // ── UID Player Lookup State ────────────────────────────────────────────────
  const [lookupUid, setLookupUid] = useState('');
  const [lookupSessionUid, setLookupSessionUid] = useState('');
  const [lookupBusy, setLookupBusy] = useState(false);
  const [lookupResult, setLookupResult] = useState<PlayerLookupResult | null>(null);
  const [showRawPb, setShowRawPb] = useState(false);

  // ── Account Manager State ──────────────────────────────────────────────────
  const [mgrVaultUid, setMgrVaultUid] = useState(accounts[accounts.length - 1]?.uid || '');
  const [mgrCustomUid, setMgrCustomUid] = useState('');
  const [mgrCustomPw, setMgrCustomPw] = useState('');
  const [mgrBusy, setMgrBusy] = useState(false);
  const [mgrData, setMgrData] = useState<ManagerInspectResult | null>(null);
  const [mgrView, setMgrView] = useState<'overview' | 'loadout' | 'inbox' | 'friends'>('overview');

  // Manager Action Form States
  const [avatarIdInput, setAvatarIdInput] = useState('902000174');
  const [bioInput, setBioInput] = useState('');
  const [selectedCharId, setSelectedCharId] = useState<number>(101);
  const [skillSlots, setSkillSlots] = useState<[number, number, number, number]>([0, 0, 0, 0]);
  const [presetName, setPresetName] = useState('PRESET 1');
  const [presetSlot, setPresetSlot] = useState(1);
  const [actionBusy, setActionBusy] = useState<string | null>(null);

  async function runManagerInspect(uidOverride?: string) {
    const uid = uidOverride || mgrCustomUid.trim() || mgrVaultUid;
    if (!uid) {
      addToast({ kind: 'error', title: 'Select a Vault account or enter UID + Password' });
      return;
    }
    setMgrBusy(true);
    try {
      const res = await fetch('/api/manager/inspect', {
        method: 'POST',
        headers: { 'Content-Type': 'application/json' },
        body: JSON.stringify({
          uid,
          password: mgrCustomPw.trim() || undefined,
        }),
      });
      const data = (await res.json()) as ManagerInspectResult;
      if (!res.ok || !data.ok) {
        throw new Error(data.message || 'Account inspect failed');
      }
      setMgrData(data);
      if (data.summary) {
        setBioInput(data.summary.bio || '');
        setAvatarIdInput(String(data.summary.avatar_id || 902000174));
        if (data.summary.active_character_id) {
          setSelectedCharId(data.summary.active_character_id);
          const matchedProfile = data.profiles?.find(
            (p) => p.character_id === data.summary?.active_character_id
          );
          if (matchedProfile) {
            setSkillSlots([
              matchedProfile.skills[0] || 0,
              matchedProfile.skills[1] || 0,
              matchedProfile.skills[2] || 0,
              matchedProfile.skills[3] || 0,
            ]);
          }
        }
      }
      addToast({
        kind: 'success',
        title: `Loaded ${data.summary?.nickname || uid}`,
        detail: `Region ${data.session?.region || 'BD'}`,
      });
    } catch (err) {
      addToast({
        kind: 'error',
        title: 'Inspect Failed',
        detail: err instanceof Error ? err.message : String(err),
      });
    } finally {
      setMgrBusy(false);
    }
  }

  useEffect(() => {
    if (initialInspectUid) {
      setSubTab('manager');
      setMgrVaultUid(initialInspectUid);
      setMgrCustomUid('');
      setMgrCustomPw('');
      runManagerInspect(initialInspectUid);
      onClearInitialInspectUid();
    }
    // eslint-disable-next-line react-hooks/exhaustive-deps
  }, [initialInspectUid]);

  async function handleLookup(e: React.FormEvent) {
    e.preventDefault();
    if (!lookupUid.trim()) {
      addToast({ kind: 'error', title: 'Enter a Target Player UID' });
      return;
    }
    setLookupBusy(true);
    setLookupResult(null);
    try {
      const res = await fetch('/api/player/info', {
        method: 'POST',
        headers: { 'Content-Type': 'application/json' },
        body: JSON.stringify({
          targetUid: lookupUid.trim(),
          uid: lookupSessionUid || undefined,
        }),
      });
      const data = (await res.json()) as PlayerLookupResult;
      setLookupResult(data);
      if (!res.ok || !data.ok) {
        throw new Error(data.error || 'Player lookup failed');
      }
      addToast({
        kind: 'success',
        title: `Found ${data.basic_info?.nickname || lookupUid}`,
        detail: `Level ${data.basic_info?.level ?? '?'} · ${data.basic_info?.region || ''}`,
      });
    } catch (err) {
      addToast({
        kind: 'error',
        title: 'Player Lookup Failed',
        detail: err instanceof Error ? err.message : String(err),
      });
    } finally {
      setLookupBusy(false);
    }
  }

  function activeMgrCreds() {
    return {
      uid: mgrData?.session?.uid || mgrCustomUid.trim() || mgrVaultUid,
      password: mgrCustomPw.trim() || undefined,
    };
  }

  async function handleSetAvatar() {
    const id = Number(avatarIdInput);
    if (!Number.isFinite(id) || id <= 0) {
      addToast({ kind: 'error', title: 'Enter a valid numeric HeadPic / Avatar ID' });
      return;
    }
    setActionBusy('avatar');
    try {
      const res = await fetch('/api/manager/avatar', {
        method: 'POST',
        headers: { 'Content-Type': 'application/json' },
        body: JSON.stringify({ ...activeMgrCreds(), avatarId: id }),
      });
      const data = await res.json();
      if (!res.ok || !data.ok) throw new Error(data.message || 'Avatar update failed');
      addToast({ kind: 'success', title: `Avatar Updated (${id})` });
      await runManagerInspect(activeMgrCreds().uid);
    } catch (err) {
      addToast({
        kind: 'error',
        title: 'Avatar Failed',
        detail: err instanceof Error ? err.message : String(err),
      });
    } finally {
      setActionBusy(null);
    }
  }

  async function handleMgrBioUpdate() {
    if (!bioInput.trim()) return;
    setActionBusy('bio');
    try {
      const res = await fetch('/api/tools/update-bio', {
        method: 'POST',
        headers: { 'Content-Type': 'application/json' },
        body: JSON.stringify({ ...activeMgrCreds(), bio: bioInput.trim() }),
      });
      const data = await res.json();
      if (!res.ok || !data.ok) throw new Error(data.message || 'Bio update failed');
      addToast({ kind: 'success', title: 'Bio Signature Updated' });
      await onRefreshAccounts();
      await runManagerInspect(activeMgrCreds().uid);
    } catch (err) {
      addToast({
        kind: 'error',
        title: 'Bio Failed',
        detail: err instanceof Error ? err.message : String(err),
      });
    } finally {
      setActionBusy(null);
    }
  }

  async function handleApplyLoadout() {
    setActionBusy('loadout');
    try {
      const skills = skillSlots.filter((s) => s > 0);
      const res = await fetch('/api/manager/loadout', {
        method: 'POST',
        headers: { 'Content-Type': 'application/json' },
        body: JSON.stringify({
          ...activeMgrCreds(),
          charId: selectedCharId,
          skills,
          presetName: presetName.trim() || 'PRESET 1',
          presetSlot,
        }),
      });
      const data = await res.json();
      if (!res.ok || !data.ok) throw new Error(data.message || 'Loadout update failed');
      addToast({
        kind: 'success',
        title: 'Loadout Applied',
        detail: `${catalog.characters[selectedCharId] || selectedCharId} (${skills.length} skills)`,
      });
      await runManagerInspect(activeMgrCreds().uid);
    } catch (err) {
      addToast({
        kind: 'error',
        title: 'Loadout Failed',
        detail: err instanceof Error ? err.message : String(err),
      });
    } finally {
      setActionBusy(null);
    }
  }

  async function handleClaimAll() {
    setActionBusy('claim');
    try {
      const res = await fetch('/api/manager/claim-all', {
        method: 'POST',
        headers: { 'Content-Type': 'application/json' },
        body: JSON.stringify({ ...activeMgrCreds(), charId: selectedCharId }),
      });
      const data = await res.json();
      if (!res.ok || !data.ok) throw new Error(data.message || 'Claim failed');
      addToast({
        kind: 'success',
        title: 'Claimed Sign-in / Spark / Proficiency Rewards',
      });
      await runManagerInspect(activeMgrCreds().uid);
    } catch (err) {
      addToast({
        kind: 'error',
        title: 'Claim Failed',
        detail: err instanceof Error ? err.message : String(err),
      });
    } finally {
      setActionBusy(null);
    }
  }

  const charEntries = Object.entries(catalog.characters).sort((a, b) =>
    a[1].localeCompare(b[1])
  );
  const skillEntries = Object.entries(catalog.skills).sort((a, b) =>
    a[1].localeCompare(b[1])
  );

  return (
    <div className="space-y-6">
      {/* Sub-tab Switcher */}
      <div className="inline-flex rounded-xl border border-slate-800 bg-[#111827] p-1">
        {[
          { id: 'lookup' as const, label: 'UID Player Info Lookup' },
          { id: 'manager' as const, label: 'UID:Password Account Manager' },
        ].map((tab) => {
          const active = subTab === tab.id;
          return (
            <button
              key={tab.id}
              type="button"
              onClick={() => setSubTab(tab.id)}
              className={`relative rounded-lg px-4 py-2 text-xs font-semibold transition-colors ${
                active ? 'text-slate-950' : 'text-slate-400 hover:text-slate-200'
              }`}
            >
              {active && (
                <motion.span
                  layoutId="inspector-subtab"
                  transition={{ type: 'spring', stiffness: 420, damping: 32 }}
                  className="absolute inset-0 rounded-lg bg-emerald-400"
                />
              )}
              <span className="relative z-10">{tab.label}</span>
            </button>
          );
        })}
      </div>

      <AnimatePresence mode="wait">
        {subTab === 'lookup' ? (
          <motion.div
            key="lookup"
            initial={{ opacity: 0, y: 8 }}
            animate={{ opacity: 1, y: 0 }}
            exit={{ opacity: 0, y: -6 }}
            transition={{ duration: 0.18 }}
            className="space-y-5"
          >
            {/* Lookup Bar */}
            <form
              onSubmit={handleLookup}
              className="rounded-xl border border-slate-800/90 bg-[#111827]/90 p-5"
            >
              <div className="flex flex-wrap items-end gap-3">
                <div className="min-w-[220px] flex-1">
                  <label className="block text-xs font-medium text-slate-300">
                    Target Player UID
                  </label>
                  <input
                    type="text"
                    value={lookupUid}
                    onChange={(e) => setLookupUid(e.target.value)}
                    placeholder="Enter any Free Fire Player UID (e.g. 2070894318)"
                    className="mt-1.5 w-full rounded-lg border border-slate-700 bg-[#090D16] px-3 py-2.5 font-mono text-sm text-slate-100 placeholder:text-slate-600 focus:border-emerald-500 focus:outline-none"
                  />
                </div>

                <div className="w-full sm:w-64">
                  <label className="block text-xs font-medium text-slate-300">
                    Query Session (Vault Guest)
                  </label>
                  <select
                    value={lookupSessionUid}
                    onChange={(e) => setLookupSessionUid(e.target.value)}
                    className="mt-1.5 w-full rounded-lg border border-slate-700 bg-[#090D16] px-3 py-2.5 font-mono text-xs text-slate-100 focus:border-emerald-500 focus:outline-none"
                  >
                    <option value="">Auto (Active / Latest Guest)</option>
                    {[...accounts].reverse().map((acc) => (
                      <option key={acc.uid} value={acc.uid}>
                        {acc.nickname} · {acc.uid}
                      </option>
                    ))}
                  </select>
                </div>

                <button
                  type="submit"
                  disabled={lookupBusy}
                  className="inline-flex items-center gap-2 rounded-lg bg-emerald-500 px-5 py-2.5 text-sm font-semibold text-slate-950 transition hover:bg-emerald-400 disabled:opacity-50"
                >
                  <Search className="h-4 w-4" />
                  {lookupBusy ? 'Querying...' : 'Lookup Player'}
                </button>
              </div>
            </form>

            {/* Lookup Results */}
            {lookupResult?.ok && lookupResult.basic_info && (
              <div className="space-y-4">
                <div className="rounded-xl border border-slate-800/90 bg-[#111827]/90 p-5">
                  <div className="flex flex-wrap items-start justify-between gap-4 border-b border-slate-800/80 pb-4">
                    <div>
                      <div className="flex items-center gap-2.5">
                        <h3 className="font-display text-2xl font-bold text-slate-50">
                          {lookupResult.basic_info.nickname}
                        </h3>
                        <span className="font-mono text-xs text-emerald-400">
                          {lookupResult.basic_info.region}
                        </span>
                      </div>
                      <div className="mt-1 font-mono text-xs text-slate-400">
                        UID: {lookupResult.basic_info.account_id} · Level{' '}
                        {lookupResult.basic_info.level} ({lookupResult.basic_info.exp.toLocaleString()}{' '}
                        EXP) · {lookupResult.basic_info.release_version}
                      </div>
                    </div>

                    <button
                      type="button"
                      onClick={() =>
                        downloadJsonFile(
                          `player_${lookupResult.basic_info?.account_id}.json`,
                          lookupResult
                        )
                      }
                      className="inline-flex items-center gap-1.5 rounded-lg border border-slate-700 bg-slate-800/80 px-3 py-1.5 text-xs font-medium text-slate-200 hover:bg-slate-800"
                    >
                      <Download className="h-3.5 w-3.5 text-emerald-400" />
                      Export JSON
                    </button>
                  </div>

                  {/* Bio */}
                  <div className="mt-4 rounded-lg border border-slate-800/80 bg-[#090D16]/70 px-3.5 py-2.5 text-xs">
                    <span className="mr-2 font-mono text-[11px] uppercase text-slate-500">
                      Signature:
                    </span>
                    {renderFreeFireBio(lookupResult.social_info?.bio || '')}
                  </div>

                  {/* 4-Metric Grid */}
                  <div className="mt-4 grid grid-cols-2 gap-3 lg:grid-cols-4">
                    <div className="rounded-lg border border-slate-800/80 bg-[#090D16]/75 p-3">
                      <div className="text-[11px] uppercase text-slate-400">Likes & Badges</div>
                      <div className="mt-1 font-mono text-lg font-semibold text-rose-400">
                        {lookupResult.basic_info.likes.toLocaleString()}
                      </div>
                      <div className="font-mono text-[11px] text-slate-500">
                        Badges: {lookupResult.basic_info.badge_cnt}
                      </div>
                    </div>

                    <div className="rounded-lg border border-slate-800/80 bg-[#090D16]/75 p-3">
                      <div className="text-[11px] uppercase text-slate-400">Battle Royale</div>
                      <div className="mt-1 font-mono text-lg font-semibold text-amber-300">
                        Rank {lookupResult.basic_info.br_rank}
                      </div>
                      <div className="font-mono text-[11px] text-slate-500">
                        {lookupResult.basic_info.br_rank_points} pts · Max{' '}
                        {lookupResult.basic_info.max_br_rank}
                      </div>
                    </div>

                    <div className="rounded-lg border border-slate-800/80 bg-[#090D16]/75 p-3">
                      <div className="text-[11px] uppercase text-slate-400">Clash Squad</div>
                      <div className="mt-1 font-mono text-lg font-semibold text-sky-400">
                        Rank{' '}
                        {lookupResult.cs_ranking_extra?.cs_rank ??
                          lookupResult.basic_info.cs_rank}
                      </div>
                      <div className="font-mono text-[11px] text-slate-500">
                        {lookupResult.cs_ranking_extra?.cs_points ??
                          lookupResult.basic_info.cs_rank_points}{' '}
                        pts · Max{' '}
                        {lookupResult.cs_ranking_extra?.cs_max_rank ??
                          lookupResult.basic_info.max_cs_rank}
                      </div>
                    </div>

                    <div className="rounded-lg border border-slate-800/80 bg-[#090D16]/75 p-3">
                      <div className="text-[11px] uppercase text-slate-400">Credit Score</div>
                      <div className="mt-1 font-mono text-lg font-semibold text-emerald-400">
                        {lookupResult.credit_score ?? '—'}
                      </div>
                      <div className="font-mono text-[11px] text-slate-500">
                        Last Login: {lookupResult.basic_info.last_login_utc.slice(0, 16)}
                      </div>
                    </div>
                  </div>

                  {/* Clan, Pet & Loadout */}
                  <div className="mt-4 grid grid-cols-1 gap-3 md:grid-cols-3">
                    <div className="rounded-lg border border-slate-800/80 bg-[#090D16]/60 p-3.5 text-xs">
                      <div className="flex items-center gap-1.5 font-semibold text-slate-200">
                        <Shield className="h-3.5 w-3.5 text-amber-400" />
                        Guild / Clan
                      </div>
                      {lookupResult.clan_info ? (
                        <div className="mt-2 space-y-1 font-mono text-slate-300">
                          <div>{lookupResult.clan_info.clan_name}</div>
                          <div className="text-slate-400">
                            ID: {lookupResult.clan_info.clan_id} · Lv.
                            {lookupResult.clan_info.clan_level}
                          </div>
                          <div className="text-slate-500">
                            Members: {lookupResult.clan_info.member_num}/
                            {lookupResult.clan_info.capacity}
                          </div>
                        </div>
                      ) : (
                        <div className="mt-2 text-slate-500">No clan membership</div>
                      )}
                    </div>

                    <div className="rounded-lg border border-slate-800/80 bg-[#090D16]/60 p-3.5 text-xs">
                      <div className="flex items-center gap-1.5 font-semibold text-slate-200">
                        <Sparkles className="h-3.5 w-3.5 text-sky-400" />
                        Equipped Character & Skills
                      </div>
                      {lookupResult.profile_loadout ? (
                        <div className="mt-2 space-y-1">
                          <div className="font-medium text-emerald-300">
                            {lookupResult.profile_loadout.character_name} (
                            {lookupResult.profile_loadout.character_id})
                          </div>
                          <div className="font-mono text-[11px] text-slate-400">
                            {lookupResult.profile_loadout.equipped_skills
                              .map((s) => s.name)
                              .join(' · ') || 'No skills decoded'}
                          </div>
                        </div>
                      ) : (
                        <div className="mt-2 text-slate-500">Loadout unavailable</div>
                      )}
                    </div>

                    <div className="rounded-lg border border-slate-800/80 bg-[#090D16]/60 p-3.5 text-xs">
                      <div className="flex items-center gap-1.5 font-semibold text-slate-200">
                        <Award className="h-3.5 w-3.5 text-emerald-400" />
                        Pet & Account Dates
                      </div>
                      <div className="mt-2 space-y-1 font-mono text-[11px] text-slate-400">
                        <div>
                          Pet:{' '}
                          {lookupResult.pet_info
                            ? `${lookupResult.pet_info.pet_name || lookupResult.pet_info.pet_id} (Lv.${lookupResult.pet_info.level})`
                            : 'None'}
                        </div>
                        <div>Created: {lookupResult.basic_info.create_at_utc}</div>
                        <div>Seen: {lookupResult.basic_info.last_login_utc}</div>
                      </div>
                    </div>
                  </div>

                  {/* Collapsible Raw Protobuf Tree */}
                  {lookupResult.raw_tree && lookupResult.raw_tree.length > 0 && (
                    <div className="mt-4 border-t border-slate-800/80 pt-3">
                      <button
                        type="button"
                        onClick={() => setShowRawPb((v) => !v)}
                        className="inline-flex items-center gap-1.5 text-xs font-medium text-slate-400 hover:text-slate-200"
                      >
                        {showRawPb ? (
                          <ChevronDown className="h-3.5 w-3.5" />
                        ) : (
                          <ChevronRight className="h-3.5 w-3.5" />
                        )}
                        Raw Protobuf Payload Tree ({lookupResult.raw_tree.length} root fields)
                      </button>
                      {showRawPb && (
                        <div className="mt-2 max-h-80 overflow-y-auto rounded-lg border border-slate-800 bg-[#090D16] p-2.5">
                          {lookupResult.raw_tree.map((node, i) => (
                            <PbNodeRow key={`${node.field}-${i}`} node={node} />
                          ))}
                        </div>
                      )}
                    </div>
                  )}
                </div>
              </div>
            )}
          </motion.div>
        ) : (
          <motion.div
            key="manager"
            initial={{ opacity: 0, y: 8 }}
            animate={{ opacity: 1, y: 0 }}
            exit={{ opacity: 0, y: -6 }}
            transition={{ duration: 0.18 }}
            className="space-y-5"
          >
            {/* Account Selector & Login Bar */}
            <div className="rounded-xl border border-slate-800/90 bg-[#111827]/90 p-5">
              <div className="grid grid-cols-1 gap-3 lg:grid-cols-12 lg:items-end">
                <div className="lg:col-span-4">
                  <label className="block text-xs font-medium text-slate-300">
                    Vault Account
                  </label>
                  <select
                    value={mgrVaultUid}
                    onChange={(e) => {
                      setMgrVaultUid(e.target.value);
                      setMgrCustomUid('');
                      setMgrCustomPw('');
                    }}
                    className="mt-1.5 w-full rounded-lg border border-slate-700 bg-[#090D16] px-3 py-2 font-mono text-xs text-slate-100 focus:border-emerald-500 focus:outline-none"
                  >
                    <option value="">-- Pick Vault Guest --</option>
                    {[...accounts].reverse().map((acc) => (
                      <option key={acc.uid} value={acc.uid}>
                        {acc.nickname} · {acc.uid} ({acc.region})
                      </option>
                    ))}
                  </select>
                </div>

                <div className="lg:col-span-3">
                  <label className="block text-xs font-medium text-slate-300">
                    Or Custom Guest UID
                  </label>
                  <input
                    type="text"
                    value={mgrCustomUid}
                    onChange={(e) => setMgrCustomUid(e.target.value)}
                    placeholder="Numeric Guest UID"
                    className="mt-1.5 w-full rounded-lg border border-slate-700 bg-[#090D16] px-3 py-2 font-mono text-xs text-slate-100 placeholder:text-slate-600 focus:border-emerald-500 focus:outline-none"
                  />
                </div>

                <div className="lg:col-span-3">
                  <label className="block text-xs font-medium text-slate-300">
                    Guest Password
                  </label>
                  <input
                    type="password"
                    value={mgrCustomPw}
                    onChange={(e) => setMgrCustomPw(e.target.value)}
                    placeholder="Hex/token password"
                    className="mt-1.5 w-full rounded-lg border border-slate-700 bg-[#090D16] px-3 py-2 font-mono text-xs text-slate-100 placeholder:text-slate-600 focus:border-emerald-500 focus:outline-none"
                  />
                </div>

                <div className="lg:col-span-2">
                  <button
                    type="button"
                    disabled={mgrBusy}
                    onClick={() => runManagerInspect()}
                    className="w-full rounded-lg bg-emerald-500 px-4 py-2 text-xs font-semibold text-slate-950 transition hover:bg-emerald-400 disabled:opacity-50"
                  >
                    {mgrBusy ? 'Connecting...' : 'Inspect Account'}
                  </button>
                </div>
              </div>
            </div>

            {mgrData?.ok && mgrData.summary && (
              <div className="space-y-4">
                {/* Summary Header */}
                <div className="rounded-xl border border-slate-800/90 bg-[#111827]/90 p-5">
                  <div className="flex flex-wrap items-center justify-between gap-4 border-b border-slate-800/80 pb-4">
                    <div>
                      <div className="flex items-center gap-2.5">
                        <h3 className="font-display text-xl font-bold text-slate-50">
                          {mgrData.summary.nickname}
                        </h3>
                        <span className="font-mono text-xs text-emerald-400">
                          {mgrData.summary.region}
                        </span>
                      </div>
                      <div className="mt-1 font-mono text-xs text-slate-400">
                        UID {mgrData.summary.uid} · Account ID {mgrData.summary.account_id} · Lv.
                        {mgrData.summary.level} · Likes {mgrData.summary.likes} · Credit{' '}
                        {mgrData.summary.credit_score ?? '—'}
                      </div>
                    </div>

                    <div className="flex flex-wrap items-center gap-2">
                      <button
                        type="button"
                        disabled={actionBusy !== null}
                        onClick={handleClaimAll}
                        className="inline-flex items-center gap-1.5 rounded-lg border border-amber-500/40 bg-amber-500/15 px-3.5 py-2 text-xs font-semibold text-amber-300 transition hover:bg-amber-500/25 disabled:opacity-50"
                      >
                        <Gift className="h-3.5 w-3.5" />
                        {actionBusy === 'claim' ? 'Claiming...' : 'Claim All Rewards'}
                      </button>

                      <button
                        type="button"
                        onClick={() =>
                          downloadJsonFile(`account_${mgrData.summary?.uid}_snapshot.json`, mgrData)
                        }
                        className="inline-flex items-center gap-1.5 rounded-lg border border-slate-700 bg-slate-800/80 px-3 py-2 text-xs font-medium text-slate-200 hover:bg-slate-800"
                      >
                        <Download className="h-3.5 w-3.5 text-emerald-400" />
                        Snapshot JSON
                      </button>
                    </div>
                  </div>

                  {/* Manager Navigation */}
                  <div className="mt-4 flex flex-wrap gap-2 border-b border-slate-800/80 pb-3">
                    {[
                      { id: 'overview' as const, label: 'Bio & Avatar', icon: User },
                      {
                        id: 'loadout' as const,
                        label: `Characters & Loadout (${mgrData.profiles?.length || 0})`,
                        icon: Sliders,
                      },
                      {
                        id: 'inbox' as const,
                        label: `Mail Inbox (${mgrData.inbox?.length || 0})`,
                        icon: Mail,
                      },
                      {
                        id: 'friends' as const,
                        label: `Friends (${mgrData.friends?.friends.length || 0})`,
                        icon: Users,
                      },
                    ].map((item) => {
                      const Icon = item.icon;
                      const active = mgrView === item.id;
                      return (
                        <button
                          key={item.id}
                          type="button"
                          onClick={() => setMgrView(item.id)}
                          className={`inline-flex items-center gap-1.5 rounded-lg px-3 py-1.5 text-xs font-medium transition ${
                            active
                              ? 'bg-slate-800 text-emerald-300'
                              : 'text-slate-400 hover:text-slate-200'
                          }`}
                        >
                          <Icon className="h-3.5 w-3.5" />
                          {item.label}
                        </button>
                      );
                    })}
                  </div>

                  {/* View Body */}
                  <div className="mt-4">
                    {mgrView === 'overview' && (
                      <div className="grid grid-cols-1 gap-4 md:grid-cols-2">
                        <div className="space-y-2 rounded-lg border border-slate-800/80 bg-[#090D16]/70 p-4">
                          <label className="block text-xs font-medium text-slate-300">
                            Account Signature / Bio
                          </label>
                          <div className="flex gap-2">
                            <input
                              type="text"
                              value={bioInput}
                              onChange={(e) => setBioInput(e.target.value)}
                              className="flex-1 rounded-lg border border-slate-700 bg-[#111827] px-3 py-2 font-mono text-xs text-slate-100 focus:border-emerald-500 focus:outline-none"
                            />
                            <button
                              type="button"
                              disabled={actionBusy !== null}
                              onClick={handleMgrBioUpdate}
                              className="rounded-lg bg-emerald-500 px-3.5 py-2 text-xs font-semibold text-slate-950 hover:bg-emerald-400 disabled:opacity-50"
                            >
                              Save Bio
                            </button>
                          </div>
                          <div className="pt-1 text-xs">{renderFreeFireBio(bioInput)}</div>
                        </div>

                        <div className="space-y-2 rounded-lg border border-slate-800/80 bg-[#090D16]/70 p-4">
                          <label className="block text-xs font-medium text-slate-300">
                            Avatar / HeadPic ID (Current: {mgrData.summary.avatar_id})
                          </label>
                          <div className="flex gap-2">
                            <input
                              type="number"
                              value={avatarIdInput}
                              onChange={(e) => setAvatarIdInput(e.target.value)}
                              className="flex-1 rounded-lg border border-slate-700 bg-[#111827] px-3 py-2 font-mono text-xs text-slate-100 focus:border-sky-500 focus:outline-none"
                            />
                            <button
                              type="button"
                              disabled={actionBusy !== null}
                              onClick={handleSetAvatar}
                              className="rounded-lg bg-sky-500 px-3.5 py-2 text-xs font-semibold text-slate-950 hover:bg-sky-400 disabled:opacity-50"
                            >
                              Apply Avatar
                            </button>
                          </div>
                          <div className="font-mono text-[11px] text-slate-500">
                            Active Character: {mgrData.summary.active_character_name} · Banner ID:{' '}
                            {mgrData.summary.banner_id}
                          </div>
                        </div>
                      </div>
                    )}

                    {mgrView === 'loadout' && (
                      <div className="space-y-4">
                        <div className="grid grid-cols-1 gap-3 md:grid-cols-3">
                          <div>
                            <label className="block text-xs font-medium text-slate-300">
                              Character
                            </label>
                            <select
                              value={selectedCharId}
                              onChange={(e) => setSelectedCharId(Number(e.target.value))}
                              className="mt-1.5 w-full rounded-lg border border-slate-700 bg-[#090D16] px-3 py-2 text-xs text-slate-100 focus:border-emerald-500 focus:outline-none"
                            >
                              {charEntries.map(([id, name]) => (
                                <option key={id} value={Number(id)}>
                                  {name} ({id})
                                </option>
                              ))}
                            </select>
                          </div>
                          <div>
                            <label className="block text-xs font-medium text-slate-300">
                              Preset Name
                            </label>
                            <input
                              type="text"
                              value={presetName}
                              onChange={(e) => setPresetName(e.target.value)}
                              className="mt-1.5 w-full rounded-lg border border-slate-700 bg-[#090D16] px-3 py-2 text-xs text-slate-100 focus:border-emerald-500 focus:outline-none"
                            />
                          </div>
                          <div>
                            <label className="block text-xs font-medium text-slate-300">
                              Preset Slot (1–3)
                            </label>
                            <input
                              type="number"
                              min={1}
                              max={3}
                              value={presetSlot}
                              onChange={(e) =>
                                setPresetSlot(Math.max(1, Math.min(3, Number(e.target.value) || 1)))
                              }
                              className="mt-1.5 w-full rounded-lg border border-slate-700 bg-[#090D16] px-3 py-2 font-mono text-xs text-slate-100 focus:border-emerald-500 focus:outline-none"
                            />
                          </div>
                        </div>

                        <div className="grid grid-cols-1 gap-3 sm:grid-cols-2 lg:grid-cols-4">
                          {skillSlots.map((slotVal, idx) => (
                            <div key={idx}>
                              <label className="block text-[11px] font-medium text-slate-400">
                                Skill Slot {idx + 1}
                              </label>
                              <select
                                value={slotVal}
                                onChange={(e) => {
                                  const next = [...skillSlots] as [
                                    number,
                                    number,
                                    number,
                                    number,
                                  ];
                                  next[idx] = Number(e.target.value);
                                  setSkillSlots(next);
                                }}
                                className="mt-1 w-full rounded-lg border border-slate-700 bg-[#090D16] px-2.5 py-2 text-xs text-slate-100 focus:border-emerald-500 focus:outline-none"
                              >
                                <option value={0}>-- Empty --</option>
                                {skillEntries.map(([id, name]) => (
                                  <option key={id} value={Number(id)}>
                                    {name}
                                  </option>
                                ))}
                              </select>
                            </div>
                          ))}
                        </div>

                        <div className="flex flex-wrap items-center justify-between gap-3">
                          <button
                            type="button"
                            disabled={actionBusy !== null}
                            onClick={handleApplyLoadout}
                            className="rounded-lg bg-emerald-500 px-4 py-2 text-xs font-semibold text-slate-950 hover:bg-emerald-400 disabled:opacity-50"
                          >
                            {actionBusy === 'loadout'
                              ? 'Applying Loadout...'
                              : 'Apply Character & Skills'}
                          </button>
                          <span className="font-mono text-xs text-slate-400">
                            Unlocked Profiles: {mgrData.profiles?.length || 0}
                          </span>
                        </div>
                      </div>
                    )}

                    {mgrView === 'inbox' && (
                      <div className="divide-y divide-slate-800/80 rounded-lg border border-slate-800/80 bg-[#090D16]/70">
                        {!mgrData.inbox || mgrData.inbox.length === 0 ? (
                          <div className="p-6 text-center text-xs text-slate-500">
                            Inbox is empty.
                          </div>
                        ) : (
                          mgrData.inbox.map((mail) => (
                            <div key={mail.mail_id} className="p-3.5 text-xs">
                              <div className="flex items-center justify-between font-medium text-slate-100">
                                <span>{mail.title || `Mail #${mail.mail_id}`}</span>
                                <span className="font-mono text-[11px] text-slate-500">
                                  {mail.sent_at_utc}
                                </span>
                              </div>
                              <div className="mt-1 text-slate-400">{mail.body}</div>
                              <div className="mt-1 font-mono text-[11px] text-slate-500">
                                From: {mail.sender || 'System'}
                              </div>
                            </div>
                          ))
                        )}
                      </div>
                    )}

                    {mgrView === 'friends' && (
                      <div className="space-y-3">
                        <div className="font-mono text-xs text-slate-400">
                          Friend Requests Payload: {mgrData.friends?.friend_requests_bytes || 0}{' '}
                          bytes · Visitors Payload: {mgrData.friends?.visitors_bytes || 0} bytes
                        </div>
                        <div className="divide-y divide-slate-800/80 rounded-lg border border-slate-800/80 bg-[#090D16]/70">
                          {!mgrData.friends || mgrData.friends.friends.length === 0 ? (
                            <div className="p-6 text-center text-xs text-slate-500">
                              No friends on this account.
                            </div>
                          ) : (
                            mgrData.friends.friends.map((fr) => (
                              <div
                                key={fr.account_id}
                                className="flex items-center justify-between px-3.5 py-2.5 text-xs"
                              >
                                <div>
                                  <span className="font-medium text-slate-100">{fr.nickname}</span>
                                  <span className="ml-2 font-mono text-slate-500">
                                    UID {fr.account_id}
                                  </span>
                                </div>
                                <div className="font-mono text-slate-400">
                                  Lv.{fr.level} · {fr.region}
                                </div>
                              </div>
                            ))
                          )}
                        </div>
                      </div>
                    )}
                  </div>
                </div>
              </div>
            )}
          </motion.div>
        )}
      </AnimatePresence>
    </div>
  );
}
