import Lean4Terms.Corporations.Alibaba.AlibabaCloud.US.ProductTerms.Updated20261216Hde6bfc30.Agreement
import Lean4Terms.Corporations.Alibaba.AlibabaCloud.CN.ProductServices.Effective20261203He3ba8c85.Agreement
import Lean4Terms.Corporations.Alibaba.AlibabaCloud.US.Membership.Updated20260910Hce079a7c.Agreement

namespace Lean4Terms.Analysis.Alibaba.CloudExpiry
open Lean4Terms.Agreements
open Lean4Terms.Corporations.Alibaba.AlibabaCloud.US.ProductTerms.Updated20261216Hde6bfc30
  (paragraph_54082 paragraph_145814 paragraph_146528 paragraph_117312 paragraph_90400
   paragraph_118191 paragraph_26848 paragraph_59400)
open Lean4Terms.Corporations.Alibaba.AlibabaCloud.CN.ProductServices.Effective20261203He3ba8c85
  (paragraph_20441 paragraph_69226 paragraph_69518)
open Lean4Terms.Corporations.Alibaba.AlibabaCloud.US.Membership.Updated20260910Hce079a7c
  (paragraph_27595 paragraph_16076 paragraph_28454)

set_option maxHeartbeats 14000000
set_option maxRecDepth 16000

/-- Each value is a number of complete hours from the first missed
    payment. The obligation remains unpaid in both independent examples. -/
def cuts (first seventh fifteenth : Truth) : Evidence := fun
  | .«已购并开通公共DNS» | .«公共DNS欠费» | .«云解析PrivateZone» | .«后付按量» => .yes
  | .«授权经销分销客户或终端用户» | .«充值足够清欠» => .no
  | .«首欠满二十四小时» | .«欠费满二十四小时» => first
  | .«首欠满七日» => seventh
  | .«欠费满三百六十小时» => fifteenth
  | _ => .unknown

def clocked (h : Nat) : Evidence :=
  cuts (if 24 ≤ h then .yes else .no)
    (if 168 ≤ h then .yes else .no) (if 360 ≤ h then .yes else .no)

def publicClear (h : Nat) :=
  paragraph_54082.scope .provider .effect .«清空公共DNS全部业务数据» (clocked h)
def privateClear (h : Nat) :=
  paragraph_20441.scope .provider .effect .«终止并清空配置» (clocked h)

theorem dns (h : Nat) :
    paragraph_54082.scope .provider .effect .«暂停服务» (clocked h) =
      paragraph_20441.scope .provider .effect .«暂停并保留配置» (clocked h) ∧
    (privateClear h = .yes ∧ publicClear h = .no ↔ 168 ≤ h ∧ h < 360) ∧
    privateClear 167 = .no ∧ privateClear 168 = .yes ∧ publicClear 359 = .no ∧
    publicClear 360 = .yes ∧ 360 - 24 = (14 : Nat) * 24 := by
  refine ⟨?_, ?_, rfl, rfl, rfl, rfl, rfl⟩
  · by_cases e : 24 ≤ h <;> simp only [clocked, e, ↓reduceIte] <;> rfl
  · by_cases a : 168 ≤ h
    · by_cases b : 360 ≤ h
      · have hb : publicClear h = .yes := by simp only [publicClear, clocked, b, ↓reduceIte]; rfl
        exact ⟨fun ⟨_, n⟩ => by rw [hb] at n; contradiction, fun ⟨_, lt⟩ => (Nat.not_lt_of_ge b lt).elim⟩
      · have hp : privateClear h = .yes := by simp only [privateClear, clocked, a, ↓reduceIte]; rfl
        have hn : publicClear h = .no := by simp only [publicClear, clocked, b, ↓reduceIte]; rfl
        exact ⟨fun _ => ⟨a, Nat.lt_of_not_ge b⟩, fun _ => ⟨hp, hn⟩⟩
    · have hp : privateClear h = .no := by simp only [privateClear, clocked, a, ↓reduceIte]; rfl
      exact ⟨fun ⟨y, _⟩ => by rw [hp] at y; contradiction, fun ⟨ge, _⟩ => (a ge).elim⟩

