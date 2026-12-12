# 有限域契约验证

- 实现提交 `bbc660a6e8f0ab33af586ef4df8ec97d2d4481c0`，工具 `k v0.2.2-1-gad64ed9-dirty (runtime 2f7840622c2e)`
- [端到端程序](../tests/e2e.k) 通过。验证范围为非致命断言收集器。检查文本和整型序列，首个不一致位置保留字段名与值。
- [独立判据及枚举](model.k) 生成 64 个观察值，期望为真的有 8 个，为假的有 56 个。
- 输入边界为两个长度为 3 的整数数组，元素为 0/1，穷举 64 对。
- 契约文件 SHA-256 为 `664257d5e4d6fa2fcc2babb1e675d6b8fa9e713c5be1816368aad2ba00d167a7`。

## 结果

```text
states: 127 generated, 64 distinct, 0 left on queue, depth 2
actions (times enabled): Done=63 Evaluate=63
VERDICT: PASS
states: 129 generated, 65 distinct, 0 left on queue, depth 2
actions (times enabled): Done=64 Evaluate=64
VERDICT: PASS
```

TLC 穷举前 N−1 和全部 N 个观察值。每个编号由 K 测试程序的循环确定。每行包含编号、独立预期、实际判定与后置条件。模型校验判定相符且后置条件成立。检查对象是实际 K 代码在有限域内的结果表，不覆盖未枚举输入、真实并发交错、编译器正确性或外部服务行为。

## 反例

在临时副本把 `    for i in min(a.len, b.len) { if a[i] != b[i] { return check(r, false, str(path, "[", i, "]: ", a[i], " != ", b[i])); } }` 改为 `    for i in min(a.len, b.len) { if a[i] == b[i] { return check(r, false, str(path, "[", i, "]: ", a[i], " != ", b[i])); } }` 后，第 0 号观察值出现反例。预期 1，实际 0，后置条件 1。模型中反转 Observed 判断也触发 ContractHolds 违规。原始源码未被更改。

## 复核

运行 `k run tests/e2e.k` 和 `k run verification/model.k`。正式复核使用 kense 主仓库的 [验证脚本](https://github.com/kense-labs/kense/blob/main/ecosystem/verify.py) 和 dmoka/skills 的 model-check-design 工具。
