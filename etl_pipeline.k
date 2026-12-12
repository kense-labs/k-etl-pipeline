namespace etl_pipeline;

import std;

struct Pipeline { last: i64 = 0, n: i64 = 0, values: i64[1024] = [0; 1024], previous: i64[128] = [0; 128], count: i64 = 0 }
fn run_batch(p: Pipeline&, seq: i64, rows: const i64[:]) -> bool {
    if seq <= 0 || rows.len > 128 { return false; }
    if seq == p.last {
        if rows.len != p.count { return false; } for j in rows.len { if p.previous[j] != rows[j] { return false; } } return true; }
    if p.last == 9223372036854775807 || seq != p.last + 1 || rows.len > 1024 - p.n { return false; }
    for x in rows { if x < 0 { return false; } }
    for j in rows.len { p.previous[j] = rows[j]; p.values[p.n + j] = rows[j]; }
    p.n += rows.len; p.count = rows.len; p.last = seq; return true;
}
