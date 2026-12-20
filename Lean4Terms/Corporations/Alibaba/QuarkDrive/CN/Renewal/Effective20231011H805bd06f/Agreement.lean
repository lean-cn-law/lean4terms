import Lean4Terms.Domains.Terms.Agreement

namespace Lean4Terms.Corporations.Alibaba.QuarkDrive.CN.Renewal.Effective20231011H805bd06f

open Lean4Terms.Agreements

-- 范围 · 双方对应的效果为个人团队等与动悦及合作单位就网盘会员续费委托扣款签约
def paragraph_47 : Clause :=
  clause 47 "@47" "45abfa4f90f68d73" [
    express .parties .effect .provider [.«个人团队等与动悦及合作单位就网盘会员续费委托扣款签约»]]

-- 阅读 · 用户应审慎理解尤其免责限制适法及争议
def paragraph_226 : Clause :=
  clause 226 "@226" "be34bec89d45430e" [
    express .user .duty .provider [.«审慎理解尤其免责限制适法及争议»],
    express .provider .duty .user [.«黑体加粗提示免责限制»],
    express .minor .duty .provider [.«监护人陪读»],
    express .user .permission .provider [.«咨询客服»] { required := [.«有协议疑问»] }]

-- 接受 · 选择使用续费时，用户对应的效果为视为接受续费条款及修改
def paragraph_347 : Clause :=
  clause 347 "@347" "e326f212106e71f1" [
    express .user .effect .provider [.«视为接受续费条款及修改»] { required := [.«选择使用续费»] },
    express .user .duty .provider [.«不用或主动取消»] { required := [.«不同意条款或修改»] }]

-- 周期 · 用户可购买时按页面选择计费周期
def paragraph_481 : Clause :=
  clause 481 "@481" "1a16a9169ac10b56" [
    express .user .permission .provider [.«购买时按页面选择计费周期»],
    express .provider .effect .user [.«提供续费须已绑且可成功扣款»],
    express .provider .permission .user [.«期满前后尝试代扣下期费用»] { required := [.«已开通续费»] },
    express .group .permission .user [.«期满前后尝试代扣下期费用»] { required := [.«已开通续费», .«属关联公司»] }]

-- 开通 · 夸克或高清版网盘入口开通或电脑客户端或网页等开通时，用户对应的效果为视为授权公司及关联公司到期前后从绑定支付渠道代扣
def paragraph_725 : Clause :=
  clause 725 "2(1)" "842d83ad33921e7e" [
    express .user .effect .provider [.«视为授权公司及关联公司到期前后从绑定支付渠道代扣»]
      { alternatives := [.«夸克或高清版网盘入口开通», .«电脑客户端或网页等开通»] },
    express .user .effect .provider [.«每号每次仅一个类别计费周期生效»] { required := [.«通过网盘相关入口开通»] }]

-- 苹果 · 苹果端开通自动续费时，用户对应的效果为视为授权公司及关联方经苹果到期前后代扣绑定账户
def paragraph_907 : Clause :=
  clause 907 "@907" "a9ecd146775f27d7" [
    express .user .effect .provider [.«视为授权公司及关联方经苹果到期前后代扣绑定账户»] { required := [.«苹果端开通自动续费»] }]

-- 事由 · 变更或终止的列举
def paragraph_1004 : Clause :=
  clause 1004 "2(2)" "662c7625354c4bd2" [] (reason := "变更或终止的列举")

-- 取消 · 注销夸克账号或按规定方式取消或会员权益调整升级引发终止重签时，用户对应的效果为属主动变更或终止
def paragraph_1030 : Clause :=
  clause 1030 "2(2).i" "4f13b261063f004f" [
    express .user .effect .provider [.«属主动变更或终止»]
      { alternatives := [.«注销夸克账号», .«按规定方式取消», .«会员权益调整升级引发终止重签»] }] (sources := [1004])

-- 余额 · 用户应定期关注并保证足额
def paragraph_1114 : Clause :=
  clause 1114 "2(2).ii" "c6e80cbbd51190df" [
    express .user .duty .provider [.«定期关注并保证足额»],
    express .provider .effect .user [.«相关会员无法继续»] { required := [.«余额不足等致续费失败»] },
    express .provider .duty .user [.«到期后尝试重扣»]
      { required := [.«余额不足等致续费失败»],
        excluded := [.«续费服务已变更», .«续费服务终止»] }] (sources := [1004])

