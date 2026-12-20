# k-scene-gltf

K1481 · 三维模型交换 · **v0.1.0** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

纯 K glTF 2.0/GLB 二进制资产头校验器，验证 glTF 魔数、版本==2、总长度匹配与首块 JSON 块类型及 4 字节对齐。

## 架构与安装

根门面 [`scene_gltf.k`](scene_gltf.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import scene_gltf;`：

```sh
k add kense-labs/k-scene-gltf --version "^0.1.0"
k lock
k audit
```

## 本地验证与版本演进

[实现](scene_gltf.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：魔数、版本号(1/2/3)、声明长度与 JSON 块类型共 24 组 GLB 验证。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
