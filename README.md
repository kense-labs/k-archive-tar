# k-archive-tar

K 语言的磁带归档库。**实验性实现** · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

USTAR 普通文件，校验头部、路径、预算和 512 字节填充。未支持前缀扩展和链接。

## 使用

```k
import archive_tar from "kense-labs/k-archive-tar@main";
```

[实际接口](archive_tar.k) · [端到端调用示例](tests/e2e.k) · [有限域验证与反例](verification/README.md)

```sh
k run tests/e2e.k
k run verification/model.k
```

验证域为Python 标准库生成的固定归档样本，0 至 23 字节预算和末字节截断。未验证写出。 [原始设计](DESIGN.md)、[接口提案](API.md)与[验收规划](ACCEPTANCE.md)用于追踪后续工作，未覆盖的能力不计为已实现。
