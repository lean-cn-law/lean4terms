import Lean4Terms.Domains.Terms.Agreement

namespace Lean4Terms.Corporations.Alibaba.Quark.CN.NovelRenewal.Effective20250617Hb2b98d40

open Lean4Terms.Agreements

-- 范围 · 夸克公司与小说自动续费用户签约
def paragraph_48 : Clause :=
  clause 48 "@48" "b9bc12016150a74f" [] (reason := "夸克公司与小说自动续费用户签约")

-- 组成 · 双方对应的效果为构成用户协议隐私政策及小说会员协议一部分
def paragraph_95 : Clause :=
  clause 95 "@95" "307c8a06918cdb6a" [
    express .parties .effect .provider [.«构成用户协议隐私政策及小说会员协议一部分»],
    express .user .duty .provider [.«审慎理解尤其免责限制争议和适法»],
    express .provider .duty .user [.«黑体加粗提示»],
    express .minor .duty .provider [.«监护人陪同阅读»]
      { required := [.«未满十八岁»] }]
    (needs := ["用户协议", "隐私政策", "小说会员服务协议"])

-- 接受 · 使用小说续费时，用户对应的效果为视为读懂接受全部
def paragraph_238 : Clause :=
  clause 238 "@238" "d5e2bdce44c9ba3f" [
    express .user .effect .provider [.«视为读懂接受全部»] { required := [.«使用小说续费»] },
    express .provider .possibility .user [.«不定期更新»],
    express .user .duty .provider [.«立即停用»] { required := [.«不同意任何条款»] },
    express .user .effect .provider [.«视为接受约束»] { required := [.«继续使用或操作»] }]

-- 周期 · 用户可购买时按页面选择计费周期
def paragraph_369 : Clause :=
  clause 369 "1" "ca757f9b54f1d390" [
    express .user .permission .provider [.«购买时按页面选择计费周期»],
    express .provider .effect .user [.«提供续费须已绑且可成功扣款»],
    express .provider .permission .user [.«到期前后代扣下期费用»] { required := [.«已开通续费»] },
    express .group .permission .user [.«到期前后代扣下期费用»] { required := [.«已开通续费», .«属关联公司»] },
    express .user .effect .provider [.«每号每次仅一个类别计费周期生效»] { required := [.«已开通续费»] }]

-- 委托 · 选择使用续费时，用户对应的效果为视为委托小说及关联方默认支付订购
def paragraph_622 : Clause :=
  clause 622 "2" "94be6e11a094c1f9" [
    express .user .effect .provider [.«视为委托小说及关联方默认支付订购»] { required := [.«选择使用续费»] },
    express .provider .effect .user [.«不退已支付费用»] { required := [.«委托自动扣款已扣费»] },
    express .user .advice .provider [.«联系客服»] { required := [.«确需退费»] }]

-- 取消 · 用户可自主选择是否取消
def paragraph_724 : Clause :=
  clause 724 "3" "85c4edd99f374646" [
    express .user .permission .provider [.«自主选择是否取消»],
    express .provider .permission .user [.«扣款尝试»] { required := [.«已开通续费», .«选择不取消»] },
    express .provider .duty .user [.«开通下期续费服务»] { required := [.«自动扣款成功»] },
    express .provider .duty .user [.«按当时有效价格收下期费用»] { required := [.«续费时或之前调价»] },
    express .group .permission .user [.«扣款尝试»] { required := [.«已开通续费», .«选择不取消», .«属关联公司»] }]

-- 事由 · 变更或终止的列举
def paragraph_867 : Clause :=
  clause 867 "4" "bdc7dfea899b7b2b" [] (reason := "变更或终止的列举")

-- 主动 · 主动取消到期续费或关闭小说服务时，用户对应的效果为属主动变更或终止
def paragraph_886 : Clause :=
  clause 886 "4.1" "f51bb610e521e7b0" [
    express .user .effect .provider [.«属主动变更或终止»]
      { alternatives := [.«主动取消到期续费», .«关闭小说服务»] }] (sources := [867])

