import Lean4Terms.Domains.Terms.Agreement

namespace Lean4Terms.Corporations.Alibaba.DingTalk.CN.Certified.Updated20240702Hc5708741

open Lean4Terms.Agreements

-- 版本 · 页面注明更新版本
def paragraph_26 : Clause :=
  clause 26 "@26" "16c64bf775bed39b" [] (reason := "页面注明更新版本")

-- 引言 · 认证企业组织服务入口
def paragraph_42 : Clause :=
  clause 42 "@42" "bf0dec4dc642a754" [] (reason := "认证企业组织服务入口")

-- 阅读 · 管理员应认真阅读理解遵守并确保成员遵守、重点阅读限责争议适用法条款
def paragraph_58 : Clause :=
  clause 58 "@58" "94ade491837fb7bd" [
    express .administrator .duty .provider [.«认真阅读理解遵守并确保成员遵守», .«重点阅读限责争议适用法条款»]]

-- 签署 · 按提示填报同意并完成认证或其他获准方式实际使用时，管理员对应的效果为代表组织接受全部内容且生效
def paragraph_221 : Clause :=
  clause 221 "@221" "2c20aef3e1f18b78" [
    express .administrator .effect .provider [.«代表组织接受全部内容且生效»]
      { alternatives := [.«按提示填报同意并完成认证», .«其他获准方式实际使用»] },
    express .administrator .ban .provider [.«以未读未获答复等主张无效或撤销»] { required := [.«已接受本协议»] }]

-- 角色 · 双方对应的效果为涉及认证用户获授权管理员及受邀在职在岗成员在线办公
def paragraph_383 : Clause :=
  clause 383 "@383" "e079512b9ff62d4f" [
    express .parties .effect .provider [.«涉及认证用户获授权管理员及受邀在职在岗成员在线办公»]]

-- 组织 · 授权管理员创建组织架构邀员注册或配置企业账号并使用办公应用时，组织对应的效果为包括认证和未认证法人政府组织合伙个体等
def paragraph_563 : Clause :=
  clause 563 "1" "cc916179817bc34e" [
    express .organization .effect .provider [.«包括认证和未认证法人政府组织合伙个体等»]
      { required := [.«授权管理员创建组织架构邀员注册或配置企业账号并使用办公应用»] }]

-- 认证 · 符合条件时，组织可工作台提交材料申请认证
def paragraph_757 : Clause :=
  clause 757 "2" "f1ee851ea5b75323" [
    express .organization .permission .provider [.«工作台提交材料申请认证»] { required := [.«符合条件»] },
    express .provider .power .organization [.«自行或委托审核决定认证»] { required := [.«组织申请认证»] }]

-- 变更 · 通过组织认证时，平台对应的效果为确认认证名称身份和标识及开通权益
def paragraph_910 : Clause :=
  clause 910 "3" "66b05532464f2bb2" [
    express .provider .effect .organization [.«确认认证名称身份和标识及开通权益»] { required := [.«通过组织认证»] },
    express .provider .power .organization [.«要求年审或重新认证»] { required := [.«通过组织认证»] },
    express .organization .duty .provider [.«申请变更认证»] { required := [.«已认证组织信息变更»] }]

-- 管理 · 经授权或指定且有平台操作权限时，管理员对应的效果为代表组织开通配置使用和签约并可注销组织
def paragraph_1148 : Clause :=
  clause 1148 "4" "ce6ca6f6337d012b" [
    express .administrator .effect .provider [.«代表组织开通配置使用和签约并可注销组织»]
      { required := [.«经授权或指定且有平台操作权限»] },
    express .organization .effect .provider [.«可设多个管理员»]]

-- 成员 · 受邀与主动申请后管理员核准的范围分读，须实际加入
def paragraph_1344 : Clause :=
  clause 1344 "5" "23f789b72131ba6f" [
    express .user .effect .provider [.«属认证组织最终用户»]
      { required := [.«加入钉钉认证组织», .«管理员同意»],
        alternatives := [.«管理员邀请», .«主动申请», .«成员邀请»] } (reading := .verifiedMember),
    express .user .effect .provider [.«属认证组织最终用户»]
      { required := [.«加入钉钉认证组织»],
        alternatives := [.«管理员邀请», .«主动申请», .«成员邀请且管理员同意»] } (reading := .inviteDefined),
    express .user .permission .organization [.«自选是否加入»] { required := [.«受邀加入组织»] }]

-- 数据 · 企业组织服务时，组织对应的效果为控制使用中提交产生含指派索取及工作管理数据
def paragraph_1466 : Clause :=
  clause 1466 "6" "28aa01891367bd4c" [
    express .organization .effect .provider [.«控制使用中提交产生含指派索取及工作管理数据»]
      { required := [.«企业组织服务»] }]
    (needs := ["钉钉隐私权政策@ADPZ"])

-- 受托 · 企业在线办公协同时，组织对应的效果为组织为个人信息处理者
def paragraph_1632 : Clause :=
  clause 1632 "7" "ba84d692ab9f657d" [
    express .organization .effect .user [.«组织为个人信息处理者»] { required := [.«企业在线办公协同»] },
    express .provider .effect .organization [.«按管理员操作配置受托收存用加工传供公开删除含个人信息的组织控制数据»]
      { required := [.«企业在线办公协同»] }]

-- 主体 · 双方对应的效果为签于杭州余杭并涵盖认证组织管理员及最终用户的下载安装使用复制及认证服务
def paragraph_1876 : Clause :=
  clause 1876 "1@1876" "d0e244cb6a2f4a6d" [
    express .parties .effect .provider [.«签于杭州余杭并涵盖认证组织管理员及最终用户的下载安装使用复制及认证服务»]]

-- 提供方 · 双方对应的效果为含钉钉中国钉钉科技云存储阿里云钱包支付宝中国网络技术及相关方
def paragraph_1987 : Clause :=
  clause 1987 "2@1987" "936badff5e48c785" [
    express .parties .effect .provider [.«含钉钉中国钉钉科技云存储阿里云钱包支付宝中国网络技术及相关方»]]
    (needs := ["阿里巴巴集团最新年报"])

-- 效力 · 双方对应的效果为正文与已发或将发并合理通知的政策规则等具有同等效力
def paragraph_2208 : Clause :=
  clause 2208 "1@2208" "50c71c4399476e18" [
    express .parties .effect .provider [.«正文与已发或将发并合理通知的政策规则等具有同等效力»]]
    (needs := ["钉钉服务协议@ADD", "钉钉隐私权政策@ADPZ", "钉钉公约", "钉钉企业组织认证规范", "钉钉违规信息处置规范"])

-- 修订 · 平台有权按需制定或修改协议及规则
def paragraph_2372 : Clause :=
  clause 2372 "2@2372" "1ab5fe8f4b0abf92" [
    express .provider .power .user [.«按需制定或修改协议及规则»],
    express .provider .duty .user [.«工作台客户端或官网提前七天公告»] { required := [.«协议或规则变更»] },
    express .provider .effect .user [.«变更取代原版并生效»] { required := [.«公告期届满»] },
    express .user .duty .provider [.«立即停止使用»] { required := [.«不同意变更»] },
    express .user .effect .provider [.«接受修订»] { alternatives := [.«变更后继续使用», .«变更后网站活动»] }]

-- 审核 · 申请认证时，组织应提交对应类型材料证明并担真实性合法性准确性瑕疵责任
def paragraph_2612 : Clause :=
  clause 2612 "1@2612" "04dcad61830429af" [
    express .organization .duty .provider [.«提交对应类型材料证明并担真实性合法性准确性瑕疵责任»] { required := [.«申请认证»] },
    express .provider .power .organization [.«自行或委托第三方审核决定认证»] { required := [.«申请认证»] },
    express .provider .duty .organization [.«在权限和能力范围合理谨慎形式审查»] { required := [.«申请认证»] },
    express .provider .disclaimer .organization [.«真实身份资质经营的实质审查保证»]] (needs := ["钉钉企业组织认证规范"])

-- 实人 · 平台应要求管理员账号实人认证
def paragraph_2959 : Clause :=
  clause 2959 "2@2959" "c3ca07b6ae544286" [
    express .provider .duty .administrator [.«要求管理员账号实人认证»],
    express .administrator .permission .provider [.«按客户端流程授权个人及敏感信息进行认证»],
    express .administrator .ban .provider [.«代表组织行使管理员权限并使用服务»] { excluded := [.«完成身份和资格验证»] }]

-- 服务 · 双方对应的效果为代表创建组织邀员配置开通及管理数字化办公
def paragraph_3114 : Clause :=
  clause 3114 "1@3114" "4aef1991a1850e61" [
    express .parties .effect .provider [.«代表创建组织邀员配置开通及管理数字化办公»]]

-- 名录 · 管理员对应的效果为导入通讯录邀请成员创建组织
def paragraph_3228 : Clause :=
  clause 3228 "1(1)" "22e133c2ca7122fb" [
    express .administrator .effect .provider [.«导入通讯录邀请成员创建组织»]] (sources := [3114])

-- 保护 · 平台对应的效果为展示认证标识及保护同名组织创建
def paragraph_3267 : Clause :=
  clause 3267 "1(2)" "17236d4cc0b52b2d" [
    express .provider .effect .organization [.«展示认证标识及保护同名组织创建»]] (sources := [3114])

