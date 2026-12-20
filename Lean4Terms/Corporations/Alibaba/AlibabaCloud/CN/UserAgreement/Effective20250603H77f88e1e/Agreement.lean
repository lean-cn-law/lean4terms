import Lean4Terms.Domains.Terms.Agreement

namespace Lean4Terms.Corporations.Alibaba.AlibabaCloud.CN.UserAgreement.Effective20250603H77f88e1e

open Lean4Terms.Agreements

-- 接受 · 用户应注册或使用前阅读理解后选择
def paragraph_51 : Clause :=
  clause 51 "@51" "42963f7a8674a391" [
    express .user .duty .provider [.«注册或使用前阅读理解后选择»],
    express .user .effect .provider [.«接受服务条款»] { alternatives := [.«同意条款并注册», .«其他方式开始使用阿里云»] },
    express .user .duty .provider [.«停止注册或下一步»] { required := [.«不同意任一条款»] }]

-- 注意 · 用户被建议充分阅读理解特别是醒目标示限责
def paragraph_247 : Clause :=
  clause 247 "@247" "3a786f42cdfcc758" [
    express .user .advice .provider [.«充分阅读理解特别是醒目标示限责»]]

-- 范围 · 阿里云大陆网站或阿里云客户端，排除阿里云国际站时，双方对应的效果为适用浏览注册等网站服务
def paragraph_328 : Clause :=
  clause 328 "1.1" "5d3dfb785376812f" [
    express .parties .effect .provider [.«适用浏览注册等网站服务»]
      { alternatives := [.«阿里云大陆网站», .«阿里云客户端»],
        excluded := [.«阿里云国际站»] }]

-- 专项 · 使用或购买具体云服务时，用户可能另行确认云服务条款
def paragraph_505 : Clause :=
  clause 505 "1.2" "1f1ed45cc44de348" [
    express .user .possibility .provider [.«另行确认云服务条款»] { required := [.«使用或购买具体云服务»] },
    express .user .advice .provider [.«另作阅读理解及选择»]
      { required := [.«使用或购买具体云服务»] }]
    (needs := ["云服务条款@ACP"])

-- 资格 · 完成注册或按许可实际使用时，用户应具有完全民事权利能力和行为能力
def paragraph_620 : Clause :=
  clause 620 "2.1.1" "2b315077e93ba2c8" [
    express .user .duty .provider [.«具有完全民事权利能力和行为能力»] { alternatives := [.«完成注册», .«按许可实际使用»] }]

-- 资格 · 未成年或限制民事行为能力时，用户对应的效果为不具注册主体资格
def paragraph_707 : Clause :=
  clause 707 "2.1.2" "a96d3bb3d5812a4a" [
    express .user .effect .provider [.«不具注册主体资格»] { alternatives := [.«未成年», .«限制民事行为能力»] },
    express .user .liability .provider [.«不当注册全部后果»]
      { required := [.«不当注册»],
        alternatives := [.«未成年», .«限制民事行为能力»] },
    express .guardian .liability .provider [.«不当注册全部后果»]
      { required := [.«不当注册»],
        alternatives := [.«未成年», .«限制民事行为能力»] }]

-- 限制 · 用户应确保不属贸易限制制裁等受限对象
def paragraph_772 : Clause :=
  clause 772 "2.1.3" "95aeabcf72e1de2d" [
    express .user .duty .provider [.«确保不属贸易限制制裁等受限对象»],
    express .user .possibility .provider [.«无法正常注册使用»] { required := [.«属受限对象»] }]

-- 注册 · 按提示填报且阅读并同意且完成注册时，用户可取得账户成为用户
def paragraph_853 : Clause :=
  clause 853 "2.2.1" "b2178c11de5f0993" [
    express .user .permission .provider [.«取得账户成为用户»] { required := [.«按提示填报», .«阅读并同意», .«完成注册»] }]

-- 标识 · 用户可选账号密码或手机动态验证或授权第三方关联或其他注册方式
def paragraph_915 : Clause :=
  clause 915 "2.2.2" "c0439d293939ed46" [
    express .user .permission .provider [.«选账号密码或手机动态验证或授权第三方关联或其他注册方式»],
    express .provider .possibility .user [.«自动生成账号ID»] { required := [.«注册阿里云账户»] },
    express .parties .effect .provider [.«账户含名称密码手机获授权第三方账户等信息»]]

-- 名称 · 用户不得设违法违公德违管理规范或身份易混淆账户名
def paragraph_1136 : Clause :=
  clause 1136 "2.2.3" "399a914a4f2bb0ca" [
    express .user .ban .provider [.«设违法违公德违管理规范或身份易混淆账户名»],
    express .user .possibility .provider [.«注册失败»] { required := [.«账户名违规»] },
    express .provider .power .user [.«注销违规名称账号»] { required := [.«账户名违规», .«已经通知用户»] }]

-- 资料 · 用户应按法或页面要求准确提供并及时更新真实完整账户信息
def paragraph_1225 : Clause :=
  clause 1225 "2.2.4" "34b3b8e3854842e5" [
    express .user .duty .provider [.«按法或页面要求准确提供并及时更新真实完整账户信息»],
    express .provider .power .user [.«询问或通知改正»]
      { alternatives := [.«资料错误», .«资料不实», .«资料过时», .«资料不完整»] },
    express .user .duty .provider [.«配合按要求提供更新资料»] { required := [.«平台提出补正要求»] },
    express .user .liability .provider [.«无法使用账号及使用损失»] { required := [.«资料瑕疵致不能使用或损失»] }]

-- 验证 · 部分云服务开通时，平台可能要求更多身份资料并验证
def paragraph_1424 : Clause :=
  clause 1424 "2.2.5" "28a89b2a87ecd8f2" [
    express .provider .possibility .user [.«要求更多身份资料并验证»] { required := [.«部分云服务开通»] },
    express .user .effect .provider [.«缺少相关云服务资格»]
      { required := [.«该服务要求进一步核验»],
        excluded := [.«已通过所需认证验证»] }]

