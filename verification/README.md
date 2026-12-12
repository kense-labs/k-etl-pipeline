# 有限域契约验证

- 实现提交 `7de23c83b39cd1a53faf1269c5f277c9ff130a95`，工具 `k v0.2.2-1-gad64ed9-dirty (runtime 2f7840622c2e)`
- [端到端程序](../tests/e2e.k) 通过。验证范围为连续批次的整数导入、去负值、断点和最后一批内容去重。每个批次不超过 128 行，最多保存 1024 行。
- [独立判据及枚举](model.k) 生成 16 个观察值，期望为真的有 4 个，为假的有 12 个。
- 输入边界为批次编号、重放内容及非法行组合，检查失败时游标与已导入行保留。
- 契约文件 SHA-256 为 `bd49fc5731fdd82e040a2e2b240417484c3b462855333a9352e7f2dde782924a`。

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

在临时副本把 `    if p.last == 9223372036854775807 || seq != p.last + 1 || rows.len > 1024 - p.n { return false; }` 改为 `    if p.last == 9223372036854775807 || seq != p.last + 2 || rows.len > 1024 - p.n { return false; }` 后，第 9 号观察值出现反例。预期 1，实际 0，后置条件 1。模型中反转 Observed 判断也触发 ContractHolds 违规。原始源码未被更改。

## 复核

运行 `k run tests/e2e.k` 和 `k run verification/model.k`。正式复核使用 kense 主仓库的 [验证脚本](https://github.com/kense-labs/kense/blob/main/ecosystem/verify.py) 和 dmoka/skills 的 model-check-design 工具。
