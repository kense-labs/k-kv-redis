# 有限域契约验证

- 实现提交 `23b86ddfc4fc4faf7a876314915af8b3d3c1cadc`，工具 `k v0.2.2-1-gad64ed9-dirty (runtime 2f7840622c2e)`
- [端到端程序](../tests/e2e.k) 通过。验证范围为独立 RESP2 连接的 GET，区分缺失、空值与协议错误，读取受预算限制。未实现批处理和持久化。
- [独立判据及枚举](model.k) 生成 128 个观察值，期望为真的有 36 个，为假的有 92 个。
- 输入边界为长度与预算各 0 至 7，以及截断结尾。
- 契约文件 SHA-256 为 `e5afb7a35417f0613aa1bdbfb80a960d7c8f54089b3febc2a2e40bd9408601b7`。

## 结果

```text
states: 255 generated, 128 distinct, 0 left on queue, depth 2
actions (times enabled): Done=127 Evaluate=127
VERDICT: PASS
states: 257 generated, 129 distinct, 0 left on queue, depth 2
actions (times enabled): Done=128 Evaluate=128
VERDICT: PASS
```

TLC 穷举前 N−1 和全部 N 个观察值。每个编号由 K 测试程序的循环确定。每行包含编号、独立预期、实际判定与后置条件。模型校验判定相符且后置条件成立。检查对象是实际 K 代码在有限域内的结果表，不覆盖未枚举输入、真实并发交错、编译器正确性或外部服务行为。

## 反例

在临时副本把 `    let n, valid = parse_int(size); if !valid || n < 0 || n > limit { return -1; }` 改为 `    let n, valid = parse_int(size); if !valid || n < 0 || n >= limit { return -1; }` 后，第 0 号观察值出现反例。预期 1，实际 0，后置条件 1。模型中反转 Observed 判断也触发 ContractHolds 违规。原始源码未被更改。

## 复核

运行 `k run tests/e2e.k` 和 `k run verification/model.k`。正式复核使用 kense 主仓库的 [验证脚本](https://github.com/kense-labs/kense/blob/main/ecosystem/verify.py) 和 dmoka/skills 的 model-check-design 工具。
