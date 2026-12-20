import Lean4Terms.Domains.Terms.Agreement

namespace Lean4Terms.Corporations.Alibaba.UC.CN.DriveRenewal.Effective20250718Hab15008c

open Lean4Terms.Agreements

-- 欢迎 · 网盘会员自动续费服务
def paragraph_96 : Clause :=
  clause 96 "@96" "4b41f6b93e109928" [] (reason := "网盘会员自动续费服务")

-- 组成 · 双方对应的效果为网盘浏览器会员条款隐私政策不可分且相关规范纳入
def paragraph_115 : Clause :=
  clause 115 "@115" "102f7031b7d9eb85" [
    express .parties .effect .provider [.«网盘浏览器会员条款隐私政策不可分且相关规范纳入»],
    express .user .duty .provider [.«阅读并遵守自动续费及相关服务条款»]]
    (needs := ["UC浏览器协议@AUN", "UC浏览器基本功能隐私政策@AUP", "UC网盘协议@AUW", "会员服务使用条款@AUV", "另发规范"])

-- 提示 · 用户应审慎理解含免责权利限制和争议条款
def paragraph_359 : Clause :=
  clause 359 "@359" "eaec3091a388f1b1" [
    express .user .duty .provider [.«审慎理解含免责权利限制和争议条款»],
    express .provider .possibility .user [.«加粗或标记提示»],
    express .user .duty .provider [.«监护指导陪同阅读并获同意陪同使用»]
      { alternatives := [.«未满十八岁», .«因智力精神健康不具完全能力»] }]

-- 同意 · 排除已阅读并接受全部条款时，用户不得使用自动续费
def paragraph_536 : Clause :=
  clause 536 "@536" "483451c466569b75" [
    express .user .ban .provider [.«使用自动续费»] { excluded := [.«已阅读并接受全部条款»] },
    express .user .effect .provider [.«视为读懂同意签约及更新»]
      { alternatives := [.«开通自动续费», .«使用自动续费», .«点击同意»] },
    express .provider .possibility .user [.«不定期更新»],
    express .user .duty .provider [.«立即停止使用»] { required := [.«不同意任何条款»] },
    express .user .effect .provider [.«视为接受规则»] { required := [.«继续使用»] },
    express .user .permission .provider [.«沟通疑问投诉建议»]]

-- 周期 · 已开通续费时，平台可到期前订下期并从绑定扣款账户代扣
def paragraph_792 : Clause :=
  clause 792 "@792" "89571509939057d1" [
    express .provider .permission .user [.«到期前订下期并从绑定扣款账户代扣»] { required := [.«已开通续费»] },
    express .user .permission .provider [.«开通页选择计费周期»],
    express .provider .effect .user [.«提供续费须已绑且可成功扣款»],
    express .user .effect .provider [.«每号每次仅一个类别计费周期生效»]]

-- 授权 · 开通自动续费时，用户对应的效果为视为授权期满前从绑定渠道扣下期服务费
def paragraph_1092 : Clause :=
  clause 1092 "@1092" "88d637f97236e3e8" [
    express .user .effect .provider [.«视为授权期满前从绑定渠道扣下期服务费»] { required := [.«开通自动续费»] },
    express .user .effect .provider [.«视为授权从苹果商店余额代扣»] { required := [.«苹果端开通自动续费»] }]

-- 事由 · 列举变更或终止情形
def paragraph_1238 : Clause :=
  clause 1238 "@1238" "11830c19edfddb36" [] (reason := "列举变更或终止情形")

-- 取消 · 主动取消续费或关闭网盘服务时，用户对应的效果为属主动变更或终止
def paragraph_1255 : Clause :=
  clause 1255 "(2).i" "77903978dacf69b6" [
    express .user .effect .provider [.«属主动变更或终止»]
      { alternatives := [.«主动取消续费», .«关闭网盘服务»] }] (sources := [1238])

-- 余额 · 用户应定期关注并保证足额
def paragraph_1292 : Clause :=
  clause 1292 "(2).ii" "3a7730aa10c7f34d" [
    express .user .duty .provider [.«定期关注并保证足额»],
    express .provider .effect .user [.«续费服务和相关会员终止»]
      { required := [.«余额不足等致续费失败»] }] (sources := [1238])

