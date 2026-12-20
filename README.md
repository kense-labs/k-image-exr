# k-image-exr

K1412 · 高动态范围图像 · **v0.1.0** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

纯 K OpenEXR 魔数、版本标志、dataWindow 包围盒与通道像素类型(HALF/FLOAT/UINT)解析器，计算扫描线字节占用。

## 架构与安装

根门面 [`image_exr.k`](image_exr.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import image_exr;`：

```sh
k add kense-labs/k-image-exr --version "^0.1.0"
k lock
k audit
```

## 本地验证与版本演进

[实现](image_exr.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：魔数、dataWindow 边界、压缩算法枚举(0..8)与通道格式共 32 组 EXR 验证。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
