import Lean4Terms.Corporations.Alibaba.QwenNote.CN.Privacy.Effective20260817H815c43ff.Agreement
import Lean4Terms.Corporations.Alibaba.QwenNote.CN.Permissions.Updated20260815He8c2c520.Agreement
import Lean4Terms.Corporations.Alibaba.QwenNote.CN.Collection.Observed20261220Had1018f7.Agreement
import Lean4Terms.Corporations.Alibaba.QwenNote.CN.SDK.Observed20261220Hb85dc862.Agreement
import Lean4Terms.Corporations.Alibaba.DingTalk.CN.BasicPrivacy.Effective20260918H4a7b6f4a.Agreement
import Lean4Terms.Corporations.Alibaba.DingTalk.CN.Permissions.Observed20261220Hd6616466.Agreement
import Lean4Terms.Corporations.Alibaba.DingTalk.CN.Partners.Observed20261220H2c9f6a48.Agreement
import Lean4Terms.Corporations.Alibaba.DingTalk.CN.Collection.Updated20260120H6466a970.Agreement
import Lean4Terms.Corporations.Alibaba.DingTalk.CN.SDK.Observed20261220Hf295ab4b.Agreement

namespace Lean4Terms.Analysis.Alibaba.DingAccess
open Lean4Terms.Agreements
open Lean4Terms.Corporations.Alibaba.QwenNote.CN.Privacy.Effective20260817H815c43ff
  (paragraph_1559 paragraph_1725 paragraph_6549 paragraph_4056)
open Lean4Terms.Corporations.Alibaba.QwenNote.CN.Permissions.Updated20260815He8c2c520
  (paragraph_375 paragraph_1247 paragraph_1313 paragraph_1377 paragraph_1426)
open Lean4Terms.Corporations.Alibaba.QwenNote.CN.Collection.Observed20261220Had1018f7
  (paragraph_233 paragraph_308)
open Lean4Terms.Corporations.Alibaba.QwenNote.CN.SDK.Observed20261220Hb85dc862
  (paragraph_170 paragraph_2824 paragraph_662 paragraph_926)
open Lean4Terms.Corporations.Alibaba.DingTalk.CN.BasicPrivacy.Effective20260918H4a7b6f4a
  (paragraph_8202 paragraph_8393 paragraph_10810)
open Lean4Terms.Corporations.Alibaba.DingTalk.CN.Permissions.Observed20261220Hd6616466
  (paragraph_5308 paragraph_5391 paragraph_5481 paragraph_5568 paragraph_2448)
open Lean4Terms.Corporations.Alibaba.DingTalk.CN.Partners.Observed20261220H2c9f6a48
  (paragraph_353)
open Lean4Terms.Corporations.Alibaba.DingTalk.CN.Collection.Updated20260120H6466a970
  (paragraph_312)
open Lean4Terms.Corporations.Alibaba.DingTalk.CN.SDK.Observed20261220Hf295ab4b
  (paragraph_8757 paragraph_9962 paragraph_10896 paragraph_1949)

set_option maxHeartbeats 14000000
set_option maxRecDepth 16000

theorem binding (print : Truth) :
    let apple : Evidence := fun
      | .«苹果系统» | .«正在使用应用» | .«绑定硬件» | .«录音» | .«实时转写或翻译» => .yes
      | .«上传音频文件» => .no
      | .«声纹录制» => print
      | _ => .unknown
    paragraph_1559.scope .user .duty .«授权摄像头扫码» apple = .yes ∧
    paragraph_375.scope .provider .possibility .«用相机扫描二维码»
      (observe [.«安卓», .«绑定硬件»] []) = .yes ∧
    paragraph_1247.scope .provider .possibility .«读取相册图片主要用于扫描图中二维码绑定硬件» apple =
      .yes ∧
    paragraph_1313.scope .provider .possibility .«用相机扫描二维码» apple = .yes ∧
    paragraph_1725.scope .provider .effect .«申请定位权限以区分录制地点» apple = .yes ∧
    paragraph_1377.scope .provider .possibility .«获取地理位置» apple = .yes ∧
    paragraph_1426.scope .provider .possibility .«用麦克风录音» apple = print ∧
    paragraph_233.scope .provider .possibility .«收无线强度标识传感器及位置» apple = .yes ∧
    paragraph_308.scope .provider .possibility .«收无线强度标识位置网络日志» apple = .no := by
  cases print <;> decide +kernel