-- 关联 · 单一账户原则上独立，设备等重合只作平台判断材料
def paragraph_1512 : Clause :=
  clause 1512 "2.2.6" "3c2417117799e785" [
    express .user .effect .provider [.«通常唯一身份标识»],
    express .user .permission .provider [.«各账号独立活动»] { excluded := [.«独立活动另有约定»] },
    express .provider .power .user [.«统一处理多账号»]
      { alternatives := [.«认定同一主体拥有多账号», .«认定关联主体拥有多账号»] }]

-- 变动 · 用户可登录网站使用云服务
def paragraph_1722 : Clause :=
  clause 1722 "2.3.1" "2c182e7a13fa7e13" [
    express .user .permission .provider [.«登录网站使用云服务»],
    express .provider .power .user [.«调整暂停或取消全部部分云服务及其特性功能用法内容»],
    express .provider .duty .user [.«官网发布调整»] { required := [.«调整暂停或取消云服务»] },
    express .user .duty .provider [.«及时查收理解调整»] { required := [.«调整暂停或取消云服务»] },
    express .user .ban .provider [.«继续购买或使用相关云服务»] { required := [.«不同意变更后任一条款»] },
    express .user .effect .provider [.«接受当时公示的网站条款和具体云服务最新条款»]
      { required := [.«使用云服务»] }]
    (needs := ["具体云服务条款@ACP"])

-- 跟进 · 平台可能邮件站内信短信电话等告知进展并提示下一步
def paragraph_2008 : Clause :=
  clause 2008 "2.3.2" "69d1ba32bb46359f" [
    express .provider .possibility .user [.«邮件站内信短信电话等告知进展并提示下一步»],
    express .user .duty .provider [.«及时登录查看及交易»] { required := [.«服务过程中»] }]

-- 转移 · 用户对应的效果为单一账号仅对应唯一法律主体
def paragraph_2092 : Clause :=
  clause 2092 "2.3.3" "ce360e5a1ada82e0" [
    express .user .effect .provider [.«单一账号仅对应唯一法律主体»],
    express .user .ban .provider [.«转让转借租售赠与或让他人继承云账号»]
      { excluded := [.«法律明定», .«司法裁定», .«阿里云同意»] }]

-- 保密 · 用户应自设保管账户信息并保密密码及验证码等、上网结束正确退出
def paragraph_2178 : Clause :=
  clause 2178 "2.3.4" "d37f23064d558b0a" [
    express .user .duty .provider [.«自设保管账户信息并保密密码及验证码等», .«上网结束正确退出»]]

-- 盗用 · 发现未授权使用账号时，用户应立即通知平台
def paragraph_2267 : Clause :=
  clause 2267 "2.3.5" "bcdba01b908d569b" [
    express .user .duty .provider [.«立即通知平台»] { required := [.«发现未授权使用账号»] },
    express .provider .duty .user [.«协助冻结改密等安全设置»] { required := [.«接到盗用通知»] },
    express .provider .effect .user [.«处理请求需合理时间»],
    express .provider .disclaimer .user [.«相关损失后果»] { alternatives := [.«采取行动前已发生», .«用户引发»] }]

-- 安防 · 平台应提供免费安全配置提示基础监控告警等能力
def paragraph_2397 : Clause :=
  clause 2397 "2.3.6" "371446e672fdb558" [
    express .provider .duty .user [.«提供免费安全配置提示基础监控告警等能力»],
    express .provider .permission .user [.«为高危告警获取AK及活动记录»] { required := [.«实现安全监控能力»] },
    express .user .liability .provider [.«账号安全第一责任»],
    express .provider .disclaimer .user [.«免费安全服务效果质量保证»],
    express .provider .disclaimer .user [.«鉴权泄露后果»] { alternatives := [.«AK泄露», .«其他鉴权方式泄露»] }]

-- 冻结 · 有第三章冻结情形时，平台可能冻结全部或部分权限或功能
def paragraph_2663 : Clause :=
  clause 2663 "@2663" "2b26efd903df3c1a" [
    express .provider .possibility .user [.«冻结全部或部分权限或功能»] { required := [.«有第三章冻结情形»] },
    express .provider .duty .user [.«邮件站内信短信电话等通知»] { required := [.«冻结账号»] }]

-- 秩序 · 运行和交易安全需要，破坏或试图破坏交易秩序或有此可能或冒用品牌有误导嫌疑或意图映射关联时，平台可能冻结全部或部分权限或功能
def paragraph_2745 : Clause :=
  clause 2745 "3.1.1" "e532e85599788223" [
    express .provider .possibility .user [.«冻结全部或部分权限或功能»]
      { required := [.«运行和交易安全需要»],
        alternatives := [.«破坏或试图破坏交易秩序或有此可能», .«冒用品牌有误导嫌疑», .«意图映射关联»] }] (sources := [2663])

-- 违约 · 违反网站服务条款或违反网站规则规范服务说明或违反其他服务协议条款时，平台可能冻结全部或部分权限或功能
def paragraph_2897 : Clause :=
  clause 2897 "3.1.2" "7e32372abc12d22e" [
    express .provider .possibility .user [.«冻结全部或部分权限或功能»]
      { alternatives := [.«违反网站服务条款», .«违反网站规则规范服务说明», .«违反其他服务协议条款»] }] (sources := [2663])
    (needs := ["云平台安全规则", "交易规则", "管理规范"])

-- 违法 · 违反法律法规政策或法律文书时，平台可能冻结全部或部分权限或功能
def paragraph_2964 : Clause :=
  clause 2964 "3.1.3" "32583b6e874cd18b" [
    express .provider .possibility .user [.«冻结全部或部分权限或功能»]
      { required := [.«违反法律法规政策或法律文书»] }] (sources := [2663])

