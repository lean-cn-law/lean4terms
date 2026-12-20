import Lean4Terms.Corporations.Alibaba.QwenWear.CN.Privacy.Effective20251212He1dedb90.Agreement
import Lean4Terms.Corporations.Alibaba.QwenWear.CN.Developer.Effective20260715H4a6592ea.Agreement
import Lean4Terms.Corporations.Alibaba.QwenWear.CN.Services.Effective20251212H70702af6.Agreement

namespace Lean4Terms.Analysis.Alibaba.WearApps
open Lean4Terms.Agreements
open Lean4Terms.Corporations.Alibaba.QwenWear.CN.Privacy.Effective20251212He1dedb90
  (paragraph_16241 paragraph_16295)
open Lean4Terms.Corporations.Alibaba.QwenWear.CN.Developer.Effective20260715H4a6592ea
  (paragraph_6878 paragraph_7004 paragraph_7757 paragraph_7281 paragraph_12019
   paragraph_9864 paragraph_9935 paragraph_7956 paragraph_8130 paragraph_11874
   paragraph_11996 paragraph_5352 paragraph_5519 paragraph_7921 paragraph_4112
   paragraph_6068 paragraph_5866 paragraph_7530)
open Lean4Terms.Corporations.Alibaba.QwenWear.CN.Services.Effective20251212H70702af6
  (paragraph_19159 paragraph_19469 paragraph_19305 paragraph_10752 paragraph_13536
   paragraph_14859 paragraph_17252)

set_option maxHeartbeats 14000000
set_option maxRecDepth 16000

/-- The same application from the wearer's and developer's perspectives.
    The developer is .user in its own contract, .external in the wearable terms. -/
theorem independent :
    let active := observe [.«用户启用第三方应用», .«需采终端用户个人信息»,
      .«采终端用户敏感信息», .«终端用户明示同意»] [.«平台书面授权»]
    let off := observe [.«已关闭第三方应用», .«行使第三方应用数据权利», .«无法有效行权»]
        [.«协议终止»]
    paragraph_16241.scope .external .effect .«作为独立处理者处理» active = .yes ∧
    paragraph_6878.scope .user .duty .«告知目的方式范围并获明示同意» active
      (toward := some .otherUser) = .yes ∧
    paragraph_7004.scope .user .duty .«取得单独同意» active (toward := some .otherUser) = .yes ∧
    paragraph_7757.scope .user .ban .«向第三方传享售或提供平台数据» active = .yes ∧
    paragraph_19159.scope .external .effect .«无法继续获取数据» off = .yes ∧
    paragraph_16295.scope .user .duty .«向开发者主张应用数据权利» off
      (toward := some .external) = .yes ∧
    paragraph_16295.scope .user .permission .«经客服请求协助转达» off = .yes ∧
    paragraph_7281.scope .user .duty .«提供便捷查复制改删注销等路径» off
      (toward := some .otherUser) = .yes ∧
    paragraph_12019.scope .user .duty .«三十日内删除或销毁取得的SDK文档和数据» off = .no := by
  decide +kernel

def suspension (urgent delivered : Truth) : Evidence
  | .«发现第三方应用违规» | .«产品安全风险可能危及设备或用户» | .«拟下架或暂停产品»
  | .«可能发生终端用户数据泄露» => .yes
  | .«紧急情况» => urgent
  | .«已收到下架或暂停通知» => delivered
  | _ => .unknown

theorem notice (urgent delivered : Truth) :
    let s := suspension urgent delivered
    paragraph_19469.scope .provider .power .«立即下架或限制应用并通知已启用用户» s = .yes ∧
    paragraph_9864.scope .provider .power .«下架或暂停并依情节限权» s = .yes ∧
    paragraph_9935.scope .provider .duty .«下架或暂停前站内信等通知开发者» s = invert urgent ∧
    paragraph_9935.scope .user .permission .«申诉» s = delivered ∧
    paragraph_7956.scope .user .duty .«二十四小时内通知受影响用户» s
      (toward := some .otherUser) = .yes ∧
    paragraph_7956.scope .user .duty .«二十四小时内通知» s (toward := some .provider) = .yes ∧
    paragraph_8130.scope .provider .noDuty .«提解决建议» s = .yes ∧
    paragraph_19305.scope .user .permission .«经客服请求协助转达» s = .unknown := by
  cases urgent <;> cases delivered <;> decide +kernel

theorem retained :
    let inactive := observe [.«连续十二个月未使用平台», .«已关闭第三方应用»] [.«协议终止»]
    let files := observe [.«协议终止», .«已移除且不再提供», .«仅为可能的产品争议纠纷诉讼»]
        [.«法规要求保留»]
    let logs := observe [.«协议终止», .«法规要求保留»] []
    paragraph_19159.scope .external .effect .«无法继续获取数据» inactive = .yes ∧
    paragraph_11874.scope .provider .power .«单方终止协议» inactive = .yes ∧
    paragraph_11996.scope .provider .power .«下架开发者全部产品» inactive = .no ∧
    paragraph_11996.scope .provider .power .«下架开发者全部产品» files = .yes ∧
    paragraph_5352.scope .group .effect .«分发提供权立即终止» files = .yes ∧
    paragraph_5519.scope .group .permission .«全球留一个或多个电子副本» files = .yes ∧
    paragraph_12019.scope .user .duty .«三十日内删除或销毁取得的SDK文档和数据» files = .yes ∧
    paragraph_7921.scope .user .duty .«依法保存日志至少六个月» logs = .yes ∧
    paragraph_12019.scope .user .duty .«三十日内删除或销毁取得的SDK文档和数据» logs = .no := by
  decide +kernel

theorem license :
    let s := observe [.«商用生成物中第三方权利元素», .«利用技术开发应用», .«遵守平台协议指南安全要求»,
      .«独立开发»] [.«平台及权利人书面同意», .«平台另行书面授权», .«平台享有权利的基础组件»,
      .«事先书面许可»]
    paragraph_10752.scope .user .duty .«另获权利人授权» s (toward := some .external) = .yes ∧
    paragraph_13536.scope .user .ban .«商用AI生成内容» s = .yes ∧
    paragraph_14859.scope .user .ban .«商用产品服务» s = .yes ∧
    paragraph_17252.scope .user .duty .«事先获平台书面授权» s = .yes ∧
    paragraph_4112.scope .user .permission .«有限非独占不可转让不可转授权可撤销地访问使用服务» s = .yes ∧
    paragraph_6068.scope .user .effect .«享自研开发者产品知识产权» s = .yes ∧
    paragraph_5866.scope .user .ban .«用复制出版发行修改转载翻译传播分发平台内容» s
      (way := .assist) = .yes ∧
    paragraph_7530.scope .user .ban .«逆向修改篡改SDK或绕隐私安全机制» s = .yes := by
  decide +kernel

end Lean4Terms.Analysis.Alibaba.WearApps
