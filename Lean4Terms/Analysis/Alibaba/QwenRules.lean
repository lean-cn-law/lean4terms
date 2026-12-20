import Lean4Terms.Corporations.Alibaba.Qwen.CN.Services.Effective20260327H37907393.Agreement
import Lean4Terms.Corporations.Alibaba.Qwen.US.Services.Effective20260910Hfa721aaa.Agreement
import Lean4Terms.Corporations.Alibaba.Qwen.CN.Usage.Observed20261220H1b956f02.Agreement
import Lean4Terms.Corporations.Alibaba.Qwen.US.Usage.Effective20260908Hee9d74a1.Agreement
import Lean4Terms.Corporations.Alibaba.Qwen.CN.Privacy.Effective20261217Hc0129787.Agreement
import Lean4Terms.Corporations.Alibaba.Qwen.US.PreviousServices.Effective20260206H5070d066.Agreement
import Lean4Terms.Corporations.Alibaba.Qwen.US.Privacy.Effective20261217H6294bd3c.Agreement

namespace Lean4Terms.Analysis.Alibaba.QwenRules
open Lean4Terms.Agreements
open Lean4Terms.Corporations.Alibaba.Qwen.CN.Services.Effective20260327H37907393
  (paragraph_3019 paragraph_4382 paragraph_9916 paragraph_10356 paragraph_11452
   paragraph_10823 paragraph_3351 paragraph_11146 paragraph_11694)
open Lean4Terms.Corporations.Alibaba.Qwen.US.Services.Effective20260910Hfa721aaa
  (paragraph_36624 paragraph_23325 paragraph_23117 paragraph_23231 paragraph_23458
   paragraph_1173 paragraph_7426)
open Lean4Terms.Corporations.Alibaba.Qwen.CN.Usage.Observed20261220H1b956f02
  (paragraph_2356)
open Lean4Terms.Corporations.Alibaba.Qwen.US.Usage.Effective20260908Hee9d74a1
  (paragraph_7424 paragraph_2168 paragraph_1086)
open Lean4Terms.Corporations.Alibaba.Qwen.CN.Privacy.Effective20261217Hc0129787
  (paragraph_14343 paragraph_15149 paragraph_12828 paragraph_12928 paragraph_12213
   paragraph_15232)
open Lean4Terms.Corporations.Alibaba.Qwen.US.PreviousServices.Effective20260206H5070d066
  (paragraph_12967 paragraph_1185)
open Lean4Terms.Corporations.Alibaba.Qwen.US.Privacy.Effective20261217H6294bd3c
  (paragraph_2288 paragraph_14740)

set_option maxHeartbeats 14000000
set_option maxRecDepth 16000

/-- Only a conditional comparison of clauses. Neither language version
    is used to supply the other version's missing facts. -/
def caseFile (established : Truth) : Evidence
  | .«经举报» | .«认为执行错误» | .«收到申诉» | .«认为账号误停或误终止» => .yes
  | .«违反使用政策» => established
  | _ => .unknown

theorem appeal (established : Truth) :
    let s := caseFile established
    paragraph_3019.scope .parties .effect .«隐私使用政策模块条款及单独规则组成协议并同效» s = .yes ∧
    paragraph_36624.scope .parties .effect .«使用政策模块条款及单独规则组成协议并同效» s = .yes ∧
    paragraph_2356.scope .provider .duty .«暂停或拒绝相关账号继续访问» s = established ∧
    paragraph_7424.scope .provider .power .«暂停或拒绝相关账号继续访问» s = established ∧
    paragraph_7424.scope .provider .duty .«暂停或拒绝相关账号继续访问» s = .unknown ∧
    paragraph_2356.scope .user .permission .«经服务邮箱申诉» s = .yes ∧
    paragraph_7424.scope .user .permission .«提交申诉» s = .yes ∧
    paragraph_2356.scope .provider .effort .«尽力改进服务» s = .yes ∧
    paragraph_7424.scope .provider .effort .«尽力纠错» s = .yes ∧
    paragraph_23325.scope .user .permission .«经客服邮箱申诉» s = .yes ∧
    paragraph_23117.scope .provider .power .«无须预告暂停终止访问或删号» s = .unknown := by
  cases established <;> decide +kernel

