import Lean4Terms.Domains.Terms.Agreement

namespace Lean4Terms.Corporations.Alibaba.Quark.CN.ScanRenewal.Effective20250924H20d032ba

open Lean4Terms.Agreements

-- 范围 · 双方对应的效果为个人团队等与动悦及合作单位就扫描王含图文大会员续费签约
def paragraph_49 : Clause :=
  clause 49 "@49" "59db088f5bc76e64" [
    express .parties .effect .provider [.«个人团队等与动悦及合作单位就扫描王含图文大会员续费签约»]]

-- 组成 · 用户应使用前认真阅读尤其免责限制争议管辖条款
def paragraph_245 : Clause :=
  clause 245 "@245" "c7b1348f3c50850c" [
    express .user .duty .provider [.«使用前认真阅读尤其免责限制争议管辖条款»],
    express .provider .duty .user [.«黑体加粗下划线提示重大利害条款»],
    express .parties .effect .provider [.«与相关协议不可分»],
    express .provider .priority .user [.«续费条款冲突»]
      { required := [.«与所列其他协议冲突»] }
      (takesPriority := ["本续费协议"])]
    (needs := ["本续费协议", "夸克用户协议", "夸克基本功能隐私政策", "扫描王用户协议", "扫描王隐私政策", "扫描王会员服务协议"])

-- 前提 · 用户对应的效果为同意本协议是使用及同意自动续费先决条件
def paragraph_493 : Clause :=
  clause 493 "@493" "43e5aaaa484a1008" [
    express .user .effect .provider [.«同意本协议是使用及同意自动续费先决条件»]]

-- 周期 · 用户可购买时按页面选择计费周期
def paragraph_555 : Clause :=
  clause 555 "@555" "48cd662df199f70c" [
    express .user .permission .provider [.«购买时按页面选择计费周期»],
    express .provider .effect .user [.«提供续费须已绑且可成功扣款»],
    express .provider .effect .user [.«提供续费以已开通会员为前提»],
    express .provider .permission .user [.«期限届满前二十四小时代扣含充值通信账户»] { required := [.«已开通续费»] },
    express .group .permission .user [.«期限届满前二十四小时代扣含充值通信账户»] { required := [.«已开通续费», .«属关联公司»] }]

-- 渠道 · 扫描王频道开通或独立端开通时，用户对应的效果为视为授权公司及关联公司到期前二十四小时代扣、每号每次仅一个类别计费周期生效
def paragraph_851 : Clause :=
  clause 851 "@851" "3691402417ed14f5" [
    express .user .effect .provider [.«视为授权公司及关联公司到期前二十四小时代扣», .«每号每次仅一个类别计费周期生效»]
      { alternatives := [.«扫描王频道开通», .«独立端开通»] }]

-- 苹果 · 苹果端开通自动续费时，用户对应的效果为视为授权扫描王到期前代扣苹果账户余额
def paragraph_1025 : Clause :=
  clause 1025 "@1025" "5c0de51c2d6498ae" [
    express .user .effect .provider [.«视为授权扫描王到期前代扣苹果账户余额»] { required := [.«苹果端开通自动续费»] }]

-- 事由 · 变更或终止的列举
def paragraph_1118 : Clause :=
  clause 1118 "(1)(2)" "662c7625354c4bd2" [] (reason := "变更或终止的列举")

-- 主动 · 关闭夸克账号或注销夸克账号或到期未续时，用户对应的效果为属主动变更或终止
def paragraph_1144 : Clause :=
  clause 1144 "(1)(2).i" "06cde4ffa10c9efc" [
    express .user .effect .provider [.«属主动变更或终止»]
      { alternatives := [.«关闭夸克账号», .«注销夸克账号», .«到期未续»] }] (sources := [1118])

-- 余额 · 用户应定期关注并保证足额
def paragraph_1182 : Clause :=
  clause 1182 "(1)(2).ii" "a9fbf65920a98022" [
    express .user .duty .provider [.«定期关注并保证足额»],
    express .provider .effect .user [.«相关会员无法继续»]
      { required := [.«余额不足等致续费失败»] }] (sources := [1118])

