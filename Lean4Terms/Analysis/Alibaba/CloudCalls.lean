import Lean4Terms.Corporations.Alibaba.AlibabaCloud.US.ProductTerms.Updated20261216Hde6bfc30.Agreement
import Lean4Terms.Corporations.Alibaba.AlibabaCloud.CN.ProductServices.Effective20261203He3ba8c85.Agreement
import Lean4Terms.Corporations.Alibaba.AlibabaCloud.US.Membership.Updated20260910Hce079a7c.Agreement
import Lean4Terms.Corporations.Alibaba.AlibabaCloud.US.DataProcessing.Updated20231129He0c0c574.Agreement

namespace Lean4Terms.Analysis.Alibaba.CloudCalls
open Lean4Terms.Agreements
open Lean4Terms.Corporations.Alibaba.AlibabaCloud.US.ProductTerms.Updated20261216Hde6bfc30
  (paragraph_219093 paragraph_219305 paragraph_219769 paragraph_219864 paragraph_219923
   paragraph_216639 paragraph_221657 paragraph_78029 paragraph_79528 paragraph_222597
   paragraph_220523 paragraph_223415)
open Lean4Terms.Corporations.Alibaba.AlibabaCloud.CN.ProductServices.Effective20261203He3ba8c85
  (paragraph_40240 paragraph_78356 paragraph_78692)
open Lean4Terms.Corporations.Alibaba.AlibabaCloud.US.Membership.Updated20260910Hce079a7c
  (paragraph_27326 paragraph_19468)
open Lean4Terms.Corporations.Alibaba.AlibabaCloud.US.DataProcessing.Updated20231129He0c0c574
  (paragraph_4107 paragraph_11662)

set_option maxHeartbeats 14000000
set_option maxRecDepth 16000

/-- Jurisdiction here is an input to the contract test. No particular
    jurisdiction is classified as requiring only one party. -/
theorem record (withdrawalLaw : Truth) :
    let s : Evidence := fun
      | .«RealCallBuddy» | .«使用录音» | .«伶鹊» | .«录音地只要求一方» | .«拟录音» => .yes
      | .«录音地要求全体同意» => .no
      | .«适用法要求» => withdrawalLaw
      | _ => .unknown
    paragraph_219093.scope .user .duty .«依法定形式取得全部当事人有效知情同意» s .recordAll = .yes ∧
    paragraph_219093.scope .user .duty .«依法定形式取得全部当事人有效知情同意» s .recordLocal = .no ∧
    paragraph_219093.scope .user .duty .«依法定形式取得所需一方有效知情同意» s .recordLocal = .yes ∧
    paragraph_219305.scope .user .duty .«清晰告知录音全部被录者» s = .yes ∧
    paragraph_219769.scope .user .duty .«录音开始前通知并取得所有当事人授权» s = .yes ∧
    paragraph_219864.scope .user .duty .«建立记录存储同意的机制» s = .yes ∧
    paragraph_219923.scope .user .duty .«设撤回处理程序» s = withdrawalLaw ∧
    paragraph_40240.scope .user .duty .«确保录音合规并获相关方合法授权» s = .yes := by
  cases withdrawalLaw <;> decide +kernel

theorem outbound (unrequested needless : Truth) :
    let s : Evidence := fun
      | .«RealCallBuddy» | .«睿呼宝» | .«控制台上传外呼数据» => .yes
      | .«不必要联系» => needless
      | .«非请求联系» => unrequested
      | .«对方已有效明确拒绝» => .no
      | _ => .unknown
    paragraph_216639.scope .parties .effect .«基于千问的语音识别合成处理等外呼服务» s = .yes ∧
    paragraph_221657.scope .user .ban .«自动外呼» s .allAutoCalls = .yes ∧
    paragraph_221657.scope .user .ban .«自动外呼» s .intrusiveAutoCalls = either needless unrequested ∧
    paragraph_221657.scope .user .permission .«自动外呼» s .intrusiveAutoCalls = .unknown ∧
    paragraph_78356.scope .user .duty .«上传前就外呼获单独明示同意且合规» s = .yes ∧
    paragraph_78692.scope .user .ban .«再次外呼» s = .no := by
  cases unrequested <;> cases needless <;> decide +kernel

theorem lowQuality (declined : Truth) :
    let s : Evidence := fun
      | .«短信或语音» | .«平台认为可能滥用或低质» | .«指示发送短信或拨打语音» |
        .«未获必要同意» | .«睿呼宝» => .yes
      | .«对方已有效明确拒绝» => declined
      | _ => .unknown
    paragraph_78029.scope .user .ban .«发送短信或拨打语音» s = .yes ∧
    paragraph_79528.scope .provider .power .«拒绝语音呼叫» s .voiceRefuseBoth = .yes ∧
    paragraph_79528.scope .provider .power .«准许语音呼叫» s .voicePermit = .yes ∧
    paragraph_79528.scope .provider .power .«拒发短信» s = .yes ∧
    paragraph_78692.scope .user .ban .«再次外呼» s = declined ∧
    paragraph_78692.scope .user .liability .«法律责任经济损失» s = .unknown := by
  cases declined <;> decide +kernel

theorem warning (feasible sent : Truth) :
    let s : Evidence := fun
      | .«RealCallBuddy» | .«从事禁止行为» | .«平台认定会员违约» => .yes
      | .«具备通知可行性» => feasible
      | .«已通知用户» => sent
      | _ => .unknown
    paragraph_222597.scope .provider .duty .«及时暂停或终止使用权前通知» s = feasible ∧
    paragraph_27326.scope .provider .power .«即时暂停终止限制使用服务» s = sent ∧
    paragraph_220523.scope .parties .effect .«审查处理不构成批准背书» s = .yes ∧
    paragraph_222597.scope .user .liability .«因禁止行为停终引致全部后果风险损失» s = .unknown := by
  cases feasible <;> cases sent <;> decide +kernel

theorem improvement (writing instruction : Truth) :
    let s : Evidence := fun
      | .«RealCallBuddy» | .«用于模型改进微调测试基准等» | .«平台占有或控制数据» => .yes
      | .«适用法另有要求» | .«维护或提供服务必要» | .«遵守适用法规必要» => .no
      | .«另行明确事先书面同意» => writing
      | .«用户指示» => instruction
      | _ => .unknown
    paragraph_223415.scope .provider .ban .«用于模型改进微调测试基准等» s = invert writing ∧
    paragraph_223415.scope .provider .duty .«去标识或匿名化并最小必要依法使用» s = .yes ∧
    paragraph_223415.scope .provider .ban .«披露复制传播业务数据» s = invert instruction ∧
    paragraph_4107.scope .provider .duty .«仅按书面记录指示处理» s = .yes ∧
    paragraph_11662.scope .parties .effect .«附录主约其他适用协议配置及使用共同组成完整最终指示» s = .yes ∧
    paragraph_19468.scope .provider .ban .«访问或使用会员内容» s = .yes := by
  cases writing <;> cases instruction <;> decide +kernel

end Lean4Terms.Analysis.Alibaba.CloudCalls
