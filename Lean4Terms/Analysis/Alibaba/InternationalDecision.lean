import Lean4Terms.Corporations.Alibaba.AlibabaCom.US.Privacy.Updated20261218H6bfc028e.Agreement
import Lean4Terms.Corporations.Alibaba.AlibabaCom.US.PrivacyAddendum.Updated20260730Hc8f51815.Agreement
import Lean4Terms.Corporations.Alibaba.Accio.US.Privacy.Effective20260720H14d824cc.Agreement
import Lean4Terms.Corporations.Alibaba.AlibabaCom.US.ChannelTerms.Effective20260317Hc8f1c014.Agreement

namespace Lean4Terms.Analysis.Alibaba.InternationalDecision
open Lean4Terms.Agreements
open Lean4Terms.Corporations.Alibaba.AlibabaCom.US.Privacy.Updated20261218H6bfc028e
  (paragraph_43559 paragraph_24154 paragraph_23105 paragraph_41256 paragraph_33260
   paragraph_33640 paragraph_55709 paragraph_43215 paragraph_42863)
open Lean4Terms.Corporations.Alibaba.AlibabaCom.US.PrivacyAddendum.Updated20260730Hc8f51815
  (paragraph_13252 paragraph_7046)
open Lean4Terms.Corporations.Alibaba.Accio.US.Privacy.Effective20260720H14d824cc
  (paragraph_16771 paragraph_25381)
open Lean4Terms.Corporations.Alibaba.AlibabaCom.US.ChannelTerms.Effective20260317Hc8f1c014
  (paragraph_12460)

set_option maxHeartbeats 14000000
set_option maxRecDepth 16000

/-- Use distinct cases for a purely automatic significant restriction on
    appeal and a staff decision assisted by a risk assessment. -/
theorem twoStages (advance law : Truth) :
    let s : Evidence := fun
      | .«适用州法要求» => advance
      | .«适用法支持» => law
      | .«美国用户» | .«拟用自动技术作重大决定» | .«纯自动决定» | .«已申诉» |
        .«法律或类似重大影响» | .«足以识别决定» | .«美国居民» | .«未采取行动» |
        .«适用州法且无例外» => .yes
      | .«有申诉入口» | .«欧英用户» | .«严重执行措施» => .no
      | _ => .unknown
    let staff := observe [.«严重执行措施», .«执行平台规则»] [.«纯自动决定»]
    paragraph_43559.scope .provider .duty .«使用技术作重大决定前通知» s = advance ∧
    paragraph_24154.scope .provider .duty .«通知结果» s = .unknown ∧
    paragraph_24154.scope .user .permission .«请求人工复核» s = law ∧
    paragraph_24154.scope .user .permission .«经申诉功能申请» s = .no ∧
    paragraph_24154.scope .user .permission .«经第十四节联系» s = law ∧
    paragraph_23105.scope .provider .possibility .«员工复查» s = .yes ∧
    paragraph_23105.scope .provider .duty .«人工复核» s = .no ∧
    paragraph_23105.scope .provider .duty .«人工复核» staff = .yes ∧
    paragraph_23105.scope .provider .effect .«风险评估实质协助员工决定» staff = .yes ∧
    paragraph_41256.scope .user .claim .«人工介入陈述质疑» s = .no ∧
    paragraph_13252.scope .user .permission .«经联系节申诉» s = .yes := by
  cases advance <;> cases law <;> decide +kernel

/-- A refusal and the absence of a response are kept distinct. -/
theorem silence (refused : Truth) :
    let s : Evidence := fun
      | .«请求被拒» => refused
      | .«美国居民» | .«居住法域有申诉权» | .«适用州法且无例外» |
        .«未采取行动» | .«收到权利请求» => .yes
      | _ => .unknown
    paragraph_33260.scope .provider .duty .«依法回复全部个人行权请求» s = .yes ∧
    paragraph_33640.scope .provider .duty .«依法回复全部个人行权请求» s = .yes ∧
    paragraph_33260.scope .user .permission .«经第十四节申诉» s = refused ∧
    paragraph_13252.scope .user .permission .«经联系节申诉» s = .yes ∧
    paragraph_16771.scope .user .permission .«经第十六节申诉» s = refused ∧
    paragraph_25381.scope .user .permission .«经第十六节申诉» s = .yes := by
  cases refused <;> decide +kernel

theorem entity (choice : Truth) :
    let s : Evidence := fun
      | .«注册会员» | .«来自大陆以外» | .«用户位于美国» | .«美国用户» |
        .«美国居民» | .«买家» => .yes
      | .«选定全球供应商服务» => choice
      | _ => .unknown
    paragraph_12460.scope .parties .effect .«新加坡电商或全球供应商服务或两者签约» s = .yes ∧
    paragraph_12460.scope .parties .effect .«全球供应商服务签约» s = choice ∧
    paragraph_55709.scope .parties .effect .«阿里新加坡电商签约» s = .yes ∧
    paragraph_55709.scope .parties .effect .«全球供应商服务签约» s = .unknown ∧
    paragraph_43215.scope .parties .effect .«卖家也是本人购物沟通信息的控制者» s = .yes ∧
    paragraph_42863.scope .provider .duty .«在美国存储用户所供信息按本文处理» s = .yes ∧
    paragraph_7046.scope .parties .effect .«补充国际站隐私和Cookie政策» s = .yes := by
  cases choice <;> decide +kernel

end Lean4Terms.Analysis.Alibaba.InternationalDecision
