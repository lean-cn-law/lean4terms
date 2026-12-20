import Lean4Terms.Domains.Terms.Agreement

namespace Lean4Terms.Corporations.Alibaba.Youku.CN.Closure.Observed20261220H7b656597

open Lean4Terms.Agreements

-- 阅读 · 注销前时，用户应阅读理解同意注销事项
def paragraph_16 : Clause :=
  clause 16 "@16" "9db7c61cc118f847" [
    express .user .duty .provider [.«阅读理解同意注销事项»] { required := [.«注销前»] }]

-- 本人 · 注销前时，用户应确保本人依约注册并按程序或提示注销
def paragraph_49 : Clause :=
  clause 49 "1" "289d6a0e7a811390" [
    express .user .duty .provider [.«确保本人依约注册并按程序或提示注销»]
      { required := [.«注销前»] }]
    (needs := ["用户服务协议@AYK"])

-- 不可逆 · 自行注销完成时，用户对应的效果为无法再用或找回绑定内容信息与会员积分等级权益含同号重注
def paragraph_122 : Clause :=
  clause 122 "2" "77b7f4138a149fc3" [
    express .user .effect .provider [.«无法再用或找回绑定内容信息与会员积分等级权益含同号重注»] { required := [.«自行注销完成»] },
    express .user .duty .provider [.«自行备份账号资料», .«确认交易服务妥善处理»] { required := [.«注销前»] }]

-- 终止 · 自行注销完成，排除约定存续或性质存续时，双方对应的效果为主协议及相关规则权义终止
def paragraph_258 : Clause :=
  clause 258 "3" "84f257d6890b3ee3" [
    express .parties .effect .provider [.«主协议及相关规则权义终止»]
      { required := [.«自行注销完成»],
        excluded := [.«约定存续», .«性质存续»] },
    express .user .liability .provider [.«自担所列后果»]
      { required := [.«自行注销完成», .«发生所列后果»] }]
    (needs := ["用户服务协议@AYK"])

-- 资料 · 自行注销完成时，用户可能无法找回全部个人资料及历史
def paragraph_357 : Clause :=
  clause 357 "3.A" "3f49b759159696c6" [
    express .user .possibility .provider [.«无法找回全部个人资料及历史»]
      { required := [.«自行注销完成»] }] (sources := [258])

-- 联系 · 自行注销完成时，用户可能联系人无法通过该号联系
def paragraph_383 : Clause :=
  clause 383 "3.B" "6ebcbe7c7886c7ab" [
    express .user .possibility .provider [.«联系人无法通过该号联系»]
      { required := [.«自行注销完成»] }] (sources := [258])

-- 会员 · “将”位于上位可能结果列表内，按风险提示读
def paragraph_406 : Clause :=
  clause 406 "3.C" "cd8bda7be7f97d16" [
    express .user .possibility .provider [.«未用会员作废不退费»]
      { required := [.«自行注销完成», .«有未用会员»] }] (sources := [258])

-- 等级 · 自行注销完成时，用户可能所有累计等级权益作废无法恢复
def paragraph_442 : Clause :=
  clause 442 "3.D" "69c155f4e19fd704" [
    express .user .possibility .provider [.«所有累计等级权益作废无法恢复»]
      { required := [.«自行注销完成»] }] (sources := [258])

-- 兑换 · 自行注销完成时，用户可能券码积分等作废
def paragraph_472 : Clause :=
  clause 472 "3.E" "0d38c2f4c1b46dc0" [
    express .user .possibility .provider [.«券码积分等作废»]
      { required := [.«自行注销完成»] }] (sources := [258])

-- 银行卡 · 自行注销完成时，用户可能绑定支付提现服务失效
def paragraph_504 : Clause :=
  clause 504 "3.F" "9eb6a0bd1ddc4322" [
    express .user .possibility .provider [.«绑定支付提现服务失效»]
      { required := [.«自行注销完成»] }] (sources := [258])

-- 外部 · 自行注销完成且通过优酷登录或绑定第三方时，用户可能失去相应第三方登录使用及记录
def paragraph_541 : Clause :=
  clause 541 "3.G" "fafc60ef2e845d5b" [
    express .user .possibility .provider [.«失去相应第三方登录使用及记录»]
      { required := [.«自行注销完成», .«通过优酷登录或绑定第三方»] }] (sources := [258])

-- 暂停 · 注销前时，用户应清理资金交易且无悬而未决的合同权义或平台认为引发纠纷事项
def paragraph_619 : Clause :=
  clause 619 "4" "5c2e5f1caac7b207" [
    express .user .duty .provider [.«清理资金交易且无悬而未决的合同权义或平台认为引发纠纷事项»] { required := [.«注销前»] },
    express .provider .power .user [.«暂停注销»]
      { required := [.«注销期间»],
        alternatives := [.«被投诉», .«机关调查», .«在诉讼仲裁中»] }]

-- 核查 · 申请注销时，正在核查或需要核查时，平台有权继续冻结账号或全部部分资金
def paragraph_807 : Clause :=
  clause 807 "5" "7a494f0fc24e6fa8" [
    express .provider .power .user [.«继续冻结账号或全部部分资金»]
      { required := [.«申请注销时»],
        alternatives := [.«正在核查», .«需要核查»] },
    express .user .effect .provider [.«不减免原行为责任»] { required := [.«自行注销完成»] }]

-- 未尽 · 注销协议未尽时，双方适用顺序为未约定事项
def paragraph_921 : Clause :=
  clause 921 "6" "0d50f3ebbc277443" [
    express .parties .priority .provider [.«未约定事项»]
      { required := [.«注销协议未尽»] }
      (takesPriority := ["用户服务协议@AYK", "相关规则"])]
    (needs := ["用户服务协议@AYK", "相关规则"])

def agreement : Agreement where
  version := "alibaba-youku-closure-cn-7b656597f91672b4"
  operator := "优酷（与用户服务协议联读）"
  clauses := [
    paragraph_16, paragraph_49, paragraph_122, paragraph_258,
    paragraph_357, paragraph_383, paragraph_406, paragraph_442,
    paragraph_472, paragraph_504, paragraph_541, paragraph_619,
    paragraph_807, paragraph_921]

end Lean4Terms.Corporations.Alibaba.Youku.CN.Closure.Observed20261220H7b656597
