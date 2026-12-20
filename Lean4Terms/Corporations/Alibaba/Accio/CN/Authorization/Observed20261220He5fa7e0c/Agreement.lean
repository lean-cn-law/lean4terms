import Lean4Terms.Domains.Terms.Agreement

namespace Lean4Terms.Corporations.Alibaba.Accio.CN.Authorization.Observed20261220He5fa7e0c

open Lean4Terms.Agreements

-- 互联 · 平台对应的效果为联合提供互联智能功能及一致体验
def paragraph_37 : Clause :=
  clause 37 "@37" "13c303165a8b881d" [
    express .provider .effect .user [.«联合提供互联智能功能及一致体验»]]

-- 关联 · 同意互联授权，排除已有对应Accio账户时，平台对应的效果为用国际站信息开户并关联
def paragraph_131 : Clause :=
  clause 131 "@131" "16fd4a5f27a78ee2" [
    express .provider .effect .user [.«用国际站信息开户并关联»]
      { required := [.«同意互联授权»],
        excluded := [.«已有对应Accio账户»] },
    express .provider .effect .user [.«关联已有账户»] { required := [.«同意互联授权», .«已有对应Accio账户»] },
    express .provider .effect .user [.«共同处理提供服务必要数据»] { required := [.«同意互联授权»] },
    express .provider .effect .user [.«在对应Accio账户启用助手插件»] { required := [.«同意互联授权», .«国际站助手已激活»] }]

-- 范围 · 双方对应的效果为开户关联处理插件授权范围实施和撤回依本协议及授权页
def paragraph_368 : Clause :=
  clause 368 "@368" "37fc0ec43b268960" [
    express .parties .effect .provider [.«开户关联处理插件授权范围实施和撤回依本协议及授权页»]] (needs := ["相关授权页面"])

-- 缔约 · 本授权协议的三方如下
def paragraph_462 : Clause :=
  clause 462 "1.1" "a7557e376db0c18b" [] (reason := "本授权协议的三方如下")

-- 国际站 · 双方对应的效果为国际站方为杭州阿里巴巴海外信息技术
def paragraph_495 : Clause :=
  clause 495 "1.1.(i)" "7f39de428005b0b9" [
    express .parties .effect .provider [.«国际站方为杭州阿里巴巴海外信息技术»]] (sources := [462])

-- 互联 · 双方对应的效果为工作端为杭州地网
def paragraph_568 : Clause :=
  clause 568 "1.1.(ii)" "a217c92f23e0ca1b" [
    express .parties .effect .provider [.«工作端为杭州地网»]] (sources := [462])

-- 用户 · 双方对应的效果为用户为第三签约方
def paragraph_619 : Clause :=
  clause 619 "1.1.(iii)" "582e8acd2ee84338" [
    express .parties .effect .provider [.«用户为第三签约方»]] (sources := [462])

-- 控制 · 平台对应的效果为独立运营共同决定处理目的和方式
def paragraph_638 : Clause :=
  clause 638 "1.2" "3b81b68f14924a07" [
    express .provider .effect .user [.«独立运营共同决定处理目的和方式»],
    express .provider .duty .user [.«依法各尽共同个人信息处理者责任»]]

-- 授权 · 同意互联授权且互联服务目的，排除已撤回互联授权时，平台可在列明类别目的场景内共同处理
def paragraph_754 : Clause :=
  clause 754 "1.3" "c769b846b6a84442" [
    express .provider .permission .user [.«在列明类别目的场景内共同处理»]
      { required := [.«同意互联授权», .«互联服务目的»],
        excluded := [.«已撤回互联授权»] }]

-- 阅读 · 用户被建议授权前细读
def paragraph_843 : Clause :=
  clause 843 "1.4" "9c64d9f75ad102de" [
    express .user .advice .provider [.«授权前细读»]]

-- 用途 · 同意互联授权时，平台对应的效果为共同处理限以下信息用途和场景
def paragraph_908 : Clause :=
  clause 908 "@908" "0dcaf7f87d3035ed" [
    express .provider .effect .user [.«共同处理限以下信息用途和场景»]
      { required := [.«同意互联授权»] }] (sources := [754])

-- 表头 · 本列界定产品
def paragraph_975 : Clause :=
  clause 975 "@975" "d7f5a1701d887408" [] (sources := [908]) (reason := "本列界定产品")

-- 表头 · 本列列经营者
def paragraph_978 : Clause :=
  clause 978 "@978" "aa4025e02b07bc2c" [] (sources := [908]) (reason := "本列列经营者")

-- 表头 · 本列列信息类别
def paragraph_983 : Clause :=
  clause 983 "@983" "588456c1056323bd" [] (sources := [908]) (reason := "本列列信息类别")

