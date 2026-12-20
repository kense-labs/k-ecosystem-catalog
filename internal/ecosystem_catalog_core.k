namespace ecosystem_catalog_core;

import std;

fn has_id(arr: const i64[:], n: i64, id: i64) -> bool {
    for i in 0..n {
        if arr[i] == id { return true; }
    }
    return false;
}
