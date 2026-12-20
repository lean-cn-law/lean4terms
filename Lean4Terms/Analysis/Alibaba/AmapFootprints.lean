import Lean4Terms.Corporations.Alibaba.Amap.CN.Footprint.Effective20230908H47013091.Agreement

namespace Lean4Terms.Analysis.Alibaba.AmapFootprints
open Lean4Terms.Agreements Lean4Terms.Corporations.Alibaba.Amap.CN.Footprint.Effective20230908H47013091

set_option maxHeartbeats 14000000
set_option maxRecDepth 16000

theorem witnesses : agreement.checked = true := by decide +kernel

theorem everyRuleHasWitness (r : Rule) (hr : r ∈ agreement.rules) :
    ∃ s : Evidence, r.gate.eval s = .yes := by
  have ok : agreement.rules.all (fun x ↦ decide (x.gate.eval x.gate.exampleState = .yes)) = true := by
    decide +kernel
  exact ⟨_, of_decide_eq_true (List.all_eq_true.mp ok r hr)⟩

theorem publicAndPrivate :
    let s0 := observe [.«开启并使用足迹», .«使用足迹功能»] [.«主动与他人分享»]
    let s1 := observe [.«使用足迹功能», .«主动与他人分享»] []
    paragraph_911.scope .provider .effect .«公开昵称头像» s0 = .yes ∧
    paragraph_911.scope .provider .effect .«展示比较社交伙伴排名并提供通知互动» s0 = .yes ∧
    paragraph_1922.scope .provider .effect .«可视分析展示及本人和伙伴排名仅本人可见» s0 = .yes ∧
    paragraph_1922.scope .provider .effect .«可视分析展示及本人和伙伴排名仅本人可见» s1 = .no := by
  decide +kernel

theorem selection :
    let s0 := observe [.«开启预加载», .«每次骑步行导航结束», .«已读取相册»] [.«一键添加至视频», .«选中且上传图片», .«用户主动公开»]
    let s1 := observe [.«一键添加至视频», .«选中且上传图片», .«已读取相册», .«开启预加载»] [.«用户主动公开»]
    paragraph_1321.scope .provider .effect .«随机选取六张匹配照片» s0 = .yes ∧
    paragraph_1321.scope .provider .effect .«仅本机存读取时间不存图片位置及内容» s0 = .yes ∧
    paragraph_1321.scope .provider .effect .«收集存储图片时间位置及内容» s0 = .no ∧
    paragraph_1321.scope .provider .effect .«预加载与路线图片仅本人可见» s0 = .yes ∧
    paragraph_1321.scope .provider .effect .«收集存储图片时间位置及内容» s1 = .yes ∧
    paragraph_1321.scope .provider .effect .«仅本机存读取时间不存图片位置及内容» s1 = .no ∧
    paragraph_1321.scope .provider .effect .«预加载与路线图片仅本人可见» s1 = .yes := by
  decide +kernel

theorem album :
    let s0 := observe [.«使用一键解析», .«成功保存足迹»] [.«用户主动公开»]
    paragraph_1607.scope .provider .effect .«相册添加足迹仅本人可见» s0 = .yes ∧
    paragraph_1607.scope .provider .effect .«不再读取此前相册信息» s0 = .yes ∧
    paragraph_1607.scope .provider .effect .«仅本机存读取时间不存图片位置及内容» s0 = .yes ∧
    paragraph_1971.scope .user .power .«随时关闭或设置清除删除不需数据» s0 = .yes := by
  decide +kernel

theorem everyInputMatters (r : Rule) (hr : r ∈ agreement.rules)
    (input : Fact × Bool) (hi : input ∈ r.gate.inputs) (value : Truth) :
    r.gate.response input value := by
  have all : agreement.rules.all (fun x ↦ x.gate.sensitive) = true := by decide +kernel
  have keys : r.gate.sensitive = true := List.all_eq_true.mp all r hr
  have values := List.all_eq_true.mp keys input hi
  have hv : value ∈ [Truth.yes, .no, .unknown] := by cases value <;> simp
  exact of_decide_eq_true (List.all_eq_true.mp values value hv)

end Lean4Terms.Analysis.Alibaba.AmapFootprints
