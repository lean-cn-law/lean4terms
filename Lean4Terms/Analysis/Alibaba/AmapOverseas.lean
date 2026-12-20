import Lean4Terms.Corporations.Alibaba.Amap.CN.OverseasReference.Effective20250702H46d17efd.Agreement

namespace Lean4Terms.Analysis.Alibaba.AmapOverseas
open Lean4Terms.Agreements Lean4Terms.Corporations.Alibaba.Amap.CN.OverseasReference.Effective20250702H46d17efd

set_option maxHeartbeats 14000000
set_option maxRecDepth 16000

theorem witnesses : agreement.checked = true := by decide +kernel

theorem everyRuleHasWitness (r : Rule) (hr : r ∈ agreement.rules) :
    ∃ s : Evidence, r.gate.eval s = .yes := by
  have ok : agreement.rules.all (fun x ↦ decide (x.gate.eval x.gate.exampleState = .yes)) = true := by
    decide +kernel
  exact ⟨_, of_decide_eq_true (List.all_eq_true.mp ok r hr)⟩

theorem specificGrant :
    let s0 := observe [.«有商业运营需要», .«事先获高德书面许可»] [.«另签书面协议»]
    let s1 := observe [.«附加条款明确许可»] [.«高德明确书面许可»]
    let s2 := observe [] [.«另签书面协议», .«附加条款明确许可»]
    paragraph_3430.scope .user .duty .«另签书面协议或事先获书面许可» s0 = .yes ∧
    paragraph_3430.scope .user .ban .«为商业目的使用并直接间接获益» s0 .literalBan .allow = .yes ∧
    paragraph_3430.scope .user .ban .«为商业目的使用并直接间接获益» s0 .writtenException .allow = .no ∧
    paragraph_6143.scope .user .ban .«转让许可或设置担保权益» s1 .common .authorize = .no ∧
    paragraph_4296.scope .user .ban .«转让许可或设置担保权益或转让使用权任一部分» s1 = .yes ∧
    paragraph_6143.scope .user .ban .«转让许可或设置担保权益» s2 .common .instruct = .yes ∧
    paragraph_6143.scope .user .ban .«转让许可或设置担保权益» s2 .common .consent = .yes := by
  decide +kernel

theorem postAndCorrect :
    let s0 := observe
      [.«提交共享路况地点门址商家点评纠错建议等列举或类似内容», .«与前述许可处理不一致», .«高德及其关联公司或伙伴», .«提供用户内容», .«在公众或其他用户可访问区域提供信息»]
      []
    let s1 := observe [.«高德及其关联公司或伙伴»] [.«提供用户内容», .«提交共享路况地点门址商家点评纠错建议等列举或类似内容»]
    paragraph_13923.scope .user .duty .«保证有相应合法权利许可授权» s0 = .yes ∧
    paragraph_14182.scope .group .permission .«永久全球免费可转让可分许可不可撤销非排他使用» s0 = .yes ∧
    paragraph_14439.scope .provider .effect .«提交时全部自动取得现有及未来知识产权所有权等» s0 = .yes ∧
    paragraph_14439.scope .provider .priority .«特定提交适用转让约定» s0 = .yes ∧
    paragraph_14182.scope .group .permission .«永久全球免费可转让可分许可不可撤销非排他使用» s1 = .no ∧
    paragraph_14439.scope .provider .effect .«提交时全部自动取得现有及未来知识产权所有权等» s1 = .no := by
  decide +kernel

theorem materials :
    let s0 := observe [.«有预留初始注册资料», .«个人原因账号无法使用», .«需要找回», .«按指引完成验证», .«账号存在安全风险»] [.«有高德服务使用记录»]
    let s1 := observe [.«有高德服务使用记录», .«个人原因账号无法使用», .«需要找回»] [.«按指引完成验证»]
    let s2 := observe [.«个人原因账号无法使用», .«需要找回», .«按指引完成验证»] [.«有预留初始注册资料», .«有高德服务使用记录»]
    paragraph_10880.scope .user .permission .«申请找回高德账号» s0 = .yes ∧
    paragraph_10880.scope .provider .power .«拒绝找回并视情冻结或封禁» s0 = .yes ∧
    paragraph_10880.scope .provider .duty .«申请找回高德账号» s0 = .unknown ∧
    paragraph_10880.scope .user .permission .«申请找回高德账号» s1 = .no ∧
    paragraph_10880.scope .user .permission .«申请找回高德账号» s2 = .no := by
  decide +kernel