/-- Reuse the same close date only in a scenario establishing it.
    The second input counts elapsed days from that date, not from expiry. -/
theorem mailbox (closed tenDays : Truth) :
    let s : Evidence := fun
      | .«阿里邮箱» | .«企业邮箱» | .«服务到期» => .yes
      | .«授权经销分销客户或终端用户» | .«续订» | .«及时续费» => .no
      | .«关闭后十日内未续» | .«关闭日起十日内未续» => both closed tenDays
      | _ => .unknown
    paragraph_145814.scope .user .duty .«定期备份数据» s = .yes ∧
    paragraph_69226.scope .user .duty .«保持密码复杂定期演练备份» s = .yes ∧
    paragraph_146528.scope .parties .effect .«到期终止服务» s = .yes ∧
    paragraph_146528.scope .provider .power .«不再征询即关闭账号» s = .yes ∧
    paragraph_69518.scope .provider .effect .«到期终止并关闭账号» s = .yes ∧
    paragraph_146528.scope .provider .power .«酌情删除账号全部数据» s = both closed tenDays ∧
    paragraph_69518.scope .provider .power .«删除账号全部数据» s = both closed tenDays ∧
    paragraph_146528.scope .provider .possibility .«删除可能不可逆» s = .unknown ∧
    paragraph_69518.scope .parties .effect .«删除不可恢复» s = .unknown := by
  cases closed <;> cases tenDays <;> decide +kernel

theorem instanceHold (suspended usable : Truth) :
    let s : Evidence := fun
      | .«VMware云服务» | .«到期未续» | .«区块链服务» | .«服务到期» => .yes
      | .«授权经销分销客户或终端用户» | .«续费» | .«仍有权使用该服务» => .no
      | .«已暂停访问» | .«发生服务使用权暂停» => suspended
      | .«仍可访问该服务» => usable
      | _ => .unknown
    paragraph_117312.scope .provider .power .«暂停实例访问» s = .yes ∧
    paragraph_117312.scope .provider .duty .«再保留实例数据七日» s .holdOnLapse = .yes ∧
    paragraph_117312.scope .provider .duty .«再保留实例数据七日» s .holdOnSuspension = suspended ∧
    paragraph_27595.scope .user .duty .«承担仍可访问或有权使用服务的费用» s = both suspended usable ∧
    paragraph_90400.scope .provider .power .«期满后立即终止» s = .yes ∧
    paragraph_90400.scope .provider .power .«释放全部实例» s = .unknown ∧
    paragraph_118191.scope .user .duty .«独自采取适当备份措施» s = .yes ∧
    paragraph_16076.scope .user .duty .«主动妥善安全保护及备份会员内容» s = .yes := by
  cases suspended <;> cases usable <;> decide +kernel

theorem messages (reached terminated : Truth) :
    let s : Evidence := fun
      | .«消息服务» | .«媒体处理MPS» => .yes
      | .«保留期届满» => reached
      | .«会员协议终止» => terminated
      | _ => .unknown
    paragraph_26848.scope .parties .effect .«消息最长十五日» s = .yes ∧
    paragraph_26848.scope .parties .effect .«通知最长一日» s = .yes ∧
    paragraph_26848.scope .provider .effect .«到保留期限自动移除» s = reached ∧
    paragraph_59400.scope .provider .effect .«不提供文件存储» s = .yes ∧
    paragraph_28454.scope .user .effect .«失去会员内容访问权» s = terminated ∧
    paragraph_16076.scope .user .duty .«主动妥善安全保护及备份会员内容» s = .yes := by
  cases reached <;> cases terminated <;> decide +kernel

end Lean4Terms.Analysis.Alibaba.CloudExpiry
