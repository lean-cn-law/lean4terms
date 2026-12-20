import Lean4Terms.Corporations.Alibaba.Amap.CN.MiniMap.Observed20261220H01b0d0f6.Agreement

namespace Lean4Terms.Analysis.Alibaba.AmapWork
open Lean4Terms.Agreements Lean4Terms.Corporations.Alibaba.Amap.CN.MiniMap.Observed20261220H01b0d0f6

set_option maxHeartbeats 14000000
set_option maxRecDepth 16000

theorem witnesses : agreement.checked = true := by decide +kernel

theorem everyRuleHasWitness (r : Rule) (hr : r ∈ agreement.rules) :
    ∃ s : Evidence, r.gate.eval s = .yes := by
  have ok : agreement.rules.all (fun x ↦ decide (x.gate.eval x.gate.exampleState = .yes)) = true := by
    decide +kernel
  exact ⟨_, of_decide_eq_true (List.all_eq_true.mp ok r hr)⟩

theorem separateAccounts :
    let s0 := observe [.«成员退出地图小程序», .«组织成员»] [.«成员虚拟账号注销», .«成员注销高德账号», .«组织超管经授权删除地图小程序»]
    let s1 := observe [.«成员注销高德账号», .«高德账号注销完成», .«原内容被他人可见且已在其账号存副本»] []
    let s2 := observe [.«成员虚拟账号注销», .«组织超管经授权删除地图小程序»] []
    paragraph_2492.scope .user .permission .«退出地图小程序» s0 = .yes ∧
    paragraph_2492.scope .provider .effect .«不因此注销成员虚拟账号» s0 = .yes ∧
    paragraph_2492.scope .provider .effect .«不因此删除组织虚拟账号下数据» s0 = .yes ∧
    paragraph_2328.scope .provider .effect .«组织和成员虚拟账号注销» s0 = .no ∧
    paragraph_2544.scope .provider .effect .«删除高德处理的地图小程序基础服务数据» s0 = .no ∧
    paragraph_2544.scope .provider .effect .«不影响成员虚拟账号和项下数据» s1 = .yes ∧
    paragraph_2544.scope .provider .effect .«删除高德处理的地图小程序基础服务数据» s1 = .yes ∧
    paragraph_6742.scope .otherUser .possibility .«继续使用或允许他人使用» s1 = .yes ∧
    paragraph_2328.scope .provider .effect .«不影响成员高德账号及高德处理的基础服务数据» s2 = .yes ∧
    paragraph_2328.scope .provider .effect .«删除两类虚拟账号下专有服务产生的数据» s2 = .yes := by
  decide +kernel

theorem scopeOfDelegation :
    let s0 := observe [.«被组织超管指定为组织管理员», .«在权限范围内», .«广场已公开»] [.«管理员授权复制»]
    let s1 := observe [.«使用分享功能», .«获分享»] []
    paragraph_1081.scope .administrator .ban .«删除地图小程序» s0 = .yes ∧
    paragraph_8009.scope .administrator .power .«决定公开小程序信息至地图广场» s0 = .yes ∧
    paragraph_8009.scope .otherUser .effect .«可查看地图信息» s0 = .yes ∧
    paragraph_8009.scope .otherUser .permission .«复制公开信息» s0 = .no ∧
    paragraph_6034.scope .external .permission .«继续分享内容» s1 = .yes ∧
    paragraph_6034.scope .user .effect .«昵称头像地图名任务内容等公开» s1 = .yes := by
  decide +kernel

