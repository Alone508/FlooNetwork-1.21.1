# FlooNetwork · Minecraft Java 1.21.1

The Floo Network 原地图的 Java 1.21.1 移植工作区，支持单人和原地图的四个玩家槽位。当前交付为 **RC2 本地发布候选**。尚缺无跳关通关、多人长测及性能签收。未公开发布。

## 游玩与测试

1. 使用 Java 版 1.21.1。独立服务端使用 Java 21。已有本地包时直接解压 `dist/rc2/FlooNetwork-1.21.1-rc2.zip`，从 Git 获取源码后请先按下文构建。
2. 单人将解压后含有 level.dat 的文件夹放入独立实例的 saves。接受内置资源包，确认主菜单、文字和自定义物品正常。不要直接打开开发母本 world/。
3. 多人将整个解压目录复制给独立服务端，level-name 与文件夹名一致。开启 enable-command-block=true。保留出生区加载、原有出生点和 vanilla、file/hp 顺序。服务端需另外分发同版 resources.zip，配置可访问的资源包地址及对应 SHA-1，或由测试者本地启用同版资源。不要沿用旧版资源包的校验值。
4. 建议先用原版客户端、16:9、英文和固定 GUI 缩放建立对照，记录 FOV、惯用手和显存。窄屏、中英文及不同缩放需另测。不要在已升级存档上运行旧版游戏。

## 开发与构建

| 目录 | 用途 |
|---|---|
| [world](world/) | 原生 1.21.1 干净世界。包含 level.dat、三个维度数据、区域、实体、结构、计分板和地图数据 |
| [world/datapacks/hp](world/datapacks/hp/) | 唯一运行时数据包。函数在 data/hp/function，进度在 data/hp/advancement |
| [resourcepack](resourcepack/) | 格式 34 的可编辑资源包，包含模型、字体、贴图、声音和原始署名 |
| [tools](tools/) | 日常发布脚本，Python 3.11+，仅需标准库 |
| [migration](migration/) | 原转换代码归档，无旧存档。保留供查阅及读取 NBT |
| [acceptance](acceptance/) | 任务与性能记录，已有人工结果不得覆盖 |
| [addons](addons/README.md) | 可选附加资源包、封面及搭配说明 |
| [docs](docs/) | 迁移计划、各阶段证据和已知限制 |

在工作区根目录运行以下命令。新克隆第一次可用 rc2，已有 dist/rc2 时须换用未占用的标签。

```powershell
python -B tools/release.py rc2
```

脚本检查存档版本、角色数据、包顺序、格式、JSON 和 tick 入口。根据 resourcepack/ 生成 world/resources.zip，再将世界打包到 dist/标签/，读回逐项校验，并生成 files.sha256 和 SHA256SUMS。相同标签不会覆盖。发布时只交付世界 ZIP 和校验信息。开发仓库保留解包资源，不提交重复 ZIP、运行日志和玩家记录。

修改函数直接编辑新版数据包，修改资源直接编辑 resourcepack/。涉及区块时先在副本验证，只回收审核过的变化。构建脚本不会启动游戏或保证运行时逻辑正确。不要将日常世界进度覆盖回源码。

## 验收与恢复

见 [阶段 11](docs/STAGE11.md)、[性能方案](docs/STAGE10.md)、[审计与任务索引](docs/STAGE8.md) 和 [暂缓事项](docs/STAGE7-DEFERRED.md)。有求必应屋 ror10 模板仍是空文件，等待同版完好来源。原版缺失引用与特殊任务仍按暂缓清单处理。

更新前关服并整体备份存档和配置。出现主线软锁、串号、数据损失或核心 UI 失效时，保留失败现场，整体恢复上一次匹配备份。请勿混用 region、entities、scoreboard.dat 和不同版本的数据包。

## 署名与分发

原作者为 The Floo Network。保留[原作者说明](world/datapacks/hp/notes/woddop%20command%20interested%20peeps.txt)及[资源署名](resourcepack/credits/)。本项目不代表官方版本。公开仓库或向外分发前，请核实原地图与第三方资源的授权范围。
