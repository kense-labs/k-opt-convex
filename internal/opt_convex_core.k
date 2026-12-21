namespace opt_convex_core;

import std;

inline fn quad_value(q: f64, b: f64, c: f64, x: f64) -> f64 {
    return 0.5 * q * x * x + b * x + c;
}
