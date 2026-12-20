import Lean4Terms.Domains.Terms.Agreement

namespace Lean4Terms.Corporations.Alibaba.DingTalk.CN.NotesServices.Effective20240703H3442823b

open Lean4Terms.Agreements

-- 欢迎 · 服务入口
def paragraph_58 : Clause :=
  clause 58 "@58" "e668492f75d707aa" [] (reason := "服务入口")

-- 阅读 · 使用前时，用户应阅读遵守服务协议、重点阅读限责免责争议及法律条款
def paragraph_71 : Clause :=
  clause 71 "@71" "496ca524ae6cdac3" [
    express .user .duty .provider [.«阅读遵守服务协议», .«重点阅读限责免责争议及法律条款»] { required := [.«使用前»] },
    express .provider .duty .user [.«加粗显示免限责条款»]]

-- 接受 · 按提示同意并完成注册或按提示同意并创建企业组织或以允许方式实际使用时，用户对应的效果为视为已阅读理解接受且协议生效
def paragraph_186 : Clause :=
  clause 186 "@186" "0f3f4f810252eebf" [
    express .user .effect .provider [.«视为已阅读理解接受且协议生效»]
      { alternatives := [.«按提示同意并完成注册», .«按提示同意并创建企业组织», .«以允许方式实际使用»] },
    express .user .ban .provider [.«以未阅读或未获解答主张无效或撤销»] { required := [.«已接受本协议»] }]

-- 未成年 · 未满十八岁时，未成年人被建议在监护人陪同下阅读并注意未成年人条款
def paragraph_336 : Clause :=
  clause 336 "@336" "0581b88916c858d0" [
    express .minor .advice .provider [.«在监护人陪同下阅读并注意未成年人条款»] { required := [.«未满十八岁»] }]

-- 个人 · 场景判断包含已在其他场景加入组织的人
def paragraph_390 : Clause :=
  clause 390 "1" "bfa450d05a2654f6" [
    express .user .effect .provider [.«属钉钉个人用户»]
      { required := [.«手机验证码注册或获准第三方登录»],
        alternatives := [.«未加入组织», .«不以组织最终用户身份使用»] }]

-- 组织 · 经授权管理员创建组织并配置使用办公服务时，组织对应的效果为属企业组织用户
def paragraph_475 : Clause :=
  clause 475 "2" "937a977bd2a292d9" [
    express .organization .effect .provider [.«属企业组织用户»] { required := [.«经授权管理员创建组织并配置使用办公服务»] }]

-- 认证 · 符合条件并在线提交资料时，组织可申请企业认证
def paragraph_679 : Clause :=
  clause 679 "3" "8e41001b4041da53" [
    express .organization .permission .provider [.«申请企业认证»] { required := [.«符合条件并在线提交资料»] },
    express .provider .power .organization [.«自行或委托审核决定认证»] { required := [.«组织申请认证»] }]

-- 已认证 · 通过组织认证时，平台对应的效果为确认认证名称身份和标识及开通权益
def paragraph_804 : Clause :=
  clause 804 "4" "a77eb7ceccc23f32" [
    express .provider .effect .organization [.«确认认证名称身份和标识及开通权益»] { required := [.«通过组织认证»] },
    express .provider .power .organization [.«要求年审或重新认证»] { required := [.«通过组织认证»] },
    express .organization .duty .provider [.«申请变更认证»] { required := [.«已认证组织信息变更»] }]

-- 管理员 · 获组织授权或指定的成员时，管理员对应的效果为具有管理权限
def paragraph_1022 : Clause :=
  clause 1022 "5" "3a913f5be23b482e" [
    express .administrator .effect .provider [.«具有管理权限»] { required := [.«获组织授权或指定的成员»] },
    express .administrator .power .organization [.«管理通讯录成员及子管理员», .«代表组织开通管理应用并签约或注销组织»]
      { required := [.«获组织授权或指定的成员»] }]

-- 最终用户 · 加入钉钉组织，管理员邀请且本人同意或主动申请且管理员同意或成员邀请且管理员和本人同意时，用户对应的效果为属企业组织最终用户
def paragraph_1169 : Clause :=
  clause 1169 "6" "737ab6a304dc5391" [
    express .user .effect .provider [.«属企业组织最终用户»]
      { required := [.«加入钉钉组织»],
        alternatives := [.«管理员邀请且本人同意», .«主动申请且管理员同意», .«成员邀请且管理员和本人同意»] },
    express .user .permission .organization [.«自选是否加入»] { required := [.«受邀加入组织»] }]

-- 数据 · 属于组织服务管理工作所涉数据时，组织对应的效果为控制提交或产生的组织相关数据
def paragraph_1292 : Clause :=
  clause 1292 "7" "bbfff4ed9de3f2a1" [
    express .organization .effect .provider [.«控制提交或产生的组织相关数据»]
      { required := [.«属于组织服务管理工作所涉数据»] }]
    (needs := ["钉钉隐私权政策@ADPZ"])

-- 角色 · 个人域服务时，平台对应的效果为钉钉为个人信息处理者
def paragraph_1465 : Clause :=
  clause 1465 "8" "bb38f13950da2bc0" [
    express .provider .effect .user [.«钉钉为个人信息处理者»] { required := [.«个人域服务»] },
    express .organization .effect .user [.«组织为个人信息处理者»] { required := [.«组织移动办公沟通协同»] },
    express .provider .effect .organization [.«依管理员指令受托处理组织控制数据»] { required := [.«组织移动办公沟通协同»] }]

-- 企业账号 · 认证组织为管理目的配置企业账号时，组织对应的效果为企业账号归组织所有且数据受组织控制
def paragraph_1690 : Clause :=
  clause 1690 "9" "8cf1c9d5b73971ad" [
    express .organization .effect .user [.«企业账号归组织所有且数据受组织控制»] { required := [.«认证组织为管理目的配置企业账号»] },
    express .user .permission .organization [.«登录企业账号使用办公服务»] { required := [.«获配企业账号»] }]

-- 签署 · 无组织身份个人或组织用户或管理员或最终用户时，双方对应的效果为下载安装使用复制及相关服务在杭州余杭缔约
def paragraph_1828 : Clause :=
  clause 1828 "1@1828" "f28ee2c2d2f9c7b0" [
    express .parties .effect .provider [.«下载安装使用复制及相关服务在杭州余杭缔约»]
      { alternatives := [.«无组织身份个人», .«组织用户», .«管理员», .«最终用户»] }]

-- 用户 · 用户对应的效果为用户包括个人组织管理员及最终用户
def paragraph_1924 : Clause :=
  clause 1924 "2@1924" "03f94e2b5eac65a5" [
    express .user .effect .provider [.«用户包括个人组织管理员及最终用户»]]

-- 提供方 · 平台对应的效果为包含钉钉中国和钉钉科技及相关提供方、云存储含阿里云计算钱包含支付宝支付科技
def paragraph_1965 : Clause :=
  clause 1965 "3@1965" "b6d80f3c1581b246" [
    express .provider .effect .user [.«包含钉钉中国和钉钉科技及相关提供方», .«云存储含阿里云计算钱包含支付宝支付科技»]]

-- 效力 · 双方对应的效果为正文与已发将发规则等同效力不可分
def paragraph_2093 : Clause :=
  clause 2093 "1@2093" "30c8804b8b538a90" [
    express .parties .effect .provider [.«正文与已发将发规则等同效力不可分»]]
    (needs := ["钉钉隐私权政策@ADPZ", "钉钉公约", "钉钉企业组织认证规范", "钉钉违规信息处置规范"])

-- 修订 · 提前七天直接修饰官网展示
def paragraph_2222 : Clause :=
  clause 2222 "2@2222" "1d3d1bf5cb2fc1a0" [
    express .provider .power .user [.«按需制定或修改协议及规则»],
    express .provider .duty .user [.«端内通知或官网提前七天公示»] { required := [.«协议或规则变更»] },
    express .provider .effect .user [.«新协议规则取代旧版并生效»] { required := [.«变更通知公告已完成»] },
    express .user .duty .provider [.«立即停止使用»] { required := [.«不同意变更»] },
    express .user .effect .provider [.«接受修订»] { required := [.«变更后继续使用»] }]

-- 产品 · 平台对应的效果为按实现方式含客户端开放平台宜搭视频号服务窗学生号硬件及助理文档音视频和嵌入服务
def paragraph_2401 : Clause :=
  clause 2401 "1@2401" "5a9cd5aca36c8f25" [
    express .provider .effect .user [.«按实现方式含客户端开放平台宜搭视频号服务窗学生号硬件及助理文档音视频和嵌入服务»]]

-- 第三方 · 第三方应用或钱包或办公支付等第三方服务或由第三方大模型支持的企业自建助理或其他第三方服务时，平台对应的效果为本协议不适用第三方服务
def paragraph_2561 : Clause :=
  clause 2561 "2@2561" "64478cd56b3d4d25" [
    express .provider .effect .user [.«本协议不适用第三方服务»]
      { alternatives := [.«第三方应用», .«钱包或办公支付等第三方服务», .«由第三方大模型支持的企业自建助理», .«其他第三方服务»] },
    express .provider .effect .user [.«第三方以交互页面相关服务协议及隐私政策为准»]
      { required := [.«第三方服务»] }]
    (needs := ["第三方协议及隐私权政策", "钉钉炼丹炉大模型平台服务协议@ADLA"])

