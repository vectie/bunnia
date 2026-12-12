# vectie/bunnia

[English](README.md) | [Product Contract](docs/PRODUCT_CONTRACT.md)

Bunnia 是基于 MoonBit 的小程序 UI 框架，采用 Rabbita 风格的声明式写法，配合模块化平台适配器输出目标代码。

框架面向大型小程序，首要追求快渲染、好画质与可控的产物体积。从 Rabbita 或 Moontown 迁过来不必大改心智模型，但核心取舍始终偏向渲染性能与产物确定性。

智能体（Agent）交互在这里是一等能力。对话流、动作轨迹、流式状态、可审核的工具调用结果都直接内置在框架原语里，不用在业务代码里到处拼补丁。Agent 对人、Agent 对 Agent、交接（handoff）、审核（review）和广播（broadcast）等通信模式源自 Moontown 实践，但核心 API 保持中立，不带入具体业务术语。

复杂状态应用常需要风格化地图画布。图层、定位角色、状态浮层以及按预算控制的资源加载都已沉淀为通用模块。Bunnia 借鉴了 MoonSuite 的工程经验（稳定 ID、细粒度增量、显式加载与错误态、可审核高风险操作、产物链接、构建预算诊断），但克制体量，不做沉重的套件平台。

首个落地目标是微信小程序。底层节点树本身与平台解耦，后续接入 Alipay 或 TikTok 适配器时，业务视图可以复用。Moontown 与 Wenyu 只作参考样例和压测对象，产品逻辑与核心 API 严格隔离。

延伸阅读：

- [docs/PRODUCT_CONTRACT.md](docs/PRODUCT_CONTRACT.md)：产品契约、职责边界、当前能力矩阵。
- [docs/ROADMAP.md](docs/ROADMAP.md)：分阶段路线图。
- [docs/MOONTOWN_MINIAPP_PLAN.md](docs/MOONTOWN_MINIAPP_PLAN.md)：Moontown 产品与后端 dogfood 方案（登录、建筑归属、发布、搜索、书籍、Agent 交互）。
- [docs/MOONTOWN_REALM_MIGRATION_PLAN.md](docs/MOONTOWN_REALM_MIGRATION_PLAN.md)：围绕 Realm 现有瓦片地图补齐成熟小程序功能的迁移计划。

## 包结构

- `core`：平台无关节点树、事件模型、适配器接口、渲染规划器、通用画布状态徽章与浮层（`loading` / `stale` / `error` / `retry` / `cancelled` / `degraded`）。
- `program`：纯函数式 `Program[Model, Msg]` 更新与视图边界，产出待执行副作用及补丁计划。
- `agent`：轻量级消息、审核、产物链接、运行状态、通信线程与轨迹原语。
- `scene`：静态风格化地图模型，含图层、可选区域、标记点、资源清单、点击热区、线程链接计划、有界更新。
- `effects`：带类型的前端副作用描述、平台能力规划、快照增量（snapshot-delta）规划、取消重试辅助函数、后端契约路径。
- `adapters/wechat`：微信小程序代码生成器。
- `adapters/miniapp`：面向 Alipay、TikTok 的通用小程序代码生成器。
- `tooling`：构建画像（build-profile）诊断，汇总渲染、WeChat 产物、补丁、后端、快照增量、Agent 增量、资源、场景等预算信号。
- `examples/agent_map`：精简下游样例，演示 Agent UI、审核控件、增量补丁、静态地图画布。
- `examples/wenyu_overview`：贴近真实产品的验证切片，Wenyu 投影与视图代码全部留在核心之外。
- `examples/moontown_miniapp`：Moontown 小程序垂直切片，含全屏地图、建筑搜索放置、Agent 对话、本地 Mock 后端契约，以及独立于核心的建筑和 Agent 创建控件。
- 根包：面向应用开发者的 `@bunnia` 门面。

## 生成示例

先看 CLI 命令列表，不写盘：

```bash
moon run cmd/main -- help
```

输入未识别的位置参数时，CLI 会在写盘前直接报错退出，避免拼错命令留下旧产物。

运行默认示例：

```bash
moon run cmd/main
```

产物写入 `_build/bunnia/wechat/agent_map`。默认样例自带初始页面数据，以及审核按钮、地图区域、地图标记的事件补丁分发逻辑。终端会打印渲染、文件体积、初始数据、事件补丁字节数与操作数、Agent 增量及构建画像预算摘要。需要改输出路径时加 `--out`：

```bash
moon run cmd/main -- --out /tmp/bunnia-agent-map
```

Moontown 小程序切片走同一条构建链路：

