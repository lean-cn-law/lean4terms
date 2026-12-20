import Lean4Terms.Domains.Terms.Agreement

namespace Lean4Terms.Corporations.Alibaba.Amap.CN.Travel.Observed20261220H498d2998

open Lean4Terms.Agreements

-- 签约 · 用户应阅读确认同意后使用
def paragraph_7 : Clause :=
  clause 7 "@7" "b77bb05d2b4cf0d5" [
    express .user .duty .provider [.«阅读确认同意后使用»]]

-- 入口 · 用户可选择第三方机票火车票客车票服务
def paragraph_61 : Clause :=
  clause 61 "@61" "f9e988f83a825b2a" [
    express .user .permission .provider [.«选择第三方机票火车票客车票服务»],
    express .provider .effect .user [.«仅提供查询及订票链接接口且结果仅供参考»],
    express .user .advice .external [.«向第三方咨询订票退改签客服»]]

-- 争议 · 用户应细阅第三方条款说明自主决定
def paragraph_176 : Clause :=
  clause 176 "@176" "aeeba6b0d48e13b2" [
    express .user .duty .provider [.«细阅第三方条款说明自主决定»],
    express .user .liability .provider [.«自担使用及附加服务后果责任»] { required := [.«使用第三方票务»] },
    express .user .duty .external [.«按第三方规则协商»] { required := [.«第三方票务发生问题»] },
    express .provider .disclaimer .user [.«第三方票务损失»]
      { required := [.«第三方票务致损»] }]
    (needs := ["第三方平台条款订票说明"])

-- 订单 · 为出行人卡片及订单展示时，第三方可与高德共享已交乘客联系方式起终点票价车次等订单信息
def paragraph_308 : Clause :=
  clause 308 "@308" "f368d7d81b07e8a2" [
    express .external .permission .provider [.«与高德共享已交乘客联系方式起终点票价车次等订单信息»]
      { required := [.«为出行人卡片及订单展示»] },
    express .provider .duty .user [.«依隐私政策收集使用»]] (needs := ["高德隐私权政策"])

-- 费用 · 发生相关费用时，用户承担的责任为自担商家票务等费用及流量费
def paragraph_455 : Clause :=
  clause 455 "@455" "57358a1a6325442e" [
    express .user .liability .external [.«自担商家票务等费用及流量费»] { required := [.«发生相关费用»] }]

-- 补充 · 双方对应的效果为与高德服务及隐私条款不可分
def paragraph_520 : Clause :=
  clause 520 "@520" "f3123716269bfb9e" [
    express .parties .effect .provider [.«与高德服务及隐私条款不可分»],
    express .parties .effect .provider [.«未明确按服务及隐私条款»]
      { required := [.«未明确事项»] }]
    (needs := ["高德服务条款@AGD", "高德隐私权政策"])

def agreement : Agreement where
  version := "alibaba-amap-travel-cn-498d2998f8e360d4"
  operator := "高德地图（交通票务的接口提供者，另有第三方平台和商家）"
  clauses := [
    paragraph_7, paragraph_61, paragraph_176, paragraph_308,
    paragraph_455, paragraph_520]

end Lean4Terms.Corporations.Alibaba.Amap.CN.Travel.Observed20261220H498d2998
