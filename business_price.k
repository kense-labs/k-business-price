namespace business_price;

import std;
import .internal.business_price_core;

struct TierQuote {
    ok:         bool = false,
    rc:         i64  = 0,
    tier1_qty:  i64  = 0,
    tier2_qty:  i64  = 0,
    total_cost: i64  = 0,
}

inline fn price_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    return "invalid_tier_pricing_params";
}

inline fn calculate_tier(qty: i64, cap1: i64, p1: i64, p2: i64) -> TierQuote {
    if qty < 0 || cap1 <= 0 || p1 < 0 || p2 < 0 {
        return TierQuote { ok: false, rc: 1, .. };
    }
    let t1_qty, t2_qty = business_price_core::split_tier(qty, cap1);
    let cost = t1_qty * p1 + t2_qty * p2;
    return TierQuote { ok: true, rc: 0, tier1_qty: t1_qty, tier2_qty: t2_qty, total_cost: cost };
}
