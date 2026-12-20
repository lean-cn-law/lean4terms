import Lean4Terms.Corporations.Alibaba.DingTalk.US.Services.Effective20260108H43ed63cf.Agreement

namespace Lean4Terms.Analysis.Alibaba.DingInternational
open Lean4Terms.Agreements Lean4Terms.Corporations.Alibaba.DingTalk.US.Services.Effective20260108H43ed63cf

set_option maxHeartbeats 14000000
set_option maxRecDepth 16000

theorem witnesses : agreement.checked = true := by decide +kernel

theorem everyRuleHasWitness (r : Rule) (hr : r ∈ agreement.rules) :
    ∃ s : Evidence, r.gate.eval s = .yes := by
  have ok : agreement.rules.all (fun x ↦ decide (x.gate.eval x.gate.exampleState = .yes)) = true := by
    decide +kernel
  exact ⟨_, of_decide_eq_true (List.all_eq_true.mp ok r hr)⟩

theorem reachAndForum :
    let s0 := observe [.«邮箱注册并使用», .«非日本地区居住或注册», .«源于协议或与其有关的争议»] [.«以加86号码注册», .«日本居住或注册»]
    let s1 := observe [.«以加86号码注册», .«非日本地区居住或注册»] []
    paragraph_1569.scope .parties .effect .«适用国际版服务条款» s0 = .yes ∧
    paragraph_64321.scope .parties .effect .«与DingTalk新加坡公司签约» s0 = .yes ∧
    paragraph_64358.scope .parties .effect .«适用新加坡法律» s0 = .yes ∧
    paragraph_64507.scope .parties .duty .«提交新加坡国际仲裁中心依其规则终局仲裁» s0 = .yes ∧
    paragraph_65245.scope .parties .duty .«依法提交东京地方法院一审» s0 = .no ∧
    paragraph_1569.scope .parties .effect .«适用国际版服务条款» s1 = .no ∧
    paragraph_1569.scope .provider .effect .«视为大陆钉钉提供相应服务» s1 = .yes := by
  decide +kernel

theorem differentGrants :
    let s0 := observe [.«用户上传内容», .«适用法容许», .«协议存续», .«运营维护提供更新改善服务», .«用户内容», .«合理必要»] [.«许可期限内»]
    let s1 := observe [.«协议终止», .«已有上传内容许可», .«法律要求保留内容»] []
    let s2 := observe
      [.«协议终止», .«已有上传内容许可»]
      [.«法律要求保留内容», .«解决争议或履约所需有限内容», .«平台为改善服务将内容去标识匿名汇总后生成的分析数据»]
    paragraph_8645.scope .user .effect .«保留创作材料权属» s0 = .yes ∧
    paragraph_9304.scope .provider .permission .«转让及再许可所获内容许可» s0 = .yes ∧
    paragraph_50590.scope .provider .permission .«经全球非独占有限期许可访问使用存储复制公开传达导出展示» s0 = .no ∧
    paragraph_49849.scope .provider .effect .«享有服务根据用户内容生成的衍生作品全部知识产权» s0 = .unknown ∧
    paragraph_9850.scope .provider .effect .«上传内容许可存续» s1 = .yes ∧
    paragraph_9850.scope .provider .effect .«上传内容许可存续» s2 = .no := by
  decide +kernel

theorem serviceAndCode :
    let s0 := observe [.«相关代码已开源», .«对应开源许可明文允许该行为»] [.«钉钉书面许可»]
    let s1 := observe [.«违反应用使用限制», .«协议终止»] []
    paragraph_30838.scope .user .ban .«尝试复制逆向修改或取得服务源代码» s0 .common .assist = .no ∧
    paragraph_50254.scope .user .ban .«逆向反编译等取得应用或服务源代码» s0 .common .assist = .yes ∧
    paragraph_13029.scope .user .ban .«适配修改反编译反汇编本地化移植逆向应用» s0 = .yes ∧
    paragraph_13362.scope .user .effect .«所授全部权利许可立即自动终止» s1 = .yes ∧
    paragraph_13362.scope .user .effect .«应用使用限制持续» s1 = .yes := by
  decide +kernel

