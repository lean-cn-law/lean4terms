import Lean4Terms.Corporations.Alibaba.Quark.CN.Closure.Effective20250926Hf6301d5a.Agreement
import Lean4Terms.Corporations.Alibaba.Quark.CN.LinkedClosure.Observed20261220H7861d406.Agreement
import Lean4Terms.Corporations.Alibaba.Quark.CN.ServiceProvider.Effective20230606Hafd089e1.Agreement

namespace Lean4Terms.Analysis.Alibaba.QuarkLocks
open Lean4Terms.Agreements
open Lean4Terms.Corporations.Alibaba.Quark.CN.Closure.Effective20250926Hf6301d5a
  (paragraph_2355 paragraph_2544 paragraph_2771 paragraph_1140 paragraph_1919
   paragraph_2017 paragraph_885 paragraph_1498 paragraph_1600 paragraph_2700)
open Lean4Terms.Corporations.Alibaba.Quark.CN.LinkedClosure.Observed20261220H7861d406
  (paragraph_2384 paragraph_2617 paragraph_2835 paragraph_2248 paragraph_880
   paragraph_1652 paragraph_2317 paragraph_1164 paragraph_1333 paragraph_2769)
open Lean4Terms.Corporations.Alibaba.Quark.CN.ServiceProvider.Effective20230606Hafd089e1
  (paragraph_31)

set_option maxHeartbeats 14000000
set_option maxRecDepth 16000

/-- Day one is the first natural day counted by the relevant process.
    The counter is an input, not a resolution of the initial calendar cut.
    The application is live up to the decision, with no previous request
    to restore and no hold. A fresh login is completed only in the still open window. -/
def live (inside : Truth) : Evidence
  | .«注销申请仍有效» => .yes
  | .«收到恢复请求» | .«暂不提供注销服务» | .«法规政策另定» => .no
  | .«锁定期内» | .«重新登录使用» => inside
  | .«已过锁定期» => invert inside
  | _ => .unknown

def mismatch (short long : Truth) :=
  both (paragraph_2355.scope .provider .effect .«永久注销» (live short))
    (paragraph_2384.scope .user .effect .«视为撤回注销申请» (live long))

def onDay (d : Nat) :=
  mismatch (if d ≤ 7 then .yes else .no) (if d ≤ 14 then .yes else .no)

theorem interval (d : Nat) :
    onDay d = .yes ↔ 7 < d ∧ d ≤ 14 := by
  unfold onDay
  split <;> split
  · exact iff_of_false (by decide +kernel) (by omega)
  · omega
  · exact iff_of_true (by decide +kernel) (by omega)
  · exact iff_of_false (by decide +kernel) (by omega)

theorem results :
    let held := observe [.«申请注销期间», .«需要核实相关事项», .«暂不提供注销服务»,
      .«已过锁定期», .«注销申请仍有效»]
      [.«收到恢复请求», .«遭投诉», .«机关调查», .«诉讼或仲裁中», .«有其他合理理由»]
    onDay 7 = .no ∧ onDay 8 = .yes ∧ onDay 14 = .yes ∧ onDay 15 = .no ∧
    paragraph_2355.scope .provider .ban .«删除账号信息» (live .yes) = .unknown ∧
    paragraph_2355.scope .provider .ban .«匿名处理账号信息» (live .yes) = .yes ∧
    paragraph_2384.scope .provider .ban .«删除账号信息» (live .yes) = .yes ∧
    paragraph_2544.scope .provider .power .«冻结并暂停注销» held .verificationOrOther = .yes ∧
    paragraph_2617.scope .provider .power .«冻结并暂停注销» held .verificationAndOther = .no ∧
    paragraph_2355.scope .provider .effect .«永久注销» held = .no ∧
    paragraph_2384.scope .provider .effect .«永久注销» held = .no := by decide +kernel

theorem precedence :
    let conflicts := observe [.«与主协议不一致», .«变更日或之后»] []
    paragraph_2771.preference .«注销冲突» conflicts ⟨2771, "本注销协议", "AKZ", .yes⟩ = .yes ∧
    paragraph_2835.preference .«注销冲突» conflicts ⟨2835, "本注销协议", "AKX", .yes⟩ = .yes ∧
    paragraph_2771.preference .«注销冲突» conflicts ⟨2771, "本注销协议", "AKZ", .unknown⟩ = .unknown ∧
    paragraph_2835.preference .«注销冲突» conflicts ⟨2835, "本注销协议", "AKX", .unknown⟩ = .unknown ∧
    paragraph_2544.scope .provider .priority .«注销流程操作» conflicts = .yes ∧
    paragraph_2617.scope .provider .priority .«注销流程操作» conflicts = .yes ∧
    paragraph_31.scope .provider .effect .«广州市动悦承接广州市动景运营» conflicts = .yes := by
  decide +kernel

/-- A subscription remains current after cancellation of renewal.
    The account holder has also applied to exit. The text does not
    settle whether a waived balance survives withdrawal of an application. -/
def benefit (done : Truth) : Evidence
  | .«申请注销» | .«取消续费成功» | .«财产权益未处理» => .yes
  | .«注销完成» => done
  | _ => .unknown

def clearance (done : Truth) (view : Reading) :=
  let s := benefit done
  both (paragraph_2248.scope .user .effect .«不影响当期生效权益» s)
    (both (paragraph_1140.scope .provider .power .«清除全部财产性权益» s view)
      (paragraph_880.scope .provider .power .«清除全部财产性权益» s view))

theorem waiver (done : Truth) :
    clearance done .applicationWaiver = .yes ∧
    clearance done .completedWaiver = done := by
  cases done <;> decide +kernel

theorem balance :
    let s := observe [.«申请注销», .«财产权益未处理», .«选择终止前已委托网盘自动扣款»,
      .«重新登录使用», .«锁定期内»] [.«已据此扣费», .«注销完成»]
    paragraph_1919.scope .user .effect .«视为自愿放弃财产权» s = .yes ∧
    paragraph_1652.scope .user .effect .«视为自愿放弃财产权» s = .yes ∧
    paragraph_2017.scope .user .duty .«确认无未完成订单含待付及已服务未付» s = .yes ∧
    paragraph_2317.scope .provider .effect .«既有指令仍有效» s = .yes ∧
    paragraph_2317.scope .provider .effect .«不退基于既有指令扣取费用» s = .no ∧
    paragraph_2355.scope .user .effect .«视为撤回注销申请» s = .yes ∧
    clearance .no .applicationWaiver = .yes ∧ clearance .no .completedWaiver = .no := by
  decide +kernel

theorem after :
    let s := observe [.«注销完成», .«重新注册»] [.«法规另定»]
    let log := observe [.«注销完成», .«法规另定»] []
    paragraph_885.scope .provider .duty .«删除或匿名处理账号信息» s = .yes ∧
    paragraph_885.scope .provider .duty .«删除或匿名处理账号信息» log = .no ∧
    paragraph_1498.scope .user .effect .«重新注册为新号» s = .yes ∧
    paragraph_1164.scope .provider .duty .«保留使用日志不少于六个月» log = .yes ∧
    paragraph_1333.scope .parties .effect .«相关协议文件终止但不影响原有责任减免» s = .yes ∧
    paragraph_1600.scope .parties .effect .«相关协议文件终止但不影响先前行为责任承担» s = .yes ∧
    paragraph_2769.scope .user .effect .«不当然减免应负责任» s = .yes ∧
    paragraph_2700.scope .user .effect .«不当然减免应负责任» s = .yes := by decide +kernel

end Lean4Terms.Analysis.Alibaba.QuarkLocks
