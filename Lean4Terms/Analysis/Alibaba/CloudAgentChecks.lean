import Lean4Terms.Corporations.Alibaba.AlibabaCloud.CN.ProductServices.Effective20261203He3ba8c85.Agreement
import Lean4Terms.Corporations.Alibaba.AlibabaCloud.CN.UserAgreement.Effective20250603H77f88e1e.Agreement
import Lean4Terms.Corporations.Alibaba.AlibabaCloud.CN.WebsitePrivacy.Effective20250404H019b9c71.Agreement

namespace Lean4Terms.Analysis.Alibaba.CloudAgentChecks
open Lean4Terms.Agreements
open Lean4Terms.Corporations.Alibaba.AlibabaCloud.CN.ProductServices.Effective20261203He3ba8c85
  (paragraph_92362 paragraph_91883 paragraph_92098 paragraph_92269 paragraph_92624
   paragraph_44903 paragraph_45022 paragraph_83056 paragraph_92714 paragraph_91765
   paragraph_93213 paragraph_93487 paragraph_93654 paragraph_85132 paragraph_88701
   paragraph_85305 paragraph_88875 paragraph_88977)
open Lean4Terms.Corporations.Alibaba.AlibabaCloud.CN.UserAgreement.Effective20250603H77f88e1e
  (paragraph_2267 paragraph_2397 paragraph_6910)
open Lean4Terms.Corporations.Alibaba.AlibabaCloud.CN.WebsitePrivacy.Effective20250404H019b9c71
  (paragraph_969)

set_option maxHeartbeats 14000000
set_option maxRecDepth 16000

/-- Registering the command and recording step-specific consent are
    different events. Only the first is assumed for this authorized task. -/
def subscription (manual : Truth) : Evidence := fun
  | .«Aidge» | .«使用Agent» | .«支付含订阅扣费» |
    .«直接发指令并授权执行» | .«暂停要求手动输入点击确认» => .yes
  | .«已手动确认» => manual
  | _ => .unknown

theorem direct (manual : Truth) :
    let s : Evidence := fun
      | .«通过代理执行重要操作» =>
        paragraph_92362.scope .parties .effect .«属重要操作» (subscription manual)
      | f => subscription manual f
    paragraph_91883.scope .provider .possibility .«同令异果或有障碍尝试未经明示的替代路径» s = .yes ∧
    paragraph_92098.scope .user .effect .«视为本人发起并授权» s = .yes ∧
    paragraph_92098.scope .user .liability .«登录浏览读写运营发信等法律后果» s = .unknown ∧
    paragraph_92362.scope .parties .effect .«属重要操作» s = .yes ∧
    paragraph_92269.scope .provider .effect .«自动暂停任务» s = .yes ∧
    paragraph_92269.scope .user .effect .«需额外确认» s = .yes ∧
    paragraph_92624.scope .user .duty .«核对意图金额范围及风险» s = .yes ∧
    paragraph_92624.scope .user .effect .«视为本人真实意思表示» s = manual ∧
    paragraph_2267.scope .provider .duty .«协助冻结改密等安全设置» s = .unknown := by
  cases manual <;> decide +kernel

/-- Suggested check for one paused operation. An adequate receipt must
    cover this exact scope, and the operator must still be willing to proceed.
    Neither the power nor the interface of an actual service is assumed. -/
def receipt (manual matchesStep stopped : Truth) : Truth :=
  let confirmed := paragraph_92624.scope .user .effect .«视为本人真实意思表示» (subscription manual)
  both confirmed (both matchesStep (invert stopped))

theorem stepReceipt (manual matchesStep stopped : Truth) :
    let s : Evidence := fun
      | .«Aidge» | .«通过代理执行重要操作» | .«发现执行错误» | .«发现未授权使用账号» => .yes
      | _ => .unknown
    (receipt manual matchesStep stopped = .yes ↔
      manual = .yes ∧ matchesStep = .yes ∧ stopped = .no) ∧
    receipt .yes .unknown .no = .unknown ∧ receipt .yes .no .no = .no ∧
    receipt .yes .yes .yes = .no ∧ receipt .yes .yes .no = .yes ∧
    paragraph_92269.scope .user .duty .«及时终止任务» s = .yes ∧
    paragraph_2267.scope .user .duty .«立即通知平台» s = .yes := by
  cases manual <;> cases matchesStep <;> cases stopped <;> decide +kernel

