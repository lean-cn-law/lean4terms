import Lean4Terms.Corporations.Alibaba.AlibabaCloud.US.Membership.Updated20260910Hce079a7c.Agreement
import Lean4Terms.Corporations.Alibaba.AlibabaCloud.US.ProductTerms.Updated20261216Hde6bfc30.Agreement
import Lean4Terms.Corporations.Alibaba.AlibabaCloud.CN.ProductServices.Effective20261203He3ba8c85.Agreement

namespace Lean4Terms.Analysis.Alibaba.CloudComponents
open Lean4Terms.Agreements
open Lean4Terms.Corporations.Alibaba.AlibabaCloud.US.Membership.Updated20260910Hce079a7c
  (paragraph_3801 paragraph_9181 paragraph_10732)
open Lean4Terms.Corporations.Alibaba.AlibabaCloud.US.ProductTerms.Updated20261216Hde6bfc30
  (paragraph_22246 paragraph_22711 paragraph_122693 paragraph_152482 paragraph_13544
   paragraph_24584 paragraph_14539 paragraph_171398 paragraph_211204 paragraph_211594
   paragraph_123742 paragraph_122986 paragraph_124046)
open Lean4Terms.Corporations.Alibaba.AlibabaCloud.CN.ProductServices.Effective20261203He3ba8c85
  (paragraph_43521 paragraph_51436 paragraph_103327 paragraph_43989 paragraph_74014
   paragraph_68188 paragraph_68251 paragraph_9696 paragraph_9826)

set_option maxHeartbeats 14000000
set_option maxRecDepth 16000

/-- Distinguish the right to use a third-party component from a
    blanket licence for every term on the same screen. -/
theorem additional (required accepted : Truth) :
    let s : Evidence := fun
      | .«ECS» | .«区块链节点服务» | .«服务涉及第三方软件» | .«购买使用第三方服务» |
        .«需另签第三方协议» | .«条款冲突» | .«条款相反» | .«软件组件有单独许可» => .yes
      | .«必需第三方软件或服务» => required
      | .«另附便利软件» => invert required
      | .«同意遵守相应许可» => accepted
      | _ => .unknown
    paragraph_3801.scope .parties .priority .«适用第三方协议» s = .yes ∧
    paragraph_9181.scope .parties .effect .«软件由第三方直接另约供给可另收费» s = .yes ∧
    paragraph_22246.scope .parties .priority .«本条款优先» s = required ∧
    paragraph_22711.scope .user .ban .«安装或使用便利软件» s =
      both (invert required) (invert accepted) ∧
    paragraph_122693.scope .parties .priority .«另行许可控制具体软件组件使用» s = .yes := by
  cases required <;> cases accepted <;> decide +kernel

/-- Change a hypothetical express statutory exception, not the law.
    The products are distinct observations under the same assumption. -/
theorem productBound (permit : Truth) :
    let s : Evidence := fun
      | .«云工作区» | .«选择微软软件» | .«使用微软软件» | .«无影云电脑或云应用» |
        .«微软产品» | .«所列四版RDS» | .«云服务器或其他产品所供微软镜像» |
        .«RDS» | .«选择EnterpriseDB软件» => .yes
      | .«适用法明示允许» => permit
      | _ => .unknown
    paragraph_152482.scope .parties .effect .«适用三点十五条» s = .yes ∧
    paragraph_13544.scope .user .ban .«逆向工程反编译或反汇编» s = invert permit ∧
    paragraph_43521.scope .user .ban .«反向工程反向编译反汇编微软产品» s = invert permit ∧
    paragraph_51436.scope .user .ban .«反向工程反向编译反汇编微软产品» s = invert permit ∧
    paragraph_103327.scope .user .ban .«反向工程反向编译反汇编微软产品» s = invert permit ∧
    paragraph_24584.scope .user .ban .«逆向反汇编反编译或尝试发现源码» s = .yes ∧
    paragraph_43989.scope .external .claim .«由微软直接要求履行第四十八点七条» s = .yes ∧
    paragraph_14539.scope .provider .power .«终止微软软件使用权» s = .unknown := by
  cases permit <;> decide +kernel

/-- A platform service incorporating an open-source component is not
    evidence that an intended deployment will impose those terms on the
    remaining service. Check the enumerated licence condition separately. -/
theorem carryover (free : Truth) :
    let s : Evidence := fun
      | .«机器人流程自动化» | .«使用其中开源软件» | .«无影AgentBay» | .«容器服务» => .yes
      | .«以允许免费再分发为条件» | .«使用修改分发以可免费再分发为条件» => free
      | .«使用修改分发以许可派生作品为条件» => .no
      | _ => .unknown
    paragraph_74014.scope .user .duty .«遵守内置组件许可使用规范» s = .yes ∧
    paragraph_171398.scope .user .duty .«遵守第三方开源组件所有许可» s = .yes ∧
    paragraph_68188.scope .parties .priority .«开源协议优先» s = .yes ∧
    paragraph_68251.scope .user .ban .«使非开源部分面临强制开源风险» s = .yes ∧
    paragraph_9696.scope .user .ban .«以可能使产品全部或部分受开源许可约束的方式使用部署» s = .yes ∧
    paragraph_211204.scope .user .ban .«使本产品全部或部分可能受开源许可约束地使用部署» s = .yes ∧
    paragraph_9826.scope .parties .effect .«属所列开源约束例» s = free ∧
    paragraph_211594.scope .parties .effect .«属列举的开源条件» s = free := by
  cases free <;> decide +kernel

/-- Whether storage of a display cache is also making a copy matters.
    A website membership restriction is independently tested on the
    assumption the files are service materials under that rule. -/
theorem cached (enhancement : Truth) :
    let base : Evidence := fun
      | .«区块链节点服务» => .yes
      | .«自动缓存为增强显示» => enhancement
      | .«条款另规» | .«附加条件另规» => .no
      | _ => .unknown
    let s : Evidence := fun
      | .«符合下列例外» => paragraph_123742.scope .parties .effect .«符合下列例外» base
      | f => base f
    paragraph_123742.scope .user .permission .«存储自动缓存文件» s = enhancement ∧
    paragraph_122986.scope .user .ban .«复制分发修改衍生展示表演再发布下载存储传输等» s =
      invert enhancement ∧
    paragraph_124046.scope .user .ban .«制作内容副本» s .allNodeCopies = .yes ∧
    paragraph_124046.scope .user .ban .«制作内容副本» s .exceptIncidental = invert enhancement ∧
    paragraph_124046.scope .user .ban .«修改内容副本» s .exceptIncidental = .yes ∧
    paragraph_10732.scope .user .ban .«经服务取得的资料» s .common .copy = .yes := by
  cases enhancement <;> decide +kernel

end Lean4Terms.Analysis.Alibaba.CloudComponents
