# k-distributed-replica

K0797 · 副本延迟跟踪 · **v0.1.1** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

副本复制延迟跟踪与读新鲜度门禁，计算 primary_lsn - replica_lsn 并对比 max_lag 判定可读性，拒绝副本超前主库。

## 架构与安装

根门面 [`distributed_replica.k`](distributed_replica.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import distributed_replica;`：

```sh
k add kense-labs/k-distributed-replica --version "^0.1.1"
k lock
k audit
```

## 本地验证与版本演进

[实现](distributed_replica.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：主库 LSN 5、副本 LSN 0..6 与最大允许延迟 0..3 共 28 组副本延迟跟踪。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