theorem retention :
    let s0 := observe
      [.«组织超管删除小程序», .«组织委托处理», .«删除起三十六个月内», .«维护双方权益», .«高德直接收集处理的组织用户信息»]
      [.«法规另有规定»]
    let s1 := observe [.«证据保存期限到期»] [.«法规另有规定», .«删除起三十六个月内»]
    paragraph_6181.scope .provider .duty .«及时从业务系统删除使不可检索访问» s0 = .yes ∧
    paragraph_8324.scope .provider .duty .«持续保存至组织终止使用之日起三年» s0 = .yes ∧
    paragraph_8378.scope .provider .duty .«及时采取措施删除相关组织信息» s0 = .yes ∧
    paragraph_8532.scope .provider .power .«在单独系统继续保存订单作证据» s0 = .yes ∧
    paragraph_8532.scope .provider .duty .«及时删除所存组织订单证据» s1 = .yes ∧
    paragraph_8532.scope .provider .power .«在单独系统继续保存订单作证据» s1 = .no := by
  decide +kernel

theorem attendance :
    let s0 := observe
      [.«接受管理员邀请开通轨迹», .«系统定位已授权», .«选择退出后记录», .«系统自启动授权允许», .«设定记录时段内», .«退出高德地图应用», .«有出勤轨迹», .«获相应管理权限»]
      [.«开启实时位置共享»]
    let s1 := observe [.«接受管理员邀请开通轨迹», .«系统定位已授权»] [.«选择退出后记录»]
    paragraph_5037.scope .provider .effect .«退出应用仍记录动态位置并自启动» s0 = .yes ∧
    paragraph_5037.scope .administrator .permission .«按权限导出出勤轨迹» s0 = .yes ∧
    paragraph_3701.scope .provider .effect .«位置可被管理员及其他已开启共享成员查看» s0 = .no ∧
    paragraph_5037.scope .organization .effect .«委托在设定时段持续收位置时间里程并分析供本人及管理员查阅» s1 = .yes ∧
    paragraph_5037.scope .provider .effect .«退出应用仍记录动态位置并自启动» s1 = .no := by
  decide +kernel

theorem termination :
    let s0 := observe [.«服务终止», .«另有书面约定», .«因高德自身原因服务下线»] [.«存在所述违法违规或违约», .«未按期备份»]
    let s1 := observe [.«服务终止», .«因高德自身原因服务下线», .«未按期备份»] [.«另有书面约定»]
    paragraph_12666.scope .provider .effect .«服务费不退» s0 = .no ∧
    paragraph_11657.scope .provider .effect .«已付费不退» s0 = .no ∧
    paragraph_12995.scope .provider .duty .«提前通知限期备份» s0 = .yes ∧
    paragraph_12995.scope .provider .power .«保留或删除含未完成数据» s0 = .no ∧
    paragraph_12666.scope .provider .effect .«服务费不退» s1 = .yes ∧
    paragraph_12995.scope .provider .power .«保留或删除含未完成数据» s1 = .yes := by
  decide +kernel

theorem scopeOfUse :
    let s0 := observe [.«高德书面授权», .«对上述高德或关联权利», .«涉及高德标识»] [.«仅表明客户或伙伴身份»]
    let s1 := observe [.«高德直接收集处理的组织用户信息», .«要求实现方式范围超现状»] []
    paragraph_11973.scope .user .ban .«复制修改转载汇编发表出版» s0 .common .allow = .no ∧
    paragraph_12081.scope .anyone .ban .«声称有权展示使用处理» s0 = .no ∧
    paragraph_12237.scope .provider .permission .«宣传使用用户名称商标标识» s0 = .no ∧
    paragraph_6390.scope .organization .duty .«另商响应方式并支付合理成本含技术人力赔偿罚金等» s1 = .yes := by
  decide +kernel

theorem everyInputMatters (r : Rule) (hr : r ∈ agreement.rules)
    (input : Fact × Bool) (hi : input ∈ r.gate.inputs) (value : Truth) :
    r.gate.response input value := by
  have all : agreement.rules.all (fun x ↦ x.gate.sensitive) = true := by decide +kernel
  have keys : r.gate.sensitive = true := List.all_eq_true.mp all r hr
  have values := List.all_eq_true.mp keys input hi
  have hv : value ∈ [Truth.yes, .no, .unknown] := by cases value <;> simp
  exact of_decide_eq_true (List.all_eq_true.mp values value hv)

end Lean4Terms.Analysis.Alibaba.AmapWork
