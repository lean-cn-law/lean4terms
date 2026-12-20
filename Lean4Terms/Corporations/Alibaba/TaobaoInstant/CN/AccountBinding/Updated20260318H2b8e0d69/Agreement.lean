import Lean4Terms.Domains.Terms.Agreement

namespace Lean4Terms.Corporations.Alibaba.TaobaoInstant.CN.AccountBinding.Updated20260318H2b8e0d69

open Lean4Terms.Agreements

-- 三方范围 · 通过淘宝或闪购办理绑定相关事务时，双方对应的效果为用户与两端经营者受绑定共享及解绑协议约束
def paragraph_48 : Clause :=
  clause 48 "1.1" "312909a884eebe6e" [
    express .parties .effect .provider [.«用户与两端经营者受绑定共享及解绑协议约束»]
      { required := [.«通过淘宝或闪购办理绑定相关事务»] }]

-- 淘宝范围 · 该定义列举淘宝网、天猫、飞猪等，未据开放列举扩张绑定产品
def paragraph_164 : Clause :=
  clause 164 "1.2" "94953f6279f20cc0" [
    express .provider .effect .user [.«覆盖淘宝网天猫飞猪等网站及客户端»]]

-- 闪购范围 · 平台对应的效果为闪购平台含网站各移动客户端小程序等形态
def paragraph_262 : Clause :=
  clause 262 "1.3" "411b1649aabc277b" [
    express .provider .effect .user [.«闪购平台含网站各移动客户端小程序等形态»]]

-- 经营者 · 平台对应的效果为经营管理并提供服务的主体按相应账户基础条款识别
def paragraph_368 : Clause :=
  clause 368 "1.4" "9dfe1c45ed31ec8e" [
    express .provider .effect .user [.«经营管理并提供服务的主体按相应账户基础条款识别»]]
    (needs := ["淘宝平台服务协议@T", "淘宝网基本功能隐私政策", "淘宝闪购用户服务协议@ASG", "淘宝闪购基本功能隐私政策"])

-- 冲突与空缺 · 区分冲突时优先和空白时回引
def paragraph_558 : Clause :=
  clause 558 "1.5" "e800bc08212dea52" [
    express .provider .effect .user [.«本协议分别并入两端基础条款»],
    express .provider .priority .user [.«绑定协议优先»]
      { required := [.«绑定事项与基础条款冲突»] }
      (takesPriority := ["淘宝平台基础条款@T", "淘宝闪购基础条款@ASG", "其他适用的基础条款"]),
    express .provider .effect .user [.«按实际适用对应基础规定»]
      { required := [.«本协议未尽事项»] }]
    (needs := ["淘宝平台基础条款@T", "淘宝闪购基础条款@ASG", "其他适用的基础条款"])

-- 阅读重点 · 绑定前时，用户应仔细阅读理解尤其加粗下划线条款
def paragraph_730 : Clause :=
  clause 730 "@730" "96b6f9240c607a11" [
    express .user .duty .provider [.«仔细阅读理解尤其加粗下划线条款»] { required := [.«绑定前»] }]

-- 确认动作 · 点击确认绑定时，用户对应的效果为同意绑定协议
def paragraph_791 : Clause :=
  clause 791 "@791" "3a0c45b6e5172da8" [
    express .user .effect .provider [.«同意绑定协议»] { required := [.«点击确认绑定»] },
    express .user .ban .provider [.«点击确认绑定»] { required := [.«不同意任一条款»] },
    express .user .duty .provider [.«立即关闭绑定窗口»] { required := [.«不同意任一条款»] }]

-- 同意能力 · 用户应保证具备理解签署遵守能力
def paragraph_904 : Clause :=
  clause 904 "@904" "3fc7d69b94aa28ec" [
    express .user .duty .provider [.«保证具备理解签署遵守能力»],
    express .user .duty .provider [.«保证本人年满十八或已有父母监护人同意»]]

-- 双端办理 · 经淘宝端或经闪购端时，用户可按交互页指引绑定账户
def paragraph_979 : Clause :=
  clause 979 "4.1" "aaf7e6b4c3429a72" [
    express .user .permission .provider [.«按交互页指引绑定账户»] { alternatives := [.«经淘宝端», .«经闪购端»] }]

-- 绑定功能 · 绑定成功时，平台对应的效果为开通所列跨端功能
def paragraph_1042 : Clause :=
  clause 1042 "4.2" "0f0f5f3e0d5b2fab" [
    express .provider .effect .user [.«开通所列跨端功能»] { required := [.«绑定成功»] }]

-- 快速登录 · 已绑定且淘宝已登录时，用户可直登或免登跳转闪购
def paragraph_1084 : Clause :=
  clause 1084 "4.2(1)" "7a6f38b4119b9b97" [
    express .user .permission .provider [.«直登或免登跳转闪购»] { required := [.«已绑定», .«淘宝已登录»] },
    express .user .permission .provider [.«直登或免登跳转淘宝»]
      { required := [.«已绑定», .«闪购已登录»] }] (sources := [1042])