-- 市场 · 平台对应的效果为提供入驻审核分发技术
def paragraph_3311 : Clause :=
  clause 3311 "1(3)" "5b84c682c410521e" [
    express .provider .effect .user [.«提供入驻审核分发技术»],
    express .administrator .permission .organization [.«代表组织付费选用第三方应用或内购»]
      { required := [.«已获组织授权»] },
    express .user .permission .provider [.«自主开通个人小程序等»],
    express .external .liability .user [.«对所供内容资料运营真实合法有效负全责»]
      { required := [.«市场开发者»] }] (sources := [3114])

-- 标准 · 双方对应的效果为含即时通讯会议文档项目知识库邮箱宜搭直播及审批人事财务差旅合同招聘薪酬考勤组织大脑教育跨组织服务
def paragraph_3487 : Clause :=
  clause 3487 "1(4)" "bb18c875d49012af" [
    express .parties .effect .provider [.«含即时通讯会议文档项目知识库邮箱宜搭直播及审批人事财务差旅合同招聘薪酬考勤组织大脑教育跨组织服务»]] (sources := [3114])

-- 套餐 · 组织对应的效果为付费充值消息电话会议群或钉盘扩容
def paragraph_3700 : Clause :=
  clause 3700 "1(5)" "b84c8f84510800e5" [
    express .organization .effect .provider [.«付费充值消息电话会议群或钉盘扩容»],
    express .user .permission .provider [.«免费消耗组织已购套餐»]
      { required := [.«在组织套餐内»] }] (sources := [3114])

-- 专属 · 组织可付费开通专属接口打包账号绑定存储安全审计等
def paragraph_3778 : Clause :=
  clause 3778 "1(6)" "be4ef6c2650067e3" [
    express .organization .permission .provider [.«付费开通专属接口打包账号绑定存储安全审计等»]] (sources := [3114])

-- 硬件 · 双方对应的效果为涵盖智能前台考勤门禁路由打印云盒等
def paragraph_3855 : Clause :=
  clause 3855 "1(7)" "7fbfc74c0bb43382" [
    express .parties .effect .provider [.«涵盖智能前台考勤门禁路由打印云盒等»]] (sources := [3114])

-- 助理 · 平台对应的效果为含钉钉拥有运营标名助理的生成功能
def paragraph_3921 : Clause :=
  clause 3921 "1(8)" "06c3a13f33f236db" [
    express .provider .effect .user [.«含钉钉拥有运营标名助理的生成功能»],
    express .provider .effect .user [.«本协议不适用特定助理»]
      { alternatives := [.«企业自建助理», .«企业委托定制助理», .«市场第三方助理»] }] (sources := [3114])

-- 其他 · 双方对应的效果为含会员皮肤工作台配置商业套件等
def paragraph_4140 : Clause :=
  clause 4140 "1(9)" "e259682af7b130b3" [
    express .parties .effect .provider [.«含会员皮肤工作台配置商业套件等»]] (sources := [3114])

-- 版本 · 需求变化或版本不同或服务方单方判断时，平台可能优化修改组织服务
def paragraph_4185 : Clause :=
  clause 4185 "2@4185" "9a4b35edd80d9701" [
    express .provider .possibility .user [.«优化修改组织服务»]
      { alternatives := [.«需求变化», .«版本不同», .«服务方单方判断»] }]

-- 排除 · 平台对应的效果为认证办公服务不含第三方应用自建集成组件接口支付双呼表情包等第三方服务
def paragraph_4237 : Clause :=
  clause 4237 "3@4237" "b86ba3dcd663f4ce" [
    express .provider .effect .user [.«认证办公服务不含第三方应用自建集成组件接口支付双呼表情包等第三方服务»]]

-- 操作 · 已获组织授权时，管理员有权代表组织经工作台开通设置管理使用
def paragraph_4508 : Clause :=
  clause 4508 "@4508" "02d3e40551162dd7" [
    express .administrator .power .provider [.«代表组织经工作台开通设置管理使用»] { required := [.«已获组织授权»] }]

-- 权限 · 已获组织授权时，管理员有权设置架构管理成员通讯录及展示
def paragraph_4587 : Clause :=
  clause 4587 "1)" "e9138eb7896f524f" [
    express .administrator .power .provider [.«设置架构管理成员通讯录及展示»]
      { required := [.«已获组织授权»] }] (sources := [4508])

-- 权限 · 已获组织授权时，管理员有权开通配置管理钉钉第三方和自建服务
def paragraph_4621 : Clause :=
  clause 4621 "2)" "8686d15f26a7d4f8" [
    express .administrator .power .provider [.«开通配置管理钉钉第三方和自建服务»]
      { required := [.«已获组织授权»] }] (sources := [4508])

-- 权限 · 已获组织授权时，管理员有权管理花名册关怀入转合同离职假期等人事事项
def paragraph_4663 : Clause :=
  clause 4663 "3)" "238653ee45a6bda4" [
    express .administrator .power .provider [.«管理花名册关怀入转合同离职假期等人事事项»]
      { required := [.«已获组织授权»] }] (sources := [4508])

-- 权限 · 已获组织授权时，管理员有权开通付费套餐供最终用户免费使用
def paragraph_4726 : Clause :=
  clause 4726 "4)" "9bcbdc1e1c298d5d" [
    express .administrator .power .provider [.«开通付费套餐供最终用户免费使用»]
      { required := [.«已获组织授权»] }] (sources := [4508])

-- 权限 · 已获组织授权时，管理员有权查阅付费消耗
def paragraph_4757 : Clause :=
  clause 4757 "5)" "943eec00dff59a5c" [
    express .administrator .power .provider [.«查阅付费消耗»]
      { required := [.«已获组织授权»] }] (sources := [4508])

-- 权限 · 已获组织授权时，管理员有权配置企业主页
def paragraph_4777 : Clause :=
  clause 4777 "6)" "f16190dd825f3902" [
    express .administrator .power .provider [.«配置企业主页»]
      { required := [.«已获组织授权»] }] (sources := [4508])

-- 权限 · 已获组织授权时，管理员有权使用其他工作台服务
def paragraph_4789 : Clause :=
  clause 4789 "7)" "19ae45fa10f21575" [
    express .administrator .power .provider [.«使用其他工作台服务»]
      { required := [.«已获组织授权»] }] (sources := [4508])

-- 代表 · 组织对应的效果为管理员设置操作代表组织
def paragraph_4807 : Clause :=
  clause 4807 "7)@4807" "08c7aaae549da9ad" [
    express .organization .effect .provider [.«管理员设置操作代表组织»],
    express .organization .advice .provider [.«自行管理解决授权配置或联系协助重设»] { required := [.«组织有异议»] },
    express .provider .disclaimer .organization [.«管理员授权或实际登录设置操作责任»] { excluded := [.«法律另有规定»] }]

-- 开发 · 组织可用开放工具自建委托开发集成应用供成员使用
def paragraph_4970 : Clause :=
  clause 4970 "1@4970" "d1a7b499d17b6f87" [
    express .organization .permission .provider [.«用开放工具自建委托开发集成应用供成员使用»],
    express .administrator .permission .provider [.«付费开通第三方应用含内购»]]

-- 责任 · 自建委托开发集成或第三方应用时，平台对应的效果为仅提供平台技术支持
def paragraph_5155 : Clause :=
  clause 5155 "2@5155" "def8c72026ceed49" [
    express .provider .effect .user [.«仅提供平台技术支持»] { required := [.«自建委托开发集成或第三方应用»] },
    express .organization .liability .provider [.«自建委托开发或集成应用全部责任»],
    express .external .liability .user [.«对所供内容资料运营真实合法有效负全责»] { required := [.«第三方应用服务商»] }]

-- 处理 · 企业服务开通使用且组织控制数据时，平台对应的效果为依管理员指令收存用加工传供公开删除各格式数据含成员个人信息
def paragraph_5303 : Clause :=
  clause 5303 "1@5303" "647d51a9c9742e71" [
    express .provider .effect .organization [.«依管理员指令收存用加工传供公开删除各格式数据含成员个人信息»]
      { required := [.«企业服务开通使用», .«组织控制数据»] }]

-- 委托 · 组织控制数据中的个人信息
def paragraph_5544 : Clause :=
  clause 5544 "2@5544" "c1e3efa975226f73" [] (reason := "组织控制数据中的个人信息")

-- 必要 · 订履本人合同所必需或依法劳动规章及集体合同人事必需时，组织可作为处理者处理并委托平台处理最终用户个人信息
def paragraph_5598 : Clause :=
  clause 5598 "2(1)" "5f39b6125e48ddc5" [
    express .organization .permission .user [.«作为处理者处理并委托平台处理最终用户个人信息»]
      { alternatives := [.«订履本人合同所必需», .«依法劳动规章及集体合同人事必需»] },
    express .provider .duty .organization [.«限管理员开通管理使用办公协同合理必要范围处理»]
      { required := [.«最终用户信息委托»] }] (sources := [5544])