-- 版本 · 用户可选择安装相匹配版本
def paragraph_2788 : Clause :=
  clause 2788 "3@2788" "5d4c2875b0563cbb" [
    express .user .permission .provider [.«选择安装相匹配版本»],
    express .user .permission .provider [.«同一账号使用其他形式»] { required := [.«已注册使用任一形式»] },
    express .provider .effect .user [.«本协议自动适用于各版软件服务»],
    express .provider .duty .user [.«持续更新应用版本»]]

-- 消息 · 平台可自行或通过第三方发送显示商业及非商业信息
def paragraph_2956 : Clause :=
  clause 2956 "4@2956" "361ff6f5ad0363bd" [
    express .provider .permission .user [.«自行或通过第三方发送显示商业及非商业信息»],
    express .user .permission .provider [.«在应用开关推送通知»]]

-- 分类 · 平台对应的效果为分个人与企业办公沟通协同
def paragraph_3084 : Clause :=
  clause 3084 "@3084" "5446be65ce1500d8" [
    express .provider .effect .user [.«分个人与企业办公沟通协同»]]

-- 个人域 · 个人手机号注册或获准第三方授权登录且不以组织最终用户身份使用时，平台对应的效果为属个人域服务
def paragraph_3149 : Clause :=
  clause 3149 "@3149" "04bd75c209a49919" [
    express .provider .effect .user [.«属个人域服务»]
      { required := [.«个人手机号注册或获准第三方授权登录», .«不以组织最终用户身份使用»] }]

-- 资料 · 个人域服务时，用户可展示修改完善个人信息
def paragraph_3251 : Clause :=
  clause 3251 "1(1)" "3dfa48ff88496288" [
    express .user .permission .provider [.«展示修改完善个人信息»]
      { required := [.«个人域服务»] }] (sources := [3149])

-- 通讯 · 个人域服务时，用户可单聊群聊及使用群插件
def paragraph_3333 : Clause :=
  clause 3333 "1(2)" "710b9af4e0d3447a" [
    express .user .permission .provider [.«单聊群聊及使用群插件»]
      { required := [.«个人域服务»] }] (sources := [3149])

-- 通话 · 个人域服务时，用户可使用音视频电话
def paragraph_3367 : Clause :=
  clause 3367 "1(3)" "5ecec38126352a44" [
    express .user .permission .provider [.«使用音视频电话»] { required := [.«个人域服务»] }] (sources := [3149])

-- 直播 · 个人域服务时，用户可发起群直播
def paragraph_3389 : Clause :=
  clause 3389 "1(4)" "ac0135ed3489dda7" [
    express .user .permission .provider [.«发起群直播»] { required := [.«个人域服务»] },
    express .user .permission .provider [.«作为观众加入群直播»]
      { required := [.«个人域服务», .«受主播邀请»] }] (sources := [3149])

-- 好友 · 个人域服务时，用户可通过手机钉钉号或二维码添加好友、授权读取通讯录推荐好友
def paragraph_3451 : Clause :=
  clause 3451 "1(5)" "ff7f7db4b59aaa34" [
    express .user .permission .provider [.«通过手机钉钉号或二维码添加好友», .«授权读取通讯录推荐好友»]
      { required := [.«个人域服务»] }] (sources := [3149])

-- 个人钉盘 · 本款未明示等同阿里云盘
def paragraph_3514 : Clause :=
  clause 3514 "1(6)" "fa3f55acad777f97" [
    express .user .permission .provider [.«将收发文件资料存入实际提供的免费空间»]
      { required := [.«个人域服务»] }] (sources := [3149])

-- 看看 · 个人域服务时，用户可发布传播内容及评论回复
def paragraph_3568 : Clause :=
  clause 3568 "1(7)" "67c9ee4bb7d0a307" [
    express .user .permission .provider [.«发布传播内容及评论回复»]
      { required := [.«个人域服务»] }] (sources := [3149])

-- 其他 · 个人域服务时，用户可无需加入组织使用收藏日程便签待办等
def paragraph_3625 : Clause :=
  clause 3625 "1(8)" "759c430b2df79786" [
    express .user .permission .provider [.«无需加入组织使用收藏日程便签待办等»]
      { required := [.«个人域服务»] }] (sources := [3149])

-- 办公域 · 平台对应的效果为企业服务为组织架构下由管理员配置开通的办公域服务
def paragraph_3683 : Clause :=
  clause 3683 "2(1)" "af80ed6ff7914083" [
    express .provider .effect .organization [.«企业服务为组织架构下由管理员配置开通的办公域服务»]]

-- 通讯录 · 办公域服务时，管理员可导入组织通讯录、邀请最终用户加入
def paragraph_3814 : Clause :=
  clause 3814 "①" "ee5f5270496908ab" [
    express .administrator .permission .organization [.«导入组织通讯录», .«邀请最终用户加入»]
      { required := [.«办公域服务»] }] (sources := [3683])

-- 同名保护 · 认证组织时，平台对应的效果为展示认证标识及保护认证同名组织
def paragraph_3845 : Clause :=
  clause 3845 "②" "012f3e57b931bdb7" [
    express .provider .effect .organization [.«展示认证标识及保护认证同名组织»]
      { required := [.«认证组织»] }] (sources := [3683])

-- 标准服务 · 办公域服务时，平台对应的效果为标准服务含协同办公管理套件教育及跨组织沟通
def paragraph_3890 : Clause :=
  clause 3890 "③" "58fffea301eda9af" [
    express .provider .effect .organization [.«标准服务含协同办公管理套件教育及跨组织沟通»]
      { required := [.«办公域服务»] }] (sources := [3683])

-- 工作台 · 使用办公工作台时，管理员可配置组织查看数据开通第三方应用
def paragraph_4101 : Clause :=
  clause 4101 "④" "eeadd9fbc1d3fbdf" [
    express .administrator .permission .organization [.«配置组织查看数据开通第三方应用»]
      { required := [.«使用办公工作台»] }] (sources := [3683])

-- 开放平台 · 组织开发者时，组织可经接口工具等自建或委托开发应用
def paragraph_4151 : Clause :=
  clause 4151 "⑤" "a88801479a61bb78" [
    express .organization .permission .provider [.«经接口工具等自建或委托开发应用»]
      { required := [.«组织开发者»] }] (sources := [3683])

-- 市场 · 市场上架应用时，管理员可代表组织选开管理使用第三方应用
def paragraph_4254 : Clause :=
  clause 4254 "⑥" "652428d1dbc5d292" [
    express .administrator .permission .organization [.«代表组织选开管理使用第三方应用»]
      { required := [.«市场上架应用»] },
    express .external .liability .organization [.«对第三方应用服务承担全部法律责任»] { required := [.«提供第三方应用服务»] },
    express .provider .disclaimer .organization [.«第三方应用服务连带责任»]
      { required := [.«仅提供平台技术服务»] }] (sources := [3683])

-- 增值 · 组织已付费充值且最终用户时，用户可在充值套餐内消耗使用增值服务
def paragraph_4432 : Clause :=
  clause 4432 "⑦" "1ef694ccb8ef148c" [
    express .user .permission .organization [.«在充值套餐内消耗使用增值服务»]
      { required := [.«组织已付费充值», .«最终用户»] }] (sources := [3683])

-- 专属 · 组织已付费时，组织可开通接口打包绑定存储安全审计等专属服务
def paragraph_4509 : Clause :=
  clause 4509 "⑧" "ee2d7415813f92a1" [
    express .organization .permission .provider [.«开通接口打包绑定存储安全审计等专属服务»]
      { required := [.«组织已付费»] }] (sources := [3683])

-- 硬件 · 平台对应的效果为含结合软件服务的办公硬件
def paragraph_4587 : Clause :=
  clause 4587 "⑨" "84f5fb06f54f5768" [
    express .provider .effect .organization [.«含结合软件服务的办公硬件»]] (sources := [3683])

-- 助理 · 平台对应的效果为含钉钉拥有运营标名助理的生成功能
def paragraph_4650 : Clause :=
  clause 4650 "⑩" "bb2e7d6846ec382d" [
    express .provider .effect .user [.«含钉钉拥有运营标名助理的生成功能»],
    express .provider .effect .user [.«本协议不适用特定助理»]
      { alternatives := [.«企业自建助理», .«企业委托定制助理», .«市场第三方助理»] }] (sources := [3683])

-- 交叉域 · 授权为认定必要条件，不推定授权后即必共享
def paragraph_4867 : Clause :=
  clause 4867 "⑩@4867" "e783ca213d108399" [
    express .provider .effect .user [.«兼具个人企业属性的日程待办混合群聊单聊等属交叉域»],
    express .organization .duty .user [.«认定组织控制前取得最终用户授权同意»] { required := [.«交叉域最终用户所生数据»] },
    express .provider .ban .organization [.«向组织或管理员共享上述数据»]
      { required := [.«交叉域最终用户所生数据»],
        excluded := [.«最终用户授权同意»] }]
    (needs := ["钉钉隐私权政策@ADPZ"])

-- 管理前 · 管理员实施成员管理前时，相关主体应向最终用户说明基于管理办公安全需要开通的服务
def paragraph_5118 : Clause :=
  clause 5118 "⑩(2)" "79928211847267ce" [
    express .group .duty .user [.«向最终用户说明基于管理办公安全需要开通的服务»] { required := [.«管理员实施成员管理前»] }]

-- 约定 · 组织、管理员和最终用户共同确认以下事项
def paragraph_5214 : Clause :=
  clause 5214 "⑩(3)" "159c1485d74c1ddf" [] (reason := "组织、管理员和最终用户共同确认以下事项")

