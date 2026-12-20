import Lean4Terms.Corporations.Alibaba.Quark.CN.UserAgreement.Effective20261016H5943c755.Agreement
import Lean4Terms.Corporations.Alibaba.Quark.CN.Intelligence.Observed20261220H73f5112e.Agreement
import Lean4Terms.Corporations.Alibaba.Quark.CN.Algorithm.Observed20261220Hcad583d0.Agreement
import Lean4Terms.Corporations.Alibaba.Zaodian.CN.Services.Effective20250916H238c6fb3.Agreement
import Lean4Terms.Corporations.Alibaba.Quark.CN.AIPrivacy.Observed20261220Hc056bb3a.Agreement
import Lean4Terms.Corporations.Alibaba.Zaodian.CN.Use.Observed20261220H4b7998cd.Agreement
import Lean4Terms.Corporations.Alibaba.Quark.CN.Privacy.Effective20261204H4b1ae795.Agreement

namespace Lean4Terms.Analysis.Alibaba.QuarkAIUses
open Lean4Terms.Agreements
open Lean4Terms.Corporations.Alibaba.Quark.CN.UserAgreement.Effective20261016H5943c755
  (paragraph_7068 paragraph_2718 paragraph_7204 paragraph_7230 paragraph_7261
   paragraph_9181 paragraph_9420 paragraph_280)
open Lean4Terms.Corporations.Alibaba.Quark.CN.Intelligence.Observed20261220H73f5112e
  (paragraph_9242 paragraph_3923 paragraph_4036 paragraph_5392 paragraph_7815
   paragraph_1452 paragraph_3048 paragraph_11706 paragraph_856 paragraph_6831)
open Lean4Terms.Corporations.Alibaba.Quark.CN.Algorithm.Observed20261220Hcad583d0
  (paragraph_1790 paragraph_2593 paragraph_3049 paragraph_748 paragraph_3082)
open Lean4Terms.Corporations.Alibaba.Zaodian.CN.Services.Effective20250916H238c6fb3
  (paragraph_8656 paragraph_6488 paragraph_5772 paragraph_1518 paragraph_1622
   paragraph_6562 paragraph_610 paragraph_13759 paragraph_11276 paragraph_12789
   paragraph_13502)
open Lean4Terms.Corporations.Alibaba.Quark.CN.AIPrivacy.Observed20261220Hc056bb3a
  (paragraph_1776 paragraph_2766 paragraph_2871 paragraph_2663)
open Lean4Terms.Corporations.Alibaba.Zaodian.CN.Use.Observed20261220H4b7998cd
  (paragraph_10349)
open Lean4Terms.Corporations.Alibaba.Quark.CN.Privacy.Effective20261204H4b1ae795
  (paragraph_5672)

set_option maxHeartbeats 14000000
set_option maxRecDepth 16000

theorem rights :
    let s := observe [.«使用人工智能类服务», .«遵约守法», .«依法对输入或输出享有权利»,
      .«存在知识产权», .«法律允许», .«自己或亲友需要», .«教育学习交流», .«非商业»,
      .«他人输入生成演示文稿»] [.«双方另有约定», .«夸克及相关权利人书面同意», .«法律等另有规定»]
    paragraph_7068.scope .user .effect .«输入输出权益归用户或依法享权人» s = .yes ∧
    paragraph_9242.scope .provider .effect .«不主张输出所有权» s = .yes ∧
    paragraph_1790.scope .user .effect .«输入及生成内容知识产权归用户或依法享权人» s = .yes ∧
    paragraph_3923.scope .user .effect .«不享有其他用户输入所得输出权利» s = .yes ∧
    paragraph_4036.scope .user .permission .«使用生成演示文稿» s = .yes ∧
    paragraph_4036.scope .anyone .ban .«生成演示文稿用于销售广告营销等商业目的» s = .yes ∧
    paragraph_2718.scope .user .ban .«超出非商业个人研究学习使用夸克及AI生成内容» s = .yes ∧
    paragraph_7204.scope .user .ban .«商业使用夸克AI生成内容» s = .yes := by decide +kernel

theorem commercial :
    let s := observe [.«取得造点同意», .«取得生图服务同意», .«其他条款明确允许该用途»,
      .«法律允许», .«存在相应权益», .«为使用本服务»]
      [.«夸克及相关权利人书面同意», .«双方另有约定», .«事先书面授权许可»]
    paragraph_8656.scope .user .effect .«输出知识产权及其他财产权益归用户» s = .yes ∧
    paragraph_5392.scope .user .ban .«生图结果用于商业» s = .no ∧
    paragraph_6488.scope .user .ban .«生图结果用于商业» s = .no ∧
    paragraph_5772.scope .user .ban .«将输出作为专业意见商业用途或其他目的» s .directReference = .yes ∧
    paragraph_5772.scope .user .ban .«将输出作为专业意见商业用途或其他目的» s .limitedUse = .no ∧
    paragraph_7204.scope .user .ban .«商业使用夸克AI生成内容» s = .yes ∧
    paragraph_2718.scope .user .ban .«超出非商业个人研究学习使用夸克及AI生成内容» s = .yes ∧
    paragraph_1518.scope .user .permission .«以客户端官网或夸克模块个人可撤销不可转让非独占非商业使用»
      s = .yes ∧
    paragraph_1622.scope .user .ban .«商业复制散发销售预装捆绑等» s = .yes := by decide +kernel