-- 反证 · 遭他人投诉且投诉人提供相关证据，排除按要求提供相反证据时，平台可能冻结全部或部分权限或功能
def paragraph_2993 : Clause :=
  clause 2993 "3.1.4" "13d9427c59619944" [
    express .provider .possibility .user [.«冻结全部或部分权限或功能»]
      { required := [.«遭他人投诉», .«投诉人提供相关证据»],
        excluded := [.«按要求提供相反证据»] }] (sources := [2663])

-- 异常 · 合理分析判断操作收益兑换等异常时，平台可能冻结全部或部分权限或功能
def paragraph_3040 : Clause :=
  clause 3040 "3.1.5" "b8e6096ac48301ae" [
    express .provider .possibility .user [.«冻结全部或部分权限或功能»]
      { required := [.«合理分析判断操作收益兑换等异常»] }] (sources := [2663])

-- 命令 · 有权机关要求冻结时，平台可能冻结全部或部分权限或功能
def paragraph_3077 : Clause :=
  clause 3077 "3.1.6" "2a56dbef1f47db1d" [
    express .provider .possibility .user [.«冻结全部或部分权限或功能»]
      { required := [.«有权机关要求冻结»] }] (sources := [2663])

-- 类似 · 合理判断同一用户有同性质行为或类似风险时，平台可能冻结全部或部分权限或功能
def paragraph_3099 : Clause :=
  clause 3099 "3.1.7" "b595ffec3e0d0e10" [
    express .provider .possibility .user [.«冻结全部或部分权限或功能»]
      { required := [.«合理判断同一用户有同性质行为或类似风险»] }] (sources := [2663])

-- 注销 · 总领句和末项有权无义务须合读，分列闲置条件本身与平台决定两种解释
def paragraph_3155 : Clause :=
  clause 3155 "3.2.1" "7a6d383d7d446ade" [
    express .provider .effect .user [.«账号将注销»] { required := [.«发生所列注销事由»] }]

-- 主动 · 本人申请且已依法依流程处理完成时，平台对应的效果为完成主动注销
def paragraph_3184 : Clause :=
  clause 3184 "3.2.1.1" "7b7f887d2872b3d8" [
    express .provider .effect .user [.«完成主动注销»]
      { required := [.«本人申请», .«已依法依流程处理完成»] }] (sources := [3155])
    (needs := ["账号注销协议@ACLC"])

-- 强制 · 第三章冻结情形严重或有权机关要求注销时，平台对应的效果为注销相关账号
def paragraph_3246 : Clause :=
  clause 3246 "3.2.1.2" "bdba86bfa7532314" [
    express .provider .effect .user [.«注销相关账号»] { alternatives := [.«第三章冻结情形严重», .«有权机关要求注销»] },
    express .provider .duty .user [.«邮件短信电话等通知»]
      { required := [.«注销相关账户»],
        alternatives := [.«第三章冻结情形严重», .«有权机关要求注销»] }] (sources := [3155])

-- 闲置 · 资格与实际选择分开，另检验机械套用总领句的后果
def paragraph_3331 : Clause :=
  clause 3331 "3.2.1.3" "14d181f180bab3c6" [
    express .provider .power .user [.«闲置注销»]
      { required := [.«含冻结期连续十二个月未登录网站»],
        excluded := [.«存在未到期云服务»] },
    express .provider .noDuty .user [.«闲置注销»]
      { required := [.«含冻结期连续十二个月未登录网站»],
        excluded := [.«存在未到期云服务»] },
    express .provider .effect .user [.«账号将注销»]
      { required := [.«含冻结期连续十二个月未登录网站»],
        excluded := [.«存在未到期云服务»] } (reading := .headingConsequence),
    express .provider .effect .user [.«账号将注销»]
      { required := [.«含冻结期连续十二个月未登录网站», .«平台选择闲置注销»],
        excluded := [.«存在未到期云服务»] } (reading := .idleDecision)] (sources := [3155])

-- 影响 · 下列效果均以实际注销为条件
def paragraph_3408 : Clause :=
  clause 3408 "3.2.2" "564335c694f59862" [] (reason := "下列效果均以实际注销为条件")

-- 登录 · 账号已注销时，用户对应的效果为无法登录网站论坛和App等
def paragraph_3432 : Clause :=
  clause 3432 "3.2.2.1" "657491a12f8dbec1" [
    express .user .effect .provider [.«无法登录网站论坛和App等»]
      { required := [.«账号已注销»] }] (sources := [3408])

-- 控制 · 账号已注销时，用户对应的效果为无法访问控制面板
def paragraph_3460 : Clause :=
  clause 3460 "3.2.2.2" "5dd8ded703135aec" [
    express .user .effect .provider [.«无法访问控制面板»] { required := [.«账号已注销»] }] (sources := [3408])

-- 操作 · 账号已注销时，用户对应的效果为无法进行依赖账户权限的其他操作
def paragraph_3485 : Clause :=
  clause 3485 "3.2.2.3" "cb2ee753a433fd48" [
    express .user .effect .provider [.«无法进行依赖账户权限的其他操作»]
      { required := [.«账号已注销»] }] (sources := [3408])

-- 取回 · 账号已注销时，用户对应的效果为无法找回个人交易业务历史等资料
def paragraph_3512 : Clause :=
  clause 3512 "3.2.2.4" "845af0a299720648" [
    express .user .effect .provider [.«无法找回个人交易业务历史等资料»]
      { required := [.«账号已注销»] }] (sources := [3408])

-- 旧责 · 账号已注销时，用户对应的效果为不当然免减此前账户行为及责任
def paragraph_3550 : Clause :=
  clause 3550 "3.2.2.5" "c78054894d17d898" [
    express .user .effect .provider [.«不当然免减此前账户行为及责任»]
      { required := [.«账号已注销»] }] (sources := [3408])

-- 后续 · 注销后平台处理及履责条件
def paragraph_3595 : Clause :=
  clause 3595 "3.2.3" "b73c414cffd19ac4" [] (reason := "注销后平台处理及履责条件")

