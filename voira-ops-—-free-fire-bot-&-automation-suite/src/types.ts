export type MatchModeKey = 'br' | 'classic' | 'cs';

export interface BotStateSnapshot {
  running: boolean;
  phase: 'idle' | 'starting' | 'lobby' | 'queue' | 'in_match';
  ff_uid: string;
  ff_nickname: string;
  account_id: number;
  region: string;
  team_code: string;
  lobby_tcp: string;
  chat_tcp: string;
  mode: MatchModeKey;
  auto_start: boolean;
  damage_escape: boolean;
  members: string[];
  teammates: number;
  queue: boolean;
  bot_level: number;
  matches_played: number;
  match_id: number;
  own_slot: number | null;
  move_mode: string;
  xyz: [number, number, number];
  zone: [number, number];
  zone_dist: number;
  entities: number;
  tracked_entities: Array<{ slot: number; x: number; y: number; z: number }>;
  locked_slot: number | null;
  damage_hits: number;
  damage_total: number;
  moves: number;
  s2c: number;
  acks: number;
  last_error: string;
  guest_job: {
    running: boolean;
    infinite: boolean;
    target_count: number;
    created_count: number;
    latest_nickname: string;
    last_error: string;
  };
  visit_job: {
    running: boolean;
    target_uid: string;
    player_name: string;
    done: number;
    total: number;
    ok: number;
    elapsed_sec: number;
  };
  spam_job: {
    running: boolean;
    target_uid: string;
    threads: number;
    sent: number;
    ok: number;
    last_status: string;
  };
}

export interface SavedAccountSummary {
  uid: string;
  password_masked: string;
  account_id: number;
  nickname: string;
  region: string;
  server_url: string;
  created_at_utc: string;
  bio: string;
  bio_updated: boolean;
}

export interface CatalogData {
  characters: Record<number, string>;
  skills: Record<number, string>;
  servers: string[];
  modes: Record<
    MatchModeKey,
    { modeByte: number; subMode: number; queueType: number; label: string }
  >;
}

export interface PbTreeNode {
  field: number;
  type: 'varint' | 'fixed32' | 'fixed64' | 'string' | 'message' | 'bytes';
  value?: number | string;
  hex?: string;
  size?: number;
  fields?: PbTreeNode[];
}

export interface PlayerLookupResult {
  ok: boolean;
  error?: string;
  basic_info?: {
    account_id: number;
    nickname: string;
    region: string;
    level: number;
    exp: number;
    br_rank: number;
    br_rank_points: number;
    badge_cnt: number;
    likes: number;
    cs_rank: number;
    cs_rank_points: number;
    max_br_rank: number;
    max_cs_rank: number;
    release_version: string;
    create_at: number;
    create_at_utc: string;
    last_login_at: number;
    last_login_utc: string;
  };
  social_info?: { bio: string };
  credit_score?: number | null;
  clan_info?: {
    clan_id: number;
    clan_name: string;
    captain_id: number;
    clan_level: number;
    capacity: number;
    member_num: number;
  };
  pet_info?: {
    pet_id: number;
    pet_name: string;
    level: number;
    exp: number;
  };
  profile_loadout?: {
    character_id: number;
    character_name: string;
    equipped_skills: Array<{ slot_id: number; skill_id: number; name: string }>;
    equipped_clothes_ids: number[];
  };
  cs_ranking_extra?: {
    account_id: number;
    cs_level_or_tier: number;
    cs_rank: number;
    cs_max_rank: number;
    cs_points: number;
  };
  raw_tree?: PbTreeNode[];
}

export interface ProfileEntry {
  character_id: number;
  character_name: string;
  level: number;
  skills: number[];
  skill_names: string[];
  is_selected: boolean;
  unlocked_at_utc: string;
}

export interface ManagerInspectResult {
  ok: boolean;
  message?: string;
  session?: {
    uid: string;
    account_id: number;
    region: string;
    server_url: string;
  };
  summary?: {
    account_id: number;
    uid: string;
    nickname: string;
    region: string;
    level: number;
    exp: number;
    avatar_id: number;
    banner_id: number;
    likes: number;
    br_rank: number;
    cs_rank: number;
    bio: string;
    active_character_id: number;
    active_character_name: string;
    credit_score: number | null;
    unlocked_characters: number;
  };
  inbox?: Array<{
    mail_id: number;
    title: string;
    body: string;
    sender: string;
    sent_at_utc: string;
  }>;
  friends?: {
    friends: Array<{
      account_id: number;
      nickname: string;
      region: string;
      level: number;
      avatar_id: number;
      banner_id: number;
      release_version: string;
    }>;
    friend_requests_bytes: number;
    visitors_bytes: number;
  };
  profiles?: ProfileEntry[];
  proficiency_char_ids?: number[];
}

export interface ClanMemberInfo {
  uid: number;
  nickname: string;
  region: string;
  level: number;
  role: number;
  weekly_glory: number;
  total_glory: number;
  contribution: number;
}

export interface LiveClanInfo {
  ok: boolean;
  clan_id: string;
  clan_name: string;
  captain_uid: number;
  level: number;
  capacity: number;
  member_count: number;
  slogan: string;
  region: string;
  honor_points: number;
  total_glory: number;
  weekly_glory: number;
  next_reward_at: number;
  members: ClanMemberInfo[];
  initial_total_glory?: number | null;
  initial_weekly_glory?: number | null;
  gained_total_glory?: number;
  gained_weekly_glory?: number;
  error?: string;
}

export interface GuildBotRuntime {
  uid: string;
  account_id: number;
  nickname: string;
  region: string;
  level: number;
  exp: number;
  join_ok: boolean;
  join_detail: string;
  status: 'IDLE' | 'CONNECTING' | 'ONLINE' | 'IN_QUEUE' | 'IN_MATCH' | 'PAUSED' | 'ERROR';
  paused: boolean;
  matches_played: number;
  last_error: string;
}

export interface GuildSquadView {
  group_id: string;
  clan_id: string;
  clan_name: string;
  region: string;
  created_at_utc: string;
  team_code: string;
  bots: GuildBotRuntime[];
}

export interface GuildStateSnapshot {
  launching: boolean;
  launch_step: number;
  launch_done: number;
  launch_total: number;
  launch_text: string;
  squads: GuildSquadView[];
  clans: Record<string, LiveClanInfo>;
}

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

export interface RuntimeProtocolConfig {
  release_version: string;
  client_version: string;
  client_version_code: string;
  signature_md5: string;
  source_note: string;
  updated_at_utc: string;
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

export type ActiveTab =
  | 'bot'
  | 'guild'
  | 'vault'
  | 'engagement'
  | 'inspector'
  | 'logs'
  | 'settings';

export interface ToastItem {
  id: string;
  kind: 'success' | 'error' | 'info';
  title: string;
  detail?: string;
}
