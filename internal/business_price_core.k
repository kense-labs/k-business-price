namespace business_price_core;

import std;

inline fn split_tier(qty: i64, cap1: i64) -> i64, i64 {
    if qty <= cap1 { return qty, 0; }
    return cap1, qty - cap1;
}
