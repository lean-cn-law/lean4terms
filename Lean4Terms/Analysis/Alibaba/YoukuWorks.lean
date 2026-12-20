import Lean4Terms.Corporations.Alibaba.Youku.CN.Services.Effective20261021H9b5247c8.Agreement
import Lean4Terms.Corporations.Alibaba.Youku.CN.Generation.Observed20261220H7e99c000.Agreement
import Lean4Terms.Corporations.Alibaba.Youku.CN.Rights.Effective20261013H2d429c9d.Agreement
import Lean4Terms.Corporations.Alibaba.Taobao.CN.LegalStatement.Effective20261007H49eebbcc.Agreement
import Lean4Terms.Corporations.Alibaba.Youku.US.Services.Effective20231116H80e5d12e.Agreement

namespace Lean4Terms.Analysis.Alibaba.YoukuWorks
open Lean4Terms.Agreements
open Lean4Terms.Corporations.Alibaba.Youku.CN.Services.Effective20261021H9b5247c8
  (paragraph_8864 paragraph_5075 paragraph_8541 paragraph_8764 paragraph_8110
   paragraph_8305 paragraph_8457 paragraph_8666 paragraph_7385 paragraph_10078)
open Lean4Terms.Corporations.Alibaba.Youku.CN.Generation.Observed20261220H7e99c000
  (paragraph_1034 paragraph_1129 paragraph_3321 paragraph_1841)
open Lean4Terms.Corporations.Alibaba.Youku.CN.Rights.Effective20261013H2d429c9d
  (paragraph_813 paragraph_660)
open Lean4Terms.Corporations.Alibaba.Taobao.CN.LegalStatement.Effective20261007H49eebbcc
  (paragraph_450 paragraph_1126)
open Lean4Terms.Corporations.Alibaba.Youku.US.Services.Effective20231116H80e5d12e
  (paragraph_12859)

set_option maxHeartbeats 14000000
set_option maxRecDepth 16000

def lifecycle (posted removed : Truth) : Evidence
  | .«属生成结果» | .«改进本服务» | .«使用人工智能生成服务» => .yes
  | .«上传内容» | .«传输内容» | .«法律另定» | .«双方另有约定»
  | .«请求平台下线该视频» => .no
  | .«发布内容» => posted
  | .«主动删除» => removed
  | _ => .unknown

theorem layers (posted removed : Truth) :
    let s := lifecycle posted removed
    paragraph_8864.scope .user .duty .«同时遵守生成规则» s = .yes ∧
    paragraph_1034.scope .user .effect .«生成结果所有权属于用户» s = .yes ∧
    paragraph_1129.scope .provider .permission .«全球永久不可撤销可转让可再许可免费非独家使用» s = .yes ∧
    paragraph_5075.scope .provider .permission .«商业开发» s = posted ∧
    paragraph_5075.scope .provider .effect .«使用许可期限永久» s = both posted (invert removed) := by
  cases posted <;> cases removed <;> decide +kernel

theorem rawInput :
    let s := observe [.«提交素材前», .«上传素材», .«上传内容», .«先行告知», .«已征求明示同意»]
      [.«属生成结果», .«双方另有约定», .«取得明示同意»]
    paragraph_1034.scope .user .duty .«保证拥有相应权利或合法获权且可用于本服务» s = .yes ∧
    paragraph_1129.scope .user .duty .«确保有权授权» s = .yes ∧
    paragraph_1129.scope .provider .permission .«全球永久不可撤销可转让可再许可免费非独家使用» s = .no ∧
    paragraph_5075.scope .provider .permission .«再授权第三方相同使用» s .consentRequested = .yes ∧
    paragraph_5075.scope .provider .permission .«再授权第三方相同使用» s .consentSecured = .no ∧
    paragraph_3321.scope .parties .priority .«生成服务» s = .unknown := by decide +kernel

theorem label :
    let request := observe [.«特定合法场景», .«已申请去显式», .«生成图片视频等文件»,
      .«属生成合成», .«风险评估», .«平台默认已加»] []
    let reuse := observe [.«后续使用无显式输出», .«使用平台或场景要求标识»] []
    paragraph_8541.scope .user .permission .«联系客服申请无显式输出» request = .yes ∧
    paragraph_8764.scope .provider .power .«暂停终止申请» request = .yes ∧
    paragraph_8110.scope .provider .duty .«自动加显式标识» request = .no ∧
    paragraph_8110.scope .provider .duty .«自动加隐式标识» request .bothMarks = .no ∧
    paragraph_8305.scope .provider .duty .«在元数据嵌入隐式标识» request = .yes ∧
    paragraph_8457.scope .user .ban .«移除遮挡篡改隐藏规避显隐标识» request = .yes ∧
    paragraph_1841.scope .user .ban .«删除篡改隐匿显隐服务标识» request = .yes ∧
    paragraph_8666.scope .user .duty .«自行依要求标识并确保最终用户知情» reuse = .yes := by
  decide +kernel

/-- Hold the external program constant and distinguish it from the
    subscriber who might permit another person to use their account. -/
def approvals (written assessed : Truth) : Evidence
  | .«事先明确书面许可» => written
  | .«完成必要安全合规评估» => assessed
  | .«第三方智能体或自动化程序» => .yes
  | _ => .unknown

theorem twoApprovals (written assessed : Truth) :
    let s := approvals written assessed
    paragraph_813.scope .external .ban .«访问调用操作产品服务» s = invert (both written assessed) ∧
    paragraph_450.scope .external .ban .«访问调用或操作平台产品服务» s = invert (both written assessed) ∧
    paragraph_813.scope .external .permission .«访问调用操作产品服务» s = .unknown ∧
    paragraph_7385.scope .user .ban .«自动化接入平台或收集处理内容» s .common .allow = .yes := by
  cases written <;> cases assessed <;> decide +kernel

theorem complaints :
    let s := observe [.«权利人认为被侵权», .«权利人认为侵权», .«发现可能版权侵权»,
      .«认为内容侵权»] [.«收到权利人合格通知»]
    let sent := observe [.«收到权利人合格通知»] []
    paragraph_10078.scope .user .advice .«依声明告知平台» s = .yes ∧
    paragraph_12859.scope .user .advice .«依知识产权政策通知平台» s = .yes ∧
    paragraph_660.scope .user .permission .«经知识产权平台投诉» s = .yes ∧
    paragraph_1126.scope .anyone .permission .«经阿里知识产权保护平台投诉» s = .yes ∧
    paragraph_660.scope .provider .duty .«依法依规及时处理» s = .no ∧
    paragraph_660.scope .provider .duty .«依法依规及时处理» sent = .yes ∧
    paragraph_1126.scope .provider .duty .«依法依规及时处理» sent = .yes := by decide +kernel

end Lean4Terms.Analysis.Alibaba.YoukuWorks
