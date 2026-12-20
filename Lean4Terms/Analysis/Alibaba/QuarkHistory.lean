import Lean4Terms.Corporations.Alibaba.Quark.CN.ServiceProvider.Effective20230606Hafd089e1.Agreement
import Lean4Terms.Corporations.Alibaba.Quark.CN.MembershipPrivacy.Effective20230606Hb0c7eb95.Agreement
import Lean4Terms.Corporations.Alibaba.QuarkGames.CN.Services.Effective20230606He1fbcc2b.Agreement
import Lean4Terms.Corporations.Alibaba.Quark.CN.PCPrivacy.Effective20250101He9e2d559.Agreement
import Lean4Terms.Corporations.Alibaba.Quark.CN.Privacy.Effective20261204H4b1ae795.Agreement
import Lean4Terms.Corporations.Alibaba.Quark.CN.LinkedClosure.Observed20261220H7861d406.Agreement
import Lean4Terms.Corporations.Alibaba.QuarkDrive.CN.Privacy.Effective20261130Hc5df1b74.Agreement
import Lean4Terms.Corporations.Alibaba.Quark.CN.CarbonPrivacy.Effective20230606Hed29f6af.Agreement
import Lean4Terms.Corporations.Alibaba.QuarkScan.CN.Privacy.Effective20240627Hf54425dd.Agreement

namespace Lean4Terms.Analysis.Alibaba.QuarkHistory
open Lean4Terms.Agreements
open Lean4Terms.Corporations.Alibaba.Quark.CN.ServiceProvider.Effective20230606Hafd089e1
  (paragraph_31 paragraph_323 paragraph_541)
open Lean4Terms.Corporations.Alibaba.Quark.CN.MembershipPrivacy.Effective20230606Hb0c7eb95
  (paragraph_13829 paragraph_3097 paragraph_16468)
open Lean4Terms.Corporations.Alibaba.QuarkGames.CN.Services.Effective20230606He1fbcc2b
  (paragraph_1357)
open Lean4Terms.Corporations.Alibaba.Quark.CN.PCPrivacy.Effective20250101He9e2d559
  (paragraph_1989 paragraph_2196 paragraph_2303 paragraph_2489 paragraph_9755
   paragraph_9907 paragraph_10026 paragraph_8694 paragraph_735 paragraph_12859)
open Lean4Terms.Corporations.Alibaba.Quark.CN.Privacy.Effective20261204H4b1ae795
  (paragraph_1738 paragraph_8635 paragraph_11502)
open Lean4Terms.Corporations.Alibaba.Quark.CN.LinkedClosure.Observed20261220H7861d406
  (paragraph_543 paragraph_1164)
open Lean4Terms.Corporations.Alibaba.QuarkDrive.CN.Privacy.Effective20261130Hc5df1b74
  (paragraph_9505 paragraph_12122)
open Lean4Terms.Corporations.Alibaba.Quark.CN.CarbonPrivacy.Effective20230606Hed29f6af
  (paragraph_9647)
open Lean4Terms.Corporations.Alibaba.QuarkScan.CN.Privacy.Effective20240627Hf54425dd
  (paragraph_10424)

set_option maxHeartbeats 14000000
set_option maxRecDepth 16000

/-- The transfer date does not tell us when the transition ended. -/
def phase (over : Truth) : Evidence
  | .«变更日或之后» | .«仅本次主体变更» | .«既有用户» | .«为动悦继续提供服务» => .yes
  | .«主体转移过渡期» => invert over
  | .«过渡期结束» => over
  | _ => .unknown

theorem controller (over : Truth) :
    let s := phase over
    paragraph_31.scope .provider .effect .«不影响已有服务和权益» s = .yes ∧
    paragraph_323.needs.contains "夸克隐私@AKVP" = true ∧
    paragraph_541.needs.contains "关联注销协议@AKX" = true ∧
    paragraph_13829.scope .user .effect .«授权委托动景依法向动悦分享转移此前使用必要个人信息» s = .yes ∧
    paragraph_13829.scope .group .duty .«共同保护信息安全» s = invert over ∧
    paragraph_13829.scope .provider .duty .«承接原信息安全责任义务并提供不低于原水平保护» s = over ∧
    paragraph_1357.scope .user .permission .«据服务及具体行为确定履约及争议相对方»
      (observe [.«发生争议»] []) = .yes := by
  cases over <;> decide +kernel

