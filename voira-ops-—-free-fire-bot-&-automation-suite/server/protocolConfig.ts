import fs from 'fs';
import path from 'path';
import {
  CLIENT_VERSION,
  CLIENT_VERSION_CODE,
  RELEASE_VERSION,
  SIGNATURE_MD5,
} from './constants.ts';

export interface RuntimeProtocolConfig {
  release_version: string;
  client_version: string;
  client_version_code: string;
  signature_md5: string;
  source_note: string;
  updated_at_utc: string;
}

const DATA_DIR = path.resolve(process.cwd(), 'data');
const PROTOCOL_FILE = path.join(DATA_DIR, 'protocol_override.json');

const DEFAULTS: RuntimeProtocolConfig = {
  release_version: RELEASE_VERSION,
  client_version: CLIENT_VERSION,
  client_version_code: CLIENT_VERSION_CODE,
  signature_md5: SIGNATURE_MD5,
  source_note: 'Built-in OB55 default',
  updated_at_utc: '',
};

let cachedConfig: RuntimeProtocolConfig | null = null;

export function getProtocolConfig(): RuntimeProtocolConfig {
  if (cachedConfig) return cachedConfig;
  try {
    if (fs.existsSync(PROTOCOL_FILE)) {
      const parsed = JSON.parse(fs.readFileSync(PROTOCOL_FILE, 'utf8')) as Partial<RuntimeProtocolConfig>;
      cachedConfig = {
        release_version: String(parsed.release_version || DEFAULTS.release_version),
        client_version: String(parsed.client_version || DEFAULTS.client_version),
        client_version_code: String(parsed.client_version_code || DEFAULTS.client_version_code),
        signature_md5: String(parsed.signature_md5 || DEFAULTS.signature_md5),
        source_note: String(parsed.source_note || DEFAULTS.source_note),
        updated_at_utc: String(parsed.updated_at_utc || ''),
      };
      return cachedConfig;
    }
  } catch {
    // fallback to defaults
  }
  cachedConfig = { ...DEFAULTS };
  return cachedConfig;
}

export function saveProtocolConfig(
  patch: Partial<RuntimeProtocolConfig>
): RuntimeProtocolConfig {
  if (!fs.existsSync(DATA_DIR)) {
    fs.mkdirSync(DATA_DIR, { recursive: true });
  }
  const cur = getProtocolConfig();
  const next: RuntimeProtocolConfig = {
    release_version: String(patch.release_version || cur.release_version).trim() || DEFAULTS.release_version,
    client_version: String(patch.client_version || cur.client_version).trim() || DEFAULTS.client_version,
    client_version_code: String(patch.client_version_code || cur.client_version_code).trim() || DEFAULTS.client_version_code,
    signature_md5: String(patch.signature_md5 || cur.signature_md5).trim() || DEFAULTS.signature_md5,
    source_note: String(patch.source_note || cur.source_note),
    updated_at_utc: new Date().toISOString().replace('T', ' ').slice(0, 19) + ' UTC',
  };
  cachedConfig = next;
  fs.writeFileSync(PROTOCOL_FILE, JSON.stringify(next, null, 2), 'utf8');
  return next;
}
