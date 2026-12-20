import Lean4Terms.Corporations.Alibaba.Qwen.CN.Services.Effective20260327H37907393.Agreement
import Lean4Terms.Corporations.Alibaba.Qwen.CN.Agent.Observed20261220Ha66c3430.Agreement
import Lean4Terms.Corporations.Alibaba.Qwen.CN.Privacy.Effective20261217Hc0129787.Agreement
import Lean4Terms.Corporations.Alibaba.Qwen.CN.Sharing.Updated20260206Hc3dd471c.Agreement
import Lean4Terms.Corporations.Alibaba.Qwen.CN.SDK.Observed20261220Hc1e48171.Agreement

namespace Lean4Terms.Analysis.Alibaba.QianwenOrder
open Lean4Terms.Agreements
open Lean4Terms.Corporations.Alibaba.Qwen.CN.Services.Effective20260327H37907393
  (paragraph_5358 paragraph_2376 paragraph_4541)
open Lean4Terms.Corporations.Alibaba.Qwen.CN.Agent.Observed20261220Ha66c3430
  (paragraph_2959 paragraph_4351 paragraph_3723 paragraph_4615 paragraph_4015
   paragraph_2862 paragraph_4146 paragraph_3623 paragraph_3234)
open Lean4Terms.Corporations.Alibaba.Qwen.CN.Privacy.Effective20261217Hc0129787
  (paragraph_12596 paragraph_12643 paragraph_10126 paragraph_10307 paragraph_12759
   paragraph_7945 paragraph_7863)
open Lean4Terms.Corporations.Alibaba.Qwen.CN.Sharing.Updated20260206Hc3dd471c
  (paragraph_784 paragraph_1074 paragraph_1509)
open Lean4Terms.Corporations.Alibaba.Qwen.CN.SDK.Observed20261220Hc1e48171
  (paragraph_6096 paragraph_3600)

set_option maxHeartbeats 14000000
set_option maxRecDepth 16000

/-- One scheduled payment, inside (or outside) an existing passwordless
    mandate. No waiver of a task prompt is inferred from the mandate. -/
def checkout (mandate waived : Truth) : Evidence
  | .«定时任务涉及不可逆动作» | .«高影响动作» | .«已设定任务» | .«指定时间到»
  | .«用户授权» | .«支付前» | .«自动生成输出» => .yes
  | .«属已开通免密授权范围内支付» => mandate
  | .«已对该任务明确豁免确认» => waived
  | .«用户确认» | .«针对执行结果授权» | .«用户支付» | .«免密扣款» => .no
  | _ => .unknown

theorem approvals (mandate waived : Truth) :
    let s := checkout mandate waived
    paragraph_5358.scope .provider .effect .«不构成对用户或第三方有约束力的要约或承诺» s = .yes ∧
    paragraph_2959.scope .user .duty .«再核页面或源头最新信息» s = .yes ∧
    paragraph_4351.scope .provider .effect .«自动执行» s = .yes ∧
    paragraph_3723.scope .provider .duty .«仅执行到待确认» s = invert mandate ∧
    paragraph_3723.scope .provider .duty .«经支付宝组件传指令直接支付» s = mandate ∧
    paragraph_3723.scope .user .duty .«亲审详情» s .paymentStepOnly = .yes ∧
    paragraph_3723.scope .user .duty .«亲审详情» s .allStepsOfPayment = invert mandate ∧
    paragraph_4615.scope .provider .possibility .«每次执行前弹出确认» s = invert waived := by
  cases mandate <;> cases waived <;> decide +kernel

/-- Design alternative. For a preauthorized scheduled operation with no
    action-specific response yet, automatic dispatch needs both records. -/
def unattended (mandate waived : Truth) :=
  let s := checkout mandate waived
  both (paragraph_3723.scope .provider .duty .«经支付宝组件传指令直接支付» s)
    (invert (paragraph_4615.scope .provider .possibility .«每次执行前弹出确认» s))

theorem ratification (mandate waived : Truth) :
    let s := checkout mandate waived
    paragraph_2376.scope .user .possibility .«调用接入服务处理购买支付跟踪履约等» s = .yes ∧
    paragraph_3723.scope .user .effect .«视为完全认可追认结果» s .scopeAuthorization = .yes ∧
    paragraph_3723.scope .user .effect .«视为完全认可追认结果» s .resultAuthorization = .no ∧
    (unattended mandate waived = .yes ↔ mandate = .yes ∧ waived = .yes) ∧
    unattended .yes .no = .no ∧ unattended .yes .unknown = .unknown ∧
    unattended .yes .yes = .yes := by
  cases mandate <;> cases waived <;> decide +kernel

