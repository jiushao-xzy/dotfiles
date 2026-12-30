## Python 环境

本项目/本机使用位于 Miniconda `dsh` 环境下的 Python。

- **Python 解释器绝对路径**：`$HOME/miniconda3/envs/dsh/bin/python`（该路径依赖 shell 展开；在非 shell 执行场景请先解析为实际绝对路径）
- **强制规则**：所有 Python 相关命令都必须使用上述完整路径，**禁止**直接使用 `python` 或 `python3`。
- **Pip 规则**：所有 pip 操作也必须通过完整路径调用，例如：`$HOME/miniconda3/envs/dsh/bin/python -m pip install <package>`。

## dsh 环境

本机用 nvm 管理 Node.js，环境隔离约定（与 Miniconda 只用 `dsh` 环境同理）：

- **nvm 别名 `dsh`（→ v26.15.1）专供 dsh 使用**：dsh 及所有 dsh 插件的安装、更新、运行都只使用该别名对应的环境。
- **版本目录 `~/.nvm/versions/node/v26.15.1/` 视为 dsh 专属**（约定隔离）：未来 Node/LTS 更新只安装新版本目录，不原地覆盖；旧版本目录在确认迁移完成后可 uninstall。日常或其他项目不要使用 v26.15.1，改用 system/default 或新装版本。
- **nvm `default` 别名保持指向 system（本机默认 Node.js 环境）**，不要修改它；`default` 供本机日常 shell 使用，与 dsh 无关。nvm 隐式/动态别名（`stable`、`lts/*`）由 nvm 自行管理，不作为 dsh 的版本约定，重指向不影响 dsh。
- **dsh 相关操作不得触碰 `dsh` 别名以外的任何环境**：不动 system Node.js、不动其他 nvm 版本、不装全局包到别的版本目录。
- **强制规则**：运行任何 npm / pnpm / dsh 相关命令前必须先 `nvm use dsh`（在 nvm 初始化后的 shell 中执行），并确认 `which node` 指向 `$NVM_DIR/versions/node/v26.15.1/bin/node`。
