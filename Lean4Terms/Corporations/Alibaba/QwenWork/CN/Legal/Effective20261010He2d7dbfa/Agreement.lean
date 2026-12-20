import Lean4Terms.Domains.Terms.Agreement

namespace Lean4Terms.Corporations.Alibaba.QwenWork.CN.Legal.Effective20261010He2d7dbfa

open Lean4Terms.Agreements

-- 范围 · 双方对应的效果为两家钉钉提供办公系列且关联公司依阿里最新上市年报
def paragraph_54 : Clause :=
  clause 54 "@54" "4e410cbe43066006" [
    express .parties .effect .provider [.«两家钉钉提供办公系列且关联公司依阿里最新上市年报»]]
    (needs := ["阿里巴巴集团控股有限公司最新年报"])

-- 权属 · 排除另有声明时，双方对应的效果为官方产品技术程序数据等权利归平台或关联方
def paragraph_252 : Clause :=
  clause 252 "@252" "1524c34e3e5b10f5" [
    express .parties .effect .provider [.«官方产品技术程序数据等权利归平台或关联方»] { excluded := [.«另有声明»] },
    express .anyone .possibility .provider [.«侵犯平台关联方权利»]
      { required := [.«擅用内容»],
        excluded := [.«平台或关联方事先许可»] },
    express .provider .effect .user [.«追究侵权者责任»] { required := [.«侵犯平台关联方权利»] }]

-- 商标 · 双方对应的效果为中英文名称系列标记系商标或申请
def paragraph_444 : Clause :=
  clause 444 "@444" "eda7e0e80063eb60" [
    express .parties .effect .provider [.«中英文名称系列标记系商标或申请»],
    express .anyone .duty .provider [.«使用前获平台或关联方书面授权»] { required := [.«使用办公标志»] }]

-- 获取 · 排除平台或关联方许可时，任何人不得扫描探测系统或以自动方式等擅取用内容
def paragraph_571 : Clause :=
  clause 571 "@571" "103134acc8ea9571" [
    express .anyone .ban .provider [.«扫描探测系统或以自动方式等擅取用内容»]
      { excluded := [.«平台或关联方许可»] } (ways := [.direct, .authorize, .assist])]

-- 访问 · 书面许可同时出现在条件与例外，分别检查是否还须评估
def paragraph_730 : Clause :=
  clause 730 "@730" "a97de96726814e81" [
    express .external .ban .provider [.«以第三方智能体或自动程序访问调用操作»]
      { excluded := [.«依协议用平台提供允许方式能力», .«事前明确书面许可»] } (reading := .bothChecks),
    express .external .ban .provider [.«以第三方智能体或自动程序访问调用操作»]
      { excluded := [.«依协议用平台提供允许方式能力», .«完成必要安全合规评估»] } (reading := .bothChecks),
    express .external .ban .provider [.«以第三方智能体或自动程序访问调用操作»]
      { excluded := [.«依协议用平台提供允许方式能力», .«平台事先书面许可»] } (reading := .writtenException),
    express .external .ban .provider [.«隐匿伪装身份或授权», .«规避突破校验或安全措施»]
      { required := [.«第三方智能体或自动程序»] },
    express .external .duty .provider [.«如实配合»] { required := [.«第三方智能体或自动程序», .«触发安全校验»] },
    express .provider .power .user [.«采取技术限制或风险处置», .«追责索赔»]
      { required := [.«漠视并违反要求»] }]
    (needs := ["千问办公服务协议@AQWO"])

-- 责任 · 提供上传材料，排除相关文本另约时，用户承担的责任为自担提供上传信息法律责任
def paragraph_1322 : Clause :=
  clause 1322 "@1322" "2ed1ae7a1050249e" [
    express .user .liability .provider [.«自担提供上传信息法律责任»]
      { required := [.«提供上传材料»],
        excluded := [.«相关文本另约»] },
    express .provider .duty .user [.«在相关协议法律文本明确»] { required := [.«责任另约»] }]

-- 转载 · 平台声明免于承担认可转载观点或已证实真实
def paragraph_1463 : Clause :=
  clause 1463 "@1463" "f6817abfb0584a1b" [
    express .provider .disclaimer .user [.«认可转载观点或已证实真实»],
    express .anyone .permission .provider [.«经指定渠道反馈投诉»] { alternatives := [.«转载虚假», .«转载涉嫌侵权»] },
    express .provider .duty .user [.«及时核实依法处理»] { required := [.«收到转载反馈投诉»] }]

-- 权利 · 知产权利人认为侵权时，任何人可经公布渠道发书面通知
def paragraph_1598 : Clause :=
  clause 1598 "@1598" "8dd181d51778e3b5" [
    express .anyone .permission .provider [.«经公布渠道发书面通知»] { required := [.«知产权利人认为侵权»] },
    express .provider .duty .user [.«依法尽快处理»] { required := [.«收到知产权利人合格通知»] }]

def agreement : Agreement where
  version := "alibaba-qwenwork-legal-cn-e2d7dbfa7c4e60c3"
  operator := "钉钉科技有限公司、钉钉（中国）信息技术有限公司"
  clauses := [
    paragraph_54, paragraph_252, paragraph_444, paragraph_571,
    paragraph_730, paragraph_1322, paragraph_1463, paragraph_1598]

end Lean4Terms.Corporations.Alibaba.QwenWork.CN.Legal.Effective20261010He2d7dbfa
