# 有限域契约验证

- 实现提交 `c1e8ebb9f3a57e522fcd13e58f10f2cd4be38445`，工具 `k v0.8.5 (runtime 05df1a2ae2ee)`
- [端到端程序](../tests/e2e.k) 通过。验证范围为严格遵循 DCP 凸性规则的凸优化问题构造器，累加正定二次项与线性项并即时求解全局极小值。
- [独立判据及枚举](model.k) 生成 12 个观察值，期望为真的有 7 个，为假的有 5 个。
- 输入边界为二次项系数符号与累加次数共 24 组状态，拒绝非凸负二次项。
- 契约文件 SHA-256 为 `0ef0beb8b40f16d5bcb5ef795b6679d9e52e7d7b1a316a14c2904b93cf74c6bb`。

## 结果

```text
states: 23 generated, 12 distinct, 0 left on queue, depth 2
actions (times enabled): Done=11 Evaluate=11
VERDICT: PASS
states: 25 generated, 13 distinct, 0 left on queue, depth 2
actions (times enabled): Done=12 Evaluate=12
VERDICT: PASS
```

TLC 穷举前 N−1 和全部 N 个观察值。每个编号由 K 测试程序的循环确定。每行包含编号、独立预期、实际判定与后置条件。模型校验判定相符且后置条件成立。检查对象是实际 K 代码在有限域内的结果表，不覆盖未枚举输入、真实并发交错、编译器正确性或外部服务行为。

## 反例

在临时副本把 `    if quad < 0.0 {` 改为 `    if quad <= 0.0 {` 后，第 4 号观察值出现反例。预期 1，实际 0，后置条件 0。模型中反转 Observed 判断也触发 ContractHolds 违规。原始源码未被更改。

## 复核

运行 `k run tests/e2e.k` 和 `k run verification/model.k`。正式复核使用 kense 主仓库的 [验证脚本](https://github.com/kense-labs/kense/blob/main/ecosystem/verify.py) 和 dmoka/skills 的 model-check-design 工具。
