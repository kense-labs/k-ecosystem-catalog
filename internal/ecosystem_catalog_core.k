namespace ecosystem_catalog_core;

import std;

inline fn has_id(arr: const i64[:], n: i64, id: i64) -> bool {
    let lim = if n < arr.len { n } else { arr.len };
    for i in 0..lim {
        if arr[i] == id { return true; }
    }
    return false;
}
