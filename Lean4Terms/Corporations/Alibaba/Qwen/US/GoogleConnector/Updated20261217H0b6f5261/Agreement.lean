import Lean4Terms.Domains.Terms.Agreement

namespace Lean4Terms.Corporations.Alibaba.Qwen.US.GoogleConnector.Updated20261217H0b6f5261

open Lean4Terms.Agreements

-- 范围 · Qwen智能体连接谷歌服务的数据处理
def paragraph_75 : Clause :=
  clause 75 "@75" "8806886cde951954" [] (reason := "Qwen智能体连接谷歌服务的数据处理")

-- 优先 · 经谷歌连接器取得数据且与隐私政策不一致时，双方适用顺序为连接须知仅在不一致范围优先
def paragraph_261 : Clause :=
  clause 261 "@261" "35b355f4cd305f9b" [
    express .parties .priority .provider [.«连接须知仅在不一致范围优先»]
      { required := [.«经谷歌连接器取得数据», .«与隐私政策不一致»] }
      (takesPriority := ["Qwen隐私政策@AQQ"])]
    (needs := ["Qwen隐私政策@AQQ"])

-- 连接 · 用户可连接支持的谷歌服务管理信息与协助任务
def paragraph_459 : Clause :=
  clause 459 "@459" "c1ad16dcbf706b36" [
    express .user .permission .provider [.«连接支持的谷歌服务管理信息与协助任务»]]

-- 限定 · 所列可能使用取决于可用功能和所授权限
def paragraph_620 : Clause :=
  clause 620 "@620" "eb09d52cb26eb1fa" [] (reason := "所列可能使用取决于可用功能和所授权限")

-- 表头 · 具体谷歌服务
def paragraph_733 : Clause :=
  clause 733 "@733" "5f326d0a2681c21d" [] (reason := "具体谷歌服务")

-- 表头 · 涉及数据
def paragraph_747 : Clause :=
  clause 747 "@747" "2691abd0d5b2b756" [] (reason := "涉及数据")

-- 表头 · 使用目的
def paragraph_760 : Clause :=
  clause 760 "@760" "0ceb77d6e3a89e37" [] (reason := "使用目的")

-- 邮箱 · Gmail
def paragraph_775 : Clause :=
  clause 775 "@775" "d19a15c70437ed6e" [] (reason := "Gmail")

-- 内容 · 邮件功能获授权并可用时，平台可能访问邮件标题收发方时间附件标签元数据
def paragraph_780 : Clause :=
  clause 780 "@780" "f040de943ccabcd0" [
    express .provider .possibility .user [.«访问邮件标题收发方时间附件标签元数据»]
      { required := [.«邮件功能获授权并可用»] }] (sources := [620, 775])

-- 操作 · 邮件功能获授权并可用时，平台可能搜摘要组织草拟回复管理邮件
def paragraph_898 : Clause :=
  clause 898 "@898" "9009871b2c9b54b1" [
    express .provider .possibility .user [.«搜摘要组织草拟回复管理邮件»]
      { required := [.«邮件功能获授权并可用»] }] (sources := [620, 775])

-- 日历 · Google日历
def paragraph_976 : Clause :=
  clause 976 "@976" "b074310e911fb159" [] (reason := "Google日历")

-- 内容 · 日历功能获授权并可用时，平台可能访问事件描述日期时间地点参与人等
def paragraph_991 : Clause :=
  clause 991 "@991" "07aef3e213478cc7" [
    express .provider .possibility .user [.«访问事件描述日期时间地点参与人等»]
      { required := [.«日历功能获授权并可用»] }] (sources := [620, 976])

-- 操作 · 日历功能获授权并可用时，平台可能查安排管理预约创建更新事件
def paragraph_1087 : Clause :=
  clause 1087 "@1087" "c5f8fc9add034153" [
    express .provider .possibility .user [.«查安排管理预约创建更新事件»]
      { required := [.«日历功能获授权并可用»] }] (sources := [620, 976])

-- 云盘 · Google云端硬盘
def paragraph_1171 : Clause :=
  clause 1171 "@1171" "915ef4bad59a1329" [] (reason := "Google云端硬盘")

