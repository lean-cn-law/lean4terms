import Lean4Terms.Corporations.Alibaba.Accio.CN.Authorization.Observed20261220He5fa7e0c.Agreement
import Lean4Terms.Corporations.Alibaba.AlibabaCom.US.AccioAuthorization.Observed20261220He9467bd7.Agreement
import Lean4Terms.Corporations.Alibaba.Accio.CN.Terms.Observed20261220H7be39ebc.Agreement
import Lean4Terms.Corporations.Alibaba.Accio.US.Terms.Effective20260720Hd2ee8e4b.Agreement
import Lean4Terms.Corporations.Alibaba.Accio.CN.Privacy.Effective20261224H806f34d3.Agreement
import Lean4Terms.Corporations.Alibaba.Accio.US.Privacy.Effective20260720H14d824cc.Agreement
import Lean4Terms.Corporations.Alibaba.Accio.CN.AgentHub.Updated20260709H1929f1ce.Agreement

namespace Lean4Terms.Analysis.Alibaba.AccioData
open Lean4Terms.Agreements
open Lean4Terms.Corporations.Alibaba.Accio.CN.Authorization.Observed20261220He5fa7e0c
  (paragraph_1750 paragraph_1880 paragraph_1274 paragraph_2309)
open Lean4Terms.Corporations.Alibaba.AlibabaCom.US.AccioAuthorization.Observed20261220He9467bd7
  (paragraph_5143 paragraph_5345 paragraph_3951 paragraph_6707)
open Lean4Terms.Corporations.Alibaba.Accio.CN.Terms.Observed20261220H7be39ebc
  (paragraph_8298 paragraph_7868 paragraph_5150 paragraph_3880 paragraph_4542
   paragraph_12102 paragraph_12344 paragraph_12528 paragraph_12612 paragraph_12704
   paragraph_12880)
open Lean4Terms.Corporations.Alibaba.Accio.US.Terms.Effective20260720Hd2ee8e4b
  (paragraph_28144 paragraph_26687 paragraph_17643 paragraph_13035 paragraph_15477)
open Lean4Terms.Corporations.Alibaba.Accio.CN.Privacy.Effective20261224H806f34d3
  (paragraph_5471 paragraph_2482 paragraph_2689 paragraph_2894 paragraph_3939
   paragraph_9064 paragraph_9908)
open Lean4Terms.Corporations.Alibaba.Accio.US.Privacy.Effective20260720H14d824cc
  (paragraph_7673 paragraph_16323 paragraph_13184 paragraph_44599)
open Lean4Terms.Corporations.Alibaba.Accio.CN.AgentHub.Updated20260709H1929f1ce
  (paragraph_3496 paragraph_3539)

set_option maxHeartbeats 14000000
set_option maxRecDepth 16000

/-- Withdrawal is an event, not a guess from having requested it.
    The main terms and each regional policy are evaluated separately. -/
theorem split (withdrawn : Truth) :
    let s : Evidence := fun
      | .«已撤回互联授权» => withdrawn
      | .«撤回前已处理» | .«同意互联授权» | .«使用对应平台相关功能» |
        .«为理解需要支持功能或互联» | .«与其他协议冲突» => .yes
      | .«互联服务目的» => .no
      | _ => .unknown
    paragraph_1750.scope .user .permission .«随时向Accio指定邮箱请求撤回» s = .yes ∧
    paragraph_5143.scope .user .permission .«随时向国际站指定邮箱请求撤回» s = .yes ∧
    paragraph_1880.scope .provider .duty .«停止共同处理信息» s = withdrawn ∧
    paragraph_5345.scope .parties .effect .«既往信息仍依各自隐私政策» s = withdrawn ∧
    paragraph_1274.scope .provider .permission .«取显关联账户功能信息» s = invert withdrawn ∧
    paragraph_3951.scope .provider .permission .«取显关联账户功能信息» s = invert withdrawn ∧
    paragraph_2309.scope .parties .priority .«本协议限互联目的相关冲突部分优先» s = .no ∧
    paragraph_6707.scope .parties .priority .«本协议限互联目的相关冲突部分优先» s = .no := by
  cases withdrawn <;> decide +kernel

theorem localAccess (permissionOff serviceOff : Truth) :
    let s : Evidence := fun
      | .«关闭权限» => permissionOff
      | .«停用第三方服务» => serviceOff
      | .«已撤回互联授权» | .«不再希望访问本地资源» | .«注册会员» |
        .«已授本地资源访问权限» | .«智能体涉及敏感操作» => .yes
      | .«用户确认敏感操作» => .no
      | _ => .unknown
    paragraph_1880.scope .provider .duty .«停止共同处理信息» s = .yes ∧
    paragraph_8298.scope .user .duty .«及时撤销本地权限» s = .yes ∧
    paragraph_28144.scope .user .duty .«及时撤销本地权限» s = .yes ∧
    paragraph_7868.scope .user .duty .«确保访问获准且本地第三方数据可合法用于服务» s = .yes ∧
    paragraph_26687.scope .user .duty .«确保访问获准且本地第三方数据可合法用于服务» s = .yes ∧
    paragraph_5150.scope .provider .duty .«停止向该第三方传输信息» s = serviceOff ∧
    paragraph_17643.scope .provider .duty .«停止向该第三方传输信息» s = serviceOff ∧
    paragraph_5471.scope .provider .ban .«继续基于该权限收用» s = permissionOff ∧
    paragraph_2482.scope .provider .ban .«执行敏感操作» s = .yes := by
  cases permissionOff <;> cases serviceOff <;> decide +kernel

