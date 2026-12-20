import Lean4Terms.Domains.Terms.Agreement

namespace Lean4Terms.Corporations.Alibaba.QwenNote.CN.Legal.Effective20261010Hd64192b4

open Lean4Terms.Agreements

-- 日期 · 2026年10月10日生效
def paragraph_41 : Clause :=
  clause 41 "@41" "2df12a32ea7924a9" [] (reason := "2026年10月10日生效")

-- 权属 · 双方对应的效果为应用及相关产品技术信息等知识产权归两公司及关联方
def paragraph_69 : Clause :=
  clause 69 "@69" "dd264746046ada79" [
    express .parties .effect .provider [.«应用及相关产品技术信息等知识产权归两公司及关联方»],
    express .anyone .ban .provider [.«复制转载商用或其他使用上述权利内容»] { excluded := [.«平台书面许可»] }]

-- 限制 · 排除平台书面许可时，任何人不得扫描探测系统或以自动模拟等方式获取复制传播应用内容
def paragraph_255 : Clause :=
  clause 255 "1" "609ef5af6533c899" [
    express .anyone .ban .provider [.«扫描探测系统或以自动模拟等方式获取复制传播应用内容»] { excluded := [.«平台书面许可»] }]

-- 评估 · 比较要求同时具备书面许可与评估和仅就许可理解否定范围两读
def paragraph_336 : Clause :=
  clause 336 "2" "cec99e35cb21452f" [
    express .external .ban .provider [.«以第三方智能体或自动程序访问调用操作»]
      { excluded := [.«平台书面许可»] } (reading := .bothChecks),
    express .external .ban .provider [.«以第三方智能体或自动程序访问调用操作»]
      { excluded := [.«完成必要安全合规评估»] } (reading := .bothChecks),
    express .external .ban .provider [.«以第三方智能体或自动程序访问调用操作»]
      { excluded := [.«平台书面许可»] } (reading := .writtenException),
    express .provider .effect .user [.«未授权第三方智能体经屏幕自动化操作»],
    express .parties .effect .provider [.«对第三方智能体操作声明规则的拒绝自发布起长期有效»]]

-- 正常 · 双方对应的效果为上述限制不影响本人正常下载注册使用
def paragraph_522 : Clause :=
  clause 522 "3" "1e0187d35afe45b3" [
    express .parties .effect .provider [.«上述限制不影响本人正常下载注册使用»]]

-- 身份 · 任何人不得隐匿或伪装身份访问、绕过突破人机校验
def paragraph_551 : Clause :=
  clause 551 "4" "2aa987c8cedd8170" [
    express .anyone .ban .provider [.«隐匿或伪装身份访问», .«绕过突破人机校验»],
    express .anyone .duty .provider [.«如实配合»] { required := [.«触发人机校验»] }]

-- 内容 · 用户承担的责任为对自行上传生成的录音转写等承担相关法律责任
def paragraph_620 : Clause :=
  clause 620 "1@620" "0119747fade919c3" [
    express .user .liability .provider [.«对自行上传生成的录音转写等承担相关法律责任»],
    express .provider .effect .user [.«不事前审查用户内容»],
    express .parties .effect .provider [.«分享存储不表认可观点或真实性»]]

-- 反馈 · 认为内容侵害自身权益时，任何人可经协议反馈渠道或官方联系方式投诉
def paragraph_706 : Clause :=
  clause 706 "2@706" "3efb50851a4e408a" [
    express .anyone .permission .provider [.«经协议反馈渠道或官方联系方式投诉»] { required := [.«认为内容侵害自身权益»] },
    express .provider .duty .user [.«依法处理»]
      { required := [.«核实后»] }]
    (needs := ["QwenNote服务协议@AQWN"])

-- 处置 · 违规访问调用操作时，平台有权技术限制风险处置及依法追责索赔
def paragraph_791 : Clause :=
  clause 791 "@791" "98f48d17ec8cb05b" [
    express .provider .power .user [.«技术限制风险处置及依法追责索赔»] { required := [.«违规访问调用操作»] }]

def agreement : Agreement where
  version := "alibaba-qwennote-legal-cn-d64192b437fe318d"
  operator := "钉钉（中国）信息技术有限公司及钉钉科技有限公司，权利归属段另列关联公司"
  clauses := [
    paragraph_41, paragraph_69, paragraph_255, paragraph_336,
    paragraph_522, paragraph_551, paragraph_620, paragraph_706,
    paragraph_791]

end Lean4Terms.Corporations.Alibaba.QwenNote.CN.Legal.Effective20261010Hd64192b4