-- 余额 · 用户应定期关注并保证足额
def paragraph_924 : Clause :=
  clause 924 "4.2" "1fcc88ce9a68bd52" [
    express .user .duty .provider [.«定期关注并保证足额»],
    express .provider .effect .user [.«相关会员无法继续»]
      { required := [.«余额不足等致续费失败»] }] (sources := [867])

-- 违约 · 因违反相关协议政策规则主动变更或终止时，平台对应的效果为属变更或终止情形
def paragraph_1049 : Clause :=
  clause 1049 "4.3" "fa8f0eaf6c77ada4" [
    express .provider .effect .user [.«属变更或终止情形»]
      { required := [.«因违反相关协议政策规则主动变更或终止»] }] (sources := [867])
    (needs := ["用户协议", "隐私政策", "小说会员服务协议"])

-- 外因 · 国家或部门要求或不可抗力事件时，平台对应的效果为属变更中止或终止情形
def paragraph_1101 : Clause :=
  clause 1101 "4.4" "216840c339938b2a" [
    express .provider .effect .user [.«属变更中止或终止情形»]
      { alternatives := [.«国家或部门要求», .«不可抗力事件»] }] (sources := [867])

-- 其他 · 法规或业务调整等需变更终止时，平台对应的效果为属变更或终止情形
def paragraph_1140 : Clause :=
  clause 1140 "4.5" "e8d7e79ba9739e55" [
    express .provider .effect .user [.«属变更或终止情形»]
      { required := [.«法规或业务调整等需变更终止»] }] (sources := [867])

-- 时长 · 普通一次性会员有效期与续费并存时，平台应优先自动续费
def paragraph_1176 : Clause :=
  clause 1176 "5" "d08abe54262e44d4" [
    express .provider .duty .user [.«优先自动续费»] { required := [.«普通一次性会员有效期与续费并存»] },
    express .provider .effect .user [.«暂停普通会员剩余期间»] { required := [.«普通会员后再购月续费»] }]

-- 长效 · 排除公司另定时，平台对应的效果为长期有效
def paragraph_1328 : Clause :=
  clause 1328 "6" "2005f5b7579fcefa" [
    express .provider .effect .user [.«长期有效»] { excluded := [.«公司另定»] }]

-- 日期 · 前一日按日历或按足二十四小时两读，均允许更早取消
def paragraph_1361 : Clause :=
  clause 1361 "7" "59c072376bffd9e0" [
    express .provider .effect .user [.«期满前一日内续费»] { required := [.«已购小说续费套餐»] },
    express .user .duty .provider [.«到期日前一日按规定方式取消»] { required := [.«希望取消续费»] },
    express .provider .effect .user [.«继续触发自动扣费»]
      { required := [.«已购小说续费套餐»],
        excluded := [.«最迟前一日已按规定取消»] } (reading := .previousDate),
    express .provider .effect .user [.«继续触发自动扣费»]
      { required := [.«已购小说续费套餐»],
        excluded := [.«至少提前二十四小时完成取消»] } (reading := .elapsedDay)]

-- 选择 · 用户可按指引退订
def paragraph_1464 : Clause :=
  clause 1464 "8" "a8cccd36793d0e2a" [
    express .user .permission .provider [.«按指引退订»]]

-- 支付 · 微信购买或支付宝购买时，用户可在对应客户端关闭
def paragraph_1488 : Clause :=
  clause 1488 "8.1" "e1aa20a67aa3e4d7" [
    express .user .permission .provider [.«在对应客户端关闭»] { alternatives := [.«微信购买», .«支付宝购买»] }]

-- 支付宝 · 支付宝购买时，用户可在免密自动扣款中解约关闭夸克小说会员
def paragraph_1530 : Clause :=
  clause 1530 "8.1@1530" "91e3a4e1751f6321" [
    express .user .permission .provider [.«在免密自动扣款中解约关闭夸克小说会员»]
      { required := [.«支付宝购买»] }] (sources := [1488])

-- 微信 · 微信购买时，用户可在钱包支付设置自动续费中关闭
def paragraph_1614 : Clause :=
  clause 1614 "8.1@1614" "70a8419cbf50bbff" [
    express .user .permission .provider [.«在钱包支付设置自动续费中关闭»]
      { required := [.«微信购买»] }] (sources := [1488])

