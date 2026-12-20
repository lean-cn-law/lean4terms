import Lean4Terms.Corporations.Alibaba.Quark.CN.Accounting.Effective20230606Hec62e29c.Agreement
import Lean4Terms.Corporations.Alibaba.Quark.CN.Engineering.Effective20230606Hb8ded434.Agreement
import Lean4Terms.Corporations.Alibaba.QuarkDrive.CN.Services.Effective20251028He257f084.Agreement
import Lean4Terms.Corporations.Alibaba.QuarkDrive.CN.Desktop.Effective20260130H51e936a1.Agreement
import Lean4Terms.Corporations.Alibaba.Quark.CN.Document.Effective20230606Hd802a03d.Agreement
import Lean4Terms.Corporations.Alibaba.Quark.CN.Course.Effective20230606H110251ae.Agreement
import Lean4Terms.Corporations.Alibaba.Quark.CN.Learning.Effective20230606H532d2f9b.Agreement
import Lean4Terms.Corporations.Alibaba.Quark.CN.LearningMembership.Effective20230606H8bf8a5a4.Agreement
import Lean4Terms.Corporations.Alibaba.Quark.CN.UserAgreement.Effective20261016H5943c755.Agreement

namespace Lean4Terms.Analysis.Alibaba.QuarkStudyFiles
open Lean4Terms.Agreements
open Lean4Terms.Corporations.Alibaba.Quark.CN.Accounting.Effective20230606Hec62e29c
  (paragraph_1087 paragraph_1448 paragraph_2350)
open Lean4Terms.Corporations.Alibaba.Quark.CN.Engineering.Effective20230606Hb8ded434
  (paragraph_1162 paragraph_1532 paragraph_2452)
open Lean4Terms.Corporations.Alibaba.QuarkDrive.CN.Services.Effective20251028He257f084
  (paragraph_1820)
open Lean4Terms.Corporations.Alibaba.QuarkDrive.CN.Desktop.Effective20260130H51e936a1
  (paragraph_6843)
open Lean4Terms.Corporations.Alibaba.Quark.CN.Document.Effective20230606Hd802a03d
  (paragraph_1206 paragraph_1609)
open Lean4Terms.Corporations.Alibaba.Quark.CN.Course.Effective20230606H110251ae
  (paragraph_1272 paragraph_1613 paragraph_1138)
open Lean4Terms.Corporations.Alibaba.Quark.CN.Learning.Effective20230606H532d2f9b
  (paragraph_1461 paragraph_948 paragraph_1036)
open Lean4Terms.Corporations.Alibaba.Quark.CN.LearningMembership.Effective20230606H8bf8a5a4
  (paragraph_5185 paragraph_5666 paragraph_3088 paragraph_4533 paragraph_4287)
open Lean4Terms.Corporations.Alibaba.Quark.CN.UserAgreement.Effective20261016H5943c755
  (paragraph_7068)

set_option maxHeartbeats 14000000
set_option maxRecDepth 16000

/-- Independent purchases under either of two question-bank contracts.
    Actual local/cloud copies are tracked separately. -/
def copies (localFile cloudFile : Truth) : Evidence
  | .«购买付费内容» => .yes
  | .«三年有效期内存至本地» => localFile
  | .«三年有效期内存至网盘» => cloudFile
  | _ => .unknown

theorem locations (l c : Truth) :
    let s := copies l c
    paragraph_1087.scope .user .permission .«在本地永久使用» s = l ∧
    paragraph_1162.scope .user .permission .«在本地永久使用» s = l ∧
    paragraph_1087.scope .user .permission .«在网盘永久使用» s = c ∧
    paragraph_1162.scope .user .permission .«在网盘永久使用» s = c := by
  cases l <;> cases c <;> decide +kernel

theorem service :
    let s := observe [.«购买付费内容», .«三年有效期内存至网盘», .«冻结超一月», .«服务终止»]
      [.«指定方式申请解冻», .«三年有效期内存至本地», .«严重违反网盘协议»]
    paragraph_1087.scope .user .permission .«在网盘永久使用» s = .yes ∧
    paragraph_1162.scope .user .permission .«在本地永久使用» s = .no ∧
    paragraph_1448.scope .user .possibility .«版权到期无法继续在线打开» s = .yes ∧
    paragraph_1532.scope .user .possibility .«版权到期无法继续在线打开» s = .yes ∧
    paragraph_1820.scope .provider .effect .«回收存储容量» s = .yes ∧
    paragraph_6843.scope .user .possibility .«资产消失无法恢复» s = .yes ∧
    paragraph_2350.scope .user .ban .«超出本人学习使用已购内容» s = .yes ∧
    paragraph_2452.scope .user .effect .«购买不转移知识产权» s = .yes := by decide +kernel

theorem courses :
    let s := observe [.«购买付费内容», .«公司事先书面许可», .«有独立单项或子服务规定»] []
    paragraph_1206.scope .user .advice .«及时存本地或网盘» s = .yes ∧
    paragraph_1272.scope .user .advice .«及时存本地或网盘» s = .unknown ∧
    paragraph_1609.scope .anyone .ban .«任意下载复制改编传播等超范围使用» s = .yes ∧
    paragraph_1613.scope .anyone .ban .«任意下载复制改编传播等超范围使用» s = .yes ∧
    paragraph_1461.scope .anyone .ban .«任意下载复制含录屏翻录改编课程等超范围使用» s = .no ∧
    paragraph_5185.scope .anyone .ban .«任意下载复制含录屏翻录改编课程等超范围使用» s = .no ∧
    paragraph_5666.scope .user .ban .«复制下载上传修改编目翻译发行开发转让销售展示传播已购会员内容» s = .yes ∧
    paragraph_3088.scope .provider .priority .«期限规则» s = .yes := by decide +kernel

theorem separate :
    let s := observe [.«特价课», .«优惠课程购买成功», .«不满意付费服务», .«使用人工智能类服务»,
      .«使用学习会员服务过程中产生知识产权», .«遵约守法»] []
    paragraph_948.scope .user .permission .«联系客服处理» s = .no ∧
    paragraph_1036.scope .provider .effect .«不退款» s = .yes ∧
    paragraph_4533.scope .provider .effect .«不退款» s = .yes ∧
    paragraph_1138.scope .user .permission .«联系客服处理» s = .yes ∧
    paragraph_1138.scope .user .effect .«付费内容不退换且无法转移» s = .yes ∧
    paragraph_4287.scope .provider .effect .«享有全部商业性权利» s = .yes ∧
    paragraph_5666.scope .user .ban .«用会员内容片段作衍生创作贺卡屏保桌面教学研究商业开发推广» s = .yes ∧
    paragraph_7068.scope .user .effect .«输入输出权益归用户或依法享权人» s = .yes := by
  decide +kernel

end Lean4Terms.Analysis.Alibaba.QuarkStudyFiles
