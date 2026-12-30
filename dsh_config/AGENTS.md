# dsh_config

本目录保存个人 DSH / dsh-tui 配置的**参考副本**，不是可部署配置。

## 约定

- 仅作查阅与备份参考；不同机器的配置并不互通，不自动部署，也不保证可直接恢复。
- **不要修改仓库根目录的 `config_load.sh`，不要把本目录加入其中；也不要把这里的文件软链接到 `$HOME`。**
- 不要为同步编写脚本或自动化程序；需要更新时手动复制对应文件即可。
- 目录对应关系：
  - `dsh/` 对应 `~/.dsh/`
  - `dsh-tui/` 对应 `~/.dsh-tui/`
- 只保存个人设置；**严禁放入密钥和运行状态**：
  - 不复制 `~/.dsh/.credentials.yaml`、`dsh-auth/`、`llm-deepseek/`、`sessions/`、`storages/`、`cache/`、`attachments/`、`node_modules/`、`cordis.yml`、`.plugin-manager/`、`.anonymous-user-id`。
  - 不复制 `~/.dsh-tui/` 的 `history.jsonl`、`agent-view-sessions.json`、`session-index.json`、`session-lists/`、`last-used.json`、`last-run.json`、`session-mounts.json`、`model-recents.json`、`usage.json`、`resume.txt`、`inject/`、`effect-ledger.jsonl`、`restart.log`、`crash.log`、`compile-cache/` 等运行态。
  - `cordis.patch.yml` 里的 `apiKeyEnv` 只是环境变量名，真实 API key / OAuth token 不写入本目录。
- 当前收录的文件即个人设置白名单：`dsh/` 下的 `AGENTS.md` 和 `dsh-tui` / `web` 两个 profile 的配置与依赖清单，以及 `dsh-tui/` 下的权限、模型、推理强度、内核、语言、`settings.json` 偏好。
- 部分文件含本机特有信息（例如 `settings.json` 中的旧导入路径、`AGENTS.md` 中的环境版本约定），换机器时仅供参考，按实际环境调整。