-- 内容 · 云盘功能获授权并可用时，平台可能访问文件夹文件内容名称元数据
def paragraph_1183 : Clause :=
  clause 1183 "@1183" "7f1f228de1eecbc0" [
    express .provider .possibility .user [.«访问文件夹文件内容名称元数据»]
      { required := [.«云盘功能获授权并可用»] }] (sources := [620, 1171])

-- 操作 · 云盘功能获授权并可用时，平台可能搜取分析整理管理文件
def paragraph_1246 : Clause :=
  clause 1246 "@1246" "7b18678106ae3016" [
    express .provider .possibility .user [.«搜取分析整理管理文件»]
      { required := [.«云盘功能获授权并可用»] }] (sources := [620, 1171])

-- 文档 · Google文档
def paragraph_1310 : Clause :=
  clause 1310 "@1310" "507e98c562e1ecc7" [] (reason := "Google文档")

-- 内容 · 文档功能获授权并可用时，平台可能访问内容格式及元数据
def paragraph_1321 : Clause :=
  clause 1321 "@1321" "fd169664d523d252" [
    express .provider .possibility .user [.«访问内容格式及元数据»]
      { required := [.«文档功能获授权并可用»] }] (sources := [620, 1310])

-- 操作 · 文档功能获授权并可用时，平台可能读摘要草拟创建编辑文档
def paragraph_1372 : Clause :=
  clause 1372 "@1372" "3c63f24dad9b2f1d" [
    express .provider .possibility .user [.«读摘要草拟创建编辑文档»]
      { required := [.«文档功能获授权并可用»] }] (sources := [620, 1310])

-- 表格 · Google表格
def paragraph_1435 : Clause :=
  clause 1435 "@1435" "f109802a741f4aed" [] (reason := "Google表格")

-- 内容 · 表格功能获授权并可用时，平台可能访问表格单元值公式元数据
def paragraph_1448 : Clause :=
  clause 1448 "@1448" "dfa838aa4528991c" [
    express .provider .possibility .user [.«访问表格单元值公式元数据»]
      { required := [.«表格功能获授权并可用»] }] (sources := [620, 1435])

-- 操作 · 表格功能获授权并可用时，平台可能读分析建更新表格
def paragraph_1513 : Clause :=
  clause 1513 "@1513" "523dba66f2d288e9" [
    express .provider .possibility .user [.«读分析建更新表格»]
      { required := [.«表格功能获授权并可用»] }] (sources := [620, 1435])

-- 演示 · Google演示
def paragraph_1568 : Clause :=
  clause 1568 "@1568" "6da41d86110241d3" [] (reason := "Google演示")

-- 内容 · 演示功能获授权并可用时，平台可能访问演示文稿文字图片布局元数据
def paragraph_1581 : Clause :=
  clause 1581 "@1581" "4d723b2a11a0e10a" [
    express .provider .possibility .user [.«访问演示文稿文字图片布局元数据»]
      { required := [.«演示功能获授权并可用»] }] (sources := [620, 1568])

-- 操作 · 演示功能获授权并可用时，平台可能读摘要建编辑演示文稿
def paragraph_1647 : Clause :=
  clause 1647 "@1647" "3c367fc87cefb060" [
    express .provider .possibility .user [.«读摘要建编辑演示文稿»]
      { required := [.«演示功能获授权并可用»] }] (sources := [620, 1568])

-- 限制 · 平台对应的效果为实际访问取决于所连服务所给权限与功能任务
def paragraph_1705 : Clause :=
  clause 1705 "@1705" "abd0704aabac7c07" [
    express .provider .effect .user [.«实际访问取决于所连服务所给权限与功能任务»]]

-- 途径 · 平台对应的效果为通过授权接口及谷歌许可机制访问
def paragraph_1888 : Clause :=
  clause 1888 "@1888" "a12e59da9d55f78b" [
    express .provider .effect .user [.«通过授权接口及谷歌许可机制访问»]]

-- 另授 · 平台应访问前要求连接并经谷歌流程授权、仅申请所选功能必要权限
def paragraph_1999 : Clause :=
  clause 1999 "@1999" "4d2f8d15d04b25a5" [
    express .provider .duty .user [.«访问前要求连接并经谷歌流程授权», .«仅申请所选功能必要权限»],
    express .provider .duty .user [.«单独请求授权»] { required := [.«新功能或动作需额外权限»] }]

