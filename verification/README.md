# 有限域契约验证

- 实现提交 `88b4bf53dfd55869244d0d4c79c467a05680cd5c`，工具 `k v0.8.5 (runtime 05df1a2ae2ee)`
- [端到端程序](../tests/e2e.k) 通过。验证范围为副本复制延迟跟踪与读新鲜度门禁，计算 primary_lsn - replica_lsn 并对比 max_lag 判定可读性，拒绝副本超前主库。
- [独立判据及枚举](model.k) 生成 28 个观察值，期望为真的有 24 个，为假的有 4 个。
- 输入边界为主库 LSN 5、副本 LSN 0..6 与最大允许延迟 0..3 共 28 组副本延迟跟踪。
- 契约文件 SHA-256 为 `8e75988930bce03a61b0e6a402bee23398959843db884a7126f19f88373dbe6c`。

## 结果

```text
states: 55 generated, 28 distinct, 0 left on queue, depth 2
actions (times enabled): Done=27 Evaluate=27
VERDICT: PASS
states: 57 generated, 29 distinct, 0 left on queue, depth 2
actions (times enabled): Done=28 Evaluate=28
VERDICT: PASS
```

TLC 穷举前 N−1 和全部 N 个观察值。每个编号由 K 测试程序的循环确定。每行包含编号、独立预期、实际判定与后置条件。模型校验判定相符且后置条件成立。检查对象是实际 K 代码在有限域内的结果表，不覆盖未枚举输入、真实并发交错、编译器正确性或外部服务行为。

## 反例

在临时副本把 `    let fresh = lag <= max_lag;` 改为 `    let fresh = lag < max_lag;` 后，第 11 号观察值出现反例。预期 1，实际 1，后置条件 0。模型中反转 Observed 判断也触发 ContractHolds 违规。原始源码未被更改。

## 复核

运行 `k run tests/e2e.k` 和 `k run verification/model.k`。正式复核使用 kense 主仓库的 [验证脚本](https://github.com/kense-labs/kense/blob/main/ecosystem/verify.py) 和 dmoka/skills 的 model-check-design 工具。
