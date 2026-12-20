import Lean4Terms.Corporations.Alibaba.Amap.CN.Services.Effective20261007Hce6efe17.Agreement

namespace Lean4Terms.Analysis.Alibaba.AmapTerms
open Lean4Terms.Agreements Lean4Terms.Corporations.Alibaba.Amap.CN.Services.Effective20261007Hce6efe17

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
    paragraph_3034.scope .user .duty .«另签书面协议或事先获书面许可» s0 = .yes ∧
    paragraph_3034.scope .user .ban .«为商业目的使用并直接间接获益» s0 .literalBan .allow = .yes ∧
    paragraph_3034.scope .user .ban .«为商业目的使用并直接间接获益» s0 .writtenException .allow = .no ∧
    paragraph_5823.scope .user .ban .«转让许可或设置担保权益» s1 .common .authorize = .no ∧
    paragraph_3932.scope .user .ban .«转让许可或设置担保权益或转让使用权任一部分» s1 = .yes ∧
    paragraph_5823.scope .user .ban .«转让许可或设置担保权益» s2 .common .instruct = .yes ∧
    paragraph_5823.scope .user .ban .«转让许可或设置担保权益» s2 .common .consent = .yes := by
  decide +kernel

theorem postAndCorrect :
    let s0 := observe
      [.«提交共享路况地点门址商家点评纠错建议等列举或类似内容», .«与前述许可处理不一致», .«高德及其关联公司或伙伴», .«提供用户内容», .«在公众或其他用户可访问区域提供信息»]
      []
    let s1 := observe [.«高德及其关联公司或伙伴»] [.«提供用户内容», .«提交共享路况地点门址商家点评纠错建议等列举或类似内容»]
    paragraph_14596.scope .user .duty .«保证有相应合法权利许可授权» s0 = .yes ∧
    paragraph_15379.scope .group .permission .«永久全球免费可转让可分许可不可撤销非排他使用» s0 = .yes ∧
    paragraph_15635.scope .provider .effect .«提交时全部自动取得现有及未来知识产权所有权等» s0 = .yes ∧
    paragraph_15635.scope .provider .priority .«特定提交适用转让约定» s0 = .yes ∧
    paragraph_15379.scope .group .permission .«永久全球免费可转让可分许可不可撤销非排他使用» s1 = .no ∧
    paragraph_15635.scope .provider .effect .«提交时全部自动取得现有及未来知识产权所有权等» s1 = .no := by
  decide +kernel

theorem materials :
    let s0 := observe [.«有预留最新注册资料», .«个人原因账号无法使用», .«需要找回», .«按指引完成验证», .«账号存在安全风险»] [.«有高德服务使用记录»]
    let s1 := observe [.«有高德服务使用记录», .«个人原因账号无法使用», .«需要找回»] [.«按指引完成验证»]
    let s2 := observe [.«个人原因账号无法使用», .«需要找回», .«按指引完成验证»] [.«有预留最新注册资料», .«有高德服务使用记录»]
    paragraph_11410.scope .user .permission .«申请找回高德账号» s0 = .yes ∧
    paragraph_11410.scope .provider .power .«拒绝找回并视情冻结或封禁» s0 = .yes ∧
    paragraph_11410.scope .provider .duty .«申请找回高德账号» s0 = .unknown ∧
    paragraph_11410.scope .user .permission .«申请找回高德账号» s1 = .no ∧
    paragraph_11410.scope .user .permission .«申请找回高德账号» s2 = .no := by
  decide +kernel

theorem dispute :
    let s0 := observe [.«使用条款或执行争议», .«协商不成»] []
    let s1 := observe [.«通知权利并提交材料», .«个人», .«发权利通知», .«高德故意或重大过失致责», .«输出风险致损»] []
    paragraph_1046.scope .parties .duty .«提交被告住所地法院» s0 = .yes ∧
    paragraph_16535.scope .user .duty .«书面寄送至列明法务地址» s0 = .unknown ∧
    paragraph_16313.scope .user .duty .«签署通知» s1 = .yes ∧
    paragraph_16535.scope .user .duty .«书面寄送至列明法务地址» s1 = .yes ∧
    paragraph_17550.scope .provider .effect .«后续免责限责不适用» s1 = .yes ∧
    paragraph_18351.scope .provider .disclaimer .«输出风险致损» s1 = .no := by
  decide +kernel