-- 违约 · 因违反相关协议政策规则主动变更或终止时，平台对应的效果为属变更或终止情形
def paragraph_1394 : Clause :=
  clause 1394 "(2).iii" "1e4353bad949efb9" [
    express .provider .effect .user [.«属变更或终止情形»]
      { required := [.«因违反相关协议政策规则主动变更或终止»] }] (sources := [115, 1238])

-- 外力 · 国家部门要求或不可抗力等需变更终止时，平台对应的效果为属变更或终止情形
def paragraph_1498 : Clause :=
  clause 1498 "(2).iv" "18941e105e421863" [
    express .provider .effect .user [.«属变更或终止情形»]
      { required := [.«国家部门要求或不可抗力等需变更终止»] }] (sources := [1238])

-- 其他 · 法规或业务调整等需变更终止时，平台对应的效果为属变更或终止情形
def paragraph_1544 : Clause :=
  clause 1544 "(2).v" "28cba30dc4428c03" [
    express .provider .effect .user [.«属变更或终止情形»]
      { required := [.«法规或业务调整等需变更终止»] }] (sources := [1238])

-- 期间 · 选择接受或使用自动续费时，平台对应的效果为续费服务生效
def paragraph_1594 : Clause :=
  clause 1594 "1.3(1)" "652943a9ca0fb0dd" [
    express .provider .effect .user [.«续费服务生效»] { alternatives := [.«选择接受», .«使用自动续费»] },
    express .provider .effect .user [.«续费服务终止»] { alternatives := [.«用户终止自动续费», .«注销会员资格»] },
    express .provider .effect .user [.«长期有效»] { excluded := [.«公司另定»] }]

-- 提示 · 已开通续费时，平台应会员到期前五日以短信站内信系统通知等显著提醒
def paragraph_1659 : Clause :=
  clause 1659 "1.3(2)" "1408c8c3ce0106a5" [
    express .provider .duty .user [.«会员到期前五日以短信站内信系统通知等显著提醒»] { required := [.«已开通续费»] },
    express .user .advice .provider [.«注意查收»],
    express .user .effect .provider [.«视为委托代扣下期费用»]
      { required := [.«已开通续费»],
        excluded := [.«按规定方式取消»] }]
    (needs := ["第1点4退订指引"])

-- 失联 · 未绑手机号或未开浏览器通知或已卸载浏览器时，用户可能无法及时收到续费提示
def paragraph_1809 : Clause :=
  clause 1809 "@1809" "885f60b36be3ac6f" [
    express .user .possibility .provider [.«无法及时收到续费提示»]
      { alternatives := [.«未绑手机号», .«未开浏览器通知», .«已卸载浏览器»] },
    express .user .duty .provider [.«重点关注扣费»] { alternatives := [.«未绑手机号», .«未开浏览器通知», .«已卸载浏览器»] },
    express .user .duty .provider [.«及时按指引操作»] { required := [.«需要取消»] }] (sources := [1659])

-- 暂停 · 普通一次性会员有效期与续费并存时，平台应优先自动续费并暂停普通会员时长
def paragraph_1949 : Clause :=
  clause 1949 "1.3(3)" "92a0e6d0a49980f7" [
    express .provider .duty .user [.«优先自动续费并暂停普通会员时长»] { required := [.«普通一次性会员有效期与续费并存»] },
    express .provider .duty .user [.«继续消耗一次性会员»] { required := [.«续费服务终止», .«仍有一次性会员余额»] }]

-- 取消 · 用户可随时按规定方式取消
def paragraph_2118 : Clause :=
  clause 2118 "1.3(4)" "b7219205a8694fdf" [
    express .user .permission .provider [.«随时按规定方式取消»],
    express .provider .duty .user [.«会员到期后不再自动续费»] { required := [.«已取消自动续费»] },
    express .provider .permission .user [.«扣款尝试»]
      { required := [.«已开通续费»],
        excluded := [.«已选择取消»] },
    express .provider .duty .user [.«开通下期续费服务»] { required := [.«自动扣款成功»] },
    express .provider .duty .user [.«按当时有效价格收下期费用»] { required := [.«续费时或之前调价»] }]

