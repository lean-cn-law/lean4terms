import Lean4Terms.Corporations.Alibaba.Quark.CN.ScanMembership.Effective20241203Hb85f4366.Agreement
import Lean4Terms.Corporations.Alibaba.Quark.CN.ScanRenewal.Effective20250924H20d032ba.Agreement
import Lean4Terms.Corporations.Alibaba.QuarkScan.CN.Services.Effective20230721Hc304ca87.Agreement
import Lean4Terms.Corporations.Alibaba.Quark.CN.Closure.Effective20250926Hf6301d5a.Agreement
import Lean4Terms.Corporations.Alibaba.Quark.CN.LinkedClosure.Observed20261220H7861d406.Agreement
import Lean4Terms.Corporations.Alibaba.Quark.CN.Desktop.Effective20231215H8ec4158d.Agreement
import Lean4Terms.Corporations.Alibaba.Quark.CN.UserAgreement.Effective20261016H5943c755.Agreement

namespace Lean4Terms.Analysis.Alibaba.QuarkScannerExit
open Lean4Terms.Agreements
open Lean4Terms.Corporations.Alibaba.Quark.CN.ScanMembership.Effective20241203Hb85f4366
  (paragraph_396 paragraph_1846 paragraph_2677)
open Lean4Terms.Corporations.Alibaba.Quark.CN.ScanRenewal.Effective20250924H20d032ba
  (paragraph_245 paragraph_1896 paragraph_2513)
open Lean4Terms.Corporations.Alibaba.QuarkScan.CN.Services.Effective20230721Hc304ca87
  (paragraph_3438 paragraph_3234 paragraph_3349 paragraph_4098 paragraph_4275
   paragraph_3590 paragraph_4294 paragraph_4381 paragraph_4859 paragraph_1433
   paragraph_3692 paragraph_2865 paragraph_3865)
open Lean4Terms.Corporations.Alibaba.Quark.CN.Closure.Effective20250926Hf6301d5a
  (paragraph_1919)
open Lean4Terms.Corporations.Alibaba.Quark.CN.LinkedClosure.Observed20261220H7861d406
  (paragraph_2248)
open Lean4Terms.Corporations.Alibaba.Quark.CN.Desktop.Effective20231215H8ec4158d
  (paragraph_5664)
open Lean4Terms.Corporations.Alibaba.Quark.CN.UserAgreement.Effective20261016H5943c755
  (paragraph_2432 paragraph_7528)

set_option maxHeartbeats 14000000
set_option maxRecDepth 16000

theorem opposed :
    let conflict := observe [.«与所列协议冲突», .«与所列其他协议冲突»] []
    let terms := observe [.«确需退费», .«委托自动扣款已扣费», .«会员费扣款成功»]
      [.«异常价格致继续履行显失公平»]
    paragraph_396.preference .«会员冲突» conflict ⟨396, "本会员协议", "AKSV", .yes⟩ = .yes ∧
    paragraph_245.preference .«续费条款冲突» conflict ⟨245, "本续费协议", "AKSR", .yes⟩ = .yes ∧
    paragraph_396.preference .«会员冲突» conflict ⟨396, "本会员协议", "AKSV", .unknown⟩ = .unknown ∧
    paragraph_1846.scope .provider .effect .«相关费用不退» terms = .yes ∧
    paragraph_1896.scope .provider .effect .«不退已支付费用» terms = .yes ∧
    paragraph_3438.scope .provider .power .«解除并返还已付款» terms = .no := by decide +kernel