-- 违约 · 本项对公示用了同意字样，对应具体公示待查
def paragraph_1301 : Clause :=
  clause 1301 "2(2).iii" "fbc0bf89b048e885" [
    express .provider .effect .user [.«属变更或终止情形»]
      { required := [.«因违反相关协议政策规则主动变更或终止»] }] (sources := [1004])
    (needs := ["夸克用户协议", "网盘服务协议", "网盘会员服务协议", "基本功能隐私政策", "服务公示"])

-- 外因 · 国家或部门要求或不可抗力事件时，平台对应的效果为属变更中止或终止情形
def paragraph_1393 : Clause :=
  clause 1393 "2(2).iv" "e9b8c6dcbef9c43d" [
    express .provider .effect .user [.«属变更中止或终止情形»]
      { alternatives := [.«国家或部门要求», .«不可抗力事件»] }] (sources := [1004])

-- 其他 · 法规或业务调整等需变更终止时，平台对应的效果为属变更或终止情形
def paragraph_1435 : Clause :=
  clause 1435 "2(2).v" "54ad02a0b097dde0" [
    express .provider .effect .user [.«属变更或终止情形»]
      { required := [.«法规或业务调整等需变更终止»] }] (sources := [1004])

-- 期间 · 选择接受或使用自动续费时，双方对应的效果为续费协议生效
def paragraph_1484 : Clause :=
  clause 1484 "3(1)" "ba51bf8d2c0e607a" [
    express .parties .effect .provider [.«续费协议生效»] { alternatives := [.«选择接受», .«使用自动续费»] },
    express .parties .effect .provider [.«续费协议终止»] { alternatives := [.«用户终止自动续费», .«注销会员资格»] }]

-- 提醒 · 已开通续费时，平台应期满前发送消息站内信等续费提示
def paragraph_1528 : Clause :=
  clause 1528 "3(2)" "c3154293031e2380" [
    express .provider .duty .user [.«期满前发送消息站内信等续费提示»] { required := [.«已开通续费»] },
    express .provider .power .user [.«视为委托按默认方式继续收款»]
      { required := [.«已开通续费»],
        excluded := [.«按规定方式取消»] },
    express .user .effect .provider [.«无法收到提醒»] { required := [.«卸载夸克或注销账号致无法使用»] },
    express .user .duty .provider [.«关注扣费及时取消»]
      { required := [.«卸载夸克或注销账号致无法使用»] }]
    (needs := ["第一部分退订指引"])

-- 时长 · 普通一次性会员有效期与续费并存时，平台应优先提供自动续费
def paragraph_1741 : Clause :=
  clause 1741 "3(3)" "29579c5fff9f847c" [
    express .provider .duty .user [.«优先提供自动续费»] { required := [.«普通一次性会员有效期与续费并存»] },
    express .provider .duty .user [.«继续消耗一次性会员»] { required := [.«续费服务终止», .«仍有一次性会员余额»] }]

-- 取消 · 用户可随时按规定方式取消
def paragraph_1842 : Clause :=
  clause 1842 "3(4)" "d167e4b4402cc14a" [
    express .user .permission .provider [.«随时按规定方式取消»],
    express .provider .duty .user [.«会员到期后不再自动续费»] { required := [.«已取消自动续费»] },
    express .provider .permission .user [.«扣款尝试»]
      { required := [.«已开通续费»],
        excluded := [.«已选择取消»] },
    express .provider .duty .user [.«开通下期续费服务»] { required := [.«自动扣款成功»] },
    express .provider .duty .user [.«按当时有效价格收下期费用»] { required := [.«续费时或之前调价»] }]

-- 扣款 · 委托自动扣款已扣费时，用户对应的效果为视为订购相关付费服务
def paragraph_2001 : Clause :=
  clause 2001 "3(5)" "c873311365f9ac5f" [
    express .user .effect .provider [.«视为订购相关付费服务»] { required := [.«委托自动扣款已扣费»] },
    express .provider .effect .user [.«不退已支付费用»]
      { required := [.«委托自动扣款已扣费»] }]
    (needs := ["网盘会员服务协议"])

