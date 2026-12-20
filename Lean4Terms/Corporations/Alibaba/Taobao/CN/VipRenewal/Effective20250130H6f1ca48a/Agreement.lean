import Lean4Terms.Domains.Terms.Agreement

namespace Lean4Terms.Corporations.Alibaba.Taobao.CN.VipRenewal.Effective20250130H6f1ca48a

open Lean4Terms.Agreements

-- 索引 · 平台对应的效果为索引不限制条款解释
def paragraph_53 : Clause :=
  clause 53 "@53" "2c73d4ad426eb42f" [
    express .provider .effect .user [.«索引不限制条款解释»],
    express .user .advice .provider [.«细读条文»]]

-- 审阅 · 用户应同意前理解全文重点阅读限责法律争议
def paragraph_127 : Clause :=
  clause 127 "@127" "e0d19bf3ec9ce8f7" [
    express .user .duty .provider [.«同意前理解全文重点阅读限责法律争议»],
    express .provider .duty .user [.«以加粗下划线标明免责限责»],
    express .user .permission .provider [.«咨询客服»] { required := [.«疑问»] }]

-- 成立 · 按页面阅读同意且完成全部开通程序时，双方对应的效果为接受协议并开通自动续费
def paragraph_270 : Clause :=
  clause 270 "@270" "cafef5cd55479842" [
    express .parties .effect .provider [.«接受协议并开通自动续费»] { required := [.«按页面阅读同意», .«完成全部开通程序»] },
    express .user .duty .provider [.«立即停止开通»]
      { required := [.«不同意协议或其中任何约定»] }]
    (needs := ["年卡会员服务协议@AVY", "月卡会员服务协议@AVM"])

-- 范围 · 双方对应的效果为补充所选套餐开通相关协议
def paragraph_448 : Clause :=
  clause 448 "@448" "816c88c7d285109a" [
    express .parties .effect .provider [.«补充所选套餐开通相关协议»],
    express .provider .priority .user [.«按套餐对应开通协议处理»]
      { required := [.«本续费协议未涉及»],
        excluded := [.«淘宝与用户另约»] }
      (takesPriority := ["续费协议未尽事项"]),
    express .parties .effect .provider [.«后续条款规则依法定程序公布后同效纳入»]]
    (needs := ["续费协议未尽事项", "年卡会员服务协议@AVY", "月卡会员服务协议@AVM", "会员权益规则@AVH", "具体套餐约定"])

-- 服务 · 已成功开通自动续费且满足条件含淘气值要求时，平台对应的效果为为防误期而提供自动续费
def paragraph_696 : Clause :=
  clause 696 "@696" "ef0adefd3f135fb8" [
    express .provider .effect .user [.«为防误期而提供自动续费»]
      { required := [.«已成功开通自动续费», .«满足条件含淘气值要求»] }]
    (needs := ["会员获取条件"])

-- 周期 · 平台对应的效果为计费周期与所选套餐有效期一致、会员费依所签开通协议
def paragraph_828 : Clause :=
  clause 828 "2" "54ea24555bd01395" [
    express .provider .effect .user [.«计费周期与所选套餐有效期一致», .«会员费依所签开通协议»]] (needs := ["套餐开通协议"])

-- 资格 · 平台对应的效果为开通不保证续费成功
def paragraph_911 : Clause :=
  clause 911 "3" "0b1ddbbfdf71aa41" [
    express .provider .effect .user [.«开通不保证续费成功»],
    express .provider .possibility .user [.«本期届满自动终止»] { excluded := [.«指定期内符合会员资格»] },
    express .user .permission .provider [.«重新申请开通»] { required := [.«再次符合资格»] }]

-- 后期 · 自动续费成功时，平台应当期满后开通下一周期
def paragraph_1067 : Clause :=
  clause 1067 "4" "83753ce5159520d3" [
    express .provider .duty .user [.«当期满后开通下一周期»] { required := [.«自动续费成功»] },
    express .user .power .provider [.«自选下一服务周期套餐»]] (needs := ["会员权益规则@AVH"])

