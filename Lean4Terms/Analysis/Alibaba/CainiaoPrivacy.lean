import Lean4Terms.Corporations.Alibaba.Cainiao.CN.BasicPrivacy.Effective20240612H74164545.Agreement

namespace Lean4Terms.Analysis.Alibaba.CainiaoPrivacy
open Lean4Terms.Agreements Lean4Terms.Corporations.Alibaba.Cainiao.CN.BasicPrivacy.Effective20240612H74164545

set_option maxHeartbeats 14000000
set_option maxRecDepth 16000

theorem witnesses : agreement.checked = true := by decide +kernel

theorem everyRuleHasWitness (r : Rule) (hr : r ∈ agreement.rules) :
    ∃ s : Evidence, r.gate.eval s = .yes := by
  have ok : agreement.rules.all (fun x ↦ decide (x.gate.eval x.gate.exampleState = .yes)) = true := by
    decide +kernel
  exact ⟨_, of_decide_eq_true (List.all_eq_true.mp ok r hr)⟩

theorem separatePurposes :
    let s0 := observe
      [.«同意隐私政策», .«拒绝附加功能及非必要收集», .«新建寄收地址», .«点击通讯录», .«点击定位», .«已开位置权限»]
      [.«已开通讯录权限»]
    let s1 := observe [.«客户端有自助权限管理», .«撤回同意或授权», .«关闭权限»] []
    paragraph_468.scope .user .effect .«未单独同意附加功能» s0 = .yes ∧
    paragraph_468.scope .provider .effect .«不影响基本功能» s0 = .yes ∧
    paragraph_4510.scope .provider .effect .«获取地理位置辅助填址» s0 = .yes ∧
    paragraph_5175.scope .provider .effect .«读并展示联系人姓名电话辅助填址» s0 = .no ∧
    paragraph_10025.scope .provider .duty .«不再处理相应个人信息» s1 = .yes ∧
    paragraph_10025.scope .provider .effect .«不能继续供对应服务且不影响此前处理» s1 = .yes ∧
    paragraph_4311.scope .user .effect .«不能用关联功能但不影响其他服务» s1 = .yes := by
  decide +kernel

theorem priority :
    let s0 := observe [.«有产品单独政策», .«已同意产品单独政策», .«关联产品内使用菜鸟服务», .«产品单独政策未涵盖», .«另设独立隐私政策»] []
    let s1 := observe
      [.«通过国内平台或商家网站购买进口商品», .«平台或商家委托菜鸟跨境物流», .«境内合法收集»]
      [.«相关居住使用访问或收集地法明确禁止», .«明确授权例外», .«用户主动行为例外»]
    paragraph_921.scope .provider .priority .«产品单独隐私政策优先» s0 = .yes ∧
    paragraph_921.scope .user .permission .«参考基本功能政策» s0 = .yes ∧
    paragraph_921.scope .parties .effect .«适用关联产品中的菜鸟服务» s0 = .no ∧
    paragraph_7632.scope .provider .effect .«跨境传给境外物流伙伴必要姓名电话地址等» s1 = .yes ∧
    paragraph_7632.scope .user .effect .«出境问题需向下单平台或商家咨询» s1 = .yes ∧
    paragraph_7346.scope .provider .duty .«境内保存» s1 = .yes := by
  decide +kernel

theorem disclosure :
    let s0 := observe [.«本人自行向公众披露», .«接收方无法重识别», .«涉及商业秘密»] [.«不能复原», .«满足第四点三披露条件»]
    let s1 := observe [.«决定响应删除», .«接收者独立获得授权», .«备份不能立即清除», .«技术上难以删除»] []
    paragraph_7177.scope .provider .noDuty .«共享转让披露前征得同意» s0 = .yes ∧
    paragraph_6830.scope .provider .ban .«披露个人信息» s0 = .yes ∧
    paragraph_7243.scope .provider .noDuty .«另行通知并征求共享转让披露同意» s0 = .no ∧
    paragraph_13682.scope .provider .effect .«无法响应请求» s0 = .yes ∧
    paragraph_9785.scope .provider .effort .«通知接收主体并要求及时删除» s1 = .no ∧
    paragraph_9870.scope .provider .duty .«安全存储隔离后续处理直至可清除或匿名» s1 = .yes ∧
    paragraph_9870.scope .provider .duty .«仅存储和必要安全保护» s1 = .yes := by
  decide +kernel

theorem correspondence :
    let s0 := observe
      [.«经第十二条直接联系», .«依所列方式提出请求», .«有权主体提出个人信息要求», .«不再使用菜鸟服务»]
      [.«客户端有自助注销», .«注销完成»]
    let s1 := observe [.«提出个人信息请求», .«超出合理限度», .«涉及商业秘密», .«使用服务»] [.«多次重复»]
    paragraph_9715.scope .user .permission .«依所列第十三条联系申请删除» s0 = .yes ∧
    paragraph_10291.scope .user .permission .«直接向所列邮箱申请注销» s0 = .yes ∧
    paragraph_10291.scope .provider .duty .«停供产品服务并依法删除或匿名化» s0 = .no ∧
    paragraph_10846.scope .provider .duty .«十五工作日内答复» s0 .printedReference = .unknown ∧
    paragraph_10846.scope .provider .duty .«十五工作日内答复» s0 .currentParagraph = .yes ∧
    paragraph_13097.scope .provider .duty .«十五工作日内答复» s0 = .yes ∧
    paragraph_10967.scope .provider .possibility .«先验证身份再处理含要求书面请求» s1 = .yes ∧
    paragraph_11053.scope .provider .power .«酌情收费» s1 = .no ∧
    paragraph_13682.scope .provider .effect .«无法响应请求» s1 = .yes := by
  decide +kernel

theorem partner :
    let s0 := observe [.«处理适用大陆外法律», .«第三方账号登录», .«支付宝直接登录», .«为订单支付», .«关联方改变使用处理目的»] []
    let s1 := observe [.«安全部门联络或投诉渠道改变», .«共享转让公开披露主要对象改变»] []
    paragraph_1154.scope .provider .duty .«按国际政策处理个人信息» s0 = .yes ∧
    paragraph_1360.scope .user .noDuty .«另行按标准流程设置菜鸟账号» s0 = .yes ∧
    paragraph_1360.scope .provider .effect .«向支付宝收集证件号和电话匹配已有账号用于绑定» s0 = .yes ∧
    paragraph_2899.scope .provider .effect .«经支付宝组件等共享双方会员名订单交易及安全设备等必要信息» s0 = .yes ∧
    paragraph_6064.scope .provider .duty .«再次征求授权同意» s0 = .yes ∧
    paragraph_12922.scope .provider .duty .«更显著通知含推送弹窗» s1 = .yes ∧
    paragraph_12989.scope .provider .duty .«更显著通知含推送弹窗» s1 = .yes := by
  decide +kernel

theorem everyInputMatters (r : Rule) (hr : r ∈ agreement.rules)
    (input : Fact × Bool) (hi : input ∈ r.gate.inputs) (value : Truth) :
    r.gate.response input value := by
  have all : agreement.rules.all (fun x ↦ x.gate.sensitive) = true := by decide +kernel
  have keys : r.gate.sensitive = true := List.all_eq_true.mp all r hr
  have values := List.all_eq_true.mp keys input hi
  have hv : value ∈ [Truth.yes, .no, .unknown] := by cases value <;> simp
  exact of_decide_eq_true (List.all_eq_true.mp values value hv)

end Lean4Terms.Analysis.Alibaba.CainiaoPrivacy
