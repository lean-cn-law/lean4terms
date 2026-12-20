import Lean4Terms.Corporations.Alibaba.Accio.CN.Terms.Observed20261220H7be39ebc.Agreement
import Lean4Terms.Corporations.Alibaba.Accio.CN.AgentHub.Updated20260709H1929f1ce.Agreement
import Lean4Terms.Corporations.Alibaba.Accio.CN.AgentHubPrivacy.Effective20260716H6bf1ec61.Agreement

namespace Lean4Terms.Analysis.Alibaba.AccioHubExit
open Lean4Terms.Agreements
open Lean4Terms.Corporations.Alibaba.Accio.CN.Terms.Observed20261220H7be39ebc
  (paragraph_810 paragraph_9341 paragraph_1107 paragraph_3880 paragraph_1264)
open Lean4Terms.Corporations.Alibaba.Accio.CN.AgentHub.Updated20260709H1929f1ce
  (paragraph_3024 paragraph_1122 paragraph_705 paragraph_1438 paragraph_2240
   paragraph_2270 paragraph_2291 paragraph_2312 paragraph_2873 paragraph_2937
   paragraph_5950 paragraph_6020 paragraph_5634 paragraph_2748 paragraph_3698
   paragraph_3863 paragraph_5484 paragraph_5695)
open Lean4Terms.Corporations.Alibaba.Accio.CN.AgentHubPrivacy.Effective20260716H6bf1ec61
  (paragraph_1027 paragraph_3948 paragraph_3991 paragraph_2606 paragraph_4502
   paragraph_1341)

set_option maxHeartbeats 14000000
set_option maxRecDepth 16000

/-- Availability of a Work account is distinct from permission to
    register it, to make commercial use and to publish a skill. -/
theorem accessPaths :
    let personal := observe [.«个人用户», .«办理实名»] [.«企业或专业身份», .«商业用途»,
      .«持有工作端账号», .«已实名»]
    let work := observe [.«企业或专业身份», .«企业或企业代表», .«商业用途», .«使用Hub»,
      .«已实名», .«持有工作端账号»] [.«平台书面同意»]
    paragraph_810.scope .user .ban .«接受条款» personal = .yes ∧
    paragraph_3024.scope .user .duty .«提供真实姓名证件号码联系并通过验证» personal = .yes ∧
    paragraph_1122.scope .user .permission .«浏览Hub内容» personal = .yes ∧
    paragraph_705.scope .user .effect .«无法正常使用Hub服务» personal = .yes ∧
    paragraph_1027.scope .user .effect .«无法正常使用Hub服务» personal = .yes ∧
    paragraph_9341.scope .user .ban .«使用产品» work = .no ∧
    paragraph_1107.scope .user .duty .«另遵Hub条款» work = .yes ∧
    paragraph_1122.scope .user .ban .«上传或发布技能» work = .no ∧
    paragraph_1438.scope .user .ban .«商用Hub服务» work = .yes := by decide +kernel

def grantEnds (reused hold technical : Truth) : Truth :=
  let s : Evidence := fun
    | .«用户已删除相关内容» => .yes
    | .«他人已合法引用或使用» => reused
    | .«依法须继续保留» => hold
    | .«技术上需要合理删除时间» => technical
    | _ => .unknown
  paragraph_2240.scope .parties .effect .«本款许可终止» s

theorem exceptions (a b c : Truth) :
    grantEnds a b c = invert (either a (either b c)) ∧
    grantEnds .no .no .no = .yes ∧
    grantEnds .no .no .unknown = .unknown ∧
    grantEnds .yes .no .no = .no ∧
    (let s := observe [.«以提交同步授权访问等方式提供内容», .«直接间接有利平台运营服务或用户业务»,
      .«法律允许», .«上传内容», .«上传技能», .«用户已删除相关内容», .«他人已合法引用或使用»]
      [.«依法须继续保留», .«技术上需要合理删除时间»]
     paragraph_2270.scope .parties .effect .«属许可终止例外» s = .yes ∧
     paragraph_2291.scope .parties .effect .«属许可终止例外» s = .no ∧
     paragraph_2312.scope .parties .effect .«属许可终止例外» s = .no ∧
     paragraph_2873.scope .user .effect .«同意授予第四条第二款许可» s = .yes ∧
     paragraph_2937.scope .provider .permission .«在平台展示推荐» s = .yes ∧
     paragraph_3880.scope .provider .permission .«全球永久免费不可撤销多层再许可» s = .yes ∧
     paragraph_1264.scope .parties .priority .«仅有关服务功能优先附加协议» s = .unknown) := by
  refine ⟨?_, by decide +kernel⟩
  cases a <;> cases b <;> cases c <;> decide +kernel

theorem afterClosing :
    let s := observe [.«用户已注销账户», .«协议终止», .«提交反馈», .«受托实名验证», .«验证完成»]
      [.«他人已合法引用或使用», .«依法须继续保留», .«技术上需要合理删除时间»]
    paragraph_5950.scope .user .power .«通过账户注销随时终止协议» s = .yes ∧
    paragraph_6020.scope .user .duty .«立即停止使用» s = .yes ∧
    paragraph_6020.scope .parties .effect .«依性质存续条款继续有效含知产免责赔偿争议» s = .yes ∧
    paragraph_2240.scope .parties .effect .«本款许可终止» s = .yes ∧
    paragraph_5634.scope .provider .permission .«免版税使用反馈改进平台开发相关产品服务» s = .yes ∧
    paragraph_3948.scope .user .permission .«注销撤回全部持续收集授权» s = .yes ∧
    paragraph_3991.scope .provider .duty .«依法删除或匿名化个人信息» s = .yes ∧
    paragraph_2606.scope .group .duty .«遵守安全规定并验证后留六个月删除» s = .yes ∧
    paragraph_4502.scope .provider .ban .«超目的必要期限留存» s = .unknown := by decide +kernel

theorem appeal :
    let s := observe [.«上传技能», .«含开源组件», .«上传管理或使用技能智能体», .«审核通过»,
       .«因投诉下架删除技能», .«提交反通知及证据», .«收到违规举报»]
      [.«上传技能违反协议», .«上传技能违法»]
    paragraph_2748.scope .user .duty .«确保合规且文档标明组件及许可» s = .yes ∧
    paragraph_1341.scope .provider .effect .«收上传修改下载访问操作供运行追溯» s = .yes ∧
    paragraph_3698.scope .provider .power .«随时任意理由下架删除限制访问» s = .yes ∧
    paragraph_3863.scope .provider .power .«下架删除违规技能» s = .no ∧
    paragraph_5484.scope .provider .duty .«在合理期限内审查» s = .yes ∧
    paragraph_5695.scope .user .permission .«提交反通知及不侵权证据» s = .yes ∧
    paragraph_5695.scope .provider .power .«决定是否恢复» s = .yes ∧
    paragraph_5695.scope .provider .duty .«决定是否恢复» s = .unknown := by decide +kernel

end Lean4Terms.Analysis.Alibaba.AccioHubExit