-- 调整 · 法规监管政策变化或运营策略调整或用户需要等时，平台有权调整部分全部权益服务套餐收费名称等级规则及功能
def paragraph_1137 : Clause :=
  clause 1137 "5" "ae62179aa0ddc625" [
    express .provider .power .user [.«调整部分全部权益服务套餐收费名称等级规则及功能»]
      { alternatives := [.«法规监管政策变化», .«运营策略调整», .«用户需要等»] },
    express .provider .duty .user [.«在会员中心或合理方式通知»] { required := [.«已作调整»] },
    express .user .duty .provider [.«及时查看阅读», .«自动续费前关注变化»] { required := [.«已作调整»] },
    express .provider .priority .user [.«下期服务权益按续费成功时发布生效的协议公告页面等»]
      { required := [.«自动续费成功»] }
      (takesPriority := ["原套餐说明"]),
    express .user .power .provider [.«取消自动续费»]
      { required := [.«不接受变化»] }]
    (needs := ["原套餐说明", "实际生效页面及公告"])

-- 普通扣款 · 自动续费协议有效且本期即将到期且指定期内符合会员资格且账户已同意自动续费扣款时，平台有权通知指定支付机构到期前二十四小时内扣下期费用
def paragraph_1485 : Clause :=
  clause 1485 "1" "092f3802014c13f2" [
    express .provider .power .external [.«通知指定支付机构到期前二十四小时内扣下期费用»]
      { required := [.«自动续费协议有效», .«本期即将到期», .«指定期内符合会员资格», .«账户已同意自动续费扣款»] }]

-- 支付宝 · 通过支付宝支付时，用户应依页签付款授权协议、确保可自支付宝扣款
def paragraph_1682 : Clause :=
  clause 1682 "2@1682" "2eae415090ef5ed8" [
    express .user .duty .external [.«依页签付款授权协议», .«确保可自支付宝扣款»] { required := [.«通过支付宝支付»] },
    express .user .liability .provider [.«自担续费失败相关责任»]
      { required := [.«通过支付宝支付», .«因余额不足或账户限制等续费失败»] }]
    (needs := ["付款授权服务协议@AVD"])

-- 手续费 · 平台对应的效果为目前开通免手续费
def paragraph_1795 : Clause :=
  clause 1795 "3@1795" "e37f3917a837a69e" [
    express .provider .effect .user [.«目前开通免手续费»],
    express .provider .power .user [.«依第一条第五款调整收费»] { required := [.«执行第一条第五款»] },
    express .provider .effect .user [.«依法定程序公布后生效»]
      { required := [.«续费服务收费调整»] }] (sources := [1137])

-- 海外 · 海外收银台支付且申请自动续费时授权且本期即将到期且指定期内符合会员资格时，平台有权通知香港支付机构到期前二十四小时内从原支付账户扣下期费用
def paragraph_1872 : Clause :=
  clause 1872 "@1872" "cdea23d32205a604" [
    express .provider .power .external [.«通知香港支付机构到期前二十四小时内从原支付账户扣下期费用»]
      { required := [.«海外收银台支付», .«申请自动续费时授权», .«本期即将到期», .«指定期内符合会员资格»] }]

-- 长期 · 排除按协议调整续费规则或主动取消续费或违反开通相关协议时，平台对应的效果为续费服务长期有效
def paragraph_2134 : Clause :=
  clause 2134 "1@2134" "0c0fb7a4a519d7d1" [
    express .provider .effect .user [.«续费服务长期有效»]
      { excluded := [.«按协议调整续费规则», .«主动取消续费», .«违反开通相关协议»] }]

-- 提醒 · 已成功开通自动续费时，平台应当期届满前五日短信或推送等提醒
def paragraph_2206 : Clause :=
  clause 2206 "2@2206" "62391fe9612bbd6e" [
    express .provider .duty .user [.«当期届满前五日短信或推送等提醒»] { required := [.«已成功开通自动续费»] },
    express .provider .power .external [.«按约通知扣下周期费用»]
      { required := [.«收到续费提示»],
        excluded := [.«收到后已取消自动续费»] }]

-- 涨价 · 用户有权自主选择取消
def paragraph_2320 : Clause :=
  clause 2320 "3@2320" "db9cb177ca1e19ac" [
    express .user .power .provider [.«自主选择取消»],
    express .user .effect .provider [.«视为同意按约尝试扣款»] { required := [.«选择不取消»] },
    express .provider .duty .user [.«开通下期会员和自动续费»] { required := [.«扣款成功»] },
    express .provider .effect .user [.«不执行自动扣款», .«当期届满自动终止»]
      { required := [.«续费时或之前续费价高于当期开通购买价»] },
    express .user .duty .provider [.«主动重新申请»] { required := [.«续费时或之前续费价高于当期开通购买价», .«仍要继续»] }]