-- 服务调用 · 已绑定且淘宝已登录时，用户可调用闪购领用优惠下单及核销等功能
def paragraph_1155 : Clause :=
  clause 1155 "4.2(2)" "33f452f70a295a3f" [
    express .user .permission .provider [.«调用闪购领用优惠下单及核销等功能»] { required := [.«已绑定», .«淘宝已登录»] },
    express .user .permission .provider [.«调用淘宝加购收藏及会员商品关联支付等功能»]
      { required := [.«已绑定», .«闪购已登录»] }] (sources := [1042])

-- 其他功能 · 已绑定，用户选用其他功能或后续升级体验时，平台对应的效果为提供选用或后续升级功能
def paragraph_1332 : Clause :=
  clause 1332 "4.2(3)" "5a2cffb69653f039" [
    express .provider .effect .user [.«提供选用或后续升级功能»]
      { required := [.«已绑定»],
        alternatives := [.«用户选用其他功能», .«后续升级体验»] }] (sources := [1042])

-- 本人操作 · 涵盖对应支付宝账户
def paragraph_1367 : Clause :=
  clause 1367 "4.3" "a85985fa10763c08" [
    express .user .ban .provider [.«绑定他人账户», .«将绑定功能交他人使用»],
    express .user .effect .provider [.«视作本人行为»] { required := [.«经绑定账户操作»] },
    express .user .liability .provider [.«自负操作后果»] { required := [.«经绑定账户操作»] }]

-- 绑定时核验 · 双向限于该时点的身份匹配
def paragraph_1511 : Clause :=
  clause 1511 "5.1" "518756c561452321" [
    express .provider .permission .user [.«淘宝向闪购共享会员编号姓名手机号», .«闪购向淘宝共享会员编号姓名手机号»]
      { required := [.«完成绑定时», .«为匹配验证和安全»] }]

-- 绑定后共享 · 已绑定且为跨平台电商基本功能时，平台对应的效果为同意下列信息交换
def paragraph_1655 : Clause :=
  clause 1655 "5.2" "afee3bbceba0b17b" [
    express .provider .effect .user [.«同意下列信息交换»] { required := [.«已绑定», .«为跨平台电商基本功能»] }]

-- 淘宝发往闪购 · 收货地址单列主动点击
def paragraph_1743 : Clause :=
  clause 1743 "5.2(1)" "ef447f0995706124" [
    express .provider .permission .user [.«向闪购共享身份会员关注权益意图订单凭证等»]
      { required := [.«已绑定», .«为跨平台电商基本功能»] },
    express .provider .permission .user [.«向闪购共享收货地址»]
      { required := [.«已绑定», .«为跨平台电商基本功能», .«主动点击同步地址»] },
    express .provider .permission .user [.«向闪购共享其他明示信息»]
      { required := [.«已绑定», .«为跨平台电商基本功能», .«交互页明确显示»] }] (sources := [1655])

-- 闪购发往淘宝 · 按闪购频道使用范围识别地址
def paragraph_1921 : Clause :=
  clause 1921 "5.2(2)" "eb46f67018c1acfd" [
    express .provider .permission .user [.«向淘宝共享用户名头像关注列表等»]
      { required := [.«已绑定», .«为跨平台电商基本功能»] },
    express .provider .permission .user [.«向淘宝共享收货地址»]
      { required := [.«已绑定», .«为跨平台电商基本功能», .«闪购频道使用的地址»] },
    express .provider .permission .user [.«向淘宝共享页面所示其他信息»]
      { required := [.«已绑定», .«为跨平台电商基本功能», .«交互页显示»] }] (sources := [1655])

-- 双向展示 · 已绑定且为跨平台电商基本功能且在淘宝领取或下单时，平台对应的效果为从淘宝向闪购同步展示权益凭证订单等
def paragraph_2019 : Clause :=
  clause 2019 "5.2(3)" "965f7dbcd895d491" [
    express .provider .effect .user [.«从淘宝向闪购同步展示权益凭证订单等»]
      { required := [.«已绑定», .«为跨平台电商基本功能», .«在淘宝领取或下单»] },
    express .provider .effect .user [.«从闪购向淘宝同步展示权益凭证订单等»]
      { required := [.«已绑定», .«为跨平台电商基本功能», .«在闪购领取或下单»] }] (sources := [1655])

-- 主动解绑 · 入口位于闪购个人资料
def paragraph_2136 : Clause :=
  clause 2136 "6.1" "8b4f176d1c8c4efd" [
    express .user .permission .provider [.«依闪购设置指引解绑»] { required := [.«已绑定»] }]

-- 自动解绑 · 账户事件与服务停用分开
def paragraph_2200 : Clause :=
  clause 2200 "6.2" "469c2684b4834bd0" [
    express .provider .effect .user [.«自动解除绑定»]
      { required := [.«此前互绑»],
        alternatives := [.«淘宝账户终止», .«淘宝账户注销», .«闪购账户终止», .«闪购账户注销»] }]

-- 经营者权限 · 任一端可依以下情形操作，仍须区分行使与后果
def paragraph_2266 : Clause :=
  clause 2266 "6.3" "74c12f60d615b698" [] (reason := "任一端可依以下情形操作，仍须区分行使与后果")

