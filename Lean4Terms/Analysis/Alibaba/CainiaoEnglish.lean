import Lean4Terms.Corporations.Alibaba.Cainiao.US.Terms.Effective20230331Ha4856d6c.Agreement

namespace Lean4Terms.Analysis.Alibaba.CainiaoEnglish
open Lean4Terms.Agreements Lean4Terms.Corporations.Alibaba.Cainiao.US.Terms.Effective20230331Ha4856d6c

set_option maxHeartbeats 14000000
set_option maxRecDepth 16000

theorem witnesses : agreement.checked = true := by decide +kernel

theorem everyRuleHasWitness (r : Rule) (hr : r ∈ agreement.rules) :
    ∃ s : Evidence, r.gate.eval s = .yes := by
  have ok : agreement.rules.all (fun x ↦ decide (x.gate.eval x.gate.exampleState = .yes)) = true := by
    decide +kernel
  exact ⟨_, of_decide_eq_true (List.all_eq_true.mp ok r hr)⟩

theorem priority :
    let s0 := observe [.«开始使用服务», .«有多个接受日期», .«第三方提供的服务», .«与补充条款冲突»] [.«同一协议多语冲突»]
    paragraph_2023.scope .user .effect .«受协议约束» s0 = .yes ∧
    paragraph_2304.scope .parties .priority .«按较早日受约束» s0 = .yes ∧
    paragraph_2353.scope .parties .effect .«适用菜鸟及关联站点软件服务» s0 = .no ∧
    paragraph_3843.scope .parties .priority .«补充条款优先» s0 = .yes ∧
    paragraph_43662.scope .parties .priority .«英文版优先» s0 = .no := by
  decide +kernel

theorem admin :
    let s0 := observe [.«管理者分配», .«组织成员服务相关作为或不作为引起或关联»] [.«可访问管理员账号»]
    let s1 := observe [.«可访问管理员账号», .«组织成员服务相关作为或不作为引起或关联»] []
    paragraph_6411.scope .administrator .possibility .«访问或停用账号» s0 = .yes ∧
    paragraph_37068.scope .user .duty .«足额赔偿菜鸟并使免于全部损失费用损害罚金» s0 = .no ∧
    paragraph_37068.scope .user .duty .«足额赔偿菜鸟并使免于全部损失费用损害罚金» s1 = .yes := by
  decide +kernel

theorem verification :
    let s0 := observe [.«实际运营管理需要», .«账号下有在办业务», .«连续六个月未登录菜鸟服务»] [.«法律要求认证», .«未遵第四点五认证要求»]
    let s1 := observe
      [.«已提出认证要求», .«未遵第四点五认证要求», .«账号下有在办业务»]
      [.«连续六个月未登录菜鸟服务», .«按要求完成认证», .«依据第四点四已取消»]
    paragraph_14494.scope .provider .power .«要求身份或资格验证» s0 .legalTrigger = .no ∧
    paragraph_14494.scope .provider .power .«要求身份或资格验证» s0 .managementTrigger = .yes ∧
    paragraph_13842.scope .provider .power .«取消账号» s0 = .no ∧
    paragraph_14494.scope .user .duty .«依要求完成身份或资格验证» s1 = .yes ∧
    paragraph_14494.scope .user .possibility .«无法访问或使用服务» s1 = .yes ∧
    paragraph_14212.scope .provider .power .«取消账号» s1 = .yes ∧
    paragraph_14343.scope .provider .power .«取消账号» s1 = .no ∧
    paragraph_13842.scope .provider .power .«取消账号» s1 = .yes ∧
    paragraph_13842.scope .user .effect .«无法登录且相关服务同步终止» s1 = .no ∧
    paragraph_28877.scope .provider .power .«依第十二条通知立即终止协议并要求赔偿损失» s1 = .no := by
  decide +kernel

theorem useRights :
    let s0 := observe [.«法律另有要求», .«法律许可»] [.«菜鸟书面同意», .«菜鸟明确书面授权»]
    paragraph_11571.scope .user .ban .«让与转移共享账号密码或许他人使用» s0 .lawAndConsent = .yes ∧
    paragraph_11571.scope .user .ban .«让与转移共享账号密码或许他人使用» s0 .lawOrConsent = .no ∧
    paragraph_15904.scope .user .permission .«依约在移动通信设备上安装和使用服务的个人有限非独占许可» s0 = .yes ∧
    paragraph_17864.scope .user .ban .«复制销售转售让与许可分发传输公开展示出租出借出口按次提供发布或重制任何部分» s0 .common .allow = .yes ∧
    paragraph_22390.scope .anyone .ban .«使用含机器监视复制传播展示镜像上传下载» s0 = .yes ∧
    paragraph_22390.scope .user .ban .«使用服务信息内容资料» s0 = .no := by
  decide +kernel

