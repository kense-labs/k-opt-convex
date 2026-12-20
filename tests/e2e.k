import std;
import math;
import opt_convex from "..";

fn main() {
    var m = opt_convex::ConvexModel { .. };
    let s1 = opt_convex::add_objective(m, 2.0, -4.0, 5.0);
    assert(s1.ok && abs(s1.x_star - 2.0) < 1.0e-12 && abs(s1.min_value - 1.0) < 1.0e-12);
    let s2 = opt_convex::add_objective(m, 0.0, -2.0, 1.0);
    assert(s2.ok && abs(s2.x_star - 3.0) < 1.0e-12);

    let bad = opt_convex::add_objective(m, -1.0, 0.0, 0.0);
    assert(!bad.ok && bad.rc == 1);
    assert(opt_convex::convex_diagnostic(bad.rc) == "non-convex term (quad < 0) rejected by DCP");

    var m_lin = opt_convex::ConvexModel { .. };
    let unb = opt_convex::add_objective(m_lin, 0.0, 2.0, 1.0);
    assert(!unb.ok && unb.rc == 2);
    assert(opt_convex::convex_diagnostic(0) == "ok");
    assert(opt_convex::convex_diagnostic(2) == "unbounded linear objective (total_q == 0)");
    var m_const = opt_convex::ConvexModel { .. };
    let cst = opt_convex::add_objective(m_const, 0.0, 0.0, 3.0);
    assert(cst.ok && abs(cst.min_value - 3.0) < 1.0e-12);
    print("E2E OK");
}
