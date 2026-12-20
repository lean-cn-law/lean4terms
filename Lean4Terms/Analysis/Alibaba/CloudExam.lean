import Lean4Terms.Corporations.Alibaba.AlibabaCloud.CN.ProductServices.Effective20261203He3ba8c85.Agreement
import Lean4Terms.Corporations.Alibaba.AlibabaCloud.US.ProductTerms.Updated20261216Hde6bfc30.Agreement
import Lean4Terms.Corporations.Alibaba.AlibabaCloud.CN.WebsitePrivacy.Effective20250404H019b9c71.Agreement
import Lean4Terms.Corporations.Alibaba.AlibabaCloud.US.Privacy.Effective20260827Hd2435eff.Agreement

namespace Lean4Terms.Analysis.Alibaba.CloudExam
open Lean4Terms.Agreements
open Lean4Terms.Corporations.Alibaba.AlibabaCloud.CN.ProductServices.Effective20261203He3ba8c85
  (paragraph_49532 paragraph_50033 paragraph_50101 paragraph_49659 paragraph_49459)
open Lean4Terms.Corporations.Alibaba.AlibabaCloud.US.ProductTerms.Updated20261216Hde6bfc30
  (paragraph_206450 paragraph_208910 paragraph_209169 paragraph_209071 paragraph_209274
   paragraph_206739 paragraph_205927 paragraph_206201 paragraph_206978 paragraph_207103
   paragraph_207346 paragraph_209378)
open Lean4Terms.Corporations.Alibaba.AlibabaCloud.CN.WebsitePrivacy.Effective20250404H019b9c71
  (paragraph_11016)
open Lean4Terms.Corporations.Alibaba.AlibabaCloud.US.Privacy.Effective20260827Hd2435eff
  (paragraph_23509 paragraph_24506)

set_option maxHeartbeats 14000000
set_option maxRecDepth 16000

/-- Compare independent direct registrations. Setting the finding
    does not set the subsequent disqualification decision. -/
theorem disqualification (decision : Truth) :
    let s : Evidence := fun
      | .«阿里云认证» | .«发现与真实身份不符» => .yes
      | .«授权经销分销客户或终端用户» => .no
      | .«已取消资格» => decision
      | _ => .unknown
    paragraph_49532.scope .provider .power .«取消认证资格» s = .yes ∧
    paragraph_206450.scope .provider .power .«取消终端认证资格» s
      (toward := some .otherUser) = .yes ∧
    paragraph_49532.scope .provider .effect .«不退考试费» s .certificateFinding = .yes ∧
    paragraph_206450.scope .provider .effect .«不退款» s .certificateFinding = .yes ∧
    paragraph_49532.scope .provider .effect .«不退考试费» s .certificateDecision = decision ∧
    paragraph_206450.scope .provider .effect .«不退款» s .certificateDecision = decision := by
  cases decision <;> decide +kernel

/-- The two cases posit the same independent determination of prohibited
    conduct. We do not infer such conduct merely from a discrepancy. -/
theorem sanction (violation damage : Truth) :
    let s : Evidence := fun
      | .«阿里云认证» | .«发现与真实身份不符» => .yes
      | .«授权经销分销客户或终端用户» | .«已作废关联未用考券» => .no
      | .«发生第五十七点四任一违规» | .«终端用户违反认证禁令» => violation
      | .«致平台损失» | .«平台因此受损» => damage
      | _ => .unknown
    paragraph_50033.scope .provider .power .«宣布已有认证无效并在官网及合作平台公示» s = violation ∧
    paragraph_208910.scope .provider .power .«宣告所得认证无效并在官网及合作平台公布违规事实» s = violation ∧
    paragraph_50101.scope .provider .power .«作废全部关联未用考券且无补偿» s = violation ∧
    paragraph_209169.scope .provider .power .«作废关联全部未用考试券» s = violation ∧
    paragraph_209169.scope .provider .disclaimer .«作废补偿责任» s = .no ∧
    paragraph_209071.scope .provider .power .«拒退授权码或其他相关费用» s = violation ∧
    paragraph_50101.scope .user .duty .«赔偿平台损失» s = both violation damage ∧
    paragraph_209274.scope .provider .claim .«向用户求偿» s = both violation damage := by
  cases violation <;> cases damage <;> decide +kernel

theorem correctIdentity (originalSite clientData : Truth) :
    let s : Evidence := fun
      | .«阿里云认证» | .«需要变更云账号实名认证信息» => .yes
      | .«需要变更经淘宝或支付宝提交的实名信息» => originalSite
      | .«平台代客处理» => clientData
      | _ => .unknown
    paragraph_49659.scope .provider .effect .«不提供分数明细查询及复核» s = .yes ∧
    paragraph_206739.scope .provider .effect .«不提供详细分数及复查服务» s = .yes ∧
    paragraph_11016.scope .user .duty .«通过工单电话等联系并按文档操作» s = .yes ∧
    paragraph_11016.scope .user .duty .«到原账号注册网站变更» s = originalSite ∧
    paragraph_23509.scope .user .permission .«向国际数据保护邮箱申请访问更正删除» s = .yes ∧
    paragraph_24506.scope .user .advice .«向作为控制者的云客户提出访问更正删除请求» s = clientData := by
  cases originalSite <;> cases clientData <;> decide +kernel

theorem candidate (crosses lossFromAuthorization : Truth) :
    let s : Evidence := fun
      | .«阿里云认证» | .«拟提交终端个资» => .yes
      | .«涉及跨境传输» => crosses
      | .«未取得或维持有效终端授权引致» => lossFromAuthorization
      | _ => .unknown
    paragraph_49459.scope .parties .effect .«下单页和考试页规则组成协议且同效» s = .yes ∧
    paragraph_205927.scope .parties .effect .«PearsonVUE受托提供场地并为相关数据次处理者» s = .yes ∧
    paragraph_206201.scope .user .duty .«确保提交注册前本人或终端用户读懂考试规则并提供真实有效身份» s = .yes ∧
    paragraph_206978.scope .user .duty .«依法取得全部必要同意授权» s = .yes ∧
    paragraph_207103.scope .user .duty .«告知数据类别处理目的及平台和PearsonVUE身份» s
      (toward := some .otherUser) = .yes ∧
    paragraph_207346.scope .user .duty .«取得有效出境同意» s = crosses ∧
    paragraph_209378.scope .user .duty .«赔偿保障平台所受请求损失损害» s =
      lossFromAuthorization := by
  cases crosses <;> cases lossFromAuthorization <;> decide +kernel

end Lean4Terms.Analysis.Alibaba.CloudExam
