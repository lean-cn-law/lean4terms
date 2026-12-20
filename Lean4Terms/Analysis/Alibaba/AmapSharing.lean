import Lean4Terms.Corporations.Alibaba.Amap.CN.Family.Observed20261220Hc09e48b5.Agreement
import Lean4Terms.Corporations.Alibaba.Amap.CN.Group.Effective20230925H18119677.Agreement
import Lean4Terms.Corporations.Alibaba.Amap.CN.MiniMap.Observed20261220H01b0d0f6.Agreement
import Lean4Terms.Corporations.Alibaba.Amap.CN.Privacy.Effective20261105H3e237054.Agreement
import Lean4Terms.Corporations.Alibaba.Amap.CN.Footprint.Effective20230908H47013091.Agreement
import Lean4Terms.Corporations.Alibaba.Amap.CN.Services.Effective20261007Hce6efe17.Agreement

namespace Lean4Terms.Analysis.Alibaba.AmapSharing
open Lean4Terms.Agreements
open Lean4Terms.Corporations.Alibaba.Amap.CN.Family.Observed20261220Hc09e48b5
  (paragraph_333 paragraph_434 paragraph_1170 paragraph_135)
open Lean4Terms.Corporations.Alibaba.Amap.CN.Group.Effective20230925H18119677
  (paragraph_1736 paragraph_1008 paragraph_792 paragraph_1519 paragraph_2259)
open Lean4Terms.Corporations.Alibaba.Amap.CN.MiniMap.Observed20261220H01b0d0f6
  (paragraph_3701 paragraph_5037)
open Lean4Terms.Corporations.Alibaba.Amap.CN.Privacy.Effective20261105H3e237054
  (paragraph_5962 paragraph_2697 paragraph_14246 paragraph_3148 paragraph_3613)
open Lean4Terms.Corporations.Alibaba.Amap.CN.Footprint.Effective20230908H47013091
  (paragraph_911 paragraph_1922 paragraph_1321)
open Lean4Terms.Corporations.Alibaba.Amap.CN.Services.Effective20261007Hce6efe17
  (paragraph_14596 paragraph_15379 paragraph_15635 paragraph_19971)

set_option maxHeartbeats 14000000
set_option maxRecDepth 16000

/-- Same device authorization. Separate service settings and transaction. -/
def settings (gps family group : Truth) : Evidence
  | .«开启定位权限» | .«系统定位已授权» => gps
  | .«关闭系统定位权限» => invert gps
  | .«开启位置共享» | .«始终共享位置开关» => family
  | .«关闭服务位置共享» => invert family
  | .«开启群组共享开关» => group
  | .«已组建家庭» | .«安卓设备» | .«使用群组服务» | .«特殊类型群组» => .yes
  | _ => .unknown

def inFamily (s : Evidence) :=
  both (paragraph_333.scope .provider .permission .«定位并向每位家庭成员共享» s)
    (invert (paragraph_434.scope .provider .effect .«不能继续位置共享» s))

def inGroup (s : Evidence) :=
  paragraph_1736.scope .provider .effect .«使用期间实时向他人共享位置» s

theorem twoSwitches (gps family group : Truth) :
    let s := settings gps family group
    inFamily s = both gps family ∧ inGroup s = both gps group ∧
    paragraph_1008.scope .provider .effect .«后台持续记录位置» s = both gps group := by
  cases gps <;> cases family <;> cases group <;> decide +kernel

theorem independentWork :
    let off := settings .yes .no .no
    let s := observe [.«开启行程共享», .«接受管理员邀请开通轨迹», .«系统定位已授权»,
      .«选择退出后记录», .«系统自启动授权允许», .«设定记录时段内», .«退出高德地图应用»,
      .«有出勤轨迹», .«获相应管理权限»] [.«开启实时位置共享»]
    let later := observe [.«关闭权限», .«有出勤轨迹», .«获相应管理权限»] [.«系统定位已授权»]
    inFamily off = .no ∧ inGroup off = .no ∧
    paragraph_1170.scope .provider .effect .«向家人共享当日行程» s = .yes ∧
    paragraph_3701.scope .provider .effect .«位置可被管理员及其他已开启共享成员查看» s = .no ∧
    paragraph_5037.scope .provider .effect .«退出应用仍记录动态位置并自启动» s = .yes ∧
    paragraph_5037.scope .provider .effect .«退出应用仍记录动态位置并自启动» later = .no ∧
    paragraph_5962.scope .provider .duty .«不再依该权限继续收用» later = .yes ∧
    paragraph_5962.scope .parties .effect .«不影响此前依授权收用» later = .yes ∧
    paragraph_5037.scope .administrator .permission .«按权限导出出勤轨迹» later = .yes := by
  decide +kernel