-- 扣款 · 委托自动扣款已扣费时，用户对应的效果为视为订购相关付费服务
def paragraph_2290 : Clause :=
  clause 2290 "1.3(5)" "8f67bde9f89ee0bc" [
    express .user .effect .provider [.«视为订购相关付费服务»] { required := [.«委托自动扣款已扣费»] },
    express .provider .effect .user [.«不退已支付费用»]
      { required := [.«委托自动扣款已扣费»] }]
    (needs := ["会员服务使用条款@AUV"])

-- 退订 · 用户可随时于会员账号设置或支付方设置选择终止
def paragraph_2432 : Clause :=
  clause 2432 "1.4(1)" "96f609334756674d" [
    express .user .permission .provider [.«随时于会员账号设置或支付方设置选择终止»],
    express .provider .duty .user [.«停止续费服务»] { required := [.«已终止续费»] }]

-- 苹果 · 苹果渠道时，用户可经苹果设置订阅取消
def paragraph_2519 : Clause :=
  clause 2519 "1.4(1).i" "2a7d1ff5fe45ba79" [
    express .user .permission .provider [.«经苹果设置订阅取消»]
      { required := [.«苹果渠道»] }] (sources := [2432])

-- 支付宝 · 安卓支付宝渠道时，用户可经支付宝支付设置关闭服务
def paragraph_2565 : Clause :=
  clause 2565 "1.4(1).ii" "11a87aa0a172e6e5" [
    express .user .permission .provider [.«经支付宝支付设置关闭服务»]
      { required := [.«安卓支付宝渠道»] }] (sources := [2432])

-- 微信 · 安卓微信渠道时，用户可经微信钱包支付设置关闭扣费
def paragraph_2653 : Clause :=
  clause 2653 "1.4(1).iii" "f847c3a09d46e43c" [
    express .user .permission .provider [.«经微信钱包支付设置关闭扣费»]
      { required := [.«安卓微信渠道»] }] (sources := [2432])

-- 浏览器 · 用户可浏览器内退订
def paragraph_2743 : Clause :=
  clause 2743 "1.4(1).iv" "d0acf8cb79d7010d" [
    express .user .permission .provider [.«浏览器内退订»]] (sources := [2432])

-- 两端 · 安卓端或苹果端时，用户可经会员中心订阅管理取消
def paragraph_2765 : Clause :=
  clause 2765 "1)" "ec1b9afe844be93c" [
    express .user .permission .provider [.«经会员中心订阅管理取消»]
      { alternatives := [.«安卓端», .«苹果端»] }] (sources := [2743])

-- 鸿蒙 · 鸿蒙端时，用户可经网盘会员福利购买会员帮助中心订阅管理说明取消
def paragraph_2828 : Clause :=
  clause 2828 "2)" "d506300d9b3805de" [
    express .user .permission .provider [.«经网盘会员福利购买会员帮助中心订阅管理说明取消»]
      { required := [.«鸿蒙端»] }] (sources := [2743])

-- 当期 · 已取消自动续费时，用户对应的效果为取消不影响当期权益
def paragraph_2915 : Clause :=
  clause 2915 "2)(2)" "7973173a2a669767" [
    express .user .effect .provider [.«取消不影响当期权益»] { required := [.«已取消自动续费»] },
    express .provider .effect .user [.«不退已付未享期限对应费用»] { required := [.«已取消自动续费»] },
    express .provider .duty .user [.«会员到期后不再自动续费»] { required := [.«已取消自动续费»] }]

-- 在途 · 选择终止前已有扣款委托时，平台对应的效果为先前委托扣款指令仍有效
def paragraph_2983 : Clause :=
  clause 2983 "2)(3)" "6de1ee2247df4bea" [
    express .provider .effect .user [.«先前委托扣款指令仍有效»] { required := [.«选择终止前已有扣款委托»] },
    express .provider .effect .user [.«不退不补完成取消前所扣费用»]
      { required := [.«选择终止前已有扣款委托», .«据指令在取消完成前扣费»] }]

