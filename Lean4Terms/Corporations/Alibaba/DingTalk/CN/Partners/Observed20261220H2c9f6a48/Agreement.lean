import Lean4Terms.Domains.Terms.Agreement

namespace Lean4Terms.Corporations.Alibaba.DingTalk.CN.Partners.Observed20261220H2c9f6a48

open Lean4Terms.Agreements

-- 嵌入 · 平台对应的效果为为稳定与功能嵌入授权合作方组件或类似应用
def paragraph_22 : Clause :=
  clause 22 "1" "b71c968ec28fbea0" [
    express .provider .effect .user [.«为稳定与功能嵌入授权合作方组件或类似应用»]]

-- 检测 · 单独同意例外分别读作整项或只及约定处理约束
def paragraph_91 : Clause :=
  clause 91 "2" "691e43040aa36de1" [
    express .provider .duty .user [.«严格安全检测合作接口组件»]
      { excluded := [.«合作方获单独同意»] } (reading := .consentLimitsAll),
    express .provider .duty .user [.«严格安全检测合作接口组件»] (reading := .consentLimitsHandling),
    express .provider .duty .user [.«与合作方约定严格保护按政策保密安全措施处理»] { excluded := [.«合作方获单独同意»] }]

-- 核对 · 用户被建议查合作方政策官网或协议
def paragraph_213 : Clause :=
  clause 213 "3" "4bee8289126cc376" [
    express .user .advice .provider [.«查合作方政策官网或协议»]] (needs := ["合作方政策或协议"])

-- 组件 · 第三方组件
def paragraph_246 : Clause :=
  clause 246 "一" "237fd57c63a0dd98" [] (reason := "第三方组件")

-- 类型 · 双方对应的效果为涵盖第三方SDK
def paragraph_257 : Clause :=
  clause 257 "一@257" "2e2f71ca57f3bde9" [
    express .parties .effect .provider [.«涵盖第三方SDK»]]

-- 目的 · 双方对应的效果为为稳定及功能嵌入授权合作组件
def paragraph_270 : Clause :=
  clause 270 "一@270" "4e0bc88331f0f349" [
    express .parties .effect .provider [.«为稳定及功能嵌入授权合作组件»]] (sources := [257])

-- 方式 · 双方对应的效果为经SDK采集
def paragraph_342 : Clause :=
  clause 342 "一@342" "dee1cead8ad09c7b" [
    express .parties .effect .provider [.«经SDK采集»]] (sources := [257])

-- 清单 · 用户可查阅组件所采种类及政策链接
def paragraph_353 : Clause :=
  clause 353 "一@353" "8007a248442e6676" [
    express .user .permission .provider [.«查阅组件所采种类及政策链接»]] (sources := [257])
    (needs := ["钉钉SDK清单@ADPK"])

-- 名单 · 以下区分服务商、组织和广告分析方
def paragraph_391 : Clause :=
  clause 391 "二" "bb8ff06d793d8c2a" [] (reason := "以下区分服务商、组织和广告分析方")

-- 类型 · 双方对应的效果为包括用户或组织开通后使用的小程序及订阅应用
def paragraph_402 : Clause :=
  clause 402 "二@402" "018b9f0a28ba221c" [
    express .parties .effect .provider [.«包括用户或组织开通后使用的小程序及订阅应用»]]

-- 范围 · 双方适用顺序为种类以页面提示授权内容为准
def paragraph_433 : Clause :=
  clause 433 "二@433" "1aeea88fe4509abe" [
    express .parties .priority .provider [.«种类以页面提示授权内容为准»] (takesPriority := ["第三方名单小程序与SaaS"]),
    express .parties .possibility .provider [.«含头像昵称电话»]] (sources := [402])
    (needs := ["第三方名单小程序与SaaS"])

-- 目的 · 双方对应的效果为开通获取第三方服务
def paragraph_466 : Clause :=
  clause 466 "二@466" "f0760673b42ff7a1" [
    express .parties .effect .provider [.«开通获取第三方服务»]] (sources := [402])

-- 场景 · 双方对应的效果为使用第三方服务时适用
def paragraph_486 : Clause :=
  clause 486 "二@486" "8cc2f3cce17ae03e" [
    express .parties .effect .provider [.«使用第三方服务时适用»]] (sources := [402])

-- 方式 · 已开通并使用第三方服务且页面提示授权时，平台对应的效果为接口传输授权内容
def paragraph_504 : Clause :=
  clause 504 "二@504" "a2d124c3bbc1fd66" [
    express .provider .effect .user [.«接口传输授权内容»]
      { required := [.«已开通并使用第三方服务», .«页面提示授权»] }] (sources := [402, 433, 466, 486])

