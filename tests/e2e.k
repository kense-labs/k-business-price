import std;
import business_price from "..";

fn main() {
    // cap1=10 @ 100, overflow @ 80; qty=15 -> 10*100 + 5*80 = 1400
    let q = business_price::calculate_tier(15, 10, 100, 80);
    assert(q.ok && q.tier1_qty == 10 && q.tier2_qty == 5 && q.total_cost == 1400);

    let bad = business_price::calculate_tier(-1, 10, 100, 80);
    assert(!bad.ok && bad.rc == 1);
    assert(business_price::price_diagnostic(bad.rc) == "invalid_tier_pricing_params");
    print("E2E OK");
}
