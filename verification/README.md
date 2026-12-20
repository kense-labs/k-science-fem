# 有限域契约验证

- 实现提交 `486fbf0fc96c2cb1648c367f5155a28a8192d7dd`，工具 `k v0.8.5 (runtime 05df1a2ae2ee)`
- [端到端程序](../tests/e2e.k) 通过。验证范围为一维线性帽函数有限元刚度矩阵与载荷向量装配，验证刚度阵对称性、行和守恒与载荷积分总和。
- [独立判据及枚举](model.k) 生成 12 个观察值，期望为真的有 6 个，为假的有 6 个。
- 输入边界为单元数量、弹性刚度系数与载荷强度共 24 组状态。
- 契约文件 SHA-256 为 `746a38391daffd799d7e501d6f0e58dbe388ddf0f5b10c8758866bbec72ba44f`。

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

在临时副本把 `    if elems < 1 || elems > 7 || stiffness <= 0.0 || length <= 0.0 {` 改为 `    if elems < 1 || elems >= 7 || stiffness <= 0.0 || length <= 0.0 {` 后，第 10 号观察值出现反例。预期 1，实际 0，后置条件 0。模型中反转 Observed 判断也触发 ContractHolds 违规。原始源码未被更改。

## 复核

运行 `k run tests/e2e.k` 和 `k run verification/model.k`。正式复核使用 kense 主仓库的 [验证脚本](https://github.com/kense-labs/kense/blob/main/ecosystem/verify.py) 和 dmoka/skills 的 model-check-design 工具。