theorem differentAudiences :
    let s := observe [.«使用家人地图即时通讯», .«使用群组互动», .«为安全及提供互动交流»,
      .«开启并使用足迹», .«使用足迹功能», .«使用足迹互动», .«钉钉回传聊天信息»]
      [.«开启群组共享开关», .«主动与他人分享»]
    paragraph_1008.scope .user .permission .«使用群组其他功能» s = .yes ∧
    paragraph_792.scope .external .effect .«钉钉提供互动并收集聊天等信息» s = .yes ∧
    paragraph_1519.scope .provider .permission .«向钉钉提供账号ID和设备标识昵称头像群组成员关系» s = .yes ∧
    paragraph_135.scope .provider .permission .«为安全客服使用聊天信息» s = .yes ∧
    paragraph_911.scope .provider .effect .«公开昵称头像» s = .yes ∧
    paragraph_911.scope .provider .effect .«伙伴含群组家人地图和其他共享服务社交关系» s = .yes ∧
    paragraph_1922.scope .provider .effect .«可视分析展示及本人和伙伴排名仅本人可见» s = .yes := by
  decide +kernel

theorem noUpload :
    let s := observe [.«开启预加载», .«每次骑步行导航结束», .«已读取相册»]
      [.«一键添加至视频», .«用户主动公开», .«选中且上传图片»,
       .«在公众或其他用户可访问区域提供信息», .«提供用户内容»]
    let pick := observe [.«通过照片选点»] []
    paragraph_1321.scope .provider .effect .«读取本机相册时间位置且不含图片内容» s = .yes ∧
    paragraph_1321.scope .provider .effect .«仅本机存读取时间不存图片位置及内容» s = .yes ∧
    paragraph_1321.scope .provider .effect .«收集存储图片时间位置及内容» s = .no ∧
    paragraph_2697.scope .provider .ban .«保存照片信息» pick = .yes ∧
    paragraph_14596.scope .user .duty .«保证有相应合法权利许可授权» s = .no ∧
    paragraph_15379.scope .group .permission .«永久全球免费可转让可分许可不可撤销非排他使用» s = .no := by
  decide +kernel

def submitted (correction : Truth) : Evidence
  | .«提交共享路况地点门址商家点评纠错建议等列举或类似内容» => correction
  | .«群组标记位置路线足迹等用户内容» | .«在公众或其他用户可访问区域提供信息»
  | .«高德及其关联公司或伙伴» | .«提供用户内容» | .«与前述许可处理不一致»
  | .«停用高德服务» | .«此前提供用户内容许可» => .yes
  | _ => .unknown

theorem sharedMarker (correction : Truth) :
    let s := submitted correction
    paragraph_14596.scope .user .duty .«保证有相应合法权利许可授权» s = .yes ∧
    paragraph_15379.scope .group .permission .«永久全球免费可转让可分许可不可撤销非排他使用» s = .yes ∧
    paragraph_2259.scope .provider .permission .«永久全球免费可转让可分许可不可撤销非排他使用» s = .yes ∧
    paragraph_15635.scope .provider .effect .«提交时全部自动取得现有及未来知识产权所有权等» s = correction ∧
    paragraph_15635.scope .provider .priority .«特定提交适用转让约定» s = correction ∧
    paragraph_15379.scope .provider .effect .«前述用户内容许可继续有效» s = .yes := by
  cases correction <;> decide +kernel

theorem separateObjects :
    let s := observe [.«高德服务条款终止», .«停用高德服务», .«此前提供用户内容许可»,
      .«基本功能隐私政策另有规定», .«超出保留期»] []
    let ai := observe [.«输入视频画面», .«退出AI会话», .«记忆功能开启»,
      .«提及或要求记住有用细节», .«使用AI会话», .«已去标识化»]
      [.«确保无法重识别»]
    paragraph_15379.scope .provider .effect .«前述用户内容许可继续有效» s = .yes ∧
    paragraph_19971.scope .provider .permission .«继续保存提交信息并依约使用» s = .no ∧
    paragraph_14246.scope .provider .duty .«依法删除或匿名化» s = .yes ∧
    paragraph_3148.scope .provider .duty .«删除视频画面» ai = .yes ∧
    paragraph_3148.scope .provider .effect .«记住总结有用细节供回复参考» ai = .yes ∧
    paragraph_3613.scope .provider .effect .«会话评价反馈用于产品分析模型测评优化» ai = .no := by
  decide +kernel

/-- Proposed separate opt-in for a transfer on an identifiable group item.
    A refusal preserves the narrower permission to use the item. -/
def groupTransfer (s : Evidence) (chosen : Truth) :=
  let grant := paragraph_2259.scope .provider .permission .«永久全球免费可转让可分许可不可撤销非排他使用» s
  let assigned := paragraph_15635.scope .provider .effect .«提交时全部自动取得现有及未来知识产权所有权等» s
  both assigned (either (invert grant) chosen)

theorem optIn (correction chosen : Truth) :
    groupTransfer (submitted correction) chosen = both correction chosen := by
  cases correction <;> cases chosen <;> decide +kernel

theorem optInCost :
    let outside := observe [.«提交共享路况地点门址商家点评纠错建议等列举或类似内容»]
      [.«群组标记位置路线足迹等用户内容»]
    groupTransfer (submitted .yes) .no = .no ∧
    groupTransfer (submitted .yes) .unknown = .unknown ∧
    groupTransfer (submitted .yes) .yes = .yes ∧
    groupTransfer outside .no = .yes ∧
    paragraph_2259.scope .provider .permission .«永久全球免费可转让可分许可不可撤销非排他使用»
      (submitted .yes) = .yes := by decide +kernel

end Lean4Terms.Analysis.Alibaba.AmapSharing