-- 留存 · 账号已注销，排除法律法规另有要求时，平台不得继续收存使用信息数据
def paragraph_3612 : Clause :=
  clause 3612 "3.2.3.1" "ccb250fe2ffacf20" [
    express .provider .ban .user [.«继续收存使用信息数据»]
      { required := [.«账号已注销»],
        excluded := [.«法律法规另有要求»] }] (sources := [3595])

-- 隔离 · 账号已注销时，平台应依法保障日常业务系统中数据不可检索访问
def paragraph_3678 : Clause :=
  clause 3678 "3.2.3.2" "b971c53aeee21f5f" [
    express .provider .duty .user [.«依法保障日常业务系统中数据不可检索访问»]
      { required := [.«账号已注销»] }] (sources := [3595])

-- 核身 · 账号已注销，监管要求或其他合法场景时，平台对应的效果为不影响依法确认注销前身份等义务
def paragraph_3741 : Clause :=
  clause 3741 "3.2.3.3" "427c609309f9ffe6" [
    express .provider .effect .user [.«不影响依法确认注销前身份等义务»]
      { required := [.«账号已注销»],
        alternatives := [.«监管要求», .«其他合法场景»] }] (sources := [3595])

-- 申诉 · 冻结账号或账号已注销时，用户应及时关注
def paragraph_3808 : Clause :=
  clause 3808 "@3808" "7215ce639ce026e5" [
    express .user .duty .provider [.«及时关注»] { alternatives := [.«冻结账号», .«账号已注销»] },
    express .user .permission .provider [.«按程序申诉»] { alternatives := [.«冻结账号», .«账号已注销»] }]

-- 复审 · 申诉解冻或解除注销时，用户应如实提供身份证明资料及其他文件
def paragraph_3849 : Clause :=
  clause 3849 "3.3.1" "b7ee116517cc704e" [
    express .user .duty .provider [.«如实提供身份证明资料及其他文件»] { required := [.«申诉解冻或解除注销»] },
    express .provider .power .user [.«决定是否同意申诉»] { required := [.«申诉解冻或解除注销»] },
    express .user .effect .provider [.«申诉不保证获准»] { required := [.«申诉解冻或解除注销»] }] (sources := [3808])

-- 未过 · 拒绝如实证明或审核未过，排除情形已合理纠正或已按闲置条款注销时，平台有权长期冻结且限制部分或全部功能
def paragraph_3970 : Clause :=
  clause 3970 "3.3.2" "99cef3d37e7342d8" [
    express .provider .power .user [.«长期冻结且限制部分或全部功能»]
      { alternatives := [.«拒绝如实证明», .«审核未过»],
        excluded := [.«情形已合理纠正», .«已按闲置条款注销»] },
    express .provider .power .user [.«闲置注销»]
      { required := [.«含冻结期连续十二个月未登录网站»],
        alternatives := [.«拒绝如实证明», .«审核未过»],
        excluded := [.«存在未到期云服务»] }] (sources := [3808])

-- 联动 · 同名多账户且违法违规违约致已有账号被冻结或注销且按具体风险作合理判断时，平台有权冻结或注销其他全部或部分账户
def paragraph_4077 : Clause :=
  clause 4077 "3.4" "07b35551aafc60b4" [
    express .provider .power .user [.«冻结或注销其他全部或部分账户»]
      { required := [.«同名多账户», .«违法违规违约致已有账号被冻结或注销», .«按具体风险作合理判断»] }]

-- 服务 · 用户可享受技术与信息服务
def paragraph_4188 : Clause :=
  clause 4188 "4.1" "1b5b1a5e712b1edb" [
    express .user .permission .provider [.«享受技术与信息服务»],
    express .user .duty .provider [.«依网站与具体购买条款及时付款及管理服务»]]

-- 保证 · 下列保证覆盖网站和具体云服务
def paragraph_4272 : Clause :=
  clause 4272 "4.2" "fb0eb0551de53aa0" [] (reason := "下列保证覆盖网站和具体云服务")

-- 行为 · 使用阿里云服务时，用户应遵守国家地方法律法规行业惯例和社会公德
def paragraph_4303 : Clause :=
  clause 4303 "4.2.1" "ff17bec4f3e4a7fa" [
    express .user .duty .provider [.«遵守国家地方法律法规行业惯例和社会公德»]
      { required := [.«使用阿里云服务»] }] (sources := [4272])

-- 违法 · 使用阿里云服务时，用户不得违法违规违反政策内容
def paragraph_4374 : Clause :=
  clause 4374 "4.2.1@4374" "aaa8c691a4d33cf2" [
    express .user .ban .provider [.«违法违规违反政策内容»]
      { required := [.«使用阿里云服务»] } (ways := [.store, .publish, .transmit])] (sources := [4272, 4303])

-- 宣传 · 使用阿里云服务时，用户不得违规政治宣传及新闻信息
def paragraph_4398 : Clause :=
  clause 4398 "4.2.1@4398" "d526a38665dd414d" [
    express .user .ban .provider [.«违规政治宣传及新闻信息»]
      { required := [.«使用阿里云服务»] } (ways := [.store, .publish, .transmit])] (sources := [4272, 4303])

-- 国安 · 使用阿里云服务时，用户不得涉国家秘密及安全信息
def paragraph_4421 : Clause :=
  clause 4421 "4.2.1@4421" "60df2fc2847b270b" [
    express .user .ban .provider [.«涉国家秘密及安全信息»]
      { required := [.«使用阿里云服务»] } (ways := [.store, .publish, .transmit])] (sources := [4272, 4303])

-- 内容 · 使用阿里云服务时，用户不得迷信淫秽色情下流及教唆犯罪信息
def paragraph_4440 : Clause :=
  clause 4440 "4.2.1@4440" "cadbb4d4d72691a6" [
    express .user .ban .provider [.«迷信淫秽色情下流及教唆犯罪信息»]
      { required := [.«使用阿里云服务»] } (ways := [.store, .publish, .transmit])] (sources := [4272, 4303])