-- 限制 · 平台应尊重已有权限及适用管理员设置
def paragraph_2365 : Clause :=
  clause 2365 "@2365" "3468ad482edd1bb8" [
    express .provider .duty .user [.«尊重已有权限及适用管理员设置»],
    express .provider .effect .user [.«连接不授无限访问或全部操作»]]

-- 专用 · 平台应仅用于获授权面向用户功能
def paragraph_2709 : Clause :=
  clause 2709 "@2709" "1ef02daf312d0468" [
    express .provider .duty .user [.«仅用于获授权面向用户功能»]]

-- 响应 · 已获相关授权时，平台对应的效果为检索信息回应需求
def paragraph_2835 : Clause :=
  clause 2835 "@2835" "1911f0515c1dc88e" [
    express .provider .effect .user [.«检索信息回应需求»] { required := [.«已获相关授权»] }] (sources := [2709])

-- 内容 · 已获相关授权时，平台对应的效果为搜索摘要翻译分析各类内容
def paragraph_2896 : Clause :=
  clause 2896 "@2896" "3207653b68ae9924" [
    express .provider .effect .user [.«搜索摘要翻译分析各类内容»]
      { required := [.«已获相关授权»] }] (sources := [2709])

-- 输出 · 已获相关授权时，平台对应的效果为生成所需回复报告草稿等
def paragraph_3014 : Clause :=
  clause 3014 "@3014" "48ef617078d24fa6" [
    express .provider .effect .user [.«生成所需回复报告草稿等»]
      { required := [.«已获相关授权»] }] (sources := [2709])

-- 动作 · 已获相关授权时，平台对应的效果为授权发邮件管日程建改文件等
def paragraph_3089 : Clause :=
  clause 3089 "@3089" "ec83c6c22f1a5eb0" [
    express .provider .effect .user [.«授权发邮件管日程建改文件等»]
      { required := [.«已获相关授权»] }] (sources := [2709])

-- 上下文 · 已获相关授权时，平台对应的效果为维持任务必要上下文
def paragraph_3202 : Clause :=
  clause 3202 "@3202" "2320f5f90dafc9f1" [
    express .provider .effect .user [.«维持任务必要上下文»] { required := [.«已获相关授权»] }] (sources := [2709])

-- 合规 · 平台对应的效果为保护连接安全完整遵守法律义务
def paragraph_3271 : Clause :=
  clause 3271 "@3271" "9d7197373f5cab82" [
    express .provider .effect .user [.«保护连接安全完整遵守法律义务»]] (sources := [2709])

-- 多步 · 任务授权且多步任务时，平台可跨步骤处理相关数据
def paragraph_3391 : Clause :=
  clause 3391 "@3391" "e91fc88720383756" [
    express .provider .permission .user [.«跨步骤处理相关数据»] { required := [.«任务授权», .«多步任务»] }]

-- 专用 · 平台不得无关目的使用连接数据
def paragraph_3530 : Clause :=
  clause 3530 "@3530" "f2fa43e4d2f781b8" [
    express .provider .ban .user [.«无关目的使用连接数据»]]

-- 推理 · 授权任务时，平台可能模型推理理解生成与执行
def paragraph_3643 : Clause :=
  clause 3643 "@3643" "f6dfc2206b7d8ccf" [
    express .provider .possibility .user [.«模型推理理解生成与执行»] { required := [.«授权任务»] }]

-- 训练 · 数据来自谷歌接口或来自该接口数据的衍生数据时，平台不得用于创建训练微调评测改进通用模型
def paragraph_3884 : Clause :=
  clause 3884 "@3884" "56e76bf53e18fefd" [
    express .provider .ban .user [.«用于创建训练微调评测改进通用模型»]
      { alternatives := [.«数据来自谷歌接口», .«来自该接口数据的衍生数据»] }]

-- 广告 · 平台不得出售谷歌数据、用于广告衡量商业画像信用评估或借贷
def paragraph_4249 : Clause :=
  clause 4249 "@4249" "8716846d1b0317aa" [
    express .provider .ban .user [.«出售谷歌数据», .«用于广告衡量商业画像信用评估或借贷»]]

