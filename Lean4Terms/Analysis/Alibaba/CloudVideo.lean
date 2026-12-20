import Lean4Terms.Corporations.Alibaba.AlibabaCloud.US.VideoPrivacy.Updated20250823Hbd9a66c8.Agreement
import Lean4Terms.Corporations.Alibaba.AlibabaCloud.CN.VideoPrivacy.Updated20260805H410f6402.Agreement
import Lean4Terms.Corporations.Alibaba.AlibabaCom.US.Privacy.Updated20261218H6bfc028e.Agreement

namespace Lean4Terms.Analysis.Alibaba.CloudVideo
open Lean4Terms.Agreements
open Lean4Terms.Corporations.Alibaba.AlibabaCloud.US.VideoPrivacy.Updated20250823Hbd9a66c8
  (paragraph_22878 paragraph_23210 paragraph_24307 paragraph_31378 paragraph_24745
   paragraph_30696 paragraph_14803 paragraph_15645 paragraph_15828 paragraph_15277
   paragraph_11167 paragraph_14471 paragraph_27702 paragraph_4965 paragraph_5781
   paragraph_5820)
open Lean4Terms.Corporations.Alibaba.AlibabaCloud.CN.VideoPrivacy.Updated20260805H410f6402
  (paragraph_7365 paragraph_7456 paragraph_7750 paragraph_7865 paragraph_8342
   paragraph_7196 paragraph_9520 paragraph_5094 paragraph_5322 paragraph_5506
   paragraph_5654 paragraph_5222 paragraph_4072 paragraph_4999 paragraph_8694
   paragraph_1610 paragraph_2020 paragraph_2078 paragraph_2151)
open Lean4Terms.Corporations.Alibaba.AlibabaCom.US.Privacy.Updated20261218H6bfc028e
  (paragraph_30622 paragraph_42863)

set_option maxHeartbeats 14000000
set_option maxRecDepth 16000

/-- Compare the direct customer with the application's end user. Hold
    authenticity of the forwarded request fixed, vary forwarding and
    verification independently. -/
theorem copy (forward verified : Truth) :
    let s : Evidence := fun
      | .«非直接客户最终用户» | .«需个人信息副本» | .«最终用户请求副本» |
        .«已核真合法» | .«请求直传» | .«与中文版本不一致» => .yes
      | .«技术可行» => .no
      | .«已完成最终用户身份核验» => verified
      | .«收到应用提供者转来请求» => forward
      | _ => .unknown
    paragraph_22878.scope .user .claim .«索取个人信息副本» s = .yes ∧
    paragraph_7365.scope .user .claim .«索取个人基本资料副本» s = .yes ∧
    paragraph_7365.scope .user .claim .«索取个人信息副本» s = .unknown ∧
    paragraph_7365.scope .provider .permission .«按要求直接传副本至指定第三方» s = .no ∧
    paragraph_23210.scope .otherUser .permission .«向视频服务方请求个人信息副本» s = .yes ∧
    paragraph_23210.scope .provider .duty .«返还最终用户个人信息副本» s = verified ∧
    paragraph_7456.scope .provider .duty .«返还最终用户个人信息副本» s = verified ∧
    paragraph_24307.scope .otherUser .advice .«向应用提供者发送个人信息请求» s = .yes ∧
    paragraph_7750.scope .provider .duty .«积极配合响应» s = forward ∧
    paragraph_31378.scope .provider .priority .«中文版本优先» s = .yes := by
  cases forward <;> cases verified <;> decide +kernel

theorem feedback (verified : Truth) :
    let request : Evidence := fun
      | .«已验证用户身份» => verified
      | .«收到本节请求» | .«涉及商业秘密» => .yes
      | _ => .unknown
    let close := observe [.«注销申请», .«已注销账号»] []
    let ask := observe [.«收到咨询»] []
    paragraph_24745.scope .provider .duty .«收到并核验身份后十五日内反馈» request = verified ∧
    paragraph_7865.scope .provider .duty .«收到并核验身份后十五日内反馈» request = verified ∧
    paragraph_8342.scope .provider .effect .«无法响应请求» request = .yes ∧
    paragraph_7196.scope .provider .effect .«通常十五个工作日内回应» close = .yes ∧
    paragraph_7196.scope .user .permission .«另提删除申请» close = .yes ∧
    paragraph_30696.scope .provider .duty .«收到咨询后十五个工作日内回复» ask = .yes ∧
    paragraph_9520.scope .provider .duty .«收到咨询后十五个工作日内回复» ask = .yes := by
  cases verified <;> decide +kernel

def partner (signed : Truth) : Evidence := fun
  | .«合作方签订严格保密协议» => signed
  | .«使用共享伙伴» | .«直接用户明确同意» => .yes
  | .«权利主体事先授权同意» | .«依法或行政司法要求» |
    .«适格知识产权投诉已提且被诉人要求» | .«只有共享才能提供服务或处理纠纷» |
    .«关联必要且目的受限» | .«最终用户同意» | .«合并收购破产清算涉及转让» => .no
  | _ => .unknown