-- 赌博 · 使用阿里云服务时，用户不得博彩有奖赌博游戏及违反民族宗教政策信息
def paragraph_4471 : Clause :=
  clause 4471 "4.2.1@4471" "8c99d63dbdadca96" [
    express .user .ban .provider [.«博彩有奖赌博游戏及违反民族宗教政策信息»]
      { required := [.«使用阿里云服务»] } (ways := [.store, .publish, .transmit])] (sources := [4272, 4303])

-- 安全 · 使用阿里云服务时，用户不得妨碍互联网运行安全信息
def paragraph_4500 : Clause :=
  clause 4500 "4.2.1@4500" "eed97f7804f9d364" [
    express .user .ban .provider [.«妨碍互联网运行安全信息»]
      { required := [.«使用阿里云服务»] } (ways := [.store, .publish, .transmit])] (sources := [4272, 4303])

-- 侵权 · 使用阿里云服务时，用户不得侵权损害社会秩序治安公德的内容
def paragraph_4517 : Clause :=
  clause 4517 "4.2.1@4517" "8c1f2b8735e77e75" [
    express .user .ban .provider [.«侵权损害社会秩序治安公德的内容»]
      { required := [.«使用阿里云服务»] } (ways := [.store, .publish, .transmit])] (sources := [4272, 4303])

-- 帮助 · 使用阿里云服务时，用户不得为他人发布违规信息提供便利
def paragraph_4561 : Clause :=
  clause 4561 "4.2.1@4561" "7efd07614ea71bcc" [
    express .user .ban .provider [.«为他人发布违规信息提供便利»]
      { required := [.«使用阿里云服务»] } (ways := [.assist])] (sources := [4272, 4303])

-- 破坏 · 使用阿里云服务时，用户不得破坏或试图破坏网络安全及扰乱平台或客户网站
def paragraph_4630 : Clause :=
  clause 4630 "4.2.2" "fcae07cde1d4965c" [
    express .user .ban .provider [.«破坏或试图破坏网络安全及扰乱平台或客户网站»]
      { required := [.«使用阿里云服务»] }] (sources := [4272])

-- 遵约 · 使用阿里云服务时，用户应遵守网站服务条款
def paragraph_4692 : Clause :=
  clause 4692 "4.2.3" "662669cf7aefdfd0" [
    express .user .duty .provider [.«遵守网站服务条款»] { required := [.«使用阿里云服务»] }] (sources := [4272])

-- 处置 · 违反第四章保证时，平台有权依条款删除信息中止或终止服务、冻结或注销账号部分或全部功能
def paragraph_4719 : Clause :=
  clause 4719 "4.2.3@4719" "cc189c7a73039c9b" [
    express .provider .power .user [.«依条款删除信息中止或终止服务», .«冻结或注销账号部分或全部功能»]
      { required := [.«违反第四章保证»] }] (sources := [4272])

-- 顾问 · 跟进需求时，平台可能将联系人账户公司及项目资料录入客户关系系统
def paragraph_4795 : Clause :=
  clause 4795 "5.1" "2aaca95032dd4b8b" [
    express .provider .possibility .user [.«将联系人账户公司及项目资料录入客户关系系统»] { required := [.«跟进需求»] },
    express .external .permission .user [.«查看相关信息»] { required := [.«对接服务顾问»] },
    express .external .permission .user [.«联系用户»] { required := [.«对接服务顾问», .«联系必要»] }]

-- 境外 · 购买境外产品或服务且提供服务所必需时，平台可能安排境外顾问对接需求
def paragraph_4919 : Clause :=
  clause 4919 "5.2" "0214ca80d485c311" [
    express .provider .possibility .user [.«安排境外顾问对接需求»] { required := [.«购买境外产品或服务», .«提供服务所必需»] },
    express .external .possibility .user [.«境外顾问查阅基本信息»] { required := [.«安排境外顾问»] },
    express .provider .duty .user [.«采取必要合规保障»] { required := [.«安排境外顾问»] },
    express .user .permission .provider [.«官网工单或电话咨询相关问题»],
    express .provider .duty .user [.«十五日内回复相关请求»] { required := [.«收到相关请求»] }]

-- 隐私 · 用户可参阅法律声明及隐私权政策
def paragraph_5339 : Clause :=
  clause 5339 "5.3" "379048a7a3c467ea" [
    express .user .permission .provider [.«参阅法律声明及隐私权政策»]] (needs := ["法律声明及隐私权政策@ACLP"])

-- 成果 · 排除用户同意时，平台不得擅用修改复制公开传播改变散布发行发表用户知识产权成果
def paragraph_5402 : Clause :=
  clause 5402 "6.1" "7ed0224582c5e598" [
    express .provider .ban .user [.«擅用修改复制公开传播改变散布发行发表用户知识产权成果»] { excluded := [.«用户同意»] }]

-- 通知 · 认为网页可能侵权时，任何人可提出书面权利通知
def paragraph_5471 : Clause :=
  clause 5471 "6.2" "06d5ebd510a8ddb4" [
    express .anyone .permission .provider [.«提出书面权利通知»] { required := [.«认为网页可能侵权»] },
    express .provider .duty .user [.«依法尽快处理»] { required := [.«收到知识产权权利人合格通知»] }]

-- 标识 · 排除另行说明时，平台对应的效果为标识服务名技术文档等相关权利权益含更新扩展等归平台关联方
def paragraph_5594 : Clause :=
  clause 5594 "6.3" "b4d86dc34263be26" [
    express .provider .effect .user [.«标识服务名技术文档等相关权利权益含更新扩展等归平台关联方»] { excluded := [.«另行说明»] }]

-- 技术 · 用户不得攻击官网、修改改编翻译云服务软件技术材料、逆向等取得云服务源码
def paragraph_5762 : Clause :=
  clause 5762 "6.4" "5e22167c68fe8fe2" [
    express .user .ban .provider [.«攻击官网», .«修改改编翻译云服务软件技术材料», .«逆向等取得云服务源码»],
    express .user .liability .provider [.«违规全部法律后果»] { required := [.«违反技术限制»] },
    express .provider .power .user [.«依法追责»] { required := [.«违反技术限制»] }]

