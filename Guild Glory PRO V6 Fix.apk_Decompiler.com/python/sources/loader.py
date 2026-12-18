import base64
import hashlib
import importlib
import importlib.abc
import importlib.util
import json
import marshal
import os
import sys
import zlib
sys.dont_write_bytecode = True
_BRIDGE = None
_LOADED_FINDER = None
_PINNED_MANIFEST_PUBKEY_B64 = 'MFkwEwYHKoZIzj0CAQYIKoZIzj0DAQcDQgAEnd+WjuGchqAehkJ0OeKfAh8EJa7/e780eixEXKvwSjqhJCWVA2sIlrBZvDTzEO/Vt8hTY5vGJKDncJGOfUHyNw=='

def _verify_manifest_es256(manifest_json, manifest_sig_b64):
    if not manifest_json or not manifest_sig_b64:
        return (False, 'Missing signed release manifest')
    try:
        from Crypto.Hash import SHA256
        from Crypto.PublicKey import ECC
        from Crypto.Signature import DSS
        pub_der = base64.b64decode(_PINNED_MANIFEST_PUBKEY_B64)
        pub_key = ECC.import_key(pub_der)
        verifier = DSS.new(pub_key, 'fips-186-3', encoding='der')
        h = SHA256.new(manifest_json.encode('utf-8'))
        verifier.verify(h, base64.b64decode(manifest_sig_b64))
        return (True, '')
    except Exception as exc:
        return False, f'Manifest signature verification failed: {exc}'

class _RamLoader(importlib.abc.MetaPathFinder, importlib.abc.Loader):
    def __init__(self, code_map):
        self._codes = code_map

    def find_spec(self, fullname, path, target=None):
        if fullname in self._codes:
            return importlib.util.spec_from_loader(fullname, self, origin='<ram>')

    def create_module(self, spec):
        pass

    def exec_module(self, module):
        code = self._codes.get(module.__name__)
        if code is None:
            raise ImportError(module.__name__)
        module.__file__ = f'<ram:{module.__name__}>'
        exec(code, module.__dict__)


def load_modules_in_memory(raw_payload, expected_sha256=''):
    global _LOADED_FINDER
    payload = base64.b64decode(raw_payload) if isinstance(raw_payload, str) else bytes(raw_payload)
    if expected_sha256:
        actual = hashlib.sha256(payload).hexdigest()
        if actual.lower() != expected_sha256.lower():
            return json.dumps({'ok': False, 'error': 'Payload integrity check failed (SHA-256 mismatch)'})
    if _LOADED_FINDER is not None:
        return json.dumps({'ok': True, 'cached': True})
    try:
        bundle = marshal.loads(zlib.decompress(payload))
        codes = {name: marshal.loads(blob) for name, blob in bundle.items()}
        finder = _RamLoader(codes)
        sys.meta_path.insert(0, finder)
        _LOADED_FINDER = finder
        return json.dumps({'ok': True, 'cached': False, 'modules': len(codes)})
    except Exception as e:
        return json.dumps({'ok': False, 'error': f'In-memory load failed: {e}'})

def _categorize_import_error(mod_name, label, exc):
    '''Classify import failure: missing_package, native_lib, or other.'''

    msg = str(exc).lower()
    pkg_label = label.split(':')[0] if ':' in label else label
    native_indicators = ['no module named', 'cannot find', 'dll load failed', 'undefined symbol', 'libcrypto', 'libssl', '.so', '.dll', '.dylib', 'no appropriate', 'library not found', 'symbol not found']
    if any((ind in msg for ind in native_indicators)):
        if 'no module named' in msg or 'cannot find' in msg:
            return {'category': 'missing_package', 'component': pkg_label, 'module': mod_name, 'reason': str(exc)}
        return {'category': 'native_lib', 'component': pkg_label, 'module': mod_name, 'reason': str(exc)}
    if 'no module named' in msg or 'cannot find' in msg:
        return {'category': 'missing_package', 'component': pkg_label, 'module': mod_name, 'reason': str(exc)}
    return {'category': 'other', 'component': pkg_label, 'module': mod_name, 'reason': str(exc)}

