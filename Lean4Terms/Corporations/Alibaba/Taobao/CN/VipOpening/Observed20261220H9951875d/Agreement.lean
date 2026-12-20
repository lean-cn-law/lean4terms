import Lean4Terms.Domains.Terms.Agreement

namespace Lean4Terms.Corporations.Alibaba.Taobao.CN.VipOpening.Observed20261220H9951875d

open Lean4Terms.Agreements

-- 称呼 · 入口致用户
def paragraph_41 : Clause :=
  clause 41 "@41" "8c9ff517ef572118" [] (reason := "入口致用户")

-- 开通 · 开通年卡或开通月卡时，用户应开卡前阅读同意相应服务协议及规则
def paragraph_48 : Clause :=
  clause 48 "@48" "2d3d2cc38eea209d" [
    express .user .duty .provider [.«开卡前阅读同意相应服务协议及规则»] { alternatives := [.«开通年卡», .«开通月卡»] }]

-- 年卡 · 开通年卡时，用户应阅读同意年卡会员服务协议
def paragraph_118 : Clause :=
  clause 118 "@118" "e500839ce52ae7e3" [
    express .user .duty .provider [.«阅读同意年卡会员服务协议»]
      { required := [.«开通年卡»] }] (sources := [48])
    (needs := ["年卡会员服务协议@AVY"])

-- 年卡付款 · 开通年卡且通过支付宝支付时，用户应阅读同意付款授权服务协议
def paragraph_134 : Clause :=
  clause 134 "@134" "79b9ca388a965cd2" [
    express .user .duty .provider [.«阅读同意付款授权服务协议»]
      { required := [.«开通年卡», .«通过支付宝支付»] }] (sources := [48])
    (needs := ["付款授权服务协议@AVD"])

-- 年卡权益 · 开通年卡时，用户应阅读同意会员权益规则
def paragraph_166 : Clause :=
  clause 166 "@166" "6ec1e7fcde4209cd" [
    express .user .duty .provider [.«阅读同意会员权益规则»]
      { required := [.«开通年卡»] }] (sources := [48])
    (needs := ["会员权益规则@AVH"])

-- 月卡 · 开通月卡时，用户应阅读同意月卡会员服务协议
def paragraph_204 : Clause :=
  clause 204 "@204" "29e16b13109f49ef" [
    express .user .duty .provider [.«阅读同意月卡会员服务协议»]
      { required := [.«开通月卡»] }] (sources := [48])
    (needs := ["月卡会员服务协议@AVM"])

-- 月卡付款 · 开通月卡且通过支付宝支付时，用户应阅读同意付款授权服务协议
def paragraph_222 : Clause :=
  clause 222 "@222" "d7e95914006a7e7b" [
    express .user .duty .provider [.«阅读同意付款授权服务协议»]
      { required := [.«开通月卡», .«通过支付宝支付»] }] (sources := [48])
    (needs := ["付款授权服务协议@AVD"])

-- 月卡权益 · 开通月卡时，用户应阅读同意购物月卡开通及权益规则
def paragraph_254 : Clause :=
  clause 254 "@254" "e8c3dc9c366207b0" [
    express .user .duty .provider [.«阅读同意购物月卡开通及权益规则»]
      { required := [.«开通月卡»] }] (sources := [48])
    (needs := ["月卡开通及会员权益规则@AVK"])

def agreement : Agreement where
  version := "alibaba-taobao-vipopening-cn-9951875d0b414384"
  operator := "淘宝年卡及月卡开通协议和规则入口，具体主体由对应服务协议确定"
  clauses := [
    paragraph_41, paragraph_48, paragraph_118, paragraph_134,
    paragraph_166, paragraph_204, paragraph_222, paragraph_254]

end Lean4Terms.Corporations.Alibaba.Taobao.CN.VipOpening.Observed20261220H9951875d
