import Lean4Terms.Corporations.Alibaba.DingTalk.CN.BasicPrivacy.Effective20260918H4a7b6f4a.Agreement
import Lean4Terms.Corporations.Alibaba.QwenWork.CN.Privacy.Effective20261127H47bc2bbf.Agreement
import Lean4Terms.Corporations.Alibaba.QwenWork.CN.Services.Effective20261116H3f27ede4.Agreement

namespace Lean4Terms.Analysis.Alibaba.QwenWorkExit
open Lean4Terms.Agreements
open Lean4Terms.Corporations.Alibaba.DingTalk.CN.BasicPrivacy.Effective20260918H4a7b6f4a
  (paragraph_1325 paragraph_1493 paragraph_14543)
open Lean4Terms.Corporations.Alibaba.QwenWork.CN.Privacy.Effective20261127H47bc2bbf
  (paragraph_1193 paragraph_1267 paragraph_3300 paragraph_7549 paragraph_7681
   paragraph_7807 paragraph_8753 paragraph_7864 paragraph_6697 paragraph_4128)
open Lean4Terms.Corporations.Alibaba.QwenWork.CN.Services.Effective20261116H3f27ede4
  (paragraph_4746 paragraph_10730 paragraph_14338 paragraph_11471 paragraph_11237
   paragraph_11647 paragraph_14467)

set_option maxHeartbeats 14000000
set_option maxRecDepth 16000

theorem routes (registered : Truth) :
    let entry := observe [.«钉钉客户端入口访问千问办公», .«经钉钉账号使用办公»] []
    let notes : Evidence := fun
      | .«已注册钉钉» => registered
      | .«办理听记关联» | .«主动授权» => .yes
      | _ => .unknown
    paragraph_1325.scope .provider .effect .«基于钉钉账号开通千问办公账号» entry = .yes ∧
    paragraph_1493.scope .user .effect .«同意千问办公协议及政策» entry = .yes ∧
    paragraph_1193.scope .provider .effect .«用绑定手机号组织归属昵称头像创建完善办公账号» entry = .yes ∧
    paragraph_4746.scope .provider .duty .«关联前取得主动授权» notes = .yes ∧
    paragraph_4746.scope .provider .effect .«核验后关联» notes = registered ∧
    paragraph_4746.scope .provider .effect .«生成仅供该功能未激活账号且不自动成为钉钉客户端用户» notes =
      invert registered ∧
    paragraph_1267.scope .provider .effect .«生成仅供听记的未激活钉钉账号» notes =
      invert registered := by
  cases registered <;> decide +kernel

theorem disconnected :
    let live := observe [.«使用千问办公听记», .«听记已关联»] []
    let off := observe [.«已解除听记关联», .«已撤回同意»] [.«已注销千问办公», .«仅注销钉钉»]
    let work := observe [.«已注销千问办公»] [.«主动注销账号»]
    let ding := observe [.«仅注销钉钉», .«主动注销账号»] [.«已注销千问办公»]
    paragraph_10730.scope .provider .effect .«默认开启同步且不可单关» live = .yes ∧
    paragraph_3300.scope .provider .effect .«默认双向同步热词声纹标注和修改» live = .yes ∧
    paragraph_7549.scope .user .permission .«解除关联撤回听记授权» live = .yes ∧
    paragraph_7549.scope .provider .duty .«停止新数据同步» off = .yes ∧
    paragraph_7549.scope .parties .effect .«先前基于同意处理有效性不受影响» off = .yes ∧
    paragraph_7681.scope .provider .duty .«停服并依法删除或匿名化» off = .no ∧
    paragraph_7681.scope .parties .effect .«不导致钉钉注销» work = .yes ∧
    paragraph_7807.scope .parties .effect .«注销不可逆且全部数据无法恢复» work = .yes ∧
    paragraph_14543.scope .provider .duty .«停止服务并依法删除或匿名化个人信息» work = .no ∧
    paragraph_14543.scope .provider .duty .«停止服务并依法删除或匿名化个人信息» ding = .yes ∧
    paragraph_7681.scope .parties .effect .«听记等依赖功能不可用» ding = .yes ∧
    paragraph_7807.scope .parties .effect .«注销不可逆且全部数据无法恢复» ding = .no := by
  decide +kernel

/-- Workday offsets since receipt. Both steps are applicable and on time.
    The completion of an actual copy, not just the response, must precede
    irreversible closure. Day ties do not guarantee order. -/
def complete (verified answered copied : Nat) : Prop :=
  let s := observe [.«申请副本», .«已核实身份», .«收到请求»] [.«合理原因无法按期完成»]
  paragraph_8753.scope .provider .duty .«收到请求后十五工作日内响应» s = .yes ∧
    paragraph_7864.scope .provider .duty .«在核验后十五个工作日内提供副本» s = .yes ∧
    answered ≤ 15 ∧ verified ≤ copied ∧ copied ≤ verified + 15

theorem lastDay (verified closeDay : Nat) :
    ((∀ reply copy, complete verified reply copy → copy < closeDay) ↔
       verified + 15 < closeDay) ∧
    (complete 4 15 19 ∧ ¬ 19 < 16) ∧
    (let s := observe [.«服务终止», .«已注销千问办公», .«收到请求», .«合理原因无法按期完成»,
        .«超出保存期限», .«备份替换周期», .«备份未立即清除»] [.«法律另定»]
     paragraph_8753.scope .provider .duty .«说明情况并适当延长响应期限» s = .yes ∧
     paragraph_8753.scope .provider .duty .«收到请求后十五工作日内响应» s = .no ∧
     paragraph_14338.scope .provider .noDuty .«恢复导出或保留数据» s = .yes ∧
     paragraph_7807.scope .parties .effect .«注销不可逆且全部数据无法恢复» s = .yes ∧
     paragraph_6697.scope .provider .possibility .«不立即从备份删除» s = .yes ∧
     paragraph_6697.scope .provider .duty .«采取必要措施限制处理» s = .yes) := by
  refine ⟨⟨fun h => h 15 (verified + 15) ?_, ?_⟩, ?_, by decide +kernel⟩
  · exact ⟨rfl, rfl, by omega, by omega, by omega⟩
  · intro bound reply copy good
    have last := good.2.2.2.2
    omega
  · exact ⟨⟨rfl, rfl, by decide, by decide, by decide⟩, by decide⟩

theorem leaving (necessary : Truth) :
    let member : Evidence := fun
      | .«实现功能必要» | .«管理必要» => necessary
      | .«组织成员» | .«作为成员加入组织» | .«使用期间» | .«本组织范围» => .yes
      | _ => .unknown
    let quit := observe [.«已退出组织»] [.«服务终止», .«协议终止», .«协议到期»]
    paragraph_4128.scope .administrator .power .«查看导出活动日志和统计含账号ID联系方式等» member =
      necessary ∧
    paragraph_11471.scope .administrator .power .«查看使用及消耗数据» member = necessary ∧
    paragraph_11237.scope .user .liability .«与组织连带承担账户活动和费用» member = .yes ∧
    paragraph_11647.scope .provider .effect .«依管理员指示及适用法处理成员期间数据» quit = .yes ∧
    paragraph_11647.scope .user .claim .«依法要求删除或转移相关个人信息» quit = .yes ∧
    paragraph_14338.scope .provider .noDuty .«恢复导出或保留数据» quit = .no ∧
    paragraph_14467.scope .parties .effect .«第7及12至16及18至19章继续有效约束用户» quit = .no := by
  cases necessary <;> decide +kernel

end Lean4Terms.Analysis.Alibaba.QwenWorkExit