-- 代办 · 有用户指令且已获所需权限时，平台可在所连服务执行操作
def paragraph_4441 : Clause :=
  clause 4441 "@4441" "5f1b26f6d64d3de7" [
    express .provider .permission .user [.«在所连服务执行操作»] { required := [.«有用户指令», .«已获所需权限»] }]

-- 确认 · 需要时限定确认还是同时限于告知分读
def paragraph_4564 : Clause :=
  clause 4564 "@4564" "bf76f46d48716ff8" [
    express .provider .duty .user [.«提供适当拟操作信息»]
      { required := [.«动作可能实质影响账号数据或他人»] } (reading := .confirmIfRequired),
    express .provider .duty .user [.«提供适当拟操作信息»]
      { required := [.«动作可能实质影响账号数据或他人», .«需要确认»] } (reading := .bothIfRequired),
    express .provider .duty .user [.«取得确认»] { required := [.«动作可能实质影响账号数据或他人», .«需要确认»] }]

-- 举例 · 下列可能构成实质影响，逐案判断
def paragraph_4765 : Clause :=
  clause 4765 "@4765" "444d749e65074c56" [] (reason := "下列可能构成实质影响，逐案判断")

-- 邮件 · 发或转邮件时，平台可能涉实质影响
def paragraph_4791 : Clause :=
  clause 4791 "@4791" "ea8232d1218bf624" [
    express .provider .possibility .user [.«涉实质影响»] { required := [.«发或转邮件»] }] (sources := [4765])

-- 日历 · 增改取消他人参与事件时，平台可能涉实质影响
def paragraph_4821 : Clause :=
  clause 4821 "@4821" "21b99d1a227fcb01" [
    express .provider .possibility .user [.«涉实质影响»]
      { required := [.«增改取消他人参与事件»] }] (sources := [4765])

-- 删除 · 删除文件或内容时，平台可能涉实质影响
def paragraph_4902 : Clause :=
  clause 4902 "@4902" "46b7be22d419f0da" [
    express .provider .possibility .user [.«涉实质影响»]
      { required := [.«删除文件或内容»] }] (sources := [4765])

-- 权限 · 更改共享或访问权限时，平台可能涉实质影响
def paragraph_4935 : Clause :=
  clause 4935 "@4935" "88db4d0e42d290ef" [
    express .provider .possibility .user [.«涉实质影响»]
      { required := [.«更改共享或访问权限»] }] (sources := [4765])

-- 外发 · 向外部收件者或服务分享谷歌数据时，平台可能涉实质影响
def paragraph_4989 : Clause :=
  clause 4989 "@4989" "7203f607d2f12aaf" [
    express .provider .possibility .user [.«涉实质影响»]
      { required := [.«向外部收件者或服务分享谷歌数据»] }] (sources := [4765])

-- 范围 · 排除取得必要附加权限时，平台不得扩大授权范围
def paragraph_5047 : Clause :=
  clause 5047 "@5047" "f6e188e67accf3a7" [
    express .provider .ban .user [.«扩大授权范围»] { excluded := [.«取得必要附加权限»] },
    express .user .effect .provider [.«保持连接及动作控制»]]

-- 披露 · 平台不得出售谷歌数据、向广告网络数据经纪与转售者披露
def paragraph_5274 : Clause :=
  clause 5274 "@5274" "1f1c1198a0d244ff" [
    express .provider .ban .user [.«出售谷歌数据», .«向广告网络数据经纪与转售者披露»]]

-- 分享 · 排除谷歌适用政策许可时，平台不得分享谷歌数据
def paragraph_5381 : Clause :=
  clause 5381 "@5381" "e45f1d87deefae69" [
    express .provider .ban .user [.«分享谷歌数据»] { excluded := [.«谷歌适用政策许可»] }] (needs := ["谷歌用户数据政策"])

-- 委托 · 谷歌适用政策许可且授权服务方为所需功能必要且已获必要同意时，平台可分享谷歌数据
def paragraph_5500 : Clause :=
  clause 5500 "@5500" "fa87c0b9302cf786" [
    express .provider .permission .user [.«分享谷歌数据»]
      { required := [.«谷歌适用政策许可», .«授权服务方为所需功能必要», .«已获必要同意»] }] (sources := [5381])