-- 违约 · 因违反相关协议政策规则主动变更或终止时，平台对应的效果为属变更或终止情形
def paragraph_1307 : Clause :=
  clause 1307 "(1)(2).iii" "1af3106c1346ec98" [
    express .provider .effect .user [.«属变更或终止情形»]
      { required := [.«因违反相关协议政策规则主动变更或终止»] }] (sources := [1118])
    (needs := ["夸克用户协议", "夸克隐私权政策", "扫描王用户协议", "扫描王隐私政策", "扫描王会员协议", "公示规则"])

-- 外因 · 国家或部门要求或不可抗力事件时，平台对应的效果为属变更中止或终止情形
def paragraph_1412 : Clause :=
  clause 1412 "(1)(2).iv" "043446eb0354f805" [
    express .provider .effect .user [.«属变更中止或终止情形»]
      { alternatives := [.«国家或部门要求», .«不可抗力事件»] }] (sources := [1118])

-- 其他 · 法规或业务调整等需变更终止时，平台对应的效果为属变更或终止情形
def paragraph_1455 : Clause :=
  clause 1455 "(1)(2).v" "b021c117c0c782e8" [
    express .provider .effect .user [.«属变更或终止情形»]
      { required := [.«法规或业务调整等需变更终止»] }] (sources := [1118])

-- 期间 · 选择接受或使用自动续费时，双方对应的效果为续费协议生效
def paragraph_1505 : Clause :=
  clause 1505 "3(1)" "ba51bf8d2c0e607a" [
    express .parties .effect .provider [.«续费协议生效»] { alternatives := [.«选择接受», .«使用自动续费»] },
    express .parties .effect .provider [.«续费协议终止»] { alternatives := [.«用户终止自动续费», .«注销会员资格»] }]

-- 提醒 · 已开通续费时，平台应期满前发送消息站内信等续费提示
def paragraph_1549 : Clause :=
  clause 1549 "3(2)" "be49116d129d5304" [
    express .provider .duty .user [.«期满前发送消息站内信等续费提示»] { required := [.«已开通续费»] },
    express .provider .power .user [.«视为委托按默认方式继续收款»]
      { required := [.«已开通续费»],
        excluded := [.«按规定方式取消»] },
    express .user .effect .provider [.«无法收到提醒»] { required := [.«卸载夸克或注销夸克应用账号致无法使用»] },
    express .user .duty .provider [.«关注扣费及时取消»]
      { required := [.«卸载夸克或注销夸克应用账号致无法使用»] }]
    (needs := ["第一部分退订指引"])

-- 扣款 · 已开通续费且选择不取消时，平台可扣款尝试
def paragraph_1772 : Clause :=
  clause 1772 "3(3)" "2c31826e9cacd316" [
    express .provider .permission .user [.«扣款尝试»] { required := [.«已开通续费», .«选择不取消»] },
    express .provider .duty .user [.«开通下期续费服务»] { required := [.«自动扣款成功»] },
    express .provider .duty .user [.«按当时有效价格收下期费用»] { required := [.«续费时或之前调价»] }]

-- 扣款 · 委托自动扣款已扣费时，用户对应的效果为视为订购相关付费服务
def paragraph_1896 : Clause :=
  clause 1896 "3(4)" "8ced8a62c6782e82" [
    express .user .effect .provider [.«视为订购相关付费服务»] { required := [.«委托自动扣款已扣费»] },
    express .provider .effect .user [.«不退已支付费用»] { required := [.«委托自动扣款已扣费»] },
    express .user .advice .provider [.«联系客服»] { required := [.«确需退费»] }]

-- 支付 · 微信购买或支付宝购买时，用户可在对应客户端关闭
def paragraph_2017 : Clause :=
  clause 2017 "4(1)" "343afe2ce9be39a7" [
    express .user .permission .provider [.«在对应客户端关闭»] { alternatives := [.«微信购买», .«支付宝购买»] }]

-- 支付宝 · 支付宝购买时，用户可在免密自动扣款中解约关闭夸克扫描王会员
def paragraph_2059 : Clause :=
  clause 2059 "@2059" "badc3e281c9a018e" [
    express .user .permission .provider [.«在免密自动扣款中解约关闭夸克扫描王会员»]
      { required := [.«支付宝购买»] }] (sources := [2017])

