import std;
import etl_pipeline from "..";

fn main() {
    var p = etl_pipeline::Pipeline { .. }; assert(etl_pipeline::run_batch(p, 1, [1, 2]) && etl_pipeline::run_batch(p, 2, [3, 4]) && etl_pipeline::run_batch(p, 2, [3, 4]) && p.n == 4);
    assert(!etl_pipeline::run_batch(p, 2, [9]) && !etl_pipeline::run_batch(p, 3, [5, -1]) && p.last == 2);
    print("E2E OK");
}