-- 权益 · 组织成员办公沟通协同，人力资源管理需求或办公运营需求或信息安全管控需求时，管理员有权管理成员身份及对应权益
def paragraph_5239 : Clause :=
  clause 5239 "①@5239" "b329d9ac982d765a" [
    express .administrator .power .user [.«管理成员身份及对应权益»]
      { required := [.«组织成员办公沟通协同»],
        alternatives := [.«人力资源管理需求», .«办公运营需求», .«信息安全管控需求»] },
    express .user .duty .organization [.«遵守组织发布与信息安全等规范»]
      { required := [.«组织成员办公沟通协同»] }] (sources := [5214])

-- 应用责任 · 组织自建应用或组织委托开发应用时，组织承担的责任为对自建及委托开发应用承担全部责任
def paragraph_5384 : Clause :=
  clause 5384 "②@5384" "d5720dae5307469a" [
    express .organization .liability .provider [.«对自建及委托开发应用承担全部责任»]
      { alternatives := [.«组织自建应用», .«组织委托开发应用»] },
    express .external .liability .organization [.«对第三方应用服务承担全部法律责任»]
      { required := [.«组织开通第三方应用服务»] }] (sources := [5214])

-- 代表 · 管理员依页面设置操作时，管理员对应的效果为管理员操作代表组织
def paragraph_5453 : Clause :=
  clause 5453 "③@5453" "2910602ca222dab9" [
    express .administrator .effect .organization [.«管理员操作代表组织»] { required := [.«管理员依页面设置操作»] },
    express .organization .advice .provider [.«自行配置授权或联系协助重设»] { required := [.«组织有异议»] },
    express .provider .disclaimer .organization [.«组织授权或管理员设置操作责任»]
      { excluded := [.«法律另有规定»] }] (sources := [5214])

-- 委托 · 组织或管理员开通使用相关服务时，平台应依管理员行为及指令处理组织控制数据
def paragraph_5622 : Clause :=
  clause 5622 "@5622" "36ee30a8815a2061" [
    express .provider .duty .organization [.«依管理员行为及指令处理组织控制数据»]
      { required := [.«组织或管理员开通使用相关服务»] }]

-- 处理 · 以下针对组织控制数据中最终用户的个人信息
def paragraph_5729 : Clause :=
  clause 5729 "@5729" "0b6f59207c38ed56" [] (reason := "以下针对组织控制数据中最终用户的个人信息")

-- 依据 · 最终用户经组织服务发布传输个人信息，订立履行合同所必需或依合法劳动规则与合同进行人力资源管理所必需时，组织可作为处理者处理并委托钉钉合理必要处理
def paragraph_5768 : Clause :=
  clause 5768 "2(1)@5768" "e8ed3f61083df007" [
    express .organization .permission .user [.«作为处理者处理并委托钉钉合理必要处理»]
      { required := [.«最终用户经组织服务发布传输个人信息»],
        alternatives := [.«订立履行合同所必需», .«依合法劳动规则与合同进行人力资源管理所必需»] }] (sources := [5729])

-- 限制 · 组织控制数据时，平台不得超出数字化办公目的处理、超出组织存续期间处理、超出服务实现方式处理
def paragraph_5921 : Clause :=
  clause 5921 "2(2)" "35dbcd1b1f8f3cf0" [
    express .provider .ban .user [.«超出数字化办公目的处理», .«超出组织存续期间处理», .«超出服务实现方式处理»]
      { required := [.«组织控制数据»] },
    express .provider .ban .user [.«共享组织控制数据»]
      { required := [.«组织控制数据»],
        excluded := [.«管理员同意»] }] (sources := [5729])

-- 应用 · 企业自建应用或其他第三方应用时，相关主体对应的效果为组织及管理员为最终用户个人信息处理者
def paragraph_6022 : Clause :=
  clause 6022 "2(3)" "d6be121e6591a0e5" [
    express .group .effect .user [.«组织及管理员为最终用户个人信息处理者»]
      { alternatives := [.«企业自建应用», .«其他第三方应用»] },
    express .provider .effect .user [.«只提供平台技术服务»] { alternatives := [.«企业自建应用», .«其他第三方应用»] },
    express .provider .disclaimer .user [.«第三方服务商处理个人信息的连带责任»]
      { required := [.«第三方应用服务商处理最终用户信息»] }] (sources := [5729])

-- 受托 · 组织控制数据时，平台对应的效果为按组织和管理员指令自动化受托处理
def paragraph_6130 : Clause :=
  clause 6130 "3@6130" "7106c953bca6668a" [
    express .provider .effect .organization [.«按组织和管理员指令自动化受托处理»] { required := [.«组织控制数据»] },
    express .provider .ban .organization [.«在管理员配置与服务功能以外受托处理»] { required := [.«组织控制数据»] },
    express .organization .effect .user [.«组织为个人信息处理者»]
      { required := [.«实现钉钉服务»] }]
    (needs := ["钉钉企业组织认证用户数据委托处理协议@ADDP"])

-- 软件 · 依据本协议时，用户可不可转让非独占使用钉钉服务
def paragraph_6581 : Clause :=
  clause 6581 "1@6581" "0ba716397ae0d832" [
    express .user .permission .provider [.«不可转让非独占使用钉钉服务»] { required := [.«依据本协议»] },
    express .user .permission .provider [.«制作一个软件副本»] { required := [.«仅作备份»] },
    express .user .duty .provider [.«在备份中保留全部著作权信息»] { required := [.«制作备份»] }]

-- 商业 · 排除另有说明时，用户不得商业使用
def paragraph_6665 : Clause :=
  clause 6665 "2@6665" "b9bd67af7222e1ae" [
    express .user .ban .provider [.«商业使用»] { excluded := [.«另有说明»] },
    express .user .ban .provider [.«复制拷贝出售转售或用于广告等商业目的»] { required := [.«对服务或其使用获取»] }]

-- 保留 · 平台对应的效果为保留全部未明示授权权利
def paragraph_6761 : Clause :=
  clause 6761 "3@6761" "f0cbb14505e5112a" [
    express .provider .effect .user [.«保留全部未明示授权权利»],
    express .user .duty .provider [.«另取书面许可»] { required := [.«拟行使未明示授权权利»] },
    express .provider .effect .user [.«不构成放弃权利»] { required := [.«未行使权利»] }]

-- 软件 · 平台尽力持续开发新服务
def paragraph_6859 : Clause :=
  clause 6859 "1@6859" "199fd8c1f7b2d058" [
    express .provider .effort .user [.«持续开发新服务»],
    express .provider .duty .user [.«不时提供软件更新»]]

-- 一致 · 为保证软件服务安全及功能一致时，平台有权无需特别通知更新软件或改变限制部分功能效果
def paragraph_6935 : Clause :=
  clause 6935 "2@6935" "67a97dcdba811e66" [
    express .provider .power .user [.«无需特别通知更新软件或改变限制部分功能效果»] { required := [.«为保证软件服务安全及功能一致»] },
    express .user .advice .provider [.«及时下载最新版本»]]

-- 通知 · 平台可能经官网客户端公告更新日志等通知更新
def paragraph_7014 : Clause :=
  clause 7014 "3@7014" "e22009fb7fbc0e9a" [
    express .provider .possibility .user [.«经官网客户端公告更新日志等通知更新»],
    express .provider .noDuty .user [.«特别通知软件更新»]]

-- 入口 · 以下三路登录使用
def paragraph_7092 : Clause :=
  clause 7092 "@7092" "9950febf7f9c7c78" [] (reason := "以下三路登录使用")

-- 标准 · 用户可个人手机号注册标准账号
def paragraph_7097 : Clause :=
  clause 7097 "七(1)" "3ea3c902b6e0a5cd" [
    express .user .permission .provider [.«个人手机号注册标准账号»]] (sources := [7092])

-- 授权 · 用户可经认可的第三方应用账号授权登录
def paragraph_7126 : Clause :=
  clause 7126 "七(2)" "6f146899c26fae3f" [
    express .user .permission .provider [.«经认可的第三方应用账号授权登录»]] (sources := [7092])

-- 配发 · 获配企业账号时，用户可用组织配置的企业账号登录使用
def paragraph_7164 : Clause :=
  clause 7164 "七(3)" "01646cc7f255a271" [
    express .user .permission .provider [.«用组织配置的企业账号登录使用»]
      { required := [.«获配企业账号»] }] (sources := [7092])

-- 手机 · 无组织身份个人或管理员或最终用户时，用户可用个人手机号和验证码注册
def paragraph_7220 : Clause :=
  clause 7220 "1@7220" "ec122a9d1ed8f314" [
    express .user .permission .provider [.«用个人手机号和验证码注册»]
      { alternatives := [.«无组织身份个人», .«管理员», .«最终用户»] }]

-- 分发 · 平台对应的效果为拥有分发的标准账号
def paragraph_7275 : Clause :=
  clause 7275 "2@7275" "94c5932e663eec35" [
    express .provider .effect .user [.«拥有分发的标准账号»],
    express .user .effect .provider [.«仅获使用权»] { required := [.«标准账号注册完成»] },
    express .user .ban .provider [.«转让或交他人使用标准账号»],
    express .provider .power .user [.«不经通知立即收回账号»] { required := [.«转让或交他人使用标准账号»] },
    express .user .liability .provider [.«承担由此后果»] { required := [.«转让或交他人使用标准账号»] }]

-- 闲置 · 限本节注册账号，不把权力写成自动删除
def paragraph_7376 : Clause :=
  clause 7376 "3@7376" "3b99f547e64d50db" [
    express .provider .power .user [.«回收钉钉账号»] { required := [.«手机注册钉钉账号», .«连续超过十二个月未登录钉钉»] }]