-- 安全 · 谷歌适用政策许可且保护安全调查事件滥用必要时，平台可分享谷歌数据
def paragraph_5648 : Clause :=
  clause 5648 "@5648" "29d0043770fb19ad" [
    express .provider .permission .user [.«分享谷歌数据»]
      { required := [.«谷歌适用政策许可», .«保护安全调查事件滥用必要»] }] (sources := [5381])

-- 合规 · 谷歌适用政策许可且法律要求时，平台可分享谷歌数据
def paragraph_5749 : Clause :=
  clause 5749 "@5749" "9331b89224e657fb" [
    express .provider .permission .user [.«分享谷歌数据»]
      { required := [.«谷歌适用政策许可», .«法律要求»] }] (sources := [5381])

-- 其他 · 谷歌明示许可其他情况且满足所需事前同意时，平台可分享谷歌数据
def paragraph_5799 : Clause :=
  clause 5799 "@5799" "d32b43c733e335ad" [
    express .provider .permission .user [.«分享谷歌数据»]
      { required := [.«谷歌明示许可其他情况», .«满足所需事前同意»] }] (sources := [5381])

-- 约束 · 代处理谷歌数据时，第三方应遵守保密安全用途限制
def paragraph_5929 : Clause :=
  clause 5929 "@5929" "ba157241f3ac8ab7" [
    express .external .duty .provider [.«遵守保密安全用途限制»] { required := [.«代处理谷歌数据»] }]

-- 转移 · 平台不得因无关目的转至其他应用或外部
def paragraph_6065 : Clause :=
  clause 6065 "@6065" "8d5079e8b4871202" [
    express .provider .ban .user [.«因无关目的转至其他应用或外部»],
    express .provider .duty .user [.«按要求事先取得授权»] { required := [.«任务需要外转»] }]

-- 人工 · 平台应限制人工访问
def paragraph_6323 : Clause :=
  clause 6323 "@6323" "5d5b5df430d1b562" [
    express .provider .duty .user [.«限制人工访问»],
    express .group .ban .provider [.«查阅谷歌数据内容»]
      { excluded := [.«谷歌政策允许的有限情形»] }]
    (needs := ["谷歌用户数据政策"])

-- 明确 · 谷歌政策允许的有限情形且用户明确授权访问特定数据时，相关主体可查阅谷歌数据内容
def paragraph_6557 : Clause :=
  clause 6557 "@6557" "c92a478b1672444a" [
    express .group .permission .provider [.«查阅谷歌数据内容»]
      { required := [.«谷歌政策允许的有限情形», .«用户明确授权访问特定数据»] }] (sources := [6323])

-- 调查 · 谷歌政策允许的有限情形且调查安全或防滥用必需时，相关主体可查阅谷歌数据内容
def paragraph_6618 : Clause :=
  clause 6618 "@6618" "31829c883d95b0b4" [
    express .group .permission .provider [.«查阅谷歌数据内容»]
      { required := [.«谷歌政策允许的有限情形», .«调查安全或防滥用必需»] }] (sources := [6323])

-- 合规 · 谷歌政策允许的有限情形且守法必要时，相关主体可查阅谷歌数据内容
def paragraph_6693 : Clause :=
  clause 6693 "@6693" "a5ab621ac280abdd" [
    express .group .permission .provider [.«查阅谷歌数据内容»]
      { required := [.«谷歌政策允许的有限情形», .«守法必要»] }] (sources := [6323])

-- 保障 · 获准人工访问时，相关主体应遵守访问控制保密安全要求
def paragraph_6765 : Clause :=
  clause 6765 "@6765" "bbe1056d0b39b36b" [
    express .group .duty .provider [.«遵守访问控制保密安全要求»] { required := [.«获准人工访问»] }]

-- 保存 · 平台应仅保留至功能任务安全法律必要期限
def paragraph_6919 : Clause :=
  clause 6919 "@6919" "41ae914863eb0e3d" [
    express .provider .duty .user [.«仅保留至功能任务安全法律必要期限»],
    express .provider .possibility .user [.«临时处理或缓存»] { required := [.«执行任务必要», .«符合接口要求»] }]