-- 限制 · 排除实现数字化办公目的时，平台不得收存处理传输共享组织控制数据
def paragraph_5842 : Clause :=
  clause 5842 "2(2)" "7f54ee42256b004e" [
    express .provider .ban .organization [.«收存处理传输共享组织控制数据»] { excluded := [.«实现数字化办公目的»] },
    express .provider .ban .organization [.«收存处理传输共享组织控制数据»] { excluded := [.«组织存续»] },
    express .provider .ban .organization [.«收存处理传输共享组织控制数据»] { excluded := [.«以钉钉服务实现»] },
    express .provider .ban .organization [.«转委托处理组织控制数据»]
      { excluded := [.«管理员同意»] }] (sources := [5544])

-- 角色 · 实现钉钉服务时，组织对应的效果为组织为个人信息处理者
def paragraph_5951 : Clause :=
  clause 5951 "3@5951" "c743249cd0f4372b" [
    express .organization .effect .user [.«组织为个人信息处理者»] { required := [.«实现钉钉服务»] },
    express .provider .effect .organization [.«按组织和管理员指令自动化受托处理»] { required := [.«组织控制数据»] },
    express .provider .ban .organization [.«在管理员配置与服务功能以外受托处理»]
      { required := [.«组织控制数据»] }]
    (needs := ["钉钉企业组织认证用户数据委托处理协议@ADDP"])

-- 应用 · 企业自建或第三方应用时，组织对应的效果为组织及管理员为处理者
def paragraph_6382 : Clause :=
  clause 6382 "4@6382" "b470ce70ef4b23c5" [
    express .organization .effect .user [.«组织及管理员为处理者»] { required := [.«企业自建或第三方应用»] },
    express .provider .effect .user [.«仅提供平台技术服务»] { required := [.«企业自建或第三方应用»] },
    express .provider .disclaimer .user [.«第三方处理成员信息连带保证责任»]
      { required := [.«企业自建或第三方应用»],
        excluded := [.«法律有明确规定»] }]

-- 登录 · 用户可手机注册或认可账号授权登录或使用组织企业账号
def paragraph_6508 : Clause :=
  clause 6508 "@6508" "db40390e922cb681" [
    express .user .permission .provider [.«手机注册或认可账号授权登录或使用组织企业账号»]]

-- 激活 · 用户可以手机号验证码注册
def paragraph_6621 : Clause :=
  clause 6621 "1)@6621" "000f934165a115f2" [
    express .user .permission .provider [.«以手机号验证码注册»],
    express .administrator .permission .provider [.«以手机号验证码注册»],
    express .provider .effect .user [.«默认管理员账号为企业账号»],
    express .user .effect .provider [.«成为组织最终用户»] { required := [.«同意邀请并手机注册激活»] },
    express .administrator .power .provider [.«管理下属企业非管理员账号»],
    express .provider .effect .user [.«有理由认为签署并受组织规则约束»] { required := [.«企业账号»] },
    express .provider .noDuty .user [.«解决组织协议纠纷»] { required := [.«企业账号»] },
    express .provider .disclaimer .user [.«组织协议纠纷责任»]
      { required := [.«企业账号»],
        excluded := [.«法律有明确规定»] }]

-- 名号 · 用户应提交真实准确完整最新注册信息
def paragraph_6856 : Clause :=
  clause 6856 "2@6856" "f6beb73713ab0311" [
    express .user .duty .provider [.«提交真实准确完整最新注册信息»],
    express .user .ban .provider [.«注册资料含违法不良信息或冒充未经许可代注册误导或疑侵权»],
    express .provider .power .user [.«认定并拒注册或停服收回账号及钉钉号»] { required := [.«注册信息违规»] },
    express .user .liability .provider [.«自担损失»] { required := [.«因注册违规被处置»] }]

-- 归属 · 平台对应的效果为平台拥有注册账号
def paragraph_7061 : Clause :=
  clause 7061 "3@7061" "fe21a9b16e801526" [
    express .provider .effect .user [.«平台拥有注册账号»],
    express .user .effect .provider [.«仅初始申请人有使用权»] { required := [.«账号已注册»] },
    express .user .ban .provider [.«转让或提供注册账号给他人使用»],
    express .provider .power .user [.«无需通知收回账号»] { required := [.«平台认定违规转让或供他人使用»] },
    express .user .liability .provider [.«自担清空数据等损失»] { required := [.«因转让或供他人使用被收回»] }]

-- 闲置 · 钉钉注册账号且连续超过十二个月未登录钉钉时，平台有权回收钉钉账号
def paragraph_7227 : Clause :=
  clause 7227 "4@7227" "73a7d9fd48941292" [
    express .provider .power .user [.«回收钉钉账号»] { required := [.«钉钉注册账号», .«连续超过十二个月未登录钉钉»] }]

-- 三方 · 第三方注册授权绑定时，第三方对应的效果为账号平台管理账号资料含标识密码
def paragraph_7272 : Clause :=
  clause 7272 "5@7272" "9874c69ca350a717" [
    express .external .effect .user [.«账号平台管理账号资料含标识密码»] { required := [.«第三方注册授权绑定»] },
    express .provider .disclaimer .user [.«第三方账号信息责任»]
      { required := [.«第三方注册授权绑定»],
        excluded := [.«法律有明确规定»] },
    express .user .advice .provider [.«找第三方解决»] { required := [.«第三方账号纠纷»] },
    express .user .permission .provider [.«联系要求中止或终止账号使用»] { alternatives := [.«账号泄露», .«账号被盗»] },
    express .user .duty .provider [.«遵守协议及平台规则»] { required := [.«第三方账号登录使用»] },
    express .user .duty .provider [.«撤销授权并停用»]
      { required := [.«第三方账号登录使用», .«不遵守所列规则»] }]
    (needs := ["钉钉隐私权政策@ADPZ", "钉钉公约", "钉钉企业组织认证规范", "钉钉违规信息处置规范"])

-- 配发 · 人事和信息安全管理时，组织可配置企业账号用于办公
def paragraph_7663 : Clause :=
  clause 7663 "1@7663" "7fa99d8c92757da7" [
    express .organization .permission .provider [.«配置企业账号用于办公»] { required := [.«人事和信息安全管理»] },
    express .organization .effect .provider [.«拥有为管理员或最终用户配置的企业账号»],
    express .administrator .power .provider [.«配置企业账号查看登录和数据安全情况», .«停用封禁注销企业账号»]
      { required := [.«组织配置企业账号»] }]

-- 实名 · 用户不得非办公使用企业账号
def paragraph_7834 : Clause :=
  clause 7834 "2@7834" "b03fb57760ada940" [
    express .user .ban .provider [.«非办公使用企业账号»],
    express .user .permission .provider [.«企业账号内部群组好友文档知识库»] { required := [.«企业办公»] },
    express .user .duty .provider [.«实名认证企业账号»] { required := [.«企业账号组织外使用»] },
    express .administrator .duty .provider [.«实名认证企业账号»] { required := [.«企业账号组织外使用»] },
    express .user .effect .provider [.«不能对外协同发布»]
      { required := [.«使用企业账号»],
        excluded := [.«企业账号实名认证»] },
    express .user .permission .provider [.«自行或联系管理员取消实名»] { required := [.«不再使用企业账号»] }]

-- 代表 · 管理员应确保授权充分且能代表组织
def paragraph_8097 : Clause :=
  clause 8097 "1@8097" "2ba587dd10200ba9" [
    express .administrator .duty .organization [.«确保授权充分且能代表组织»],
    express .provider .effect .user [.«有理由认为受与组织间协议等约束»] { required := [.«管理员身份»] },
    express .provider .noDuty .user [.«解决授权或组织协议纠纷»],
    express .provider .disclaimer .user [.«授权或组织协议纠纷责任»] { excluded := [.«法律有明确规定»] }]

-- 代表 · 管理员对应的效果为默认操作指令代表组织
def paragraph_8249 : Clause :=
  clause 8249 "2@8249" "6f44d1c93f6309c4" [
    express .administrator .effect .provider [.«默认操作指令代表组织»],
    express .administrator .power .provider [.«配置非管理员账号设子管理员选择打卡方式»]]

-- 保证 · 下列管理员声明保证
def paragraph_8398 : Clause :=
  clause 8398 "3@8398" "7b5a51b8bbfe3b83" [] (reason := "下列管理员声明保证")

-- 邀请 · 邀请成员加入时，管理员应充分说明订履合同或依法集体合同等人事必要依据
def paragraph_8413 : Clause :=
  clause 8413 "1)@8413" "6429e761359f4c43" [
    express .administrator .duty .user [.«充分说明订履合同或依法集体合同等人事必要依据»]
      { required := [.«邀请成员加入»] }] (sources := [8398])

-- 保护 · 管理员应保守商业秘密
def paragraph_8551 : Clause :=
  clause 8551 "2)@8551" "2c53f26f2ca92eb5" [
    express .administrator .duty .organization [.«保守商业秘密»],
    express .administrator .duty .user [.«保护个人信息隐私等权益»]] (sources := [8398])

-- 账号 · 管理员应保障账号保密和工作台登录信息安全
def paragraph_8596 : Clause :=
  clause 8596 "3)@8596" "efe19f649fd50ba0" [
    express .administrator .duty .provider [.«保障账号保密和工作台登录信息安全»],
    express .administrator .ban .provider [.«转让或提供管理员账号他用»]] (sources := [8398])