-- 三方 · 绑定第三方账号登录使用时，第三方对应的效果为由第三方管理账号
def paragraph_7428 : Clause :=
  clause 7428 "4@7428" "77a32e6780e8ce17" [
    express .external .effect .user [.«由第三方管理账号»] { required := [.«绑定第三方账号登录使用»] },
    express .provider .disclaimer .user [.«第三方账号信息责任»] { required := [.«绑定第三方账号登录使用»] },
    express .user .advice .provider [.«找第三方解决»] { required := [.«第三方账号纠纷»] },
    express .user .permission .provider [.«联系钉钉求助»] { alternatives := [.«账号泄露», .«账号被盗»] },
    express .provider .effort .user [.«提供帮助»] { required := [.«就泄露或被盗已联系»] },
    express .user .duty .provider [.«遵守第三方服务隐私协议及钉钉协议与规则»]
      { required := [.«第三方账号登录使用»] }]
    (needs := ["第三方服务协议和隐私权政策", "钉钉平台规则"])

-- 未加入 · 无组织身份个人时，平台对应的效果为暂不支持配置企业账号取得服务
def paragraph_7643 : Clause :=
  clause 7643 "1@7643" "a790bb5ea881fc6c" [
    express .provider .effect .user [.«暂不支持配置企业账号取得服务»] { required := [.«无组织身份个人»] }]

-- 配置 · 认证组织办公场景且人资管理和信息安全需要时，组织可为在职在岗成员配置企业账号
def paragraph_7675 : Clause :=
  clause 7675 "2@7675" "7ea593a03ecaa715" [
    express .organization .permission .user [.«为在职在岗成员配置企业账号»]
      { required := [.«认证组织办公场景», .«人资管理和信息安全需要»] },
    express .organization .effect .user [.«企业账号归组织所有»] { required := [.«组织配置企业账号»] },
    express .administrator .power .user [.«配置账号查看登录信息与安全情况», .«停用封禁注销企业账号»]
      { required := [.«组织配置企业账号»] }]

-- 实人 · 用户不得企业办公以外使用企业账号
def paragraph_7886 : Clause :=
  clause 7886 "3@7886" "f8497ddb3979918b" [
    express .user .ban .provider [.«企业办公以外使用企业账号»],
    express .user .permission .provider [.«以企业账号使用内部群组好友文档知识库»]
      { required := [.«最终用户», .«使用企业账号»] },
    express .user .duty .provider [.«完成企业账号实人认证»]
      { required := [.«拟通过企业账号对外沟通或公网发布», .«管理员或最终用户»] },
    express .user .effect .provider [.«不能以企业账号对外沟通或公网发布»]
      { required := [.«使用企业账号»],
        excluded := [.«已完成企业账号实人认证»] },
    express .user .permission .provider [.«自行或联系管理员取消实人认证信息»] { required := [.«不再使用企业账号»] }]

-- 能力 · 完成注册或以允许方式实际使用时，用户应具有完全权利能力及相应行为能力
def paragraph_8154 : Clause :=
  clause 8154 "1(1)@8154" "a7606ff89b9ef9af" [
    express .user .duty .provider [.«具有完全权利能力及相应行为能力»] { alternatives := [.«完成注册», .«以允许方式实际使用»] },
    express .user .ban .provider [.«使用服务»] { excluded := [.«具备上述主体资格»] },
    express .user .liability .provider [.«承担全部后果»]
      { required := [.«使用服务»],
        excluded := [.«具备上述主体资格»] },
    express .guardian .liability .provider [.«承担全部后果»]
      { required := [.«使用服务»],
        excluded := [.«具备上述主体资格»] },
    express .provider .power .user [.«注销永久冻结账户»]
      { required := [.«使用服务»],
        excluded := [.«具备上述主体资格»] }]

-- 名号 · 用户不得使用违法不良或误导资料、冒充或用可能侵权的用户名
def paragraph_8298 : Clause :=
  clause 8298 "1(2)@8298" "fc2569814053f87c" [
    express .user .ban .provider [.«使用违法不良或误导资料», .«冒充或用可能侵权的用户名»],
    express .user .ban .provider [.«代他人注册»] { excluded := [.«获许可»] },
    express .provider .power .user [.«不予注册或停止服务并收回账号»] { required := [.«违反注册资料要求»] },
    express .user .liability .provider [.«自担因此损失»] { required := [.«违反注册资料要求»] }]

-- 本人 · 平台对应的效果为个人账号归钉钉所有
def paragraph_8468 : Clause :=
  clause 8468 "1(3)@8468" "8fcffa655425b47e" [
    express .provider .effect .user [.«个人账号归钉钉所有»],
    express .user .effect .provider [.«仅初始注册人享有使用权»] { required := [.«完成注册»] },
    express .user .ban .provider [.«转让或交他人使用个人账号»],
    express .provider .power .user [.«不经通知立即收回账号»] { required := [.«转让或交他人使用个人账号»] },
    express .user .liability .provider [.«自担清空数据等损失»] { required := [.«违规转让或提供账号导致损失»] }]

-- 密码 · 用户应妥善保管账号密码
def paragraph_8606 : Clause :=
  clause 8606 "1(4)@8606" "389892b85541d8a4" [
    express .user .duty .provider [.«妥善保管账号密码»],
    express .user .ban .provider [.«向他人透露账号密码»],
    express .user .liability .provider [.«承担账号下行为法律责任»],
    express .user .duty .provider [.«立即通知»] { required := [.«怀疑他人使用账号»] },
    express .user .liability .provider [.«承担数据丢失盗号等后果»] { required := [.«账号密码保管不当等导致»] }]

-- 授权 · 管理员应确保授权充分且能代表组织
def paragraph_8732 : Clause :=
  clause 8732 "2(1)@8732" "fc4ea9bc52aba087" [
    express .administrator .duty .organization [.«确保授权充分且能代表组织»],
    express .provider .effect .user [.«有理由认为受与组织间协议等约束»] { required := [.«管理员身份»] },
    express .provider .noDuty .user [.«解决相关纠纷»] { required := [.«因组织间授权或协议产生纠纷»] },
    express .provider .disclaimer .user [.«因此产生纠纷责任»]
      { required := [.«因组织间授权或协议产生纠纷»] }]
    (needs := ["管理员与组织约定"])

-- 代表 · 使用管理员账号时，管理员有权管理成员权限通讯录及企业账号下最终用户
def paragraph_8874 : Clause :=
  clause 8874 "2(2)@8874" "d4046d4b68ff98a2" [
    express .administrator .power .user [.«管理成员权限通讯录及企业账号下最终用户»] { required := [.«使用管理员账号»] },
    express .administrator .effect .organization [.«操作和指令默认代表组织»] { required := [.«使用管理员账号»] }]

-- 保证 · 下列为管理员保证
def paragraph_8958 : Clause :=
  clause 8958 "2(3)@8958" "fbd32e66bda277c8" [] (reason := "下列为管理员保证")

-- 邀请 · 邀请成员加入时，管理员应充分说明成员加入依据
def paragraph_8971 : Clause :=
  clause 8971 "①@8971" "1bc17dba331bd164" [
    express .administrator .duty .user [.«充分说明成员加入依据»]
      { required := [.«邀请成员加入»] }] (sources := [8958])

-- 保护 · 管理员应保守企业商业秘密
def paragraph_9033 : Clause :=
  clause 9033 "②@9033" "5499897414ea1db4" [
    express .administrator .duty .organization [.«保守企业商业秘密»],
    express .administrator .duty .user [.«保护最终用户信息隐私及其他权益»]] (sources := [8958])

-- 保密 · 管理员应保障账号保密和工作台登录安全
def paragraph_9077 : Clause :=
  clause 9077 "③@9077" "6236cadbbb3d359e" [
    express .administrator .duty .organization [.«保障账号保密和工作台登录安全»],
    express .administrator .ban .provider [.«转让或交他人使用管理员账号»]] (sources := [8958])

-- 后果 · 管理员或子管理员时，管理员承担的责任为承担行为及据此提供或变更服务后果
def paragraph_9136 : Clause :=
  clause 9136 "④@9136" "37534e2a89408ced" [
    express .administrator .liability .provider [.«承担行为及据此提供或变更服务后果»] { required := [.«管理员或子管理员»] },
    express .administrator .duty .group [.«赔偿给平台或他人造成的损失»]
      { required := [.«管理员或子管理员行为致损»] }] (sources := [8958])

-- 保管 · 管理员应保管管理员账号和密码、注意提升设备网络安全
def paragraph_9215 : Clause :=
  clause 9215 "④(4)" "1ca5879baa70b0d4" [
    express .administrator .duty .provider [.«保管管理员账号和密码», .«注意提升设备网络安全»],
    express .administrator .ban .provider [.«向他人透露管理员账号密码»],
    express .administrator .duty .provider [.«立即通知»] { required := [.«怀疑他人用管理员账号»] },
    express .administrator .liability .provider [.«自行负责»]
      { alternatives := [.«管理员账号被盗», .«误操作使无权人员取得权限»] }]

-- 专属 · 以下企业账号管控以开通并使用专属域账号服务为前提
def paragraph_9345 : Clause :=
  clause 9345 "@9345" "ffd9253cd7a0f224" [] (reason := "以下企业账号管控以开通并使用专属域账号服务为前提")

-- 管理 · 开通使用专属域账号时，组织对应的效果为企业账号归组织所有且由其管控
def paragraph_9375 : Clause :=
  clause 9375 "3(1)" "f9cae82bb58917cd" [
    express .organization .effect .user [.«企业账号归组织所有且由其管控»] { required := [.«开通使用专属域账号»] },
    express .administrator .power .user [.«配置账号查看登录信息与安全情况», .«单方停用封禁注销企业账号»]
      { required := [.«开通使用专属域账号»] }] (sources := [9345])

