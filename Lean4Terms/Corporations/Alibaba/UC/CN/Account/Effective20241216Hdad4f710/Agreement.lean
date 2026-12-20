import Lean4Terms.Domains.Terms.Agreement

namespace Lean4Terms.Corporations.Alibaba.UC.CN.Account.Effective20241216Hdad4f710

open Lean4Terms.Agreements

-- 欢迎 · UC账号服务
def paragraph_59 : Clause :=
  clause 59 "@59" "5b638ef8e2016171" [] (reason := "UC账号服务")

-- 签约 · 用户应阅读遵守账号协议
def paragraph_72 : Clause :=
  clause 72 "@72" "a4146faa6ea29d5b" [
    express .user .duty .provider [.«阅读遵守账号协议»]]

-- 提示 · 用户应审慎理解含免责权利限制和争议条款
def paragraph_161 : Clause :=
  clause 161 "@161" "02a9aa4acb305ff0" [
    express .user .duty .provider [.«审慎理解含免责权利限制和争议条款»],
    express .provider .possibility .user [.«加粗或标记提示»]]

-- 监护 · 未满十八岁或因智力精神健康不具完全能力时，用户应监护指导陪同阅读并获同意陪同使用
def paragraph_254 : Clause :=
  clause 254 "@254" "37c35c573b8242fd" [
    express .user .duty .provider [.«监护指导陪同阅读并获同意陪同使用»]
      { alternatives := [.«未满十八岁», .«因智力精神健康不具完全能力»] }]

-- 接受 · 排除已阅读并接受全部条款时，用户不得申请或使用账号
def paragraph_343 : Clause :=
  clause 343 "@343" "70750b3c28b80084" [
    express .user .ban .provider [.«申请或使用账号»] { excluded := [.«已阅读并接受全部条款»] },
    express .user .effect .provider [.«视为已读同意受约束»] { alternatives := [.«申请账号», .«使用账号»] },
    express .user .permission .provider [.«沟通疑问投诉建议»]]

-- 范围 · 双方对应的效果为适用公司及关联公司全部需注册使用UC账号的软件服务
def paragraph_481 : Clause :=
  clause 481 "1.1" "5c695271ff573fcc" [
    express .parties .effect .provider [.«适用公司及关联公司全部需注册使用UC账号的软件服务»]]

-- 并用 · 用UC账号使用相关服务时，用户应同时遵守各单项协议及隐私政策
def paragraph_553 : Clause :=
  clause 553 "1.2" "35719fd1bd4da991" [
    express .user .duty .provider [.«同时遵守各单项协议及隐私政策»]
      { required := [.«用UC账号使用相关服务»] }]
    (needs := ["单项服务协议", "单项隐私政策"])

-- 性质 · 平台对应的效果为账号为身份标识且所有权归公司
def paragraph_609 : Clause :=
  clause 609 "@609" "773ce6799e48bbf1" [
    express .provider .effect .user [.«账号为身份标识且所有权归公司»]]

-- 注册 · 用户可通过浏览器或其他授权途径申请注册
def paragraph_665 : Clause :=
  clause 665 "3.1" "84ced32b3b369f88" [
    express .user .permission .provider [.«通过浏览器或其他授权途径申请注册»],
    express .user .effect .provider [.«依业务规则取得使用权»] { required := [.«已申请注册»] },
    express .parties .effect .provider [.«不论取得方式均受协议约束»]] (needs := ["业务规则"])

-- 渠道 · 用户可手机号或其他获准方式注册
def paragraph_785 : Clause :=
  clause 785 "3.2" "bf53687806792d7b" [
    express .user .permission .provider [.«手机号或其他获准方式注册»],
    express .user .permission .provider [.«以第三方账号注册登录»]
      { required := [.«合法拥有第三方账号»],
        excluded := [.«第三方限制或禁止»] },
    express .user .duty .provider [.«保证第三方账号已实名认证且合规»] { required := [.«第三方账号登录»] }]

-- 资料 · 注册账号或使用账号时，用户应提供真实准确合法有效资料
def paragraph_942 : Clause :=
  clause 942 "3.3" "d0cb262b22d15fe7" [
    express .user .duty .provider [.«提供真实准确合法有效资料»] { alternatives := [.«注册账号», .«使用账号»] },
    express .user .duty .provider [.«及时更新»] { required := [.«信息变更»] },
    express .provider .power .user [.«要求更正补充或拒绝服务»] { alternatives := [.«资料不实不准不合法», .«有理由怀疑资料»] },
    express .user .duty .provider [.«填写真实身份信息»] { required := [.«法规特别规定»] },
    express .user .possibility .provider [.«无法使用或受限»] { alternatives := [.«资料不完整», .«资料不准确»] }]

-- 安全 · 用户应保密并保障账号密码安全
def paragraph_1124 : Clause :=
  clause 1124 "3.4" "1dc5d08333b6d1ff" [
    express .user .duty .provider [.«保密并保障账号密码安全»],
    express .user .liability .provider [.«账号行为含发布支付法律责任»]]

