import Lean4Terms.Corporations.Alibaba.AlibabaCloud.CN.Cancellation.Observed20261220H24e249ea.Agreement
import Lean4Terms.Corporations.Alibaba.AlibabaCloud.US.Cancellation.Updated20260320H5aa578a0.Agreement
import Lean4Terms.Corporations.Alibaba.AlibabaCloud.CN.UserAgreement.Effective20250603H77f88e1e.Agreement
import Lean4Terms.Corporations.Alibaba.AlibabaCloud.US.Membership.Updated20260910Hce079a7c.Agreement

namespace Lean4Terms.Analysis.Alibaba.CloudExit
open Lean4Terms.Agreements
open Lean4Terms.Corporations.Alibaba.AlibabaCloud.CN.Cancellation.Observed20261220H24e249ea
  (paragraph_221 paragraph_430 paragraph_493 paragraph_642 paragraph_1204
   paragraph_902)
open Lean4Terms.Corporations.Alibaba.AlibabaCloud.US.Cancellation.Updated20260320H5aa578a0
  (paragraph_1955 paragraph_2794 paragraph_3148 paragraph_3766 paragraph_6199
   paragraph_8595 paragraph_6898 paragraph_6470)
open Lean4Terms.Corporations.Alibaba.AlibabaCloud.CN.UserAgreement.Effective20250603H77f88e1e
  (paragraph_2993 paragraph_4077 paragraph_3512)
open Lean4Terms.Corporations.Alibaba.AlibabaCloud.US.Membership.Updated20260910Hce079a7c
  (paragraph_26683)

set_option maxHeartbeats 14000000
set_option maxRecDepth 16000

/-- A distinct application is needed after a failed check. A resolved fee
    alone does not imply a pass. The third observation is a fresh decision. -/
theorem failedThenRetried (cleared : Truth) :
    let first := observe [.«正式提交注销申请», .«收到注销申请», .«正在自动核查»,
      .«发现费用未结清», .«核查失败», .«仍想注销»]
      [.«核查确认符合注销条件», .«注销核查通过», .«确认符合全部注销条件»]
    let later : Evidence := fun
      | .«正式提交注销申请» | .«收到注销申请» => .yes
      | .«核查确认符合注销条件» | .«注销核查通过» |
        .«确认符合全部注销条件» => cleared
      | .«发现费用未结清» => .no
      | _ => .unknown
    paragraph_221.scope .parties .effect .«注销协议生效» first = .no ∧
    paragraph_1955.scope .parties .effect .«注销协议生效» first = .no ∧
    paragraph_430.scope .provider .effect .«自动核查不能强制停止» first = .yes ∧
    paragraph_2794.scope .provider .effect .«自动核查不能强制停止» first = .yes ∧
    paragraph_493.scope .provider .effect .«提示错误自动终止且不自动恢复» first = .yes ∧
    paragraph_3148.scope .provider .effect .«提示错误自动终止且不自动恢复» first = .yes ∧
    paragraph_493.scope .user .duty .«按提示完成准备后重新申请» first = .yes ∧
    paragraph_3148.scope .user .duty .«按提示完成准备后重新申请» first = .yes ∧
    paragraph_430.scope .provider .effect .«自动删除账号» later = cleared ∧
    paragraph_2794.scope .provider .effect .«自动删除账号» later = cleared := by
  cases cleared <;> decide +kernel

/-- Compare two separate files with the same complaint evidence. No
    inference from the absence of this freeze ground to other grounds. -/
theorem complaint (evidence rebuttal : Truth) :
    let s : Evidence := fun
      | .«遭他人投诉» | .«发现账号遭投诉» | .«注销期间» |
        .«正在自动核查» => .yes
      | .«投诉人提供相关证据» => evidence
      | .«按要求提供相反证据» => rebuttal
      | .«发现未履行完毕合同» | .«发现费用未结清» |
        .«发现税款未缴» | .«发现其他法定义务未履行» => .no
      | _ => .unknown
    paragraph_2993.scope .provider .possibility .«冻结全部或部分权限或功能» s =
      both evidence (invert rebuttal) ∧
    paragraph_642.scope .provider .power .«无须另获同意终止注销» s = .yes ∧
    paragraph_3766.scope .provider .power .«无须另获同意终止注销» s = .yes ∧
    paragraph_493.scope .provider .effect .«提示错误自动终止且不自动恢复» s = .no := by
  cases evidence <;> cases rebuttal <;> decide +kernel

/-- `second` records completion of the other account in a two-account
    example. The customer has followed the stated process for the first. -/
theorem secondAccount (second elapsed : Truth) :
    let s : Evidence := fun
      | .«主动注销完成» | .«同名多账户» => .yes
      | .«按注销协议程序关闭所有账号» => second
      | .«注销保护期已过» => elapsed
      | .«违法违规违约致已有账号被冻结或注销» => .no
      | _ => .unknown
    paragraph_6199.scope .parties .effect .«账号协议及有关条款协议立即终止且不再约束平台» s =
      .yes ∧
    paragraph_26683.scope .user .permission .«请求终止会员协议» s = second ∧
    paragraph_4077.scope .provider .power .«冻结或注销其他全部或部分账户» s = .no ∧
    paragraph_1204.scope .external .permission .«申请注册该账号» s = elapsed ∧
    paragraph_8595.scope .external .permission .«申请注册该账号» s = .yes := by
  cases second <;> cases elapsed <;> decide +kernel

theorem oldAndNew :
    let s := observe [.«主动注销完成», .«账号已注销», .«注销保护期已过», .«新持有人注册成功»] []
    paragraph_1204.scope .external .disclaimer .«承担注销前账号行为责任» s = .yes ∧
    paragraph_8595.scope .external .disclaimer .«承担注销前账号行为责任» s = .yes ∧
    paragraph_902.scope .user .effect .«不当然免减此前账户行为及责任» s = .yes ∧
    paragraph_6898.scope .user .effect .«不免减此前行为义务责任» s = .yes ∧
    paragraph_3512.scope .user .effect .«无法找回个人交易业务历史等资料» s = .yes ∧
    paragraph_6470.scope .user .effect .«无法找回个人交易业务历史等资料» s = .yes := by
  decide +kernel

end Lean4Terms.Analysis.Alibaba.CloudExit
