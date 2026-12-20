import Lean4Terms.Corporations.Alibaba.TmallGlobal.CN.Purchase.Observed20261219Hbdad34f3.Agreement
import Lean4Terms.Corporations.Alibaba.TmallGlobal.CN.ServiceRules.Effective20250929H70aa173d.Agreement
import Lean4Terms.Corporations.Alibaba.TmallGlobal.CN.Services.Observed20261219H62b98792.Agreement
import Lean4Terms.Corporations.Alibaba.Taobao.CN.ServiceAgreement.Effective20250902Ha381792e.Agreement
import Lean4Terms.Corporations.Alibaba.Hema.CN.Membership.Effective20261020Hccf936b1.Agreement
import Lean4Terms.Corporations.Alibaba.TmallSupermarket.CN.Membership.Updated20230525Hf5be22c4.Agreement
import Lean4Terms.Corporations.Alibaba.Hema.CN.BasicPrivacy.Effective20240328Hfbc8b47f.Agreement

namespace Lean4Terms.Analysis.Alibaba.TmallAccounts
open Lean4Terms.Agreements
open Lean4Terms.Corporations.Alibaba.TmallGlobal.CN.Purchase.Observed20261219Hbdad34f3
  (paragraph_128 paragraph_766)
open Lean4Terms.Corporations.Alibaba.TmallGlobal.CN.ServiceRules.Effective20250929H70aa173d
  (paragraph_6397 paragraph_324)
open Lean4Terms.Corporations.Alibaba.TmallGlobal.CN.Services.Observed20261219H62b98792
  (paragraph_3650 paragraph_33056 paragraph_8710 paragraph_8761 paragraph_33875
   paragraph_9028 paragraph_18544 paragraph_19521 paragraph_20209)
open Lean4Terms.Corporations.Alibaba.Taobao.CN.ServiceAgreement.Effective20250902Ha381792e
  (paragraph_12329 paragraph_2671 paragraph_11866 paragraph_11886 paragraph_8391)
open Lean4Terms.Corporations.Alibaba.Hema.CN.Membership.Effective20261020Hccf936b1
  (paragraph_8820 paragraph_8682 paragraph_5964 paragraph_5497)
open Lean4Terms.Corporations.Alibaba.TmallSupermarket.CN.Membership.Updated20230525Hf5be22c4
  (paragraph_1541 paragraph_964 paragraph_1608)
open Lean4Terms.Corporations.Alibaba.Hema.CN.BasicPrivacy.Effective20240328Hfbc8b47f
  (paragraph_11197)

set_option maxHeartbeats 14000000
set_option maxRecDepth 16000

/-- A credential can be used on a separate site. It does not transfer
    a sales contract or generalize the parties in a dispute. -/
theorem siteAndForum :
    let s := observe [.«买家完成激活流程», .«授权成功», .«为顺利交易»,
      .«本协议所涉争议纠纷索赔含效力违约终止»] [.«与平台服务有关争议»]
    paragraph_128.scope .provider .effect .«与天猫分站且分主体天猫规则不当然适用» s = .yes ∧
    paragraph_766.scope .user .duty .«审阅理解签署用户服务和隐私及服务规则和购汇协议» s = .yes ∧
    paragraph_6397.scope .user .permission .«免注册以淘宝账号登录天猫国际» s = .yes ∧
    paragraph_324.scope .parties .effect .«为用户与商户两份协议的同效补充» s = .yes ∧
    paragraph_3650.scope .user .permission .«用淘宝或天猫国际同意提供的其他用户名密码登录» s = .yes ∧
    paragraph_33056.scope .parties .duty .«采用三名仲裁员及英语» s = .yes ∧
    paragraph_12329.scope .parties .permission .«向被告所在地有管辖权法院起诉» s = .no := by
  decide +kernel

theorem oneSiteIdle :
    let s := observe [.«连续三年未登录天猫国际», .«本协议中英文有歧义»,
      .«未绑定实名支付宝», .«无未到期有效业务»]
      [.«连续三十年未登录天猫国际», .«连续六个月未登录任一阿里平台», .«实际回收账户»]
    let v := "alibaba-tmallglobal-services-cn-62b987928ac79f26"
    paragraph_8710.scope .provider .possibility .«注销天猫国际登录名» s = .yes ∧
    paragraph_8761.scope .provider .possibility .«注销天猫国际登录名» s .digitDuration = .no ∧
    paragraph_33875.preference .«以用户协议中文版为准» s ⟨33875, "本协议英文版", v, .yes⟩ = .yes ∧
    paragraph_33875.preference .«以用户协议中文版为准» s ⟨33875, "本规则英文版", v, .yes⟩ = .unknown ∧
    paragraph_2671.scope .provider .power .«回收账户» s = .no ∧
    paragraph_2671.scope .provider .effect .«不能再登录任一阿里平台» s = .no := by decide +kernel

