namespace opt_trust;

import std;
import .internal.opt_trust_core;

struct TrustUpdate {
    ok:          bool = false,
    rc:          i64  = 0,
    accepted:    bool = false,
    rho:         f64  = 0.0,
    next_radius: f64  = 0.0,
}

inline fn trust_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    return "invalid radius bounds or non-positive predicted reduction";
}

inline fn adjust_radius(radius: f64, max_radius: f64, act_red: f64, pred_red: f64, on_boundary: bool) -> TrustUpdate {
    if radius <= 0.0 || max_radius < radius || pred_red <= 0.0 {
        return TrustUpdate { ok: false, rc: 1, .. };
    }
    let rho = act_red / pred_red;
    var next_r = radius;
    if rho < 0.25 {
        next_r = 0.25 * radius;
    } else if rho > 0.75 && on_boundary {
        next_r = opt_trust_core::min_f(2.0 * radius, max_radius);
    }
    return TrustUpdate { ok: true, rc: 0, accepted: rho > 0.1, rho: rho, next_radius: next_r };
}
