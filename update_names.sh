#!/bin/bash
BASE_TOKEN="KWkkbxabbaFPJrs33ZzjE60Wpgg"
TABLE_ID="tblBDAu9Hh5k74E4"

# Format: record_id|new_name
updates=(
  # Phase 1 - 需求与规划
  "recvm0vv1cZQJC|5-DOF机械臂关节选型与采购"
  "recvm0vv1cfdFn|极静音伺服电机选型测试"
  "recvm0vv1cmfgr|9种运镜技术参数定义"
  "recvm0vv1cwzLD|RSS Storyline文件规范定义"
  # Phase 1 duplicates
  "recvm0vwgwKNk6|5-DOF机械臂关节选型与采购"
  "recvm0vwgw34V7|极静音伺服电机选型测试"
  "recvm0vwgw2oZS|9种运镜技术参数定义"
  "recvm0vwgwTWuY|RSS Storyline文件规范定义"
  
  # Phase 2 - 系统设计
  "recvm0vv1cT4GF|iPhone末端夹具结构设计"
  "recvm0vv1cBSDH|工作台底座结构设计与加工"
  "recvm0vv1cOygK|Spatial AI空间控制架构设计"
  "recvm0vv1c2DMN|实时人物追踪算法设计"
  "recvm0vv1cdmX8|RSS模板格式解析器设计"
  # Phase 2 duplicates
  "recvm0vwgwpOwj|iPhone末端夹具结构设计"
  "recvm0vwgwFZWC|工作台底座结构设计与加工"
  "recvm0vwgwPKBn|Spatial AI空间控制架构设计"
  "recvm0vwgwWgSL|实时人物追踪算法设计"
  "recvm0vwgwvH3Y|RSS模板格式解析器设计"
  
  # Phase 3 - 开发与集成
  "recvm0vxNR4h82|电机驱动板联调与静音测试"
  "recvm0vxNRwhKU|NLP语音指令解析模块"
  "recvm0vxNRYdTG|ProRes录制控制集成"
  "recvm0vxNRxtNS|移动端App原型开发"
  "recvm0vxNRF6n6|RSS模板执行引擎开发"
  "recvm0vxNR0grL|蓝标安全预校验基础模块开发"
  
  # Phase 4 - 测试与交付
  "recvm0vzhYUDnV|运镜精度验证测试"
  "recvm0vzhY5cBQ|语音指令端到端测试"
  "recvm0vzhYRrOq|RSS模板端到端测试"
  
  # Phase 5 - 项目管理
  "recvm0vzhYxiWz|竞品动态跟踪"
  "recvm0vzhYASck|创作者内测社群搭建与反馈收集"
)

for entry in "${updates[@]}"; do
  rec_id="${entry%%|*}"
  new_name="${entry#*|}"
  
  result=$(lark-cli base +record-upsert --base-token "$BASE_TOKEN" --table-id "$TABLE_ID" --record-id "$rec_id" --as bot --json "$(printf '{"任务名称":"%s"}' "$new_name")" 2>&1)
  
  if echo "$result" | grep -q '"ok": true'; then
    echo "✅ $rec_id → $new_name"
  else
    echo "❌ $rec_id → FAILED"
    echo "$result"
  fi
  
  sleep 0.3
done

echo "=== Done ==="