```bash
moon run cmd/main -- build --target wechat --example moontown_miniapp --strict --budget large --render-budget large
moon run cmd/main -- inspect --target wechat --example moontown_miniapp --budget large --render-budget large
sh scripts/validate_moontown_ordinary_copy.sh
```

在 WeChat DevTools 里联调后端时，可在本地起 Moontown 示例后端：

```bash
node examples/moontown_miniapp/backend/local_backend.mjs --reset-state
node examples/moontown_miniapp/backend/local_backend.mjs --smoke
```

也可以传显式构建参数：

```bash
moon run cmd/main -- build --target wechat --strict
```

加上 `--strict` 后，只要渲染、产物文件、补丁、副作用、构建画像或巡检门禁报出诊断项，命令就会返回非零退出码。用 `--budget tight` 收紧体积门禁，用 `--budget tiny` 可在测试中确认 CI 能拦住体积膨胀与路由压力回归：

```bash
moon run cmd/main -- build --target wechat --strict --budget tight
```

渲染规划器默认跟随同一预算档位。传入 `--render-budget tiny` 可以只触发渲染预算告警，不压低产物字节上限。代码里可以调用 `@bunnia.render_budget_for_profile(...)`、`@bunnia.wechat_build_budget_for_profile(...)`、`@bunnia.inspection_budget_for_profile(...)` 和 `@bunnia.build_profile_budget_for_profile(...)`，在 CLI 之外复用同一套门禁规则（路由诊断、重复列表身份键、未决审核、工具结果确认、场景资源可部署性）。

## 监听、快照与巡检

本地迭代可开监听模式：

```bash
moon run cmd/main -- watch --target wechat --example agent_map --strict
```

加上 `--once` 后只跑一轮生成就退出，适合放进 CI 或冒烟脚本，不留常驻进程。

CI 审查生成器改动时，不必输出完整小程序目录，直接打一份紧凑快照即可：

```bash
moon run cmd/main -- snapshot --target wechat --example agent_map --strict
```

快照包含所选 `--budget` / `--render-budget` 档位、严格构建的诊断明细、按路由归属的清单计数与诊断。看 CI diff 就能直接定位出问题的页面，还能看到画像门禁摘要、巡检门禁摘要、最高风险路由、逐路由巡检行、路由级场景资源引用、预估场景字节数、逐文件体积和校验和。

只想在不写盘的情况下摸底路由和文件压力，运行 `inspect`：

```bash
moon run cmd/main -- inspect --target wechat --example agent_map --budget tight --render-budget tight
```

`inspect` 打印与构建一致的摘要，并附带项目巡检总览、最高风险路由、最大场景压力、逐页 `route=...` 清单行、路由级 `scene_asset=...` 行、逐产物 `file=...` 行。打开 WeChat DevTools 之前，先扫一眼首屏字节数、更新载荷、更新操作扇出和校验和，心里就有底。

## 平台能力限制与跨端构建

查看各目标平台的组件映射与能力上限：

```bash
moon run cmd/main -- limits --target wechat
```

输出内容涵盖组件映射、点击事件名、生命周期名、请求 API、Canvas / 云能力 / 流式支持，以及生成器状态。WeChat 与通用 Alipay / TikTok 生成器都是 `available`，未知目标 ID 为 `unknown`。`ci-plan` 与构建命令共用这套目标校验，非法目标在落盘前就会被挡住。

Alipay 和 TikTok 已支持通过 `build` 生成通用小程序工程，产出确定性的 `bunnia.manifest.json` 路由文件清单，也接入了具名预算门禁、无写盘 `inspect`、`snapshot`、`watch` 以及发布就绪（release-readiness）报告。严格模式下，发布就绪告警会直接阻断构建：

```bash
moon run cmd/main -- build --target alipay --example agent_map --strict
moon run cmd/main -- build --target tiktok --example agent_map --strict
```

## 本地与 CI 工作流

打印紧凑验证样例的标准工作流：

```bash
moon run cmd/main -- ci-plan
moon run cmd/main -- ci-plan --script
sh scripts/scaffold_smoke.sh
sh scripts/ci.sh
```

跑 Moontown 路由时切到大型应用预算通道：

```bash
moon run cmd/main -- ci-plan --example moontown_miniapp --budget large --render-budget large
```

`.github/workflows/ci.yml` 经由 `scripts/ci.sh` 生成并执行同一套计划，本地与云端跑的是完全相同的命令清单。想在每次 commit 前自动过一遍门禁，执行一次 `git config core.hooksPath .githooks` 即可。