theorem pauseAndExit :
    let s0 := observe [.«永久终止提供产品服务», .«决定永久停服»] [.«高德实际终止提供产品服务», .«永久停服公告期满»]
    let s1 := observe [.«高德服务条款终止», .«停用高德服务», .«此前提供用户内容许可»] [.«法规另有规定», .«基本功能隐私政策另有规定»]
    let s2 := observe [.«高德服务条款终止», .«基本功能隐私政策另有规定»] []
    paragraph_18996.scope .provider .duty .«经产品服务或网站事先公告» s0 = .yes ∧
    paragraph_18996.scope .provider .noDuty .«单独通知» s0 = .yes ∧
    paragraph_12653.scope .provider .power .«禁用账号及账号内上传存储信息文件» s0 = .no ∧
    paragraph_19683.scope .parties .effect .«高德服务条款终止» s0 = .no ∧
    paragraph_19767.scope .user .effect .«依本条款取得权利许可同步终止» s1 = .yes ∧
    paragraph_15379.scope .provider .effect .«前述用户内容许可继续有效» s1 = .yes ∧
    paragraph_19971.scope .provider .permission .«继续保存提交信息并依约使用» s1 = .yes ∧
    paragraph_19971.scope .provider .permission .«继续保存提交信息并依约使用» s2 = .no := by
  decide +kernel

theorem idleExit :
    let s0 := observe [.«连续六月无登录并使用», .«连续六月未使用»] [.«连续六月未登录», .«高德账号已回收», .«高德账号已封禁»]
    let s1 := observe [.«连续六月未登录», .«连续六月未使用», .«高德账号已封禁»] [.«高德账号已回收»]
    let s2 := observe [.«高德账号已回收»] []
    paragraph_12509.scope .provider .power .«冻结封禁回收高德账号» s0 .absenceOfBoth = .no ∧
    paragraph_12509.scope .provider .power .«冻结封禁回收高德账号» s0 .absenceOfJointUse = .yes ∧
    paragraph_12509.scope .provider .effect .«删除账号内上传存储的所有相关信息文件» s0 = .no ∧
    paragraph_12509.scope .user .effect .«无法登录及使用» s0 = .no ∧
    paragraph_12509.scope .provider .power .«冻结封禁回收高德账号» s1 .absenceOfBoth = .yes ∧
    paragraph_12509.scope .user .effect .«无法登录及使用» s1 = .yes ∧
    paragraph_12509.scope .provider .effect .«删除账号内上传存储的所有相关信息文件» s1 = .no ∧
    paragraph_12509.scope .provider .effect .«删除账号内上传存储的所有相关信息文件» s2 = .yes := by
  decide +kernel

theorem automation :
    let s0 := observe [.«第三方智能体或自动化程序», .«提供者或关联公司事先明确书面许可», .«触发安全校验»] [.«完成必要安全合规评估»]
    let s1 := observe [.«第三方智能体或自动化程序», .«提供者或关联公司事先明确书面许可», .«完成必要安全合规评估»] []
    let s2 := observe [.«高德书面同意»] []
    let s3 := observe [] []
    paragraph_6552.scope .external .ban .«访问调用操作高德产品服务» s0 = .yes ∧
    paragraph_6552.scope .external .duty .«如实响应配合» s0 = .yes ∧
    paragraph_6552.scope .external .ban .«访问调用操作高德产品服务» s1 = .no ∧
    paragraph_6552.scope .external .permission .«访问调用操作高德产品服务» s1 = .unknown ∧
    paragraph_6552.scope .external .ban .«隐匿伪装身份或授权状态» s1 = .yes ∧
    paragraph_5916.scope .user .ban .«将产品服务内容用于人工智能场景含模型算法训练» s2 .common .instruct = .no ∧
    paragraph_5916.scope .user .ban .«将产品服务内容用于人工智能场景含模型算法训练» s3 .common .consent = .unknown := by
  decide +kernel

theorem labels :
    let s0 := observe [.«使用高德AI服务», .«复制下载发布传播等使用输出», .«高德同意»] [.«合法正当依据»]
    let s1 := observe [.«使用高德AI服务», .«高德同意», .«合法正当依据», .«在高德发布智能生成或合成内容»] []
    paragraph_8854.scope .user .ban .«擅自去改智能生成或深度合成标识» s0 = .yes ∧
    paragraph_7747.scope .user .duty .«显著标明输出由人工智能生成» s0 = .yes ∧
    paragraph_8854.scope .user .ban .«擅自去改智能生成或深度合成标识» s1 = .no ∧
    paragraph_9252.scope .user .ban .«删除篡改伪造或误导性修改高德AI标识» s1 = .yes ∧
    paragraph_14855.scope .user .duty .«显著标识合成内容» s1 = .yes := by
  decide +kernel

theorem everyInputMatters (r : Rule) (hr : r ∈ agreement.rules)
    (input : Fact × Bool) (hi : input ∈ r.gate.inputs) (value : Truth) :
    r.gate.response input value := by
  have all : agreement.rules.all (fun x ↦ x.gate.sensitive) = true := by decide +kernel
  have keys : r.gate.sensitive = true := List.all_eq_true.mp all r hr
  have values := List.all_eq_true.mp keys input hi
  have hv : value ∈ [Truth.yes, .no, .unknown] := by cases value <;> simp
  exact of_decide_eq_true (List.all_eq_true.mp values value hv)

end Lean4Terms.Analysis.Alibaba.AmapTerms
