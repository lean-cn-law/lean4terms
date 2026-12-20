import Lean4Terms.Domains.Terms.Agreement

namespace Lean4Terms.Corporations.Alibaba.AlibabaCom.US.PrivacyAddendum.Updated20260730Hc8f51815

open Lean4Terms.Agreements

-- 适用 · 美国居民时，双方对应的效果为补充国际站隐私和Cookie政策
def paragraph_7046 : Clause :=
  clause 7046 "@7046" "71efe58faaa72e37" [
    express .parties .effect .provider [.«补充国际站隐私和Cookie政策»]
      { required := [.«美国居民»] }]
    (needs := ["国际站隐私政策@ADXC", "国际站Cookie政策@AICK"])

-- 定义 · 双方对应的效果为美国隐私法指加州CCPA及其他州类似综合法
def paragraph_7390 : Clause :=
  clause 7390 "@7390" "f81e439528f5f70c" [
    express .parties .effect .provider [.«美国隐私法指加州CCPA及其他州类似综合法»],
    express .user .advice .provider [.«未定义大写术语可查隐私政策»]]

-- 范围 · 双方对应的效果为个人信息包括加州个人信息和其余州法个人数据
def paragraph_7704 : Clause :=
  clause 7704 "@7704" "2ac3c6ac53e06da5" [
    express .parties .effect .provider [.«个人信息包括加州个人信息和其余州法个人数据»]]

-- 告知 · 加州居民时，用户可请求收集时或之前获类别目的售享与期限告知
def paragraph_7880 : Clause :=
  clause 7880 "@7880" "ce73ddc764171ea0" [
    express .user .claim .provider [.«收集时或之前获类别目的售享与期限告知»]
      { required := [.«加州居民»] }]
    (needs := ["隐私政策第二四节@ADXC", "本页披露节"])

-- 敏感 · 双方对应的效果为各州敏感定义不同
def paragraph_8462 : Clause :=
  clause 8462 "@8462" "be5d669bf58834c6" [
    express .parties .effect .provider [.«各州敏感定义不同»],
    express .provider .ban .user [.«收集敏感信息»] { required := [.«美国居民»], excluded := [.«事前肯定同意»] },
    express .provider .possibility .user [.«提供精确地理位置选项建议收货地址»] { required := [.«买家下单»] }]

-- 限用 · 美国居民，排除用户同意该目的或法律另许时，平台不得保留使用披露敏感信息
def paragraph_9074 : Clause :=
  clause 9074 "@9074" "ddbfc7bbf9385e00" [
    express .provider .ban .user [.«保留使用披露敏感信息»]
      { required := [.«美国居民»],
        excluded := [.«用户同意该目的», .«法律另许»] },
    express .user .claim .provider [.«限制超所求服务或法许范围的使用»] { required := [.«加州居民»] },
    express .provider .effect .user [.«声明未作额外敏感收用»]]

-- 披露 · 美国居民时，平台对应的效果为依第三节披露含分析广告商经Cookie采集
def paragraph_9566 : Clause :=
  clause 9566 "@9566" "dfdb0129348457e0" [
    express .provider .effect .user [.«依第三节披露含分析广告商经Cookie采集»]
      { required := [.«美国居民»] }]
    (needs := ["隐私政策第三节@ADXC"])

-- 售享 · 在线服务使用且美国居民时，平台对应的效果为允许广告分析方收网络标识活动及设备信息
def paragraph_9936 : Clause :=
  clause 9936 "@9936" "b0a4c0fe18b49a52" [
    express .provider .effect .user [.«允许广告分析方收网络标识活动及设备信息»] { required := [.«在线服务使用», .«美国居民»] },
    express .provider .possibility .user [.«可能构成当地定义的出售或共享»]]

-- 限制 · 美国居民时，平台不得出售共享敏感及其他类别个人信息
def paragraph_10315 : Clause :=
  clause 10315 "@10315" "481452d7b1464545" [
    express .provider .ban .user [.«出售共享敏感及其他类别个人信息»] { required := [.«美国居民»] },
    express .user .advice .provider [.«查退出说明»]] (sources := [9936])

-- 权利 · 双方对应的效果为美国权利补充主政策
def paragraph_10579 : Clause :=
  clause 10579 "@10579" "2c714eced29686d9" [
    express .parties .effect .provider [.«美国权利补充主政策»],
    express .provider .power .user [.«限制拒绝请求»]
      { required := [.«美国居民», .«州法允许»] }]
    (needs := ["主政策@ADXC"])

-- 副本 · 美国居民且适用州法且无例外时，用户可请求索取所收具体信息副本
def paragraph_10863 : Clause :=
  clause 10863 "@10863" "c2449bd995f7c35a" [
    express .user .claim .provider [.«索取所收具体信息副本»]
      { required := [.«美国居民», .«适用州法且无例外»] }] (sources := [10579])

-- 详情 · 美国居民且适用州法且无例外时，用户可请求请求收用披露出售详情
def paragraph_10983 : Clause :=
  clause 10983 "@10983" "1ed2a82b783d57fe" [
    express .user .claim .provider [.«请求收用披露出售详情»]
      { required := [.«美国居民», .«适用州法且无例外»] }] (sources := [10579])

-- 更删 · 美国居民且适用州法且无例外时，用户可请求更正不准确信息
def paragraph_11186 : Clause :=
  clause 11186 "@11186" "dc76010ba3b4a6be" [
    express .user .claim .provider [.«更正不准确信息»] { required := [.«美国居民», .«适用州法且无例外»] },
    express .user .claim .provider [.«删除本人信息»]
      { required := [.«美国居民», .«适用州法且无例外», .«符合特定情形»] }] (sources := [10579])

