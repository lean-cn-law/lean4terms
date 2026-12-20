import Lean4Terms.Domains.Terms.Agreement

namespace Lean4Terms.Corporations.Alibaba.QwenNote.CN.AfterSales.Observed20261220Hb341cf86

open Lean4Terms.Agreements

-- 总览 · 总览无理由退货是独立安排或仍待其他细则核验，详细质量退货条件分开看
def paragraph_189 : Clause :=
  clause 189 "@189" "87711f7a55f8ddf1" [
    express .provider .effect .user [.«概述列七天无理由退货十五天质量换货一年保修»] { required := [.«境内销售的QwenNoteA2»] },
    express .user .permission .provider [.«七天内无理由退货»]
      { required := [.«境内销售的QwenNoteA2», .«总览七天内»] } (reading := .independentReturn),
    express .user .advice .provider [.«联系售后»] { required := [.«有疑问»] }]

-- 退货 · 境内销售的QwenNoteA2且签收次日起七日内出现故障或质量问题时，平台应排查质量问题
def paragraph_395 : Clause :=
  clause 395 "@395" "e885eef34bfea79b" [
    express .provider .duty .user [.«排查质量问题»]
      { required := [.«境内销售的QwenNoteA2», .«签收次日起七日内出现故障或质量问题»] },
    express .provider .duty .user [.«免费退货»]
      { required := [.«境内销售的QwenNoteA2», .«签收次日起七日内出现故障或质量问题», .«技术支持确认非人为质量问题»] }]

-- 换货 · 境内销售的QwenNoteA2且签收次日起十五日内出现故障或质量问题时，平台应排查质量问题
def paragraph_774 : Clause :=
  clause 774 "@774" "a1c8e81dfb7812df" [
    express .provider .duty .user [.«排查质量问题»]
      { required := [.«境内销售的QwenNoteA2», .«签收次日起十五日内出现故障或质量问题»] },
    express .provider .duty .user [.«免费换货»]
      { required := [.«境内销售的QwenNoteA2», .«签收次日起十五日内出现故障或质量问题», .«技术支持确认非人为质量问题»] }]

-- 保修 · 境内销售的QwenNoteA2且一年保修内出现故障或质量问题时，平台应排查质量问题
def paragraph_1145 : Clause :=
  clause 1145 "@1145" "690d46a205c8e278" [
    express .provider .duty .user [.«排查质量问题»]
      { required := [.«境内销售的QwenNoteA2», .«一年保修内出现故障或质量问题»] },
    express .provider .duty .user [.«免费换良品»]
      { required := [.«境内销售的QwenNoteA2», .«一年保修内出现故障或质量问题», .«技术支持确认非人为质量问题»] }]

-- 联系 · 第一步联系售后
def paragraph_1519 : Clause :=
  clause 1519 "@1519" "1327dc772f56b083" [] (reason := "第一步联系售后")

-- 提交 · 境内销售的QwenNoteA2时，用户可热线或帮助反馈提交问题
def paragraph_1539 : Clause :=
  clause 1539 "@1539" "fb05cc293749466f" [
    express .user .permission .provider [.«热线或帮助反馈提交问题»]
      { required := [.«境内销售的QwenNoteA2»] }] (sources := [1519])

-- 寄送 · 第二步寄回
def paragraph_1636 : Clause :=
  clause 1636 "@1636" "f0539a67f5918002" [] (reason := "第二步寄回")

-- 凭据 · 寄回产品时，用户应按指引寄回并提供清单物流号
def paragraph_1657 : Clause :=
  clause 1657 "@1657" "a573f749871d5c10" [
    express .user .duty .provider [.«按指引寄回并提供清单物流号»] { required := [.«寄回产品»] }] (sources := [1636])

-- 检测 · 第三步检测
def paragraph_1759 : Clause :=
  clause 1759 "@1759" "c0b11dfe975cacf5" [] (reason := "第三步检测")

-- 时间 · 售后完成检测时，平台应反馈方案及预计时间
def paragraph_1774 : Clause :=
  clause 1774 "@1774" "54f885b6e8d2f3e3" [
    express .provider .duty .user [.«反馈方案及预计时间»] { required := [.«售后完成检测»] }] (sources := [1759])

-- 完成 · 第四步寄还
def paragraph_1875 : Clause :=
  clause 1875 "@1875" "7eb4f0680bbb32b7" [] (reason := "第四步寄还")

-- 寄还 · 维修或换货完成时，平台应寄回产品
def paragraph_1900 : Clause :=
  clause 1900 "@1900" "264cf650781f285c" [
    express .provider .duty .user [.«寄回产品»] { required := [.«维修或换货完成»] },
    express .user .permission .provider [.«随时咨询进度»]] (sources := [1875])