-- 披露 · 排除用户同意或法规另定时，平台不得向第三方披露个人信息
def paragraph_1228 : Clause :=
  clause 1228 "3.5" "1bdd5f52ade78631" [
    express .provider .ban .user [.«向第三方披露个人信息»] { excluded := [.«用户同意», .«法规另定»] }]

-- 信息 · 限注册使用的账号信息
def paragraph_1323 : Clause :=
  clause 1323 "3.6" "9e05bbbc6894380e" [] (reason := "限注册使用的账号信息")

-- 生态 · 用户不得违反生态治理规定第六七条
def paragraph_1348 : Clause :=
  clause 1348 "3.6(1)" "06f70d0827004506" [
    express .user .ban .provider [.«违反生态治理规定第六七条»]] (sources := [1323]) (needs := ["网络信息内容生态治理规定"])

-- 机构 · 用户不得假冒仿冒捏造政党军政机关企业事业社团等名标
def paragraph_1378 : Clause :=
  clause 1378 "3.6(2)" "08b9e4f392ba9e91" [
    express .user .ban .provider [.«假冒仿冒捏造政党军政机关企业事业社团等名标»]] (sources := [1323])

-- 国家 · 用户不得假冒仿冒捏造国家地区国际组织名标
def paragraph_1422 : Clause :=
  clause 1422 "3.6(3)" "4cc5252a32c5e346" [
    express .user .ban .provider [.«假冒仿冒捏造国家地区国际组织名标»]] (sources := [1323])

-- 新闻 · 用户不得假冒仿冒捏造媒体名标或擅用新闻属性名标
def paragraph_1453 : Clause :=
  clause 1453 "3.6(4)" "01416b6a4776ed4a" [
    express .user .ban .provider [.«假冒仿冒捏造媒体名标或擅用新闻属性名标»]] (sources := [1323])

-- 地理 · 用户不得假仿或恶意关联重要空间地理名标
def paragraph_1527 : Clause :=
  clause 1527 "3.6(5)" "23c84f01d4a7538e" [
    express .user .ban .provider [.«假仿或恶意关联重要空间地理名标»]] (sources := [1323])

-- 夹带 · 损公益或牟不当利益等目的时，用户不得故意夹带联系方式等或使用近似标识
def paragraph_1575 : Clause :=
  clause 1575 "3.6(6)" "89f7f3cc2759d997" [
    express .user .ban .provider [.«故意夹带联系方式等或使用近似标识»]
      { required := [.«损公益或牟不当利益等目的»] }] (sources := [1323])

-- 夸大 · 用户不得含夸大名不副实等可能欺骗误导内容
def paragraph_1646 : Clause :=
  clause 1646 "3.6(7)" "7d3aec720b834cc1" [
    express .user .ban .provider [.«含夸大名不副实等可能欺骗误导内容»]] (sources := [1323])

-- 其他 · 用户不得含法律行政法规和国家规定禁止的其他内容
def paragraph_1679 : Clause :=
  clause 1679 "3.6(8)" "43be33e7469eb3f6" [
    express .user .ban .provider [.«含法律行政法规和国家规定禁止的其他内容»]] (sources := [1323])

-- 恶意 · 用户不得恶意注册账号
def paragraph_1716 : Clause :=
  clause 1716 "4.1" "f2b1a311185e8f34" [
    express .user .ban .provider [.«恶意注册账号»],
    express .provider .power .user [.«独立判断处理恶意注册»]]

-- 找回 · 用户应自设密码并妥善保管账号密码
def paragraph_1756 : Clause :=
  clause 1756 "4.2" "ebb2d3ec51123c31" [
    express .user .duty .provider [.«自设密码并妥善保管账号密码»],
    express .user .permission .provider [.«按申诉途径及时找回»] { alternatives := [.«账号丢失», .«忘记密码»] },
    express .provider .effect .user [.«只识别验证资料是否与记录一致且无法识别真实所有人»] { required := [.«申诉找回»] },
    express .user .liability .provider [.«自身原因被盗或丢密损失»],
    express .user .duty .provider [.«立即通知并采取改密等保护措施»]
      { alternatives := [.«发现未经许可使用账号», .«发现安全问题»] }]

-- 初始 · 用户对应的效果为使用权限初始注册人
def paragraph_1975 : Clause :=
  clause 1975 "4.3" "6f14dfc82e9bcdca" [
    express .user .effect .provider [.«使用权限初始注册人»],
    express .user .ban .provider [.«赠借租转售账号或许可他人使用»] { excluded := [.«UC公司许可»] },
    express .user .liability .provider [.«由此纠纷责任»] { required := [.«未经许可转借等»] },
    express .provider .power .user [.«追究法律责任»] { required := [.«未经许可转借等»] }]

-- 措施 · 发现注册使用违规时，平台有权依法依约警示限改限功暂停关闭禁止重注等
def paragraph_2094 : Clause :=
  clause 2094 "4.4" "7f193ab06b485051" [
    express .provider .power .user [.«依法依约警示限改限功暂停关闭禁止重注等»] { required := [.«发现注册使用违规»] },
    express .provider .duty .user [.«保存记录并及时报告主管部门»]
      { required := [.«发现注册使用违规»] }]
    (needs := ["互联网用户账号信息管理规定"])

