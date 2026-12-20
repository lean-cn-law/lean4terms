import Lean4Terms.Corporations.Alibaba.AlibabaCloud.US.ProductTerms.Updated20261216Hde6bfc30.Agreement
import Lean4Terms.Corporations.Alibaba.AlibabaCloud.US.Membership.Updated20260910Hce079a7c.Agreement
import Lean4Terms.Corporations.Alibaba.AlibabaCloud.US.DataProcessing.Updated20231129He0c0c574.Agreement
import Lean4Terms.Corporations.Alibaba.AlibabaCloud.US.Privacy.Effective20260827Hd2435eff.Agreement

namespace Lean4Terms.Analysis.Alibaba.CloudModelRoles
open Lean4Terms.Agreements
open Lean4Terms.Corporations.Alibaba.AlibabaCloud.US.ProductTerms.Updated20261216Hde6bfc30
  (paragraph_143168 paragraph_128665 paragraph_142301 paragraph_142711 paragraph_132579
   paragraph_131695 paragraph_177225 paragraph_180059 paragraph_158279 paragraph_139641
   paragraph_161960 paragraph_162221 paragraph_201214)
open Lean4Terms.Corporations.Alibaba.AlibabaCloud.US.Membership.Updated20260910Hce079a7c
  (paragraph_52604 paragraph_39680 paragraph_19468 paragraph_50920)
open Lean4Terms.Corporations.Alibaba.AlibabaCloud.US.DataProcessing.Updated20231129He0c0c574
  (paragraph_276 paragraph_3682 paragraph_4107 paragraph_13337)
open Lean4Terms.Corporations.Alibaba.AlibabaCloud.US.Privacy.Effective20260827Hd2435eff
  (paragraph_24506)

set_option maxHeartbeats 14000000
set_option maxRecDepth 16000

/-- A marketplace vendor's inference and the platform's separate
    handling of member content are two operations. The latter requires
    an independently established processor role. -/
theorem roles (processor : Truth) :
    let useCase : Evidence := fun
      | .«ModelStudio» | .«购买市场第三方推理» | .«第三方供应商市场产品» |
        .«数据保护法要求» | .«个人数据在会员内容中或由其产生» => .yes
      | .«平台作为处理者» | .«平台代客处理» => processor
      | _ => .unknown
    let vendor : Evidence := fun
      | .«平台作为处理者» => invert (paragraph_143168.scope .parties .effect
          .«对第三方推理处理的个资平台不担任处理者或控制者» useCase)
      | f => useCase f
    paragraph_128665.scope .parties .effect .«平台仅为用户并代表用户处理会员内容» useCase = .yes ∧
    paragraph_142301.scope .parties .effect .«会员市场增补适用» useCase = .yes ∧
    paragraph_52604.scope .provider .effect
      .«依该增补不任产品所处理个人数据的控制者或处理者» useCase = .yes ∧
    paragraph_39680.scope .parties .effect .«处理附录补充或替代会员约定» vendor = .no ∧
    paragraph_276.scope .parties .effect .«处理附录适用» vendor = .no ∧
    paragraph_276.scope .parties .effect .«处理附录适用» useCase = processor ∧
    paragraph_24506.scope .user .advice .«向作为控制者的云客户提出访问更正删除请求» useCase =
      processor := by
  cases processor <;> decide +kernel

/-- Limit the inquiry to the usage-information sharing permission.
    Both prompts and outputs are included. Other transfer rules have
    their own triggers. -/
theorem usage (first stillUsing : Truth) :
    let s : Evidence := fun
      | .«ModelStudio» | .«购买市场第三方推理» | .«选用第三方服务» => .yes
      | .«首用所列服务» => first
      | .«继续使用相关市场产品» => stillUsing
      | _ => .unknown
    let prompt : Evidence := fun
      | .«属会员内容» => paragraph_128665.scope .parties .effect
          .«上传传输材料含模型权重及输入输出均为会员内容» s
      | f => s f
    paragraph_142711.scope .provider .permission .«代建市场角色并查找使用服务» s = first ∧
    paragraph_142711.scope .provider .permission .«向相应供应商分享使用信息» prompt = .no ∧
    paragraph_142711.scope .provider .permission .«向相应供应商分享使用信息» s = .unknown ∧
    paragraph_19468.scope .provider .ban .«访问或使用会员内容» s = .unknown ∧
    paragraph_132579.scope .user .duty .«自行寻找最新条款并于使用前接受» s = .yes ∧
    paragraph_50920.scope .user .effect .«视为接受最新终端许可» s = stillUsing := by
  cases first <;> cases stillUsing <;> decide +kernel

/-- A separate approval to improve a model is compared with an assumed
    processor engagement whose purpose is limited to delivering a service.
    The approval alone does not rewrite that purpose. -/
theorem improvement (permission necessary : Truth) :
    let s : Evidence := fun
      | .«ModelStudio» | .«Aidge» | .«DataWorks数据代理» | .«在约定委托范围» |
        .«平台占有或控制数据» => .yes
      | .«遵守适用法规必要» | .«适用法另有要求» => .no
      | .«维护或提供服务必要» | .«提供服务必要» => necessary
      | .«另行同意模型改进» | .«另行明确同意训练» | .«事先同意» => permission
      | _ => .unknown
    paragraph_131695.scope .provider .ban .«用会员内容开发或改进本服务模型» s = invert permission ∧
    paragraph_177225.scope .provider .ban .«用会员内容开发或改进本服务模型» s = invert permission ∧
    paragraph_180059.scope .provider .ban .«用会员内容开发训练改进本服务模型» s =
      invert permission ∧
    paragraph_158279.scope .provider .ban .«为模型训练等其他目的使用内容» s =
      both (invert necessary) (invert permission) ∧
    paragraph_19468.scope .provider .ban .«访问或使用会员内容» s = invert necessary ∧
    paragraph_3682.scope .provider .ban .«超出协议期间或非仅为提供服务而处理数据» s = .yes ∧
    paragraph_4107.scope .provider .duty .«仅按书面记录指示处理» s = .yes := by
  cases permission <;> cases necessary <;> decide +kernel

/-- Only for operations covered by the processing addendum. Storage
    selection, transfer destination and applicable safeguards are distinct. -/
theorem destination (outside : Truth) :
    let s : Evidence := fun
      | .«ModelStudio» | .«DataWorks数据代理» | .«选美国» | .«万小智» | .«提供用户内容» =>
        .yes
      | .«选其余区域» => .no
      | .«处理涉及转出所选区域» => outside
      | _ => .unknown
    paragraph_13337.scope .user .power .«决定存储区域» s = .yes ∧
    paragraph_139641.scope .provider .possibility .«需跨境传输» s = .yes ∧
    paragraph_161960.scope .provider .effect .«传至美国并在美处理» s = .yes ∧
    paragraph_162221.scope .provider .ban .«将额外留存数据另作他用» s .allAgentRegions = .yes ∧
    paragraph_162221.scope .provider .ban .«将额外留存数据另作他用» s .residualAgentRegions = .no ∧
    paragraph_201214.scope .provider .effect .«传往中国香港并在香港处理» s = .yes ∧
    paragraph_13337.scope .provider .duty .«作为处理者采取必要措施保障传输合规» s = outside := by
  cases outside <;> decide +kernel

end Lean4Terms.Analysis.Alibaba.CloudModelRoles
