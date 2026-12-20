import Lean4Terms.Corporations.Alibaba.Zaodian.CN.Services.Effective20250916H238c6fb3.Agreement
import Lean4Terms.Corporations.Alibaba.Zaodian.CN.Privacy.Observed20261220Hd6cf55fa.Agreement
import Lean4Terms.Corporations.Alibaba.Quark.CN.LinkedClosure.Observed20261220H7861d406.Agreement
import Lean4Terms.Corporations.Alibaba.Quark.CN.Closure.Effective20250926Hf6301d5a.Agreement
import Lean4Terms.Corporations.Alibaba.Quark.CN.Infringement.Observed20261220Hee89c6c5.Agreement
import Lean4Terms.Corporations.Alibaba.Zaodian.CN.Use.Observed20261220H4b7998cd.Agreement
import Lean4Terms.Corporations.Alibaba.Quark.CN.Intelligence.Observed20261220H73f5112e.Agreement
import Lean4Terms.Corporations.Alibaba.QuarkDrive.CN.Services.Effective20251028He257f084.Agreement
import Lean4Terms.Corporations.Alibaba.QuarkDrive.CN.Desktop.Effective20260130H51e936a1.Agreement

namespace Lean4Terms.Analysis.Alibaba.ZaodianReview
open Lean4Terms.Agreements
open Lean4Terms.Corporations.Alibaba.Zaodian.CN.Services.Effective20250916H238c6fb3
  (paragraph_2216 paragraph_2720 paragraph_13653 paragraph_13330 paragraph_3844
   paragraph_2538 paragraph_6403 paragraph_11441)
open Lean4Terms.Corporations.Alibaba.Zaodian.CN.Privacy.Observed20261220Hd6cf55fa
  (paragraph_8894 paragraph_8929)
open Lean4Terms.Corporations.Alibaba.Quark.CN.LinkedClosure.Observed20261220H7861d406
  (paragraph_2384)
open Lean4Terms.Corporations.Alibaba.Quark.CN.Closure.Effective20250926Hf6301d5a
  (paragraph_2355)
open Lean4Terms.Corporations.Alibaba.Quark.CN.Infringement.Observed20261220Hee89c6c5
  (paragraph_617 paragraph_804 paragraph_3357 paragraph_3539 paragraph_3574
   paragraph_3733 paragraph_3840)
open Lean4Terms.Corporations.Alibaba.Zaodian.CN.Use.Observed20261220H4b7998cd
  (paragraph_10287 paragraph_10184 paragraph_3770 paragraph_10073 paragraph_1742
   paragraph_2148 paragraph_9955 paragraph_9790)
open Lean4Terms.Corporations.Alibaba.Quark.CN.Intelligence.Observed20261220H73f5112e
  (paragraph_12357 paragraph_12460 paragraph_12655 paragraph_12677)
open Lean4Terms.Corporations.Alibaba.QuarkDrive.CN.Services.Effective20251028He257f084
  (paragraph_5462 paragraph_5517)
open Lean4Terms.Corporations.Alibaba.QuarkDrive.CN.Desktop.Effective20260130H51e936a1
  (paragraph_5407 paragraph_5461)

set_option maxHeartbeats 14000000
set_option maxRecDepth 16000

theorem linked :
    let s := observe [.«使用造点», .«本人账号», .«收到注销申请», .«已提交注销申请»]
      [.«账号注销删除», .«主动注销完成», .«无法自助注销»]
    paragraph_2216.scope .user .duty .«用手机号注册核验登录夸克并遵守账号规则» s = .yes ∧
    paragraph_2720.needs.contains "夸克账号注销协议@AKX" = true ∧
    paragraph_2720.scope .provider .duty .«及时处理» s = .yes ∧
    paragraph_2720.scope .provider .duty .«删除或匿名化账号内信息» s = .no ∧
    paragraph_8894.scope .user .permission .«头像账户申诉注销安全下提交注销申请» s = .yes ∧
    paragraph_8929.scope .user .permission .«联系客服申请注销» s = .no ∧
    paragraph_2384.scope .provider .duty .«提供十四自然日锁定期» s = .yes ∧
    paragraph_2355.scope .provider .duty .«提供七自然日锁定期» s = .yes := by decide +kernel

theorem intake :
    let s := observe [.«其他业务侵权投诉», .«应用内发现侵害自身权利内容», .«认为被侵权»,
      .«认为产品可能侵权», .«提交书面通知»]
      [.«夸克网盘», .«夸克搜索», .«夸克图片», .«夸克日报», .«不认可处理结果»]
    paragraph_617.scope .provider .effect .«侵权平台支持投诉» s = .no ∧
    paragraph_617.scope .user .duty .«经我的设置客服咨询反馈» s = .yes ∧
    paragraph_804.scope .user .permission .«邮寄合规书面投诉及纸质证明» s = .yes ∧
    paragraph_10287.scope .user .permission .«通过生成图片上方举报按钮选择理由投诉» s = .yes ∧
    paragraph_10184.scope .user .permission .«应用内经我的设置客服中心按模块描述问题上传图片留联系方式投诉»
      s = .unknown ∧
    paragraph_13653.scope .user .permission .«移动或PC个人中心设置客服及PC积分明细客服反馈» s = .yes ∧
    paragraph_12357.scope .user .permission .«依指引和本协议反馈» s = .yes ∧
    paragraph_12460.scope .user .permission .«依指引和本协议反馈» s = .no ∧
    paragraph_12655.scope .user .duty .«列涉嫌侵权内容网络具体位置» s = .yes ∧
    paragraph_12677.scope .user .duty .«声明信息真实准确完整并承担全部法律责任» s = .yes := by
  decide +kernel