theorem consequences :
    let s0 := observe [.«违反国际版第五条第三款», .«违反国际版第五条第七款»] [.«违反国际版第五条第四款», .«违反国际版第五条第八款»]
    let s1 := observe [.«违反国际版第五条第八款»] [.«违反国际版第五条第七款»]
    paragraph_17724.scope .provider .power .«拒绝注册或终止服务或取消账户及标识» s0 .printedReference = .no ∧
    paragraph_17724.scope .provider .power .«拒绝注册或终止服务或取消账户及标识» s0 .currentParagraph = .yes ∧
    paragraph_20325.scope .provider .power .«无需另行通知立即收回账号» s0 .printedReference = .no ∧
    paragraph_20325.scope .provider .power .«无需另行通知立即收回账号» s0 .currentParagraph = .yes ∧
    paragraph_20325.scope .provider .power .«无需另行通知立即收回账号» s1 .printedReference = .yes ∧
    paragraph_20325.scope .provider .power .«无需另行通知立即收回账号» s1 .currentParagraph = .no := by
  decide +kernel

theorem noCollapse :
    let s0 := observe
      [.«管理员账号», .«连续十二个月未登录应用», .«已注册账号»]
      [.«注销账户», .«停止使用国际服务», .«因违法或违反协议被暂停或终止账号»]
    let s1 := observe [.«管理员账号», .«因违法或违反协议被暂停或终止账号»] []
    paragraph_22855.scope .provider .power .«终止账户» s0 = .yes ∧
    paragraph_22855.scope .provider .effect .«回收国际版登录标识» s0 = .unknown ∧
    paragraph_23217.scope .provider .power .«永久删除全部账号内容数据» s0 = .no ∧
    paragraph_24029.scope .provider .power .«终止管理员账号授予用户的权利利益» s0 .triggeredAdmin = .no ∧
    paragraph_24029.scope .provider .power .«终止管理员账号授予用户的权利利益» s0 .independentAdmin = .yes ∧
    paragraph_23217.scope .provider .power .«永久删除全部账号内容数据» s1 = .yes ∧
    paragraph_24029.scope .provider .power .«终止管理员账号授予用户的权利利益» s1 .triggeredAdmin = .yes := by
  decide +kernel

theorem recordAndActor :
    let s0 := observe [.«本人或声称本人及代理等经服务或第三方服务操作记录», .«未授权使用凭据或账号», .«可归于账号或登录标识的行为»] []
    let s1 := observe [.«未授权使用凭据或账号», .«该安全事件致损»] [.«法律允许免除»]
    paragraph_67439.scope .provider .effect .«所列记录对用户有约束且为确证» s0 = .yes ∧
    paragraph_22360.scope .user .duty .«立即通知» s0 = .yes ∧
    paragraph_20999.scope .user .effect .«视为本人操作» s0 = .yes ∧
    paragraph_19355.scope .user .effect .«视为本人操作» s0 = .unknown ∧
    paragraph_22360.scope .provider .disclaimer .«未授权使用或安全事件损失» s1 = .no := by
  decide +kernel

theorem pricing :
    let s0 := observe [.«涨价», .«不同意涨价»] [.«平台已允许取消»]
    let s1 := observe [.«平台已允许取消», .«平台确定期间内», .«法律要求退费»] []
    let s2 := observe [.«已取消», .«平台确定期间已结束»] []
    let s3 := observe [.«违反服务条款», .«因此服务被暂停», .«因此无法继续使用付费服务»] []
    paragraph_38182.scope .provider .duty .«至少提前十五天通知» s0 = .yes ∧
    paragraph_38182.scope .user .power .«取消收费服务» s0 .rightOnIncrease = .yes ∧
    paragraph_38182.scope .user .power .«取消收费服务» s0 .conditionalCancellation = .no ∧
    paragraph_38429.scope .user .power .«随时取消收费服务» s0 = .no ∧
    paragraph_38429.scope .user .power .«随时取消收费服务» s1 = .yes ∧
    paragraph_38429.scope .provider .effect .«平台确定期间费用不退» s1 = .no ∧
    paragraph_38429.scope .provider .ban .«期间届满后继续收费» s2 = .yes ∧
    paragraph_39085.scope .provider .effect .«本项已付费用不退» s3 = .yes := by
  decide +kernel

