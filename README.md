# k-test-assert

K 语言的带差异断言库。**实验性实现** · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

非致命断言收集器。检查文本和整型序列，首个不一致位置保留字段名与值。

## 使用

```k
import test_assert from "kense-labs/k-test-assert@main";
```

[实际接口](test_assert.k) · [端到端调用示例](tests/e2e.k) · [有限域验证与反例](verification/README.md)

```sh
k run tests/e2e.k
k run verification/model.k
```

验证域为两个长度为 3 的整数数组，元素为 0/1，穷举 64 对。 [原始设计](DESIGN.md)、[接口提案](API.md)与[验收规划](ACCEPTANCE.md)用于追踪后续工作，未覆盖的能力不计为已实现。
