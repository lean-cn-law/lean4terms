import Lean4Terms.Domains.Terms.Agreement

namespace Lean4Terms.Corporations.Alibaba.DingTalk.US.MinutesFeedback.Effective20250821H509b1db1

open Lean4Terms.Agreements

-- 日期 · 2025年8月21日生效
def paragraph_102 : Clause :=
  clause 102 "@102" "31eff762ac9b7913" [] (reason := "2025年8月21日生效")

-- 同意 · 双方对应的效果为适用钉钉听记原闪记反馈
def paragraph_157 : Clause :=
  clause 157 "1.1" "858b05baf630cbbc" [
    express .parties .effect .provider [.«适用钉钉听记原闪记反馈»],
    express .user .effect .provider [.«了解并授权按规则收用»] { required := [.«同意反馈规则»] },
    express .user .duty .provider [.«功能使用前读懂同意特别是加粗部分»]]

-- 语言 · 语言版本不一致时，双方适用顺序为简体中文优先
def paragraph_971 : Clause :=
  clause 971 "1.1@971" "511e3e5f52cd058e" [
    express .parties .priority .provider [.«简体中文优先»]
      { required := [.«语言版本不一致»] }
      (takesPriority := ["第1部分多语声明"])]
    (needs := ["第1部分多语声明"])

-- 范围 · 双方对应的效果为反馈功能内容收用目的范围方式依本规则其余依钉钉政策
def paragraph_1157 : Clause :=
  clause 1157 "1.2" "631c43af65c6faaa" [
    express .parties .effect .provider [.«反馈功能内容收用目的范围方式依本规则其余依钉钉政策»]] (needs := ["钉钉隐私权政策@ADPC"])

-- 建议 · 用户可会议单录或上传音视频转写
def paragraph_1889 : Clause :=
  clause 1889 "@1889" "eeffbd3287c89f39" [
    express .user .permission .provider [.«会议单录或上传音视频转写»],
    express .provider .duty .user [.«在页面询问优化建议»] { required := [.«点击负面反馈»] },
    express .provider .effect .user [.«依第三条处理个人信息供听记质量优化»] { required := [.«主动选择服务优化», .«同意反馈规则»] }]

-- 统计 · 点击正面反馈或点击负面反馈，排除主动选择服务优化时，平台应只作匿名统计
def paragraph_2518 : Clause :=
  clause 2518 "@2518" "85001cbdeddfce7e" [
    express .provider .duty .user [.«只作匿名统计»]
      { alternatives := [.«点击正面反馈», .«点击负面反馈»],
        excluded := [.«主动选择服务优化»] },
    express .provider .ban .user [.«使用听记内容优化服务»]
      { alternatives := [.«点击正面反馈», .«点击负面反馈»],
        excluded := [.«主动选择服务优化»] },
    express .user .advice .provider [.«不提交反馈»] { required := [.«不愿反馈用于统计»] }]

-- 资料 · 使用听记优化服务时，用户应授权所选听记转录音视频会议及参与人发起人标识设备参数
def paragraph_2900 : Clause :=
  clause 2900 "@2900" "fda17fbb7424d43a" [
    express .user .duty .provider [.«授权所选听记转录音视频会议及参与人发起人标识设备参数»] { required := [.«使用听记优化服务»] },
    express .provider .effect .user [.«隐私安全前提下优化服务», .«自行或委托合作模型方经模型处理»]
      { required := [.«使用听记优化服务», .«主动授权听记优化»] },
    express .parties .effect .provider [.«不影响钉钉听记其他功能»]
      { excluded := [.«主动授权听记优化»] }] (sources := [1889])

-- 企业 · 属企业控制数据或员工相关信息时，用户被建议参见委托处理协议
def paragraph_3616 : Clause :=
  clause 3616 "@3616" "bc054ff4bb3b6a41" [
    express .user .advice .provider [.«参见委托处理协议»]
      { required := [.«属企业控制数据或员工相关信息»] }]
    (needs := ["委托处理协议@ADDP"])

-- 保护 · 平台应依法落实等保依本规则及相应政策收用存护
def paragraph_3952 : Clause :=
  clause 3952 "@3952" "0f50f3efbb99ce37" [
    express .provider .duty .user [.«依法落实等保依本规则及相应政策收用存护»]] (needs := ["钉钉隐私权政策@ADPC"])

def agreement : Agreement where
  version := "alibaba-dingtalk-minutesfeedback-us-509b1db1be50a7bb"
  operator := "Dingding Technology Co., Ltd. 与 DingTalk (China) Information Technology Co., Ltd."
  clauses := [
    paragraph_102, paragraph_157, paragraph_971, paragraph_1157,
    paragraph_1889, paragraph_2518, paragraph_2900, paragraph_3616,
    paragraph_3952]

end Lean4Terms.Corporations.Alibaba.DingTalk.US.MinutesFeedback.Effective20250821H509b1db1