-- 支付 · 微信购买或支付宝购买时，用户可在对应客户端关闭
def paragraph_2149 : Clause :=
  clause 2149 "4(1)" "343afe2ce9be39a7" [
    express .user .permission .provider [.«在对应客户端关闭»] { alternatives := [.«微信购买», .«支付宝购买»] }]

-- 支付宝 · 支付宝购买时，用户可在免密自动扣款中解约关闭夸克网盘会员
def paragraph_2191 : Clause :=
  clause 2191 "@2191" "649045a714a4daa2" [
    express .user .permission .provider [.«在免密自动扣款中解约关闭夸克网盘会员»]
      { required := [.«支付宝购买»] }] (sources := [2149])

-- 微信 · 微信购买时，用户可在钱包支付设置自动续费中关闭
def paragraph_2275 : Clause :=
  clause 2275 "@2275" "70a8419cbf50bbff" [
    express .user .permission .provider [.«在钱包支付设置自动续费中关闭»]
      { required := [.«微信购买»] }] (sources := [2149])

-- 准据 · 平台适用顺序为取消操作
def paragraph_2331 : Clause :=
  clause 2331 "@2331" "cccdc0be9f999c19" [
    express .provider .priority .user [.«取消操作»]
      (takesPriority := ["支付平台展示"])] (sources := [2149])
    (needs := ["支付平台展示"])

-- 苹果 · 苹果购买时，用户可苹果端关闭
def paragraph_2345 : Clause :=
  clause 2345 "4(2)" "a013c6a925244fbb" [
    express .user .permission .provider [.«苹果端关闭»] { required := [.«苹果购买»] }]

-- 订阅 · 苹果手机且苹果购买时，用户可在账户设置订阅中取消夸克网盘会员
def paragraph_2377 : Clause :=
  clause 2377 "@2377" "3ac8008e8a9b11cf" [
    express .user .permission .provider [.«在账户设置订阅中取消夸克网盘会员»]
      { required := [.«苹果手机», .«苹果购买»] }] (sources := [2345])

-- 安卓 · 使用安卓端时，用户可安卓端按指示关闭
def paragraph_2459 : Clause :=
  clause 2459 "4(3)" "d21fd3344226a460" [
    express .user .permission .provider [.«安卓端按指示关闭»] { required := [.«使用安卓端»] }]

-- 客服 · 安卓端退订时，用户应依设置客服指引取消夸克网盘会员续费
def paragraph_2485 : Clause :=
  clause 2485 "@2485" "e4163aea80ab2fc6" [
    express .user .duty .provider [.«依设置客服指引取消夸克网盘会员续费»]
      { required := [.«安卓端退订»] }] (sources := [2459])

-- 当期 · 取消续费成功时，用户对应的效果为不影响当期生效权益
def paragraph_2545 : Clause :=
  clause 2545 "4(4)" "9631a6d63213950c" [
    express .user .effect .provider [.«不影响当期生效权益»] { required := [.«取消续费成功»] },
    express .provider .effect .user [.«不退已付未享期限费用», .«到期不再续费»] { required := [.«取消续费成功»] }]

-- 在途 · 选择终止前已委托网盘自动扣款时，平台对应的效果为既有指令仍有效
def paragraph_2614 : Clause :=
  clause 2614 "4(5)" "080176830b5f98a2" [
    express .provider .effect .user [.«既有指令仍有效»] { required := [.«选择终止前已委托网盘自动扣款»] },
    express .provider .effect .user [.«不退基于既有指令扣取费用»] { required := [.«选择终止前已委托网盘自动扣款», .«已据此扣费»] }]