`ci-plan` 默认采用 `tight` 预算，串起 `check`、`test`、`info`、`fmt`、框架边界检查、平台限制、路由巡检、严格构建、单次 `watch`、快照、脚手架冒烟。公开 API `@bunnia.ci_plan()` 保持产品中立，根 CLI 额外挂上了 Wenyu 验证切片当压测样例。传 `--script` 可导出确定性的 `sh` 脚本，参数不合法时直接报错退出。

## 多页面工程、清单与运行时架构

WeChat 适配器经由 `@bunnia.wechat_project_page(...)` 和 `@bunnia.generate_wechat_project_from_pages(...)` 组装多页面工程。构建报告列出页面数、文件体积、初始数据字节、事件补丁字节、事件补丁操作数，以及路由级首屏与更新载荷预算。

产物里的 `bunnia.manifest.json` 是确定性清单，记下每个页面的节点数、事件数、运行时数据字节、补丁字节、更新操作数、文件大小、路由级诊断，以及从 `data-asset-*` 属性提取的场景资源引用和体积。共享的 `bunnia.runtime.js`、`app.wxss` 与路由局部的 `*.data.js` 分离存放，页面文件只留路由结构和薄胶水代码。

事件补丁表只收录当前路由已渲染事件可达的消息，孤立处理器（orphan handlers）不进载荷，直接记为诊断告警。带后端契约的工程会额外生成 `bunnia.backend.js`，作为基于契约的 `wx.request` 适配器：基础 URL 放在页面数据里，绝不写出应用密钥，每个页面也只带自己用得到的端点 ID。

## 大型列表、Agent 轨迹与流式增量

长列表和高频刷新界面建议使用 `@bunnia.windowed_list(...)`，传入可见行和完整 `total_count`。渲染计划与清单会同时记下可见数和总数，对未窗口化的长列表（`unwindowed-list-children-over-budget`）、缺键节点（`unkeyed_list_children`）、重复键（`duplicate_list_keys`）发出诊断。

长 Agent 通信记录先经 `@bunnia.plan_communications(...)` 或 `@bunnia.plan_filtered_communications(...)` 规划，再交由 `@bunnia.windowed_message_feed(...)` 和 `@bunnia.windowed_communication_trace(...)` 渲染，守住首屏体量。工具调用结果由 `@bunnia.tool_result_card(...)`、`@bunnia.tool_result_card_view(...)`、`@bunnia.windowed_tool_result_card_list(...)` 表达为强类型 UI 状态，并用 `@bunnia.plan_tool_result_cards(...)` 汇报进构建画像。流式输出中，已完成分片用 `@bunnia.append_stream_chunk_delta(...)` 追加，传输中的分片用 `@bunnia.set_stream_chunk_delta(...)` 原地刷新，重复追加的分片会被 Agent 增量计划揪出来。

## 风格化地图场景与资源策略

地图页面用 `@bunnia.static_scene_view_with_viewport(...)` 和 `@bunnia.plan_scene_render_viewport(...)` 控制首屏开销。视口化视图保留完整世界尺寸元数据，只渲染视口大小画布及局部坐标，不让整张大地图撑爆布局。需要平移缩放时，接上 `@bunnia.scene_camera(...)` 与 `@bunnia.static_scene_view_with_camera(...)`，相机坐标自动钳位在场景边界内，靠小补丁驱动更新。

地图上挂 Agent 通信徽章时，调用 `@bunnia.scene_marker_thread_link(...)`、`@bunnia.scene_region_thread_link(...)` 或 `@bunnia.scene_thread_link(...)`，搭配 `@bunnia.plan_scene_threads(...)`。框架自动按标记或区域中心算锚点，并查出孤立链接和缺失的打开动作。

视觉质量与资源治理 API：

- `@bunnia.plan_scene_surface_for_platform(...)`：在构建画像中记录静态、Canvas 或轻量模式，以及降级回退路径。
- `@bunnia.plan_scene_visual_quality(...)` / `@bunnia.plan_scene_visual_quality_viewport(...)`：核对画布尺寸、标记状态、点击热区（`data-hit-width` / `data-hit-height`）、资源引用、降级状态。
- `@bunnia.plan_scene_assets_with_budget(...)` / `@bunnia.plan_scene_assets_with_budget_and_policy(...)`：包体积紧张时标出可延迟加载或迁往远端的资源，校验远端域名白名单和 HTTPS 策略。

### WeChat 分包与体积策略

WeChat 发布档位设 **2 MiB 为主包硬上限**，**1.5 MiB 为推荐运行上限**。超过 1.5 MiB 会给出 `split-recommended` 提示，留出迭代缓冲。超过 2 MiB 在严格预算下直接失败。体积统计按拷贝资源的实际落盘字节算，不算 `copy-file:` 标记文本长度。

MoonSuite 部署打包建议：

