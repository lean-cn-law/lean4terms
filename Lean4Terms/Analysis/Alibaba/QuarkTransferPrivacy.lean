import Lean4Terms.Corporations.Alibaba.Quark.CN.MembershipPrivacy.Effective20230606Hb0c7eb95.Agreement

namespace Lean4Terms.Analysis.Alibaba.QuarkTransferPrivacy
open Lean4Terms.Agreements Lean4Terms.Corporations.Alibaba.Quark.CN.MembershipPrivacy.Effective20230606Hb0c7eb95

set_option maxHeartbeats 14000000
set_option maxRecDepth 16000

theorem witnesses : agreement.checked = true := by decide +kernel

theorem everyRuleHasWitness (r : Rule) (hr : r ∈ agreement.rules) :
    ∃ s : Evidence, r.gate.eval s = .yes := by
  have ok : agreement.rules.all (fun x ↦ decide (x.gate.eval x.gate.exampleState = .yes)) = true := by
    decide +kernel
  exact ⟨_, of_decide_eq_true (List.all_eq_true.mp ok r hr)⟩

theorem change :
    let s0 := observe [.«主体转移过渡期», .«为动悦继续提供服务», .«不满意回复»] [.«过渡期结束»]
    paragraph_13829.scope .user .effect .«授权委托动景依法向动悦分享转移此前使用必要个人信息» s0 = .yes ∧
    paragraph_13829.scope .group .duty .«共同保护信息安全» s0 (toward := some .user) = .yes ∧
    paragraph_13829.scope .provider .duty .«承接原信息安全责任义务并提供不低于原水平保护» s0 = .no ∧
    paragraph_15897.scope .provider .duty .«专页存档旧版供查阅» s0 = .yes ∧
    paragraph_16468.scope .user .permission .«向广州互联网法院起诉» s0 = .yes := by
  decide +kernel

theorem device :
    let s0 := observe [.«关闭自动备份», .«关闭智能人物分组», .«关闭权限», .«加密空间生物验证», .«设备支持生物识别»] [.«手动备份»]
    let s1 := observe [.«关闭自动备份», .«手动备份», .«使用无痕模式», .«退出无痕模式»] []
    paragraph_4370.scope .provider .ban .«继续读取同步对应信息» s0 = .yes ∧
    paragraph_4627.scope .provider .effect .«删除分类信息» s0 = .yes ∧
    paragraph_4627.scope .user .effect .«无法再看分类内容» s0 = .yes ∧
    paragraph_5214.scope .user .permission .«自选开关指纹人脸验证登录» s0 = .yes ∧
    paragraph_5214.scope .provider .ban .«留存终端生物特征» s0 = .yes ∧
    paragraph_8901.scope .provider .ban .«继续依该权限收集使用» s0 = .yes ∧
    paragraph_4370.scope .provider .ban .«继续读取同步对应信息» s1 = .no ∧
    paragraph_3097.scope .provider .effect .«仍收集设备信息服务日志» s1 = .yes ∧
    paragraph_3097.scope .provider .effect .«全清搜索浏览历史及Cookie本地缓存» s1 = .yes := by
  decide +kernel

theorem scan :
    let s0 := observe [.«开启离线扫描», .«选择保存扫描文件», .«保存转换后文件», .«防盗用或签名印章», .«授权»] []
    paragraph_5356.scope .provider .effect .«发送文件至云端并加密不识别不作未授权用途» s0 = .no ∧
    paragraph_5356.scope .provider .ban .«上传扫描保存文件到云端» s0 = .yes ∧
    paragraph_5570.scope .provider .effect .«发送文件至云端并加密不识别不作未授权用途» s0 = .yes ∧
    paragraph_5733.scope .provider .ban .«收集使用个人信息» s0 = .yes := by
  decide +kernel

theorem binding :
    let s0 := observe [.«未绑定淘宝支付宝», .«使用找回会员账号功能», .«安全加密», .«严格去标识化»] [.«已绑淘宝支付宝», .«无法重新识别特定个人»]
    paragraph_1809.scope .user .permission .«参加活动领券及便捷提现» s0 = .no ∧
    paragraph_1809.scope .user .effect .«相关服务不可用其他不受影响» s0 = .yes ∧
    paragraph_2184.scope .provider .possibility .«收集姓名证件号等验身找回淘宝平台账户» s0 = .yes ∧
    paragraph_9641.scope .provider .effect .«数据用于机器学习模型训练或分析挖掘保障体验辅助决策» s0 = .no := by
  decide +kernel

theorem everyInputMatters (r : Rule) (hr : r ∈ agreement.rules)
    (input : Fact × Bool) (hi : input ∈ r.gate.inputs) (value : Truth) :
    r.gate.response input value := by
  have all : agreement.rules.all (fun x ↦ x.gate.sensitive) = true := by decide +kernel
  have keys : r.gate.sensitive = true := List.all_eq_true.mp all r hr
  have values := List.all_eq_true.mp keys input hi
  have hv : value ∈ [Truth.yes, .no, .unknown] := by cases value <;> simp
  exact of_decide_eq_true (List.all_eq_true.mp values value hv)

end Lean4Terms.Analysis.Alibaba.QuarkTransferPrivacy
