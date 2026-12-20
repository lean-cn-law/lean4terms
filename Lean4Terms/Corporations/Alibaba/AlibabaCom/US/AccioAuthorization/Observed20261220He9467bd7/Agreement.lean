import Lean4Terms.Domains.Terms.Agreement

namespace Lean4Terms.Corporations.Alibaba.AlibabaCom.US.AccioAuthorization.Observed20261220He9467bd7

open Lean4Terms.Agreements

-- 互联 · 平台对应的效果为联合提供互联智能功能及一致体验
def paragraph_86 : Clause :=
  clause 86 "@86" "b6ca067f7bd8dae3" [
    express .provider .effect .user [.«联合提供互联智能功能及一致体验»]]

-- 关联 · 同意互联授权，排除已有对应Accio账户时，平台对应的效果为用国际站信息开户并关联
def paragraph_374 : Clause :=
  clause 374 "@374" "9fc2e25fbffd598b" [
    express .provider .effect .user [.«用国际站信息开户并关联»]
      { required := [.«同意互联授权»],
        excluded := [.«已有对应Accio账户»] },
    express .provider .effect .user [.«关联已有账户»] { required := [.«同意互联授权», .«已有对应Accio账户»] },
    express .provider .effect .user [.«共同处理提供服务必要数据»] { required := [.«同意互联授权»] },
    express .provider .effect .user [.«在对应Accio账户启用助手插件»] { required := [.«同意互联授权», .«国际站助手已激活»] }]

-- 范围 · 双方对应的效果为开户关联处理插件授权范围实施和撤回依本协议及授权页
def paragraph_1054 : Clause :=
  clause 1054 "@1054" "632f2565e59e2ccc" [
    express .parties .effect .provider [.«开户关联处理插件授权范围实施和撤回依本协议及授权页»]] (needs := ["相关授权页面"])

-- 缔约 · 本授权协议的三方如下
def paragraph_1502 : Clause :=
  clause 1502 "1.1" "50aca27708a7e244" [] (reason := "本授权协议的三方如下")

-- 国际站 · 双方对应的效果为国际站方为新加坡电商公司
def paragraph_1589 : Clause :=
  clause 1589 "1.1.(i)" "0be77fca4217091e" [
    express .parties .effect .provider [.«国际站方为新加坡电商公司»]] (sources := [1502])

-- 互联 · 双方对应的效果为工作端为Accio全球技术公司
def paragraph_1724 : Clause :=
  clause 1724 "1.1.(ii)" "48c90905bd1d78db" [
    express .parties .effect .provider [.«工作端为Accio全球技术公司»]] (sources := [1502])

-- 用户 · 双方对应的效果为用户为第三签约方
def paragraph_1816 : Clause :=
  clause 1816 "1.1.(iii)" "8e5a879f703db5f6" [
    express .parties .effect .provider [.«用户为第三签约方»]] (sources := [1502])

-- 控制 · 平台对应的效果为独立运营共同决定处理目的和方式
def paragraph_1860 : Clause :=
  clause 1860 "1.2" "b32757fcc4c656ef" [
    express .provider .effect .user [.«独立运营共同决定处理目的和方式»],
    express .provider .duty .user [.«依法各尽个人数据控制者责任»]]

-- 授权 · 同意互联授权且互联服务目的，排除已撤回互联授权时，平台可在列明类别目的场景内共同处理
def paragraph_2276 : Clause :=
  clause 2276 "1.3" "cbfb02fada19c5df" [
    express .provider .permission .user [.«在列明类别目的场景内共同处理»]
      { required := [.«同意互联授权», .«互联服务目的»],
        excluded := [.«已撤回互联授权»] }]

-- 阅读 · 用户被建议授权前细读
def paragraph_2565 : Clause :=
  clause 2565 "1.4" "a5aa568ee3257f86" [
    express .user .advice .provider [.«授权前细读»]]

-- 用途 · 同意互联授权时，平台对应的效果为共同处理限以下信息用途和场景
def paragraph_2744 : Clause :=
  clause 2744 "@2744" "61e43d619f6d8f35" [
    express .provider .effect .user [.«共同处理限以下信息用途和场景»]
      { required := [.«同意互联授权»] }] (sources := [2276])

-- 表头 · 本列界定产品
def paragraph_2950 : Clause :=
  clause 2950 "@2950" "f5a7b7b2b1bdd06d" [] (sources := [2744]) (reason := "本列界定产品")

-- 表头 · 本列列经营者
def paragraph_2958 : Clause :=
  clause 2958 "@2958" "565830ae3f3e32e9" [] (sources := [2744]) (reason := "本列列经营者")

-- 表头 · 本列列信息类别
def paragraph_2965 : Clause :=
  clause 2965 "@2965" "b72498adcd018708" [] (sources := [2744]) (reason := "本列列信息类别")

-- 表头 · 本列列使用目的
def paragraph_2991 : Clause :=
  clause 2991 "@2991" "646915b5f2324ef9" [] (sources := [2744]) (reason := "本列列使用目的")