-- 政策 · 详见服务商或页面
def paragraph_514 : Clause :=
  clause 514 "二@514" "ead3d8015bf76dda" [] (sources := [402]) (needs := ["服务商政策"]) (reason := "详见服务商或页面")

-- 组织 · 使用钉钉的组织时，平台对应的效果为受托处理个人信息
def paragraph_536 : Clause :=
  clause 536 "二@536" "a68219695e29c624" [
    express .provider .effect .organization [.«受托处理个人信息»] { required := [.«使用钉钉的组织»] }]

-- 资料 · 双方对应的效果为含身份任职劳动合同状态组织个人联系方式及学历
def paragraph_567 : Clause :=
  clause 567 "二@567" "7e2f7ace723c97a3" [
    express .parties .effect .provider [.«含身份任职劳动合同状态组织个人联系方式及学历»]] (sources := [536])
    (needs := ["钉钉隐私权政策@ADPZ"])

-- 目的 · 双方对应的效果为提供在线办公教学协同含即时通讯音视频会议
def paragraph_619 : Clause :=
  clause 619 "二@619" "e19d67301f37b5e4" [
    express .parties .effect .provider [.«提供在线办公教学协同含即时通讯音视频会议»]] (sources := [536])

-- 场景 · 双方对应的效果为组织管理人事办公数据含岗位考勤审批
def paragraph_652 : Clause :=
  clause 652 "二@652" "5d7c62a4435bf6f7" [
    express .parties .effect .provider [.«组织管理人事办公数据含岗位考勤审批»]] (sources := [536])

-- 方式 · 组织管理人事或办公数据时，平台对应的效果为通过提供在线服务处理
def paragraph_690 : Clause :=
  clause 690 "二@690" "9e7cc6d952e723ea" [
    express .provider .effect .organization [.«通过提供在线服务处理»]
      { required := [.«组织管理人事或办公数据»] }] (sources := [536, 567, 619, 652])

-- 政策 · 列明组织处理政策链接
def paragraph_707 : Clause :=
  clause 707 "二@707" "62dc1621a09585ff" [] (sources := [536]) (needs := ["钉钉隐私权政策@ADPZ"]) (reason := "列明组织处理政策链接")

-- 分析 · 双方对应的效果为广告和分析合作方
def paragraph_719 : Clause :=
  clause 719 "二@719" "59d1794b1b2c0464" [
    express .parties .effect .provider [.«广告和分析合作方»]]

-- 资料 · 双方对应的效果为含加密OAID设备型号系统版本类型语言及IP等不能直接识别的去身份化数据
def paragraph_735 : Clause :=
  clause 735 "二@735" "9fdfee59d780fea7" [
    express .parties .effect .provider [.«含加密OAID设备型号系统版本类型语言及IP等不能直接识别的去身份化数据»]] (sources := [719])

-- 目的 · 双方对应的效果为投放广告及分析效果
def paragraph_799 : Clause :=
  clause 799 "二@799" "60b8cce9c14757b5" [
    express .parties .effect .provider [.«投放广告及分析效果»]] (sources := [719])

-- 场景 · 双方对应的效果为广告投放及其他委托处理
def paragraph_814 : Clause :=
  clause 814 "二@814" "18171abfbcea2c82" [
    express .parties .effect .provider [.«广告投放及其他委托处理»]] (sources := [719])

-- 方式 · 广告或分析合作方，广告投放或其他委托处理时，平台对应的效果为接口传输去身份化数据
def paragraph_833 : Clause :=
  clause 833 "二@833" "a2d124c3bbc1fd66" [
    express .provider .effect .external [.«接口传输去身份化数据»]
      { required := [.«广告或分析合作方»],
        alternatives := [.«广告投放», .«其他委托处理»] }] (sources := [719, 735, 799, 814])

-- 政策 · 依合作方页面
def paragraph_843 : Clause :=
  clause 843 "二@843" "a44ca182adc5126f" [] (sources := [719]) (needs := ["广告与分析合作方政策"]) (reason := "依合作方页面")

def agreement : Agreement where
  version := "alibaba-dingtalk-partners-cn-2c9f6a480ff6d805"
  operator := "钉钉（由所引基本功能隐私权政策识别运营主体）"
  clauses := [
    paragraph_22, paragraph_91, paragraph_213, paragraph_246,
    paragraph_257, paragraph_270, paragraph_342, paragraph_353,
    paragraph_391, paragraph_402, paragraph_433, paragraph_466,
    paragraph_486, paragraph_504, paragraph_514, paragraph_536,
    paragraph_567, paragraph_619, paragraph_652, paragraph_690,
    paragraph_707, paragraph_719, paragraph_735, paragraph_799,
    paragraph_814, paragraph_833, paragraph_843]

end Lean4Terms.Corporations.Alibaba.DingTalk.CN.Partners.Observed20261220H2c9f6a48