-- 退费 · 已选择自动续费且按约自动扣费成功时，平台对应的效果为视为订购并同意付款、不支持已划会员服务费退款
def paragraph_2527 : Clause :=
  clause 2527 "4@2527" "d0615edea5376ddf" [
    express .provider .effect .user [.«视为订购并同意付款», .«不支持已划会员服务费退款»]
      { required := [.«已选择自动续费», .«按约自动扣费成功»] }]

-- 取消 · 用户有权自主选择取消
def paragraph_2630 : Clause :=
  clause 2630 "1@2630" "ec0d2fc2acf0008d" [
    express .user .power .provider [.«自主选择取消»]]

-- 路径 · 登录原开通账号，淘宝版本至少八点九或天猫版本至少八点八时，用户可经手机应用会员中心管理取消
def paragraph_2654 : Clause :=
  clause 2654 "1@2654" "38c78cc320bdfca9" [
    express .user .permission .provider [.«经手机应用会员中心管理取消»]
      { required := [.«登录原开通账号»],
        alternatives := [.«淘宝版本至少八点九», .«天猫版本至少八点八»] }] (sources := [2630])

-- 旧指令 · 按路径成功取消时，平台对应的效果为当期已生效权益不受影响、权益到期不再自动续费
def paragraph_2748 : Clause :=
  clause 2748 "2@2748" "4ec37da4e5fc3197" [
    express .provider .effect .user [.«当期已生效权益不受影响», .«权益到期不再自动续费»] { required := [.«按路径成功取消»] },
    express .provider .effect .user [.«原委托扣款指令仍有效»] { required := [.«取消前已有委托扣款指令»] },
    express .provider .effect .user [.«不退该指令已划费用»]
      { required := [.«取消前已有委托扣款指令», .«依该指令扣费»] }] (sources := [2630])

-- 连带终止 · 平台对应的效果为续费以有效会员身份为前提
def paragraph_2855 : Clause :=
  clause 2855 "3@2855" "8866032ea0959b6d" [
    express .provider .effect .user [.«续费以有效会员身份为前提»],
    express .provider .effect .user [.«自动续费同时终止»] { required := [.«因续费失败或开通约定等会员服务终止»] }]

-- 违约 · 违反本协议或违反开通相关协议时，平台有权视违约中止或终止自动续费
def paragraph_2937 : Clause :=
  clause 2937 "4@2937" "514ffd555feac23d" [
    express .provider .power .user [.«视违约中止或终止自动续费»] { alternatives := [.«违反本协议», .«违反开通相关协议»] }]

-- 变动 · 法律法规变化或维护服务秩序需要或保护用户权益需要时，平台有权修改协议
def paragraph_2991 : Clause :=
  clause 2991 "1@2991" "0e10e3676a120bdf" [
    express .provider .power .user [.«修改协议»]
      { alternatives := [.«法律法规变化», .«维护服务秩序需要», .«保护用户权益需要»] },
    express .provider .duty .user [.«经法定或约定程序通知»] { required := [.«协议变更»] },
    express .provider .effect .user [.«依法生效»] { required := [.«协议变更»] }]

-- 服务 · 服务疑问时，用户可致电客服
def paragraph_3142 : Clause :=
  clause 3142 "2@3142" "b3a98993e4c5a45d" [
    express .user .permission .provider [.«致电客服»] { required := [.«服务疑问»] }]

def agreement : Agreement where
  version := "alibaba-taobao-viprenewal-cn-6f1ca48aeb3d99bf"
  operator := "与用户所选年卡或月卡服务协议所称淘宝相同，支付渠道另行区分"
  clauses := [
    paragraph_53, paragraph_127, paragraph_270, paragraph_448,
    paragraph_696, paragraph_828, paragraph_911, paragraph_1067,
    paragraph_1137, paragraph_1485, paragraph_1682, paragraph_1795,
    paragraph_1872, paragraph_2134, paragraph_2206, paragraph_2320,
    paragraph_2527, paragraph_2630, paragraph_2654, paragraph_2748,
    paragraph_2855, paragraph_2937, paragraph_2991, paragraph_3142]

end Lean4Terms.Corporations.Alibaba.Taobao.CN.VipRenewal.Effective20250130H6f1ca48a