-- 安控 · 开通使用专属域账号时，组织有权以自建应用等加强安全管控、发布制度并授权管理员实施
def paragraph_9493 : Clause :=
  clause 9493 "3(2)" "97ca19ddf6f65038" [
    express .organization .power .user [.«以自建应用等加强安全管控», .«发布制度并授权管理员实施»]
      { required := [.«开通使用专属域账号»] },
    express .organization .power .user [.«禁止撤回文档或发布», .«禁止撤销添加», .«禁止截图下载», .«限制登录冻结账号限制功能»]
      { required := [.«开通使用专属域账号», .«依据违法违规违纪程度»] }] (sources := [9345])

-- 内容 · 开通使用专属域账号且组织架构内最终用户时，组织有权管理成员使用企业账号产生的内容
def paragraph_9677 : Clause :=
  clause 9677 "3(3)" "8f251972ed155c9f" [
    express .organization .power .user [.«管理成员使用企业账号产生的内容»]
      { required := [.«开通使用专属域账号», .«组织架构内最终用户»] },
    express .organization .power .user [.«不经通知随时删除屏蔽相关内容», .«按情节处理企业账号»]
      { required := [.«开通使用专属域账号»],
        alternatives := [.«发现成员内容违法违规或违反守则», .«收到相关投诉»] }] (sources := [9345])

-- 数据 · 开通使用专属域账号，履行合同所必需或实施人力资源管理所必需时，组织可收集处理企业账号登录使用个人信息、委托钉钉处理组织数据及最终用户个人信息
def paragraph_9830 : Clause :=
  clause 9830 "3(4)" "896a5aaabc968671" [
    express .organization .permission .user [.«收集处理企业账号登录使用个人信息», .«委托钉钉处理组织数据及最终用户个人信息»]
      { required := [.«开通使用专属域账号»],
        alternatives := [.«履行合同所必需», .«实施人力资源管理所必需»] }] (sources := [9345])

-- 个人退出 · “停止使用”的认定时点另查
def paragraph_9929 : Clause :=
  clause 9929 "1@9929" "2b32cfc7fd233497" [
    express .provider .power .user [.«删除账号相关内容信息»]
      { required := [.«无组织身份个人»],
        alternatives := [.«注销钉钉», .«停止使用钉钉服务»] },
    express .provider .disclaimer .user [.«对用户的删除责任»] { required := [.«无组织身份个人», .«依本款处理账号信息»] }]

-- 解散 · 管理员解散组织时，平台应按端内流程提示组织数据删除后果
def paragraph_10009 : Clause :=
  clause 10009 "2@10009" "1fcc535ed1b1999b" [
    express .provider .duty .administrator [.«按端内流程提示组织数据删除后果»] { required := [.«管理员解散组织»] },
    express .administrator .advice .provider [.«谨慎操作解散流程»]] (needs := ["组织解散流程"])

-- 总则 · 用户不得利用钉钉违法或不当活动
def paragraph_10104 : Clause :=
  clause 10104 "@10104" "3c1390a7f4290133" [
    express .user .ban .provider [.«利用钉钉违法或不当活动»]]

-- 范围 · 下列禁止制作复制发布的内容含相关违法外链
def paragraph_10149 : Clause :=
  clause 10149 "@10149" "6d15e3ad68c6e3cc" [] (sources := [10104]) (reason := "下列禁止制作复制发布的内容含相关违法外链")

-- 基本原则 · 用户不得反对宪法基本原则的信息及外链
def paragraph_10197 : Clause :=
  clause 10197 "1@10197" "a64d2ce52c657834" [
    express .user .ban .provider [.«反对宪法基本原则的信息及外链»] (ways := [.make, .copy, .publish])] (sources := [10149])

-- 安全 · 用户不得危害国家安全泄密颠覆分裂信息及外链
def paragraph_10214 : Clause :=
  clause 10214 "2@10214" "5334ba5701d198b1" [
    express .user .ban .provider [.«危害国家安全泄密颠覆分裂信息及外链»] (ways := [.make, .copy, .publish])] (sources := [10149])

-- 国家荣誉 · 用户不得损害国家荣誉利益信息及外链
def paragraph_10246 : Clause :=
  clause 10246 "3@10246" "841e61bd7aea5ea8" [
    express .user .ban .provider [.«损害国家荣誉利益信息及外链»] (ways := [.make, .copy, .publish])] (sources := [10149])

-- 英烈 · 用户不得否定丑化英烈等侵害信息及外链
def paragraph_10260 : Clause :=
  clause 10260 "4@10260" "83b6f90fd9f9948b" [
    express .user .ban .provider [.«否定丑化英烈等侵害信息及外链»] (ways := [.make, .copy, .publish])] (sources := [10149])

-- 恐怖 · 用户不得宣扬恐怖极端或煽动恐怖活动信息及外链
def paragraph_10316 : Clause :=
  clause 10316 "5@10316" "585faad87dafe4aa" [
    express .user .ban .provider [.«宣扬恐怖极端或煽动恐怖活动信息及外链»] (ways := [.make, .copy, .publish])] (sources := [10149])

-- 民族 · 用户不得煽动民族仇恨歧视破坏团结信息及外链
def paragraph_10349 : Clause :=
  clause 10349 "6@10349" "35a21511ec177b86" [
    express .user .ban .provider [.«煽动民族仇恨歧视破坏团结信息及外链»] (ways := [.make, .copy, .publish])] (sources := [10149])

-- 宗教 · 用户不得破坏宗教政策宣扬邪教迷信信息及外链
def paragraph_10372 : Clause :=
  clause 10372 "7@10372" "65a43d4247ae0e32" [
    express .user .ban .provider [.«破坏宗教政策宣扬邪教迷信信息及外链»] (ways := [.make, .copy, .publish]),
    express .user .duty .provider [.«遵守宗教信息服务规范»]
      { required := [.«宗教内容»] }] (sources := [10149])
    (needs := ["宗教信息服务规范"])

-- 经济社会 · 用户不得谣言扰乱经济社会秩序信息及外链
def paragraph_10415 : Clause :=
  clause 10415 "8@10415" "1698915801bbea71" [
    express .user .ban .provider [.«谣言扰乱经济社会秩序信息及外链»] (ways := [.make, .copy, .publish])] (sources := [10149])

-- 暴力等 · 用户不得淫秽赌博暴力恐怖或教唆犯罪信息及外链
def paragraph_10436 : Clause :=
  clause 10436 "9@10436" "a62c549b232136f4" [
    express .user .ban .provider [.«淫秽赌博暴力恐怖或教唆犯罪信息及外链»] (ways := [.make, .copy, .publish])] (sources := [10149])

-- 名誉隐私 · 用户不得侮辱诽谤侵害名誉隐私等信息及外链
def paragraph_10466 : Clause :=
  clause 10466 "10" "5baf23cfeccc7466" [
    express .user .ban .provider [.«侮辱诽谤侵害名誉隐私等信息及外链»] (ways := [.make, .copy, .publish])] (sources := [10149])

-- 炒作 · 发布内容时，用户应以积极健康正向价值为准则
def paragraph_10497 : Clause :=
  clause 10497 "11" "02c81d490691bce3" [
    express .user .duty .provider [.«以积极健康正向价值为准则»] { required := [.«发布内容»] },
    express .user .ban .provider [.«以虚假数据流量等炒作»]] (sources := [10149])

-- 艺人 · 用户不得发布劣迹艺人或无依据明星八卦信息、夸大造谣恶意炒作
def paragraph_10566 : Clause :=
  clause 10566 "11(1)" "f62c426f765fa9ea" [
    express .user .ban .provider [.«发布劣迹艺人或无依据明星八卦信息», .«夸大造谣恶意炒作»]] (sources := [10497])

-- 攻击 · 用户不得挑事曲解激化矛盾或挑动攻击
def paragraph_10608 : Clause :=
  clause 10608 "11(2)" "6bfaebf47ecc08e7" [
    express .user .ban .provider [.«挑事曲解激化矛盾或挑动攻击»]] (sources := [10497])

-- 对立 · 用户不得挑动制造粉丝群体对立
def paragraph_10667 : Clause :=
  clause 10667 "11(3)" "3f664257829b416c" [
    express .user .ban .provider [.«挑动制造粉丝群体对立»]] (sources := [10497])

-- 隐私 · 排除合法授权时，用户不得发布买卖演艺人员行程或个人隐私信息
def paragraph_10693 : Clause :=
  clause 10693 "11(4)" "3f406b499392b27a" [
    express .user .ban .provider [.«发布买卖演艺人员行程或个人隐私信息»]
      { excluded := [.«合法授权»] }] (sources := [10497])

-- 集资 · 用户不得组织煽动粉丝集资或诱导前往第三方平台集资
def paragraph_10743 : Clause :=
  clause 10743 "11(5)" "5c1da4cc62f44f90" [
    express .user .ban .provider [.«组织煽动粉丝集资或诱导前往第三方平台集资»]] (sources := [10497])

-- 秩序 · 用户不得煽动组织明星粉丝扰序
def paragraph_10810 : Clause :=
  clause 10810 "11(6)" "55dd2535940f549c" [
    express .user .ban .provider [.«煽动组织明星粉丝扰序»]] (sources := [10497])

-- 兜底 · 用户不得法律行政法规禁止的其他信息及外链
def paragraph_10864 : Clause :=
  clause 10864 "12" "366d340c00ba35c4" [
    express .user .ban .provider [.«法律行政法规禁止的其他信息及外链»] (ways := [.make, .copy, .publish])] (sources := [10149])