-- 微信 · 微信购买时，用户可在钱包支付设置自动续费中关闭
def paragraph_2144 : Clause :=
  clause 2144 "@2144" "70a8419cbf50bbff" [
    express .user .permission .provider [.«在钱包支付设置自动续费中关闭»]
      { required := [.«微信购买»] }] (sources := [2017])

-- 准据 · 平台适用顺序为取消操作
def paragraph_2200 : Clause :=
  clause 2200 "@2200" "cccdc0be9f999c19" [
    express .provider .priority .user [.«取消操作»]
      (takesPriority := ["支付平台展示"])] (sources := [2017])
    (needs := ["支付平台展示"])

-- 苹果 · 苹果购买时，用户可苹果端关闭
def paragraph_2214 : Clause :=
  clause 2214 "4(2)" "a013c6a925244fbb" [
    express .user .permission .provider [.«苹果端关闭»] { required := [.«苹果购买»] }]

-- 订阅 · 苹果手机且苹果购买时，用户可在账户设置订阅中取消夸克扫描王会员
def paragraph_2246 : Clause :=
  clause 2246 "@2246" "b26f2565e45a4e4e" [
    express .user .permission .provider [.«在账户设置订阅中取消夸克扫描王会员»]
      { required := [.«苹果手机», .«苹果购买»] }] (sources := [2214])

-- 安卓 · 使用安卓端时，用户可安卓端按指示关闭
def paragraph_2329 : Clause :=
  clause 2329 "4(3)" "d21fd3344226a460" [
    express .user .permission .provider [.«安卓端按指示关闭»] { required := [.«使用安卓端»] }]

-- 安卓 · 安卓端时，用户可会员中心管理订阅现有套餐关闭
def paragraph_2355 : Clause :=
  clause 2355 "@2355" "865d21e7f699b754" [
    express .user .permission .provider [.«会员中心管理订阅现有套餐关闭»]
      { required := [.«安卓端»] }] (sources := [2329])

-- 鸿蒙 · 鸿蒙华为订阅用户时，用户可从付费与账单取消扫描王订阅
def paragraph_2405 : Clause :=
  clause 2405 "4(4)" "2915c36f475118bc" [
    express .user .permission .provider [.«从付费与账单取消扫描王订阅»] { required := [.«鸿蒙华为订阅用户»] },
    express .provider .effect .user [.«到期不再续费»] { required := [.«鸿蒙华为订阅用户», .«取消续费成功»] }]

-- 当期 · 取消续费成功时，用户对应的效果为不影响当期生效权益
def paragraph_2513 : Clause :=
  clause 2513 "4(5)" "8969abcc8285a47e" [
    express .user .effect .provider [.«不影响当期生效权益»] { required := [.«取消续费成功»] },
    express .provider .effect .user [.«不退已付未享期限费用», .«到期不再续费»] { required := [.«取消续费成功»] }]

-- 在途 · 选择终止前已委托扫描王自动扣款时，平台对应的效果为既有指令仍有效
def paragraph_2582 : Clause :=
  clause 2582 "4(6)" "ea690790827b5375" [
    express .provider .effect .user [.«既有指令仍有效»] { required := [.«选择终止前已委托扫描王自动扣款»] },
    express .provider .effect .user [.«不退基于既有指令扣取费用»]
      { required := [.«选择终止前已委托扫描王自动扣款», .«已据此扣费»] }]

-- 截止 · 取消时间分别取用户选择和取消完成，扣款指令另看退订条款
def paragraph_2659 : Clause :=
  clause 2659 "1" "cfcfa312788865a2" [
    express .provider .duty .user [.«到期前二十四小时自动划扣»] { required := [.«已开通续费»] },
    express .provider .duty .user [.«记入支付记录»] { required := [.«通过指定账户扣除下期费用»] },
    express .provider .duty .user [.«延长会员服务有效期»] { required := [.«自动续费成功»] },
    express .provider .possibility .user [.«状态显示延时»],
    express .provider .priority .user [.«自动续费状态»] (takesPriority := ["实际支付签约状态"]),
    express .provider .effect .user [.«按服务自动续订并扣款»]
      { required := [.«已开通续费»],
        excluded := [.«至少提前二十四小时选择取消»] } (reading := .cancelChosen),
    express .provider .effect .user [.«按服务自动续订并扣款»]
      { required := [.«已开通续费»],
        excluded := [.«至少提前二十四小时完成取消»] } (reading := .cancelCompleted)] (sources := [2513, 2582])
    (needs := ["实际支付签约状态"])

