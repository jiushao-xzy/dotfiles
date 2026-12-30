# antigravity-cli-local

Google Antigravity CLI (`agy`) 的本地用户级安装/卸载脚本。

> 这是按用户目录安装的脚本，不是 pacman/PKGBUILD 包：官方 CLI 会自更新，因此安装在
> `~/.local/bin/agy`，不要装进 `/usr/bin`。

## 文件

- `install.sh`：官方安装脚本的本地副本，来源 <https://antigravity.google/cli/install.sh>
  - 下载最新版 `agy` 到 `~/.local/bin/agy`
  - 下载约 128 MiB，脚本会校验 SHA-512 并清理临时文件
  - 支持 `-d/--dir <path>` 指定安装目录
- `uninstall.sh`：清理脚本
  - 执行时先列出将删除的路径并询问确认，确认后清理 CLI 自身创建的 `~/.local/bin/agy`、`~/.cache/antigravity`、`~/.gemini/antigravity-cli`（登录态/设置/本地会话/历史等）
  - 保留 `~/.local/bin` 目录本身；不修改 `~/.zshrc`
  - **不会**动 `~/.gemini/antigravity`（Antigravity App 数据）和 `~/.gemini/config`（共享配置）

## 安装（可配置代理加速）

官方脚本内部使用 `curl`，会自动读取代理环境变量。以本机 HTTP 代理端口 `7890` 为例
（请换成你实际使用的端口）：

```sh
export http_proxy=http://127.0.0.1:7890
export https_proxy=http://127.0.0.1:7890
# SOCKS 代理可用：export all_proxy=socks5h://127.0.0.1:1080
# 注意：proxy 环境变量只影响当前 shell 及其子进程

bash ~/install_file/antigravity-cli-local/install.sh
```

装完后确认 PATH 中有 `~/.local/bin`：

```sh
command -v agy
agy --version
agy acp --help
```

若尚未加入 PATH：

```sh
echo 'export PATH="$HOME/.local/bin:$PATH"' >> ~/.zshrc
source ~/.zshrc
```

## 卸载

```sh
bash ~/install_file/antigravity-cli-local/uninstall.sh
```

如需保留登录态或会话，请在卸载前自行备份 `~/.gemini/antigravity-cli`。
删除本地 CLI 不会取消 Google AI Pro 订阅；如需撤销 Google 授权，请到 Google 账号安全设置中操作。
