# k-ecosystem-catalog

K1981 · 库目录模型 · **v0.1.1** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

K 生态库目录注册表加载器，校验正整数库 ID 与状态码并严禁同名/同 ID 重复登记覆盖已有条目。

## 架构与安装

根门面 [`ecosystem_catalog.k`](ecosystem_catalog.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import ecosystem_catalog;`：

```sh
k add kense-labs/k-ecosystem-catalog --version "^0.1.1"
k lock
k audit
```

## 本地验证与版本演进

[实现](ecosystem_catalog.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：不重复/重复库 ID、非法状态与活跃数统计共 16 组目录加载验证。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
