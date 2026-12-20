import Lean4Terms.Domains.Terms.Agreement

namespace Lean4Terms.Corporations.Alibaba.QwenWear.CN.CloudHealth.Observed20261220H86de532a

open Lean4Terms.Agreements

-- 同步 · 已授权同步此类别且健康云同步开启时，平台对应的效果为云存用于多设备查看连续分析
def paragraph_38 : Clause :=
  clause 38 "@38" "1798c77b26702acf" [
    express .provider .effect .user [.«云存用于多设备查看连续分析»] { required := [.«已授权同步此类别», .«健康云同步开启»] }]

-- 解读 · 已授权健康数据上云时，平台对应的效果为大模型处理生成报告早报摘要并支持有限轮次问答
def paragraph_80 : Clause :=
  clause 80 "@80" "4993f8cb980da5da" [
    express .provider .effect .user [.«大模型处理生成报告早报摘要并支持有限轮次问答»] { required := [.«已授权健康数据上云»] }]

-- 记忆 · 健康云同步开启时，平台对应的效果为留存日期报告文本体征与解读及相关多轮记录
def paragraph_166 : Clause :=
  clause 166 "@166" "8d5d4a4af5d798f6" [
    express .provider .effect .user [.«留存日期报告文本体征与解读及相关多轮记录»] { required := [.«健康云同步开启»] },
    express .provider .duty .user [.«停止新增健康记忆»] { required := [.«健康云同步已关»] }]

-- 整体 · 健康云同步开启时，平台对应的效果为云同步并AI解读
def paragraph_295 : Clause :=
  clause 295 "@295" "7f73d40f0ec5507b" [
    express .provider .effect .user [.«云同步并AI解读»] { required := [.«健康云同步开启»] },
    express .provider .possibility .user [.«为服务及相关模型优化»] { required := [.«健康云同步开启»] },
    express .provider .effect .user [.«不提供只上云免解读或逐项拆分»],
    express .user .advice .provider [.«不开启服务»] { required := [.«不希望上述处理»] },
    express .provider .effect .user [.«仅留本地»] { required := [.«未开服务»] }]

-- 范围 · 已授权同步此类别且设备支持此类时，平台对应的效果为上云范围按勾选类别与设备支持
def paragraph_421 : Clause :=
  clause 421 "@421" "5931b52088ea1443" [
    express .provider .effect .user [.«上云范围按勾选类别与设备支持»] { required := [.«已授权同步此类别», .«设备支持此类»] }]

-- 数据 · AI健康解读时，平台对应的效果为用授权数据和对话文本
def paragraph_525 : Clause :=
  clause 525 "@525" "8e48eb8d9d403567" [
    express .provider .effect .user [.«用授权数据和对话文本»] { required := [.«AI健康解读»] }]

-- 记忆 · 转指第一节的健康记忆范围
def paragraph_555 : Clause :=
  clause 555 "@555" "b4beba92c574006c" [] (needs := ["第一节"]) (reason := "转指第一节的健康记忆范围")

-- 敏感 · 多数为敏感个人信息，开关见第四节
def paragraph_574 : Clause :=
  clause 574 "@574" "f02b9755adb763b4" [] (needs := ["第四节"]) (reason := "多数为敏感个人信息，开关见第四节")

-- 在线 · 健康云同步开启且此类别开启且设备连接时，平台对应的效果为采后约一分钟传应用并云存
def paragraph_631 : Clause :=
  clause 631 "@631" "455a6c1da923cc8a" [
    express .provider .effect .user [.«采后约一分钟传应用并云存»]
      { required := [.«健康云同步开启», .«此类别开启», .«设备连接»] }]

-- 离线 · 旧数据重连时再按当前开关过滤或沿用采集时授权两读
def paragraph_679 : Clause :=
  clause 679 "@679" "83fdfac72ea4121a" [
    express .provider .effect .user [.«本地暂存约七天»] { required := [.«设备断连»] },
    express .provider .effect .user [.«重连自动上传»]
      { required := [.«断连时暂存», .«已重连», .«当前同步及该类开启»] } (reading := .currentSwitch),
    express .provider .effect .user [.«重连自动上传»]
      { required := [.«断连时暂存», .«已重连», .«采集时同步及该类开启»] } (reading := .collectionSwitch)]

-- 境内 · 平台应境内服务器存储
def paragraph_724 : Clause :=
  clause 724 "@724" "42f8222b21aed38d" [
    express .provider .duty .user [.«境内服务器存储»],
    express .provider .ban .user [.«健康数据向境外提供»]]

-- 保护 · 平台应传输存储加密等保护
def paragraph_764 : Clause :=
  clause 764 "@764" "aa520d1cca0066fc" [
    express .provider .duty .user [.«传输存储加密等保护»]]

-- 默认 · 平台对应的效果为云同步解读及相关服务模型优化一体、默认开启
def paragraph_808 : Clause :=
  clause 808 "@808" "53c6eb64dfb0cc0d" [
    express .provider .effect .user [.«云同步解读及相关服务模型优化一体», .«默认开启»],
    express .provider .duty .user [.«显著告知处理规则范围影响»] { required := [.«首次进入健康中心相关功能»] },
    express .user .permission .provider [.«选择不开启或随时关闭»]]