-- 外因 · 主动泄露致损或被攻击诈骗致损或设备丢失等致损时，平台声明免于承担账号损失后果
def paragraph_2217 : Clause :=
  clause 2217 "4.5" "30d903b500574495" [
    express .provider .disclaimer .user [.«账号损失后果»]
      { alternatives := [.«主动泄露致损», .«被攻击诈骗致损», .«设备丢失等致损»] },
    express .user .duty .provider [.«依法向侵权人追偿»]
      { alternatives := [.«主动泄露致损», .«被攻击诈骗致损», .«设备丢失等致损»] }]

-- 闲置 · 分别取超过180日与超过六历月，区别两种未登录并使用读法；提示后另计收到与逾期
def paragraph_2307 : Clause :=
  clause 2307 "4.6" "fb8dda0ada126df3" [
    express .provider .power .user [.«冻结或收回»]
      { required := [.«账号已注册», .«连续超一百八十日未登录», .«连续超一百八十日未使用»] } (reading := .idleDaysNeither),
    express .provider .power .user [.«冻结或收回»]
      { required := [.«账号已注册», .«连续超一百八十日未同时登录使用»] } (reading := .idleDaysJoint),
    express .provider .power .user [.«冻结或收回»]
      { required := [.«账号已注册», .«连续超六历月未登录», .«连续超六历月未使用»] } (reading := .idleMonthsNeither),
    express .provider .power .user [.«冻结或收回»]
      { required := [.«账号已注册», .«连续超六历月未同时登录使用»] } (reading := .idleMonthsJoint),
    express .provider .duty .user [.«事前适当提示»] { alternatives := [.«即将闲置冻结», .«即将闲置注销»] },
    express .provider .effect .user [.«冻结或收回»] { required := [.«满足闲置条件», .«收到相关提示», .«未按提示按时操作»] },
    express .user .effect .provider [.«无法找回登录使用且信息及使用记录无法恢复»]
      { required := [.«账号被收回»] }]
    (needs := ["提示规定期限和操作"])

-- 手机 · 停用关联手机号时，用户应主动登录按指引解绑
def paragraph_2508 : Clause :=
  clause 2508 "4.7" "50a4f9100fc6ce69" [
    express .user .duty .provider [.«主动登录按指引解绑»] { required := [.«停用关联手机号»] }]

-- 变更 · 申请账号或使用账号时，用户对应的效果为视为已读同意受约束
def paragraph_2572 : Clause :=
  clause 2572 "5.1" "2ac7288b06235f09" [
    express .user .effect .provider [.«视为已读同意受约束»] { alternatives := [.«申请账号», .«使用账号»] },
    express .provider .power .user [.«修改协议»] { required := [.«必要时»] },
    express .user .permission .provider [.«在浏览器查阅最新版»],
    express .user .effect .provider [.«视为接受修改»] { required := [.«修订后继续使用»] }]

-- 法律 · 双方对应的效果为适用中国大陆法排除冲突规范
def paragraph_2692 : Clause :=
  clause 2692 "5.2" "8947ee1f6e8a10c4" [
    express .parties .effect .provider [.«适用中国大陆法排除冲突规范»]]

-- 争议 · 双方对应的效果为履约地广州天河区
def paragraph_2748 : Clause :=
  clause 2748 "5.3" "821cd937e213146d" [
    express .parties .effect .provider [.«履约地广州天河区»],
    express .parties .duty .provider [.«协商»] { required := [.«账号相关争议»] },
    express .parties .permission .provider [.«向广州互联网法院起诉»] { required := [.«账号相关争议», .«协商不成»] }]

-- 分割 · 部分条款无效或不可执行时，双方对应的效果为其余条款仍有效有约束力
def paragraph_2834 : Clause :=
  clause 2834 "5.4" "b4fa179a91f66920" [
    express .parties .effect .provider [.«其余条款仍有效有约束力»] { required := [.«部分条款无效或不可执行»] }]

def agreement : Agreement where
  version := "alibaba-uc-account-cn-dad4f7100f0c15d6"
  operator := "广州市动景计算机科技有限公司及其关联公司"
  clauses := [
    paragraph_59, paragraph_72, paragraph_161, paragraph_254,
    paragraph_343, paragraph_481, paragraph_553, paragraph_609,
    paragraph_665, paragraph_785, paragraph_942, paragraph_1124,
    paragraph_1228, paragraph_1323, paragraph_1348, paragraph_1378,
    paragraph_1422, paragraph_1453, paragraph_1527, paragraph_1575,
    paragraph_1646, paragraph_1679, paragraph_1716, paragraph_1756,
    paragraph_1975, paragraph_2094, paragraph_2217, paragraph_2307,
    paragraph_2508, paragraph_2572, paragraph_2692, paragraph_2748,
    paragraph_2834]

end Lean4Terms.Corporations.Alibaba.UC.CN.Account.Effective20241216Hdad4f710