-- 表头 · 本列列使用场景
def paragraph_3006 : Clause :=
  clause 3006 "@3006" "2066771698399f94" [] (sources := [2744]) (reason := "本列列使用场景")

-- 产品 · 双方对应的效果为包括国际站与Accio工作端
def paragraph_3019 : Clause :=
  clause 3019 "@3019" "84fc7a7bbbf5ebb2" [
    express .parties .effect .provider [.«包括国际站与Accio工作端»]] (sources := [2950])

-- 实体 · 双方对应的效果为国际站方为新加坡电商公司
def paragraph_3043 : Clause :=
  clause 3043 "@3043" "ccbf842d4230d760" [
    express .parties .effect .provider [.«国际站方为新加坡电商公司»]] (sources := [2958])

-- 实体 · 双方对应的效果为工作端为Accio全球技术公司
def paragraph_3093 : Clause :=
  clause 3093 "@3093" "c062f6655b0f6e31" [
    express .parties .effect .provider [.«工作端为Accio全球技术公司»]] (sources := [2958])

-- 账户 · 双方对应的效果为范围含账号标识用户名电话和邮箱
def paragraph_3126 : Clause :=
  clause 3126 "@3126" "06c5a2317cf13776" [
    express .parties .effect .provider [.«范围含账号标识用户名电话和邮箱»]] (sources := [2965])

-- 身份 · 双方对应的效果为目的为注册登录认证关联和互通活动
def paragraph_3219 : Clause :=
  clause 3219 "@3219" "bc0d74f10e5f9984" [
    express .parties .effect .provider [.«目的为注册登录认证关联和互通活动»]] (sources := [2991, 3126])

-- 场景 · 同意互联授权且注册登录认证或显示识别关联账户，排除已撤回互联授权时，平台可处理账户信息
def paragraph_3360 : Clause :=
  clause 3360 "@3360" "0209f86be6845ff6" [
    express .provider .permission .user [.«处理账户信息»]
      { required := [.«同意互联授权», .«注册登录认证或显示识别关联账户»],
        excluded := [.«已撤回互联授权»] }] (sources := [3006, 3219])

-- 功能 · 双方对应的效果为范围含所交输入内容附件生成输出及经授权店铺信息
def paragraph_3526 : Clause :=
  clause 3526 "@3526" "78f8145982ff23f9" [
    express .parties .effect .provider [.«范围含所交输入内容附件生成输出及经授权店铺信息»]] (sources := [2965])

-- 需求 · 双方对应的效果为目的为理解需要支持AI模式助手等及关联活动
def paragraph_3783 : Clause :=
  clause 3783 "@3783" "bd173a77b6670720" [
    express .parties .effect .provider [.«目的为理解需要支持AI模式助手等及关联活动»]] (sources := [2991, 3526])

-- 场景 · 同意互联授权且使用对应平台相关功能且为理解需要支持功能或互联，排除已撤回互联授权时，平台可取显关联账户功能信息
def paragraph_3951 : Clause :=
  clause 3951 "@3951" "5d068cd1906567db" [
    express .provider .permission .user [.«取显关联账户功能信息»]
      { required := [.«同意互联授权», .«使用对应平台相关功能», .«为理解需要支持功能或互联»],
        excluded := [.«已撤回互联授权»] }] (sources := [3006, 3783])

-- 点数 · 双方对应的效果为范围含点数余额和使用记录
def paragraph_4078 : Clause :=
  clause 4078 "@4078" "2e4aaa1de6b66b13" [
    express .parties .effect .provider [.«范围含点数余额和使用记录»]] (sources := [2965])

-- 跨端 · 双方对应的效果为目的为跨账户使用点数及同步记录
def paragraph_4151 : Clause :=
  clause 4151 "@4151" "77cbf0e199f2b7d8" [
    express .parties .effect .provider [.«目的为跨账户使用点数及同步记录»]] (sources := [2991, 4078])

-- 展示 · 同意互联授权且任一端用点或查余额，排除已撤回互联授权时，平台可同步展示点数信息
def paragraph_4274 : Clause :=
  clause 4274 "@4274" "6a93bc28e1e27084" [
    express .provider .permission .user [.«同步展示点数信息»]
      { required := [.«同意互联授权», .«任一端用点或查余额»],
        excluded := [.«已撤回互联授权»] }] (sources := [3006, 4151])

-- 保护 · 平台应依各自政策依法处理并履行保护与安全义务
def paragraph_4398 : Clause :=
  clause 4398 "@4398" "627a1692f5fba73b" [
    express .provider .duty .user [.«依各自政策依法处理并履行保护与安全义务»]]

-- 国际站 · 国际站全球隐私政策链接见下一单元
def paragraph_4822 : Clause :=
  clause 4822 "@4822" "ada94cdb8d7c2f11" [] (sources := [4398]) (reason := "国际站全球隐私政策链接见下一单元")

-- 链接 · 国际站隐私规则指向2034
def paragraph_4867 : Clause :=
  clause 4867 "@4867" "523000123ba27333" [] (sources := [4822]) (needs := ["国际站全球隐私政策@ADXC"]) (reason := "国际站隐私规则指向2034")

