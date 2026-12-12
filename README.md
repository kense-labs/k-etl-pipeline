# k-etl-pipeline

K 语言的批流管道库。**实验性实现** · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

连续批次的整数导入、去负值、断点和最后一批内容去重。每个批次不超过 128 行，最多保存 1024 行。

## 使用

```k
import etl_pipeline from "kense-labs/k-etl-pipeline@main";
```

[实际接口](etl_pipeline.k) · [端到端调用示例](tests/e2e.k) · [有限域验证与反例](verification/README.md)

```sh
k run tests/e2e.k
k run verification/model.k
```

验证域为批次编号、重放内容及非法行组合，检查失败时游标与已导入行保留。 [原始设计](DESIGN.md)、[接口提案](API.md)与[验收规划](ACCEPTANCE.md)用于追踪后续工作，未覆盖的能力不计为已实现。