-- 侵权 · 用户应尊重平台及第三方合法权利
def paragraph_5874 : Clause :=
  clause 5874 "6.5" "68b27235e5a637d8" [
    express .user .duty .provider [.«尊重平台及第三方合法权利»],
    express .user .duty .provider [.«保障平台雇员股东伙伴等免受影响损失»] { required := [.«发生相关违法侵权事件»] },
    express .provider .power .user [.«终止服务并不退款»] { alternatives := [.«侵犯阿里云权益», .«侵犯第三方权益»] }]

-- 保密 · 平台应对注册使用中提交或知悉的信息采取保密措施
def paragraph_6012 : Clause :=
  clause 6012 "@6012" "413af3773c083e90" [
    express .provider .duty .user [.«对注册使用中提交或知悉的信息采取保密措施»],
    express .provider .ban .user [.«向第三方披露用户信息»]
      { excluded := [.«约定允许提供», .«法律或职权部门要求提供», .«无违约地已公开或可公开获得», .«提供所请求服务所必需»] }]

-- 约定 · 约定允许提供时，平台对应的效果为保密披露例外
def paragraph_6064 : Clause :=
  clause 6064 "7.1" "39bdebee35b76ec2" [
    express .provider .effect .user [.«保密披露例外»]
      { required := [.«约定允许提供»] }] (sources := [6012])
    (needs := ["相关合同及在线条款"])

-- 依法 · 法律或职权部门要求提供时，平台对应的效果为保密披露例外
def paragraph_6108 : Clause :=
  clause 6108 "7.2" "2051c34c7c10e1f5" [
    express .provider .effect .user [.«保密披露例外»]
      { required := [.«法律或职权部门要求提供»] }] (sources := [6012])

-- 已知 · 无违约地已公开或可公开获得时，平台对应的效果为保密披露例外
def paragraph_6141 : Clause :=
  clause 6141 "7.3" "a3aee46f25ec9e87" [
    express .provider .effect .user [.«保密披露例外»]
      { required := [.«无违约地已公开或可公开获得»] }] (sources := [6012])

-- 必要 · 提供所请求服务所必需时，平台对应的效果为保密披露例外
def paragraph_6183 : Clause :=
  clause 6183 "7.4" "52320e98104229e0" [
    express .provider .effect .user [.«保密披露例外»] { required := [.«提供所请求服务所必需»] }] (sources := [6012])

-- 出口 · 双方应遵守中国及其他适用出口管制制裁规则
def paragraph_6211 : Clause :=
  clause 6211 "@6211" "a4d3c9e72ec178e8" [
    express .parties .duty .provider [.«遵守中国及其他适用出口管制制裁规则»],
    express .user .ban .provider [.«产品服务用于军事或大规模杀伤性武器相关用户用途及禁限用途»],
    express .user .ban .provider [.«向禁限目的地实体个人提供受控产品技术软件服务»] { excluded := [.«主管机关许可»] },
    express .external .ban .provider [.«向禁限目的地实体个人提供受控产品技术软件服务»]
      { required := [.«经用户授权使用»],
        excluded := [.«主管机关许可»] }]

-- 事件 · 平台应及时响应依法按标准管理安全事件
def paragraph_6443 : Clause :=
  clause 6443 "@6443" "3af6c031654f9848" [
    express .provider .duty .user [.«及时响应依法按标准管理安全事件»],
    express .provider .duty .user [.«依法及时告知相关情况»] { required := [.«涉用户资产安全事件»] },
    express .user .permission .provider [.«通过工单电话等主动联系»] { required := [.«涉用户资产安全事件»] }]

-- 索赔 · 使用服务引发或违反本条款引发或账户下行为引发时，用户承担的责任为承担第三方索赔
def paragraph_6604 : Clause :=
  clause 6604 "10.1" "a42b5a6e40d875e6" [
    express .user .liability .provider [.«承担第三方索赔»]
      { alternatives := [.«使用服务引发», .«违反本条款引发», .«账户下行为引发»] },
    express .user .duty .provider [.«负责处理并赔偿平台及关联公司全部损失责任»]
      { required := [.«相关方遭第三方索赔»],
        alternatives := [.«使用服务引发», .«违反本条款引发», .«账户下行为引发»] }]

-- 限责 · 适用法允许且与本条款有关时，平台声明免于承担间接惩罚特殊派生损失赔偿
def paragraph_6728 : Clause :=
  clause 6728 "10.2" "4097525ad11ec7aa" [
    express .provider .disclaimer .user [.«间接惩罚特殊派生损失赔偿»] { required := [.«适用法允许», .«与本条款有关»] }]

-- 守法 · 使用服务期间时，用户应遵守中国法律
def paragraph_6796 : Clause :=
  clause 6796 "10.3" "d045870b0ea6811e" [
    express .user .duty .provider [.«遵守中国法律»] { required := [.«使用服务期间»] },
    express .user .ban .provider [.«危害网络安全或用服务侵害名誉隐私知识产权等»] { required := [.«使用服务期间»] },
    express .provider .disclaimer .user [.«用户使用服务违法违约责任»]]

-- 发布 · 在论坛社区云市场等提供信息时，用户承担的责任为依法承担自行提供内容全部责任
def paragraph_6910 : Clause :=
  clause 6910 "10.4" "2ce116544d391b39" [
    express .user .liability .provider [.«依法承担自行提供内容全部责任»] { required := [.«在论坛社区云市场等提供信息»] }]

-- 市场 · 经网站等取得第三方服务时，第三方承担的责任为对所提供服务负责
def paragraph_7012 : Clause :=
  clause 7012 "10.5" "0e7e607b84c227ea" [
    express .external .liability .user [.«对所提供服务负责»] { required := [.«经网站等取得第三方服务»] },
    express .provider .disclaimer .user [.«第三方服务责任»] { required := [.«经网站等取得第三方服务»] }]

