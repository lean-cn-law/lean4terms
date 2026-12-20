import Lean4Terms.Domains.Terms.Agreement

namespace Lean4Terms.Corporations.Alibaba.QuarkDrive.CN.RenewalNotice.Effective20230606H915de272

open Lean4Terms.Agreements

-- 范围 · 双方对应的效果为个人团队等与动悦及合作单位就网盘会员续费委托扣款签约
def paragraph_62 : Clause :=
  clause 62 "@62" "45abfa4f90f68d73" [
    express .parties .effect .provider [.«个人团队等与动悦及合作单位就网盘会员续费委托扣款签约»]]

-- 阅读 · 用户应审慎理解尤其免责限制适法及争议
def paragraph_241 : Clause :=
  clause 241 "@241" "067eee59c5960a36" [
    express .user .duty .provider [.«审慎理解尤其免责限制适法及争议»],
    express .provider .duty .user [.«粗体下划线提示免责限制»],
    express .minor .duty .provider [.«监护人陪读»],
    express .user .permission .provider [.«咨询客服»] { required := [.«有协议疑问»] }]

-- 接受 · 选择使用续费时，用户对应的效果为视为接受续费条款及修改
def paragraph_359 : Clause :=
  clause 359 "@359" "48e8ed53df6ce95e" [
    express .user .effect .provider [.«视为接受续费条款及修改»] { required := [.«选择使用续费»] },
    express .user .duty .provider [.«不用或主动取消»] { required := [.«不同意条款或修改»] },
    express .user .effect .provider [.«视为接受全部条款»] { required := [.«使用自动续费»] }]

-- 授权 · 原文不可撤销底与主动退订分别考察
def paragraph_524 : Clause :=
  clause 524 "@524" "2cbe4c8c19c64d59" [
    express .user .effect .provider [.«表为不可撤销授权到期前后代扣含充值通信账户»] { required := [.«已开通续费»] },
    express .user .permission .provider [.«购买时按页面选择计费周期»],
    express .provider .effect .user [.«提供续费须已绑且可成功扣款»]]

-- 入口 · 夸克网盘入口开通时，用户对应的效果为视为授权公司及关联公司到期前后从绑定支付渠道代扣、每号每次仅一个类别计费周期生效
def paragraph_779 : Clause :=
  clause 779 "2(1)" "8d1ccb083cf137bf" [
    express .user .effect .provider [.«视为授权公司及关联公司到期前后从绑定支付渠道代扣», .«每号每次仅一个类别计费周期生效»]
      { required := [.«夸克网盘入口开通»] }]

-- 苹果 · 苹果端开通自动续费时，用户对应的效果为视为授权公司及关联方到期前后代扣苹果账户余额
def paragraph_935 : Clause :=
  clause 935 "@935" "c8ee5b71e94bf256" [
    express .user .effect .provider [.«视为授权公司及关联方到期前后代扣苹果账户余额»] { required := [.«苹果端开通自动续费»] }]

-- 事由 · 变更或终止的列举
def paragraph_1030 : Clause :=
  clause 1030 "2(2)" "662c7625354c4bd2" [] (reason := "变更或终止的列举")

-- 主动 · 关闭夸克账号或到期未续时，用户对应的效果为属主动变更或终止
def paragraph_1056 : Clause :=
  clause 1056 "2(2).i" "41db569b3a205831" [
    express .user .effect .provider [.«属主动变更或终止»]
      { alternatives := [.«关闭夸克账号», .«到期未续»] }] (sources := [1030])

-- 余额 · 用户应定期关注并保证足额
def paragraph_1092 : Clause :=
  clause 1092 "2(2).ii" "3fce2b156fd37d8c" [
    express .user .duty .provider [.«定期关注并保证足额»],
    express .provider .effect .user [.«相关会员无法继续»]
      { required := [.«余额不足等致续费失败»] }] (sources := [1030])

-- 违约 · 本项对公示用了同意字样，对应具体公示待查
def paragraph_1218 : Clause :=
  clause 1218 "2(2).iii" "a4a607454123efc5" [
    express .provider .effect .user [.«属变更或终止情形»]
      { required := [.«因违反相关协议政策规则主动变更或终止»] }] (sources := [1030])
    (needs := ["夸克软件许可及服务协议", "夸克账号服务协议", "网盘服务协议", "夸克隐私政策", "服务公示"])

-- 外因 · 国家或部门要求或不可抗力事件时，平台对应的效果为属变更中止或终止情形
def paragraph_1309 : Clause :=
  clause 1309 "2(2).iv" "e9b8c6dcbef9c43d" [
    express .provider .effect .user [.«属变更中止或终止情形»]
      { alternatives := [.«国家或部门要求», .«不可抗力事件»] }] (sources := [1030])