theorem price :
    let paid := observe [.«提交订单信息», .«支付成功», .«会员费扣款成功», .«合同已成立生效»,
      .«异常价格致继续履行显失公平», .«已协商一致»] [.«降价», .«促销»]
    let sale := observe [.«降价», .«取消续费成功»] [.«异常价格致继续履行显失公平»]
    paragraph_3234.scope .parties .power .«取消订单» paid = .no ∧
    paragraph_3438.scope .provider .power .«解除并返还已付款» paid = .yes ∧
    paragraph_1846.scope .provider .effect .«相关费用不退» paid = .yes ∧
    paragraph_3349.scope .provider .effect .«不提供保价或退款» sale = .yes ∧
    paragraph_3438.scope .provider .power .«解除并返还已付款» sale = .no ∧
    paragraph_2513.scope .user .effect .«不影响当期生效权益» sale = .yes := by decide +kernel

def normal (other : Truth) : Evidence
  | .«用户申请» | .«审核通过» | .«账号正常» | .«无纠纷争议» | .«无机关限制»
  | .«无未完成交易» | .«无余额» | .«无未到期服务权益» | .«无因注销而生纠纷»
  | .«申请注销» => .yes
  | .«财产权益未处理» => .no
  | .«有其他可能影响注销情况» => other
  | _ => .unknown

theorem residual (other : Truth) :
    let s := normal other
    paragraph_4098.scope .user .permission .«注销账号» s .otherPresent = other ∧
    paragraph_4098.scope .user .permission .«注销账号» s .otherAbsent = invert other ∧
    paragraph_4275.scope .user .effect .«满足其他条件» s .otherAbsent = invert other ∧
    paragraph_1919.scope .user .effect .«视为自愿放弃财产权» s = .no := by
  cases other <;> decide +kernel

theorem unresolved :
    let current := observe [.«申请注销», .«取消续费成功», .«财产权益未处理»] [.«无未到期服务权益»]
    let held := observe [.«注销中», .«涉及纠纷争议»] []
    let ended := observe [.«注销完成», .«服务终止»] [.«法定期限届满»]
    paragraph_3590.scope .provider .effect .«夸克账号关联会员资产且独立端和频道共享» current = .yes ∧
    paragraph_2248.scope .user .effect .«不影响当期生效权益» current = .yes ∧
    paragraph_1919.scope .user .effect .«视为自愿放弃财产权» current = .yes ∧
    paragraph_4098.scope .user .permission .«注销账号» current .otherPresent = .no ∧
    paragraph_4098.scope .user .permission .«注销账号» current .otherAbsent = .no ∧
    paragraph_4294.scope .provider .power .«无须另同意中止或终止注销» held = .yes ∧
    paragraph_4381.scope .provider .effect .«删除或匿名且无法恢复» ended = .no ∧
    paragraph_4859.scope .provider .power .«永久删除服务器数据» ended = .yes ∧
    paragraph_5664.scope .provider .power .«永久删除服务器数据» ended = .yes := by
  decide +kernel

theorem files :
    let s := observe [.«使用扫描王», .«登录夸克账号», .«同意导入», .«上传至服务端»,
      .«收到授权异议», .«误删本机信息致丢失»] [.«使用扫描王生成式图片处理»]
    paragraph_1433.scope .user .permission .«不可转让可撤销非排他使用软件服务» s = .yes ∧
    paragraph_2432.scope .user .permission .«个人不可转让不可撤销非排他使用软件» s = .yes ∧
    paragraph_3692.scope .provider .effect .«导入信息存储到夸克服务器» s = .yes ∧
    paragraph_2865.scope .provider .permission .«将内容用于模型训练» s .onlyImageEdits = .no ∧
    paragraph_2865.scope .provider .permission .«将内容用于模型训练» s .anyServerUpload = .yes ∧
    paragraph_2865.scope .provider .duty .«及时处理» s = .yes ∧
    paragraph_7528.scope .provider .permission .«将内容用于模型训练» s = .unknown ∧
    paragraph_2677.scope .user .ban .«超出私人非商业用途使用会员产出» s = .yes ∧
    paragraph_3865.scope .provider .disclaimer .«成功恢复保证» s = .yes := by decide +kernel

end Lean4Terms.Analysis.Alibaba.QuarkScannerExit
