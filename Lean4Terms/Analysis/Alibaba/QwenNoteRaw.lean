import Lean4Terms.Corporations.Alibaba.QwenNote.CN.Services.Observed20261220Hbf5a74f4.Agreement
import Lean4Terms.Corporations.Alibaba.QwenNote.CN.Privacy.Effective20260817H815c43ff.Agreement
import Lean4Terms.Corporations.Alibaba.QwenNote.CN.Minutes.Effective20260911Heeee21cb.Agreement
import Lean4Terms.Corporations.Alibaba.QwenNote.CN.Flagship.Observed20261220Hbfd66b26.Agreement
import Lean4Terms.Corporations.Alibaba.QwenNote.CN.AfterSales.Observed20261220Hb341cf86.Agreement

namespace Lean4Terms.Analysis.Alibaba.QwenNoteRaw
open Lean4Terms.Agreements
open Lean4Terms.Corporations.Alibaba.QwenNote.CN.Services.Observed20261220Hbf5a74f4
  (paragraph_2187 paragraph_1373 paragraph_4213 paragraph_6480 paragraph_1352
   paragraph_2040)
open Lean4Terms.Corporations.Alibaba.QwenNote.CN.Privacy.Effective20260817H815c43ff
  (paragraph_1758 paragraph_6072 paragraph_2583)
open Lean4Terms.Corporations.Alibaba.QwenNote.CN.Minutes.Effective20260911Heeee21cb
  (paragraph_2983)
open Lean4Terms.Corporations.Alibaba.QwenNote.CN.Flagship.Observed20261220Hbfd66b26
  (paragraph_3336 paragraph_3064)
open Lean4Terms.Corporations.Alibaba.QwenNote.CN.AfterSales.Observed20261220Hb341cf86
  (paragraph_2785 paragraph_2394)

set_option maxHeartbeats 14000000
set_option maxRecDepth 16000

theorem stages (chosen shown : Truth) :
    let s : Evidence := fun
      | .«转写完成» | .«QwenNote品牌硬件录入» | .«境内销售的QwenNoteA2» |
        .«QwenNote渠道» | .«智能总结完成» => .yes
      | .«主动选择无痕模式» => chosen
      | .«已向用户展示» => shown
      | _ => .unknown
    paragraph_2187.scope .provider .duty .«物理删除原始录音» s .modeOnly = chosen ∧
    paragraph_2187.scope .provider .duty .«物理删除原始录音» s .brandAlways = .yes ∧
    paragraph_1758.scope .provider .duty .«物理删除原始录音» s = .yes ∧
    paragraph_2983.scope .provider .duty .«自动删除录音与转写文件不再长期保留» s =
      both chosen shown ∧
    paragraph_3336.scope .provider .duty .«自动删除录音与转写文件不再长期保留» s =
      both chosen shown ∧
    paragraph_2785.scope .provider .effect
      .«音频不落盘且实时流式处理生成文字纪要随即删除设备云端均不保留» s = .yes := by
  cases chosen <;> cases shown <;> decide +kernel

/-- Integer event positions. "After" fixes a lower bound for the pair,
    "immediately" is modeled by the transcription event. The contradiction
    requires a single deletion of the SAME object under both timings. -/
def oneFile (transcribed shown deleted : Nat) : Prop :=
  let s := observe [.«QwenNote渠道», .«主动选择无痕模式», .«转写完成»,
    .«智能总结完成», .«已向用户展示»] []
  (paragraph_1758.scope .provider .duty .«物理删除原始录音» s = .yes →
    deleted = transcribed) ∧
  (paragraph_2983.scope .provider .duty .«自动删除录音与转写文件不再长期保留» s = .yes →
    shown ≤ deleted)