theorem inboundOnly :
    let s0 := observe [.«收到关联方或伙伴的违约通知»] [.«违反本协议», .«违反与平台另订协议»]
    let s1 := observe [.«违反本协议»] [.«收到关联方或伙伴的违约通知»]
    paragraph_39392.scope .provider .power .«立即处置账号及暂停终止部分或全部访问» s0 = .yes ∧
    paragraph_39392.scope .provider .noDuty .«向用户核实通知或另取同意» s0 = .yes ∧
    paragraph_40102.scope .provider .power .«告知关联方或伙伴并要求对方采取处置及公示» s0 = .no ∧
    paragraph_39392.scope .provider .power .«立即处置账号及暂停终止部分或全部访问» s1 = .no ∧
    paragraph_40102.scope .provider .power .«告知关联方或伙伴并要求对方采取处置及公示» s1 = .yes := by
  decide +kernel

theorem thirdPartySubmission :
    let s0 := observe [.«使用应用», .«向非平台维护运营的嵌入或跳转页面提交数据»] []
    let s1 := observe [.«与大陆钉钉用户互动»] [.«互动可能导致对方违反大陆版协议及适用法»]
    paragraph_46313.scope .user .effect .«同意并受国际隐私政策约束» s0 = .yes ∧
    paragraph_46608.scope .user .effect .«不适用本平台隐私政策» s0 = .yes ∧
    paragraph_46608.scope .provider .priority .«第三方自身隐私政策优先» s0 = .yes ∧
    paragraph_44082.scope .provider .duty .«必要限度向钉钉共享信息» s1 = .yes ∧
    paragraph_44082.scope .external .power .«自行限制互通» s1 = .no := by
  decide +kernel

theorem prerequisite :
    let s0 := observe [.«已先提交侵权通知», .«已给充分移除机会», .«平台此后未在合理期移除»] []
    let s1 := observe [.«已先提交侵权通知», .«平台响应通知移除材料»] [.«已给充分移除机会»]
    paragraph_52865.scope .user .ban .«就该侵权材料向平台起诉或行使救济» s0 = .no ∧
    paragraph_52865.scope .user .ban .«就该侵权材料向平台起诉或行使救济» s1 = .yes ∧
    paragraph_52865.scope .user .effect .«放弃移除前材料所涉对平台诉权» s1 = .yes := by
  decide +kernel

theorem readReceipt :
    let s0 := observe [.«平台电子通知已交付», .«平台收到电子交付报告»] [.«平台打开用户电子通知»]
    let s1 := observe [.«平台打开用户电子通知»] []
    paragraph_63634.scope .provider .effect .«用户视为收到电子通知» s0 = .yes ∧
    paragraph_63634.scope .provider .effect .«平台所收交付报告构成交付确定证据» s0 = .yes ∧
    paragraph_63869.scope .user .effect .«平台视为收到电子通知» s0 = .no ∧
    paragraph_63869.scope .user .effect .«平台视为收到电子通知» s1 = .yes ∧
    paragraph_63634.scope .provider .effect .«用户视为收到电子通知» s1 = .unknown := by
  decide +kernel


/-- Integer US dollars used throughout the example. The paid branch
    requires a separately checked six-month sum in the same unit. -/
def inRange (s : Evidence) (paid : Option Nat) (amount : Nat) : Truth :=
  let a := paragraph_60273.scope .provider .effect .«总额以事由发生前六个月已付服务费为限» s
  let b := paragraph_60428.scope .provider .effect .«总额以一百美元为限» s
  match a, b with
  | .yes, .no => withinCap a paid (some amount)
  | .no, .yes => withinCap b (some 100) (some amount)
  | _, _ => .unknown

def classLog (paid free : Truth) : Evidence
  | .«付费服务用户» => paid
  | .«免费服务用户» => free
  | .«涉服务协议或违约损失» | .«法律容许限额» => .yes
  | .«责任能被排除» => .no
  | _ => .unknown

theorem paidLimit (total award : Nat) :
    inRange (classLog .yes .no) (some total) award = .yes ↔ award ≤ total := by
  change (if award ≤ total then Truth.yes else Truth.no) = Truth.yes ↔ _
  split <;> simp_all

theorem fallbackOnly :
    let free := classLog .no .yes
    inRange free none 100 = .yes ∧ inRange free none 101 = .no ∧
    inRange (classLog .yes .no) none 101 = .unknown ∧
    inRange (classLog .yes .yes) (some 180) 130 = .unknown ∧
    inRange (observe [.«责任能被排除»] []) (some 1) 1 = .unknown ∧
    inRange (observe [] [.«法律容许限额»]) none 130 = .unknown := by decide +kernel