theorem purpose (signed : Truth) :
    let s := partner signed
    let affiliate := observe [.«关联共享», .«共享最终用户敏感个人信息»] []
    paragraph_5094.scope .provider .ban .«向第三方共享最终用户信息» s .commitmentOnly = .yes ∧
    paragraph_14803.scope .provider .ban .«向第三方共享最终用户信息» s .commitmentOnly = .yes ∧
    paragraph_5094.scope .provider .ban .«向第三方共享最终用户信息» s .agreementSufficient =
      invert signed ∧
    paragraph_14803.scope .provider .ban .«向第三方共享最终用户信息» s .agreementSufficient =
      invert signed ∧
    paragraph_5322.scope .provider .duty .«与共享伙伴签严格保密协议要求依政策及严格安全措施处理» s = .yes ∧
    paragraph_15645.scope .provider .duty .«与共享伙伴签严格保密协议要求依政策及严格安全措施处理» s = .yes ∧
    paragraph_5506.scope .provider .ban .«向第三方转让最终用户个人信息» s = .yes ∧
    paragraph_5654.scope .provider .ban .«公开披露最终用户个人信息» s = .no ∧
    paragraph_15828.scope .provider .duty .«再次征求最终用户授权同意» affiliate = .yes := by
  cases signed <;> decide +kernel

theorem complaint (demand : Truth) :
    let s : Evidence := fun
      | .«最终用户适格知识产权投诉人» | .«已投诉» | .«提供国际站音视频会议» => .yes
      | .«被诉人要求» => demand
      | _ => .unknown
    paragraph_5222.scope .parties .effect .«属向被诉人披露以处理权利纠纷例外» s = demand ∧
    paragraph_15277.scope .provider .duty .«向被投诉人披露以处理权利纠纷» s = demand ∧
    paragraph_5222.scope .provider .duty .«向被投诉人披露以处理权利纠纷» s = .unknown ∧
    paragraph_31378.scope .provider .priority .«中文版本优先» s = .unknown ∧
    paragraph_30622.scope .external .ban .«向国际站共享所收个人信息» s = .yes := by
  cases demand <;> decide +kernel

theorem integration (outside : Truth) :
    let s : Evidence := fun
      | .«接受政策并集成组件» | .«维护软件及服务安全稳定所必需» | .«使用服务» => .yes
      | .«大陆以外使用视频服务» => outside
      | _ => .unknown
    let shop := observe [.«用户位于美国»] []
    paragraph_4072.scope .user .duty .«配置延迟初始化确保用户授权政策后才在具体场景调用» s = .yes ∧
    paragraph_11167.scope .user .duty .«配置延迟初始化确保用户授权政策后才在具体场景调用» s = .yes ∧
    paragraph_4999.scope .provider .noDuty .«收用前取得授权同意» s = .yes ∧
    paragraph_14471.scope .provider .noDuty .«收用前取得授权同意» s = .yes ∧
    paragraph_8694.scope .user .advice .«仅在中国大陆使用视频服务» s = .yes ∧
    paragraph_8694.scope .user .duty .«遵守跨境传输转移法律» s = outside ∧
    paragraph_27702.scope .provider .duty .«中国境内存储客户数据» s = .yes ∧
    paragraph_42863.scope .provider .duty .«在美国存储用户所供信息按本文处理» shop = .yes := by
  cases outside <;> decide +kernel

theorem versions (legacy : Truth) :
    let s : Evidence := fun
      | .«目标版本等于三十三» => .yes
      | .«目标版本低于三十三» | .«目标版本高于三十三» => .no
      | .«所述组件或推流版本低于六点八点零» => legacy
      | _ => .unknown
    paragraph_1610.scope .provider .effect .«仍采集IDFV和IMEI及DeviceID» s = legacy ∧
    paragraph_4965.scope .provider .effect .«仍采集IDFV和IMEI及DeviceID» s = legacy ∧
    paragraph_2020.scope .provider .effect .«安卓列外部写入权限» s = .no ∧
    paragraph_2078.scope .provider .effect .«安卓列读媒体图片权限» s .atTargetThirtyThree = .yes ∧
    paragraph_5781.scope .provider .effect .«安卓列读媒体图片权限» s .aboveTargetThirtyThree = .no ∧
    paragraph_5820.scope .provider .effect .«安卓列读媒体音频权限» s .atTargetThirtyThree = .yes ∧
    paragraph_2151.scope .provider .effect .«安卓列读媒体视频权限» s .aboveTargetThirtyThree = .no := by
  cases legacy <;> decide +kernel

end Lean4Terms.Analysis.Alibaba.CloudVideo