-- 责任 · 申请管理员或子管理员账号时，组织应自行指定变更管理成员或子管理员
def paragraph_8656 : Clause :=
  clause 8656 "3)@8656" "51cdba36d318190c" [
    express .organization .duty .provider [.«自行指定变更管理成员或子管理员»] { required := [.«申请管理员或子管理员账号»] },
    express .organization .liability .provider [.«管理人员行为和服务调整后果»] { required := [.«申请管理员或子管理员账号»] },
    express .organization .duty .provider [.«赔偿平台或他人损失»] { required := [.«管理行为造成损失»] }]

-- 专属 · 下列以开通并使用专属域账号为前提
def paragraph_8800 : Clause :=
  clause 8800 "@8800" "c44ccdedfb51fef1" [] (reason := "下列以开通并使用专属域账号为前提")

-- 账号 · 开通使用专属域账号时，组织对应的效果为控制并拥有企业账号
def paragraph_8838 : Clause :=
  clause 8838 "1@8838" "e2308fcc8dc716f2" [
    express .organization .effect .provider [.«控制并拥有企业账号»] { required := [.«开通使用专属域账号»] },
    express .administrator .power .provider [.«配发并查看企业账号登录使用和数据»]
      { required := [.«开通使用专属域账号», .«已获组织授权»] },
    express .administrator .power .provider [.«认定后停用封禁注销企业账号»]
      { required := [.«开通使用专属域账号», .«已获组织授权»] }] (sources := [8800])

-- 安控 · 开通使用专属域账号时，组织有权通过组件小程序自建应用加强管控并发布制度、授权管理员按程度限制发布撤回联系人截屏下载登录冻结账号限制功能
def paragraph_8965 : Clause :=
  clause 8965 "2@8965" "9f04364207542820" [
    express .organization .power .provider [.«通过组件小程序自建应用加强管控并发布制度», .«授权管理员按程度限制发布撤回联系人截屏下载登录冻结账号限制功能»]
      { required := [.«开通使用专属域账号»] }] (sources := [8800])

-- 处置 · 开通使用专属域账号时，组织有权管理成员企业账号所产内容并要求不侵权
def paragraph_9141 : Clause :=
  clause 9141 "3@9141" "f444e946917df8c0" [
    express .organization .power .provider [.«管理成员企业账号所产内容并要求不侵权»] { required := [.«开通使用专属域账号»] },
    express .organization .power .provider [.«无需通知删除屏蔽违规内容», .«按情节处置账号乃至注销公告»]
      { required := [.«开通使用专属域账号», .«发现或接报内容违规», .«已经核实»] },
    express .administrator .power .provider [.«无需通知删除屏蔽违规内容», .«按情节处置账号乃至注销公告»]
      { required := [.«开通使用专属域账号», .«发现或接报内容违规», .«已经核实»] }] (sources := [8800])

-- 信息 · 开通使用专属域账号，订履本人合同所必需或依法劳动规章及集体合同人事必需时，组织可收集处理登录使用所需个人信息并委托平台按目的及需要处理
def paragraph_9446 : Clause :=
  clause 9446 "4@9446" "a1c9c92935d65032" [
    express .organization .permission .user [.«收集处理登录使用所需个人信息并委托平台按目的及需要处理»]
      { required := [.«开通使用专属域账号»],
        alternatives := [.«订履本人合同所必需», .«依法劳动规章及集体合同人事必需»] }] (sources := [8800])

-- 能力 · 注册或实际使用时，用户应有完全民事权利能力和相应行为能力
def paragraph_9618 : Clause :=
  clause 9618 "1@9618" "6c9a81132fe3433b" [
    express .user .duty .provider [.«有完全民事权利能力和相应行为能力»] { required := [.«注册或实际使用»] },
    express .user .ban .provider [.«使用服务»] { excluded := [.«具备主体资格»] },
    express .user .liability .provider [.«自担后果»] { required := [.«不具资格仍使用»] },
    express .guardian .liability .provider [.«自担后果»] { required := [.«不具资格仍使用»] },
    express .provider .power .user [.«注销永久冻结并向用户及监护人索赔»] { required := [.«不具资格仍使用»] }]

-- 名号 · 用户不得注册资料含违法不良信息或冒充未经许可代注册误导或疑侵权
def paragraph_9778 : Clause :=
  clause 9778 "2@9778" "1ee9bc6d2a869f42" [
    express .user .ban .provider [.«注册资料含违法不良信息或冒充未经许可代注册误导或疑侵权»],
    express .provider .effect .user [.«依法拒注册或停服收回账号及钉钉号»] { required := [.«注册信息违规»] },
    express .user .liability .provider [.«自担损失»] { required := [.«因注册违规被处置»] }]

-- 注册 · 一处表述为收回，另一处保留认定后的裁量
def paragraph_9947 : Clause :=
  clause 9947 "3@9947" "913d004d3bd7b0aa" [
    express .provider .effect .user [.«平台拥有注册账号»],
    express .user .effect .provider [.«仅初始申请人有使用权»] { required := [.«账号已注册»] },
    express .user .ban .provider [.«转让或提供注册账号给他人使用»],
    express .provider .effect .user [.«收回账号»]
      { required := [.«违规转让或供他人使用»] } (reading := .automaticRecovery),
    express .provider .power .user [.«收回账号»]
      { required := [.«平台认定违规转让或供他人使用»] } (reading := .selectedRecovery),
    express .user .liability .provider [.«自担清空数据等损失»] { required := [.«因转让或供他人使用被收回»] }]

-- 闲置 · 钉钉注册账号且连续超过十二个月未登录钉钉时，平台有权回收钉钉账号
def paragraph_10098 : Clause :=
  clause 10098 "4@10098" "2ec8bd652a58d64f" [
    express .provider .power .user [.«回收钉钉账号»] { required := [.«钉钉注册账号», .«连续超过十二个月未登录钉钉»] }]

-- 解散 · 管理员解散组织时，平台应提示组织数据不可逆删除匿名化后果
def paragraph_10161 : Clause :=
  clause 10161 "@10161" "865c9644e574b08f" [
    express .provider .duty .administrator [.«提示组织数据不可逆删除匿名化后果»] { required := [.«管理员解散组织»] },
    express .provider .effect .user [.«解除服务解散通讯录取消成员权益删除管理员及工作台等组织资料»] { required := [.«管理员解散组织»] },
    express .administrator .advice .provider [.«谨慎操作解散流程»],
    express .user .liability .provider [.«自担数据删除匿名化责任»] { required := [.«管理员解散组织»] },
    express .organization .liability .provider [.«自担数据删除匿名化责任»] { required := [.«管理员解散组织»] },
    express .provider .disclaimer .user [.«自主解散导致的数据灭失责任»] { required := [.«管理员自主解散组织»] }]

-- 风险 · 平台对应的效果为仅供办公沟通协同平台
def paragraph_10465 : Clause :=
  clause 10465 "@10465" "dd8a7012abb5df48" [
    express .provider .effect .user [.«仅供办公沟通协同平台»],
    express .user .duty .provider [.«自行判断行动»],
    express .user .liability .provider [.«使用行为结果及他人不当行为风险»],
    express .organization .liability .provider [.«使用行为结果及他人不当行为风险»],
    express .administrator .liability .provider [.«使用行为结果及他人不当行为风险»]]

-- 内容 · 平台应依法履行平台内容安全管理
def paragraph_10655 : Clause :=
  clause 10655 "@10655" "982023b9c5d5f1a5" [
    express .provider .duty .user [.«依法履行平台内容安全管理»]]

-- 制度 · 平台应健全注册核验账号管理发布评论审核生态巡查应急谣言黑产处置制度
def paragraph_10691 : Clause :=
  clause 10691 "1@10691" "c3412f366efcdbac" [
    express .provider .duty .user [.«健全注册核验账号管理发布评论审核生态巡查应急谣言黑产处置制度»]] (sources := [10655])

-- 配置 · 平台应设负责人配专业人员加强培训考核
def paragraph_10764 : Clause :=
  clause 10764 "2@10764" "98774b16cff0b9ef" [
    express .provider .duty .user [.«设负责人配专业人员加强培训考核»]] (sources := [10655])

-- 报告 · 发现或知道上传传输传播扩散违法违规信息时，平台应立即处置保存记录、向主管部门报告
def paragraph_10820 : Clause :=
  clause 10820 "3@10820" "bdf61082c90de844" [
    express .provider .duty .user [.«立即处置保存记录», .«向主管部门报告»]
      { required := [.«发现或知道上传传输传播扩散违法违规信息»] }] (sources := [10655])

-- 投诉 · 平台应显著设置便捷投诉举报入口公布方式、及时受理处置反馈
def paragraph_10906 : Clause :=
  clause 10906 "4@10906" "c9f63616070ab738" [
    express .provider .duty .user [.«显著设置便捷投诉举报入口公布方式», .«及时受理处置反馈»]] (sources := [10655])

-- 处置 · 平台应管控内容安全处置违规账号
def paragraph_10955 : Clause :=
  clause 10955 "5@10955" "3485addc5ad38688" [
    express .provider .duty .user [.«管控内容安全处置违规账号»]] (sources := [10655])