/-- For the same content, address the drive's uploader and the complaint
    platform separately. The uploader has received the notice. -/
def served (valid : Truth) : Evidence
  | .«允许他人访问分发上传内容» | .«收到侵权通知» | .«传制复制分享违法或侵权» => .yes
  | .«第三方合格侵权通知» | .«收到符合指引的投诉通知» => valid
  | .«收到不合格通知» => invert valid
  | .«有法规依据» | .«已补正» => .no
  | _ => .unknown

theorem review (valid : Truth) :
    let s := served valid
    paragraph_5462.scope .user .duty .«立即删除或禁访并同时联系通知人» s .noticeAsReceived = .yes ∧
    paragraph_5462.scope .user .duty .«立即删除或禁访并同时联系通知人» s .validNoticeOnly = valid ∧
    paragraph_5407.scope .user .duty .«立即删除或禁访并同时联系通知人» s .noticeAsReceived = .yes ∧
    paragraph_5407.scope .user .duty .«立即删除或禁访并同时联系通知人» s .validNoticeOnly = valid ∧
    paragraph_5461.scope .provider .power .«独立判断屏蔽断链冻结访问限号或限制功能等» s = valid ∧
    paragraph_5517.scope .provider .power .«独立判断屏蔽断链冻结访问限号或限制功能等» s = valid ∧
    paragraph_3357.scope .provider .duty .«尽快依法删除断链等必要处理» s = valid ∧
    paragraph_3539.scope .provider .power .«暂不处理» s = invert valid := by
  cases valid <;> decide +kernel

theorem notProven :
    let s := observe [.«允许他人访问分发上传内容», .«收到侵权通知», .«第三方合格侵权通知»,
      .«收到符合指引的投诉通知»] [.«有法规依据»]
    paragraph_5462.scope .user .duty .«立即删除或禁访并同时联系通知人» s .validNoticeOnly = .yes ∧
    paragraph_3357.scope .provider .duty .«尽快依法删除断链等必要处理» s = .yes ∧
    paragraph_5517.scope .provider .power .«独立判断屏蔽断链冻结访问限号或限制功能等» s = .unknown ∧
    paragraph_5461.scope .provider .power .«独立判断屏蔽断链冻结访问限号或限制功能等» s = .unknown := by
  decide +kernel

theorem appeal :
    let s := observe [.«有理由确信明显侵权», .«网络用户依法提交反通知», .«收到申诉»,
      .«认为被处置内容未侵权», .«收到投诉举报», .«上传涉及侵犯他人知识产权内容»,
      .«不认可处理结果»] [.«有证据证明反复侵权»]
    paragraph_3574.scope .provider .power .«不预告直接处理内容» s = .yes ∧
    paragraph_3574.scope .provider .power .«随时停服含取消资格» s = .no ∧
    paragraph_3733.scope .provider .duty .«转送反通知» s = .yes ∧
    paragraph_3840.scope .otherUser .permission .«经指定邮箱申诉恢复链接或账号» s = .yes ∧
    paragraph_3840.scope .provider .duty .«依法及时处理» s (toward := some .otherUser) = .yes ∧
    paragraph_13330.scope .provider .noDuty .«基于该权力承诺审核处理» s = .yes ∧
    paragraph_3770.scope .provider .duty .«依现行法律法规处理» s = .yes ∧
    paragraph_10073.scope .provider .duty .«依法处理投诉举报» s = .yes ∧
    paragraph_12460.scope .user .permission .«依指引和本协议反馈» s = .yes := by decide +kernel

def lesson (masked : Truth) : Evidence
  | .«帮助提升特定问题认知» | .«发布血腥内容» => .yes
  | .«已适当打码» => masked
  | _ => .unknown

theorem masking (masked : Truth) :
    let s := lesson masked
    paragraph_1742.scope .user .ban .«恐怖暴力血腥高危险危害身心健康内容» s .common .publish = .yes ∧
    paragraph_3844.scope .user .ban .«血腥惊悚残忍等致身心不适» s .common .publish = .yes ∧
    paragraph_2148.scope .user .permission .«发布血腥内容» s .purposeSuffices = .yes ∧
    paragraph_2148.scope .user .permission .«发布血腥内容» s .maskingFirst = masked ∧
    paragraph_2148.scope .user .duty .«适当打码» s = .yes := by
  cases masked <;> decide +kernel

theorem continuedRisk :
    let s := observe [.«继续使用存在较大风险»] [.«经用户投诉或平台发现»,
      .«有理由认为非初始注册人», .«有合理理由认为非注册者使用», .«违反平台规则»,
      .«有合理理由认为违反或可能违反约定», .«协议终止»]
    paragraph_9955.scope .provider .power .«立即暂停或终止服务并可无限期禁用账号»
      s .bothNeedReport = .no ∧
    paragraph_9955.scope .provider .power .«立即暂停或终止服务并可无限期禁用账号»
      s .riskIndependent = .yes ∧
    paragraph_9790.scope .provider .power .«封禁冻结或暂停部分服务» s = .no ∧
    paragraph_2538.scope .provider .power .«暂停或终止账号服务» s = .no ∧
    paragraph_6403.scope .provider .power .«不预告终止全部或部分服务并追责» s = .no ∧
    paragraph_11441.scope .provider .noDuty .«向用户或指定第三方披露账户信息» s = .no := by
  decide +kernel

end Lean4Terms.Analysis.Alibaba.ZaodianReview
