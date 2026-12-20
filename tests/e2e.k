import std;
import distributed_replica from "..";

fn main() {
    let r1 = distributed_replica::record_lag(100, 98, 2);
    assert(r1.ok && r1.lag == 2 && r1.readable);
    let r2 = distributed_replica::record_lag(100, 95, 2);
    assert(r2.ok && r2.lag == 5 && !r2.readable);

    let bad = distributed_replica::record_lag(100, 105, 2);
    assert(!bad.ok && bad.rc == 1);
    assert(distributed_replica::replica_diagnostic(bad.rc) == "invalid LSN (replica ahead of primary or negative)");
    print("E2E OK");
}
