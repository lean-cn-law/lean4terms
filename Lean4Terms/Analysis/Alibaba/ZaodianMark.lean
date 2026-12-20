import Lean4Terms.Corporations.Alibaba.Quark.CN.Intelligence.Observed20261220H73f5112e.Agreement
import Lean4Terms.Corporations.Alibaba.Zaodian.CN.Services.Effective20250916H238c6fb3.Agreement
import Lean4Terms.Corporations.Alibaba.Zaodian.CN.Use.Observed20261220H4b7998cd.Agreement
import Lean4Terms.Corporations.Alibaba.Quark.CN.UserAgreement.Effective20261016H5943c755.Agreement

namespace Lean4Terms.Analysis.Alibaba.ZaodianMark
open Lean4Terms.Agreements
open Lean4Terms.Corporations.Alibaba.Quark.CN.Intelligence.Observed20261220H73f5112e
  (paragraph_9906 paragraph_9855 paragraph_1452 paragraph_10322 paragraph_10783
   paragraph_10416 paragraph_10228 paragraph_10487 paragraph_10867 paragraph_1850
   paragraph_8713 paragraph_8115)
open Lean4Terms.Corporations.Alibaba.Zaodian.CN.Services.Effective20250916H238c6fb3
  (paragraph_7199 paragraph_1518 paragraph_7155 paragraph_7592 paragraph_8067
   paragraph_7690 paragraph_7500 paragraph_7761 paragraph_8155)
open Lean4Terms.Corporations.Alibaba.Zaodian.CN.Use.Observed20261220H4b7998cd
  (paragraph_1087)
open Lean4Terms.Corporations.Alibaba.Quark.CN.UserAgreement.Effective20261016H5943c755
  (paragraph_6505 paragraph_6564)

set_option maxHeartbeats 14000000
set_option maxRecDepth 16000

def defaultImage :=
  observe [.«图片或视频», .«适用默认显式标识», .«默认设置», .«本协议有约定»]
    [.«另行申请移除显式标识»]

def placement (top bottom : Bool) (shortSide height : Nat) : Prop :=
  (paragraph_9906.scope .provider .duty .«左下角加清晰AI生成水印且字高不低于最短边百分之五»
    defaultImage = .yes → bottom = true ∧ shortSide ≤ 20 * height) ∧
  (paragraph_7199.scope .provider .duty .«左上角加清晰AI生成水印且字高不低于最短边百分之五»
    defaultImage = .yes → top = true ∧ shortSide ≤ 20 * height)

/-- Both documents apply to one image, both marks are legible and use the
    same height. Neither provision says this has to be a single watermark. -/
theorem placements (top bottom : Bool) (side height : Nat) :
    placement top bottom side height ↔
    top = true ∧ bottom = true ∧ side ≤ 20 * height := by
  have a : paragraph_9906.scope .provider .duty .«左下角加清晰AI生成水印且字高不低于最短边百分之五»
      defaultImage = .yes := by decide +kernel
  have b : paragraph_7199.scope .provider .duty .«左上角加清晰AI生成水印且字高不低于最短边百分之五»
      defaultImage = .yes := by decide +kernel
  exact ⟨fun h => ⟨(h.2 b).1, h.1 a⟩, fun h =>
    ⟨fun _ => h.2, fun _ => ⟨h.1, h.2.2⟩⟩⟩

theorem oneOnly (top bottom : Bool) (side height : Nat) (onlyOne : top ≠ bottom) :
    ¬placement top bottom side height := by
  intro ok
  obtain ⟨a, b, _⟩ := (placements top bottom side height).mp ok
  exact onlyOne (a.trans b.symm)

theorem routes :
    let s := defaultImage
    paragraph_1518.scope .user .permission .«以客户端官网或夸克模块个人可撤销不可转让非独占非商业使用»
      (observe [.«为使用本服务»] []) = .yes ∧
    paragraph_9855.scope .provider .duty .«为所有生成内容添加显隐标识» s = .yes ∧
    paragraph_7155.scope .provider .duty .«为所有生成内容添加显隐标识» s = .yes ∧
    paragraph_1452.preference .«本协议优先» s ⟨1452, "造点用户协议@AZD", "AZD", .yes⟩ = .yes ∧
    paragraph_1452.preference .«本协议优先» s ⟨1452, "造点用户协议@AZD", "AZD", .unknown⟩ = .unknown ∧
    placement true true 1080 54 ∧ ¬placement true true 1080 53 ∧
    ¬placement true false 1080 54 := by
  simp only [placements]
  decide +kernel

theorem asked :
    let s := observe [.«特定合法应用场景», .«同意特殊约定», .«服务默认标识»,
      .«造点默认标识», .«申请无显式标识内容»] [.«取得无显式标识内容»]
    paragraph_10322.scope .user .permission .«申请无显式标识内容» s = .yes ∧
    paragraph_7592.scope .user .permission .«申请无显式标识内容» s = .yes ∧
    paragraph_10783.scope .provider .duty .«依法记录申请人信息与相关操作日志并至少保存六个月» s = .yes ∧
    paragraph_8067.scope .provider .duty .«依法记录申请人信息与相关操作日志并至少保存六个月» s = .yes ∧
    paragraph_10416.scope .user .effect .«成为后续使用传播责任主体» s = .no ∧
    paragraph_7690.scope .user .effect .«成为后续使用传播责任主体» s = .no ∧
    paragraph_10228.scope .user .ban .«移除遮挡篡改隐藏或试图规避默认显隐标识» s = .yes ∧
    paragraph_7500.scope .user .ban .«移除遮挡篡改隐藏或试图规避默认显隐标识» s = .yes := by
  decide +kernel

theorem repost :
    let s := observe [.«申请无显式标识内容», .«取得无显式标识内容», .«非真实图文视频»,
      .«夸克智能展示生成或输出», .«享会员去水印显式标识权益», .«需依前列事由去显式标识»]
      [.«法规要求标识», .«行业规范要求标识», .«平台场景要求标识»]
    paragraph_10487.scope .user .duty .«自行按要求加标识使最终用户知晓AI生成» s = .no ∧
    paragraph_7761.scope .user .duty .«自行按要求加标识使最终用户知晓AI生成» s = .no ∧
    paragraph_8155.scope .provider .effect .«文件元数据仍含溯源隐式标识» s = .yes ∧
    paragraph_10867.scope .provider .effect .«文件元数据仍含溯源隐式标识» s = .yes ∧
    paragraph_1850.scope .user .duty .«同时显著标识或披露AI生成并附本规范风险提示和连接»
      s .common .publish = .yes ∧
    paragraph_1087.scope .user .duty .«主动显著标识» s .common .publish = .yes ∧
    paragraph_6505.scope .user .effect .«属另行显著标识情形» s = .yes ∧
    paragraph_6564.scope .user .duty .«使用时以其他显著方式标识或提示AI生成合成» s = .yes := by
  decide +kernel

theorem unchanged :
    let s := observe [.«平台书面同意或允许», .«夸克同意», .«造点默认标识»] [.«有合法正当依据»]
    paragraph_1087.scope .user .ban .«涂抹遮挡删除平台显著标识» s = .no ∧
    paragraph_8713.scope .user .ban .«擅自去除篡改生成标识» s = .yes ∧
    paragraph_8115.scope .user .ban .«删除或误导性修改服务所加标识» s = .yes ∧
    paragraph_7500.scope .user .ban .«移除遮挡篡改隐藏或试图规避默认显隐标识» s = .yes := by
  decide +kernel

end Lean4Terms.Analysis.Alibaba.ZaodianMark
