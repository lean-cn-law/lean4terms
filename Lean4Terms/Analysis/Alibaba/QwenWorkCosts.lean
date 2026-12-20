import Lean4Terms.Corporations.Alibaba.QwenWork.CN.Services.Effective20261116H3f27ede4.Agreement
import Lean4Terms.Corporations.Alibaba.DingTalk.CN.AI.Effective20251229Hf9cc37da.Agreement
import Lean4Terms.Corporations.Alibaba.QwenWork.CN.Platform.Effective20261207Hb8472df3.Agreement
import Lean4Terms.Corporations.Alibaba.DingTalk.CN.Models.Observed20261220H4a2a0a49.Agreement

namespace Lean4Terms.Analysis.Alibaba.QwenWorkCosts
open Lean4Terms.Agreements
open Lean4Terms.Corporations.Alibaba.QwenWork.CN.Services.Effective20261116H3f27ede4
  (paragraph_3776 paragraph_5745 paragraph_5912 paragraph_13972 paragraph_7975
   paragraph_5606 paragraph_13060 paragraph_10451 paragraph_13203 paragraph_7066
   paragraph_11874 paragraph_11966)
open Lean4Terms.Corporations.Alibaba.DingTalk.CN.AI.Effective20251229Hf9cc37da
  (paragraph_2023 paragraph_1773 paragraph_3685 paragraph_4181 paragraph_4480)
open Lean4Terms.Corporations.Alibaba.QwenWork.CN.Platform.Effective20261207Hb8472df3
  (paragraph_11737 paragraph_12043 paragraph_10664 paragraph_10474)
open Lean4Terms.Corporations.Alibaba.DingTalk.CN.Models.Observed20261220H4a2a0a49
  (paragraph_4243 paragraph_7078)

set_option maxHeartbeats 14000000
set_option maxRecDepth 16000

theorem refund (actualWriting defect : Truth) :
    let work : Evidence := fun
      | .«平台明确书面另诺» => actualWriting
      | .«订单另约» | .«法律另定» | .«因用户原因» => .no
      | .«输出含承诺赔偿保证和解道歉退款等» | .«调用执行任务效果不如预期» |
        .«自动任务或循环调用致损» | .«平台主动终止收费服务» => .yes
      | _ => .unknown
    let ding : Evidence := fun
      | .«重大瑕疵致完全无法用» => defect
      | .«其他平台重大违约» | .«本协议另约» | .«法律要求退款» => .no
      | _ => .unknown
    paragraph_3776.scope .user .ban .«据模型内容主张权利或要求平台履约» work = .yes ∧
    paragraph_5745.scope .parties .effect .«已付不退且已用资源积分不补发折现» work =
      invert actualWriting ∧
    paragraph_5745.scope .user .duty .«支付已发生费用» work = .yes ∧
    paragraph_5912.scope .user .duty .«自设预算限额监控» work = .yes ∧
    paragraph_5912.scope .provider .disclaimer .«超额费用资源耗尽中断或经济损失» work = .yes ∧
    paragraph_13972.scope .provider .duty .«依法律订单或届时公示规则处理未履行部分» work = .yes ∧
    paragraph_2023.scope .user .ban .«要求退款» ding = invert defect ∧
    paragraph_1773.scope .user .ban .«因瑕疵更新迭代主张过错或赔偿» ding = .yes := by
  cases actualWriting <;> cases defect <;> decide +kernel

