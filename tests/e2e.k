import std;
import math;
import opt_trust from "..";

fn main() {
    let grow = opt_trust::adjust_radius(2.0, 5.0, 0.9, 1.0, true);
    assert(grow.ok && grow.accepted && abs(grow.next_radius - 4.0) < 1.0e-12);
    let shrink = opt_trust::adjust_radius(2.0, 5.0, 0.05, 1.0, false);
    assert(shrink.ok && !shrink.accepted && abs(shrink.next_radius - 0.5) < 1.0e-12);

    let bad = opt_trust::adjust_radius(2.0, 5.0, 0.5, 0.0, false);
    assert(!bad.ok && bad.rc == 1);
    assert(opt_trust::trust_diagnostic(bad.rc) == "invalid radius bounds or non-positive predicted reduction");
    print("E2E OK");
}
