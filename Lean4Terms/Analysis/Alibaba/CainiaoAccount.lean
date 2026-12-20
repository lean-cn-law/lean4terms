import Lean4Terms.Corporations.Alibaba.Cainiao.CN.Account.Effective20231130H133877a1.Agreement

namespace Lean4Terms.Analysis.Alibaba.CainiaoAccount
open Lean4Terms.Agreements Lean4Terms.Corporations.Alibaba.Cainiao.CN.Account.Effective20231130H133877a1

set_option maxHeartbeats 14000000
set_option maxRecDepth 16000

theorem witnesses : agreement.checked = true := by decide +kernel

theorem everyRuleHasWitness (r : Rule) (hr : r ∈ agreement.rules) :
    ∃ s : Evidence, r.gate.eval s = .yes := by
  have ok : agreement.rules.all (fun x ↦ decide (x.gate.eval x.gate.exampleState = .yes)) = true := by
    decide +kernel
  exact ⟨_, of_decide_eq_true (List.all_eq_true.mp ok r hr)⟩

theorem access :
    let s0 := observe [.«第三方账号登录», .«管理者分配», .«使用对应产品服务»] [.«需另行标准注册»]
    let s1 := observe [.«有理由相信不当注册或使用多号»] [.«不当注册或使用多号致损»]
    paragraph_2227.scope .administrator .possibility .«访问或停用账号» s0 = .yes ∧
    paragraph_3062.scope .provider .power .«取得并使用第三方账号相关信息» s0 = .yes ∧
    paragraph_3297.scope .user .duty .«签署业务条款» s0 = .yes ∧
    paragraph_3619.scope .provider .power .«终止协议» s0 = .unknown ∧
    paragraph_2942.scope .provider .power .«冻结或关闭账号» s1 = .yes ∧
    paragraph_2942.scope .user .liability .«赔偿平台及相关方损失» s1 = .no := by
  decide +kernel

theorem idle :
    let s0 := observe [.«未按约实名认证或资质认证», .«连续六个月未登录任何菜鸟用户端»] [.«有未到期有效业务», .«依不活跃规则已回收»]
    let s1 := observe [.«依不活跃规则已回收»] [.«依据第五点四被回收», .«申请注销»]
    let s2 := observe [.«申请注销», .«注销完成»] [.«依不活跃规则已回收»]
    paragraph_4064.scope .provider .power .«回收账号» s0 = .yes ∧
    paragraph_4064.scope .user .effect .«无法登录且相关服务同步终止» s0 = .no ∧
    paragraph_4064.scope .user .effect .«无法登录且相关服务同步终止» s1 = .yes ∧
    paragraph_4194.scope .provider .duty .«进行账号核查及身份核验» s1 = .no ∧
    paragraph_7939.scope .provider .power .«通知终止协议» s1 .printedReference = .no ∧
    paragraph_7939.scope .provider .power .«通知终止协议» s1 .currentParagraph = .yes ∧
    paragraph_4194.scope .provider .duty .«进行账号核查及身份核验» s2 = .yes ∧
    paragraph_4194.scope .user .effect .«账号操作不可恢复» s2 = .yes ∧
    paragraph_7939.scope .provider .power .«通知终止协议» s2 .currentParagraph = .no ∧
    paragraph_7939.scope .provider .power .«通知终止协议» s2 .printedReference = .unknown := by
  decide +kernel

theorem thirdParty :
    let s0 := observe [.«菜鸟有过错», .«用户端明示收费», .«未来收取合理费用», .«电子书面通知», .«发送成功»] []
    let s1 := observe [.«判断使用可能危及账号或客户端信息安全», .«有理由相信内容违法或违反政策»] []
    paragraph_3735.scope .user .liability .«对账号全部行为负责» s0 = .no ∧
    paragraph_3893.scope .provider .disclaimer .«未授权登录或失窃遗失风险所致后果» s0 = .no ∧
    paragraph_5187.scope .provider .effect .«目前免费» s0 = .no ∧
    paragraph_5187.scope .provider .duty .«依第十一条提前合理时间通知确保选择权» s0 = .yes ∧
    paragraph_9558.scope .provider .effect .«视为送达» s0 = .yes ∧
    paragraph_3619.scope .provider .power .«终止协议» s1 = .yes ∧
    paragraph_4921.scope .provider .power .«删除或拒展» s1 = .yes ∧
    paragraph_4921.scope .provider .noDuty .«必然审查第三方内容» s1 = .yes := by
  decide +kernel