-- 日志 · 进入对话历史或进入已存任务输出时，平台可能依保留设置删除机制及谷歌要求保存
def paragraph_7224 : Clause :=
  clause 7224 "@7224" "5e8c36bc519bb561" [
    express .provider .possibility .user [.«依保留设置删除机制及谷歌要求保存»]
      { alternatives := [.«进入对话历史», .«进入已存任务输出»] }]

-- 副本 · 平台不得违反谷歌政策永久复制或独立建库
def paragraph_7474 : Clause :=
  clause 7474 "@7474" "1fb1349c49f7afe1" [
    express .provider .ban .user [.«违反谷歌政策永久复制或独立建库»],
    express .provider .duty .user [.«留存及衍生数据同受目的保护限制»]]

-- 防护 · 平台应适当技术组织措施防未授权访问披露变更丢失滥用
def paragraph_7754 : Clause :=
  clause 7754 "@7754" "1716d6e767eb8dab" [
    express .provider .duty .user [.«适当技术组织措施防未授权访问披露变更丢失滥用»]]

-- 措施 · 下列按情况适用
def paragraph_7910 : Clause :=
  clause 7910 "@7910" "44da92cbdd686489" [] (reason := "下列按情况适用")

-- 加密 · 相应措施适用时，平台应传输存储加密
def paragraph_7950 : Clause :=
  clause 7950 "@7950" "8caa6f8317c09ed7" [
    express .provider .duty .user [.«传输存储加密»] { required := [.«相应措施适用»] }] (sources := [7910])

-- 凭据 · 相应措施适用时，平台应安全存管访问刷新令牌
def paragraph_7993 : Clause :=
  clause 7993 "@7993" "6585e8a03f96a59e" [
    express .provider .duty .user [.«安全存管访问刷新令牌»] { required := [.«相应措施适用»] }] (sources := [7910])

-- 权限 · 相应措施适用时，平台应最小权限访问控制
def paragraph_8059 : Clause :=
  clause 8059 "@8059" "6f42835dfc40735c" [
    express .provider .duty .user [.«最小权限访问控制»] { required := [.«相应措施适用»] }] (sources := [7910])

-- 隔离 · 相应措施适用时，平台应隔离数据与授权凭据
def paragraph_8118 : Clause :=
  clause 8118 "@8118" "e8317177e8f4b2f8" [
    express .provider .duty .user [.«隔离数据与授权凭据»] { required := [.«相应措施适用»] }] (sources := [7910])

-- 事件 · 相应措施适用时，平台应安全监测与事件响应流程
def paragraph_8172 : Clause :=
  clause 8172 "@8172" "f35c802fcc2dabe9" [
    express .provider .duty .user [.«安全监测与事件响应流程»] { required := [.«相应措施适用»] }] (sources := [7910])

-- 人员 · 相应措施适用时，平台应限制人员及服务方访问
def paragraph_8226 : Clause :=
  clause 8226 "@8226" "f99fb01f2577f2d8" [
    express .provider .duty .user [.«限制人员及服务方访问»] { required := [.«相应措施适用»] }] (sources := [7910])

-- 安全 · 涉谷歌数据安全事件时，平台应依法及谷歌安全要求处置
def paragraph_8281 : Clause :=
  clause 8281 "@8281" "c9673b13ad01b035" [
    express .provider .duty .user [.«依法及谷歌安全要求处置»] { required := [.«涉谷歌数据安全事件»] }]

-- 控制 · 下列方式管理连接与数据
def paragraph_8438 : Clause :=
  clause 8438 "@8438" "8eb9b9c2fad62b7c" [] (reason := "下列方式管理连接与数据")

-- 断连 · 用户可连接设置断开、谷歌账号中撤销访问
def paragraph_8558 : Clause :=
  clause 8558 "@8558" "ff98c9908878a7cf" [
    express .user .permission .provider [.«连接设置断开», .«谷歌账号中撤销访问»],
    express .provider .duty .user [.«停止经该授权取新数据»] { required := [.«已断开谷歌服务»] }]

