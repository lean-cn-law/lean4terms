import Lean4Terms.Domains.Terms.Agreement

namespace Lean4Terms.Corporations.Alibaba.Qwen.CN.Sharing.Updated20260206Hc3dd471c

open Lean4Terms.Agreements

-- 审慎 · 平台可能接入合作组件及接口
def paragraph_55 : Clause :=
  clause 55 "@55" "5e13782f06780794" [
    express .provider .possibility .user [.«接入合作组件及接口»],
    express .provider .duty .user [.«严格评估持续管理督促合法正当必要处理并技术管理保护»]]

-- 变更 · 接口需求或业务变更时，平台可能新增替换或调整组件
def paragraph_225 : Clause :=
  clause 225 "@225" "bcf43362a80277c9" [
    express .provider .possibility .user [.«新增替换或调整组件»] { required := [.«接口需求或业务变更»] },
    express .provider .duty .user [.«及时公开说明»] { required := [.«组件情况变更»] },
    express .user .permission .provider [.«通过清单查场景信息种类用途»]]

-- 组件 · 平台对应的效果为接入授权组件
def paragraph_394 : Clause :=
  clause 394 "@394" "388a3529053d48a1" [
    express .provider .effect .user [.«接入授权组件»],
    express .external .possibility .provider [.«可能使用型号系统标识版本网络等»] { required := [.«组件实现功能»] },
    express .provider .duty .user [.«必要安全合规评估»],
    express .provider .effort .user [.«保护信息安全»],
    express .user .permission .provider [.«查组件说明»]] (needs := ["SDK说明@AQK"])

-- 淘宝 · 识别购物意图调用淘宝查询时，平台对应的效果为在线传手机号账号标识商品提示与意图至浙江淘宝
def paragraph_655 : Clause :=
  clause 655 "1" "1d66f5d517315bb5" [
    express .provider .effect .user [.«在线传手机号账号标识商品提示与意图至浙江淘宝»]
      { required := [.«识别购物意图调用淘宝查询»] }]
    (needs := ["淘宝隐私"])

-- 闪购 · 识别外卖意图调用闪购下单时，平台对应的效果为在线传手机号账号标识位置下单提示与意图至上海拉扎斯
def paragraph_784 : Clause :=
  clause 784 "2" "2c6d634c97aa740e" [
    express .provider .effect .user [.«在线传手机号账号标识位置下单提示与意图至上海拉扎斯»]
      { required := [.«识别外卖意图调用闪购下单»] }]
    (needs := ["闪购隐私"])

-- 高德 · 识别路径或地点检索意图调用高德时，平台对应的效果为在线传位置提示与意图至北京高德图强
def paragraph_931 : Clause :=
  clause 931 "3" "745a7096eb64c216" [
    express .provider .effect .user [.«在线传位置提示与意图至北京高德图强»]
      { required := [.«识别路径或地点检索意图调用高德»] }]
    (needs := ["高德隐私"])

-- 飞猪 · 清单场景含火车票，提示字段举酒店机票
def paragraph_1074 : Clause :=
  clause 1074 "4" "3dea2fd4435bdb48" [
    express .provider .effect .user [.«在线传手机号账号标识酒店机票提示与意图至杭州淘美»]
      { required := [.«识别机酒火车票等意图调用飞猪»] }]
    (needs := ["飞猪隐私"])

-- 大麦 · 识别电影演出票意图调用大麦时，平台对应的效果为在线传手机号位置购票提示与意图至北京大麦
def paragraph_1228 : Clause :=
  clause 1228 "5" "80fa1a37e4bee243" [
    express .provider .effect .user [.«在线传手机号位置购票提示与意图至北京大麦»]
      { required := [.«识别电影演出票意图调用大麦»] }]
    (needs := ["大麦隐私"])

-- 外呼 · 接指令调用服务数字员工订餐外呼时，平台对应的效果为在线传手机号及订餐需求至阿里云计算
def paragraph_1361 : Clause :=
  clause 1361 "6" "e32eb909ad68d381" [
    express .provider .effect .user [.«在线传手机号及订餐需求至阿里云计算»]
      { required := [.«接指令调用服务数字员工订餐外呼»] }]
    (needs := ["云服务隐私"])

-- 盒马 · 保留原文所列外卖提示类别
def paragraph_1509 : Clause :=
  clause 1509 "7" "f0d29becc6d795f8" [
    express .provider .effect .user [.«在线传手机号账号标识位置外卖下单提示与意图至上海盒礼»]
      { required := [.«识别盒马购物意图调用下单»] }]
    (needs := ["盒马隐私"])

-- 东航 · 识别东航购票意图调用时，平台对应的效果为在线传手机号与机票需求意图至东方航空
def paragraph_1660 : Clause :=
  clause 1660 "1@1660" "b0bf1fdf8a93df5f" [
    express .provider .effect .user [.«在线传手机号与机票需求意图至东方航空»]
      { required := [.«识别东航购票意图调用»] }]
    (needs := ["东方航空隐私"])

def agreement : Agreement where
  version := "alibaba-qwen-sharing-cn-c3dd471c9901b8f5"
  operator := "上海智信普惠科技有限公司（由千问隐私政策指向）"
  clauses := [
    paragraph_55, paragraph_225, paragraph_394, paragraph_655,
    paragraph_784, paragraph_931, paragraph_1074, paragraph_1228,
    paragraph_1361, paragraph_1509, paragraph_1660]

end Lean4Terms.Corporations.Alibaba.Qwen.CN.Sharing.Updated20260206Hc3dd471c