theorem separateRights :
    let s0 := observe
      [.«法律许可», .«注册或使用中提供形成», .«属于非个人信息», .«在法律保护期内», .«属于菜鸟阿里淘宝经营者或支付宝», .«为方便使用相关服务»]
      [.«菜鸟明确书面授权»]
    let s1 := observe [.«注册或使用中提供形成», .«在法律保护期内», .«属于菜鸟阿里淘宝经营者或支付宝», .«使用服务»] [.«属于非个人信息»]
    paragraph_5325.scope .user .ban .«使用服务信息内容资料» s0 = .no ∧
    paragraph_5325.scope .anyone .ban .«擅用含机器监视复制传播展示镜像上传下载» s0 = .yes ∧
    paragraph_5690.scope .anyone .ban .«展示使用申请注册或处理标识及宣称有权» s0 = .yes ∧
    paragraph_6362.scope .group .permission .«取得免费全球排他使用许可» s0 = .yes ∧
    paragraph_6362.scope .group .permission .«自行取证起诉侵权» s0 = .yes ∧
    paragraph_7035.scope .provider .permission .«从相关服务商获取其注册使用形成信息» s0 = .yes ∧
    paragraph_6362.scope .group .permission .«取得免费全球排他使用许可» s1 = .no ∧
    paragraph_6056.scope .provider .permission .«按适用隐私规则收用共享存储保护个人信息» s1 = .yes := by
  decide +kernel

theorem earlyExit :
    let s0 := observe
      [.«变更生效前», .«停止使用», .«明确拒绝变更», .«协议终止», .«存续期内交易», .«对方要求继续履行»]
      [.«按第九点二终止», .«法律明确要求»]
    let s1 := observe [.«要求解释账号异常», .«违反阿里淘宝平台或支付宝协议或规则»] [.«配合举证解释»]
    paragraph_7623.scope .user .power .«终止协议» s0 = .yes ∧
    paragraph_8209.scope .user .duty .«继续履行协议和交易» s0 = .yes ∧
    paragraph_8319.scope .provider .power .«立即查封账号» s0 = .no ∧
    paragraph_8319.scope .provider .noDuty .«向用户或指定方披露账号内信息» s0 = .yes ∧
    paragraph_7968.scope .provider .power .«通知终止协议» s1 = .yes ∧
    paragraph_8081.scope .provider .power .«通知终止协议» s1 = .yes ∧
    paragraph_8081.scope .user .duty .«配合充分举证并合理解释» s1 = .yes := by
  decide +kernel

theorem compensation :
    let s0 := observe
      [.«用户行为致第三方损失», .«为保护消费者权益», .«余额或保证金不足», .«符合本项支付条件»]
      [.«为保护社会公共利益», .«平台已垫付»]
    let s1 := observe [.«为保护社会公共利益», .«应支付所述赔偿», .«支付宝款项不足»] [.«用户行为致第三方损失», .«怠于履行调处决定»]
    paragraph_8620.scope .provider .power .«指示支付宝划扣相应款项» s0 = .yes ∧
    paragraph_8620.scope .provider .permission .«代付相应款项» s0 = .yes ∧
    paragraph_8620.scope .user .duty .«返还垫款并赔偿平台全部损失» s0 = .no ∧
    paragraph_8620.scope .provider .power .«指示支付宝划扣相应款项» s1 = .no ∧
    paragraph_8620.scope .provider .power .«抵减在菜鸟其他协议下权益» s1 = .yes := by
  decide +kernel

theorem dispute :
    let s0 := observe [.«用户间服务纠纷», .«使用菜鸟调处», .«服务相关争议», .«协商不成»] [.«另有单独约定», .«已达成仲裁协议», .«调处方故意»]
    let s1 := observe [.«客户端纠纷», .«向指定联系方式发出法律文书», .«多种方式送达», .«纸质通知», .«按提供地址交邮»] []
    paragraph_10401.scope .parties .permission .«向被告所在地法院起诉» s0 = .yes ∧
    paragraph_10555.scope .otherUser .permission .«使用菜鸟争议调处» s0 = .yes ∧
    paragraph_10555.scope .provider .disclaimer .«调处决定责任» s0 = .yes ∧
    paragraph_10694.scope .user .permission .«依达成的仲裁协议提请仲裁» s0 = .no ∧
    paragraph_10727.scope .user .permission .«向法院起诉» s0 = .yes ∧
    paragraph_9732.scope .authority .effect .«约定发出即视送达» s1 = .yes ∧
    paragraph_9732.scope .authority .effect .«取最早送达时间» s1 = .yes ∧
    paragraph_9558.scope .provider .effect .«交邮后第五自然日视为送达» s1 = .yes := by
  decide +kernel

theorem everyInputMatters (r : Rule) (hr : r ∈ agreement.rules)
    (input : Fact × Bool) (hi : input ∈ r.gate.inputs) (value : Truth) :
    r.gate.response input value := by
  have all : agreement.rules.all (fun x ↦ x.gate.sensitive) = true := by decide +kernel
  have keys : r.gate.sensitive = true := List.all_eq_true.mp all r hr
  have values := List.all_eq_true.mp keys input hi
  have hv : value ∈ [Truth.yes, .no, .unknown] := by cases value <;> simp
  exact of_decide_eq_true (List.all_eq_true.mp values value hv)

end Lean4Terms.Analysis.Alibaba.CainiaoAccount