-- 截止 · 取消时间分别取用户选择和取消完成，扣款指令另看退订条款
def paragraph_2690 : Clause :=
  clause 2690 "二(1)" "85ce551c886c6a18" [
    express .provider .duty .user [.«到期前二十四小时自动划扣»] { required := [.«已开通续费», .«通过指定账户扣除下期费用»] },
    express .provider .duty .user [.«记入支付记录并同时延长会员期»] { required := [.«已开通续费», .«通过指定账户扣除下期费用»] },
    express .provider .possibility .user [.«状态显示延时»],
    express .provider .priority .user [.«自动续费状态»] (takesPriority := ["实际支付签约状态"]),
    express .provider .effect .user [.«按服务自动续订并扣款»]
      { required := [.«已开通续费»],
        excluded := [.«至少提前二十四小时选择取消»] } (reading := .cancelChosen),
    express .provider .effect .user [.«按服务自动续订并扣款»]
      { required := [.«已开通续费»],
        excluded := [.«至少提前二十四小时完成取消»] } (reading := .cancelCompleted)] (sources := [2545, 2614])
    (needs := ["实际支付签约状态"])

-- 归责 · 扣费出问题时，双方应配合查明原因
def paragraph_2865 : Clause :=
  clause 2865 "二(2)" "c7b7c49d2e92325d" [
    express .parties .duty .provider [.«配合查明原因»] { required := [.«扣费出问题»] },
    express .parties .liability .provider [.«各自过错造成损失»] { required := [.«扣费出问题»] },
    express .parties .liability .provider [.«按过错程度担责»] { required := [.«双方过错不等致损»] },
    express .parties .liability .provider [.«均摊责任»] { required := [.«共同过错致损», .«无法区分各方过错»] }]

-- 变更 · 平台有权因业务技术等修订
def paragraph_2976 : Clause :=
  clause 2976 "二(3)" "a19b58b23b4d30aa" [
    express .provider .power .user [.«因业务技术等修订»],
    express .provider .duty .user [.«页面公示等告知»] { required := [.«修订»] },
    express .provider .noDuty .user [.«另行个别通知»] { required := [.«修订»] },
    express .user .permission .provider [.«取消并停用»] { required := [.«不同意修改»] },
    express .user .effect .provider [.«视为接受全部修改»] { required := [.«继续使用网盘服务»] }]

-- 调价 · 扣款时或之前调价时，平台应按当时有效价格收下期费用
def paragraph_3133 : Clause :=
  clause 3133 "二(4)" "a6f26c837c0941bf" [
    express .provider .duty .user [.«按当时有效价格收下期费用»] { required := [.«扣款时或之前调价»] }]

-- 送达 · 平台可公告站内信等有效方式通知
def paragraph_3186 : Clause :=
  clause 3186 "1" "b9da05ac29f576fb" [
    express .provider .permission .user [.«公告站内信等有效方式通知»],
    express .provider .effect .user [.«发送日视为送达»] { required := [.«已发送通知»] }]

-- 争议 · 双方对应的效果为适用中国法律及中国法院管辖
def paragraph_3250 : Clause :=
  clause 3250 "2" "d104846d284924f3" [
    express .parties .effect .provider [.«适用中国法律及中国法院管辖»],
    express .parties .effort .provider [.«尽量友好协商»] { required := [.«就内容或履行有争议»] },
    express .parties .permission .provider [.«向广州互联网法院起诉»] { required := [.«就内容或履行有争议», .«协商不成»] }]

def agreement : Agreement where
  version := "alibaba-quarkdrive-renewal-cn-805bd06ff42deab5"
  operator := "广州市动悦信息技术有限公司及其合作单位"
  clauses := [
    paragraph_47, paragraph_226, paragraph_347, paragraph_481,
    paragraph_725, paragraph_907, paragraph_1004, paragraph_1030,
    paragraph_1114, paragraph_1301, paragraph_1393, paragraph_1435,
    paragraph_1484, paragraph_1528, paragraph_1741, paragraph_1842,
    paragraph_2001, paragraph_2149, paragraph_2191, paragraph_2275,
    paragraph_2331, paragraph_2345, paragraph_2377, paragraph_2459,
    paragraph_2485, paragraph_2545, paragraph_2614, paragraph_2690,
    paragraph_2865, paragraph_2976, paragraph_3133, paragraph_3186,
    paragraph_3250]

end Lean4Terms.Corporations.Alibaba.QuarkDrive.CN.Renewal.Effective20231011H805bd06f