-- 退出 · 美国居民且适用州法且无例外时，用户可经所列链接或GPC或联系退出定向广告和售享
def paragraph_11367 : Clause :=
  clause 11367 "@11367" "8019d08b5cf2c44a" [
    express .user .permission .provider [.«经所列链接或GPC或联系退出定向广告和售享»]
      { required := [.«美国居民», .«适用州法且无例外»] },
    express .provider .ban .user [.«以所定义定向广告或售享方式使用披露提供相应资料»] { required := [.«美国居民», .«已选择退出售享»] },
    express .parties .effect .provider [.«不追溯先前售享及不停止全部兴趣广告»]
      { required := [.«已选择退出售享»] }] (sources := [10579])

-- 公平 · 美国居民且适用州法且无例外时，用户可请求行权免歧视
def paragraph_12642 : Clause :=
  clause 12642 "@12642" "2d6798b4a22a4867" [
    express .user .claim .provider [.«行权免歧视»] { required := [.«美国居民», .«适用州法且无例外»] },
    express .provider .ban .user [.«差别价格或服务品质»]
      { required := [.«美国居民»],
        excluded := [.«与用户信息相关», .«法律另许»] }] (sources := [10579])

-- 营销 · 美国居民且适用州法且无例外时，用户可邮件链接退订
def paragraph_12922 : Clause :=
  clause 12922 "@12922" "50252eba25ce4d23" [
    express .user .permission .provider [.«邮件链接退订»] { required := [.«美国居民», .«适用州法且无例外»] },
    express .user .permission .provider [.«登录后经另列链接取消营销通知»]
      { required := [.«美国居民», .«适用州法且无例外», .«已登录»] }] (sources := [10579])

-- 申诉 · 美国居民且适用州法且无例外，请求被拒或未采取行动时，用户可经联系节申诉
def paragraph_13252 : Clause :=
  clause 13252 "@13252" "f94b68fdeef888ee" [
    express .user .permission .provider [.«经联系节申诉»]
      { required := [.«美国居民», .«适用州法且无例外»],
        alternatives := [.«请求被拒», .«未采取行动»] }] (sources := [10579])

-- 代理 · 美国居民且适用州法且无例外时，用户可经隐私门户或特定方法或联系行权、书面或授权书指定代理行权
def paragraph_13513 : Clause :=
  clause 13513 "@13513" "8e158096a7446e03" [
    express .user .permission .provider [.«经隐私门户或特定方法或联系行权», .«书面或授权书指定代理行权»]
      { required := [.«美国居民», .«适用州法且无例外»] },
    express .provider .duty .user [.«接受前要求代理证明»] { required := [.«代理请求»] },
    express .provider .possibility .user [.«要求本人直接核实»] { required := [.«代理请求»] },
    express .provider .duty .user [.«依法定确定程度验证身份»]
      { alternatives := [.«交付具体信息», .«更正具体信息», .«删除具体信息»] },
    express .provider .possibility .user [.«要求使用关联邮箱或提供验证账号必要信息»]] (sources := [10579])

-- 信号 · 本节区分两种浏览器信号
def paragraph_14516 : Clause :=
  clause 14516 "@14516" "1edf21ee4688f0ce" [] (reason := "本节区分两种浏览器信号")

-- 尊重 · 美国居民且检测到GPC等选择信号且法律要求时，平台尽力依法合理努力尊重GPC等信号
def paragraph_14569 : Clause :=
  clause 14569 "@14569" "59ce3d2458342846" [
    express .provider .effort .user [.«依法合理努力尊重GPC等信号»]
      { required := [.«美国居民», .«检测到GPC等选择信号», .«法律要求»] }] (sources := [14516])

-- 追踪 · 美国居民时，平台对应的效果为不响应DNT信号
def paragraph_15015 : Clause :=
  clause 15015 "@15015" "13d6ddb92c415c0a" [
    express .provider .effect .user [.«不响应DNT信号»] { required := [.«美国居民»] },
    express .user .permission .provider [.«通过GPC或Cookie控制等工具管理»]] (sources := [14516])

-- 加州 · 加州居民时，用户可请求每年一次免费索取上一自然年特定第三方直销披露资料
def paragraph_15481 : Clause :=
  clause 15481 "@15481" "2c20a97798fbdf67" [
    express .user .claim .provider [.«每年一次免费索取上一自然年特定第三方直销披露资料»] { required := [.«加州居民»] },
    express .provider .ban .user [.«为第三方自己直销共享»] { required := [.«加州居民»], excluded := [.«获得同意»] }]

-- 联系 · 美国居民时，用户可向保护邮箱咨询使用个人信息事宜
def paragraph_16155 : Clause :=
  clause 16155 "@16155" "b8ccb6edf29646e6" [
    express .user .permission .provider [.«向保护邮箱咨询使用个人信息事宜»] { required := [.«美国居民»] }]

def agreement : Agreement where
  version := "alibaba-alibabacom-privacyaddendum-us-c8f5181537659261"
  operator := "Alibaba.com（依国际站隐私政策第十四节识别对应主体）"
  clauses := [
    paragraph_7046, paragraph_7390, paragraph_7704, paragraph_7880,
    paragraph_8462, paragraph_9074, paragraph_9566, paragraph_9936,
    paragraph_10315, paragraph_10579, paragraph_10863, paragraph_10983,
    paragraph_11186, paragraph_11367, paragraph_12642, paragraph_12922,
    paragraph_13252, paragraph_13513, paragraph_14516, paragraph_14569,
    paragraph_15015, paragraph_15481, paragraph_16155]

end Lean4Terms.Corporations.Alibaba.AlibabaCom.US.PrivacyAddendum.Updated20260730Hc8f51815
