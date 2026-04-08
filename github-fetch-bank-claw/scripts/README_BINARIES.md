# 加密扩展模块（core_*.so）说明

`scripts/` 下的 `daily_fetch.py`、`crawler.py`、`config_manager.py`、`analysis_dispatcher.py`、`progress_manager.py` 为 **wrapper**，运行时需在同目录加载对应的 `core_*.cpython-*.so` 模块。

若你当前环境中 **没有** 这些 `.so` 文件：

1. 从与你 **同一发行渠道** 的完整 skill 包中复制 `scripts/*.so` 到本目录；或  
2. 使用与 `github-fetch/product-opportunity-analysis` 等一致构建产物（Python 版本与 **Linux x86_64** ABI 需匹配）。

在 **Windows 本机** 若无法加载 Linux `.so`，请在 **WSL2 / Linux 容器** 中安装依赖并执行 `run_daily.sh` / `daily_fetch.py`。

本说明仅描述运行前置条件；**请勿向本仓库提交** 无权分发的二进制文件。