-- 删除 · 用户可删除含谷歌数据对话与任务输出
def paragraph_8887 : Clause :=
  clause 8887 "@8887" "d42de2c1d6a08b42" [
    express .user .permission .provider [.«删除含谷歌数据对话与任务输出»],
    express .provider .possibility .user [.«旧对话或输出仍在»] { required := [.«已断开谷歌服务»] }]

-- 请求 · 用户可请求请求删留存谷歌数据
def paragraph_9180 : Clause :=
  clause 9180 "@9180" "399c6e6af04207bd" [
    express .user .claim .provider [.«请求删留存谷歌数据»],
    express .provider .duty .user [.«依适用法谷歌政策与保留要求删除或另处理»] { required := [.«收谷歌数据删除请求»] },
    express .provider .effect .user [.«不删除谷歌原始数据»] { alternatives := [.«已断开谷歌服务», .«已删千问留存数据»] }]

-- 政策 · 平台应遵守谷歌接口用户数据政策含有限使用及工作区用户数据开发者政策、同样适用于聚合匿名等衍生数据
def paragraph_9638 : Clause :=
  clause 9638 "@9638" "0bc36878f822b799" [
    express .provider .duty .user [.«遵守谷歌接口用户数据政策含有限使用及工作区用户数据开发者政策», .«同样适用于聚合匿名等衍生数据»]]
    (needs := ["谷歌接口用户数据政策", "谷歌工作区用户数据及开发者政策"])

-- 权利 · 用户可问询处理或行使信息权利
def paragraph_10033 : Clause :=
  clause 10033 "@10033" "cbb3df3efd475902" [
    express .user .permission .provider [.«问询处理或行使信息权利»]]

-- 联系 · 用户可经隐私邮箱联系
def paragraph_10185 : Clause :=
  clause 10185 "@10185" "9b60766d3bdaf0d0" [
    express .user .permission .provider [.«经隐私邮箱联系»]] (sources := [10033])

-- 政策 · 用户可依隐私政策联系
def paragraph_10209 : Clause :=
  clause 10209 "@10209" "9bd197778b9ef5de" [
    express .user .permission .provider [.«依隐私政策联系»]] (sources := [10033]) (needs := ["隐私政策@AQQ"])

def agreement : Agreement where
  version := "alibaba-qwen-googleconnector-us-0b6f52613b16c0e5"
  operator := "Nth Power Global Tech Singapore Pte. Ltd.（Qwen英文隐私政策指向）"
  clauses := [
    paragraph_75, paragraph_261, paragraph_459, paragraph_620,
    paragraph_733, paragraph_747, paragraph_760, paragraph_775,
    paragraph_780, paragraph_898, paragraph_976, paragraph_991,
    paragraph_1087, paragraph_1171, paragraph_1183, paragraph_1246,
    paragraph_1310, paragraph_1321, paragraph_1372, paragraph_1435,
    paragraph_1448, paragraph_1513, paragraph_1568, paragraph_1581,
    paragraph_1647, paragraph_1705, paragraph_1888, paragraph_1999,
    paragraph_2365, paragraph_2709, paragraph_2835, paragraph_2896,
    paragraph_3014, paragraph_3089, paragraph_3202, paragraph_3271,
    paragraph_3391, paragraph_3530, paragraph_3643, paragraph_3884,
    paragraph_4249, paragraph_4441, paragraph_4564, paragraph_4765,
    paragraph_4791, paragraph_4821, paragraph_4902, paragraph_4935,
    paragraph_4989, paragraph_5047, paragraph_5274, paragraph_5381,
    paragraph_5500, paragraph_5648, paragraph_5749, paragraph_5799,
    paragraph_5929, paragraph_6065, paragraph_6323, paragraph_6557,
    paragraph_6618, paragraph_6693, paragraph_6765, paragraph_6919,
    paragraph_7224, paragraph_7474, paragraph_7754, paragraph_7910,
    paragraph_7950, paragraph_7993, paragraph_8059, paragraph_8118,
    paragraph_8172, paragraph_8226, paragraph_8281, paragraph_8438,
    paragraph_8558, paragraph_8887, paragraph_9180, paragraph_9638,
    paragraph_10033, paragraph_10185, paragraph_10209]

end Lean4Terms.Corporations.Alibaba.Qwen.US.GoogleConnector.Updated20261217H0b6f5261
