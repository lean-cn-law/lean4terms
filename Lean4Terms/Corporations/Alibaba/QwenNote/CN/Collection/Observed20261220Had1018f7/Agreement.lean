import Lean4Terms.Domains.Terms.Agreement

namespace Lean4Terms.Corporations.Alibaba.QwenNote.CN.Collection.Observed20261220Had1018f7

open Lean4Terms.Agreements

-- 说明 · 双方对应的效果为补充隐私政策列示不同目的可能收集的信息
def paragraph_49 : Clause :=
  clause 49 "@49" "e96e246c4f2487c6" [
    express .parties .effect .provider [.«补充隐私政策列示不同目的可能收集的信息»]] (needs := ["QwenNote隐私政策@AQWNP"])

-- 表头 · 使用场景
def paragraph_147 : Clause :=
  clause 147 "@147" "5089d3a0bc0467ee" [] (reason := "使用场景")

-- 表头 · 信息分类
def paragraph_152 : Clause :=
  clause 152 "@152" "588456c1056323bd" [] (reason := "信息分类")

-- 表头 · 对应目的
def paragraph_159 : Clause :=
  clause 159 "@159" "1878a5655ff1aa9e" [] (reason := "对应目的")

-- 账号 · 双方对应的效果为涵盖注册登录
def paragraph_164 : Clause :=
  clause 164 "@164" "4e1b735c9cb97f1f" [
    express .parties .effect .provider [.«涵盖注册登录»]] (sources := [147])

-- 识别 · 注册或登录时，平台可能收手机号验证码
def paragraph_170 : Clause :=
  clause 170 "@170" "43f9a29d88aff7bb" [
    express .provider .possibility .user [.«收手机号验证码»]
      { required := [.«注册或登录»] }] (sources := [152, 164])

-- 目的 · 双方对应的效果为用于注册创建账号密码
def paragraph_178 : Clause :=
  clause 178 "@178" "882c11d134cf8281" [
    express .parties .effect .provider [.«用于注册创建账号密码»]] (sources := [159, 170])

-- 资料 · 双方对应的效果为涵盖账号信息维护
def paragraph_190 : Clause :=
  clause 190 "@190" "92ce60041da0b519" [
    express .parties .effect .provider [.«涵盖账号信息维护»]] (sources := [147])

-- 用户 · 维护账号信息时，平台可能收头像昵称行业工作内容
def paragraph_197 : Clause :=
  clause 197 "@197" "cb4071794c0de8d7" [
    express .provider .possibility .user [.«收头像昵称行业工作内容»]
      { required := [.«维护账号信息»] }] (sources := [152, 190])

-- 用途 · 双方对应的效果为用于完善账号
def paragraph_213 : Clause :=
  clause 213 "@213" "44ce6b73541c2d73" [
    express .parties .effect .provider [.«用于完善账号»]] (sources := [159, 197])

-- 转写 · 双方对应的效果为涵盖实时转写翻译
def paragraph_222 : Clause :=
  clause 222 "@222" "f0b0f65c075a7cb2" [
    express .parties .effect .provider [.«涵盖实时转写翻译»]] (sources := [147])

-- 信号 · 实时转写或翻译时，平台可能收无线强度标识传感器及位置
def paragraph_233 : Clause :=
  clause 233 "@233" "519fa8d267866e64" [
    express .provider .possibility .user [.«收无线强度标识传感器及位置»]
      { required := [.«实时转写或翻译»] }] (sources := [152, 222])

-- 展示 · 双方对应的效果为优化网络自动息屏旋转及展示当前位置
def paragraph_273 : Clause :=
  clause 273 "@273" "6efa6f32a2248d1e" [
    express .parties .effect .provider [.«优化网络自动息屏旋转及展示当前位置»]] (sources := [159, 233])

-- 上传 · 双方对应的效果为涵盖上传音频
def paragraph_301 : Clause :=
  clause 301 "@301" "0d48c8828a2a7ea4" [
    express .parties .effect .provider [.«涵盖上传音频»]] (sources := [147])

-- 网络 · 上传音频文件时，平台可能收无线强度标识位置网络日志
def paragraph_308 : Clause :=
  clause 308 "@308" "60fd917f0d3158ab" [
    express .provider .possibility .user [.«收无线强度标识位置网络日志»]
      { required := [.«上传音频文件»] }] (sources := [152, 301])

-- 用途 · 双方对应的效果为优化网络展示听记位置保障服务
def paragraph_347 : Clause :=
  clause 347 "@347" "e80ccdfb27630cf2" [
    express .parties .effect .provider [.«优化网络展示听记位置保障服务»]] (sources := [159, 308])

-- 搜索 · 双方对应的效果为涵盖搜索
def paragraph_366 : Clause :=
  clause 366 "@366" "ecfbffc6fb77fda6" [
    express .parties .effect .provider [.«涵盖搜索»]] (sources := [147])

-- 记录 · 搜索时，平台可能收关键词搜索日志互动记录
def paragraph_369 : Clause :=
  clause 369 "@369" "cf00cdae31ca5889" [
    express .provider .possibility .user [.«收关键词搜索日志互动记录»]
      { required := [.«搜索»] }] (sources := [152, 366])

-- 匹配 · 双方对应的效果为用于预测匹配搜索需求
def paragraph_389 : Clause :=
  clause 389 "@389" "9a78c2e8e2af85d1" [
    express .parties .effect .provider [.«用于预测匹配搜索需求»]] (sources := [159, 369])