-- 表头 · 本列列使用目的
def paragraph_990 : Clause :=
  clause 990 "@990" "8b2697ad3040d01d" [] (sources := [908]) (reason := "本列列使用目的")

-- 表头 · 本列列使用场景
def paragraph_995 : Clause :=
  clause 995 "@995" "36c5aa1d60203929" [] (sources := [908]) (reason := "本列列使用场景")

-- 产品 · 双方对应的效果为包括国际站与Accio工作端
def paragraph_1000 : Clause :=
  clause 1000 "@1000" "3aca58cae7510ccf" [
    express .parties .effect .provider [.«包括国际站与Accio工作端»]] (sources := [975])

-- 实体 · 双方对应的效果为国际站方为杭州阿里巴巴海外信息技术
def paragraph_1023 : Clause :=
  clause 1023 "@1023" "05f7c41159976bbc" [
    express .parties .effect .provider [.«国际站方为杭州阿里巴巴海外信息技术»],
    express .parties .effect .provider [.«工作端为杭州地网»]] (sources := [978])

-- 账户 · 双方对应的效果为范围含账号标识用户名电话和邮箱
def paragraph_1054 : Clause :=
  clause 1054 "@1054" "d0fbc946c7cf0d07" [
    express .parties .effect .provider [.«范围含账号标识用户名电话和邮箱»]] (sources := [983])

-- 身份 · 双方对应的效果为目的为注册登录认证关联和互通活动
def paragraph_1086 : Clause :=
  clause 1086 "@1086" "664fca718812165e" [
    express .parties .effect .provider [.«目的为注册登录认证关联和互通活动»]] (sources := [990, 1054])

-- 场景 · 同意互联授权且注册登录认证或显示识别关联账户，排除已撤回互联授权时，平台可处理账户信息
def paragraph_1124 : Clause :=
  clause 1124 "@1124" "b6e1887e6e0666e8" [
    express .provider .permission .user [.«处理账户信息»]
      { required := [.«同意互联授权», .«注册登录认证或显示识别关联账户»],
        excluded := [.«已撤回互联授权»] }] (sources := [995, 1086])

-- 功能 · 双方对应的效果为范围含所交输入内容附件生成输出及经授权店铺信息
def paragraph_1165 : Clause :=
  clause 1165 "@1165" "388c9f903b9dd8e3" [
    express .parties .effect .provider [.«范围含所交输入内容附件生成输出及经授权店铺信息»]] (sources := [983])

-- 需求 · 双方对应的效果为目的为理解需要支持生意助手等及关联活动
def paragraph_1229 : Clause :=
  clause 1229 "@1229" "b170ce00cdeeed9d" [
    express .parties .effect .provider [.«目的为理解需要支持生意助手等及关联活动»]] (sources := [990, 1165])

-- 场景 · 同意互联授权且使用对应平台相关功能且为理解需要支持功能或互联，排除已撤回互联授权时，平台可取显关联账户功能信息
def paragraph_1274 : Clause :=
  clause 1274 "@1274" "e513846c40952112" [
    express .provider .permission .user [.«取显关联账户功能信息»]
      { required := [.«同意互联授权», .«使用对应平台相关功能», .«为理解需要支持功能或互联»],
        excluded := [.«已撤回互联授权»] }] (sources := [995, 1229])

-- 点数 · 双方对应的效果为范围含点数余额和使用记录
def paragraph_1310 : Clause :=
  clause 1310 "@1310" "1c2919266ae65c0d" [
    express .parties .effect .provider [.«范围含点数余额和使用记录»]] (sources := [983])

-- 跨端 · 双方对应的效果为目的为跨账户使用点数及同步记录
def paragraph_1328 : Clause :=
  clause 1328 "@1328" "3753530f046f38a2" [
    express .parties .effect .provider [.«目的为跨账户使用点数及同步记录»]] (sources := [990, 1310])

-- 展示 · 同意互联授权且任一端用点或查余额，排除已撤回互联授权时，平台可同步展示点数信息
def paragraph_1351 : Clause :=
  clause 1351 "@1351" "820a4cbee01a107a" [
    express .provider .permission .user [.«同步展示点数信息»]
      { required := [.«同意互联授权», .«任一端用点或查余额»],
        excluded := [.«已撤回互联授权»] }] (sources := [995, 1328])

-- 保护 · 平台应依各自政策依法处理并履行保护与安全义务
def paragraph_1387 : Clause :=
  clause 1387 "@1387" "38d560d7e88cc0c7" [
    express .provider .duty .user [.«依各自政策依法处理并履行保护与安全义务»]]

-- 国际站 · 该链接指向中国境内卖家政策，适用人群须另核
def paragraph_1492 : Clause :=
  clause 1492 "@1492" "ca121360d28ff40f" [] (sources := [1387]) (needs := ["境内卖家政策@ADXCZ"]) (reason := "该链接指向中国境内卖家政策，适用人群须另核")

