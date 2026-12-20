import Lean4Terms.Corporations.Alibaba.Accio.US.Privacy.Effective20260720H14d824cc.Agreement
import Lean4Terms.Corporations.Alibaba.AlibabaCom.US.PrivacyAddendum.Updated20260730Hc8f51815.Agreement
import Lean4Terms.Corporations.Alibaba.AlibabaCom.US.Privacy.Updated20261218H6bfc028e.Agreement
import Lean4Terms.Corporations.Alibaba.AlibabaCom.US.Cookies.Updated20240103H52dc4ba5.Agreement
import Lean4Terms.Corporations.Alibaba.Accio.US.Cookies.Effective20250127H32ac7a34.Agreement
import Lean4Terms.Corporations.Alibaba.DingTalk.US.Cookie.Observed20261220Hdce4e6f3.Agreement
import Lean4Terms.Corporations.Alibaba.DingTalk.US.Privacy.Updated20260330Hf7d350ca.Agreement

namespace Lean4Terms.Analysis.Alibaba.AccioSignals
open Lean4Terms.Agreements
open Lean4Terms.Corporations.Alibaba.Accio.US.Privacy.Effective20260720H14d824cc
  (paragraph_19099 paragraph_20540 paragraph_20866 paragraph_21712 paragraph_25699
   paragraph_26145 paragraph_23887 paragraph_26572)
open Lean4Terms.Corporations.Alibaba.AlibabaCom.US.PrivacyAddendum.Updated20260730Hc8f51815
  (paragraph_8462 paragraph_9074 paragraph_10315 paragraph_14569 paragraph_15015
   paragraph_11367 paragraph_15481)
open Lean4Terms.Corporations.Alibaba.AlibabaCom.US.Privacy.Updated20261218H6bfc028e
  (paragraph_13551 paragraph_24872)
open Lean4Terms.Corporations.Alibaba.AlibabaCom.US.Cookies.Updated20240103H52dc4ba5
  (paragraph_14397)
open Lean4Terms.Corporations.Alibaba.Accio.US.Cookies.Effective20250127H32ac7a34
  (paragraph_6006 paragraph_3653)
open Lean4Terms.Corporations.Alibaba.DingTalk.US.Cookie.Observed20261220Hdce4e6f3
  (paragraph_519 paragraph_1702 paragraph_2017)
open Lean4Terms.Corporations.Alibaba.DingTalk.US.Privacy.Updated20260330Hf7d350ca
  (paragraph_45995)

set_option maxHeartbeats 14000000
set_option maxRecDepth 16000

/-- A general contractual fallback does not establish a separate,
    prior affirmative act. No particular state is presumed to accept it. -/
theorem affirmative (prior otherLaw : Truth) :
    let s : Evidence := fun
      | .«美国居民» | .«使用服务» | .«当地不认可该目的所述基础» => .yes
      | .«事前肯定同意» => prior
      | .«法律另许» => otherLaw
      | .«用户同意该目的» => .no
      | _ => .unknown
    paragraph_19099.scope .user .effect .«以使用服务表示同意相应目的处理» s = .yes ∧
    paragraph_20540.scope .provider .ban .«收集敏感信息» s = invert prior ∧
    paragraph_8462.scope .provider .ban .«收集敏感信息» s = invert prior ∧
    paragraph_20866.scope .provider .ban .«保留使用披露敏感信息» s = invert otherLaw ∧
    paragraph_9074.scope .provider .ban .«保留使用披露敏感信息» s = invert otherLaw ∧
    paragraph_21712.scope .provider .ban .«出售共享敏感及其他类别个人信息» s = .yes ∧
    paragraph_10315.scope .provider .ban .«出售共享敏感及其他类别个人信息» s = .yes := by
  cases prior <;> cases otherLaw <;> decide +kernel

/-- Incoming control and effective choice are separate observations. -/
theorem signals (seen opted : Truth) :
    let s : Evidence := fun
      | .«美国居民» | .«法律要求» | .«适用州法且无例外» => .yes
      | .«检测到GPC等选择信号» => seen
      | .«已选择退出售享» => opted
      | _ => .unknown
    paragraph_25699.scope .provider .effort .«依法合理努力尊重GPC等信号» s = seen ∧
    paragraph_14569.scope .provider .effort .«依法合理努力尊重GPC等信号» s = seen ∧
    paragraph_15015.scope .provider .effect .«不响应DNT信号» s = .yes ∧
    paragraph_26145.scope .provider .effect .«不响应DNT信号» s = .yes ∧
    paragraph_11367.scope .user .permission .«经所列链接或GPC或联系退出定向广告和售享» s = .yes ∧
    paragraph_23887.scope .user .permission .«经第十六节退出售享定向广告» s = .yes ∧
    paragraph_11367.scope .provider .ban .«以所定义定向广告或售享方式使用披露提供相应资料» s = opted ∧
    paragraph_23887.scope .provider .ban .«以所定义定向广告或售享方式使用披露提供相应资料» s = opted ∧
    paragraph_23887.scope .parties .effect .«不追溯先前售享及不停止全部兴趣广告» s = opted := by
  cases seen <;> cases opted <;> decide +kernel

theorem settings (recent mobile : Truth) :
    let s : Evidence := fun
      | .«美国居民» | .«已选择退出售享» | .«已调浏览器隐私» | .«买家» |
        .«浏览器拦截必要Cookie» | .«禁用必要Cookie» => .yes
      | .«选择不共享最近浏览» => recent
      | .«已调移动设备隐私» => mobile
      | _ => .unknown
    paragraph_13551.scope .provider .effect .«共享最近浏览详情使卖家及关联方服务商联系» s =
      invert recent ∧
    paragraph_24872.scope .user .permission .«随时经隐私设置限制站内推荐» s = .yes ∧
    paragraph_11367.scope .parties .effect .«不追溯先前售享及不停止全部兴趣广告» s = .yes ∧
    paragraph_14397.scope .parties .effect .«移动设备继续收集» s = invert mobile ∧
    paragraph_6006.scope .parties .effect .«移动设备继续收集» s = invert mobile ∧
    paragraph_3653.scope .user .effect .«部分网站功能失效» s = .yes ∧
    paragraph_519.scope .parties .effect .«严格必要标识在平台系统中不可关闭» s = .yes ∧
    paragraph_1702.scope .user .permission .«在浏览器拒绝全部或设置发送提醒» s = .yes ∧
    paragraph_2017.scope .user .possibility .«网站部分功能异常» s = .yes := by
  cases recent <;> cases mobile <;> decide +kernel

theorem thirdPartyMarketing (choice : Truth) :
    let s : Evidence := fun
      | .«加州居民» | .«附件二适用» => .yes
      | .«获得同意» => .no
      | .«提供退出能力» => choice
      | _ => .unknown
    paragraph_15481.scope .provider .ban .«为第三方自己直销共享» s = .yes ∧
    paragraph_26572.scope .provider .ban .«为第三方自己直销共享» s = invert choice ∧
    paragraph_15481.scope .user .claim .«每年一次免费索取上一自然年特定第三方直销披露资料» s =
      .yes ∧
    paragraph_45995.scope .user .claim .«取得对外披露供其直销的特定信息» s = .yes := by
  cases choice <;> decide +kernel

end Lean4Terms.Analysis.Alibaba.AccioSignals