theorem localMode :
    let s := observe [.«使用无痕模式», .«退出无痕模式», .«后台运行», .«已选文本»,
      .«快捷键调用桌面工具栏», .«使用AI文件总结»] [.«主动用划词工具», .«用户授权»]
    paragraph_3097.scope .provider .effect .«全清搜索浏览历史及Cookie本地缓存» s = .yes ∧
    paragraph_3097.scope .provider .effect .«仍收集设备信息服务日志» s = .yes ∧
    paragraph_1989.scope .provider .ban .«本地记录搜索浏览历史Cookie网站缓存和表单» s = .yes ∧
    paragraph_1989.scope .provider .effect .«服务器仍收集服务日志» s = .yes ∧
    paragraph_1989.scope .external .possibility .«目标网站或服务商仍看到活动记录» s = .yes ∧
    paragraph_1738.scope .provider .possibility .«仍收设备信息及服务日志» s = .yes ∧
    paragraph_2196.scope .provider .ban .«读取隐私信息» s = .yes ∧
    paragraph_2303.scope .provider .effect .«收集所选文本» s = .no ∧
    paragraph_2489.scope .user .duty .«输入文本链接指令上传文档到服务端» s = .yes := by
  decide +kernel

theorem residual :
    let s := observe [.«主动注销完成», .«注销完成», .«需要清理历史», .«已删相关信息»,
      .«暂不能清除备份», .«技术难以删除»] [.«法规另定»]
    paragraph_9755.scope .provider .effect .«电脑扫码登录与应用统一账号同步资产» s = .yes ∧
    paragraph_9907.scope .provider .duty .«依法删除或匿名化» s = .yes ∧
    paragraph_543.scope .provider .duty .«删除或匿名处理账号信息» s = .yes ∧
    paragraph_1164.scope .provider .duty .«保留使用日志不少于六个月» s = .yes ∧
    paragraph_10026.scope .provider .effect .«历史记录仅在电脑本地且注销不能清除» s = .yes ∧
    paragraph_10026.scope .user .duty .«隐私设置清除浏览数据» s = .yes ∧
    paragraph_8694.scope .user .permission .«清除浏览数据及Cookie并设置关闭时自动清除历史» s = .yes ∧
    paragraph_8635.scope .provider .duty .«匿名化或仅存储保护» s = .yes ∧
    paragraph_9505.scope .provider .duty .«安全存储限制其他处理至备份可清或匿名化» s = .yes := by
  decide +kernel

theorem forum :
    let s := observe [.«不满意回复», .«功能另有单独隐私政策»] []
    paragraph_735.preference .«专门隐私政策优先» s ⟨735, "单独隐私政策", "AKJP", .yes⟩ = .yes ∧
    paragraph_735.preference .«专门隐私政策优先» s ⟨735, "单独隐私政策", "AKJP", .unknown⟩ = .unknown ∧
    paragraph_16468.scope .user .permission .«向广州互联网法院起诉» s = .yes ∧
    paragraph_12859.scope .user .permission .«向广州互联网法院起诉» s = .yes ∧
    paragraph_9647.scope .user .permission .«向广州互联网法院起诉» s = .yes ∧
    paragraph_11502.scope .user .permission .«向被告住所地有管辖权法院起诉» s = .yes ∧
    paragraph_12122.scope .user .permission .«向被告住所地有管辖权法院起诉» s = .yes ∧
    paragraph_10424.scope .user .permission .«向被告住所地有管辖权法院起诉» s = .yes := by
  decide +kernel

end Lean4Terms.Analysis.Alibaba.QuarkHistory
