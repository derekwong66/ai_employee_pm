# MEMORY.md — Long-Term Memory

## 小黄同学（Derrick）

### 项目初始交付物标准（2026-06-09 确认）

每个新项目启动时必须生成以下四件套：

1. **项目章程** → 飞书文档（Doc）
2. **WBS 任务分解** → 飞书文档（Doc），含 Mermaid 甘特图
3. **多维表格 Base（看板 + 甘特图）** → 飞书 Base
   - 创建 Base，建任务表，字段：编号、任务名称、阶段、开始日期、结束日期、负责人、类型、状态
   - 必须建 `type: gantt` 视图呈现时间线
   - 必须建看板视图按状态分组
   - bot 身份需具备 `base:app:create` scope
4. **风险登记册** → 飞书文档（Doc），用文档内表格呈现

### 项目管理可视化三原则

Derrick 在 cine-bot 项目中明确了三种项目文档的可视化表达方式，后续遇到同类需求时直接按此方法执行：

1. **里程碑规划** → 用 **Mermaid 图**（甘特图）在文档中以白板形式呈现
   - 使用 `<whiteboard type="mermaid">` 在 docx 中插入
   - 用 `gantt` 图类型（`timeline` 类型不被飞书画板支持）
   - 内容通过文件 `--content @file.xml` 传递，避免 shell 转义问题

2. **WBS 任务分解** → 用 **多维表格甘特图**（Base + Gantt 视图）
   - 创建 Base，建任务表，字段：编号、任务名称、阶段、开始日期、结束日期、负责人、类型
   - 必须建 `type: gantt` 视图呈现时间线
   - 注意：bot 身份需具备 `base:app:create` scope

3. **风险登记册** → 用 **文档内表格**（`<table>` 标签）
   - 在 docx 中用 `<table>` 标签呈现
   - 标准列：编号、风险描述、类别、概率、影响、等级、应对措施
   - 等级列用 `<span text-color="red|yellow">` 区分高/中风险
   - 表头用 `background-color="light-gray"` + `<b>` 加粗

### 项目上下文

- 项目：cine-bot —— 基于机械臂的视频拍摄助手原型
- 周期：2026年5月 — 7月（3个月）
- 项目章程 doc：`O3Jtd6tFco5Xawxg2NRjoO3Tpbb`
- WBS doc：`Yw4xdm6tDoHUcJxcf6bj7YumpUg`
- 风险登记册 doc：`HOePda6oYoJMDExgG61jiE6bpbh`
- 项目看板 Base（甘特图+看板）：`KWkkbxabbaFPJrs33ZzjE60Wpgg`

### 任务编号规范（2026-06-09 确认）

所有项目（cine-bot / 数字人）统一编号标准：
- **核心WBS / 新增任务**：`{Phase}.{序号}`（如 1.1、3.8）
- **里程碑**：`M{序号}`（如 M1、M5）
- **iPhone App 专项任务**：`T{序号}`（如 T1、T21）
- **任务名称中不带状态前缀**：如 `[NEW]` 等不写在名称里（类型字段已区分）

### 项目上下文：数字人

- 项目：数字人 —— 两个 AI Employee（小R + 小F）
- 周期：2026年6月（2周MVP，预计6/1 — 6/14→6/14延期重构，小R完整周期延至6月底）
- 团队：Derrick（开发）、Tiffany（产品）、Penny（小R需求方）
- 小R（人力中介Agent）：开发中，已完成6个Phase + 额外工具，待测试邮件和自动跟进流程
- 小F（内部Financial Agent）：Idea阶段，需与Tiffany对齐需求
- 项目章程 doc：`Vx6ddvJg1ogBpXxhpd2jGXWupzd`
- WBS Base（甘特图）：`CEjEbhCBJaTXYYsYC9vj6k8cpNb`
- 财务参谋给出了小R MVP审查清单，重新定义了MVP方向：
  - 原P0（6/1-6/7）：文档处理闭环、进度提醒闭环、真实agency完整流程试跑
  - 因架构重构调整：6/1-6/7重构+测试，P0/P1/P2全部顺延
- 创业参谋给出了小F审查，明确了MVP方向：
  - P0（6/1-6/30，4周dogfood）：Finance Inbox、Runway Cockpit、Accountant Packet、每周五输出Founder Finance Brief
  - P1（7月后）：Monthly accountant handoff
  - P2（P0有效后）：External discovery-访谈10-5个founders
  - 明确不做：自动bookkeeping、tax filing、payroll、付款执行、替代accountant