def validate_dependencies():
    required = [('Crypto.Cipher.AES', 'pycryptodome'), ('requests', 'requests'), ('httpx', 'httpx'), ('urllib3', 'urllib3'), ('google.protobuf', 'protobuf'), ('protobuf_decoder.protobuf_decoder', 'protobuf-decoder'), ('main', 'engine:main'), ('account_creator', 'engine:account_creator'), ('mobile_bridge', 'engine:mobile_bridge')]
    failed_required = []
    for mod_name, label in required:
        try:
            importlib.import_module(mod_name)
        except Exception as e:
            failed_required.append(_categorize_import_error(mod_name, label, e))
            continue
    if failed_required:
        return json.dumps({'ok': False, 'failed_required': failed_required, 'error': f'{len(failed_required)} required dependency(ies) failed'})
    optional_status = {}
    opt_failures = []
    try:
        importlib.import_module('google_play_scraper')
        optional_status['play_store_scraper'] = True
    except Exception as e:
        optional_status['play_store_scraper'] = False
        opt_failures.append(_categorize_import_error('google_play_scraper', 'google-play-scraper', e))
    return json.dumps({'ok': True, 'optional': optional_status, 'optional_failures': opt_failures})

def initialize_engine(data_dir):
    global _BRIDGE
    try:
        os.makedirs(data_dir, exist_ok=True)
        os.environ['CODEX_DATA_DIR'] = data_dir
        import main as engine_main
        import account_creator
        import mobile_bridge
        mobile_bridge.init_engine(data_dir)
        _BRIDGE = mobile_bridge
        return json.dumps({'ok': True, 'ready': True})
    except Exception as e:
        return json.dumps({'ok': False, 'error': f'Engine initialization failed: {e}'})

def boot_from_memory(raw_payload, data_dir, manifest_json='', manifest_sig=''):
    os.makedirs(data_dir, exist_ok=True)
    os.environ['CODEX_DATA_DIR'] = data_dir
    try:
        os.chdir(data_dir)
    except Exception:
        pass
    sig_ok, sig_err = _verify_manifest_es256(manifest_json, manifest_sig)
    if not sig_ok:
        return json.dumps({'ok': False, 'error': sig_err})
    try:
        manifest = json.loads(manifest_json)
        expected_sha256 = str(manifest.get('payloadHash') or '').strip().lower()
        min_ver = int(manifest.get('minAppVersionCode') or 8)
    except Exception as exc:
        return json.dumps({'ok': False, 'error': f'Malformed release manifest: {exc}'})
    if not expected_sha256 or min_ver < 8:
        return json.dumps({'ok': False, 'error': 'Invalid release manifest claims'})
    r1 = json.loads(load_modules_in_memory(raw_payload, expected_sha256))
    if not r1.get('ok'):
        return json.dumps(r1)
    r2 = json.loads(validate_dependencies())
    if not r2.get('ok'):
        return json.dumps(r2)
    r3 = json.loads(initialize_engine(data_dir))
    if not r3.get('ok'):
        return json.dumps(r3)
    r3['optional'] = r2.get('optional', {})
    r3['releaseId'] = manifest.get('releaseId', '')
    return json.dumps(r3)

def reset_runtime():
    if _BRIDGE is not None:
        try:
            return _BRIDGE.handle_call('stop_all', '{}')
        except Exception as e:
            return json.dumps({'ok': False, 'error': str(e)})
    return json.dumps({'ok': True})