theorem sameObject (t display : Nat) (order : t ≤ display) :
    ((∃ d, oneFile t display d) ↔ t = display) ∧
    oneFile 4 4 4 ∧ ¬ oneFile 4 6 4 ∧
    (∃ raw text : Nat, raw = t ∧ display ≤ text ∧ raw ≤ text) ∧
    paragraph_1373.scope .user .permission .«存编查阅分享删除转写及纪要并加笔记»
      (observe [] []) = .yes := by
  refine ⟨⟨?_, ?_⟩, ⟨fun _ => rfl, fun _ => (Nat.le_refl _)⟩, ?_,
    ⟨t, display, rfl, (Nat.le_refl _), order⟩, by decide +kernel⟩
  · rintro ⟨d, h⟩
    have h₁ : d = t := h.1 rfl
    have h₂ : display ≤ d := h.2 rfl
    omega
  · rintro rfl
    exact ⟨t, fun _ => rfl, fun _ => (Nat.le_refl _)⟩
  · intro h
    have : 6 ≤ 4 := h.2 rfl
    omega

/-- A deletion at position t precludes later original-file access from
    this service. A separate lawful copy or professional advice can break
    the implication. The proposed check occurs before deletion and does
    not silently add a retention period. -/
def route (review deletion : Nat) (copy advice : Bool) : Prop :=
  review < deletion ∨ copy = true ∨ advice = true

theorem verification (display deletion : Nat) (copy advice : Bool) :
    let s := observe [.«重要信息»] []
    paragraph_4213.scope .user .duty .«核实原始录音或寻求专业意见» s = .yes ∧
    paragraph_6480.scope .user .duty .«在服务外合理安全备份所生或存储数据» s = .yes ∧
    paragraph_3064.scope .user .advice .«结合原始录音核实并不单靠AI决定» s = .yes ∧
    paragraph_1758.scope .provider .effect .«不提供原始录音存储回放下载» s = .yes ∧
    paragraph_2394.scope .user .advice .«申请售后前备份个人数据» s = .yes ∧
    ((∃ review, display ≤ review ∧ route review deletion copy advice) ↔
      display < deletion ∨ copy = true ∨ advice = true) ∧
    ¬ route 6 4 false false ∧ route 3 4 false false ∧ route 6 4 false true := by
  refine ⟨rfl, rfl, rfl, rfl, rfl, ⟨?_, fun h => ⟨display, (Nat.le_refl _), h⟩⟩, ?_, ?_, ?_⟩
  · rintro ⟨r, h, before | copied | advised⟩
    · exact Or.inl (Nat.lt_of_le_of_lt h before)
    · exact Or.inr (Or.inl copied)
    · exact Or.inr (Or.inr advised)
  · simp [route]
  · simp [route]
  · simp [route]

theorem processing :
    let s := observe [.«使用本服务», .«使用原始录音», .«按用户要求处理录音»,
      .«使用生成式智能服务», .«接受钉钉委托处理»] []
    paragraph_1758.scope .provider .effect .«取已绑设备原始录音并仅本地蓝牙或局域网传至应用含元数据» s =
      .yes ∧
    paragraph_1758.scope .provider .effect .«按要求用原始录音转写分享纪要问答» s .rawUseBroad =
      .yes ∧
    paragraph_1758.scope .provider .effect .«按要求用衍生文件分享问答并以录音转写纪要» s .derivedOnly =
      .yes ∧
    paragraph_1758.scope .provider .duty .«原始录音仅供转写及生成纪要» s = .yes ∧
    paragraph_1352.scope .provider .effect .«基于转写提供AI问答» s = .yes ∧
    paragraph_6072.scope .provider .effect .«传录音转写纪要指令至通义云启杭州用通义千问处理» s = .yes ∧
    paragraph_2040.scope .parties .effect .«所述存储同步按同一控制者内部处理不属协议下对外转让提供» s =
      .yes ∧
    paragraph_2583.scope .parties .effect .«所述互通为同一处理者内部处理不属第三方共享» s = .yes := by
  decide +kernel

end Lean4Terms.Analysis.Alibaba.QwenNoteRaw
