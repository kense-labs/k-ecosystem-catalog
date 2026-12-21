namespace ecosystem_catalog;

import std;
import .internal.ecosystem_catalog_core;

struct CatalogReport {
    ok:             bool = false,
    rc:             i64  = 0,
    total_entries:  i64  = 0,
    active_entries: i64  = 0,
}

inline fn catalog_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "empty_catalog_input"; }
    if rc == 2 { return "invalid_library_id_or_status"; }
    return "duplicate_catalog_library_id";
}

inline fn load_entries(ids: const i64[:], states: const i64[:], n: i64) -> CatalogReport {
    // states: 1=active, 2=deprecated
    if n <= 0 || n > 16 || n > ids.len || n > states.len {
        return CatalogReport { ok: false, rc: 1, .. };
    }
    var seen:   i64[16] = [0; 16];
    var scnt:   i64     = 0;
    var active: i64     = 0;
    for i in 0..n {
        if ids[i] <= 0 || (states[i] != 1 && states[i] != 2) {
            return CatalogReport { ok: false, rc: 2, .. };
        }
        if ecosystem_catalog_core::has_id(seen[..], scnt, ids[i]) {
            return CatalogReport { ok: false, rc: 3, .. };
        }
        seen[scnt] = ids[i];
        scnt += 1;
        if states[i] == 1 { active += 1; }
    }
    return CatalogReport { ok: true, rc: 0, total_entries: n, active_entries: active };
}