def inspect_pip_modules():
    pkg_specs = [('pycryptodome', 'Crypto.Cipher.AES', 'Crypto', True), ('requests', 'requests', 'requests', True), ('httpx', 'httpx', 'httpx', True), ('urllib3', 'urllib3', 'urllib3', True), ('protobuf', 'google.protobuf', 'google.protobuf', True), ('protobuf-decoder', 'protobuf_decoder.protobuf_decoder', 'protobuf_decoder', True), ('google-play-scraper', 'google_play_scraper', 'google_play_scraper', False)]
    modules_info = []
    all_required_ok = True
    for label, mod_name, top_pkg, is_req in pkg_specs:
        try:
            mod = importlib.import_module(mod_name)
            pkg = importlib.import_module(top_pkg)
            ver = getattr(pkg, '__version__', '') or 'installed'
            loc = getattr(mod, '__file__', '') or getattr(pkg, '__file__', '') or 'device'
            modules_info.append({'name': label, 'module': mod_name, 'required': is_req, 'installed': True, 'version': str(ver), 'location': str(loc)})
        except Exception as exc:
            if is_req:
                all_required_ok = False
            modules_info.append({'name': label, 'module': mod_name, 'required': is_req, 'installed': False, 'version': '', 'error': f'{type(exc).__name__}: {exc}'})
            continue
    return json.dumps({'ok': all_required_ok, 'modules': modules_info, 'engine_booted': _LOADED_FINDER is not None})

def verify_modules_and_ram():
    pip_report = json.loads(inspect_pip_modules())
    all_required_ok = bool(pip_report.get('ok'))
    modules_info = pip_report.get('modules', [])
    data_dir = os.environ.get('CODEX_DATA_DIR', '.')
    engine_info = []
    disk_leaks = []
    ram_only = _LOADED_FINDER is not None
    if _LOADED_FINDER is not None:
        for mname in sorted(_LOADED_FINDER._codes.keys()):
            mod_obj = sys.modules.get(mname)
            spec = getattr(mod_obj, '__spec__', None) if mod_obj is not None else _LOADED_FINDER.find_spec(mname, None)
            origin = getattr(spec, 'origin', None) if spec is not None else None
            mfile = getattr(mod_obj, '__file__', None) if mod_obj is not None else None
            in_ram = origin == '<ram>' and (mfile is None or str(mfile).startswith('<ram'))
            if not in_ram:
                ram_only = False
            for suffix in ('.py', '.pyc'):
                candidate = os.path.join(data_dir, mname + suffix)
                if os.path.exists(candidate):
                    disk_leaks.append(candidate)
                    ram_only = False
            engine_info.append({'name': mname, 'loaded': mod_obj is not None, 'in_ram': in_ram, 'origin': str(origin or '')})
            continue
    return json.dumps({'ok': all_required_ok and ram_only and len(engine_info) > 0, 'ram_only': ram_only, 'modules': modules_info, 'engine_modules': engine_info, 'ram_count': len(engine_info), 'disk_leaks': disk_leaks})

def _atomic_write_json(path, payload):
    tmp = path + '.tmp'
    with open(tmp, 'w', encoding='utf-8') as f:
        json.dump(payload, f, indent=2, ensure_ascii=False)
    os.replace(tmp, path)

def _load_recycle(data_dir):
    rpath = os.path.join(data_dir, 'recycle.json')
    if os.path.exists(rpath):
        try:
            with open(rpath, 'r', encoding='utf-8') as f:
                d = json.load(f)
            if isinstance(d, dict):
                d.setdefault('deleted_teams', [])
                d.setdefault('deleted_guilds', [])
                return rpath, d
        except Exception:
            pass
    return rpath, {'deleted_teams': [], 'deleted_guilds': []}

def _remove_orphaned_accounts(orphaned_uids):
    if not orphaned_uids:
        return []
    removed = []
    with _BRIDGE._acc_lock:
        accs = _BRIDGE.load_accounts()
        kept = []
        for a in accs:
            if str(a.get('uid')) in orphaned_uids:
                removed.append(dict(a))
            else:
                kept.append(a)
        _BRIDGE._write_accounts(kept)
        if _BRIDGE.TXT_FILE and os.path.exists(_BRIDGE.TXT_FILE):
            try:
                with open(_BRIDGE.TXT_FILE, 'r', encoding='utf-8') as f:
                    lines = f.readlines()
                filtered = [ln for ln in lines if not ln.strip() if ln.split(':', 1)[0].strip() not in orphaned_uids]
                tmp = _BRIDGE.TXT_FILE + '.tmp'
                with open(tmp, 'w', encoding='utf-8') as f:
                    f.writelines(filtered)
                os.replace(tmp, _BRIDGE.TXT_FILE)
            except Exception:
                pass
        with _BRIDGE._MATCH_LOCK:
            for k in [k for k, v in list(_BRIDGE._ACC_ID_TO_UID.items()) if v in orphaned_uids]:
                _BRIDGE._ACC_ID_TO_UID.pop(k, None)
    return removed

