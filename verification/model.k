import std;
import etl_pipeline from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}
fn main() {
    for i in 16 { var p = etl_pipeline::Pipeline { .. }; p.last = 1; p.count = 1; p.previous[0] = 1; p.n = 1; p.values[0] = 1;
        let seq = i / 4; let x = i % 4 - 1; let ok = etl_pipeline::run_batch(p, seq, [x]);
        law(i, (seq == 1 && x == 1) || (seq == 2 && x >= 0), ok, p.values[0] == 1 && (if ok && seq == 2 { p.last == 2 && p.n == 2 && p.values[1] == x } else { p.last == 1 && p.n == 1 })); }
}
