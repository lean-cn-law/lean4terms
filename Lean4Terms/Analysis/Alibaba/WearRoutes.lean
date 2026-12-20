import Lean4Terms.Corporations.Alibaba.QwenWear.CN.Services.Effective20251212H70702af6.Agreement
import Lean4Terms.Corporations.Alibaba.QwenWear.CN.Navigation.Effective20251212H76042c70.Agreement
import Lean4Terms.Corporations.Alibaba.Amap.CN.Services.Effective20261007Hce6efe17.Agreement
import Lean4Terms.Corporations.Alibaba.QwenWear.CN.Privacy.Effective20251212He1dedb90.Agreement
import Lean4Terms.Corporations.Alibaba.QwenWear.CN.Sharing.Observed20261220H3bd1f2dc.Agreement
import Lean4Terms.Corporations.Alibaba.Qwen.CN.Agent.Observed20261220Ha66c3430.Agreement
import Lean4Terms.Corporations.Alibaba.QwenWear.CN.Calls.Updated20260420H545870fa.Agreement

namespace Lean4Terms.Analysis.Alibaba.WearRoutes
open Lean4Terms.Agreements
open Lean4Terms.Corporations.Alibaba.QwenWear.CN.Services.Effective20251212H70702af6
  (paragraph_4914 paragraph_5270 paragraph_8932 paragraph_11337 paragraph_7405
   paragraph_7501 paragraph_8383)
open Lean4Terms.Corporations.Alibaba.QwenWear.CN.Navigation.Effective20251212H76042c70
  (paragraph_742 paragraph_473)
open Lean4Terms.Corporations.Alibaba.Amap.CN.Services.Effective20261007Hce6efe17
  (paragraph_1366)
open Lean4Terms.Corporations.Alibaba.QwenWear.CN.Privacy.Effective20251212He1dedb90
  (paragraph_16889 paragraph_8316 paragraph_8922 paragraph_8198 paragraph_6897
   paragraph_17294 paragraph_6821 paragraph_7875)
open Lean4Terms.Corporations.Alibaba.QwenWear.CN.Sharing.Observed20261220H3bd1f2dc
  (paragraph_5454 paragraph_5644 paragraph_8174)
open Lean4Terms.Corporations.Alibaba.Qwen.CN.Agent.Observed20261220Ha66c3430
  (paragraph_3723)
open Lean4Terms.Corporations.Alibaba.QwenWear.CN.Calls.Updated20260420H545870fa
  (paragraph_504 paragraph_657 paragraph_215 paragraph_757 paragraph_812)

set_option maxHeartbeats 14000000
set_option maxRecDepth 16000

theorem navigation :
    let s := observe [.«使用导航», .«调用高德地图定位导航及轻量地图组件»,
      .«用户不按路况及规则导致事故处罚损失», .«法律法规明确高德担责»] []
    paragraph_4914.scope .provider .effect .«仅数据交互传输和显示播报» s = .yes ∧
    paragraph_5270.scope .user .ban .«仅据辅助驾驶导航界面出行» s = .yes ∧
    paragraph_742.scope .user .ban .«仅据辅助驾驶导航界面出行» s = .yes ∧
    paragraph_1366.scope .user .ban .«以导航等为唯一出行依据» s = .yes ∧
    paragraph_1366.scope .provider .disclaimer .«用户不按路况及规则导致事故处罚损失» s = .no ∧
    paragraph_16889.scope .provider .effect .«向导航方传网络定位蓝牙传感器等设备信息及起止车牌并收路线导航信号灯展示» s = .yes ∧
    paragraph_5454.scope .external .effect .«收网络定位信号蓝牙和传感器等设备信息作定位» s = .yes := by
  decide +kernel

theorem pickup :
    let waiting := observe [.«使用打车汇合引导», .«等待接驾», .«授予网络权限», .«使用导航»] []
    let left := observe [.«汇合引导关闭», .«伴游开启», .«开出行卡片推送», .«已绑定出行第三方»,
       .«授权已开»] [.«伴游关闭», .«使用打车汇合引导»]
    paragraph_8932.scope .provider .effect .«持续采传精确位置并接收司机位置» waiting = .yes ∧
    paragraph_473.scope .provider .effect .«联网连接设备传导航信息» waiting = .yes ∧
    paragraph_8316.scope .provider .duty .«停为汇合引导采上述信息» left = .yes ∧
    paragraph_8922.scope .provider .effect .«持续收精确位置语音问题可选图片与对话作匹配讲解推荐» left = .yes ∧
    paragraph_11337.scope .provider .duty .«停为伴游采位置» left = .no ∧
    paragraph_8198.scope .provider .effect .«自动收航班车次打车动态作提醒» left = .yes := by decide +kernel

theorem scan :
    let s := observe [.«使用支付», .«语音唤起支付», .«使用扫码支付», .«调用支付安全模块»]
      [.«用户确认支付»]
    paragraph_7405.scope .user .permission .«语音唤起扫码调用支付宝快捷支付» s = .yes ∧
    paragraph_7501.scope .external .effect .«支付宝提供支付» s = .yes ∧
    paragraph_6897.scope .provider .effect .«收语音识别解析发令人» s = .yes ∧
    paragraph_17294.scope .user .duty .«绑定支付宝并选择付款方式» s = .yes ∧
    paragraph_6821.scope .external .effect .«识别二维码» s = .yes ∧
    paragraph_6821.scope .external .effect .«调支付接口» s = .no ∧
    paragraph_5644.scope .external .ban .«用地址定位推广告或画像» s = .yes ∧
    paragraph_8174.scope .external .effect .«涉及应用或设备使用网络粗略位置及主动输入» s = .yes ∧
    paragraph_3723.scope .provider .duty .«经支付宝组件传指令直接支付» s = .unknown := by decide +kernel

theorem dial :
    let s := observe [.«使用语音通话», .«授予通讯录权限», .«已取通讯录»,
      .«用眼镜拨系统电话», .«语音拨系统电话»] [.«收到眼镜端选择结果»]
    paragraph_8383.scope .user .permission .«语音呼叫绑定手机联系人» s = .yes ∧
    paragraph_504.scope .provider .duty .«加密等保护通讯录并云备份» s = .yes ∧
    paragraph_657.scope .provider .effect .«上传手机通讯录匹配联系人» s = .yes ∧
    paragraph_7875.scope .provider .effect .«云通讯录匹配候选传眼镜» s = .yes ∧
    paragraph_215.scope .provider .effect .«拨打系统电话» s = .no ∧
    paragraph_757.scope .user .permission .«手机端眼镜设置电话关闭语音通话并删除通讯录信息» s = .yes ∧
    paragraph_812.scope .external .effect .«依手机卡运营商费率由运营商收取» s = .yes := by
  decide +kernel

end Lean4Terms.Analysis.Alibaba.WearRoutes