-- 开关 · 平台对应的效果为同步开关默认开
def paragraph_920 : Clause :=
  clause 920 "@920" "b9553a2210acdfb6" [
    express .provider .effect .user [.«同步开关默认开»],
    express .user .permission .provider [.«健康中心数据云同步中关闭»],
    express .user .duty .provider [.«二次确认»] { required := [.«欲关健康云同步»] },
    express .user .noDuty .provider [.«二次确认»] { required := [.«再次开启健康云同步»] }]

-- 分类 · 用户可逐类选上云并解读
def paragraph_1028 : Clause :=
  clause 1028 "@1028" "c01042dd8fa40030" [
    express .user .permission .provider [.«逐类选上云并解读»],
    express .provider .effect .user [.«该类仅留本地»] { required := [.«关闭该类别»] }]

-- 撤回 · 用户可随时关闭同步解读撤授权
def paragraph_1068 : Clause :=
  clause 1068 "@1068" "1bc7d5dd383fca69" [
    express .user .permission .provider [.«随时关闭同步解读撤授权»]]

-- 边界 · 平台对应的效果为仅参考不构成医疗诊断治疗建议器械功能不替代诊疗
def paragraph_1106 : Clause :=
  clause 1106 "@1106" "92fc1235ab48f456" [
    express .provider .effect .user [.«仅参考不构成医疗诊断治疗建议器械功能不替代诊疗»],
    express .provider .possibility .user [.«报告解读不准不全»]]

-- 决策 · 平台不得解读用于重大影响自动决策
def paragraph_1193 : Clause :=
  clause 1193 "@1193" "6407ccc709d7cab8" [
    express .provider .ban .user [.«解读用于重大影响自动决策»]]

-- 提醒 · 用户不得仅靠解读自诊停药调治疗
def paragraph_1227 : Clause :=
  clause 1227 "@1227" "08a84abb301e410f" [
    express .user .ban .provider [.«仅靠解读自诊停药调治疗»],
    express .user .advice .provider [.«立即就医»] { required := [.«紧急或严重健康问题»] }]

-- 增量 · 健康云同步已关时，平台不得上传增量健康数据、云解读计算增量
def paragraph_1292 : Clause :=
  clause 1292 "@1292" "54119538678e1cd5" [
    express .provider .ban .user [.«上传增量健康数据», .«云解读计算增量»] { required := [.«健康云同步已关»] }]

-- 限制 · 健康云同步已关时，用户对应的效果为设备语音查询播报屏显受限
def paragraph_1345 : Clause :=
  clause 1345 "@1345" "dbaec8aadeb41425" [
    express .user .effect .provider [.«设备语音查询播报屏显受限»] { required := [.«健康云同步已关»] },
    express .provider .effect .user [.«语音拒答引导开云服务»] { required := [.«健康云同步已关», .«发出相关语音指令»] }]

-- 展示 · 健康云同步已关且有历史本地缓存时，平台对应的效果为展示缓存历史
def paragraph_1431 : Clause :=
  clause 1431 "@1431" "4353e5e9752b4725" [
    express .provider .effect .user [.«展示缓存历史»] { required := [.«健康云同步已关», .«有历史本地缓存»] },
    express .provider .effect .user [.«历史兜底或空»]
      { required := [.«健康云同步已关»],
        excluded := [.«有历史本地缓存»] },
    express .provider .effect .user [.«增量兜底或空»] { required := [.«健康云同步已关»] }]

-- 清除 · 用户可在数据云同步清除个人云端数据
def paragraph_1496 : Clause :=
  clause 1496 "@1496" "9a9021e2dc05f4c5" [
    express .user .permission .provider [.«在数据云同步清除个人云端数据»],
    express .provider .effect .user [.«红色高亮标识»],
    express .provider .duty .user [.«清除账号全部运动健康云数据并关同步»]
      { required := [.«选择清除个人云端数据», .«二次确认清除»] }]
    (needs := ["第六节"])

-- 注销 · 已注销账号时，平台应删除或匿名化健康数据
def paragraph_1618 : Clause :=
  clause 1618 "@1618" "4d08012220457baf" [
    express .provider .duty .user [.«删除或匿名化健康数据»] { required := [.«已注销账号»] }]

def agreement : Agreement where
  version := "alibaba-qwenwear-cloudhealth-cn-86de532a4cae620b"
  operator := "千问AI穿戴服务提供者（主协议及穿戴隐私政策所引）"
  clauses := [
    paragraph_38, paragraph_80, paragraph_166, paragraph_295,
    paragraph_421, paragraph_525, paragraph_555, paragraph_574,
    paragraph_631, paragraph_679, paragraph_724, paragraph_764,
    paragraph_808, paragraph_920, paragraph_1028, paragraph_1068,
    paragraph_1106, paragraph_1193, paragraph_1227, paragraph_1292,
    paragraph_1345, paragraph_1431, paragraph_1496, paragraph_1618]

end Lean4Terms.Corporations.Alibaba.QwenWear.CN.CloudHealth.Observed20261220H86de532a