-- 售后 · 售后电话渠道
def paragraph_2026 : Clause :=
  clause 2026 "@2026" "fa1bd2babd9b861d" [] (reason := "售后电话渠道")

-- 时间 · 平台对应的效果为工作日北京时间九至十八时热线
def paragraph_2059 : Clause :=
  clause 2059 "@2059" "61d4ff788e53a260" [
    express .provider .effect .user [.«工作日北京时间九至十八时热线»]] (sources := [2026])

-- 问题 · 用户可经千问办公客服咨询A2问题
def paragraph_2162 : Clause :=
  clause 2162 "@2162" "8e20452dec445469" [
    express .user .permission .provider [.«经千问办公客服咨询A2问题»]]

-- 帮助 · 用户可查阅帮助中心服务等说明
def paragraph_2268 : Clause :=
  clause 2268 "@2268" "4faa26fce808e3b1" [
    express .user .permission .provider [.«查阅帮助中心服务等说明»]]

-- 备份 · 用户被建议申请售后前备份个人数据
def paragraph_2394 : Clause :=
  clause 2394 "@2394" "62a7661fd39b30be" [
    express .user .advice .provider [.«申请售后前备份个人数据»],
    express .user .possibility .provider [.«维修造成数据丢失»]]

-- 齐套 · 退货时，用户应连同配件包装附件赠品一并退回
def paragraph_2484 : Clause :=
  clause 2484 "@2484" "99d2f1852176e6dd" [
    express .user .duty .provider [.«连同配件包装附件赠品一并退回»] { required := [.«退货»] }]

-- 范围 · 境内销售的QwenNoteA2时，双方对应的效果为适用售后说明
def paragraph_2589 : Clause :=
  clause 2589 "@2589" "3cb238c689137b5a" [
    express .parties .effect .provider [.«适用售后说明»] { required := [.«境内销售的QwenNoteA2»] }]

-- 留存 · 询问无留存如何实现转写纪要
def paragraph_2723 : Clause :=
  clause 2723 "@2723" "c5c7b86d57754709" [] (reason := "询问无留存如何实现转写纪要")

-- 录音 · 境内销售的QwenNoteA2时，平台对应的效果为音频不落盘且实时流式处理生成文字纪要随即删除设备云端均不保留
def paragraph_2785 : Clause :=
  clause 2785 "@2785" "bb6e7164729ea111" [
    express .provider .effect .user [.«音频不落盘且实时流式处理生成文字纪要随即删除设备云端均不保留»]
      { required := [.«境内销售的QwenNoteA2»] }] (sources := [2723])

-- 语言 · 境内销售的QwenNoteA2时，平台对应的效果为称实时翻译一百二十种同传七十九种及中文方言三十多种
def paragraph_3026 : Clause :=
  clause 3026 "@3026" "69a4f20a377134b5" [
    express .provider .effect .user [.«称实时翻译一百二十种同传七十九种及中文方言三十多种»]
      { required := [.«境内销售的QwenNoteA2»] }]

-- 安全 · 境内销售的QwenNoteA2时，平台对应的效果为传输存储加密个人与企业数据隔离声纹仅标人
def paragraph_3236 : Clause :=
  clause 3236 "@3236" "128a44a62090f029" [
    express .provider .effect .user [.«传输存储加密个人与企业数据隔离声纹仅标人»] { required := [.«境内销售的QwenNoteA2»] }]

-- 助手 · 境内销售的QwenNoteA2时，平台可能自动整理纪要创日程管待办发消息及调研分析
def paragraph_3469 : Clause :=
  clause 3469 "@3469" "b8972e1f148c53fa" [
    express .provider .possibility .user [.«自动整理纪要创日程管待办发消息及调研分析»]
      { required := [.«境内销售的QwenNoteA2»] }]

def agreement : Agreement where
  version := "alibaba-qwennote-aftersales-cn-b341cf86e8c59aba"
  operator := "QwenNote 售后页。仅按在中国大陆销售的 QwenNote A2 核对"
  clauses := [
    paragraph_189, paragraph_395, paragraph_774, paragraph_1145,
    paragraph_1519, paragraph_1539, paragraph_1636, paragraph_1657,
    paragraph_1759, paragraph_1774, paragraph_1875, paragraph_1900,
    paragraph_2026, paragraph_2059, paragraph_2162, paragraph_2268,
    paragraph_2394, paragraph_2484, paragraph_2589, paragraph_2723,
    paragraph_2785, paragraph_3026, paragraph_3236, paragraph_3469]

end Lean4Terms.Corporations.Alibaba.QwenNote.CN.AfterSales.Observed20261220Hb341cf86
