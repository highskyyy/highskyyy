# highskyyy — SRW4 SFC 战斗跳过补丁工程

面向 SFC《第4次スーパーロボット大戦》的社区 ROM 补丁骨架：**不包含任何 ROM 镜像**。

正式实现方案（交互、里程碑、资料索引）见 Project 文档：  
`docs/srw4-battle-skip-plan.md`（父 Project store）。

## 仓库内容

| 路径 | 说明 |
|------|------|
| `patches/asar/` | Asar 汇编入口与 hook 占位（待 ROM 标定后填写地址） |
| `scripts/` | CRC 检查、组装、BPS 生成脚本（需本机自备工具与 dump） |
| `docs/` | 仓库内简短索引 |

## 快速开始（本地）

1. 将合法 dump 放到 `roms/`（已被 gitignore）。
2. 确认 CRC：`scripts/check_crc.sh roms/your.sfc`（目标默认 v1.1 = `63883E1E`）。
3. 安装 [Asar](https://github.com/RPGHacker/asar) 与 flips/beat。
4. 标定 hook 后编辑 `patches/asar/`，再运行 `scripts/build.sh`。

## 法律

请仅使用自己合法取得的卡带 dump。本仓库与任何 PR **禁止**上传 ROM。