-- 软件 · 下列为软件及服务禁令
def paragraph_10893 : Clause :=
  clause 10893 "@10893" "7d931ef3b3f67e1c" [] (reason := "下列为软件及服务禁令")

-- 恶意程序 · 用户不得上传张贴传送破坏限制设备功能的程序资料
def paragraph_10912 : Clause :=
  clause 10912 "1@10912" "b003a18bb6af0337" [
    express .user .ban .provider [.«上传张贴传送破坏限制设备功能的程序资料»]] (sources := [10893])

-- 网络 · 用户不得干扰破坏服务服务器网络或违反联网规范
def paragraph_10989 : Clause :=
  clause 10989 "2@10989" "cd4e2c0fad3cc4b3" [
    express .user .ban .provider [.«干扰破坏服务服务器网络或违反联网规范»]] (sources := [10893])

-- 变动 · 用户不得篡改指令数据改变功能效果、运营或公开传播相关软件方法
def paragraph_11043 : Clause :=
  clause 11043 "3@11043" "9d32de7cc6f1631c" [
    express .user .ban .provider [.«篡改指令数据改变功能效果», .«运营或公开传播相关软件方法»]] (sources := [10893])

-- 工具 · 用户不得使用非开发授权的第三方工具登录或使用、制作发布传播该类工具
def paragraph_11124 : Clause :=
  clause 11124 "4@11124" "856b2dc774daf8c9" [
    express .user .ban .provider [.«使用非开发授权的第三方工具登录或使用», .«制作发布传播该类工具»]] (sources := [10893])

-- 干扰 · 用户不得干扰软件组件模块数据
def paragraph_11180 : Clause :=
  clause 11180 "5@11180" "3412ab8e03840d3f" [
    express .user .ban .provider [.«干扰软件组件模块数据»] (ways := [.direct, .authorize, .useSoftware])] (sources := [10893])

-- 限定 · 法律允许或钉钉书面许可例外限本小节
def paragraph_11226 : Clause :=
  clause 11226 "@11226" "411ed2aad961792e" [] (reason := "法律允许或钉钉书面许可例外限本小节")

-- 冒用 · 排除法律允许或钉钉书面许可时，用户不得提交发布虚假信息或冒充利用他人名义
def paragraph_11259 : Clause :=
  clause 11259 "1@11259" "883616eb25ee6f11" [
    express .user .ban .provider [.«提交发布虚假信息或冒充利用他人名义»]
      { excluded := [.«法律允许», .«钉钉书面许可»] }] (sources := [11226])

-- 诱导 · 排除法律允许或钉钉书面许可时，用户不得诱导点击链接或分享
def paragraph_11284 : Clause :=
  clause 11284 "2@11284" "d1a1bc4af84744ea" [
    express .user .ban .provider [.«诱导点击链接或分享»]
      { excluded := [.«法律允许», .«钉钉书面许可»] }] (sources := [11226])

-- 欺骗 · 排除法律允许或钉钉书面许可时，用户不得虚构隐瞒误导欺骗
def paragraph_11306 : Clause :=
  clause 11306 "3@11306" "cd0ae6da6a5469da" [
    express .user .ban .provider [.«虚构隐瞒误导欺骗»]
      { excluded := [.«法律允许», .«钉钉书面许可»] }] (sources := [11226])

-- 权利 · 排除法律允许或钉钉书面许可时，用户不得侵害名誉肖像知识产权商业秘密等
def paragraph_11328 : Clause :=
  clause 11328 "4@11328" "63ed82037ccaf0a5" [
    express .user .ban .provider [.«侵害名誉肖像知识产权商业秘密等»]
      { excluded := [.«法律允许», .«钉钉书面许可»] }] (sources := [11226])

-- 推广 · 排除法律允许或钉钉书面许可时，用户不得用钉钉账号及功能推广或互推
def paragraph_11359 : Clause :=
  clause 11359 "5@11359" "7cec61f3c8be37eb" [
    express .user .ban .provider [.«用钉钉账号及功能推广或互推»]
      { excluded := [.«法律允许», .«钉钉书面许可»] }] (sources := [11226])

-- 犯罪 · 排除法律允许或钉钉书面许可时，用户不得利用账号软件服务违法犯罪
def paragraph_11393 : Clause :=
  clause 11393 "6@11393" "47dae1e1d094225e" [
    express .user .ban .provider [.«利用账号软件服务违法犯罪»]
      { excluded := [.«法律允许», .«钉钉书面许可»] }] (sources := [11226])

-- 工具 · 排除法律允许或钉钉书面许可时，用户不得制作发布运营传播相关方法工具
def paragraph_11421 : Clause :=
  clause 11421 "7@11421" "cfc868d792419271" [
    express .user .ban .provider [.«制作发布运营传播相关方法工具»]
      { excluded := [.«法律允许», .«钉钉书面许可»] }] (sources := [11226])

-- 授权 · 排除法律允许或钉钉书面许可时，用户不得违法侵权干扰运营或未经明示授权行为
def paragraph_11474 : Clause :=
  clause 11474 "8@11474" "7e75f98e5c806233" [
    express .user .ban .provider [.«违法侵权干扰运营或未经明示授权行为»]
      { excluded := [.«法律允许», .«钉钉书面许可»] }] (sources := [11226])

-- 底线 · 排除法律允许或钉钉书面许可时，用户不得违反七条底线
def paragraph_11519 : Clause :=
  clause 11519 "9@11519" "3a288b6aac4fc0a7" [
    express .user .ban .provider [.«违反七条底线»]
      { excluded := [.«法律允许», .«钉钉书面许可»] }] (sources := [11226])

-- 责任 · 用户承担的责任为承担自身一切行为及后果
def paragraph_11593 : Clause :=
  clause 11593 "1@11593" "33131f2be44818bc" [
    express .user .liability .provider [.«承担自身一切行为及后果»]]

-- 信息 · 用户应自行判断传输发布上传内容
def paragraph_11661 : Clause :=
  clause 11661 "2@11661" "f5ce1d04b165852e" [
    express .user .duty .provider [.«自行判断传输发布上传内容»],
    express .user .liability .provider [.«承担由此损失»] { required := [.«他人不当虚假等风险致损»] },
    express .provider .disclaimer .user [.«他人不当虚假等风险损失»]
      { required := [.«他人不当虚假等风险致损»],
        excluded := [.«法律另有规定»] }]

-- 支付 · 使用支付宝支付功能时，用户应遵守法律法规
def paragraph_11768 : Clause :=
  clause 11768 "3@11768" "0727be01736f6f69" [
    express .user .duty .provider [.«遵守法律法规»] { required := [.«使用支付宝支付功能»] },
    express .user .ban .provider [.«非法使用或用于实施协助非法活动»]
      { required := [.«使用支付宝支付功能»] }]
    (needs := ["支付宝相应服务协议"])

-- 监督 · 平台有权监督使用
def paragraph_11894 : Clause :=
  clause 11894 "1@11894" "35b8b0dc6d50bbcc" [
    express .provider .power .user [.«监督使用»],
    express .provider .power .user [.«删除信息中止或终止服务并向机关报告»] { required := [.«依法律和协议规定»] }]

-- 违规 · 违反法律法规或侵害第三方合法权益或违反协议或规则时，平台有权依法核查转通知删除屏蔽举报内容、收回账号或限制终止部分全部服务、公示并通报有权机关
def paragraph_11971 : Clause :=
  clause 11971 "2@11971" "5038fca75c3ae629" [
    express .provider .power .user [.«依法核查转通知删除屏蔽举报内容», .«收回账号或限制终止部分全部服务», .«公示并通报有权机关»]
      { alternatives := [.«违反法律法规», .«侵害第三方合法权益», .«违反协议或规则»] }]

-- 付费 · 使用钉钉付费服务且有违规，排除已纠正时，平台有权中止或终止相应服务
def paragraph_12087 : Clause :=
  clause 12087 "3@12087" "74970c8c4626b073" [
    express .provider .power .user [.«中止或终止相应服务»]
      { required := [.«使用钉钉付费服务», .«有违规»],
        excluded := [.«已纠正»] },
    express .provider .disclaimer .user [.«中止终止服务违约责任»]
      { required := [.«使用钉钉付费服务», .«因违规中止或终止»],
        excluded := [.«已纠正»] }]

-- 赔偿 · 用户内容行为致第三方诉讼投诉索赔或平台受罚等时，用户承担的责任为承担全部责任
def paragraph_12142 : Clause :=
  clause 12142 "4@12142" "7ca2f8414d1a3854" [
    express .user .liability .provider [.«承担全部责任»] { required := [.«用户内容行为致第三方诉讼投诉索赔或平台受罚等»] },
    express .user .duty .provider [.«使平台免受损害并赔偿损失»] { required := [.«用户内容行为致第三方诉讼投诉索赔或平台受罚等»] }]

-- 规范 · 另查专项处置规则
def paragraph_12226 : Clause :=
  clause 12226 "5@12226" "14ea4db4f7e65332" [] (needs := ["钉钉违规信息处置规范"]) (reason := "另查专项处置规则")

-- 免费 · 免费试用或免费功能或服务时，平台对应的效果为不放弃后续收费权
def paragraph_12263 : Clause :=
  clause 12263 "1@12263" "cc14d9b81f819107" [
    express .provider .effect .user [.«不放弃后续收费权»] { alternatives := [.«免费试用», .«免费功能或服务»] },
    express .provider .power .user [.«官网或应用提前七天公告收费标准及方式»],
    express .user .duty .provider [.«按公布标准缴费»] { required := [.«已公布收费», .«继续使用对应服务»] }]

