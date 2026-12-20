# 有限域契约验证

- 实现提交 `a9317e884ef27af40b92a8cc230b0ce422b0cd2d`，工具 `k v0.8.5 (runtime 05df1a2ae2ee)`
- [端到端程序](../tests/e2e.k) 通过。验证范围为带部分主元交换符号追踪的高斯消元行列式计算器，精确识别奇异阵（det=0）与非法维度。
- [独立判据及枚举](model.k) 生成 16 个观察值，期望为真的有 12 个，为假的有 4 个。
- 输入边界为阶数 0..6、上三角与奇异矩阵共 32 组状态，对照独立对角乘积参考值。
- 契约文件 SHA-256 为 `e8254ae3170194e4334cffee91e89728d299b5113ef4da6076e9fb890b83b0a5`。

## 结果

```text
states: 31 generated, 16 distinct, 0 left on queue, depth 2
actions (times enabled): Done=15 Evaluate=15
VERDICT: PASS
states: 33 generated, 17 distinct, 0 left on queue, depth 2
actions (times enabled): Done=16 Evaluate=16
VERDICT: PASS
```

TLC 穷举前 N−1 和全部 N 个观察值。每个编号由 K 测试程序的循环确定。每行包含编号、独立预期、实际判定与后置条件。模型校验判定相符且后置条件成立。检查对象是实际 K 代码在有限域内的结果表，不覆盖未枚举输入、真实并发交错、编译器正确性或外部服务行为。

## 反例

在临时副本把 `    if n < 1 || n > 6 {` 改为 `    if n < 1 || n >= 6 {` 后，第 12 号观察值出现反例。预期 1，实际 0，后置条件 0。模型中反转 Observed 判断也触发 ContractHolds 违规。原始源码未被更改。

## 复核

运行 `k run tests/e2e.k` 和 `k run verification/model.k`。正式复核使用 kense 主仓库的 [验证脚本](https://github.com/kense-labs/kense/blob/main/ecosystem/verify.py) 和 dmoka/skills 的 model-check-design 工具。
