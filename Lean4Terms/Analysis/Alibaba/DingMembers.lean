import Lean4Terms.Corporations.Alibaba.DingTalk.CN.Certified.Updated20240702Hc5708741.Agreement
import Lean4Terms.Corporations.Alibaba.DingTalk.CN.Entrustment.Observed20261220Hcbe20344.Agreement
import Lean4Terms.Corporations.Alibaba.DingTalk.CN.BasicPrivacy.Effective20260918H4a7b6f4a.Agreement
import Lean4Terms.Corporations.Alibaba.DingTalk.CN.Services.Effective20240703H404c7b54.Agreement

namespace Lean4Terms.Analysis.Alibaba.DingMembers
open Lean4Terms.Agreements
open Lean4Terms.Corporations.Alibaba.DingTalk.CN.Certified.Updated20240702Hc5708741
  (paragraph_1344 paragraph_14968 paragraph_15401 paragraph_15671 paragraph_9141
   paragraph_7663 paragraph_7834 paragraph_14689 paragraph_15629 paragraph_10161
   paragraph_12303 paragraph_11436)
open Lean4Terms.Corporations.Alibaba.DingTalk.CN.Entrustment.Observed20261220Hcbe20344
  (paragraph_2062 paragraph_5306 paragraph_5921)
open Lean4Terms.Corporations.Alibaba.DingTalk.CN.BasicPrivacy.Effective20260918H4a7b6f4a
  (paragraph_12491 paragraph_12767 paragraph_14397 paragraph_14543)
open Lean4Terms.Corporations.Alibaba.DingTalk.CN.Services.Effective20240703H404c7b54
  (paragraph_4931 paragraph_9732 paragraph_10248)

set_option maxHeartbeats 14000000
set_option maxRecDepth 16000

theorem joining (crossConsent : Truth) :
    let s : Evidence := fun
      | .«加入钉钉认证组织» | .«管理员邀请» | .«管理员邀请且本人同意» |
        .«上传管理成员信息创建组织» | .«交叉域最终用户所生数据» => .yes
      | .«最终用户授权同意» | .«最终用户明示授权同意» => crossConsent
      | .«最终用户另行授权或同意» => .no
      | _ => .unknown
    paragraph_1344.scope .user .effect .«属认证组织最终用户» s .inviteDefined = .yes ∧
    paragraph_2062.scope .user .effect .«属认证组织最终用户» s = .yes ∧
    paragraph_14968.scope .organization .duty .«确保事先明示同意或已签相应协议» s = .yes ∧
    paragraph_15401.scope .organization .ban .«超软件及服务目的使用处理个人信息» s = .yes ∧
    paragraph_15671.scope .organization .duty .«经触达工具或认可形式告知服务相关权利义务» s =
      .yes ∧
    paragraph_12491.scope .provider .possibility .«组织控制含普通群非在职同事单聊等交叉数据» s =
      crossConsent ∧
    paragraph_4931.scope .provider .ban .«向组织或管理员共享上述数据» s =
      invert crossConsent := by
  cases crossConsent <;> decide +kernel

theorem leaving (verified instructed : Truth) :
    let s : Evidence := fun
      | .«发现或接报内容违规» | .«开通使用专属域账号» | .«组织配置企业账号» |
        .«依据违法违规违纪程度» | .«不再使用企业账号» | .«组织控制数据» |
        .«主张个人信息权益» | .«最终用户依法行权» | .«组织控制数据所涉个人信息权利请求» => .yes
      | .«已经核实» => verified
      | .«已有组织指示» => instructed
      | _ => .unknown
    paragraph_9141.scope .administrator .power .«无需通知删除屏蔽违规内容» s = verified ∧
    paragraph_7663.scope .administrator .power .«停用封禁注销企业账号» s = .yes ∧
    paragraph_7834.scope .user .permission .«自行或联系管理员取消实名» s = .yes ∧
    paragraph_9732.scope .organization .power .«禁止截图下载» s = .yes ∧
    paragraph_14689.scope .organization .duty .«依法保护员工通信隐私» s = .yes ∧
    paragraph_12767.scope .user .duty .«联系组织或管理员处理» s = .yes ∧
    paragraph_15629.scope .organization .duty .«依法响应行权请求» s = .yes ∧
    paragraph_5306.scope .provider .duty .«完整记录并书面转告组织权利请求及必要信息» s = .yes ∧
    paragraph_5306.scope .provider .duty .«依组织指示及服务实现协助处理» s = instructed := by
  cases verified <;> cases instructed <;> decide +kernel

theorem dissolution (endService removeTree : Truth) :
    let s : Evidence := fun
      | .«管理员解散组织» | .«管理员自主解散组织» => .yes
      | .«组织终止使用钉钉» => endService
      | .«注销钉钉企业组织架构» => removeTree
      | .«主动注销账号» => .no
      | _ => .unknown
    paragraph_10248.scope .provider .duty .«按端内流程提示组织数据删除后果» s
      (toward := some .administrator) = .yes ∧
    paragraph_10161.scope .provider .duty .«提示组织数据不可逆删除匿名化后果» s
      (toward := some .administrator) = .yes ∧
    paragraph_10161.scope .provider .duty .«提示组织数据不可逆删除匿名化后果» s
      (toward := some .user) = .unknown ∧
    paragraph_10161.scope .provider .effect .«解除服务解散通讯录取消成员权益删除管理员及工作台等组织资料» s =
      .yes ∧
    paragraph_12303.scope .provider .duty .«依法删除或匿名化组织控制数据» s = .yes ∧
    paragraph_14397.scope .organization .permission .«手机工作台或网页后台依提示解散企业» s =
      .yes ∧
    paragraph_14543.scope .provider .duty .«停止服务并依法删除或匿名化个人信息» s = .no ∧
    paragraph_5921.scope .provider .duty .«删除或匿名化组织控制数据及相关个人信息含备份» s =
      both endService removeTree ∧
    paragraph_11436.scope .provider .duty .«依规留相关网络日志至少六个月» s = .yes := by
  cases endService <;> cases removeTree <;> decide +kernel

/-- Test a proposed preflight for an already eligible and duly requested
    response. Track availability of a response separately from an
    instruction to release any documents. Days are illustrative. -/
theorem pending (recorded response close : Nat) :
    let s := observe [.«组织控制数据所涉个人信息权利请求», .«最终用户依法行权»,
      .«管理员解散组织»] [.«已有组织指示»]
    paragraph_5306.scope .provider .duty .«完整记录并书面转告组织权利请求及必要信息» s = .yes ∧
    paragraph_5306.scope .provider .duty .«依组织指示及服务实现协助处理» s = .no ∧
    paragraph_15629.scope .organization .duty .«依法响应行权请求» s = .yes ∧
    paragraph_10161.scope .provider .disclaimer .«自主解散导致的数据灭失责任» s = .unknown ∧
    (recorded ≤ response → recorded < max close (response + 1)) ∧
    response < max close (response + 1) ∧
    (response < close → max close (response + 1) = close) ∧
    (2 < 4 ∧ ¬ 5 < 4 ∧ max 4 (5 + 1) = 6) := by
  refine ⟨rfl, rfl, rfl, rfl, ?_, ?_, ?_, by decide⟩
  all_goals intros; omega

end Lean4Terms.Analysis.Alibaba.DingMembers