-- 调费 · 平台有权依实际情况提前七天单方调整标准方式
def paragraph_12381 : Clause :=
  clause 12381 "2@12381" "512a0a8c2690d1b0" [
    express .provider .power .user [.«依实际情况提前七天单方调整标准方式»],
    express .provider .duty .user [.«公告通知»] { required := [.«调整收费标准或方式»] },
    express .provider .noDuty .user [.«事先取得用户同意»] { required := [.«调整收费标准或方式»] }]

-- 通讯 · 产生相关费用时，用户应自付上网及第三方费用
def paragraph_12434 : Clause :=
  clause 12434 "3@12434" "62bd411cb52329a8" [
    express .user .duty .external [.«自付上网及第三方费用»] { required := [.«产生相关费用»] }]

-- 接入 · 第三方可上架第三方应用
def paragraph_12489 : Clause :=
  clause 12489 "1@12489" "11ea3454482755fc" [
    express .external .permission .provider [.«上架第三方应用»],
    express .user .permission .provider [.«选购开通应用», .«使用支付宝钱包或企业支付», .«使用运营商智能电话达摩院翻译转写与第三方表情等»]] (sources := [2561])

-- 责任 · 第三方服务，排除法律另有明确规定时，平台声明免于承担第三方服务责任
def paragraph_12687 : Clause :=
  clause 12687 "2@12687" "cfebd46377136edf" [
    express .provider .disclaimer .user [.«第三方服务责任»]
      { required := [.«第三方服务»],
        excluded := [.«法律另有明确规定»] }]

-- 来源 · 经第三方使用钉钉时，平台可能调用第三方系统或通过第三方支持使用访问
def paragraph_12760 : Clause :=
  clause 12760 "3@12760" "8e7b017ffd046752" [
    express .provider .possibility .user [.«调用第三方系统或通过第三方支持使用访问»] { required := [.«经第三方使用钉钉»] },
    express .external .effect .user [.«提供使用访问结果»] { required := [.«经第三方使用钉钉»] }]

-- 并行 · 平台入口行为与第三方应用自身服务分别判断
def paragraph_12835 : Clause :=
  clause 12835 "4@12835" "2a30e04c91fb6a43" [
    express .user .duty .provider [.«遵守本协议»] { required := [.«使用钉钉内第三方应用服务»] },
    express .user .duty .external [.«遵守第三方协议»] { required := [.«使用钉钉内第三方应用服务»] },
    express .administrator .permission .external [.«选择开通并向独立第三人提供组织通讯录»]
      { required := [.«经组织授权», .«为实现第三方应用及服务»] },
    express .user .duty .provider [.«先了解功能协议及隐私政策»]
      { required := [.«拟使用第三方服务»] }]
    (needs := ["第三方用户协议及隐私政策"])

-- 调整 · 平台有权变更服务内容
def paragraph_13012 : Clause :=
  clause 13012 "1@13012" "c17a35c04b79600b" [
    express .provider .power .user [.«变更服务内容»],
    express .provider .possibility .user [.«中止终止部分或全部免费或收费服务»],
    express .provider .duty .user [.«官网或官方渠道等公告通知»] { required := [.«调整中止终止服务»] }]

-- 维护 · 平台可能定期或不定期维护检修
def paragraph_13099 : Clause :=
  clause 13099 "2@13099" "485ec80d8214bf1a" [
    express .provider .possibility .user [.«定期或不定期维护检修»],
    express .provider .disclaimer .user [.«维护中止责任»] { required := [.«维护致收费服务在合理时间内中止», .«已提前通知»] }]

-- 违约 · 下列三项可独立引起即时处置及索赔
def paragraph_13188 : Clause :=
  clause 13188 "3@13188" "562b487d2cebf1a2" [] (reason := "下列三项可独立引起即时处置及索赔")

-- 注册 · 违反第七条账号义务时，平台有权立即中止或终止服务、要求赔偿损失
def paragraph_13230 : Clause :=
  clause 13230 "3(1)@13230" "3dd84c370e4fa37f" [
    express .provider .power .user [.«立即中止或终止服务», .«要求赔偿损失»]
      { required := [.«违反第七条账号义务»] }] (sources := [13188])

-- 欠费 · 使用收费网络服务未按规定付费时，平台有权立即中止或终止服务、要求赔偿损失
def paragraph_13255 : Clause :=
  clause 13255 "3(2)@13255" "1b6e9c86f883d88a" [
    express .provider .power .user [.«立即中止或终止服务», .«要求赔偿损失»]
      { required := [.«使用收费网络服务未按规定付费»] }] (sources := [13188])

-- 规范 · 违反第八条使用规范时，平台有权立即中止或终止服务、要求赔偿损失
def paragraph_13282 : Clause :=
  clause 13282 "3(3)@13282" "6328e18e8358595a" [
    express .provider .power .user [.«立即中止或终止服务», .«要求赔偿损失»]
      { required := [.«违反第八条使用规范»] }] (sources := [13188])

-- 安全 · 平台尽力采取合理物理电子管理措施尽力防泄漏毁损丢失
def paragraph_13319 : Clause :=
  clause 13319 "1@13319" "10687c20ac84810a" [
    express .provider .effort .user [.«采取合理物理电子管理措施尽力防泄漏毁损丢失»],
    express .provider .duty .user [.«依现有技术提供合理安全保障», .«严格管理相关人员»],
    express .user .advice .provider [.«保管相关信息»]]

-- 保管 · 用户应保管设备账号密码信息和内容
def paragraph_13515 : Clause :=
  clause 13515 "2@13515" "064491c9ec488052" [
    express .user .duty .provider [.«保管设备账号密码信息和内容»],
    express .user .liability .provider [.«承担丢失被盗删除存储失败责任»] { required := [.«自身原因所致»] }]

-- 隐私 · 具体条款另查
def paragraph_13599 : Clause :=
  clause 13599 "3@13599" "bb6b3dec410f37cc" [] (needs := ["钉钉隐私权政策@ADPZ"]) (reason := "具体条款另查")

-- 权属 · 排除权利人依法享有时，相关主体对应的效果为产品技术软件数据等知识产权及相关权利归钉钉或关联方
def paragraph_13627 : Clause :=
  clause 13627 "1@13627" "e62e14ab4f27569c" [
    express .group .effect .provider [.«产品技术软件数据等知识产权及相关权利归钉钉或关联方»] { excluded := [.«权利人依法享有»] }]

-- 权利行使 · 属前款平台权利，排除钉钉书面许可时，用户不得出租出借出售复制修改转载汇编发表出版、反向汇编编译等获取源代码
def paragraph_13782 : Clause :=
  clause 13782 "2@13782" "2babb087acb0c2f5" [
    express .user .ban .provider [.«出租出借出售复制修改转载汇编发表出版», .«反向汇编编译等获取源代码»]
      { required := [.«属前款平台权利»],
        excluded := [.«钉钉书面许可»] } (ways := [.direct, .allow])] (sources := [13627])

-- 标识 · 相关主体对应的效果为钉钉名称等标识属注册商标
def paragraph_13883 : Clause :=
  clause 13883 "3@13883" "250a8cd87656b54b" [
    express .group .effect .provider [.«钉钉名称等标识属注册商标»],
    express .anyone .ban .provider [.«展示使用处理钉钉标识», .«表示有权处理钉钉标识»] { excluded := [.«钉钉书面许可»] }]

-- 组件 · 平台对应的效果为产品服务技术程序组件及名称知识产权归钉钉或权利人
def paragraph_14054 : Clause :=
  clause 14054 "4@14054" "cddd40b0d64228e7" [
    express .provider .effect .user [.«产品服务技术程序组件及名称知识产权归钉钉或权利人»]]

-- 宣传 · 仅表明客户或合作伙伴关系时，平台可宣传使用名称商标标识
def paragraph_14117 : Clause :=
  clause 14117 "5@14117" "be3fd816b7272c4b" [
    express .provider .permission .user [.«宣传使用名称商标标识»] { required := [.«仅表明客户或合作伙伴关系»] }]

-- 开源 · 平台对应的效果为提供第三方开源软件信息列表
def paragraph_14172 : Clause :=
  clause 14172 "6@14172" "38827af40cd5a564" [
    express .provider .effect .user [.«提供第三方开源软件信息列表»],
    express .user .permission .provider [.«查看贡献者与代码»]] (needs := ["开源软件信息列表"])

-- 现状 · 平台对应的效果为按现状与可得状态提供
def paragraph_14214 : Clause :=
  clause 14214 "1@14214" "25094a1a0ecf61b6" [
    express .provider .effect .user [.«按现状与可得状态提供»],
    express .provider .noDuty .user [.«保证技术及信息有效准确可靠稳定完整及时»]]

-- 障碍 · 网络设备通讯电力故障或网络攻击或罢工骚乱火灾自然灾害战争或政府行为法院命令或第三方不作为时，平台声明免于承担因此不能或延迟服务数据丢失系统故障等后果
def paragraph_14284 : Clause :=
  clause 14284 "2@14284" "6633557a34a66a97" [
    express .provider .disclaimer .user [.«因此不能或延迟服务数据丢失系统故障等后果»]
      { alternatives := [.«网络设备通讯电力故障», .«网络攻击», .«罢工骚乱火灾自然灾害战争», .«政府行为法院命令或第三方不作为»] }]

-- 间接 · 间接损害时，平台声明免于承担可预见与否的各类间接损害
def paragraph_14412 : Clause :=
  clause 14412 "3@14412" "031e258ad3103ce0" [
    express .provider .disclaimer .user [.«可预见与否的各类间接损害»] { required := [.«间接损害»] }]

