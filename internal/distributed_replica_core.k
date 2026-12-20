namespace distributed_replica_core;

import std;

fn compute_lag(primary_lsn: i64, replica_lsn: i64) -> i64 {
    return primary_lsn - replica_lsn;
}
