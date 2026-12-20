import std;
import math;
import opt_convex from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    let qs = [-1.0, 0.0, 2.0];
    let bs = [0.0, -4.0];
    for qi in 0..3 {
        let q = qs[qi];
        for bi in 0..2 {
            let b = bs[bi];
            for pre in 0..2 {
                var m = opt_convex::ConvexModel { .. };
                if pre == 1 { opt_convex::add_objective(m, 2.0, 0.0, 0.0); }
                let res = opt_convex::add_objective(m, q, b, 1.0);
                let tot_q = (if pre == 1 { 2.0 } else { 0.0 }) + q;
                let expected = q >= 0.0 && (tot_q > 0.0 || b == 0.0);
                let post = if expected {
                    res.rc == 0 && (tot_q == 0.0 || abs(tot_q * res.x_star + b) < 1.0e-12)
                } else {
                    res.rc > 0
                };
                law(idx, expected, res.ok, post);
                idx += 1;
            }
        }
    }
}