-- 信息 · 用户可能分享信息资料被复制转载或另用
def paragraph_14472 : Clause :=
  clause 14472 "4@14472" "498b282d9edf12c4" [
    express .user .possibility .provider [.«分享信息资料被复制转载或另用»],
    express .user .liability .provider [.«自担分享资料被另用风险»],
    express .provider .disclaimer .user [.«分享资料被另用责任»]]

-- 处置 · 充分性以举报与属实两种阅读分别评估
def paragraph_14585 : Clause :=
  clause 14585 "1@14585" "1879916f96e36455" [
    express .provider .power .user [.«不经通知删除屏蔽限制暂停终止账号与服务或追责»]
      { alternatives := [.«发现违约», .«收到违约举报»] } (reading := .reportSuffices),
    express .provider .power .user [.«不经通知删除屏蔽限制暂停终止账号与服务或追责»]
      { required := [.«违约属实»],
        alternatives := [.«发现违约», .«收到违约举报»] } (reading := .violationRequired)]

-- 赔偿 · 用户信息或功能使用违约或侵权所致，第三人向公司或关联方索赔或公司或关联方损失时，用户应足额赔偿含合理律师费
def paragraph_14695 : Clause :=
  clause 14695 "2@14695" "8a5a727d24bd2273" [
    express .user .duty .group [.«足额赔偿含合理律师费»]
      { required := [.«用户信息或功能使用违约或侵权所致»],
        alternatives := [.«第三人向公司或关联方索赔», .«公司或关联方损失»] }]

-- 发出 · 七日内不等于精确第七日
def paragraph_14833 : Clause :=
  clause 14833 "1@14833" "661cb92cba8979a4" [
    express .provider .permission .user [.«邮件公告个人提示短信等通知»],
    express .provider .effect .user [.«发送日起七天内视为送达或生效»] { required := [.«平台已发出通知»] }]

-- 送达 · 向钉钉发送通知时，用户应以正式公布或第十九条告知或认可的方式送达
def paragraph_14906 : Clause :=
  clause 14906 "2@14906" "8398d71748f4b0a4" [
    express .user .duty .provider [.«以正式公布或第十九条告知或认可的方式送达»]
      { required := [.«向钉钉发送通知»] }]
    (needs := ["第十九条"])

-- 争议 · 双方对应的效果为适用中华人民共和国法律法规排除冲突法、签订地有管辖权的人民法院管辖
def paragraph_15012 : Clause :=
  clause 15012 "1@15012" "b25277fb119db1d3" [
    express .parties .effect .provider [.«适用中华人民共和国法律法规排除冲突法», .«签订地有管辖权的人民法院管辖»]] (sources := [1828])

-- 分割 · 条款无效或条款不可执行时，双方对应的效果为其余条款仍有效
def paragraph_15088 : Clause :=
  clause 15088 "2@15088" "6707dda739fa8f45" [
    express .parties .effect .provider [.«其余条款仍有效»] { alternatives := [.«条款无效», .«条款不可执行»] }]

-- 弃权 · 已就过失或违约弃权时，平台对应的效果为不代表放弃以后同类行为权利
def paragraph_15124 : Clause :=
  clause 15124 "3@15124" "586d15967746d53e" [
    express .provider .effect .user [.«不代表放弃以后同类行为权利»] { required := [.«已就过失或违约弃权»] }]

-- 整合 · 同一事项且双方此前有约定时，平台适用顺序为本协议取代此前同事项约定
def paragraph_15192 : Clause :=
  clause 15192 "4@15192" "57f62e3d10791c2e" [
    express .provider .priority .user [.«本协议取代此前同事项约定»]
      { required := [.«同一事项», .«双方此前有约定»] }
      (takesPriority := ["此前口头书面协议及沟通"])]
    (needs := ["此前口头书面协议及沟通"])

-- 转让 · 平台有权自主制定经营策略
def paragraph_15235 : Clause :=
  clause 15235 "5@15235" "43f4a22fe7dc829f" [
    express .provider .power .user [.«自主制定经营策略»],
    express .provider .power .user [.«向关联公司一并转让全部权义»] { required := [.«根据业务调整»] },
    express .provider .duty .user [.«依约通知»] { required := [.«已转让权义»] }]

-- 联系 · 用户可通过客户端或服务人员和热线咨询
def paragraph_15315 : Clause :=
  clause 15315 "@15315" "7b8030907d881335" [
    express .user .permission .provider [.«通过客户端或服务人员和热线咨询»]]

-- 邮件 · 用户可向列明地址发邮件
def paragraph_15378 : Clause :=
  clause 15378 "@15378" "6c55286a963281e7" [
    express .user .permission .provider [.«向列明地址发邮件»]]

-- 收件人 · 钉钉中国
def paragraph_15407 : Clause :=
  clause 15407 "@15407" "72b9e755b8ba7037" [] (sources := [15378]) (reason := "钉钉中国")

-- 部门 · 用户运营中心
def paragraph_15422 : Clause :=
  clause 15422 "@15422" "dff86238931909b0" [] (sources := [15378]) (reason := "用户运营中心")

-- 邮箱 · 以本单元列出邮箱为准
def paragraph_15436 : Clause :=
  clause 15436 "@15436" "367e047c3d22f470" [] (sources := [15378]) (reason := "以本单元列出邮箱为准")

-- 地址 · 杭州余杭法务服务台
def paragraph_15470 : Clause :=
  clause 15470 "@15470" "1cffc475b4437bca" [] (sources := [15378]) (reason := "杭州余杭法务服务台")

def agreement : Agreement where
  version := "alibaba-dingtalk-notesservices-cn-3442823baa98bc41"
  operator := "钉钉（中国）信息技术有限公司、钉钉科技有限公司及分项服务提供者。听记规则所引入口，按本页第六条区分软件更新和协议变更"
  clauses := [
    paragraph_58, paragraph_71, paragraph_186, paragraph_336,
    paragraph_390, paragraph_475, paragraph_679, paragraph_804,
    paragraph_1022, paragraph_1169, paragraph_1292, paragraph_1465,
    paragraph_1690, paragraph_1828, paragraph_1924, paragraph_1965,
    paragraph_2093, paragraph_2222, paragraph_2401, paragraph_2561,
    paragraph_2788, paragraph_2956, paragraph_3084, paragraph_3149,
    paragraph_3251, paragraph_3333, paragraph_3367, paragraph_3389,
    paragraph_3451, paragraph_3514, paragraph_3568, paragraph_3625,
    paragraph_3683, paragraph_3814, paragraph_3845, paragraph_3890,
    paragraph_4101, paragraph_4151, paragraph_4254, paragraph_4432,
    paragraph_4509, paragraph_4587, paragraph_4650, paragraph_4867,
    paragraph_5118, paragraph_5214, paragraph_5239, paragraph_5384,
    paragraph_5453, paragraph_5622, paragraph_5729, paragraph_5768,
    paragraph_5921, paragraph_6022, paragraph_6130, paragraph_6581,
    paragraph_6665, paragraph_6761, paragraph_6859, paragraph_6935,
    paragraph_7014, paragraph_7092, paragraph_7097, paragraph_7126,
    paragraph_7164, paragraph_7220, paragraph_7275, paragraph_7376,
    paragraph_7428, paragraph_7643, paragraph_7675, paragraph_7886,
    paragraph_8154, paragraph_8298, paragraph_8468, paragraph_8606,
    paragraph_8732, paragraph_8874, paragraph_8958, paragraph_8971,
    paragraph_9033, paragraph_9077, paragraph_9136, paragraph_9215,
    paragraph_9345, paragraph_9375, paragraph_9493, paragraph_9677,
    paragraph_9830, paragraph_9929, paragraph_10009, paragraph_10104,
    paragraph_10149, paragraph_10197, paragraph_10214, paragraph_10246,
    paragraph_10260, paragraph_10316, paragraph_10349, paragraph_10372,
    paragraph_10415, paragraph_10436, paragraph_10466, paragraph_10497,
    paragraph_10566, paragraph_10608, paragraph_10667, paragraph_10693,
    paragraph_10743, paragraph_10810, paragraph_10864, paragraph_10893,
    paragraph_10912, paragraph_10989, paragraph_11043, paragraph_11124,
    paragraph_11180, paragraph_11226, paragraph_11259, paragraph_11284,
    paragraph_11306, paragraph_11328, paragraph_11359, paragraph_11393,
    paragraph_11421, paragraph_11474, paragraph_11519, paragraph_11593,
    paragraph_11661, paragraph_11768, paragraph_11894, paragraph_11971,
    paragraph_12087, paragraph_12142, paragraph_12226, paragraph_12263,
    paragraph_12381, paragraph_12434, paragraph_12489, paragraph_12687,
    paragraph_12760, paragraph_12835, paragraph_13012, paragraph_13099,
    paragraph_13188, paragraph_13230, paragraph_13255, paragraph_13282,
    paragraph_13319, paragraph_13515, paragraph_13599, paragraph_13627,
    paragraph_13782, paragraph_13883, paragraph_14054, paragraph_14117,
    paragraph_14172, paragraph_14214, paragraph_14284, paragraph_14412,
    paragraph_14472, paragraph_14585, paragraph_14695, paragraph_14833,
    paragraph_14906, paragraph_15012, paragraph_15088, paragraph_15124,
    paragraph_15192, paragraph_15235, paragraph_15315, paragraph_15378,
    paragraph_15407, paragraph_15422, paragraph_15436, paragraph_15470]

end Lean4Terms.Corporations.Alibaba.DingTalk.CN.NotesServices.Effective20240703H3442823b