theorem otherDirection :
    let s := observe [.«未绑定实名支付宝», .«连续六个月未登录任一阿里平台», .«无未到期有效业务»]
      [.«连续三年未登录天猫国际», .«依协议实际回收账户»]
    let bad := observe [.«任一阿里网站欺诈», .«支付宝或阿里平台内», .«欺诈»]
      [.«因本项实际注销淘宝登录名»]
    paragraph_8710.scope .provider .possibility .«注销天猫国际登录名» s = .no ∧
    paragraph_2671.scope .provider .power .«回收账户» s = .yes ∧
    paragraph_11866.scope .provider .power .«通知终止协议» s = .no ∧
    paragraph_9028.scope .group .possibility .«注销淘宝登录名» bad = .yes ∧
    paragraph_9028.scope .user .effect .«无法登录全部阿里网站且相关服务同时终止» bad = .no ∧
    paragraph_11886.scope .provider .power .«通知终止协议» bad = .yes := by decide +kernel

theorem confirmationAndNotice (notice : Truth) :
    let s : Evidence := fun
      | .«向公司或关联方承诺» | .«对盒马或关联公司承诺» | .«相关公司确认违反承诺»
      | .«违反本协议或有关规则» => .yes
      | .«相关公司通知盒马依约处理» => notice
      | .«因违反关联方规定被其停终服务» => .no
      | _ => .unknown
    paragraph_18544.scope .provider .power .«按承诺或协议限制账户含停终服务并公示违约» s = .yes ∧
    paragraph_18544.scope .provider .noDuty .«与用户核实或另取同意» s = .yes ∧
    paragraph_19521.scope .provider .power .«以任何方式通知关联方并要求限制权益» s = .yes ∧
    paragraph_8820.scope .provider .power .«依承诺或本协议限制含中止终止盒马服务» s = notice ∧
    paragraph_8682.scope .provider .power .«视实际违约中止终止或解除协议» s = .no := by
  cases notice <;> decide +kernel

/-- Separate uploads. No assumption of simultaneous, valid grants to the
    same work, nor that the user can license every item in a record. -/
theorem dataLicenses (info : Truth) :
    let s : Evidence := fun
      | .«用户提供数据信息» | .«提供发布或服务中形成» | .«法律允许»
      | .«盒马或其关联公司» | .«法定保护期内» => .yes
      | .«另有说明» => .no
      | .«非个人信息» => info
      | _ => .unknown
    paragraph_8391.scope .provider .permission .«免费非独占不限地域使用非个人信息» s = info ∧
    paragraph_5964.scope .group .permission .«免费非独占不限地域使用非个人信息» s = info ∧
    paragraph_20209.scope .group .permission .«获独家全球永久免费使用许可且可多层再授权» s = .yes := by
  cases info <;> decide +kernel

theorem permissionsAfterWithdrawal :
    let s := observe [.«已取消本会员协议授权», .«通知类短信电话或邮件», .«有相关法律依据»,
      .«为履约所必需», .«不想接收上述信息», .«已撤回授权»] [.«会员用途授权有效»]
    paragraph_1541.scope .user .effect .«不影响此前经授权收集使用» s = .yes ∧
    paragraph_964.scope .provider .permission .«经短信邮件电话客服等推送个性化商品品牌及营销促销信息» s = .no ∧
    paragraph_1608.scope .provider .effect .«通知服务触达不受影响» s .lawfulAndNecessary = .yes ∧
    paragraph_5497.scope .user .power .«退阅或设置拒收» s = .yes ∧
    paragraph_11197.scope .provider .ban .«继续处理相应信息» s = .yes ∧
    paragraph_11197.scope .user .effect .«撤回不影响此前据授权处理» s = .yes := by decide +kernel

end Lean4Terms.Analysis.Alibaba.TmallAccounts