-- 定义 · 双方对应的效果为包含管理及最终用户注册信息内容链接等
def paragraph_10981 : Clause :=
  clause 10981 "5@10981" "cfa022a55fe4a7b8" [
    express .parties .effect .provider [.«包含管理及最终用户注册信息内容链接等»] (ways := [.make, .copy, .publish, .distribute])]

-- 禁令 · 用户不得违法不良或侵权信息
def paragraph_11122 : Clause :=
  clause 11122 "5@11122" "595037ba2d538f4d" [
    express .user .ban .provider [.«违法不良或侵权信息»] (ways := [.make, .copy, .publish, .distribute, .direct]),
    express .administrator .ban .provider [.«违法不良或侵权信息»] (ways := [.make, .copy, .publish, .distribute, .direct]),
    express .organization .ban .provider [.«违法不良或侵权信息»] (ways := [.make, .copy, .publish, .distribute, .direct]),
    express .user .ban .provider [.«干扰正常运营»],
    express .administrator .ban .provider [.«干扰正常运营»],
    express .organization .ban .provider [.«干扰正常运营»]]

-- 安全 · 平台应落实等保防干扰破坏未授权访问泄露窃取篡改
def paragraph_11284 : Clause :=
  clause 11284 "@11284" "0c722d0c9d4dfee3" [
    express .provider .duty .user [.«落实等保防干扰破坏未授权访问泄露窃取篡改»]]

-- 制度 · 平台应订内部安全制度规程设负责人落实责任
def paragraph_11359 : Clause :=
  clause 11359 "1@11359" "f40805f18b9166eb" [
    express .provider .duty .user [.«订内部安全制度规程设负责人落实责任»]] (sources := [11284])

-- 技术 · 平台应技术防病毒攻击侵入等
def paragraph_11399 : Clause :=
  clause 11399 "2@11399" "bfff90d2997f59ea" [
    express .provider .duty .user [.«技术防病毒攻击侵入等»]] (sources := [11284])

-- 日志 · 平台应监测记录运行及安全事件、依规留相关网络日志至少六个月
def paragraph_11436 : Clause :=
  clause 11436 "3@11436" "06581a508a06630d" [
    express .provider .duty .user [.«监测记录运行及安全事件», .«依规留相关网络日志至少六个月»]] (sources := [11284])

-- 备份 · 平台应分类备份重要数据并加密等
def paragraph_11486 : Clause :=
  clause 11486 "4@11486" "228769666f02058d" [
    express .provider .duty .user [.«分类备份重要数据并加密等»]] (sources := [11284])

-- 保障 · 平台应健全制度培训并采取技术等必要措施
def paragraph_11509 : Clause :=
  clause 11509 "5@11509" "ddcf8a07a18d02a1" [
    express .provider .duty .user [.«健全制度培训并采取技术等必要措施»]] (sources := [11284])

-- 风险 · 平台应监测风险及时修复缺陷漏洞
def paragraph_11562 : Clause :=
  clause 11562 "6@11562" "72dfc7158fa9f3a0" [
    express .provider .duty .user [.«监测风险及时修复缺陷漏洞»]] (sources := [11284])

-- 事件 · 数据安全事件时，平台应应急处置并按规定及时通知用户报告主管部门
def paragraph_11595 : Clause :=
  clause 11595 "7@11595" "164b3021b4ba5a8a" [
    express .provider .duty .user [.«应急处置并按规定及时通知用户报告主管部门»]
      { required := [.«数据安全事件»] }] (sources := [11284])

-- 努力 · 认证及审计为文本自述
def paragraph_11631 : Clause :=
  clause 11631 "7@11631" "01c24ef034dc3ae5" [
    express .provider .effort .organization [.«以正常商业努力保障认证用户信息安全»],
    express .parties .effect .provider [.«不保证绝对安全»]]

-- 保护 · 平台应依法合理保护组织数据成员信息隐私
def paragraph_11859 : Clause :=
  clause 11859 "@11859" "6e1c99fd87848e10" [
    express .provider .duty .user [.«依法合理保护组织数据成员信息隐私»]]

-- 转托 · 第二句独立禁止或承接管理员许可限制两读
def paragraph_11897 : Clause :=
  clause 11897 "1@11897" "210535a8d9710b84" [
    express .provider .ban .organization [.«向第三方公开透露组织控制数据»]
      { excluded := [.«法定例外», .«实现服务所需», .«管理员同意»] },
    express .provider .ban .organization [.«转委托处理组织控制数据»] (reading := .standAloneDelegation),
    express .provider .ban .organization [.«转委托处理组织控制数据»]
      { excluded := [.«法定例外», .«实现服务所需», .«管理员同意»] } (reading := .consentAppliesToDelegation)] (sources := [11859])

-- 措施 · 平台应完善制度分类权限管理培训加密存传去标识化等
def paragraph_12002 : Clause :=
  clause 12002 "2@12002" "33050dfce38bedd8" [
    express .provider .duty .user [.«完善制度分类权限管理培训加密存传去标识化等»]] (sources := [11859])

-- 应急 · 平台应制定并组织实施应急预案
def paragraph_12132 : Clause :=
  clause 12132 "3@12132" "996cabcee7ddc862" [
    express .provider .duty .user [.«制定并组织实施应急预案»],
    express .provider .duty .user [.«应急补救及时告知组织及最终用户并报告主管部门»]
      { required := [.«个人信息安全事件»] }] (sources := [11859])

-- 监测 · 平台应技术监测未授权访问及泄露篡改丢失风险
def paragraph_12204 : Clause :=
  clause 12204 "4@12204" "277b2140f985add1" [
    express .provider .duty .user [.«技术监测未授权访问及泄露篡改丢失风险»]] (sources := [11859])

-- 协助 · 平台应依法保护信息安全并助组织和管理员履行义务
def paragraph_12240 : Clause :=
  clause 12240 "5@12240" "cfdf06ce33f7e2a0" [
    express .provider .duty .user [.«依法保护信息安全并助组织和管理员履行义务»]] (sources := [11859])

-- 留存 · 平台应仅在目的及适用法所需期限保留组织数据、依规留相关网络日志至少六个月
def paragraph_12303 : Clause :=
  clause 12303 "6@12303" "521f8522bd2ff358" [
    express .provider .duty .user [.«仅在目的及适用法所需期限保留组织数据», .«依规留相关网络日志至少六个月»],
    express .provider .duty .user [.«依法删除或匿名化组织控制数据»]
      { required := [.«管理员解散组织»] }] (sources := [11859])

-- 政策 · 隐私事项另见政策
def paragraph_12457 : Clause :=
  clause 12457 "6@12457" "2386ad77e2569ac7" [] (needs := ["钉钉隐私权政策@ADPZ"]) (reason := "隐私事项另见政策")

-- 管控 · 组织应管控成员守法合约限授权使用禁干扰侵权内容并制定规章守则安控规范
def paragraph_12505 : Clause :=
  clause 12505 "@12505" "02124d1b7e3a2913" [
    express .organization .duty .provider [.«管控成员守法合约限授权使用禁干扰侵权内容并制定规章守则安控规范»],
    express .administrator .duty .provider [.«管控成员守法合约限授权使用禁干扰侵权内容并制定规章守则安控规范»]]
    (needs := ["钉钉隐私权政策@ADPZ", "钉钉认证规则", "钉钉安全公约"])

-- 发布 · 组织应履行并管理成员履行发布义务承担责任
def paragraph_12861 : Clause :=
  clause 12861 "1@12861" "df6a4ff9fa0386e1" [
    express .organization .duty .provider [.«履行并管理成员履行发布义务承担责任»],
    express .administrator .duty .provider [.«履行并管理成员履行发布义务承担责任»],
    express .user .duty .provider [.«规范群组行为和信息发布»] { alternatives := [.«群组建立者», .«群组管理者»] },
    express .user .duty .provider [.«守法文明互动理性表达»] { required := [.«参与群组交流»] },
    express .user .ban .provider [.«群内传播禁止信息»] { required := [.«参与群组交流»] },
    express .organization .duty .provider [.«建立全流程审核加强导向真实合法审查»] { required := [.«公众账号生产运营者»] },
    express .user .duty .provider [.«建立全流程审核加强导向真实合法审查»]
      { required := [.«公众账号生产运营者»] }] (sources := [12505])

-- 内容 · 组织应管控成员禁发传存违法内容
def paragraph_13207 : Clause :=
  clause 13207 "2@13207" "be732c22393079b5" [
    express .organization .duty .provider [.«管控成员禁发传存违法内容»],
    express .administrator .duty .provider [.«管控成员禁发传存违法内容»]] (sources := [12505])

-- 列举 · 组织不得违反宪法基本原则信息
def paragraph_13265 : Clause :=
  clause 13265 "2(1)@13265" "4c23f3a46c5a1201" [
    express .organization .ban .provider [.«违反宪法基本原则信息»] (ways := [.publish, .transmit, .distribute, .store]),
    express .administrator .ban .provider [.«违反宪法基本原则信息»] (ways := [.publish, .transmit, .distribute, .store]),
    express .user .ban .provider [.«违反宪法基本原则信息»] (ways := [.publish, .transmit, .distribute, .store])] (sources := [13207])