theorem dispute :
    let s0 := observe [.«使用条款或执行争议», .«协商不成»] []
    let s1 := observe [.«通知权利并提交材料», .«个人», .«发权利通知», .«高德故意或重大过失致责», .«输出风险致损»] []
    paragraph_1426.scope .parties .duty .«提交香港有管辖权法院» s0 = .yes ∧
    paragraph_15158.scope .user .duty .«书面发送权利通知及支持资料到客服邮箱» s0 = .unknown ∧
    paragraph_14936.scope .user .duty .«签署通知» s1 = .yes ∧
    paragraph_15158.scope .user .duty .«书面发送权利通知及支持资料到客服邮箱» s1 = .yes ∧
    paragraph_16158.scope .provider .effect .«后续免责限责不适用» s1 = .yes ∧
    paragraph_16959.scope .provider .disclaimer .«输出风险致损» s1 = .no := by
  decide +kernel

theorem pauseAndExit :
    let s0 := observe [.«永久终止提供产品服务», .«决定永久停服»] [.«高德实际终止提供产品服务», .«永久停服公告期满»]
    let s1 := observe [.«高德服务条款终止», .«停用高德服务», .«此前提供用户内容许可»] [.«法规另有规定», .«基本功能隐私政策另有规定»]
    let s2 := observe [.«高德服务条款终止», .«基本功能隐私政策另有规定»] []
    paragraph_17587.scope .provider .duty .«经产品服务或网站事先公告» s0 = .yes ∧
    paragraph_17587.scope .provider .noDuty .«单独通知» s0 = .yes ∧
    paragraph_11979.scope .provider .power .«禁用账号及账号内上传存储信息文件» s0 = .no ∧
    paragraph_18274.scope .parties .effect .«高德服务条款终止» s0 = .no ∧
    paragraph_18358.scope .user .effect .«依本条款取得权利许可同步终止» s1 = .yes ∧
    paragraph_14182.scope .provider .effect .«前述用户内容许可继续有效» s1 = .yes ∧
    paragraph_18562.scope .provider .permission .«继续保存提交信息并依约使用» s1 = .yes ∧
    paragraph_18562.scope .provider .permission .«继续保存提交信息并依约使用» s2 = .no := by
  decide +kernel

theorem whoIsCovered :
    let s0 := observe [.«经大陆外应用分发平台获取», .«大陆手机号注册登录或绑定后使用», .«下载身份与登录身份不一致»] []
    let s1 := observe [.«下载身份与登录身份不一致», .«系统已有转换记录»] []
    paragraph_588.scope .user .effect .«境外用户判据成立» s0 = .yes ∧
    paragraph_588.scope .user .effect .«境内用户判据成立» s0 = .yes ∧
    paragraph_588.scope .user .effect .«转换自系统记录之日生效» s0 = .unknown ∧
    paragraph_588.scope .user .effect .«转换自系统记录之日生效» s1 = .yes := by
  decide +kernel

theorem ageGate :
    let s0 := observe [.«使用高德AI服务», .«使用符合生效法律»] [.«已满十八周岁»]
    let s1 := observe [.«使用高德AI服务», .«使用符合生效法律», .«已满十八周岁»] []
    paragraph_7097.scope .user .permission .«个人不可转让非独占非商用输入及获输出» s0 = .no ∧
    paragraph_7097.scope .user .permission .«个人不可转让非独占非商用输入及获输出» s1 = .yes ∧
    paragraph_7654.scope .provider .disclaimer .«推荐或保证输出» s1 = .unknown := by
  decide +kernel

theorem everyInputMatters (r : Rule) (hr : r ∈ agreement.rules)
    (input : Fact × Bool) (hi : input ∈ r.gate.inputs) (value : Truth) :
    r.gate.response input value := by
  have all : agreement.rules.all (fun x ↦ x.gate.sensitive) = true := by decide +kernel
  have keys : r.gate.sensitive = true := List.all_eq_true.mp all r hr
  have values := List.all_eq_true.mp keys input hi
  have hv : value ∈ [Truth.yes, .no, .unknown] := by cases value <;> simp
  exact of_decide_eq_true (List.all_eq_true.mp values value hv)

end Lean4Terms.Analysis.Alibaba.AmapOverseas