-- 截止 · 取消时间分别取用户选择和取消完成，扣款指令另看第1点4条
def paragraph_3060 : Clause :=
  clause 3060 "2.1" "8d58d9e39d99b503" [
    express .provider .duty .user [.«到期前二十四小时自动划扣»] { required := [.«已开通续费», .«通过指定账户扣除下期费用»] },
    express .provider .duty .user [.«记入支付记录并同时延长会员期»] { required := [.«已开通续费», .«通过指定账户扣除下期费用»] },
    express .provider .possibility .user [.«状态显示延时»],
    express .provider .priority .user [.«自动续费状态»] (takesPriority := ["实际支付签约状态"]),
    express .provider .effect .user [.«按服务自动续订并扣款»]
      { required := [.«已开通续费»],
        excluded := [.«至少提前二十四小时选择取消»] } (reading := .cancelChosen),
    express .provider .effect .user [.«按服务自动续订并扣款»]
      { required := [.«已开通续费»],
        excluded := [.«至少提前二十四小时完成取消»] } (reading := .cancelCompleted)] (sources := [2915, 2983])
    (needs := ["实际支付签约状态"])

-- 余额 · 用户应保证指定账户可扣款成功
def paragraph_3231 : Clause :=
  clause 3231 "2.2" "f26628da2ebf8e9f" [
    express .user .duty .provider [.«保证指定账户可扣款成功»],
    express .user .liability .provider [.«余额不足所致续费失败»]]

-- 归责 · 扣费出问题时，平台应配合查明原因
def paragraph_3281 : Clause :=
  clause 3281 "2.3" "7cef7fa50049b160" [
    express .provider .duty .user [.«配合查明原因»] { required := [.«扣费出问题»] },
    express .parties .liability .provider [.«各自过错造成损失»] { required := [.«扣费出问题»] },
    express .parties .liability .provider [.«按过错程度担责»] { required := [.«双方过错不等致损»] },
    express .parties .liability .provider [.«均摊责任»] { required := [.«共同过错致损», .«无法区分各方过错»] }]

-- 变更 · 平台有权因业务技术等修订
def paragraph_3392 : Clause :=
  clause 3392 "2.4" "9537a9b14e39a7ff" [
    express .provider .power .user [.«因业务技术等修订»],
    express .provider .duty .user [.«页面公示等告知»] { required := [.«修订»] },
    express .provider .noDuty .user [.«另行个别通知»] { required := [.«修订»] },
    express .user .permission .provider [.«取消并停用»] { required := [.«不同意修改»] },
    express .user .effect .provider [.«视为接受全部修改»] { required := [.«继续使用网盘服务»] }]

-- 调价 · 扣款时或之前调价时，平台应按当时有效价格收下期费用
def paragraph_3547 : Clause :=
  clause 3547 "2.5" "7ce55ca645140ab6" [
    express .provider .duty .user [.«按当时有效价格收下期费用»] { required := [.«扣款时或之前调价»] }]

-- 未尽 · 规则未尽时，双方适用顺序为未尽事项
def paragraph_3600 : Clause :=
  clause 3600 "@3600" "eb3302cf1e14f01e" [
    express .parties .priority .provider [.«未尽事项»]
      { required := [.«规则未尽»] }
      (takesPriority := ["UC浏览器协议@AUN", "UC浏览器基本功能隐私政策@AUP", "UC网盘协议@AUW", "会员服务使用条款@AUV", "其他规范"])]
    (needs := ["UC浏览器协议@AUN", "UC浏览器基本功能隐私政策@AUP", "UC网盘协议@AUW", "会员服务使用条款@AUV", "其他规范"])

def agreement : Agreement where
  version := "alibaba-uc-driverenewal-cn-ab15008c36fe6574"
  operator := "广州市动景计算机科技有限公司及其关联公司"
  clauses := [
    paragraph_96, paragraph_115, paragraph_359, paragraph_536,
    paragraph_792, paragraph_1092, paragraph_1238, paragraph_1255,
    paragraph_1292, paragraph_1394, paragraph_1498, paragraph_1544,
    paragraph_1594, paragraph_1659, paragraph_1809, paragraph_1949,
    paragraph_2118, paragraph_2290, paragraph_2432, paragraph_2519,
    paragraph_2565, paragraph_2653, paragraph_2743, paragraph_2765,
    paragraph_2828, paragraph_2915, paragraph_2983, paragraph_3060,
    paragraph_3231, paragraph_3281, paragraph_3392, paragraph_3547,
    paragraph_3600]

end Lean4Terms.Corporations.Alibaba.UC.CN.DriveRenewal.Effective20250718Hab15008c