-- 其他 · 法规或业务调整等需变更终止时，平台对应的效果为属变更或终止情形
def paragraph_1351 : Clause :=
  clause 1351 "2(2).v" "54ad02a0b097dde0" [
    express .provider .effect .user [.«属变更或终止情形»]
      { required := [.«法规或业务调整等需变更终止»] }] (sources := [1030])

-- 长效 · 排除公司另定时，平台对应的效果为长期有效
def paragraph_1400 : Clause :=
  clause 1400 "3(1)" "130c85205b1d32bf" [
    express .provider .effect .user [.«长期有效»] { excluded := [.«公司另定»] }]

-- 提示 · 仅购自动续费套餐时，平台对应的效果为期满前自动续费
def paragraph_1437 : Clause :=
  clause 1437 "3(2)" "cf1fb62aadda06be" [
    express .provider .effect .user [.«期满前自动续费»] { required := [.«仅购自动续费套餐»] },
    express .provider .duty .user [.«期满前短信站内信等续费提示»] { required := [.«仅购自动续费套餐», .«有变更»] },
    express .provider .power .user [.«视为委托按默认方式继续收款»]
      { required := [.«仅购自动续费套餐», .«有变更», .«发出提示»],
        alternatives := [.«未确认», .«回复未满足系统要求»] }]

-- 时长 · 普通一次性会员有效期与续费并存时，平台应优先自动续费
def paragraph_1616 : Clause :=
  clause 1616 "3(3)" "d9210c457f97ecb0" [
    express .provider .duty .user [.«优先自动续费»] { required := [.«普通一次性会员有效期与续费并存»] },
    express .provider .effect .user [.«暂停普通会员剩余期间»] { required := [.«普通会员后再购月续费»] }]

-- 取消 · 用户可自主选择是否取消
def paragraph_1769 : Clause :=
  clause 1769 "3(4)" "e5a0d1ed6d3479ec" [
    express .user .permission .provider [.«自主选择是否取消»],
    express .provider .permission .user [.«扣款尝试»] { required := [.«已开通续费», .«选择不取消»] },
    express .provider .duty .user [.«开通下期续费服务»] { required := [.«自动扣款成功»] },
    express .provider .duty .user [.«按当时有效价格收下期费用»] { required := [.«续费时或之前调价»] }]

-- 扣款 · 委托自动扣款已扣费时，用户对应的效果为视为订购相关付费服务
def paragraph_1904 : Clause :=
  clause 1904 "3(5)" "c873311365f9ac5f" [
    express .user .effect .provider [.«视为订购相关付费服务»] { required := [.«委托自动扣款已扣费»] },
    express .provider .effect .user [.«不退已支付费用»]
      { required := [.«委托自动扣款已扣费»] }]
    (needs := ["网盘会员服务协议"])

-- 路径 · 用户可登录网盘个人中心关闭
def paragraph_2052 : Clause :=
  clause 2052 "4(1)" "09a5a75f6b433188" [
    express .user .permission .provider [.«登录网盘个人中心关闭»],
    express .user .permission .provider [.«经苹果设置订阅取消»] { required := [.«苹果端开通自动续费»] }]

-- 当期 · 取消续费成功时，用户对应的效果为不影响当期生效权益
def paragraph_2209 : Clause :=
  clause 2209 "4(2)" "04efe8c2d9c49fae" [
    express .user .effect .provider [.«不影响当期生效权益»] { required := [.«取消续费成功»] },
    express .provider .effect .user [.«不退已付未享期限费用», .«到期不再续费»] { required := [.«取消续费成功»] }]

-- 在途 · 选择终止前已委托网盘自动扣款时，平台对应的效果为既有指令仍有效
def paragraph_2278 : Clause :=
  clause 2278 "4(3)" "a2fffc704f9530f3" [
    express .provider .effect .user [.«既有指令仍有效»] { required := [.«选择终止前已委托网盘自动扣款»] },
    express .provider .effect .user [.«不退基于既有指令扣取费用»] { required := [.«选择终止前已委托网盘自动扣款», .«已据此扣费»] }]