-- 准据 · 平台适用顺序为取消操作
def paragraph_1670 : Clause :=
  clause 1670 "8.1@1670" "cccdc0be9f999c19" [
    express .provider .priority .user [.«取消操作»]
      (takesPriority := ["支付平台展示"])] (sources := [1488])
    (needs := ["支付平台展示"])

-- 苹果 · 苹果购买时，用户可苹果端关闭
def paragraph_1684 : Clause :=
  clause 1684 "8.2" "cbbe653d2111eb00" [
    express .user .permission .provider [.«苹果端关闭»] { required := [.«苹果购买»] }]

-- 订阅 · 苹果手机且苹果购买时，用户可在账户设置订阅中取消夸克小说会员
def paragraph_1716 : Clause :=
  clause 1716 "8.2@1716" "8e78e324a2be91ba" [
    express .user .permission .provider [.«在账户设置订阅中取消夸克小说会员»]
      { required := [.«苹果手机», .«苹果购买»] }] (sources := [1684])

-- 安卓 · 使用安卓端时，用户可安卓端按指示关闭
def paragraph_1798 : Clause :=
  clause 1798 "8.3" "cbc1535ef3131043" [
    express .user .permission .provider [.«安卓端按指示关闭»] { required := [.«使用安卓端»] }]

-- 安卓 · 安卓端退订时，用户应依设置客服指引取消会员续费
def paragraph_1824 : Clause :=
  clause 1824 "8.3@1824" "d43071170476fd7e" [
    express .user .duty .provider [.«依设置客服指引取消会员续费»] { required := [.«安卓端退订»] }] (sources := [1798])

-- 鸿蒙 · 鸿蒙华为订阅用户时，用户可鸿蒙端按指引关闭
def paragraph_1880 : Clause :=
  clause 1880 "8.4" "0e10cb6f4381e630" [
    express .user .permission .provider [.«鸿蒙端按指引关闭»] { required := [.«鸿蒙华为订阅用户»] }]

-- 路径 · 鸿蒙华为订阅用户时，用户可经付费与账单订阅取消小说会员
def paragraph_1912 : Clause :=
  clause 1912 "8.4@1912" "b2f0187917b0278c" [
    express .user .permission .provider [.«经付费与账单订阅取消小说会员»] { required := [.«鸿蒙华为订阅用户»] },
    express .provider .effect .user [.«到期不再续费»]
      { required := [.«鸿蒙华为订阅用户», .«取消续费成功»] }] (sources := [1880])

-- 部分 · 部分用户可用入口，支付宝购买或微信购买时，用户可从会员中心管理订阅关闭
def paragraph_1998 : Clause :=
  clause 1998 "8.5" "6ac1a8aa4f85b35e" [
    express .user .permission .provider [.«从会员中心管理订阅关闭»]
      { required := [.«部分用户可用入口»],
        alternatives := [.«支付宝购买», .«微信购买»] },
    express .provider .effect .user [.«到期不再续费»] { required := [.«在该入口关闭成功»] }]

-- 当期 · 取消续费成功时，用户对应的效果为不影响当期生效权益
def paragraph_2071 : Clause :=
  clause 2071 "8.6" "bf89bceee38db198" [
    express .user .effect .provider [.«不影响当期生效权益»] { required := [.«取消续费成功»] },
    express .provider .effect .user [.«不退已付未享期限费用», .«到期不再续费»] { required := [.«取消续费成功»] }]

-- 在途 · 选择终止前已委托小说自动扣款时，平台对应的效果为既有指令仍有效
def paragraph_2140 : Clause :=
  clause 2140 "8.7" "70e0c8f9dea3c516" [
    express .provider .effect .user [.«既有指令仍有效»] { required := [.«选择终止前已委托小说自动扣款»] },
    express .provider .effect .user [.«不退基于既有指令扣取费用»] { required := [.«选择终止前已委托小说自动扣款», .«已据此扣费»] },
    express .user .advice .provider [.«联系客服»] { required := [.«确需退费»] }]