def sent (received continuing : Truth) : Evidence
  | .«请求中断» | .«请求已发出» | .«第三方消费纠纷» | .«智能体基于指令实施上述处理» => .yes
  | .«第三方已接收» => received
  | .«第三方继续处理» => continuing
  | _ => .unknown

theorem interrupted (received continuing : Truth) :
    let s := sent received continuing
    paragraph_4015.scope .provider .effort .«合理努力数秒内生效» s = .yes ∧
    paragraph_4015.scope .provider .possibility .«第三方仍最终完成» s = both received continuing ∧
    paragraph_2862.scope .user .liability .«由此登录浏览文件订单支付外发等法律后果» s = .yes ∧
    paragraph_4541.scope .provider .disclaimer .«第三方服务及输出责任» s = .yes ∧
    paragraph_4146.scope .provider .disclaimer .«第三方履约担保» s = .yes ∧
    paragraph_4146.scope .provider .duty .«能力范围内必要协助» s = .yes ∧
    paragraph_4146.scope .provider .possibility .«调取执行日志等协助说明» s = .yes ∧
    paragraph_4146.scope .provider .duty .«调取执行日志等协助说明» s = .unknown := by
  cases received <;> cases continuing <;> decide +kernel

theorem unlinked :
    let s := observe [.«授权绑定第三方账号», .«使用对应平台服务», .«千问内使用淘宝闪购»,
      .«千问内闪购下单», .«已撤回同意», .«订履合同必要共享», .«关闭位置权限»]
      [.«明确同意共享»]
    paragraph_12596.scope .user .permission .«账号管理开关淘宝支付宝登录绑定» s = .yes ∧
    paragraph_12643.scope .user .permission .«应用授权管理开关淘宝闪购飞猪支付宝及AI支付大麦授权» s = .yes ∧
    paragraph_3623.scope .user .permission .«继续享有第三方账号原有相应权益» s = .yes ∧
    paragraph_3723.scope .provider .duty .«经支付宝组件传指令直接支付» s = .unknown ∧
    paragraph_10126.scope .provider .effect .«分享账号用于绑定下单» s = .no ∧
    paragraph_10307.scope .provider .effect .«按选择向闪购大麦及支付宝共享必要订单信息» s = .yes ∧
    paragraph_12759.scope .provider .duty .«停止基于该同意的处理» s = .yes ∧
    paragraph_7945.scope .user .effect .«AI对话无法调用高德闪购大麦规划路径外卖下单或购票» s = .yes := by
  decide +kernel

theorem channels :
    let s := observe [.«需调用合作方», .«用户明确授权共享», .«识别外卖意图调用闪购下单»,
      .«千问内闪购下单», .«使用iOS版», .«AI对话», .«三系统相应版本», .«外卖下单»]
      [.«安卓», .«淘宝单点登录», .«识别机酒火车票等意图调用飞猪», .«识别盒马购物意图调用下单»]
    paragraph_3234.scope .provider .effect .«按页面提示为绑定互通及功能授权共享必要信息» s = .yes ∧
    paragraph_784.scope .provider .effect .«在线传手机号账号标识位置下单提示与意图至上海拉扎斯» s = .yes ∧
    paragraph_1074.scope .provider .effect .«在线传手机号账号标识酒店机票提示与意图至杭州淘美» s = .no ∧
    paragraph_1509.scope .provider .effect .«在线传手机号账号标识位置外卖下单提示与意图至上海盒礼» s = .no ∧
    paragraph_6096.scope .external .possibility .«自采无线参数网络类型屏幕密度» s = .yes ∧
    paragraph_6096.scope .external .possibility .«自采卡及设备标识无线参数网络类型屏幕密度传感器列表运营商等» s = .no ∧
    paragraph_3600.scope .external .possibility .«自采设备标识地址无线基站运营商等» s = .no ∧
    paragraph_7863.scope .provider .effect .«调用高德闪购或大麦并申请位置» s = .yes := by decide +kernel

end Lean4Terms.Analysis.Alibaba.QianwenOrder
