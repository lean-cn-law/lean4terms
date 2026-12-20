import Lean4Terms.Domains.Terms.Agreement

namespace Lean4Terms.Corporations.Alibaba.QwenWork.CN.NotesFeedback.Effective20260814H1418bae0

open Lean4Terms.Agreements

-- 同意 · 首句原文写个人信息手机，按后续明确收用授权处理
def paragraph_92 : Clause :=
  clause 92 "1" "07e0e8df5714b78d" [
    express .parties .effect .provider [.«适用AI听记原闪记及QwenNote反馈»],
    express .user .effect .provider [.«了解并授权按规则收用»] { required := [.«同意反馈规则»] },
    express .user .duty .provider [.«功能使用前读懂同意特别是加粗部分»]]

-- 范围 · 双方对应的效果为本规则管反馈内容目的范围方式通用事项依两端政策
def paragraph_335 : Clause :=
  clause 335 "2" "3a34ddb09336360d" [
    express .parties .effect .provider [.«本规则管反馈内容目的范围方式通用事项依两端政策»]]
    (needs := ["钉钉隐私权政策@ADPZ", "QwenNote隐私政策@AQWNP"])

-- 转录 · 用户可会议单录硬件或上传音视频转写
def paragraph_511 : Clause :=
  clause 511 "@511" "170bafbf53406454" [
    express .user .permission .provider [.«会议单录硬件或上传音视频转写»]]

-- 建议 · 点击负面反馈时，平台应在页面询问优化建议
def paragraph_569 : Clause :=
  clause 569 "@569" "fa163eb7ac5f7002" [
    express .provider .duty .user [.«在页面询问优化建议»] { required := [.«点击负面反馈»] }]

-- 优化 · 主动选择服务优化且同意反馈规则时，平台对应的效果为依第三条处理个人信息供听记质量优化
def paragraph_603 : Clause :=
  clause 603 "@603" "618bbaaffb904e29" [
    express .provider .effect .user [.«依第三条处理个人信息供听记质量优化»] { required := [.«主动选择服务优化», .«同意反馈规则»] }]

-- 统计 · 点击正面反馈或点击负面反馈，排除主动选择服务优化时，平台应只作匿名统计
def paragraph_654 : Clause :=
  clause 654 "@654" "a10fbd66dba268e2" [
    express .provider .duty .user [.«只作匿名统计»]
      { alternatives := [.«点击正面反馈», .«点击负面反馈»],
        excluded := [.«主动选择服务优化»] },
    express .provider .ban .user [.«使用听记内容优化服务»]
      { alternatives := [.«点击正面反馈», .«点击负面反馈»],
        excluded := [.«主动选择服务优化»] },
    express .user .advice .provider [.«不提交反馈»] { required := [.«不愿反馈用于统计»] }]

-- 资料 · 使用听记优化服务时，用户应授权所选转录修改音视频会议及参与人发起人标识设备参数如有
def paragraph_754 : Clause :=
  clause 754 "@754" "c2f6f002148a178d" [
    express .user .duty .provider [.«授权所选转录修改音视频会议及参与人发起人标识设备参数如有»] { required := [.«使用听记优化服务»] },
    express .provider .effect .user [.«隐私安全前提下优化服务», .«自行或委托合作模型方经模型处理»]
      { required := [.«使用听记优化服务», .«主动授权听记优化»] },
    express .parties .effect .provider [.«不影响钉钉听记其他功能»]
      { excluded := [.«主动授权听记优化»] }] (sources := [603])

-- 企业 · 属企业控制数据或员工相关信息时，用户被建议参见委托处理协议
def paragraph_957 : Clause :=
  clause 957 "@957" "a56fce9b823c975e" [
    express .user .advice .provider [.«参见委托处理协议»]
      { required := [.«属企业控制数据或员工相关信息»] }]
    (needs := ["委托处理协议@ADDP"])

-- 保护 · 平台应依法落实等保依本规则及相应政策收用存护
def paragraph_1049 : Clause :=
  clause 1049 "@1049" "46313fe39c0876a4" [
    express .provider .duty .user [.«依法落实等保依本规则及相应政策收用存护»]]
    (needs := ["钉钉隐私权政策@ADPZ", "QwenNote隐私政策@AQWNP"])

def agreement : Agreement where
  version := "alibaba-qwenwork-notesfeedback-cn-1418bae09edbc812"
  operator := "钉钉科技有限公司、钉钉（中国）信息技术有限公司"
  clauses := [
    paragraph_92, paragraph_335, paragraph_511, paragraph_569,
    paragraph_603, paragraph_654, paragraph_754, paragraph_957,
    paragraph_1049]

end Lean4Terms.Corporations.Alibaba.QwenWork.CN.NotesFeedback.Effective20260814H1418bae0
