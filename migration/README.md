# 历史移植工具

这里保存 1.16.5 → 1.21.1 转换时使用的 19 个 Python 文件。只归档代码，不含旧世界、玩家、服务端、JAR 或本机 Python 环境。历史文档中以 tools/ 开头的旧脚本路径在这里对应 migration/tools/。

当前发布工具只导入 references.nbt 读取 level.dat，不运行旧版生成器。日常修改使用上一级的 world/ 和 resourcepack/，发布见 [README](../README.md)。

旧版工具以 migration/ 为相对根，读取其下的旧 datapacks、resources、region 和 .migration 等历史输入。新仓库不包含这些资料，不能用它们重建新版开发树。确需追溯时，在隔离的临时工作区中组合原始备份、当时的工具和同版本依赖，按 [历史计划](../docs/MIGRATION.md) 复核。不要在此目录导入旧地图或将旧脚本输出覆盖到 world/。