/-- No contractual inference here that a user-side duty installs a
    platform-side automatic pause. Compare the same kind of payment. -/
theorem human (serious : Truth) :
    let s : Evidence := fun
      | .«开通并使用云电脑AI» | .«无影AgenticComputer» | .«使用Agent» | .«自动执行» |
        .«可能产生重大影响的操作» | .«重要事项» | .«Aidge» | .«通过代理执行重要操作» |
        .«歧义理解偏差接口变更等所致» => .yes
      | .«平台重大过错» => serious
      | _ => .unknown
    paragraph_44903.scope .user .ban .«仅凭输出决策或执行» s = .yes ∧
    paragraph_45022.scope .user .duty .«执行前完成人工核验确认» s = .yes ∧
    paragraph_45022.scope .provider .effect .«自动暂停任务» s = .unknown ∧
    paragraph_83056.scope .organization .duty .«执行前完成人工核验确认» s = .yes ∧
    paragraph_92269.scope .provider .effect .«自动暂停任务» s = .yes ∧
    paragraph_92714.scope .provider .disclaimer .«执行失败或非预期结果赔偿责任» s = invert serious ∧
    paragraph_2397.scope .user .liability .«账号安全第一责任» s = .yes := by
  cases serious <;> decide +kernel

theorem outside (blocked punished : Truth) :
    let s : Evidence := fun
      | .«Aidge» | .«使用第三方服务» | .«第三方独立服务» | .«自建代理有最终用户» |
        .«将收用最终用户信息» => .yes
      | .«第三方检出且不允许自动操作» => blocked
      | .«违反第三方规则» => .no
      | .«遭第三方处罚» => punished
      | _ => .unknown
    paragraph_91765.scope .user .duty .«收用前明确通知并获必要同意» s = .yes ∧
    paragraph_93213.scope .external .possibility .«限制阻断或处罚自动操作» s = blocked ∧
    paragraph_93213.scope .user .liability .«处罚责任损失» s = punished ∧
    paragraph_93487.scope .provider .possibility .«为使用向第三方供应商共享用户内容» s = .yes ∧
    paragraph_93487.scope .user .duty .«确保必要授权并授予所需操作及数据访问许可» s = .yes ∧
    paragraph_93654.scope .provider .noDuty .«预筛监控审查编辑三方输出» s = .yes ∧
    paragraph_969.scope .parties .effect .«不适用本政策改按第三方文件» s = .yes := by
  cases blocked <;> cases punished <;> decide +kernel

/-- A request in an eligible case, delivery of that version, and a
    subsequent post of the delivered item in the forum are separate.
    The assumed post is the only potential publication here. -/
theorem publicCopy (received posted confusion : Truth) :
    let s : Evidence := fun
      | .«开析» | .«Aidge» | .«特定场景» | .«申请无显式标识内容» => .yes
      | .«发布或传播该无显式标识内容» | .«在论坛社区云市场等提供信息» => both received posted
      | .«未依法加显式标识致公众混淆误认» => both (both received posted) confusion
      | _ => .unknown
    paragraph_85132.scope .user .permission .«申请无显式标识内容» s = .yes ∧
    paragraph_88701.scope .user .permission .«申请无显式标识内容» s = .yes ∧
    paragraph_88701.scope .user .ban .«删除篡改伪造隐匿标识及用于违法» s = .unknown ∧
    paragraph_85305.scope .user .duty .«显著标识或提示为人工智能生成合成» s =
      both received posted ∧
    paragraph_88875.scope .user .duty .«显著标识或提示为人工智能生成合成» s =
      both received posted ∧
    paragraph_6910.scope .user .liability .«依法承担自行提供内容全部责任» s =
      both received posted ∧
    (paragraph_88977.scope .user .liability .«后果及法律责任» s = .yes ↔
      received = .yes ∧ posted = .yes ∧ confusion = .yes) := by
  cases received <;> cases posted <;> cases confusion <;> decide +kernel

end Lean4Terms.Analysis.Alibaba.CloudAgentChecks