-- 工作端 · 工作端全球隐私政策链接见下一单元
def paragraph_4973 : Clause :=
  clause 4973 "@4973" "f97d2eebeac9b2b6" [] (sources := [4398]) (reason := "工作端全球隐私政策链接见下一单元")

-- 链接 · 工作端全球隐私政策正文入口
def paragraph_5017 : Clause :=
  clause 5017 "@5017" "ea111aa5f868fbbb" [] (sources := [4973]) (needs := ["Accio全球隐私政策@ADXP"]) (reason := "工作端全球隐私政策正文入口")

-- 撤回 · 提取文本中第一地址与后接连词相连，按原始链接标签边界识别
def paragraph_5143 : Clause :=
  clause 5143 "3.1" "8711ea00ffd355db" [
    express .user .permission .provider [.«随时向国际站指定邮箱请求撤回», .«随时向Accio指定邮箱请求撤回»]]

-- 效果 · 已撤回互联授权时，平台应停止共同处理信息
def paragraph_5345 : Clause :=
  clause 5345 "3.2" "11e315c92559d919" [
    express .provider .duty .user [.«停止共同处理信息»] { required := [.«已撤回互联授权»] },
    express .parties .effect .provider [.«既往信息仍依各自隐私政策»] { required := [.«已撤回互联授权», .«撤回前已处理»] },
    express .user .possibility .provider [.«部分功能受影响»] { required := [.«已撤回互联授权»] }]

-- 分担 · 平台承担的责任为各自独立承担其控制者处理活动责任
def paragraph_5723 : Clause :=
  clause 5723 "4.1" "62ccc2a19a35011e" [
    express .provider .liability .user [.«各自独立承担其控制者处理活动责任»]]

-- 违反 · 自身违反数据保护法时，双方承担的责任为各担自身违反数据保护法责任
def paragraph_5844 : Clause :=
  clause 5844 "4.2" "5ca4aad0f9ec3b74" [
    express .parties .liability .provider [.«各担自身违反数据保护法责任»] { required := [.«自身违反数据保护法»] }]

-- 安全 · 用户承担的责任为账户安全责任
def paragraph_6002 : Clause :=
  clause 6002 "@6002" "b5e32c566a9ed054" [
    express .user .liability .provider [.«账户安全责任»],
    express .user .ban .provider [.«与未获授权第三人共享凭据»]]

-- 争议 · 双方对应的效果为成立效力解释履行与争议各依两端使用条款
def paragraph_6176 : Clause :=
  clause 6176 "@6176" "d8edef82ee905e4d" [
    express .parties .effect .provider [.«成立效力解释履行与争议各依两端使用条款»]]
    (needs := ["国际站使用条款@AIU", "Accio使用条款@ADX"])

-- 变更 · 平台有权修订本协议
def paragraph_6417 : Clause :=
  clause 6417 "@6417" "650ab0c89d34b0e3" [
    express .provider .power .user [.«修订本协议»],
    express .provider .duty .user [.«以合理方式告知»] { required := [.«重大变更»] },
    express .user .effect .provider [.«接受修订»] { required := [.«继续使用功能服务»] }]

-- 范围 · 双方对应的效果为与两端条款及协议合读
def paragraph_6707 : Clause :=
  clause 6707 "@6707" "c0a312f7e8eaab50" [
    express .parties .effect .provider [.«与两端条款及协议合读»],
    express .parties .priority .provider [.«本协议限互联目的相关冲突部分优先»]
      { required := [.«与其他协议冲突», .«互联服务目的»] }
      (takesPriority := ["互联授权协议第8条"])]
    (needs := ["互联授权协议第8条"])

def agreement : Agreement where
  version := "alibaba-alibabacom-accioauthorization-us-e9467bd77af9c244"
  operator := "Alibaba.com Singapore E-Commerce Private Limited 与 Accio Global Technology Pte. Ltd"
  clauses := [
    paragraph_86, paragraph_374, paragraph_1054, paragraph_1502,
    paragraph_1589, paragraph_1724, paragraph_1816, paragraph_1860,
    paragraph_2276, paragraph_2565, paragraph_2744, paragraph_2950,
    paragraph_2958, paragraph_2965, paragraph_2991, paragraph_3006,
    paragraph_3019, paragraph_3043, paragraph_3093, paragraph_3126,
    paragraph_3219, paragraph_3360, paragraph_3526, paragraph_3783,
    paragraph_3951, paragraph_4078, paragraph_4151, paragraph_4274,
    paragraph_4398, paragraph_4822, paragraph_4867, paragraph_4973,
    paragraph_5017, paragraph_5143, paragraph_5345, paragraph_5723,
    paragraph_5844, paragraph_6002, paragraph_6176, paragraph_6417,
    paragraph_6707]

end Lean4Terms.Corporations.Alibaba.AlibabaCom.US.AccioAuthorization.Observed20261220He9467bd7