-- 归责 · 扣费出问题时，双方应配合查明原因
def paragraph_2852 : Clause :=
  clause 2852 "2" "ecf4a41ce378a9aa" [
    express .parties .duty .provider [.«配合查明原因»] { required := [.«扣费出问题»] },
    express .parties .liability .provider [.«各自过错造成损失»] { required := [.«扣费出问题»] },
    express .parties .liability .provider [.«均摊责任»] { required := [.«共同过错致损», .«无法区分各方过错»] }]

-- 变更 · 平台有权因业务技术等修订
def paragraph_2928 : Clause :=
  clause 2928 "3" "94891a62ad7b7849" [
    express .provider .power .user [.«因业务技术等修订»],
    express .provider .duty .user [.«页面公示等告知»] { required := [.«修订»] },
    express .user .permission .provider [.«取消并停用»] { required := [.«不同意修改»] },
    express .user .effect .provider [.«视为接受全部修改»] { required := [.«继续使用扫描王服务»] },
    express .user .permission .provider [.«联系客服»] { required := [.«续费有疑问»] }]

-- 尝试 · 已开通续费，排除至少提前二十四小时选择取消时，平台可扣款尝试
def paragraph_3103 : Clause :=
  clause 3103 "4" "53db18df50997e5e" [
    express .provider .permission .user [.«扣款尝试»]
      { required := [.«已开通续费»],
        excluded := [.«至少提前二十四小时选择取消»] } (reading := .cancelChosen),
    express .provider .permission .user [.«扣款尝试»]
      { required := [.«已开通续费»],
        excluded := [.«至少提前二十四小时完成取消»] } (reading := .cancelCompleted),
    express .provider .duty .user [.«开通下期会员服务»] { required := [.«自动扣款成功»] }]

-- 余额 · 用户应保证指定账户可扣款成功
def paragraph_3209 : Clause :=
  clause 3209 "5" "98199926d7ea0329" [
    express .user .duty .provider [.«保证指定账户可扣款成功»],
    express .user .liability .provider [.«余额不足所致续费失败»]]

-- 送达 · 平台可公告短信站内信等有效方式通知
def paragraph_3263 : Clause :=
  clause 3263 "1@3263" "9f859a636e5e79d7" [
    express .provider .permission .user [.«公告短信站内信等有效方式通知»],
    express .provider .effect .user [.«发送日视为送达»] { required := [.«已发送通知»] }]

-- 争议 · 双方对应的效果为适用中国法律及中国法院管辖
def paragraph_3332 : Clause :=
  clause 3332 "2@3332" "a8fec928f559b30a" [
    express .parties .effect .provider [.«适用中国法律及中国法院管辖»],
    express .parties .effort .provider [.«尽量友好协商»] { required := [.«就内容或履行有争议»] },
    express .parties .permission .provider [.«向广州互联网法院起诉»] { required := [.«就内容或履行有争议», .«协商不成»] }]

def agreement : Agreement where
  version := "alibaba-quark-scanrenewal-cn-20d032bababcbff0"
  operator := "广州市动悦信息技术有限公司及其合作单位"
  clauses := [
    paragraph_49, paragraph_245, paragraph_493, paragraph_555,
    paragraph_851, paragraph_1025, paragraph_1118, paragraph_1144,
    paragraph_1182, paragraph_1307, paragraph_1412, paragraph_1455,
    paragraph_1505, paragraph_1549, paragraph_1772, paragraph_1896,
    paragraph_2017, paragraph_2059, paragraph_2144, paragraph_2200,
    paragraph_2214, paragraph_2246, paragraph_2329, paragraph_2355,
    paragraph_2405, paragraph_2513, paragraph_2582, paragraph_2659,
    paragraph_2852, paragraph_2928, paragraph_3103, paragraph_3209,
    paragraph_3263, paragraph_3332]

end Lean4Terms.Corporations.Alibaba.Quark.CN.ScanRenewal.Effective20250924H20d032ba
