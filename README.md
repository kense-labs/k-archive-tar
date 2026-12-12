# k-archive-tar

K0281 · 磁带归档 · **实验性实现** · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

USTAR 目录索引、前缀和普通文件，校验头、预算、重复路径、对齐与结束块。拒绝链接。

## 使用与验证

在消费项目运行 `k add kense-labs/k-archive-tar` 和 `k lock`，然后在源码中使用 `import archive_tar;`。

[实现](archive_tar.k) · [端到端示例](tests/e2e.k) · [验证记录与反例](verification/README.md)

~~~sh
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
~~~

Python 标准库生成的固定归档样本，0 至 23 字节预算和末字节截断。未验证写出。 增加 72 项目录检查，边界 119、120。

[设计](DESIGN.md)、[接口草案](API.md)和[验收规划](ACCEPTANCE.md)保留立项时的约定。已验证边界以当前证据为准。