-- 示例 · 平台可能展示参考代码软件
def paragraph_7107 : Clause :=
  clause 7107 "10.6" "6f4e6414d4166b0f" [
    express .provider .possibility .user [.«展示参考代码软件»],
    express .user .possibility .provider [.«按说明下载二次开发等»] { required := [.«页面相应说明允许»] },
    express .user .duty .provider [.«遵守第三方开源要求»] { required := [.«第三方开源软件»] },
    express .provider .effect .user [.«声明所涉代码知识产权归平台»],
    express .user .duty .provider [.«明示权利人»] { required := [.«使用展示代码»] },
    express .provider .disclaimer .user [.«能否使用及使用展示代码软件工作后果»]]

-- 免费 · 免费试用或在免费额度内时，平台应支撑服务可用可靠
def paragraph_7299 : Clause :=
  clause 7299 "10.7" "3be47dae9c7875d8" [
    express .provider .duty .user [.«支撑服务可用可靠»] { alternatives := [.«免费试用», .«在免费额度内»] },
    express .provider .disclaimer .user [.«可用可靠承诺及使用或不能使用后果»]
      { alternatives := [.«免费试用», .«在免费额度内»] },
    express .provider .possibility .user [.«日后改为收费»] { required := [.«免费服务»] },
    express .provider .duty .user [.«收费前另行通知»] { required := [.«对免费服务改收费»] }]

-- 意外 · 平台对应的效果为按现有技术条件提供
def paragraph_7476 : Clause :=
  clause 7476 "@7476" "d10188fc41b00088" [
    express .provider .effect .user [.«按现有技术条件提供»],
    express .provider .effort .user [.«保障连贯及安全»],
    express .provider .disclaimer .user [.«服务无法正常提供责任»]
      { required := [.«法律允许»],
        alternatives := [.«不可抗力致无法正常提供», .«所列意外事件致无法正常提供»] }]

-- 定义 · 不能预见且发生及后果不能克服且发生及后果不能避免时，平台对应的效果为构成约定不可抗力
def paragraph_7598 : Clause :=
  clause 7598 "11.1" "2ab225de450bef7e" [
    express .provider .effect .user [.«构成约定不可抗力»]
      { required := [.«不能预见», .«发生及后果不能克服», .«发生及后果不能避免»] }] (sources := [7476])

-- 灾害 · 法律允许且不可抗力自然灾害致无法正常提供时，平台声明免于承担服务无法正常提供责任
def paragraph_7654 : Clause :=
  clause 7654 "11.1(1)" "5981b5bbc79f2055" [
    express .provider .disclaimer .user [.«服务无法正常提供责任»]
      { required := [.«法律允许», .«不可抗力自然灾害致无法正常提供»] }] (sources := [7476, 7598])

-- 社会 · 法律允许且罢工暴乱战争法规等不可抗力致无法正常提供时，平台声明免于承担服务无法正常提供责任
def paragraph_7680 : Clause :=
  clause 7680 "11.1(2)" "dd6d449168cde0a5" [
    express .provider .disclaimer .user [.«服务无法正常提供责任»]
      { required := [.«法律允许», .«罢工暴乱战争法规等不可抗力致无法正常提供»] }] (sources := [7476, 7598])

-- 公用 · 法律允许且供电通讯等公共因素致无法正常提供时，平台声明免于承担服务无法正常提供责任
def paragraph_7717 : Clause :=
  clause 7717 "11.2" "7de0f9fa8c8185a6" [
    express .provider .disclaimer .user [.«服务无法正常提供责任»]
      { required := [.«法律允许», .«供电通讯等公共因素致无法正常提供»] }] (sources := [7476])

-- 外因 · 法律允许且攻击病毒用户设备等非平台独立责任致无法正常提供时，平台声明免于承担服务无法正常提供责任
def paragraph_7745 : Clause :=
  clause 7745 "11.3" "df0f38c300084c34" [
    express .provider .disclaimer .user [.«服务无法正常提供责任»]
      { required := [.«法律允许», .«攻击病毒用户设备等非平台独立责任致无法正常提供»] }] (sources := [7476])

-- 维护 · 法律允许且短时间维护致无法正常提供，提前公告或提前通知时，平台声明免于承担服务无法正常提供责任
def paragraph_7780 : Clause :=
  clause 7780 "11.4" "44086a96c66cfe0e" [
    express .provider .disclaimer .user [.«服务无法正常提供责任»]
      { required := [.«法律允许», .«短时间维护致无法正常提供»],
        alternatives := [.«提前公告», .«提前通知»] }] (sources := [7476])

-- 争议 · 双方对应的效果为条款效力解释变更执行争议适用中国法
def paragraph_7849 : Clause :=
  clause 7849 "@7849" "744804f45d2f6b99" [
    express .parties .effect .provider [.«条款效力解释变更执行争议适用中国法»],
    express .parties .duty .provider [.«提交杭州西湖区法院»] { required := [.«本条款争议»] }]

-- 通知 · 平台可用网页公告邮件站内信短信电话系统消息即时通信等一种或多种通知、信赖联络资料完整准确有效
def paragraph_7924 : Clause :=
  clause 7924 "13.1" "69ef590aff0ef698" [
    express .provider .permission .user [.«用网页公告邮件站内信短信电话系统消息即时通信等一种或多种通知», .«信赖联络资料完整准确有效»],
    express .provider .effect .user [.«通知视为送达»] { required := [.«通知发送成功»] }]

-- 回函 · 向平台发通知，排除本条款另约或另签协议明确规定方式时，用户应按正式公布联系信息送达
def paragraph_8038 : Clause :=
  clause 8038 "13.2" "8c64cb9124408b09" [
    express .user .duty .provider [.«按正式公布联系信息送达»]
      { required := [.«向平台发通知»],
        excluded := [.«本条款另约», .«另签协议明确规定方式»] }]