-- 工作端 · 核验时链接指向尚未生效版本，不推定其已经生效
def paragraph_1624 : Clause :=
  clause 1624 "@1624" "87424fca2af36598" [] (sources := [1387]) (needs := ["Accio境内隐私政策@ADXPZ"]) (reason := "核验时链接指向尚未生效版本，不推定其已经生效")

-- 撤回 · 用户可随时向国际站指定邮箱请求撤回、随时向Accio指定邮箱请求撤回
def paragraph_1750 : Clause :=
  clause 1750 "3.1" "08db6ac10d8fa039" [
    express .user .permission .provider [.«随时向国际站指定邮箱请求撤回», .«随时向Accio指定邮箱请求撤回»]]

-- 效果 · 已撤回互联授权时，平台应停止共同处理信息
def paragraph_1880 : Clause :=
  clause 1880 "3.2" "399970ba7d398c2a" [
    express .provider .duty .user [.«停止共同处理信息»] { required := [.«已撤回互联授权»] },
    express .parties .effect .provider [.«既往信息仍依各自隐私政策»] { required := [.«已撤回互联授权», .«撤回前已处理»] },
    express .user .possibility .provider [.«部分功能受影响»] { required := [.«已撤回互联授权»] }]

-- 分担 · 平台承担的责任为各自独立承担其个人信息处理者处理活动责任
def paragraph_2003 : Clause :=
  clause 2003 "4.1" "f47f0e99aaae0dcf" [
    express .provider .liability .user [.«各自独立承担其个人信息处理者处理活动责任»]]

-- 违反 · 自身违反数据保护法时，双方承担的责任为各担自身违反数据保护法责任
def paragraph_2037 : Clause :=
  clause 2037 "4.2" "3b7f8a86e1f786c3" [
    express .parties .liability .provider [.«各担自身违反数据保护法责任»] { required := [.«自身违反数据保护法»] }]

-- 安全 · 用户承担的责任为账户安全责任
def paragraph_2084 : Clause :=
  clause 2084 "@2084" "28cf844a42a07949" [
    express .user .liability .provider [.«账户安全责任»],
    express .user .ban .provider [.«与未获授权第三人共享凭据»]]

-- 争议 · 双方对应的效果为成立效力解释履行与争议各依两端使用条款
def paragraph_2132 : Clause :=
  clause 2132 "@2132" "8ceb24f92ad12a9d" [
    express .parties .effect .provider [.«成立效力解释履行与争议各依两端使用条款»]]
    (needs := ["国际站使用条款@AIC", "Accio使用条款@ADXZ"])

-- 变更 · 平台有权协商修改本协议
def paragraph_2220 : Clause :=
  clause 2220 "@2220" "1a39de74473e6959" [
    express .provider .power .user [.«协商修改本协议»],
    express .provider .duty .user [.«以合理方式告知»] { required := [.«重大变更»] },
    express .user .effect .provider [.«视为接受修订»] { required := [.«修订生效后继续使用»] }]

-- 范围 · 双方对应的效果为与两端条款及协议合读
def paragraph_2309 : Clause :=
  clause 2309 "@2309" "dfbd4613f2afef9e" [
    express .parties .effect .provider [.«与两端条款及协议合读»],
    express .parties .priority .provider [.«本协议限互联目的相关冲突部分优先»]
      { required := [.«与其他协议冲突», .«互联服务目的»] }
      (takesPriority := ["互联授权协议第8条"])]
    (needs := ["互联授权协议第8条"])

def agreement : Agreement where
  version := "alibaba-accio-authorization-cn-e5fa7e0c212ccae9"
  operator := "杭州阿里巴巴海外信息技术有限公司与杭州地网互联网产业有限公司"
  clauses := [
    paragraph_37, paragraph_131, paragraph_368, paragraph_462,
    paragraph_495, paragraph_568, paragraph_619, paragraph_638,
    paragraph_754, paragraph_843, paragraph_908, paragraph_975,
    paragraph_978, paragraph_983, paragraph_990, paragraph_995,
    paragraph_1000, paragraph_1023, paragraph_1054, paragraph_1086,
    paragraph_1124, paragraph_1165, paragraph_1229, paragraph_1274,
    paragraph_1310, paragraph_1328, paragraph_1351, paragraph_1387,
    paragraph_1492, paragraph_1624, paragraph_1750, paragraph_1880,
    paragraph_2003, paragraph_2037, paragraph_2084, paragraph_2132,
    paragraph_2220, paragraph_2309]

end Lean4Terms.Corporations.Alibaba.Accio.CN.Authorization.Observed20261220He5fa7e0c