def _stop_running_team_ids(tids):
    ctrl = getattr(_BRIDGE, 'CTRL', None)
    if ctrl is None or not getattr(ctrl, 'running', None):
        return
    for tid in list(tids):
        if int(tid) in ctrl.running:
            try:
                ctrl.call(ctrl._stop_team(int(tid)), timeout=12)
            except Exception:
                ctrl.running.discard(int(tid))
                continue

def _pop_team_stats(team):
    ts = getattr(_BRIDGE, 'TEAM_STATS', None)
    if ts is None:
        return
    with ts.lock:
        k = ts.make_key(team)
        rec = ts.data.get('by_key', {}).pop(k, None)
        if rec is not None:
            ts.save()
        return rec

def _handle_local_action(action, payload_json):
    import re
    from datetime import datetime
    b = json.loads(payload_json or '{}')
    data_dir = getattr(_BRIDGE, 'DATA_DIR', '') or os.environ.get('CODEX_DATA_DIR', '.')
    if action == 'delete_team':
        tid = int(b.get('team_id'))
        _stop_running_team_ids([tid])
        with _BRIDGE.TEAMS.lock:
            teams_list = _BRIDGE.TEAMS.data.get('teams', [])
            idx = next((i for i, t in enumerate(teams_list) if int(t.get('id', -1)) == tid), -1)
            if idx < 0:
                return json.dumps({'ok': False, 'error': f'Team {tid} not found'})
            removed_team = dict(teams_list.pop(idx))
            _BRIDGE.TEAMS.save()
            still_used = {str(u) for t in teams_list if t.get('uids') for u in []}
        orphan_uids = {str(u) for u in removed_team.get('uids') or [] if str(u) not in still_used}
        removed_accs = _remove_orphaned_accounts(orphan_uids)
        removed_stats = _pop_team_stats(removed_team)
        rpath, rec = _load_recycle(data_dir)
        rec['deleted_teams'].insert(0, {'deleted_at': datetime.now().strftime('%Y-%m-%d %H:%M:%S'), 'team': removed_team, 'accounts': removed_accs, 'stats': removed_stats})
        _atomic_write_json(rpath, rec)
        if getattr(_BRIDGE, '_SELECTED_TEAM_ID', None) == tid:
            _BRIDGE._SELECTED_TEAM_ID = None
        _BRIDGE.LOGS.add(f'Deleted Team {tid}', 'warning', team=tid)
        return json.dumps({'ok': True, 'data': _BRIDGE.build_state()})
    if action == 'edit_guild':
        old_gid = str(b.get('old_guild_id') or b.get('guild_id') or '').strip()
        new_name = re.sub('[^A-Za-z0-9 ]', '', str(b.get('name') or '')).strip()
        if not old_gid:
            return json.dumps({'ok': False, 'error': 'Missing Guild UID'})
        if not new_name:
            return json.dumps({'ok': False, 'error': 'Enter a valid guild name (letters/numbers)'})
        with _BRIDGE.GUILDS.lock:
            guilds = _BRIDGE.GUILDS.data.get('guilds', [])
            target = next((g for g in guilds if str(g.get('guild_id')) == old_gid), None)
            if target is None:
                return json.dumps({'ok': False, 'error': 'Guild not found'})
            for g in guilds:
                if g is target:
                    continue
                if str(g.get('name', '')).lower() == new_name.lower():
                    json.dumps({'ok': False, 'error': 'Another guild already uses that name'})
                    return
            target['name'] = new_name
            _BRIDGE.GUILDS.save()
            updated_guild = dict(target)
        _BRIDGE.LOGS.add(f'Renamed guild {old_gid} to {new_name}', 'info')
        return json.dumps({'ok': True, 'guild': updated_guild, 'data': _BRIDGE.build_state()})
    if action == 'delete_guild':
        gid = str(b.get('guild_id') or '').strip()
        if not gid:
            return json.dumps({'ok': False, 'error': 'Missing Guild UID'})
        g_chk = _BRIDGE.GUILDS.get(gid) if getattr(_BRIDGE, 'GUILDS', None) is not None else None
        with _BRIDGE.TEAMS.lock:
            teams_list = _BRIDGE.TEAMS.data.get('teams', [])
            victim_teams = [dict(t) for t in teams_list if str(t.get('guild_id')) == gid]
            victim_ids = [int(t['id']) for t in victim_teams]
        if g_chk and g_chk.get('invalid') and len(victim_teams) > 0:
            return json.dumps({'ok': False, 'invalid_guild': True, 'error': 'Cannot delete an invalid guild that already has teams — use Change Guild ID instead.'})
        _stop_running_team_ids(victim_ids)
        with _BRIDGE.TEAMS.lock:
            teams_list = _BRIDGE.TEAMS.data.get('teams', [])
            kept_teams = [t for t in teams_list if str(t.get('guild_id')) != gid]
            _BRIDGE.TEAMS.data['teams'] = kept_teams
            _BRIDGE.TEAMS.save()
            still_used = {str(u) for t in kept_teams if t.get('uids') for u in []}
        victim_uids = {str(u) for t in victim_teams if t.get('uids') for u in [] if str(u) not in still_used}
        removed_accs = _remove_orphaned_accounts(victim_uids)
        removed_stats = [s for s in (_pop_team_stats(t) for t in victim_teams)]
        with _BRIDGE.GUILDS.lock:
            guilds = _BRIDGE.GUILDS.data.get('guilds', [])
            g_idx = next((i for i, g in enumerate(guilds) if str(g.get('guild_id')) == gid), -1)
            if g_idx < 0:
                return json.dumps({'ok': False, 'error': 'Guild not found'})
            removed_guild = dict(guilds.pop(g_idx))
            if str(_BRIDGE.GUILDS.data.get('active_guild_id') or '') == gid:
                _BRIDGE.GUILDS.data['active_guild_id'] = str(guilds[0]['guild_id']) if guilds else ''
            _BRIDGE.GUILDS.save()
        rpath, rec = _load_recycle(data_dir)
        rec['deleted_guilds'].insert(0, {'deleted_at': datetime.now().strftime('%Y-%m-%d %H:%M:%S'), 'guild': removed_guild, 'teams': victim_teams, 'accounts': removed_accs, 'stats': removed_stats})
        _atomic_write_json(rpath, rec)
        _BRIDGE._SELECTED_TEAM_ID = None
        _BRIDGE.LOGS.add(f'Deleted guild {removed_guild.get("name", gid)} (UID: {gid})', 'warning')
        return json.dumps({'ok': True, 'data': _BRIDGE.build_state()})

def call_api(action, payload_json='{}'):
    if action == 'inspect_pip_modules':
        return inspect_pip_modules()
    if action == 'validate_dependencies':
        return validate_dependencies()
    if action == 'verify_runtime':
        return verify_modules_and_ram()
    if _BRIDGE is None:
        return '{"ok":false,"error":"Python runtime not initialized"}'
    if action in ('delete_team', 'edit_guild', 'delete_guild'):
        try:
            ver = json.loads(_BRIDGE.handle_call('verify_action_access', json.dumps({'action': action})))
            if not ver.get('ok'):
                return json.dumps(ver)
            res = _handle_local_action(action, payload_json)
            if res is not None:
                return res
        except Exception as e:
            return json.dumps({'ok': False, 'error': str(e)})
    return _BRIDGE.handle_call(action, payload_json)

# WARNING: Decompyle incomplete
