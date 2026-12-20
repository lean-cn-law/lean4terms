import Lean4Terms.Corporations.Alibaba.AlibabaCloud.CN.UserAgreement.Effective20250603H77f88e1e.Agreement
import Lean4Terms.Corporations.Alibaba.AlibabaCloud.CN.ProductServices.Effective20261203He3ba8c85.Agreement
import Lean4Terms.Corporations.Alibaba.AlibabaCloud.CN.WebsitePrivacy.Effective20250404H019b9c71.Agreement
import Lean4Terms.Corporations.Alibaba.AlibabaCloud.CN.Cancellation.Observed20261220H24e249ea.Agreement

namespace Lean4Terms.Analysis.Alibaba.CloudOffboarding
open Lean4Terms.Agreements
open Lean4Terms.Corporations.Alibaba.AlibabaCloud.CN.UserAgreement.Effective20250603H77f88e1e
  (paragraph_1512 paragraph_4077)
open Lean4Terms.Corporations.Alibaba.AlibabaCloud.CN.ProductServices.Effective20261203He3ba8c85
  (paragraph_55830 paragraph_56300 paragraph_56214 paragraph_56508 paragraph_56613
   paragraph_57359 paragraph_56717 paragraph_41555 paragraph_47787 paragraph_94427
   paragraph_94767 paragraph_94956 paragraph_95610 paragraph_95278 paragraph_68773
   paragraph_69518 paragraph_105146)
open Lean4Terms.Corporations.Alibaba.AlibabaCloud.CN.WebsitePrivacy.Effective20250404H019b9c71
  (paragraph_11590 paragraph_11869)
open Lean4Terms.Corporations.Alibaba.AlibabaCloud.CN.Cancellation.Observed20261220H24e249ea
  (paragraph_221 paragraph_780)

set_option maxHeartbeats 14000000
set_option maxRecDepth 16000

/-- Accounts added later are included in the support wording. A distinct
    associated entity is separately tested for quota sharing. -/
theorem support (changed shared : Truth) :
    let s : Evidence := fun
      | .«支持计划» | .«实名账号购买» | .«购买已生效» | .«使用支持计划» |
        .«在购买等级范围内» | .«入群参与服务收处信息» => .yes
      | .«计划期内购入账号主体变更» => changed
      | .«获授权共享» => shared
      | .«独立活动另有约定» => .no
      | _ => .unknown
    paragraph_1512.scope .user .permission .«各账号独立活动» s = .yes ∧
    paragraph_55830.scope .parties .effect .«所有同人实名账号含期内新增均接受条款享对应等级» s =
        .yes ∧
    paragraph_56300.scope .provider .permission .«取得所有同人实名账号必要权限及通道并在授权内巡检分析监控»
        s = .yes ∧
    paragraph_56214.scope .external .duty .«新主体重签明确授权账号范围» s = changed ∧
    paragraph_56508.scope .external .duty .«经实名云账号签条款授权服务» s = shared ∧
    paragraph_56613.scope .user .duty .«确保入群人员获充分合法有效授权» s = .yes := by
  cases changed <;> cases shared <;> decide +kernel

theorem advisor (unsubscribed scopeRemoved : Truth) :
    let s : Evidence := fun
      | .«登录阿里云网站» | .«支持计划» | .«已用顾问» | .«不再希望继续» |
        .«智能顾问» | .«数据安全中心» | .«已开通使用» | .«不再继续使用» |
        .«网络智能NIS» => .yes
      | .«退订支持计划» => unsubscribed
      | .«授权终止» => scopeRemoved
      | _ => .unknown
    paragraph_11590.scope .user .permission .«网站账号中心改变或收回授权范围» s = .yes ∧
    paragraph_57359.scope .user .power .«随时在权限页调整代巡检授权» s = .yes ∧
    paragraph_56717.scope .user .power .«取消勾选终止顾问服务» s .separateAdvisor = .yes ∧
    paragraph_56717.scope .user .power .«取消勾选终止顾问服务» s .planRequired = unsubscribed ∧
    paragraph_56717.scope .provider .effect .«群及相关服务受影响» s = scopeRemoved ∧
    paragraph_41555.scope .user .power .«指定页取消勾选授权范围终止服务» s = .yes ∧
    paragraph_47787.scope .provider .duty .«同步删除采集分析流数据» s = .unknown ∧
    paragraph_11869.scope .provider .ban .«继续处理相应个资» s = .unknown := by
  cases unsubscribed <;> cases scopeRemoved <;> decide +kernel

/-- The member, subscribing party, and administrator must not be conflated. -/
theorem formerMember (instruction : Truth) :
    let s : Evidence := fun
      | .«Aidge» | .«应邀加入企业空间» | .«丧失成员资格» | .«空间个资处理者» |
        .«成员行权» | .«订购账号欠费» => .yes
      | .«空间已指示» => instruction
      | .«同名多账户» | .«成员违规» => .no
      | _ => .unknown
    paragraph_94427.scope .user .liability .«与管理员连带担责» s = .yes ∧
    paragraph_94767.scope .provider .power .«依空间指示删除或转移身份相关内容» s = instruction ∧
    paragraph_94956.scope .provider .power .«单独处置或整体限制» s = .no ∧
    paragraph_95610.scope .provider .power .«暂停停止空间服务及成员访问» s = .yes ∧
    paragraph_95278.scope .user .duty .«合理期限响应配合» s (toward := some .otherUser) = .yes ∧
    paragraph_4077.scope .provider .power .«冻结或注销其他全部或部分账户» s = .no := by
  cases instruction <;> decide +kernel

/-- Compare non-renewal of email, quota exhaustion and formal cancellation. -/
theorem closeMailbox (ten : Truth) :
    let s : Evidence := fun
      | .«企业邮箱» | .«服务到期» | .«使用权争议» | .«网盘与相册PDS» | .«CDE额度耗尽» => .yes
      | .«关闭日起十日内未续» => ten
      | .«及时续费» | .«正式提交注销申请» | .«主动注销完成» | .«服务停止超过十五日» => .no
      | _ => .unknown
    paragraph_68773.scope .parties .effect .«合法使用权默认归初购云账号所有人» s = .yes ∧
    paragraph_68773.scope .provider .noDuty .«自行判断采取适当措施» s = .yes ∧
    paragraph_69518.scope .provider .effect .«到期终止并关闭账号» s = .yes ∧
    paragraph_69518.scope .provider .power .«删除账号全部数据» s = ten ∧
    paragraph_69518.scope .parties .effect .«删除不可恢复» s = .unknown ∧
    paragraph_221.scope .parties .effect .«注销协议生效» s = .no ∧
    paragraph_780.scope .user .effect .«无法登录网站论坛和App等» s = .no ∧
    paragraph_105146.scope .provider .effect .«暂停AI但不影响基础存储访问» s = .yes ∧
    paragraph_105146.scope .provider .effect .«不再保留数据且删除不可恢复» s = .no := by
  cases ten <;> decide +kernel

end Lean4Terms.Analysis.Alibaba.CloudOffboarding
