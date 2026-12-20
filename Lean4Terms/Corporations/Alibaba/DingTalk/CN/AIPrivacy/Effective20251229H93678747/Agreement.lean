import Lean4Terms.Domains.Terms.Agreement

namespace Lean4Terms.Corporations.Alibaba.DingTalk.CN.AIPrivacy.Effective20251229H93678747

open Lean4Terms.Agreements

-- 同意 · 同意AI信息规则时，用户对应的效果为表示了解并授权对应收用
def paragraph_88 : Clause :=
  clause 88 "1" "f71f2ecd9634b503" [
    express .user .effect .provider [.«表示了解并授权对应收用»] { required := [.«同意AI信息规则»] },
    express .user .duty .provider [.«使用前理解同意尤其加粗内容»]]

-- 通用 · 双方对应的效果为一般事项及未尽内容适用钉钉隐私权政策
def paragraph_301 : Clause :=
  clause 301 "2" "a830c9b3bae50e47" [
    express .parties .effect .provider [.«一般事项及未尽内容适用钉钉隐私权政策»]] (needs := ["钉钉隐私权政策@ADPZ"])

-- 范围 · 双方对应的效果为含助理表格搜问应用和听记等标AI功能
def paragraph_516 : Clause :=
  clause 516 "1@516" "bce18598d99f06dc" [
    express .parties .effect .provider [.«含助理表格搜问应用和听记等标AI功能»],
    express .provider .power .user [.«单方改名或新增»]]

-- 外部 · 经炼丹炉自建AI或经炼丹炉委托定制AI或市场第三方AI时，双方对应的效果为本规则不适用
def paragraph_662 : Clause :=
  clause 662 "2@662" "11e69fe632e78e46" [
    express .parties .effect .provider [.«本规则不适用»]
      { alternatives := [.«经炼丹炉自建AI», .«经炼丹炉委托定制AI», .«市场第三方AI»] },
    express .provider .effect .user [.«仅提供第三方模型准入适配»]
      { alternatives := [.«经炼丹炉自建AI», .«经炼丹炉委托定制AI»] },
    express .provider .effect .user [.«仅提供上架分发»] { required := [.«市场第三方AI»] },
    express .parties .priority .provider [.«第三方服务协议隐私依交互所示提供方规则»]
      { alternatives := [.«经炼丹炉自建AI», .«经炼丹炉委托定制AI», .«市场第三方AI»] }
      (takesPriority := ["第二章第2项"])]
    (needs := ["第二章第2项", "炼丹炉协议@ADLA", "第三方条款"])

-- 授权 · 使用钉钉AI时，用户应授权收用以下信息
def paragraph_1011 : Clause :=
  clause 1011 "@1011" "c1dbef3f8dfe7883" [
    express .user .duty .provider [.«授权收用以下信息»] { required := [.«使用钉钉AI»] }]

-- 信息 · 双方对应的效果为输入含主动输入选定指令对话文档媒体记忆会议审批第三方等
def paragraph_1040 : Clause :=
  clause 1040 "1@1040" "eda1aeb938d2ffb2" [
    express .parties .effect .provider [.«输入含主动输入选定指令对话文档媒体记忆会议审批第三方等»],
    express .provider .possibility .user [.«据输入经模型返回生成物任务结果»]] (sources := [1011])

-- 处理 · 平台对应的效果为自行或委托合作模型方处理输入返回输出
def paragraph_1215 : Clause :=
  clause 1215 "2@1215" "6c3d31bc3177157a" [
    express .provider .effect .user [.«自行或委托合作模型方处理输入返回输出»],
    express .provider .ban .user [.«输入用于模型训练优化»],
    express .provider .effect .user [.«已要求受托模型方不得用输入训练优化»],
    express .external .ban .user [.«输入用于模型训练优化»] { required := [.«受托模型提供方»] }] (sources := [1040])

-- 委托 · 受托处理AI组织控制数据时，平台应仅根据组织管理员操作指令及最终用户主动输入等处理供AI输入输出
def paragraph_1328 : Clause :=
  clause 1328 "3" "0877c831ae15b58f" [
    express .provider .duty .user [.«仅根据组织管理员操作指令及最终用户主动输入等处理供AI输入输出»]
      { required := [.«受托处理AI组织控制数据»] }]
    (needs := ["委托处理协议@ADDP"])

-- 保护 · 平台应依法落实等保依规则及政策收用存护
def paragraph_1685 : Clause :=
  clause 1685 "3@1685" "1c019b4accc61f88" [
    express .provider .duty .user [.«依法落实等保依规则及政策收用存护»]] (needs := ["钉钉隐私权政策@ADPZ"])

def agreement : Agreement where
  version := "alibaba-dingtalk-aiprivacy-cn-93678747eee32374"
  operator := "钉钉科技有限公司、钉钉（中国）信息技术有限公司"
  clauses := [
    paragraph_88, paragraph_301, paragraph_516, paragraph_662,
    paragraph_1011, paragraph_1040, paragraph_1215, paragraph_1328,
    paragraph_1685]

end Lean4Terms.Corporations.Alibaba.DingTalk.CN.AIPrivacy.Effective20251229H93678747
