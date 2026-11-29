# Cherry Studio OpenAI 速度档位

为 Cherry Studio 2.2.2 和 2.2.3 增加 **Standard / Fast / Ultrafast** 选择。补丁针对直连 OpenAI 的 GPT-6.2 Sol 与 Responses 端点。速度选择按「会话 + 模型」保存，互相独立。工作页可以从模型旁切换档位。对话消息头在上游有返回值时可显示实际档位。

订阅权限与端点决定实际可用档位。选择某个档位会向提供方发送该请求。以提供方返回的档位为准。

## Cherry Studio 2.2.5（macOS）

2.2.5 的三档速度已随 Orchestrator 补丁发布。安装后，单模型也能切换档位。下载页面提供可直接运行的安装包，速度相关的界面和请求处理代码可分别复用。

- [下载 2.2.5 安装包](https://github.com/ljhx33/cherry-studio-orchestrator-patch/releases/latest)
- v0.3.3 对应的源码：[档位界面](https://github.com/ljhx33/cherry-studio-orchestrator-patch/blob/v0.3.3/speed_ui.py) 和 [请求处理](https://github.com/ljhx33/cherry-studio-orchestrator-patch/blob/v0.3.3/speed_backend.py)

## 为 2.2.2 和 2.2.3 应用源码补丁

以 2.2.3 为例。2.2.2 请把下面的标签改为 `v2.2.2`。

```sh
git clone --depth 1 --branch v2.2.3 https://github.com/CherryHQ/cherry-studio.git cherry-studio
./apply-patch.sh check ./cherry-studio
./apply-patch.sh apply ./cherry-studio
```

脚本须从本补丁仓库运行，`./cherry-studio` 可以换成官方源码检出的绝对路径。`check` 只检查。`apply` 修改源码工作树。两个命令都会核对版本和补丁适用性。

接下来进入补丁后的 Cherry Studio 源码目录，按该标签的开发文档安装依赖并构建。在 macOS 上可运行 `pnpm build:mac`。构建产物在 `dist/`，安装前先完全退出旧应用，并保留旧应用备份。官方升级后需要为目标版本验证补丁。此仓库提供源码补丁，可单独使用。与其他补丁合用时，补丁兼容性以及最终构建需要分别检查。

- Cherry Studio [v2.2.2](https://github.com/CherryHQ/cherry-studio/releases/tag/v2.2.2)
- Cherry Studio [v2.2.3](https://github.com/CherryHQ/cherry-studio/releases/tag/v2.2.3)

## 许可

源码补丁沿用 Cherry Studio Community Edition 的 GNU Affero General Public License v3.0。版权和许可依据见 [LICENSE](LICENSE) 与 [Cherry Studio 上游仓库](https://github.com/CherryHQ/cherry-studio)。