-- 列举 · 组织不得危害国家安全泄密颠覆政权破坏统一信息
def paragraph_13282 : Clause :=
  clause 13282 "2(2)@13282" "82b8d5fcb725c75d" [
    express .organization .ban .provider [.«危害国家安全泄密颠覆政权破坏统一信息»] (ways := [.publish, .transmit, .distribute, .store]),
    express .administrator .ban .provider [.«危害国家安全泄密颠覆政权破坏统一信息»] (ways := [.publish, .transmit, .distribute, .store]),
    express .user .ban .provider [.«危害国家安全泄密颠覆政权破坏统一信息»] (ways := [.publish, .transmit, .distribute, .store])] (sources := [13207])

-- 列举 · 组织不得损害国家荣誉利益信息
def paragraph_13315 : Clause :=
  clause 13315 "2(3)" "521198a1d3e86aae" [
    express .organization .ban .provider [.«损害国家荣誉利益信息»] (ways := [.publish, .transmit, .distribute, .store]),
    express .administrator .ban .provider [.«损害国家荣誉利益信息»] (ways := [.publish, .transmit, .distribute, .store]),
    express .user .ban .provider [.«损害国家荣誉利益信息»] (ways := [.publish, .transmit, .distribute, .store])] (sources := [13207])

-- 列举 · 组织不得煽动民族仇恨歧视破坏团结信息
def paragraph_13330 : Clause :=
  clause 13330 "2(4)" "89c43779fa84807d" [
    express .organization .ban .provider [.«煽动民族仇恨歧视破坏团结信息»] (ways := [.publish, .transmit, .distribute, .store]),
    express .administrator .ban .provider [.«煽动民族仇恨歧视破坏团结信息»] (ways := [.publish, .transmit, .distribute, .store]),
    express .user .ban .provider [.«煽动民族仇恨歧视破坏团结信息»] (ways := [.publish, .transmit, .distribute, .store])] (sources := [13207])

-- 列举 · 组织不得破坏宗教政策宣扬邪教迷信信息
def paragraph_13354 : Clause :=
  clause 13354 "2(5)" "39bedea9f18dda29" [
    express .organization .ban .provider [.«破坏宗教政策宣扬邪教迷信信息»] (ways := [.publish, .transmit, .distribute, .store]),
    express .administrator .ban .provider [.«破坏宗教政策宣扬邪教迷信信息»] (ways := [.publish, .transmit, .distribute, .store]),
    express .user .ban .provider [.«破坏宗教政策宣扬邪教迷信信息»] (ways := [.publish, .transmit, .distribute, .store])] (sources := [13207])

-- 列举 · 组织不得造谣扰序破坏稳定信息
def paragraph_13378 : Clause :=
  clause 13378 "2(6)" "5e3a2540737cb6bf" [
    express .organization .ban .provider [.«造谣扰序破坏稳定信息»] (ways := [.publish, .transmit, .distribute, .store]),
    express .administrator .ban .provider [.«造谣扰序破坏稳定信息»] (ways := [.publish, .transmit, .distribute, .store]),
    express .user .ban .provider [.«造谣扰序破坏稳定信息»] (ways := [.publish, .transmit, .distribute, .store])] (sources := [13207])

-- 列举 · 组织不得淫秽色情赌博暴力恐怖教唆犯罪信息
def paragraph_13402 : Clause :=
  clause 13402 "2(7)" "75883bfa981299a3" [
    express .organization .ban .provider [.«淫秽色情赌博暴力恐怖教唆犯罪信息»] (ways := [.publish, .transmit, .distribute, .store]),
    express .administrator .ban .provider [.«淫秽色情赌博暴力恐怖教唆犯罪信息»] (ways := [.publish, .transmit, .distribute, .store]),
    express .user .ban .provider [.«淫秽色情赌博暴力恐怖教唆犯罪信息»] (ways := [.publish, .transmit, .distribute, .store])] (sources := [13207])

-- 列举 · 组织不得侮辱诽谤侵权信息
def paragraph_13430 : Clause :=
  clause 13430 "2(8)" "6dd7529273399d5a" [
    express .organization .ban .provider [.«侮辱诽谤侵权信息»] (ways := [.publish, .transmit, .distribute, .store]),
    express .administrator .ban .provider [.«侮辱诽谤侵权信息»] (ways := [.publish, .transmit, .distribute, .store]),
    express .user .ban .provider [.«侮辱诽谤侵权信息»] (ways := [.publish, .transmit, .distribute, .store])] (sources := [13207])

-- 列举 · 组织不得煽动非法集会结社游行示威聚众扰序信息
def paragraph_13453 : Clause :=
  clause 13453 "2(9)" "b9c4c26888376c8a" [
    express .organization .ban .provider [.«煽动非法集会结社游行示威聚众扰序信息»] (ways := [.publish, .transmit, .distribute, .store]),
    express .administrator .ban .provider [.«煽动非法集会结社游行示威聚众扰序信息»] (ways := [.publish, .transmit, .distribute, .store]),
    express .user .ban .provider [.«煽动非法集会结社游行示威聚众扰序信息»] (ways := [.publish, .transmit, .distribute, .store])] (sources := [13207])

-- 列举 · 组织不得以非法民间组织名义活动信息
def paragraph_13482 : Clause :=
  clause 13482 "2(10)" "221b6fda4da32910" [
    express .organization .ban .provider [.«以非法民间组织名义活动信息»] (ways := [.publish, .transmit, .distribute, .store]),
    express .administrator .ban .provider [.«以非法民间组织名义活动信息»] (ways := [.publish, .transmit, .distribute, .store]),
    express .user .ban .provider [.«以非法民间组织名义活动信息»] (ways := [.publish, .transmit, .distribute, .store])] (sources := [13207])

-- 列举 · 组织不得不符即时通信群组公众账号网络音视频管理规定或七条底线内容
def paragraph_13500 : Clause :=
  clause 13500 "2(11)" "c91bc8e17bb5ba48" [
    express .organization .ban .provider [.«不符即时通信群组公众账号网络音视频管理规定或七条底线内容»] (ways := [.publish, .transmit, .distribute, .store]),
    express .administrator .ban .provider [.«不符即时通信群组公众账号网络音视频管理规定或七条底线内容»] (ways := [.publish, .transmit, .distribute, .store]),
    express .user .ban .provider [.«不符即时通信群组公众账号网络音视频管理规定或七条底线内容»] (ways := [.publish, .transmit, .distribute, .store])] (sources := [13207])

-- 列举 · 组织不得其他法律行政法规禁止内容
def paragraph_13637 : Clause :=
  clause 13637 "2(12)" "52807d3811d164eb" [
    express .organization .ban .provider [.«其他法律行政法规禁止内容»] (ways := [.publish, .transmit, .distribute, .store]),
    express .administrator .ban .provider [.«其他法律行政法规禁止内容»] (ways := [.publish, .transmit, .distribute, .store]),
    express .user .ban .provider [.«其他法律行政法规禁止内容»] (ways := [.publish, .transmit, .distribute, .store])] (sources := [13207])

-- 权益 · 组织应保护他人权益并管控成员
def paragraph_13660 : Clause :=
  clause 13660 "3@13660" "07badcc9b3180d5f" [
    express .organization .duty .provider [.«保护他人权益并管控成员»],
    express .administrator .duty .provider [.«保护他人权益并管控成员»]] (sources := [12505])

-- 列举 · 组织不得侵害名誉肖像知识产权商业秘密等内容
def paragraph_13700 : Clause :=
  clause 13700 "3(1)" "2c8df0f669c8e7e8" [
    express .organization .ban .provider [.«侵害名誉肖像知识产权商业秘密等内容»] (ways := [.publish, .transmit, .distribute, .store]),
    express .administrator .ban .provider [.«侵害名誉肖像知识产权商业秘密等内容»] (ways := [.publish, .transmit, .distribute, .store]),
    express .user .ban .provider [.«侵害名誉肖像知识产权商业秘密等内容»] (ways := [.publish, .transmit, .distribute, .store])] (sources := [13660])

-- 列举 · 组织不得他人隐私个人信息资料
def paragraph_13745 : Clause :=
  clause 13745 "3(2)" "b36684acac25f1ad" [
    express .organization .ban .provider [.«他人隐私个人信息资料»] (ways := [.publish, .direct]),
    express .administrator .ban .provider [.«他人隐私个人信息资料»] (ways := [.publish, .direct]),
    express .user .ban .provider [.«他人隐私个人信息资料»] (ways := [.publish, .direct])] (sources := [13660])

-- 列举 · 组织不得骚扰广告过度营销垃圾及性或性暗示内容
def paragraph_13769 : Clause :=
  clause 13769 "3(3)" "e18443fe47609f77" [
    express .organization .ban .provider [.«骚扰广告过度营销垃圾及性或性暗示内容»] (ways := [.publish, .transmit, .distribute]),
    express .administrator .ban .provider [.«骚扰广告过度营销垃圾及性或性暗示内容»] (ways := [.publish, .transmit, .distribute]),
    express .user .ban .provider [.«骚扰广告过度营销垃圾及性或性暗示内容»] (ways := [.publish, .transmit, .distribute])] (sources := [13660])