-- 跳转 · 双方对应的效果为涵盖主动跳转第三方分享
def paragraph_407 : Clause :=
  clause 407 "@407" "0afeffa0a1dcf599" [
    express .parties .effect .provider [.«涵盖主动跳转第三方分享»]] (sources := [147])

-- 应用 · 主动跳转第三方应用分享时，平台可能收目标应用安装信息
def paragraph_424 : Clause :=
  clause 424 "@424" "f4727d87e9728879" [
    express .provider .possibility .user [.«收目标应用安装信息»]
      { required := [.«主动跳转第三方应用分享»] }] (sources := [152, 407])

-- 检查 · 双方对应的效果为用于判断是否安装该应用
def paragraph_439 : Clause :=
  clause 439 "@439" "4bb9bada63168e44" [
    express .parties .effect .provider [.«用于判断是否安装该应用»]] (sources := [159, 424])

-- 历史 · 双方对应的效果为涵盖收藏分享
def paragraph_454 : Clause :=
  clause 454 "@454" "91bbb42ae5866538" [
    express .parties .effect .provider [.«涵盖收藏分享»]] (sources := [147])

-- 日志 · 收藏或分享时，平台可能收含收藏分享历史的服务日志
def paragraph_460 : Clause :=
  clause 460 "@460" "653d7a1cdf2a250d" [
    express .provider .possibility .user [.«收含收藏分享历史的服务日志»]
      { alternatives := [.«收藏», .«分享»] }] (sources := [152, 454])

-- 完成 · 双方对应的效果为完成收藏分享
def paragraph_475 : Clause :=
  clause 475 "@475" "ddcf35396cf7d865" [
    express .parties .effect .provider [.«完成收藏分享»]] (sources := [159, 460])

-- 浏览 · 双方对应的效果为涵盖网页及信息浏览
def paragraph_485 : Clause :=
  clause 485 "@485" "c13326e735ee5b57" [
    express .parties .effect .provider [.«涵盖网页及信息浏览»]] (sources := [147])

-- 信息 · 浏览网页或信息时，平台可能收应用设备网络及含收藏分享个人基本信息的服务日志
def paragraph_493 : Clause :=
  clause 493 "@493" "9f68d494de8c30e4" [
    express .provider .possibility .user [.«收应用设备网络及含收藏分享个人基本信息的服务日志»]
      { required := [.«浏览网页或信息»] }] (sources := [152, 485])

-- 展示 · 双方对应的效果为用于展示契合需求的内容或服务
def paragraph_533 : Clause :=
  clause 533 "@533" "5b1d43895743aeac" [
    express .parties .effect .provider [.«用于展示契合需求的内容或服务»]] (sources := [159, 493])

-- 投诉 · 双方对应的效果为涵盖客服与投诉
def paragraph_552 : Clause :=
  clause 552 "@552" "480b63eeb29df2e0" [
    express .parties .effect .provider [.«涵盖客服与投诉»]] (sources := [147])

-- 沟通 · 客服沟通或投诉处理时，平台可能收账号工单内容联系方式沟通记录
def paragraph_562 : Clause :=
  clause 562 "@562" "43c4d886c7b016d1" [
    express .provider .possibility .user [.«收账号工单内容联系方式沟通记录»]
      { alternatives := [.«客服沟通», .«投诉处理»] }] (sources := [152, 552])

-- 用途 · 双方对应的效果为用于客服服务
def paragraph_589 : Clause :=
  clause 589 "@589" "6cb0d9639a036c49" [
    express .parties .effect .provider [.«用于客服服务»]] (sources := [159, 562])

-- 安全 · 双方对应的效果为涵盖安全保障
def paragraph_598 : Clause :=
  clause 598 "@598" "08eb5ecf90b8ea10" [
    express .parties .effect .provider [.«涵盖安全保障»]] (sources := [147])

-- 资料 · 提供安全保障时，平台可能收设备服务日志账号交易信息
def paragraph_605 : Clause :=
  clause 605 "@605" "d325973dcd80e66c" [
    express .provider .possibility .user [.«收设备服务日志账号交易信息»]
      { required := [.«提供安全保障»] }] (sources := [152, 598])

-- 防范 · 双方对应的效果为用于防范钓鱼诈骗漏洞病毒网络攻击入侵
def paragraph_627 : Clause :=
  clause 627 "@627" "aa4c96b669160caf" [
    express .parties .effect .provider [.«用于防范钓鱼诈骗漏洞病毒网络攻击入侵»]] (sources := [159, 605])

def agreement : Agreement where
  version := "alibaba-qwennote-collection-cn-ad1018f7de10ee76"
  operator := "QwenNote（由相应隐私政策识别运营主体）"
  clauses := [
    paragraph_49, paragraph_147, paragraph_152, paragraph_159,
    paragraph_164, paragraph_170, paragraph_178, paragraph_190,
    paragraph_197, paragraph_213, paragraph_222, paragraph_233,
    paragraph_273, paragraph_301, paragraph_308, paragraph_347,
    paragraph_366, paragraph_369, paragraph_389, paragraph_407,
    paragraph_424, paragraph_439, paragraph_454, paragraph_460,
    paragraph_475, paragraph_485, paragraph_493, paragraph_533,
    paragraph_552, paragraph_562, paragraph_589, paragraph_598,
    paragraph_605, paragraph_627]

end Lean4Terms.Corporations.Alibaba.QwenNote.CN.Collection.Observed20261220Had1018f7
