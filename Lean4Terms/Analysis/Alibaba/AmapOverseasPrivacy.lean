import Lean4Terms.Corporations.Alibaba.Amap.US.Privacy.Effective20260102Hc66007c0.Agreement

namespace Lean4Terms.Analysis.Alibaba.AmapOverseasPrivacy
open Lean4Terms.Agreements Lean4Terms.Corporations.Alibaba.Amap.US.Privacy.Effective20260102Hc66007c0

set_option maxHeartbeats 14000000
set_option maxRecDepth 16000

theorem witnesses : agreement.checked = true := by decide +kernel

theorem everyRuleHasWitness (r : Rule) (hr : r ∈ agreement.rules) :
    ∃ s : Evidence, r.gate.eval s = .yes := by
  have ok : agreement.rules.all (fun x ↦ decide (x.gate.eval x.gate.exampleState = .yes)) = true := by
    decide +kernel
  exact ⟨_, of_decide_eq_true (List.all_eq_true.mp ok r hr)⟩

theorem venues :
    let s0 := observe [.«政策内容或执行争议», .«中国境外用户», .«协商不成»] []
    let s1 := observe [.«政策内容或执行争议», .«中国境外用户»] [.«协商不成»]
    paragraph_52075.scope .parties .duty .«提交被告住所地法院» s0 .cumulativeVenues = .yes ∧
    paragraph_52075.scope .parties .duty .«提交被告住所地法院» s0 .overseasCarveout = .no ∧
    paragraph_52337.scope .parties .duty .«提交香港有管辖权法院» s0 = .yes ∧
    paragraph_52075.scope .parties .duty .«提交被告住所地法院» s1 .cumulativeVenues = .no ∧
    paragraph_52337.scope .parties .duty .«提交香港有管辖权法院» s1 = .no := by
  decide +kernel

theorem application :
    let s0 := observe [.«所在地在中国境外含港澳台», .«同意本隐私政策», .«拒绝附加功能»] [.«香港注册并登录», .«产品另设隐私政策»]
    paragraph_966.scope .parties .effect .«适用本境外政策» s0 = .yes ∧
    paragraph_1948.scope .user .effect .«不影响基本功能» s0 = .yes ∧
    paragraph_24031.scope .parties .effect .«直销段仅适用香港注册登录» s0 = .no ∧
    paragraph_25544.scope .user .permission .«发保护负责人邮件要求停止直销» s0 = .no ∧
    paragraph_3503.scope .provider .effect .«适用网站应用小程序接口开发包后台系统及终端等» s0 = .yes ∧
    paragraph_4535.scope .user .permission .«境外使用含非中粤语模式» s0 = .yes := by
  decide +kernel

theorem basicUse :
    let s0 := observe [.«实际使用所涉功能», .«敏感个人信息处理», .«通过照片选点»] [.«自定义收藏夹», .«经同意展示指南»]
    let s1 := observe [.«关闭权限», .«拒绝扩展信息»] []
    paragraph_1948.scope .provider .duty .«另行征求同意» s0 = .yes ∧
    paragraph_9958.scope .user .permission .«免登录用默认收藏夹保存地点» s0 = .yes ∧
    paragraph_9958.scope .user .duty .«登录高德账号» s0 = .no ∧
    paragraph_9958.scope .provider .ban .«保存照片信息» s0 = .yes ∧
    paragraph_9958.scope .provider .possibility .«以指南形式公开收藏用户名头像» s0 = .no ∧
    paragraph_18439.scope .provider .duty .«不再依该权限继续收用» s1 = .yes ∧
    paragraph_27958.scope .user .effect .«不影响基本功能» s1 = .yes := by
  decide +kernel

theorem twoClocks :
    let s0 := observe [.«收到反馈», .«收到权利请求», .«收到副本请求»] [.«完成身份核验»]
    let s1 := observe [.«收到反馈», .«收到权利请求», .«完成身份核验»] []
    paragraph_40251.scope .provider .duty .«十五日内回复副本请求» s0 = .yes ∧
    paragraph_44261.scope .provider .duty .«自收到起十五日内答复» s0 .requestClock = .yes ∧
    paragraph_56263.scope .provider .duty .«验身后十五日内答复» s0 = .no ∧
    paragraph_44261.scope .provider .duty .«自收件验身均完成起十五日内答复» s1 .verificationClock = .yes ∧
    paragraph_56263.scope .provider .duty .«验身后十五日内答复» s1 = .yes := by
  decide +kernel

theorem pending :
    let s0 := observe [.«申请注销高德账号», .«有待处理订单»] [.«高德账号注销完成»]
    let s1 := observe [.«高德账号注销完成»] [.«法规另有规定»]
    paragraph_43313.scope .provider .possibility .«不处理注销» s0 = .yes ∧
    paragraph_43647.scope .provider .duty .«停止提供产品服务» s0 = .no ∧
    paragraph_43647.scope .provider .duty .«依法删除匿名化或仅存储并采取必要安全保护» s1 = .yes := by
  decide +kernel

theorem transfer :
    let s0 := observe [.«跨境传输», .«安全保护需要»] [.«法规强制存储地点»]
    let s1 := observe [.«变更削减权利», .«修订后继续使用»] [.«取得明确同意»]
    paragraph_46277.scope .provider .effect .«原则存于新加坡或中国大陆或两者» s0 = .yes ∧
    paragraph_46547.scope .provider .possibility .«向大陆及所在地外关联方服务商伙伴传输» s0 = .yes ∧
    paragraph_46946.scope .provider .effort .«尽力提供同等保护含签约标准条款或获批机制等» s0 = .yes ∧
    paragraph_46946.scope .provider .ban .«境外传输» s0 = .unknown ∧
    paragraph_52833.scope .provider .ban .«削减政策权利» s1 = .yes ∧
    paragraph_53107.scope .user .effect .«视为同意修订» s1 = .yes := by
  decide +kernel

theorem everyInputMatters (r : Rule) (hr : r ∈ agreement.rules)
    (input : Fact × Bool) (hi : input ∈ r.gate.inputs) (value : Truth) :
    r.gate.response input value := by
  have all : agreement.rules.all (fun x ↦ x.gate.sensitive) = true := by decide +kernel
  have keys : r.gate.sensitive = true := List.all_eq_true.mp all r hr
  have values := List.all_eq_true.mp keys input hi
  have hv : value ∈ [Truth.yes, .no, .unknown] := by cases value <;> simp
  exact of_decide_eq_true (List.all_eq_true.mp values value hv)

end Lean4Terms.Analysis.Alibaba.AmapOverseasPrivacy