theorem uploads (benefit : Truth) :
    let s : Evidence := fun
      | .«直接间接有利平台运营服务或用户业务» => benefit
      | .«以提交同步授权访问等方式提供内容» | .«法律允许» | .«受数据保护法保护» |
        .«传输披露非个人信息» | .«上传内容含他人个人信息» | .«执行用户指示» => .yes
      | .«已去标识化» => .no
      | _ => .unknown
    paragraph_3880.scope .provider .permission .«全球永久免费不可撤销多层再许可» s = benefit ∧
    paragraph_13035.scope .provider .permission .«全球永久免费不可撤销多层再许可» s = benefit ∧
    paragraph_3880.scope .provider .duty .«仅依法使用保存» s = .yes ∧
    paragraph_4542.scope .parties .effect .«上传提交不转移权利» s = .yes ∧
    paragraph_15477.scope .provider .permission .«使用非个人信息» s = .yes ∧
    paragraph_2689.scope .user .duty .«确保获得他人充分授权» s = .yes ∧
    paragraph_2894.scope .provider .possibility .«随机少量抽取输入上下文分析评测优化» s = .no ∧
    paragraph_3939.scope .provider .effect .«用沟通记录训练智能客服» s = .no ∧
    paragraph_7673.scope .parties .effect .«用途含研究改进及可能训练模型» s = .yes := by
  cases benefit <;> decide +kernel

theorem removal (need exception : Truth) :
    let s : Evidence := fun
      | .«持续正当业务需要含服务争议安全守法» => need
      | .«法律另有规定» => exception
      | .«已撤回互联授权» | .«已撤回同意» | .«撤回前已处理» | .«选择删除生成记录» |
        .«已删除相关信息» | .«备份待清除或匿名» | .«请求注销或删除账户» => .yes
      | .«韩国用户» => .no
      | _ => .unknown
    paragraph_1880.scope .parties .effect .«既往信息仍依各自隐私政策» s = .yes ∧
    paragraph_2689.scope .provider .duty .«同步删除对应内容» s = invert exception ∧
    paragraph_9064.scope .provider .ban .«存储必要安全措施以外处理» s = .yes ∧
    paragraph_9908.scope .parties .effect .«不影响此前处理及基于其他合法依据处理» s = .yes ∧
    paragraph_16323.scope .parties .effect .«不影响撤回前处理合法性或依据其他合法基础的处理» s = .yes ∧
    paragraph_13184.scope .provider .duty .«删除或匿名化信息» s = invert need ∧
    paragraph_44599.scope .provider .duty .«十天内按请求采取行动» s = .no := by
  cases need <;> cases exception <;> decide +kernel

theorem labelling (required : Truth) :
    let s : Evidence := fun
      | .«法规要求标识» => required
      | .«平台或场景要求标识» | .«行业要求标识» | .«产品提供方式» => .no
      | .«生成合成内容» | .«非产品方式使显式标识消失» | .«上传技能» |
        .«以提交同步授权访问等方式提供内容» | .«法律允许» | .«直接间接有利平台运营服务或用户业务» => .yes
      | _ => .unknown
    paragraph_12102.scope .provider .duty .«依法加显式及隐式标识» s = .yes ∧
    paragraph_12344.scope .provider .duty .«在文件元数据嵌入隐式标识以溯源» s = .yes ∧
    paragraph_3880.scope .provider .permission .«移除部分含水印标记» s = .yes ∧
    paragraph_12528.scope .user .ban .«移除遮挡裁切篡改隐藏或尝试规避任一标识» s = .yes ∧
    paragraph_12612.scope .user .effect .«成为后续使用传播责任主体» s = .yes ∧
    paragraph_12704.scope .user .duty .«自行合规标识告知最终用户» s = required ∧
    paragraph_12880.scope .user .liability .«赔平台关联方全部损失» s = .unknown ∧
    paragraph_3496.scope .user .duty .«保证有知识产权或充分授权可上传发布» s = .yes ∧
    paragraph_3539.scope .user .duty .«保证不侵第三方知识产权或合同权益» s = .yes := by
  cases required <;> decide +kernel

end Lean4Terms.Analysis.Alibaba.AccioData
