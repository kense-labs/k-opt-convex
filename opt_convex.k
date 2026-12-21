namespace opt_convex;

import std;
import .internal.opt_convex_core;

struct ConvexModel {
    terms:   i64 = 0,
    total_q: f64 = 0.0,
    total_b: f64 = 0.0,
    total_c: f64 = 0.0,
}

struct ModelStatus {
    ok:        bool = false,
    rc:        i64  = 0,
    x_star:    f64  = 0.0,
    min_value: f64  = 0.0,
}

inline fn convex_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "non-convex term (quad < 0) rejected by DCP"; }
    return "unbounded linear objective (total_q == 0)";
}

inline fn add_objective(m: ConvexModel&, quad: f64, lin: f64, offset: f64) -> ModelStatus {
    if quad < 0.0 {
        return ModelStatus { ok: false, rc: 1, .. };
    }
    m.terms += 1;
    m.total_q += quad;
    m.total_b += lin;
    m.total_c += offset;
    if m.total_q <= 1.0e-14 {
        if m.total_b != 0.0 {
            return ModelStatus { ok: false, rc: 2, .. };
        }
        return ModelStatus { ok: true, rc: 0, x_star: 0.0, min_value: m.total_c };
    }
    let xs = -m.total_b / m.total_q;
    return ModelStatus { ok: true, rc: 0, x_star: xs, min_value: opt_convex_core::quad_value(m.total_q, m.total_b, m.total_c, xs) };
}