theorem position (off : Truth) :
    let s : Evidence := fun
      | .«关闭定位» | .«关闭系统权限» => off
      | .«使用录音定位» | .«应用进入后台» => .yes
      | _ => .unknown
    paragraph_6549.scope .user .permission .«查阅接入组件详情» s = .yes ∧
    paragraph_170.scope .parties .effect .«下列清单适用于独立应用» s .notesInventory = .yes ∧
    paragraph_170.scope .parties .effect .«下列清单适用于独立应用» s .dingInventory = .unknown ∧
    paragraph_2824.scope .external .duty .«停止录音定位收集» s = off ∧
    paragraph_2824.scope .external .effect .«录音定位收集» s = invert off ∧
    paragraph_662.scope .parties .effect .«统计含设备标识进程外存权限重力陀螺运营网络IP应用无线及位置» s =
      .yes ∧
    paragraph_926.scope .external .effect .«淘宝UT收集» s = .yes ∧
    paragraph_4056.scope .provider .ban .«基于该权限继续收用» s = off ∧
    paragraph_8202.scope .provider .ban .«基于该权限继续收用» s = off := by
  cases off <;> decide +kernel

theorem watch (precise : Truth) :
    let s : Evidence := fun
      | .«鸿蒙手表» | .«无线快传» => .yes
      | .«可获取精准位置» => precise
      | .«苹果系统» => .no
      | _ => .unknown
    paragraph_8393.scope .user .permission .«查阅应用权限申请使用说明» s = .yes ∧
    paragraph_8202.scope .user .permission .«在设备或应用设置查看管理开关权限» s = .yes ∧
    paragraph_5308.scope .parties .effect .«云端同步和下载更新列为未来用途» s = .yes ∧
    paragraph_5391.scope .provider .possibility .«以精准位置辅助发现设备优化传输» s = .yes ∧
    paragraph_5481.scope .provider .possibility .«以粗略位置辅助发现连接» s = invert precise ∧
    paragraph_5568.scope .provider .possibility .«获取连接状态及设备信息构建高速通道» s = .yes ∧
    paragraph_2448.scope .provider .possibility .«获取地理位置» s = .no := by
  cases precise <;> decide +kernel

theorem distinctTools (intent : Truth) :
    let s : Evidence := fun
      | .«身份认证» | .«安全相机扩展» => .yes
      | .«意愿认证» => intent
      | _ => .unknown
    paragraph_10810.scope .user .permission .«查阅接入组件详情» s = .yes ∧
    paragraph_353.scope .user .permission .«查阅组件所采种类及政策链接» s = .yes ∧
    paragraph_312.scope .provider .possibility .«收真名身份证号人脸识别信息和电话» s = .yes ∧
    paragraph_8757.scope .external .effect .«收敏感声纹及语音» s = intent ∧
    paragraph_9962.scope .external .duty .«仅端侧处理面容且不留存» s = .yes ∧
    paragraph_10896.scope .external .duty .«不留存或上传所列识别特征» s = .yes ∧
    paragraph_1949.scope .external .effect .«读取剪贴板提供分享» (observe [.«苹果系统»] []) =
      .yes ∧
    paragraph_1949.scope .external .ban .«通过第三方应用收集用户个人数据» (observe [.«安卓»] []) =
      .yes := by
  cases intent <;> decide +kernel

end Lean4Terms.Analysis.Alibaba.DingAccess