-- 列举 · 组织不得其他违法违规违政策公序公德或干扰运营侵权信息
def paragraph_13817 : Clause :=
  clause 13817 "3(4)" "08ca145a97090242" [
    express .organization .ban .provider [.«其他违法违规违政策公序公德或干扰运营侵权信息»] (ways := [.direct]),
    express .administrator .ban .provider [.«其他违法违规违政策公序公德或干扰运营侵权信息»] (ways := [.direct]),
    express .user .ban .provider [.«其他违法违规违政策公序公德或干扰运营侵权信息»] (ways := [.direct])] (sources := [13660])

-- 管理 · 下列为组织和授权管理员义务
def paragraph_13873 : Clause :=
  clause 13873 "4@13873" "cdba7d3290ed2317" [] (reason := "下列为组织和授权管理员义务")

-- 措施 · 组织应完善权限信息发布评论审核生态巡查应急谣言黑产处置制度
def paragraph_13890 : Clause :=
  clause 13890 "4(1)" "9d140e2c514cb82c" [
    express .organization .duty .provider [.«完善权限信息发布评论审核生态巡查应急谣言黑产处置制度»],
    express .administrator .duty .provider [.«完善权限信息发布评论审核生态巡查应急谣言黑产处置制度»]] (sources := [13873])

-- 措施 · 发现违法违规信息时，组织应立即处置保存记录及时通报平台或报告主管部门
def paragraph_13967 : Clause :=
  clause 13967 "4(2)" "f27461c8c172a9f5" [
    express .organization .duty .provider [.«立即处置保存记录及时通报平台或报告主管部门»] { required := [.«发现违法违规信息»] },
    express .administrator .duty .provider [.«立即处置保存记录及时通报平台或报告主管部门»]
      { required := [.«发现违法违规信息»] }] (sources := [13873])

-- 措施 · 组织应明确负责人及机构接收处理员工举报或通知平台提供合理救济
def paragraph_14031 : Clause :=
  clause 14031 "4(3)" "45d4da3d94bfe1cd" [
    express .organization .duty .provider [.«明确负责人及机构接收处理员工举报或通知平台提供合理救济»],
    express .administrator .duty .provider [.«明确负责人及机构接收处理员工举报或通知平台提供合理救济»]] (sources := [13873])

-- 措施 · 组织应用管理工具制定实施适当策略屏蔽审计处置员工内容
def paragraph_14090 : Clause :=
  clause 14090 "4(4)" "731237084798b24b" [
    express .organization .duty .provider [.«用管理工具制定实施适当策略屏蔽审计处置员工内容»],
    express .administrator .duty .provider [.«用管理工具制定实施适当策略屏蔽审计处置员工内容»]] (sources := [13873])

-- 治理 · 平台应保护管理员成员商业秘密及权益
def paragraph_14146 : Clause :=
  clause 14146 "4@14146" "b413d0ae1be23abf" [
    express .provider .duty .user [.«保护管理员成员商业秘密及权益»],
    express .provider .duty .user [.«依法行使治理权处置并报告监管»] { required := [.«组织怠于履行主体义务及规范成员行为»] }]

-- 设置 · 组织有权配置群规文件知识库可见编辑外发权限使用加密水印截屏及外围限制等
def paragraph_14400 : Clause :=
  clause 14400 "1@14400" "5942acdfca9ae479" [
    express .organization .power .provider [.«配置群规文件知识库可见编辑外发权限使用加密水印截屏及外围限制等»],
    express .administrator .power .provider [.«配置群规文件知识库可见编辑外发权限使用加密水印截屏及外围限制等»]]

-- 策略 · 组织应依平台工具制定实施适合企业的安全策略
def paragraph_14584 : Clause :=
  clause 14584 "1(1)@14584" "4c552ae0aec3cd1e" [
    express .organization .duty .provider [.«依平台工具制定实施适合企业的安全策略»]] (sources := [14400])

-- 制度 · 组织应健全数据安全制度配置子管理员权限培训采取必要技术等措施
def paragraph_14622 : Clause :=
  clause 14622 "1(2)@14622" "e66088afd121c7f9" [
    express .organization .duty .provider [.«健全数据安全制度配置子管理员权限培训采取必要技术等措施»]] (sources := [14400])

-- 配合 · 组织应依法配合协查
def paragraph_14689 : Clause :=
  clause 14689 "1(3)@14689" "7566d6f7e7814945" [
    express .organization .duty .authority [.«依法配合协查»],
    express .organization .duty .user [.«依法保护员工通信隐私»]] (sources := [14400])

-- 举报 · 组织应明确负责人及机构接收处理员工举报
def paragraph_14722 : Clause :=
  clause 14722 "1(4)@14722" "828a093d1f4cb5d1" [
    express .organization .duty .provider [.«明确负责人及机构接收处理员工举报»]] (sources := [14400])

-- 后果 · 自主实施安全管控时，组织应依法依约使用并配合平台履行法定义务含协查时解密
def paragraph_14765 : Clause :=
  clause 14765 "2@14765" "42ff38185681bc7a" [
    express .organization .duty .provider [.«依法依约使用并配合平台履行法定义务含协查时解密»]
      { required := [.«自主实施安全管控»] },
    express .organization .liability .provider [.«自担安控全部法律后果»] { required := [.«未依规配合»] }]

-- 权益 · 组织应保护成员权益含个人信息隐私
def paragraph_14930 : Clause :=
  clause 14930 "@14930" "5d72c51219170273" [
    express .organization .duty .user [.«保护成员权益含个人信息隐私»]]

-- 创建 · 上传管理成员信息创建组织时，组织应确保事先明示同意或已签相应协议、限人事合理必要个人信息收集共享、充分告知目的范围使用方式
def paragraph_14968 : Clause :=
  clause 14968 "1@14968" "e766b5370fd6123d" [
    express .organization .duty .user [.«确保事先明示同意或已签相应协议», .«限人事合理必要个人信息收集共享», .«充分告知目的范围使用方式»]
      { required := [.«上传管理成员信息创建组织»] }] (sources := [14930])

-- 教育 · 组织应建保护制度培训成员合理选人授权提醒账号安全
def paragraph_15118 : Clause :=
  clause 15118 "2@15118" "da010b29735c4bdd" [
    express .organization .duty .user [.«建保护制度培训成员合理选人授权提醒账号安全»]] (sources := [14930])

-- 处理 · 组织对应的效果为组织为人事所需信息处理者
def paragraph_15220 : Clause :=
  clause 15220 "3@15220" "97c871d2ec1b89b4" [
    express .organization .effect .user [.«组织为人事所需信息处理者»],
    express .organization .duty .provider [.«遵守适用法律与协议»]] (sources := [14930])

-- 证明 · 组织应遵守适用隐私数据保护法律并提供必要合规证明
def paragraph_15326 : Clause :=
  clause 15326 "3(1)@15326" "873df57b77e72a02" [
    express .organization .duty .provider [.«遵守适用隐私数据保护法律并提供必要合规证明»]] (sources := [15220])

-- 目的 · 排除最终用户另行授权或同意时，组织不得超软件及服务目的使用处理个人信息
def paragraph_15401 : Clause :=
  clause 15401 "3(2)@15401" "dd183792304cba6d" [
    express .organization .ban .user [.«超软件及服务目的使用处理个人信息»]
      { excluded := [.«最终用户另行授权或同意»] }] (sources := [15220])

-- 告知 · 组织应明确准确说明所收信息用途及分享
def paragraph_15446 : Clause :=
  clause 15446 "3(3)@15446" "1d9b31033391b8e7" [
    express .organization .duty .user [.«明确准确说明所收信息用途及分享»]] (sources := [15220])

-- 测试 · 组织应以适当技术系统防未授权访问使用并定期测试
def paragraph_15493 : Clause :=
  clause 15493 "3(4)@15493" "633ef950591230df" [
    express .organization .duty .user [.«以适当技术系统防未授权访问使用并定期测试»]] (sources := [15220])

-- 保密 · 组织应确保有权访问者受保密约束
def paragraph_15551 : Clause :=
  clause 15551 "3(5)" "6eeaeb1d38148b48" [
    express .organization .duty .user [.«确保有权访问者受保密约束»]] (sources := [15220])

-- 事件 · 未经授权访问个人信息或未经授权使用个人信息时，组织应及时向平台成员及保护机构报告
def paragraph_15580 : Clause :=
  clause 15580 "3(6)" "1550247e8184719e" [
    express .organization .duty .provider [.«及时向平台成员及保护机构报告»]
      { alternatives := [.«未经授权访问个人信息», .«未经授权使用个人信息»] }] (sources := [15220])

-- 行权 · 最终用户依法行权时，组织应依法响应行权请求
def paragraph_15629 : Clause :=
  clause 15629 "3(7)" "e1d6d1181a2c0f99" [
    express .organization .duty .user [.«依法响应行权请求»]
      { required := [.«最终用户依法行权»] }] (sources := [15220])