theorem purpose :
    let s0 := observe [.«注册或使用中提供形成»] [.«为提供菜鸟服务»]
    let s1 := observe [.«注册或使用中提供形成», .«为提供菜鸟服务»] []
    paragraph_25378.scope .provider .permission .«取得免费全球可再许可使用权» s0 = .no ∧
    paragraph_25378.scope .provider .permission .«存用复制修订编辑发布展示翻译分发及制作衍生作品» s0 .purposeLimited = .no ∧
    paragraph_25378.scope .provider .permission .«存用复制修订编辑发布展示翻译分发及制作衍生作品» s0 .eitherLicense = .yes ∧
    paragraph_25378.scope .provider .permission .«取得免费全球可再许可使用权» s1 = .yes ∧
    paragraph_25378.scope .provider .permission .«取证起诉或应诉» s1 = .yes ∧
    paragraph_25378.scope .provider .permission .«存用复制修订编辑发布展示翻译分发及制作衍生作品» s1 .purposeLimited = .yes := by
  decide +kernel

theorem arbitration :
    let s0 := observe [.«协议相关争议含非合同义务», .«依本协议仲裁»] [.«已有仲裁裁决», .«为执行裁决»]
    paragraph_41038.scope .parties .effect .«协议及使用适用使用地法且排除冲突法原则» s0 = .yes ∧
    paragraph_41267.scope .parties .duty .«提交仲裁终局解决» s0 = .yes ∧
    paragraph_41613.scope .parties .effect .«香港为仲裁地且由港仲依届时规则管理» s0 = .yes ∧
    paragraph_41841.scope .parties .effect .«仲裁条款适用香港法» s0 = .yes ∧
    paragraph_41907.scope .parties .effect .«仲裁用英语» s0 = .yes ∧
    paragraph_42081.scope .parties .effect .«无条件不可撤销接受有权法院管辖并放弃执行抗辩» s0 = .no := by
  decide +kernel

theorem businessExit :
    let s0 := observe [.«法律允许», .«维护致合理时间内中断», .«变更生效前», .«停止使用账号», .«明确拒绝变更»] [.«依第八点四终止», .«书面表示»]
    let s1 := observe [.«协议终止», .«终止前交易», .«对方愿继续交易», .«法律明确要求»] [.«法律明确另有要求»]
    paragraph_26806.scope .user .power .«终止协议» s0 = .no ∧
    paragraph_27218.scope .provider .noDuty .«事先通知停服» s0 = .yes ∧
    paragraph_27480.scope .provider .disclaimer .«付费或免费服务因维护中断责任» s0 = .yes ∧
    paragraph_30069.scope .provider .power .«立即冻结账号» s0 = .no ∧
    paragraph_29564.scope .user .duty .«继续履行协议和交易» s1 = .yes ∧
    paragraph_30069.scope .parties .effect .«依性质存续含知识产权免责赔偿限责» s1 = .yes ∧
    paragraph_30679.scope .provider .noDuty .«向用户或指定方披露账号内信息» s1 = .no ∧
    paragraph_30825.scope .provider .power .«保留提交的各类信息» s1 = .yes := by
  decide +kernel

theorem notification :
    let s0 := observe [.«发现未授权使用», .«电子书面通知», .«发送成功», .«未来收取合理费用»] [.«电子通知已交付»]
    let s1 := observe [.«电子书面通知», .«电子通知已交付», .«依据第四点四已取消», .«要求解释账号异常»] [.«配合举证解释»]
    paragraph_12687.scope .user .duty .«立即通知菜鸟» s0 = .yes ∧
    paragraph_16696.scope .provider .duty .«依第十二条提前合理时间通知保障选择» s0 = .yes ∧
    paragraph_39650.scope .provider .effect .«视为送达» s0 = .no ∧
    paragraph_39650.scope .provider .effect .«视为送达» s1 = .yes ∧
    paragraph_28877.scope .provider .power .«依第十二条通知立即终止协议并要求赔偿损失» s1 = .yes ∧
    paragraph_29057.scope .provider .power .«依第八点四终止协议» s1 = .yes := by
  decide +kernel

theorem everyInputMatters (r : Rule) (hr : r ∈ agreement.rules)
    (input : Fact × Bool) (hi : input ∈ r.gate.inputs) (value : Truth) :
    r.gate.response input value := by
  have all : agreement.rules.all (fun x ↦ x.gate.sensitive) = true := by decide +kernel
  have keys : r.gate.sensitive = true := List.all_eq_true.mp all r hr
  have values := List.all_eq_true.mp keys input hi
  have hv : value ∈ [Truth.yes, .no, .unknown] := by cases value <;> simp
  exact of_decide_eq_true (List.all_eq_true.mp values value hv)

end Lean4Terms.Analysis.Alibaba.CainiaoEnglish