theorem permission :
    let s := observe [.«夸克事先书面许可», .«使用夸克智能», .«本协议有约定»]
      [.«夸克及相关权利人书面同意», .«造点及相关权利方同意», .«法律允许»]
    paragraph_2593.scope .user .ban .«开发服务与公司或关联方可能竞争的应用产品服务模型» s = .no ∧
    paragraph_3049.scope .user .ban .«用夸克AI生成内容训练优化模型» s = .no ∧
    paragraph_7230.scope .user .ban .«利用夸克及AI产品开发竞品» s = .yes ∧
    paragraph_7261.scope .user .ban .«用夸克AI生成内容训练优化模型» s = .yes ∧
    paragraph_7815.scope .user .ban .«开发服务与公司或关联方可能竞争的应用产品服务模型» s = .yes ∧
    paragraph_1452.preference .«本协议优先» s ⟨1452, "算法与模型备案公示@AKAI", "AKAI", .yes⟩ = .yes ∧
    paragraph_6562.scope .user .ban .«用生成内容优化训练模型» s = .yes := by decide +kernel

theorem reference :
    let s := observe [.«授权», .«使用健康助手», .«提交健康问题», .«通过输入安全筛选»,
      .«需要健康医疗行为», .«夸克故意或重大过失致损», .«用户工具操作致自身损害»] []
    paragraph_1776.scope .provider .effect .«收集输入文本生成诊断建议回答» s = .yes ∧
    paragraph_748.scope .provider .effect .«返回模型问答结果» s = .yes ∧
    paragraph_3048.scope .user .ban .«作为诊断治疗结论» s = .yes ∧
    paragraph_3048.scope .user .duty .«咨询专业人士并在指导下决策» s = .yes ∧
    paragraph_11706.scope .provider .effect .«结果仅参考非诊疗解释或建议» s = .yes ∧
    paragraph_9181.scope .user .liability .«因生成使用下载传播取得内容所致损害» s = .no ∧
    paragraph_9420.scope .provider .disclaimer .«相关法律责任» s = .yes := by decide +kernel

theorem notice :
    let s := observe [.«实质影响用户权义的变更», .«协议更新», .«须知更新»,
      .«变更生效前», .«停止使用»] [.«明示不接受变更»]
    paragraph_856.scope .provider .duty .«至少提前七日公告或其他合理通知» s = .yes ∧
    paragraph_280.scope .provider .duty .«至少提前七日公告或其他合理通知» s = .yes ∧
    paragraph_610.scope .provider .effort .«至少提前七日公告或其他合理通知» s = .yes ∧
    paragraph_13759.scope .provider .duty .«客户端发布更新并生效前以公告等适当提醒» s = .yes ∧
    paragraph_10349.scope .provider .duty .«在造点内发布更新并在更新后公告等适当提醒» s = .yes ∧
    paragraph_11276.scope .user .power .«终止本协议» s = .no := by decide +kernel

def limit (rule : Clause) (s : Evidence) (paid award : Option Nat)
    (reading : Reading := .zeroCap) : Truth :=
  let state : Evidence := fun f ↦
    if f == .«实付为正» then match paid with
      | none => .unknown
      | some 0 => .no
      | some (_ + 1) => .yes
    else s f
  withinCap (rule.scope .provider .effect .«全部责任不超过使用期间实付费用如有» state reading)
    paid award

theorem amounts :
    let s := observe [] [.«法规明确另定»]
    let excepted := observe [.«法规明确另定»] []
    paragraph_12789.scope .provider .disclaimer .«含使用服务或依赖输出所致直接间接等各项损害责任»
      s = .yes ∧
    limit paragraph_13502 s (some 0) (some 1) = .no ∧
    limit paragraph_13502 s (some 0) (some 1) .payingOnly = .unknown ∧
    limit paragraph_3082 s (some 0) (some 1) .payingOnly = .unknown ∧
    limit paragraph_3082 s (some 100) (some 101) .payingOnly = .no ∧
    limit paragraph_3082 s (some 100) (some 101) = .no ∧
    limit paragraph_13502 s (some 100) (some 100) = .yes ∧
    limit paragraph_3082 s none (some 1) = .unknown ∧
    limit paragraph_3082 excepted (some 100) (some 101) = .unknown ∧
    limit paragraph_13502 excepted (some 0) (some 1) = .unknown := by decide +kernel

theorem resume :
    let s := observe [.«自选简历润色», .«委托技术商处理数据», .«委托处理», .«受托处理»]
      [.«用户同意», .«主动下载后分享或发送第三方», .«法规另有规定», .«用于非委托目的»]
    paragraph_2766.scope .provider .possibility .«由受托技术商提供部分简历润色功能» s = .yes ∧
    paragraph_2871.scope .provider .duty .«监督处理确保安全和无未授权他用» s = .yes ∧
    paragraph_2663.scope .provider .ban .«向任何个人用户展示简历信息» s = .yes ∧
    paragraph_2663.scope .provider .ban .«用于无关简历创建的其他用途» s = .yes ∧
    paragraph_6831.scope .provider .ban .«向第三方提供个人隐私信息» s = .yes ∧
    paragraph_5672.scope .external .ban .«接触超出履职所需信息» s = .yes ∧
    paragraph_5672.scope .external .duty .«另获用户同意» s = .no := by decide +kernel

end Lean4Terms.Analysis.Alibaba.QuarkAIUses