/-- Mere delivery of an objection to the provider is kept separate from
    opening it. A renewal checkpoint is an explicit hypothetical deadline,
    not an assertion that sending an email effects cancellation. -/
def exchange (delivery opened : Truth) : Evidence
  | .«平台电子通知已交付» => delivery
  | .«平台打开用户电子通知» => opened
  | _ => .unknown

def byDate (delivery opened check : Nat) :=
  exchange (if delivery ≤ check then .yes else .no) (if opened ≤ check then .yes else .no)

theorem timelyReceipt (delivery opened check : Nat) :
    let s := byDate delivery opened check
    (paragraph_63634.scope .provider .effect .«用户视为收到电子通知» s = .yes ∧
     paragraph_63869.scope .user .effect .«平台视为收到电子通知» s = .no) ↔
      delivery ≤ check ∧ check < opened := by
  have q (d o : Truth) :
      (paragraph_63634.scope .provider .effect .«用户视为收到电子通知» (exchange d o) = .yes ∧
       paragraph_63869.scope .user .effect .«平台视为收到电子通知» (exchange d o) = .no) ↔
        d = .yes ∧ o = .no := by cases d <;> cases o <;> decide +kernel
  simp only [byDate, q]
  split <;> split <;> simp_all <;> omega

theorem messageGap :
    let s := byDate 0 16 15
    paragraph_63634.scope .provider .effect .«用户视为收到电子通知» s = .yes ∧
    paragraph_63869.scope .user .effect .«平台视为收到电子通知» s = .no ∧
    paragraph_63869.scope .user .effect .«平台视为收到电子通知» (byDate 0 15 15) = .yes := by
  decide +kernel

theorem deliveryRepair (opened delivered : Truth) :
    let old := paragraph_63869.scope .user .effect .«平台视为收到电子通知» (exchange .unknown opened)
    (either old delivered = .yes ↔ opened = .yes ∨ delivered = .yes) ∧
    (old = .yes ↔ opened = .yes) := by
  cases opened <;> cases delivered <;> decide +kernel

/-- Fix only the two provisions referenced by number or by context.
    The claims are local and do not rule out independent powers. -/
theorem crossReferences (here nextClause : Truth) :
    let s : Evidence := fun
      | .«违反国际版第五条第三款» | .«违反国际版第五条第七款» => here
      | .«违反国际版第五条第四款» | .«违反国际版第五条第八款» => nextClause
      | _ => .unknown
    (paragraph_17724.scope .provider .power .«拒绝注册或终止服务或取消账户及标识» s .currentParagraph ≠
      paragraph_17724.scope .provider .power .«拒绝注册或终止服务或取消账户及标识» s .printedReference ↔
      here ≠ nextClause) ∧
    paragraph_20325.scope .provider .power .«无需另行通知立即收回账号» s .printedReference = nextClause ∧
    paragraph_20325.scope .provider .power .«无需另行通知立即收回账号» s .currentParagraph = here := by
  cases here <;> cases nextClause <;> decide +kernel

theorem cancellationGap (approved : Truth) :
    let s : Evidence := fun
      | .«涨价» | .«不同意涨价» => .yes
      | .«平台已允许取消» => approved
      | _ => .unknown
    paragraph_38182.scope .user .power .«取消收费服务» s .rightOnIncrease = .yes ∧
    paragraph_38182.scope .user .power .«取消收费服务» s .conditionalCancellation =
      paragraph_38429.scope .user .power .«随时取消收费服务» s ∧
    paragraph_38429.scope .user .power .«随时取消收费服务» s = approved := by
  cases approved <;> decide +kernel

theorem everyInputMatters (r : Rule) (hr : r ∈ agreement.rules)
    (input : Fact × Bool) (hi : input ∈ r.gate.inputs) (value : Truth) :
    r.gate.response input value := by
  have all : agreement.rules.all (fun x ↦ x.gate.sensitive) = true := by decide +kernel
  have keys : r.gate.sensitive = true := List.all_eq_true.mp all r hr
  have values := List.all_eq_true.mp keys input hi
  have hv : value ∈ [Truth.yes, .no, .unknown] := by cases value <;> simp
  exact of_decide_eq_true (List.all_eq_true.mp values value hv)

end Lean4Terms.Analysis.Alibaba.DingInternational
