import Lean4Terms.Domains.Terms.Agreement

namespace Lean4Terms.Corporations.Alibaba.Youku.CN.Rights.Effective20261013H2d429c9d

open Lean4Terms.Agreements

-- 产品权利 · 排除优酷另行声明时，相关主体对应的效果为享有官方产品技术软件数据等权利
def paragraph_51 : Clause :=
  clause 51 "@51" "067cabceb2e261af" [
    express .group .effect .provider [.«享有官方产品技术软件数据等权利»] { excluded := [.«优酷另行声明»] },
    express .anyone .possibility .provider [.«侵犯优酷及关联方权利»]
      { required := [.«已擅自使用»],
        excluded := [.«优酷或关联方事先许可»] },
    express .group .duty .provider [.«追究侵权者责任»] { required := [.«成立侵权»] },
    express .anyone .duty .provider [.«事先取得优酷或关联方许可»] { required := [.«需要使用官方材料»] }]

-- 限制 · 排除优酷或关联方许可时，任何人不得扫描探测优酷系统、擅自获取使用任何站内内容含自动及模拟操作
def paragraph_321 : Clause :=
  clause 321 "@321" "0126ee119165b62b" [
    express .anyone .ban .provider [.«扫描探测优酷系统», .«擅自获取使用任何站内内容含自动及模拟操作»]
      { excluded := [.«优酷或关联方许可»] } (ways := [.direct, .authorize, .assist])]

-- 判断 · 平台对应的效果为无法预先实时逐一审核商品服务信息及品质合法真实性等
def paragraph_478 : Clause :=
  clause 478 "@478" "e0c980db47b352c0" [
    express .provider .effect .user [.«无法预先实时逐一审核商品服务信息及品质合法真实性等»],
    express .user .duty .provider [.«审慎判断»]]

-- 用户内容 · 发布分享评论图像等时，用户对应的效果为发布内容仅代表用户个人观点
def paragraph_581 : Clause :=
  clause 581 "@581" "a7605ac704d3b5e2" [
    express .user .effect .provider [.«发布内容仅代表用户个人观点»] { required := [.«发布分享评论图像等»] },
    express .user .liability .provider [.«发布法律责任»] { required := [.«发布分享评论图像等»] }]

-- 投诉 · 权利人认为被侵权时，用户可经知识产权平台投诉
def paragraph_660 : Clause :=
  clause 660 "@660" "a52951bd489bde8e" [
    express .user .permission .provider [.«经知识产权平台投诉»] { required := [.«权利人认为被侵权»] },
    express .provider .duty .user [.«依法依规及时处理»]
      { required := [.«收到权利人合格通知»] }]
    (needs := ["知识产权声明", "平台规则"])

-- 代理 · 第三方智能体或自动化程序，排除事先明确书面许可时，第三方不得访问调用操作产品服务
def paragraph_813 : Clause :=
  clause 813 "@813" "d5a12c664b494cfa" [
    express .external .ban .provider [.«访问调用操作产品服务»]
      { required := [.«第三方智能体或自动化程序»],
        excluded := [.«事先明确书面许可»] },
    express .external .ban .provider [.«访问调用操作产品服务»]
      { required := [.«第三方智能体或自动化程序»],
        excluded := [.«完成必要安全合规评估»] },
    express .external .ban .provider [.«伪装或隐匿身份授权», .«规避突破校验和安全措施»]
      { required := [.«第三方智能体或自动化程序»] },
    express .external .duty .provider [.«如实响应配合»] { required := [.«第三方智能体或自动化程序», .«触发安全校验»] },
    express .provider .power .user [.«采取必要技术限制和风险处置», .«依法追责追损»]
      { required := [.«漠视并违反前述要求»] }]
    (needs := ["平台协议及规则"])

def agreement : Agreement where
  version := "alibaba-youku-rights-cn-2d429c9d8a926273"
  operator := "优酷及其关联公司"
  clauses := [
    paragraph_51, paragraph_321, paragraph_478, paragraph_581,
    paragraph_660, paragraph_813]

end Lean4Terms.Corporations.Alibaba.Youku.CN.Rights.Effective20261013H2d429c9d