-- 修订 · 平台有权变更条款及规则
def paragraph_8141 : Clause :=
  clause 8141 "14.1" "bb27adabb3a7acce" [
    express .provider .power .user [.«变更条款及规则»],
    express .provider .duty .user [.«公告或通知»] { required := [.«条款或规则变更»] },
    express .user .effect .provider [.«视为阅读理解接受并遵循修订»] { required := [.«变更后继续使用网站»] }]

-- 终止 · 账号已注销或协商一致终止网站服务时，双方对应的效果为网站条款终止
def paragraph_8258 : Clause :=
  clause 8258 "14.2" "dcd5f3edc7be84e2" [
    express .parties .effect .provider [.«网站条款终止»] { alternatives := [.«账号已注销», .«协商一致终止网站服务»] }]

-- 构成 · 双方对应的效果为条款网页规范服务说明操作文档及点击确认条件共同约束且可互释
def paragraph_8301 : Clause :=
  clause 8301 "15.1" "ee2de480014d5762" [
    express .parties .effect .provider [.«条款网页规范服务说明操作文档及点击确认条件共同约束且可互释»]]
    (needs := ["网站规则规范", "服务说明", "另行确认条款"])

-- 标题 · 双方对应的效果为章节标题无合同法律效力
def paragraph_8394 : Clause :=
  clause 8394 "15.2" "7920f89eb2ea1f46" [
    express .parties .effect .provider [.«章节标题无合同法律效力»]]

-- 分割 · 条款废止或条款无效或条款不可执行时，双方对应的效果为可分且其余效力执行不受影响
def paragraph_8430 : Clause :=
  clause 8430 "15.3" "768958d0a6bedfbe" [
    express .parties .effect .provider [.«可分且其余效力执行不受影响»]
      { alternatives := [.«条款废止», .«条款无效», .«条款不可执行»] }]

-- 让与 · 平台有权以公告站内信邮件等方式向关联公司转移全部或部分权义
def paragraph_8492 : Clause :=
  clause 8492 "15.4" "2346d0ffc51bb389" [
    express .provider .power .user [.«以公告站内信邮件等方式向关联公司转移全部或部分权义»]]

-- 委托 · 排除另有约定时，平台可能委托关联公司或其他主体提供具体服务
def paragraph_8571 : Clause :=
  clause 8571 "15.5" "8b7d41b4eae873d9" [
    express .provider .possibility .user [.«委托关联公司或其他主体提供具体服务»] { excluded := [.«另有约定»] },
    express .user .possibility .provider [.«与受托公司另行订约»] { required := [.«委托提供服务»] },
    express .user .advice .provider [.«充分阅读理解后选择»] { required := [.«与受托公司另订条款»] }]

-- 存续 · 网站条款终止时，双方对应的效果为保密知识产权准据管辖及性质应存续条款继续有效
def paragraph_8688 : Clause :=
  clause 8688 "15.6" "fe3846cad9e04298" [
    express .parties .effect .provider [.«保密知识产权准据管辖及性质应存续条款继续有效»] { required := [.«网站条款终止»] }]

-- 合作 · 平台应遵守自愿平等公平诚信并尊重自主经营权
def paragraph_8765 : Clause :=
  clause 8765 "15.7" "72f4561571b309f7" [
    express .provider .duty .user [.«遵守自愿平等公平诚信并尊重自主经营权»],
    express .user .permission .provider [.«向监督邮箱反映»] { required := [.«发现员工违反合作原则»] },
    express .provider .duty .user [.«保密客观调查处理»] { required := [.«收到相关反映»] }]

def agreement : Agreement where
  version := "alibaba-alibabacloud-useragreement-cn-77f88e1e35b2887d"
  operator := "阿里云计算有限公司（大陆网站和客户端，明确排除国际站）"
  clauses := [
    paragraph_51, paragraph_247, paragraph_328, paragraph_505,
    paragraph_620, paragraph_707, paragraph_772, paragraph_853,
    paragraph_915, paragraph_1136, paragraph_1225, paragraph_1424,
    paragraph_1512, paragraph_1722, paragraph_2008, paragraph_2092,
    paragraph_2178, paragraph_2267, paragraph_2397, paragraph_2663,
    paragraph_2745, paragraph_2897, paragraph_2964, paragraph_2993,
    paragraph_3040, paragraph_3077, paragraph_3099, paragraph_3155,
    paragraph_3184, paragraph_3246, paragraph_3331, paragraph_3408,
    paragraph_3432, paragraph_3460, paragraph_3485, paragraph_3512,
    paragraph_3550, paragraph_3595, paragraph_3612, paragraph_3678,
    paragraph_3741, paragraph_3808, paragraph_3849, paragraph_3970,
    paragraph_4077, paragraph_4188, paragraph_4272, paragraph_4303,
    paragraph_4374, paragraph_4398, paragraph_4421, paragraph_4440,
    paragraph_4471, paragraph_4500, paragraph_4517, paragraph_4561,
    paragraph_4630, paragraph_4692, paragraph_4719, paragraph_4795,
    paragraph_4919, paragraph_5339, paragraph_5402, paragraph_5471,
    paragraph_5594, paragraph_5762, paragraph_5874, paragraph_6012,
    paragraph_6064, paragraph_6108, paragraph_6141, paragraph_6183,
    paragraph_6211, paragraph_6443, paragraph_6604, paragraph_6728,
    paragraph_6796, paragraph_6910, paragraph_7012, paragraph_7107,
    paragraph_7299, paragraph_7476, paragraph_7598, paragraph_7654,
    paragraph_7680, paragraph_7717, paragraph_7745, paragraph_7780,
    paragraph_7849, paragraph_7924, paragraph_8038, paragraph_8141,
    paragraph_8258, paragraph_8301, paragraph_8394, paragraph_8430,
    paragraph_8492, paragraph_8571, paragraph_8688, paragraph_8765]

end Lean4Terms.Corporations.Alibaba.AlibabaCloud.CN.UserAgreement.Effective20250603H77f88e1e