- 主包尽量压在 1.5 MiB 以内。
- 单个分包不超过 2 MiB，全部分包总计不超过 30 MiB。
- 主包只留启动路由和首屏必需资源。
- 非 TabBar 页面、大型可选组件迁入分包。
- 图片、音视频资源放到获批的 CDN 或对象存储，首屏备一份紧凑的本地兜底图。
- 第三方库按实际用到的函数或模块按需引入，别整包打进来。

远端资源须配齐域名白名单、版权元数据和失败兜底态。分包是架构发布步骤，不是用来藏臃肿启动代码的遮羞布。

## 画布状态与快照增量

`@bunnia.surface_status_badge(...)` 和 `@bunnia.surface_status_overlay(...)` 能在不替换底层列表、仪表盘或地图模型的前提下，清晰呈现 `loading`、`stale`、`error`、`retry`、`cancelled`、`degraded` 状态。

后端刷新数据时，用 `@bunnia.plan_snapshot_deltas(...)` 转换分区更新、追加条目、删除操作为有界补丁。冷启动仍允许整页快照替换，但规划器会显式标出并上报构建画像，防止大型小程序误触整页重刷。WeChat 报告、清单、巡检、快照都会分开记 `setData` 操作次数和更新字节数，就算 JSON 很短，零散 key 太多照样会被标成性能风险。

## 初始化独立脚手架与 Wenyu 样例

生成独立起步工程：

```bash
moon run cmd/main -- init --name my_miniapp --module local/my_miniapp --out /tmp/my-miniapp
```

脚手架按职责拆好文件（应用视图、Agent 消息流、场景模型、有界更新、预算检查、后端契约、巡检画像门禁、发布就绪、WeChat 生成），内置支持 `--strict`、`inspect`、`snapshot`、`limits`、`ci-plan` 的本地 `cmd/main`，顺带写出指向当前本地 Bunnia 检出路径的 `moon.work`，方便发包前本地联调。

生成 Wenyu 验证切片：

```bash
moon run cmd/main -- --example wenyu_overview
```

## API 速览示例

### 跨平台降级生成（Alipay / TikTok）

```moonbit
test {
  let root = @bunnia.page([@bunnia.button("Open", "open-detail")])
  let alipay = @bunnia.generate_alipay_project(name="Adapter", root~)
  let tiktok = @bunnia.generate_tiktok_project(name="Adapter", root~)
  assert_true(alipay.files[2].path.has_suffix(".axml"))
  assert_true(tiktok.files[2].path.has_suffix(".ttml"))
  assert_eq(alipay.page.plan.node_count, tiktok.page.plan.node_count)
}
```

### 查询平台能力边界

```moonbit
test {
  let limits = @bunnia.platform_limits(target="wechat")
  assert_eq(limits.generator_status_id, "available")
  assert_eq(limits.generator_available, true)
  assert_eq(limits.event_mappings[0].platform_event, "bindtap")
  assert_eq(limits.request_mappings[0].platform_api, "wx.request")
  assert_true(limits.summary.contains("components=9"))
  let alipay = @bunnia.platform_limits(target="alipay")
  assert_eq(alipay.generator_status_id, "available")
  assert_eq(alipay.event_mappings[0].platform_event, "onTap")
  assert_eq(alipay.request_mappings[0].platform_api, "my.request")
}
```

### Program 状态更新与页面生成

```moonbit
test {
  let app = @bunnia.program(
    id="counter",
    model=0,
    view=fn(count) {
      @bunnia.page([
        @bunnia.text("Count \{count}"),
        @bunnia.button("Increment", "inc"),
      ])
    },
    update=fn(count, msg) {
      if msg == "inc" {
        @bunnia.step(model=count + 1)
      } else {
        @bunnia.step(model=count)
      }
    },
  )
  let next = @bunnia.apply(app, "inc")
  let output = @bunnia.generate_wechat_page(
    "Counter",
    @bunnia.current_view(next),
  )
  assert_true(output.wxml.contains("Count 1"))
}
```

### Agent 通信轨迹与页面输出

```moonbit
test {
  let trace = @bunnia.communication_trace([
    @bunnia.handoff(
      id="handoff-1",
      thread_id="thread-a",
      from_actor_id="agent-a",
      to_actor_id="operator",
      text="Please review this result.",
      open_message="open-review",
    ),
  ])
  let output = @bunnia.generate_wechat_page("Trace", @bunnia.page([trace]))
  assert_true(output.wxml.contains("bunnia-communication-handoff"))
  assert_true(output.wxml.contains("open-review"))
}
```

更多完整可运行的 doctest 见英文主文档 [README.mbt.md](README.mbt.md)。