theorem seller (collects : Truth) :
    let outside : Evidence := fun
      | .«平台另行公示明确代收» => collects
      | .«依赖第三方收费» => .yes
      | .«强制法另定» | .«平台为销售方» => .no
      | _ => .unknown
    let future := observe [.«开通商业化功能», .«平台为销售方», .«用户上传能力收费», .«开发者»,
      .«调整服务产品»] []
    paragraph_11737.scope .parties .effect .«目前提交发布安装使用免费» outside = .yes ∧
    paragraph_11737.scope .external .possibility .«依赖服务独立收费» outside = .yes ∧
    paragraph_7975.scope .user .duty .«自查遵守第三方条款政策许可收费规范安全要求» outside = .yes ∧
    paragraph_11737.scope .provider .disclaimer .«第三方费用及纠纷» outside = invert collects ∧
    paragraph_12043.scope .provider .liability .«依法承担销售者责任» outside = .no ∧
    paragraph_12043.scope .provider .duty .«另行公示计费分成退款税票等并在用户开通前取得确认» future = .yes ∧
    paragraph_12043.scope .provider .liability .«依法承担销售者责任» future = .yes ∧
    paragraph_12043.scope .user .duty .«负质量保证售后等法定义务» future = .yes ∧
    paragraph_5606.scope .provider .duty .«提前经官网消息邮件等通知» future = .yes := by
  cases collects <;> decide +kernel

/-- Units are the same throughout. Earlier payments and fees to a
    separate supplier do not contribute to the assumed twelve-month base. -/
def covered (direct authorized proposal : Nat) : Truth :=
  let s := observe [.«法律允许», .«协议服务等相关损失»] []
  let route := paragraph_10664.scope .parties .priority .«赔偿总额依主协议责任上限» s
  let cap := paragraph_13060.scope .provider .effect .«累责不超事发前十二个月向平台或授权销售实付相关服务费用» s
  withinCap (both route cap) (some (direct + authorized)) (some proposal)

theorem ceiling (direct authorized proposal : Nat) :
    (covered direct authorized proposal = .yes ↔ proposal ≤ direct + authorized) ∧
    covered 0 0 1 = .no ∧ covered 2 3 5 = .yes ∧
    (let s := observe [.«法律允许», .«平台重大过失致损»]
      [.«平台故意致损», .«强制法另定», .«平台故意违约直接导致»]
     paragraph_10474.scope .provider .disclaimer .«侵权恶意代码缺陷输出错误损失» s = .no ∧
     paragraph_10451.scope .provider .disclaimer .«安全泄露损坏中断等损害» s = .yes ∧
     paragraph_13203.scope .provider .disclaimer .«已否预知均排除间接附带特殊惩罚示范后果损失含数据机会替代采购等»
       s = .yes) := by
  refine ⟨?_, by decide +kernel, by decide +kernel, by decide +kernel⟩
  change (if proposal ≤ direct + authorized then Truth.yes else .no) = .yes ↔ _
  split <;> simp_all

theorem marks :
    let trial := observe [.«试用模型服务», .«自己输入生成», .«法律允许范围»] []
    let plain := observe [.«生成内容», .«生成图片等内容», .«另行申请移除显式标识»,
      .«申请并取得无显式内容», .«平台或场景要求标识», .«所交知识含第三方个人信息»] []
    let work := observe [.«法律允许», .«特定场景需去显式标识», .«传播或使用»,
      .«另有约定»] []
    paragraph_4243.scope .user .effect .«享有生成内容所有权和相关权益» trial = .yes ∧
    paragraph_7078.scope .user .ban .«测试训练效果以外使用输出» trial = .yes ∧
    paragraph_3685.scope .provider .duty .«默认添加显式标识» plain = .no ∧
    paragraph_3685.scope .provider .duty .«元数据加隐式标识» plain = .yes ∧
    paragraph_4181.scope .user .duty .«自行标识确保最终用户知情» plain = .yes ∧
    paragraph_4480.scope .user .duty .«确认匿名或获相关人单独同意» plain = .yes ∧
    paragraph_7066.scope .user .ban .«删除篡改隐匿标识» work = .no ∧
    paragraph_7066.scope .user .duty .«另以显著方式标识提示» work = .yes ∧
    paragraph_11874.scope .provider .effect .«不主张自动取得用户可能享有的输出权利» work = .yes ∧
    paragraph_11966.scope .parties .possibility .«输出可能无法受知产保护» work = .yes := by
  decide +kernel

end Lean4Terms.Analysis.Alibaba.QwenWorkCosts