-- 违反基础条款 · 已绑定，违反淘宝基础条款或违反闪购基础条款时，平台有权解除绑定、采取其他限制
def paragraph_2333 : Clause :=
  clause 2333 "6.3(1)" "27f81fb43dfe7ff1" [
    express .provider .power .user [.«解除绑定», .«采取其他限制»]
      { required := [.«已绑定»],
        alternatives := [.«违反淘宝基础条款», .«违反闪购基础条款»] }] (sources := [2266])
    (needs := ["淘宝平台基础条款@T", "淘宝闪购基础条款@ASG"])

-- 法定程序 · 已绑定，适用法规要求或协助有关机关调查司法程序或配合有关机关强制要求时，平台有权解除绑定、采取其他限制
def paragraph_2367 : Clause :=
  clause 2367 "6.3(2)" "1d4fe9f1348fa727" [
    express .provider .power .user [.«解除绑定», .«采取其他限制»]
      { required := [.«已绑定»],
        alternatives := [.«适用法规要求», .«协助有关机关调查司法程序», .«配合有关机关强制要求»] }] (sources := [2266])

-- 紧急情况 · 已绑定且情形紧急且保护本人或他人生命财产等重大合法权益时，平台有权解除绑定、采取其他限制
def paragraph_2433 : Clause :=
  clause 2433 "6.3(3)" "dda03f1cef05c618" [
    express .provider .power .user [.«解除绑定», .«采取其他限制»]
      { required := [.«已绑定», .«情形紧急», .«保护本人或他人生命财产等重大合法权益»] }] (sources := [2266])

-- 权益和安全 · 已绑定且适用法律允许，维护一方或双方经营者合法权益或确保任一相关账户安全时，平台有权解除绑定、采取其他限制
def paragraph_2465 : Clause :=
  clause 2465 "6.3(4)" "603e8f05a13e5aca" [
    express .provider .power .user [.«解除绑定», .«采取其他限制»]
      { required := [.«已绑定», .«适用法律允许»],
        alternatives := [.«维护一方或双方经营者合法权益», .«确保任一相关账户安全»] }] (sources := [2266])

-- 其他事由 · 已绑定且其他法律法规规定情形时，平台有权解除绑定、采取其他限制
def paragraph_2541 : Clause :=
  clause 2541 "6.3(5)" "456b8f4beebc5a6f" [
    express .provider .power .user [.«解除绑定», .«采取其他限制»]
      { required := [.«已绑定», .«其他法律法规规定情形»] }] (sources := [2266])

-- 停止共享 · 不推得既有副本删除或其他法律基础失效
def paragraph_2558 : Clause :=
  clause 2558 "6.4" "62603dcb1061300a" [
    express .provider .duty .user [.«停止按绑定协议共享信息»] { required := [.«绑定已解除»] }]

-- 修订机制 · 任一已绑定账户的生效日后使用均可触发
def paragraph_2631 : Clause :=
  clause 2631 "@2631" "f7141c8f5b59f6b3" [
    express .provider .power .user [.«修订绑定协议»],
    express .provider .duty .user [.«在一方或双方网站客户端公示»] { required := [.«已修订绑定协议»] },
    express .provider .effect .user [.«修订版生效»] { required := [.«到达载明生效日»] },
    express .user .effect .provider [.«接受修订版»]
      { required := [.«已绑定», .«修订生效日当日或之后»],
        alternatives := [.«使用淘宝账户», .«使用闪购账户»] },
    express .user .duty .provider [.«在生效前解除绑定»] { required := [.«已绑定», .«不同意修订版»] }]

-- 管辖 · 本绑定协议相关争议时，双方应先友好协商
def paragraph_2882 : Clause :=
  clause 2882 "@2882" "779e43bfb162af2f" [
    express .parties .duty .provider [.«先友好协商»] { required := [.«本绑定协议相关争议»] },
    express .parties .permission .authority [.«向被告所在地有管辖权法院起诉»]
      { required := [.«本绑定协议相关争议», .«协商不成»] }]

def agreement : Agreement where
  version := "alibaba-taobaoinstant-accountbinding-cn-2b8e0d69696f5a7a"
  operator := "淘宝平台及淘宝闪购平台的相应经营者，以适用于两个账户的基础协议和规则确定"
  clauses := [
    paragraph_48, paragraph_164, paragraph_262, paragraph_368,
    paragraph_558, paragraph_730, paragraph_791, paragraph_904,
    paragraph_979, paragraph_1042, paragraph_1084, paragraph_1155,
    paragraph_1332, paragraph_1367, paragraph_1511, paragraph_1655,
    paragraph_1743, paragraph_1921, paragraph_2019, paragraph_2136,
    paragraph_2200, paragraph_2266, paragraph_2333, paragraph_2367,
    paragraph_2433, paragraph_2465, paragraph_2541, paragraph_2558,
    paragraph_2631, paragraph_2882]

end Lean4Terms.Corporations.Alibaba.TaobaoInstant.CN.AccountBinding.Updated20260318H2b8e0d69