theorem reach :
    let s := observe [.«注册或创建后长期未登录», .«数据异常», .«名下至少一账号违反本协议»,
      .«针对个别违规的停服», .«自行认定使用或致己方用户他人风险损害»]
      [.«需要停运», .«决定停服»]
    let service := observe [.«需要停运», .«停止运营», .«决定停服»] [.«针对个别违规的停服»]
    paragraph_4382.scope .provider .power .«回收账号» s = .yes ∧
    paragraph_9916.scope .user .permission .«合理解释» s = .yes ∧
    paragraph_10356.scope .provider .power .«取消部分或全部账号» s = .unknown ∧
    paragraph_11452.scope .provider .duty .«依十四条提前通知» s = .no ∧
    paragraph_11452.scope .provider .duty .«依十四条提前通知» service = .yes ∧
    paragraph_14343.scope .provider .duty .«逐一通知或公告» service = .yes ∧
    paragraph_23231.scope .provider .power .«无须预告暂停终止访问或删号» s = .yes ∧
    paragraph_23458.scope .provider .duty .«提供通知» s = .no ∧
    paragraph_23458.scope .provider .duty .«提供通知» service = .yes ∧
    paragraph_12967.scope .provider .duty .«提供通知» service = .yes := by decide +kernel

theorem stricter :
    let s := observe [.«已满十八岁», .«有意要求必要处理», .«已提交敏感数据»] [.«达到当地同意年龄»]
    paragraph_1173.scope .user .duty .«至少十八且满足当地同意年龄» s = .yes ∧
    paragraph_2168.scope .user .effect .«满足使用年龄» s .minimumEither = .yes ∧
    paragraph_2168.scope .user .effect .«满足使用年龄» s .higherAge = .no ∧
    paragraph_1185.scope .user .duty .«注册使用满十八岁» s = .yes ∧
    paragraph_7426.scope .user .duty .«保证不侵权且不含密钥访问凭证等敏感数据» s = .yes ∧
    paragraph_2288.scope .user .ban .«提交上传自己或他人健康证件财务精准定位种族生物识别等敏感数据» s = .no ∧
    paragraph_1086.scope .user .ban .«本人或他人敏感个人信息» s .common .input = .yes ∧
    paragraph_14740.scope .provider .effect .«按输入含提示处理» s = .yes := by decide +kernel

theorem rights :
    let s := observe [.«重大变更», .«电子书面通知», .«发送成功», .«反对已生效变更»,
      .«自生效日起停用», .«已提交注销申请», .«不满意答复»]
      [.«生效前明示不接受», .«已主动注销», .«协商不成»]
    let later := observe [.«已主动注销», .«信息已删», .«备份未清除未匿名化»] [.«技术上难删除»]
    paragraph_10823.scope .provider .effect .«视为送达» s = .yes ∧
    paragraph_15149.scope .provider .duty .«更显著通知再次告知并依法征同意» s = .yes ∧
    paragraph_3351.scope .user .effect .«变更不生效力» s = .yes ∧
    paragraph_11146.scope .user .power .«终止本协议» s = .no ∧
    paragraph_12828.scope .provider .duty .«提交后十五日内处理完成» s = .yes ∧
    paragraph_12928.scope .provider .duty .«停止提供产品服务» s = .no ∧
    paragraph_12928.scope .provider .duty .«依法删除或匿名化» later = .yes ∧
    paragraph_12213.scope .provider .duty .«安全存储限制进一步处理» later = .yes ∧
    paragraph_11694.scope .parties .permission .«向公司住所地有管辖权法院起诉» s = .no ∧
    paragraph_15232.scope .user .permission .«向被告住所地有管辖权法院起诉» s = .yes := by decide +kernel

end Lean4Terms.Analysis.Alibaba.QwenRules