-- 截止 · 取消时间分别取用户选择和取消完成，扣款指令另看退订条款
def paragraph_2354 : Clause :=
  clause 2354 "二(1)" "85ce551c886c6a18" [
    express .provider .duty .user [.«到期前二十四小时自动划扣»] { required := [.«已开通续费», .«通过指定账户扣除下期费用»] },
    express .provider .duty .user [.«记入支付记录并同时延长会员期»] { required := [.«已开通续费», .«通过指定账户扣除下期费用»] },
    express .provider .possibility .user [.«状态显示延时»],
    express .provider .priority .user [.«自动续费状态»] (takesPriority := ["实际支付签约状态"]),
    express .provider .effect .user [.«按服务自动续订并扣款»]
      { required := [.«已开通续费»],
        excluded := [.«至少提前二十四小时选择取消»] } (reading := .cancelChosen),
    express .provider .effect .user [.«按服务自动续订并扣款»]
      { required := [.«已开通续费»],
        excluded := [.«至少提前二十四小时完成取消»] } (reading := .cancelCompleted)] (sources := [2209, 2278])
    (needs := ["实际支付签约状态"])

-- 归责 · 扣费出问题时，双方应配合查明原因
def paragraph_2529 : Clause :=
  clause 2529 "二(2)" "c7b7c49d2e92325d" [
    express .parties .duty .provider [.«配合查明原因»] { required := [.«扣费出问题»] },
    express .parties .liability .provider [.«各自过错造成损失»] { required := [.«扣费出问题»] },
    express .parties .liability .provider [.«按过错程度担责»] { required := [.«双方过错不等致损»] },
    express .parties .liability .provider [.«均摊责任»] { required := [.«共同过错致损», .«无法区分各方过错»] }]

-- 变更 · 平台有权因业务技术等修订
def paragraph_2640 : Clause :=
  clause 2640 "二(3)" "a19b58b23b4d30aa" [
    express .provider .power .user [.«因业务技术等修订»],
    express .provider .duty .user [.«页面公示等告知»] { required := [.«修订»] },
    express .provider .noDuty .user [.«另行个别通知»] { required := [.«修订»] },
    express .user .permission .provider [.«取消并停用»] { required := [.«不同意修改»] },
    express .user .effect .provider [.«视为接受全部修改»] { required := [.«继续使用网盘服务»] }]

-- 事前 · 平台可扣款前通知
def paragraph_2797 : Clause :=
  clause 2797 "二(4)" "bf044f4f9f28e806" [
    express .provider .permission .user [.«扣款前通知»],
    express .user .permission .provider [.«在要求时间内选择取消»],
    express .provider .permission .user [.«扣款尝试»] { required := [.«已开通续费», .«选择不取消»] },
    express .provider .duty .user [.«开通下期会员服务»] { required := [.«自动扣款成功»] }]

-- 调价 · 扣款时或之前调价时，平台应按当时有效价格收下期费用
def paragraph_2898 : Clause :=
  clause 2898 "二(5)" "22151ecfc9a69201" [
    express .provider .duty .user [.«按当时有效价格收下期费用»] { required := [.«扣款时或之前调价»] }]

-- 送达 · 平台可公告邮件短信等有效方式通知
def paragraph_2951 : Clause :=
  clause 2951 "1" "abdf2e073aca71ea" [
    express .provider .permission .user [.«公告邮件短信等有效方式通知»],
    express .provider .effect .user [.«发送日视为送达»] { required := [.«已发送通知»] }]

-- 争议 · 双方对应的效果为适用中国法律及中国法院管辖
def paragraph_3021 : Clause :=
  clause 3021 "2" "d104846d284924f3" [
    express .parties .effect .provider [.«适用中国法律及中国法院管辖»],
    express .parties .effort .provider [.«尽量友好协商»] { required := [.«就内容或履行有争议»] },
    express .parties .permission .provider [.«向广州互联网法院起诉»] { required := [.«就内容或履行有争议», .«协商不成»] }]

def agreement : Agreement where
  version := "alibaba-quarkdrive-renewalnotice-cn-915de2724c7df531"
  operator := "广州市动悦信息技术有限公司及其合作单位"
  clauses := [
    paragraph_62, paragraph_241, paragraph_359, paragraph_524,
    paragraph_779, paragraph_935, paragraph_1030, paragraph_1056,
    paragraph_1092, paragraph_1218, paragraph_1309, paragraph_1351,
    paragraph_1400, paragraph_1437, paragraph_1616, paragraph_1769,
    paragraph_1904, paragraph_2052, paragraph_2209, paragraph_2278,
    paragraph_2354, paragraph_2529, paragraph_2640, paragraph_2797,
    paragraph_2898, paragraph_2951, paragraph_3021]

end Lean4Terms.Corporations.Alibaba.QuarkDrive.CN.RenewalNotice.Effective20230606H915de272