-- 截止 · 取消时间分别取用户选择和取消完成，扣款指令另看退订条款
def paragraph_2221 : Clause :=
  clause 2221 "1@2221" "34d581241bebd4fd" [
    express .provider .duty .user [.«到期前二十四小时自动划扣»] { required := [.«已开通续费», .«通过指定账户扣除下期费用»] },
    express .provider .duty .user [.«记入支付记录并同时延长会员期»] { required := [.«已开通续费», .«通过指定账户扣除下期费用»] },
    express .provider .possibility .user [.«状态显示延时»],
    express .provider .priority .user [.«自动续费状态»] (takesPriority := ["实际支付签约状态"]),
    express .provider .effect .user [.«按服务自动续订并扣款»]
      { required := [.«已开通续费»],
        excluded := [.«至少提前二十四小时选择取消»] } (reading := .cancelChosen),
    express .provider .effect .user [.«按服务自动续订并扣款»]
      { required := [.«已开通续费»],
        excluded := [.«至少提前二十四小时完成取消»] } (reading := .cancelCompleted)] (sources := [2071, 2140])
    (needs := ["实际支付签约状态"])

-- 归责 · 扣费出问题时，用户应配合查明原因
def paragraph_2390 : Clause :=
  clause 2390 "2@2390" "18c3441b65de25c7" [
    express .user .duty .provider [.«配合查明原因»] { required := [.«扣费出问题»] },
    express .parties .liability .provider [.«各自过错造成损失»] { required := [.«扣费出问题»] },
    express .parties .liability .provider [.«按过错程度担责»] { required := [.«双方过错不等致损»] },
    express .parties .liability .provider [.«均摊责任»] { required := [.«共同过错致损», .«无法区分各方过错»] }]

-- 变更 · 平台有权因业务技术等修订
def paragraph_2496 : Clause :=
  clause 2496 "3@2496" "1d5294248c52dba4" [
    express .provider .power .user [.«因业务技术等修订»],
    express .provider .duty .user [.«页面公示等告知»] { required := [.«修订»] },
    express .provider .noDuty .user [.«另行个别通知»] { required := [.«修订»] },
    express .user .permission .provider [.«取消并停用»] { required := [.«不同意修改»] },
    express .user .effect .provider [.«视为接受全部修改»] { required := [.«继续使用小说服务»] }]

-- 送达 · 平台可公告邮件短信站内信等有效方式通知
def paragraph_2650 : Clause :=
  clause 2650 "1@2650" "bbb2bc662ff83eb7" [
    express .provider .permission .user [.«公告邮件短信站内信等有效方式通知»],
    express .provider .effect .user [.«发送日视为送达»] { required := [.«已发送通知»] }]

-- 争议 · 双方对应的效果为适用中国法律及中国法院管辖
def paragraph_2723 : Clause :=
  clause 2723 "2@2723" "f6eaaede0608badd" [
    express .parties .effect .provider [.«适用中国法律及中国法院管辖»],
    express .parties .effort .provider [.«尽量友好协商»] { required := [.«就内容或履行有争议»] },
    express .parties .permission .provider [.«向广州市互联网法院起诉»] { required := [.«就内容或履行有争议», .«协商不成»] }]

def agreement : Agreement where
  version := "alibaba-quark-novelrenewal-cn-b2b98d40292a8902"
  operator := "夸克公司"
  clauses := [
    paragraph_48, paragraph_95, paragraph_238, paragraph_369,
    paragraph_622, paragraph_724, paragraph_867, paragraph_886,
    paragraph_924, paragraph_1049, paragraph_1101, paragraph_1140,
    paragraph_1176, paragraph_1328, paragraph_1361, paragraph_1464,
    paragraph_1488, paragraph_1530, paragraph_1614, paragraph_1670,
    paragraph_1684, paragraph_1716, paragraph_1798, paragraph_1824,
    paragraph_1880, paragraph_1912, paragraph_1998, paragraph_2071,
    paragraph_2140, paragraph_2221, paragraph_2390, paragraph_2496,
    paragraph_2650, paragraph_2723]

end Lean4Terms.Corporations.Alibaba.Quark.CN.NovelRenewal.Effective20250617Hb2b98d40
