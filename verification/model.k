import std;
import business_price from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    let qtys: const i64[4] = [-1, 0, 10, 15];
    let caps: const i64[2] = [0, 10];
    let p2s:  const i64[2] = [50, 80];
    for qi in 0..4 {
        for ci in 0..2 {
            for pi in 0..2 {
                let exp = qtys[qi] >= 0 && caps[ci] > 0;
                let r = business_price::calculate_tier(qtys[qi], caps[ci], 100, p2s[pi]);
                let t1 = if qtys[qi] <= 10 { qtys[qi] } else { 10 };
                let t2 = if qtys[qi] > 10 { qtys[qi] - 10 } else { 0 };
                let post = if exp {
                    r.rc == 0 && r.total_cost == t1 * 100 + t2 * p2s[pi] && (r.tier1_qty + r.tier2_qty == qtys[qi])
                } else {
                    r.rc == 1
                };
                law(idx, exp, r.ok, post);
                idx += 1;
            }
        }
    }
}
