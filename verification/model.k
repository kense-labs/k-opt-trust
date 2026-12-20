import std;
import opt_trust from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    let max_rs = [1.0, 2.0, 4.0];
    let acts = [0.05, 0.5, 0.9];
    for mi in 0..3 {
        let mr = max_rs[mi];
        for ai in 0..3 {
            let act = acts[ai];
            for bnd in 0..2 {
                let res = opt_trust::adjust_radius(2.0, mr, act, 1.0, bnd == 1);
                let expected = mr >= 2.0;
                let post = if expected {
                    res.rc == 0 && res.next_radius > 0.0 && res.next_radius <= mr && res.accepted == (act > 0.1)
                } else {
                    res.rc == 1
                };
                law(idx, expected, res.ok, post);
                idx += 1;
            }
        }
    }
}
