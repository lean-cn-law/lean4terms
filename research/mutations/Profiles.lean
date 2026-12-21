import Lean4Terms.Domains.Terms.Agreement

/- Hand-written expectations, independent of the rule lists and the Python
   evaluator. Each expression describes one question, not the whole agreement.
   The runner proves equality with the compiled query for arbitrary evidence.
   The second argument is scope verification for an identified competing text. -/
namespace Lean4Terms.Mutations.Profiles
open Lean4Terms.Agreements

abbrev Profile := Evidence → Truth → Truth

theorem yesBoth (x : Truth) : both .yes x = x := by cases x <;> rfl
theorem bothYes (x : Truth) : both x .yes = x := by cases x <;> rfl
theorem noEither (x : Truth) : either .no x = x := by cases x <;> rfl

-- An unverified document cannot win. A local exclusion remains conclusive.
def identified (localScope verified : Truth) : Truth :=
  if localScope == .no then .no
  else if verified != .yes then .unknown else localScope

def feishu_transfer : Profile := fun s _ =>
  both (s .«失去授权身份») (s .«企业处置指示»)

def feishu_access : Profile := fun s _ =>
  let ended := either (s .«离职») (s .«被企业移除»)
  let restricted := either (either ended (s .«账号被冻结»)) (s .«账号被封禁»)
  both (s .«企业账号») (either restricted (s .«账号已注销»))

def feishu_close : Profile := fun s _ => s .«统一账号已注销»

def feishu_deletion : Profile := fun s _ =>
  both (both (s .«个人账号») (s .«账号已注销»)) (invert (s .«法定留存要求»))

def feishu_retention : Profile := fun s _ =>
  both (both (s .«个人账号») (s .«账号已注销»)) (s .«法定留存要求»)

def feishu_priority : Profile := fun s verified =>
  identified (both (s .«授权用户») (s .«同一事项冲突»)) verified

def instant_termination : Profile := fun s _ =>
  both (s .«满足公示注销条件») (s .«闪购账户注销»)

def instant_unbind : Profile := fun s _ =>
  let taobao := either (s .«淘宝账户终止») (s .«淘宝账户注销»)
  both (s .«此前互绑») (either (either taobao (s .«闪购账户终止»)) (s .«闪购账户注销»))

def instant_sharing : Profile := fun s _ => s .«绑定已解除»

def instant_claim : Profile := fun s _ =>
  both (s .«已支付») (s .«运力不足或不可抗力等致履约不能»)

def instant_return : Profile := fun s _ =>
  both (both (s .«平台已按本条关闭订单») (s .«已支付»)) (invert (s .«规则另有明确约定»))

def instant_evidence : Profile := fun s _ => s .«用户数据异常»

def quark_close : Profile := fun s _ =>
  both (both (s .«注销申请仍有效») (s .«已过锁定期»))
    (both (invert (s .«收到恢复请求»)) (invert (s .«暂不提供注销服务»)))

def quark_login : Profile := fun s _ =>
  both (s .«锁定期内») (s .«重新登录使用»)

def quark_delete : Profile := fun s _ =>
  both (s .«锁定期内») (invert (s .«法规政策另定»))

-- Only the completedWaiver reading.
def quark_assets : Profile := fun s _ => s .«注销完成»

def quark_priority : Profile := fun s verified =>
  identified (s .«与主协议不一致») verified

def damai_thirty : Profile := fun s _ =>
  both (both (s .«票页条件退») (s .«距开演超过六十至九十天»)) (invert (s .«项目另定»))

def damai_half : Profile := fun s _ =>
  both (both (s .«票页条件退») (s .«距开演超过三十至六十天»)) (invert (s .«项目另定»))

def damai_eighty : Profile := fun s _ =>
  both (both (s .«票页条件退») (s .«距开演超过三至三十天»)) (invert (s .«项目另定»))

def damai_gift : Profile := fun s _ =>
  both (s .«转赠完成») (s .«主办方主动取消»)

-- The competing returnAlways reading does not have this exception.
def damai_void : Profile := fun s _ =>
  both (both (s .«转赠完成») (s .«需退票»)) (invert (s .«主办方主动取消»))

def qianwen_mandate : Profile := fun s _ =>
  both (s .«高影响动作») (invert (s .«属已开通免密授权范围内支付»))

def qianwen_execute : Profile := fun s _ =>
  both (s .«已设定任务») (either (s .«指定时间到») (s .«触发条件满足»))

def qianwen_prompt : Profile := fun s _ =>
  both (s .«定时任务涉及不可逆动作») (invert (s .«已对该任务明确豁免确认»))

def qianwen_stop : Profile := fun s _ =>
  both (both (both (s .«请求中断») (s .«请求已发出»)) (s .«第三方已接收»)) (s .«第三方继续处理»)

end Lean4Terms.Mutations.Profiles