-- 告知 · 组织应经触达工具或认可形式告知服务相关权利义务
def paragraph_15671 : Clause :=
  clause 15671 "@15671" "8506ad287eeb58b7" [
    express .organization .duty .user [.«经触达工具或认可形式告知服务相关权利义务»]]

-- 守则 · 组织应制定员工守则培训考核确保不上传传送分享受限禁止内容及守七条底线
def paragraph_15914 : Clause :=
  clause 15914 "1@15914" "46503a0236693335" [
    express .organization .duty .provider [.«制定员工守则培训考核确保不上传传送分享受限禁止内容及守七条底线»],
    express .administrator .duty .provider [.«制定员工守则培训考核确保不上传传送分享受限禁止内容及守七条底线»]]

-- 违规 · 违反法规侵权或违约时，平台有权核实转通知删屏处置回收账号限停终服务追责通报公示
def paragraph_16093 : Clause :=
  clause 16093 "2@16093" "62696d745dcd3682" [
    express .provider .power .user [.«核实转通知删屏处置回收账号限停终服务追责通报公示»] { required := [.«违反法规侵权或违约»] },
    express .provider .effect .user [.«付费限期整改限制直至终止»] { required := [.«违反法规侵权或违约», .«使用相关付费应用»] },
    express .provider .disclaimer .user [.«相关违约责任»] { required := [.«违反法规侵权或违约», .«使用相关付费应用»] },
    express .user .liability .provider [.«承担全部责任并使平台免受损失»] { required := [.«因己行为致第三方诉投索或平台受罚»] },
    express .organization .liability .provider [.«承担全部责任并使平台免受损失»]
      { required := [.«因己行为致第三方诉投索或平台受罚»] }]

-- 付费 · 独立成款与承前违约条件分读
def paragraph_16379 : Clause :=
  clause 16379 "3@16379" "07f2d19fc76d1bab" [
    express .provider .power .user [.«限期要求整改限制直至终止»]
      { required := [.«使用相关付费应用»] } (reading := .paidUseAlone),
    express .provider .disclaimer .user [.«相关违约责任»]
      { required := [.«使用相关付费应用»] } (reading := .paidUseAlone),
    express .provider .power .user [.«限期要求整改限制直至终止»]
      { required := [.«使用相关付费应用», .«违反法规侵权或违约»] } (reading := .paidBreachOnly),
    express .provider .disclaimer .user [.«相关违约责任»]
      { required := [.«使用相关付费应用», .«违反法规侵权或违约»] } (reading := .paidBreachOnly)]

-- 赔偿 · 因己发布或行为致第三方诉投索或平台受罚时，用户应承担全部责任使平台免责并赔偿合理损失
def paragraph_16438 : Clause :=
  clause 16438 "4@16438" "11fa2b483d96ec24" [
    express .user .duty .provider [.«承担全部责任使平台免责并赔偿合理损失»] { required := [.«因己发布或行为致第三方诉投索或平台受罚»] },
    express .organization .duty .provider [.«承担全部责任使平台免责并赔偿合理损失»]
      { required := [.«因己发布或行为致第三方诉投索或平台受罚»] }]

-- 关联 · 其他处置规范
def paragraph_16520 : Clause :=
  clause 16520 "5@16520" "14ea4db4f7e65332" [] (needs := ["钉钉违规信息处置规范"]) (reason := "其他处置规范")

-- 争议 · 双方对应的效果为中国法及杭州余杭区人民法院一审
def paragraph_16560 : Clause :=
  clause 16560 "1@16560" "38eecc0def357caa" [
    express .parties .effect .provider [.«中国法及杭州余杭区人民法院一审»]]

-- 分割 · 条款无效或条款不可执行时，双方对应的效果为可分离其余仍有效
def paragraph_16624 : Clause :=
  clause 16624 "2@16624" "bebe5387ea451857" [
    express .parties .effect .provider [.«可分离其余仍有效»] { alternatives := [.«条款无效», .«条款不可执行»] }]

-- 优先 · 双方对应的效果为为钉钉服务协议组成部分
def paragraph_16670 : Clause :=
  clause 16670 "3@16670" "4f732c07583abfc3" [
    express .parties .effect .provider [.«为钉钉服务协议组成部分»],
    express .parties .priority .provider [.«主协议补充»]
      { required := [.«本协议未约定»] }
      (takesPriority := ["钉钉服务协议@ADD"]),
    express .parties .priority .provider [.«认证协议优先»]
      { required := [.«与钉钉服务协议冲突»] }
      (takesPriority := ["本款"])]
    (needs := ["钉钉服务协议@ADD", "本款"])

-- 联系 · 用户可客户端在线咨询或邮件联系
def paragraph_16754 : Clause :=
  clause 16754 "@16754" "18bd60cbb66aeb8f" [
    express .user .permission .provider [.«客户端在线咨询或邮件联系»],
    express .user .permission .provider [.«经专属服务或客服热线联系»] { required := [.«有相应渠道»] }]

-- 公司 · 指向钉钉中国
def paragraph_16849 : Clause :=
  clause 16849 "@16849" "72b9e755b8ba7037" [] (reason := "指向钉钉中国")

-- 部门 · 钉钉用户运营中心
def paragraph_16864 : Clause :=
  clause 16864 "@16864" "dff86238931909b0" [] (reason := "钉钉用户运营中心")

-- 邮箱 · 以本款列示为准
def paragraph_16878 : Clause :=
  clause 16878 "@16878" "367e047c3d22f470" [] (reason := "以本款列示为准")

-- 地址 · 杭州余杭所列联系地址
def paragraph_16912 : Clause :=
  clause 16912 "@16912" "a8eed1391ef9cdfd" [] (reason := "杭州余杭所列联系地址")

def agreement : Agreement where
  version := "alibaba-dingtalk-certified-cn-c57087416e3269a5"
  operator := "钉钉（中国）信息技术有限公司、钉钉科技有限公司与分项服务主体。管理员代表组织签，另按明确覆盖的最终用户核验"
  clauses := [
    paragraph_26, paragraph_42, paragraph_58, paragraph_221,
    paragraph_383, paragraph_563, paragraph_757, paragraph_910,
    paragraph_1148, paragraph_1344, paragraph_1466, paragraph_1632,
    paragraph_1876, paragraph_1987, paragraph_2208, paragraph_2372,
    paragraph_2612, paragraph_2959, paragraph_3114, paragraph_3228,
    paragraph_3267, paragraph_3311, paragraph_3487, paragraph_3700,
    paragraph_3778, paragraph_3855, paragraph_3921, paragraph_4140,
    paragraph_4185, paragraph_4237, paragraph_4508, paragraph_4587,
    paragraph_4621, paragraph_4663, paragraph_4726, paragraph_4757,
    paragraph_4777, paragraph_4789, paragraph_4807, paragraph_4970,
    paragraph_5155, paragraph_5303, paragraph_5544, paragraph_5598,
    paragraph_5842, paragraph_5951, paragraph_6382, paragraph_6508,
    paragraph_6621, paragraph_6856, paragraph_7061, paragraph_7227,
    paragraph_7272, paragraph_7663, paragraph_7834, paragraph_8097,
    paragraph_8249, paragraph_8398, paragraph_8413, paragraph_8551,
    paragraph_8596, paragraph_8656, paragraph_8800, paragraph_8838,
    paragraph_8965, paragraph_9141, paragraph_9446, paragraph_9618,
    paragraph_9778, paragraph_9947, paragraph_10098, paragraph_10161,
    paragraph_10465, paragraph_10655, paragraph_10691, paragraph_10764,
    paragraph_10820, paragraph_10906, paragraph_10955, paragraph_10981,
    paragraph_11122, paragraph_11284, paragraph_11359, paragraph_11399,
    paragraph_11436, paragraph_11486, paragraph_11509, paragraph_11562,
    paragraph_11595, paragraph_11631, paragraph_11859, paragraph_11897,
    paragraph_12002, paragraph_12132, paragraph_12204, paragraph_12240,
    paragraph_12303, paragraph_12457, paragraph_12505, paragraph_12861,
    paragraph_13207, paragraph_13265, paragraph_13282, paragraph_13315,
    paragraph_13330, paragraph_13354, paragraph_13378, paragraph_13402,
    paragraph_13430, paragraph_13453, paragraph_13482, paragraph_13500,
    paragraph_13637, paragraph_13660, paragraph_13700, paragraph_13745,
    paragraph_13769, paragraph_13817, paragraph_13873, paragraph_13890,
    paragraph_13967, paragraph_14031, paragraph_14090, paragraph_14146,
    paragraph_14400, paragraph_14584, paragraph_14622, paragraph_14689,
    paragraph_14722, paragraph_14765, paragraph_14930, paragraph_14968,
    paragraph_15118, paragraph_15220, paragraph_15326, paragraph_15401,
    paragraph_15446, paragraph_15493, paragraph_15551, paragraph_15580,
    paragraph_15629, paragraph_15671, paragraph_15914, paragraph_16093,
    paragraph_16379, paragraph_16438, paragraph_16520, paragraph_16560,
    paragraph_16624, paragraph_16670, paragraph_16754, paragraph_16849,
    paragraph_16864, paragraph_16878, paragraph_16912]

end Lean4Terms.Corporations.Alibaba.DingTalk.CN.Certified.Updated20240702Hc5708741
