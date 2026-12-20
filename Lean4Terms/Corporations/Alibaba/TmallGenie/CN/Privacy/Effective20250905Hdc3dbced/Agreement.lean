import Lean4Terms.Domains.Terms.Agreement

namespace Lean4Terms.Corporations.Alibaba.TmallGenie.CN.Privacy.Effective20250905Hdc3dbced

open Lean4Terms.Agreements

-- 摘要 · 用户可选择摘要或全文并联系咨询
def paragraph_50 : Clause :=
  clause 50 "@50" "0cd4e915d3766466" [
    express .user .permission .provider [.«选择摘要或全文并联系咨询»],
    express .provider .duty .user [.«尽快回应解答»] { required := [.«收到政策疑问»] }]

-- 入口 · 摘要另页
def paragraph_189 : Clause :=
  clause 189 "@189" "0fd7826f78b8f138" [] (needs := ["隐私摘要"]) (reason := "摘要另页")

-- 更新 · 调整措辞，可查旧版
def paragraph_209 : Clause :=
  clause 209 "@209" "d600ad8b618646bb" [] (needs := ["历史版本"]) (reason := "调整措辞，可查旧版")

-- 安全 · 平台应依法采取保护措施
def paragraph_284 : Clause :=
  clause 284 "@284" "57ab4b4561179357" [
    express .provider .duty .user [.«依法采取保护措施»],
    express .provider .effort .user [.«使信息安全可控»]]

-- 品牌 · 平台对应的效果为涵盖精灵哇哦未来精灵妙物等系列及生态设备内置助手
def paragraph_400 : Clause :=
  clause 400 "@400" "948e06afe338e97b" [
    express .provider .effect .user [.«涵盖精灵哇哦未来精灵妙物等系列及生态设备内置助手»]]

-- 特定 · 平台可能因设备版本功能信息不同另有特别政策
def paragraph_724 : Clause :=
  clause 724 "@724" "7682d36edb5de87a" [
    express .provider .possibility .user [.«因设备版本功能信息不同另有特别政策»],
    express .parties .effect .provider [.«相应条文不适用»]
      { required := [.«车机等设备无该功能»] }]
    (needs := ["特别隐私政策"])

-- 外部 · 第三方产品服务时，双方对应的效果为第三方另供服务不适用、适用相应提供方隐私政策
def paragraph_920 : Clause :=
  clause 920 "@920" "c57d47bffb692388" [
    express .parties .effect .provider [.«第三方另供服务不适用», .«适用相应提供方隐私政策»]
      { required := [.«第三方产品服务»] }]
    (needs := ["第三方隐私政策"])

-- 共用 · 家庭或非本人使用时，用户应保证家庭成员或其他用户知悉并同意本政策
def paragraph_1113 : Clause :=
  clause 1113 "@1113" "e77e33be11cfe943" [
    express .user .duty .provider [.«保证家庭成员或其他用户知悉并同意本政策»] { required := [.«家庭或非本人使用»] }]

-- 提示 · 用户应使用前重点阅读理解同意
def paragraph_1177 : Clause :=
  clause 1177 "@1177" "d0464feb69eaa08f" [
    express .user .duty .provider [.«使用前重点阅读理解同意»],
    express .provider .duty .user [.«即时告知或更新说明处理目的范围方式»] { required := [.«特定场景»] },
    express .parties .effect .provider [.«即时告知及更新说明同效»],
    express .user .permission .provider [.«咨询政策»]] (needs := ["第一部分第八条"])

-- 儿童 · 儿童使用时，监护人应阅读理解同意儿童规则后再用
def paragraph_1404 : Clause :=
  clause 1404 "@1404" "3118fe53e04d80d2" [
    express .guardian .duty .provider [.«阅读理解同意儿童规则后再用»]
      { required := [.«儿童使用»] }]
    (needs := ["儿童个人信息保护规则及监护人须知"])

-- 单项 · 双方对应的效果为单项处理规则为组成部分
def paragraph_1479 : Clause :=
  clause 1479 "@1479" "0d8cab33a148242f" [
    express .parties .effect .provider [.«单项处理规则为组成部分»],
    express .parties .priority .provider [.«信息处理»]
      { required := [.«规则不一致»] }
      (takesPriority := ["单项处理规则"]),
    express .parties .priority .provider [.«信息处理»]
      { required := [.«单项未约定»] }
      (takesPriority := ["本政策"])]
    (needs := ["单项处理规则", "本政策"])

-- 单独同意 · 用户可联系咨询
def paragraph_1591 : Clause :=
  clause 1591 "@1591" "06d3b1a1ffe9cfa9" [
    express .user .permission .provider [.«联系咨询»],
    express .user .effect .provider [.«同意必要信息采集使用», .«未据此单独同意开启或处理非必要信息»] { required := [.«同意政策»] },
    express .provider .duty .user [.«依使用单独征求同意»]
      { alternatives := [.«开启相关功能», .«处理非必要信息», .«处理敏感信息»] }]

-- 结构 · 用户应区分硬件语音助手客户端和第三方服务的处理规则
def paragraph_1765 : Clause :=
  clause 1765 "@1765" "08bddec294f59679" [
    express .user .duty .provider [.«区分硬件语音助手客户端和第三方服务的处理规则»]]

-- 产品 · 平台对应的效果为包括各品牌设备连接控制语音服务及其他领域技能与应用
def paragraph_3024 : Clause :=
  clause 3024 "@3024" "01ccbad6c9d89c62" [
    express .provider .effect .user [.«包括各品牌设备连接控制语音服务及其他领域技能与应用»]] (sources := [400])

-- 物联 · 平台对应的效果为指内置精灵语音助手系统的生态智能设备
def paragraph_3380 : Clause :=
  clause 3380 "@3380" "045f18be677a566b" [
    express .provider .effect .user [.«指内置精灵语音助手系统的生态智能设备»]]

-- 经营者 · 浙江艾克斯精灵人工智能科技有限公司及其关联公司
def paragraph_3450 : Clause :=
  clause 3450 "@3450" "5fc3bc8e4a2faea5" [] (reason := "浙江艾克斯精灵人工智能科技有限公司及其关联公司")

-- 关联 · 相关主体对应的效果为按集团最新年报所披露的天猫关联公司含天猫技术及供应链公司
def paragraph_3526 : Clause :=
  clause 3526 "@3526" "5f44193ed49820b9" [
    express .group .effect .provider [.«按集团最新年报所披露的天猫关联公司含天猫技术及供应链公司»]] (needs := ["阿里巴巴集团最新年报"])

-- 信息 · 平台对应的效果为个人信息含已识别可识别自然人信息不含匿名化
def paragraph_3670 : Clause :=
  clause 3670 "@3670" "5782f73551bde8f0" [
    express .provider .effect .user [.«个人信息含已识别可识别自然人信息不含匿名化»]]

-- 设备 · 使用产品服务时，平台对应的效果为自动记录设备型号标识列表传感器剪切板等
def paragraph_3723 : Clause :=
  clause 3723 "@3723" "5298daa838a2c3be" [
    express .provider .effect .user [.«自动记录设备型号标识列表传感器剪切板等»] { required := [.«使用产品服务»] },
    express .provider .priority .user [.«具体设备项目»]
      (takesPriority := ["产品实际采集"])]
    (needs := ["产品实际采集"])

-- 日志 · 使用产品服务时，平台对应的效果为自动记录语音浏览搜索反馈及网络时间等为服务日志
def paragraph_3936 : Clause :=
  clause 3936 "@3936" "75d3fed25dd9476c" [
    express .provider .effect .user [.«自动记录语音浏览搜索反馈及网络时间等为服务日志»] { required := [.«使用产品服务»] }]

-- 敏感 · 平台对应的效果为敏感含证件手机生物账户财产轨迹交易及十四岁含以下信息
def paragraph_4069 : Clause :=
  clause 4069 "@4069" "e72b5854562cc353" [
    express .provider .effect .user [.«敏感含证件手机生物账户财产轨迹交易及十四岁含以下信息»],
    express .provider .duty .user [.«加粗标识具体敏感项»]]

-- 系统 · 平台对应的效果为系统日志范围广于服务日志供调试
def paragraph_4171 : Clause :=
  clause 4171 "@4171" "f2e22b1b96f5dc8c" [
    express .provider .effect .user [.«系统日志范围广于服务日志供调试»],
    express .provider .possibility .user [.«含通讯录号码等敏感个人信息»] { required := [.«系统日志»] }]

-- 画像 · 平台对应的效果为设备和服务日志形成群体画像称不识别个体
def paragraph_4315 : Clause :=
  clause 4315 "@4315" "dc4ab5d0b30708bc" [
    express .provider .effect .user [.«设备和服务日志形成群体画像称不识别个体»],
    express .provider .possibility .user [.«用于个性化推荐»] { required := [.«使用群体画像»] }]

-- 删除 · 平台对应的效果为删除指日常业务系统不可检索访问
def paragraph_4499 : Clause :=
  clause 4499 "@4499" "5ddbd4d1a1653f53" [
    express .provider .effect .user [.«删除指日常业务系统不可检索访问»]]

-- 儿童 · 不满十四岁时，未成年人对应的效果为属儿童
def paragraph_4550 : Clause :=
  clause 4550 "@4550" "7b959f786b5a8b76" [
    express .minor .effect .provider [.«属儿童»] { required := [.«不满十四岁»] }]

-- 去标识 · 平台对应的效果为去标识化不借额外信息无法识别
def paragraph_4567 : Clause :=
  clause 4567 "@4567" "8f19dcfddcc98b50" [
    express .provider .effect .user [.«去标识化不借额外信息无法识别»]]

-- 匿名 · 平台对应的效果为匿名化无法识别且不能复原
def paragraph_4610 : Clause :=
  clause 4610 "@4610" "4fcfb4e13509efbc" [
    express .provider .effect .user [.«匿名化无法识别且不能复原»]]

-- 设备 · 终端类型引文
def paragraph_4642 : Clause :=
  clause 4642 "@4642" "72afcf961f41556e" [] (reason := "终端类型引文")

-- 举例 · 设备含X、V、方糖、IN糖和CC等系列
def paragraph_4658 : Clause :=
  clause 4658 "@4658" "6abfe3617f20eb88" [] (reason := "设备含X、V、方糖、IN糖和CC等系列")

-- 分类 · 必要与可选
def paragraph_4766 : Clause :=
  clause 4766 "@4766" "09817036609b655d" [] (reason := "必要与可选")

-- 必要 · 实现基本功能或履行法定义务时，用户应授权收集使用必要信息
def paragraph_4820 : Clause :=
  clause 4820 "@4820" "76578839763c23fc" [
    express .user .duty .provider [.«授权收集使用必要信息»] { alternatives := [.«实现基本功能», .«履行法定义务»] },
    express .user .effect .provider [.«无法正常使用»] { required := [.«拒供必要信息»] }] (sources := [4766])

-- 可选 · 用户可选择授权采集使用
def paragraph_4913 : Clause :=
  clause 4913 "@4913" "b4adf5d1f371bde4" [
    express .user .permission .provider [.«选择授权采集使用»],
    express .user .effect .provider [.«相应功能效果受限而基本不受影响»]
      { required := [.«拒供可选信息»] }] (sources := [4766])

-- 确认 · 功能差异引文
def paragraph_5012 : Clause :=
  clause 5012 "@5012" "a9da241e71987ed3" [] (reason := "功能差异引文")

-- 差异 · 平台适用顺序为基本功能与信息范围
def paragraph_5020 : Clause :=
  clause 5020 "1" "272600f21c8b0bb2" [
    express .provider .priority .user [.«基本功能与信息范围»]
      (takesPriority := ["具体产品服务功能"])] (sources := [5012])
    (needs := ["具体产品服务功能"])

-- 变化 · 平台可能新增功能需新信息或变更目的方式
def paragraph_5134 : Clause :=
  clause 5134 "2" "028e264708d4bab1" [
    express .provider .possibility .user [.«新增功能需新信息或变更目的方式»],
    express .provider .duty .user [.«另行说明目的范围方式并提供自主选择», .«明示同意后方收用»]
      { required := [.«新增信息或变更目的方式»] },
    express .user .permission .provider [.«联系咨询»],
    express .provider .duty .user [.«尽快解答»] { required := [.«收到咨询»] }] (sources := [5012])

-- 范围 · 下列功能涉及个人信息
def paragraph_5350 : Clause :=
  clause 5350 "2@5350" "95cffc554cf2ee9a" [] (reason := "下列功能涉及个人信息")

-- 登录 · 用户可使用淘宝账户登录
def paragraph_5394 : Clause :=
  clause 5394 "@5394" "907ef450bf05484d" [
    express .user .permission .provider [.«使用淘宝账户登录»],
    express .user .duty .provider [.«先创建淘宝号并登录客户端绑定设备»] { required := [.«使用对应服务»] },
    express .provider .possibility .user [.«获取淘宝头像昵称手机号等»]
      { required := [.«提供淘宝平台商品服务»] }]
    (needs := ["淘宝相关服务"])

-- 手机 · 用户对应的效果为沿用淘宝用户名头像
def paragraph_5681 : Clause :=
  clause 5681 "@5681" "e9d4bec33b517eef" [
    express .user .effect .provider [.«沿用淘宝用户名头像»],
    express .user .duty .provider [.«绑定手机»] { required := [.«精灵首次登录»], excluded := [.«淘宝已绑手机»] },
    express .user .noDuty .provider [.«重复绑定手机»] { required := [.«精灵首次登录», .«淘宝已绑手机»] },
    express .provider .permission .user [.«取得淘宝绑定手机号»] { required := [.«淘宝已绑手机»] },
    express .provider .possibility .user [.«校验身份»],
    express .provider .permission .user [.«向支付宝取必要认证资料»]
      { required := [.«依法需确认身份»] }]
    (needs := ["淘宝网隐私权政策"])

-- 配网 · 首次联网或更换网络时，用户应登录后依引导配网
def paragraph_5999 : Clause :=
  clause 5999 "@5999" "2c555f29aa126d04" [
    express .user .duty .provider [.«登录后依引导配网»] { alternatives := [.«首次联网», .«更换网络»] },
    express .provider .duty .user [.«请求位置权限获取无线网络名», .«记录所选网络和输入密码»] { required := [.«设备配网»] },
    express .provider .effect .user [.«无法配网提供设备服务»] { required := [.«拒绝提供配网信息»] }]

-- 风险 · 平台对应的效果为经安全组件收集设备服务日志电话状态
def paragraph_6221 : Clause :=
  clause 6221 "@6221" "76cfedeb98b14675" [
    express .provider .effect .user [.«经安全组件收集设备服务日志电话状态»],
    express .provider .possibility .user [.«整合账户交互及获权依法共享信息», .«后台取设备标识»] { required := [.«风险核验»] },
    express .provider .effect .user [.«读设备识别码或广告标识»] { required := [.«开启电话状态权限»] },
    express .provider .duty .user [.«依法记录审计分析处置»]]

-- 日志 · 识别异常或优化适配展示搜索时，平台可能自动收集设备及服务日志存为网络日志
def paragraph_6609 : Clause :=
  clause 6609 "@6609" "5aadc21cb948d679" [
    express .provider .possibility .user [.«自动收集设备及服务日志存为网络日志»]
      { alternatives := [.«识别异常», .«优化适配展示搜索»] }]

-- 故障 · 定位修复问题时，平台可能记录分析频次崩溃故障性能等
def paragraph_6716 : Clause :=
  clause 6716 "@6716" "77152c88080074af" [
    express .provider .possibility .user [.«记录分析频次崩溃故障性能等»] { required := [.«定位修复问题»] }]

-- 结合 · 平台对应的效果为单独设备和服务日志称不能识别
def paragraph_6838 : Clause :=
  clause 6838 "@6838" "36c04923492b24d2" [
    express .provider .effect .user [.«单独设备和服务日志称不能识别»],
    express .provider .effect .user [.«结合识别期间作为个人信息处理»] { required := [.«结合识别或与个人信息共用»] },
    express .provider .duty .user [.«匿名化或去标识化»]
      { required := [.«结合识别或与个人信息共用»],
        excluded := [.«用户授权», .«法规另定»] }]

-- 系统 · 排除明确授权时，平台不得主动收集系统日志
def paragraph_6980 : Clause :=
  clause 6980 "@6980" "89849adffbbc848d" [
    express .provider .ban .user [.«主动收集系统日志»] { excluded := [.«明确授权»] },
    express .provider .ban .user [.«主动收集系统日志»] { excluded := [.«确认上传»] },
    express .provider .permission .user [.«发起上传申请»] { required := [.«设备故障», .«开发调试需要»] },
    express .user .permission .provider [.«评估后主动上传»] { required := [.«收到申请»] },
    express .provider .duty .user [.«二十四小时内删除系统日志»] { required := [.«调试完成», .«排除故障»] }]

-- 两类 · 交易提供者分流
def paragraph_7121 : Clause :=
  clause 7121 "@7121" "8ff566ec971d3ba9" [] (reason := "交易提供者分流")

-- 商城 · 平台对应的效果为由精灵服务方运营商城
def paragraph_7143 : Clause :=
  clause 7143 "1)" "d275dea3d9b93fe6" [
    express .provider .effect .user [.«由精灵服务方运营商城»]] (sources := [7121])

-- 淘宝 · 第三方对应的效果为淘宝提供淘宝平台服务
def paragraph_7169 : Clause :=
  clause 7169 "2)" "e36c5a14d7110188" [
    express .external .effect .provider [.«淘宝提供淘宝平台服务»]] (sources := [7121])

-- 版本 · “以上”按含本版为主，也测试不含本版。语音购、内容与会员另走淘宝
def paragraph_7186 : Clause :=
  clause 7186 "2)@7186" "bbf95f51127ef968" [
    express .provider .effect .user [.«商城由精灵提供»]
      { required := [.«客户端商城»],
        excluded := [.«语音购», .«内容消费», .«会员权益消费»],
        alternatives := [.«安卓至少七点四点七», .«苹果至少七点四点五»] } (reading := .thresholdInclusive),
    express .provider .effect .user [.«商城由精灵提供»]
      { required := [.«客户端商城»],
        excluded := [.«语音购», .«内容消费», .«会员权益消费»],
        alternatives := [.«安卓高于七点四点七», .«苹果高于七点四点五»] } (reading := .thresholdStrict),
    express .external .effect .provider [.«交易由淘宝提供»]
      { required := [.«客户端商城»],
        excluded := [.«安卓至少七点四点七», .«苹果至少七点四点五»] } (reading := .thresholdInclusive),
    express .external .effect .provider [.«交易由淘宝提供»]
      { required := [.«客户端商城»],
        excluded := [.«安卓高于七点四点七», .«苹果高于七点四点五»] } (reading := .thresholdStrict),
    express .external .effect .provider [.«交易由淘宝提供»]
      { alternatives := [.«语音购», .«内容消费», .«会员权益消费»] }] (sources := [7143, 7169])
    (needs := ["商城隐私政策@ATJMP"])

-- 绑定 · 明确授权时，平台可能获取绑定第三方账户实现权益互通
def paragraph_7339 : Clause :=
  clause 7339 "2)@7339" "9e605f4749de641e" [
    express .provider .possibility .user [.«获取绑定第三方账户实现权益互通»] { required := [.«明确授权»] },
    express .provider .duty .user [.«绑定中说明获取共享项目», .«仅按授权使用»] { required := [.«第三方账户绑定»] }]

-- 画像 · 个性化展示搜索推送时，平台对应的效果为从设备和日志提取偏好生成画像
def paragraph_7483 : Clause :=
  clause 7483 "@7483" "f8781d6b4d34e69a" [
    express .provider .effect .user [.«从设备和日志提取偏好生成画像»] { required := [.«个性化展示搜索推送»] },
    express .provider .effect .user [.«标注家庭身份»] { required := [.«明确授权», .«主动录入声纹或面部»] },
    express .provider .effect .user [.«在应用设备展示推送含广告»] { alternatives := [.«有群体画像», .«有家庭标签»] }]

-- 关闭 · 使用信息服务时，平台应提供通用排序
def paragraph_7705 : Clause :=
  clause 7705 "@7705" "8e168060fb58673a" [
    express .provider .duty .user [.«提供通用排序»] { required := [.«使用信息服务»] },
    express .provider .effect .user [.«不再按兴趣习惯推荐»] { required := [.«关闭个性化推荐»] },
    express .user .permission .provider [.«联系客服删除»] { required := [.«关闭个性化推荐»] },
    express .provider .duty .user [.«联系技术人员删除相关信息»] { required := [.«关闭个性化推荐», .«提出删除请求»] }]

-- 广告 · 推荐个性化广告时，平台可能收用移动广告标识符
def paragraph_7882 : Clause :=
  clause 7882 "@7882" "5e508546fa48b2ef" [
    express .provider .possibility .user [.«收用移动广告标识符»] { required := [.«推荐个性化广告»] },
    express .user .permission .provider [.«系统限制广告跟踪关闭标识获取»]]

-- 退订 · 不愿接收时，用户可按短信提示或其他途径退广告
def paragraph_8015 : Clause :=
  clause 8015 "@8015" "6e49debb3652038f" [
    express .user .permission .provider [.«按短信提示或其他途径退广告»] { required := [.«不愿接收»] }]

-- 儿童 · 儿童手表内置定制服务时，平台对应的效果为未设个性化推荐广告
def paragraph_8083 : Clause :=
  clause 8083 "@8083" "e14ea22a54bae6cc" [
    express .provider .effect .user [.«未设个性化推荐广告»] { required := [.«儿童手表内置定制服务»] }]

-- 跨端 · 提供一致服务时，平台可能关联汇聚各设备信息和账号
def paragraph_8151 : Clause :=
  clause 8151 "@8151" "692f611d10ea2d50" [
    express .provider .possibility .user [.«关联汇聚各设备信息和账号»] { required := [.«提供一致服务»] }]

-- 融合 · 同业务实体控制且安全管理水平不变且体验一致目的时，平台可能汇聚不同产品信息并加工标签用于相关服务
def paragraph_8250 : Clause :=
  clause 8250 "@8250" "12f5ba7b1071c3d3" [
    express .provider .possibility .user [.«汇聚不同产品信息并加工标签用于相关服务»]
      { required := [.«同业务实体控制», .«安全管理水平不变», .«体验一致目的»] },
    express .provider .duty .user [.«排除直接识别信息并确保安全»] { required := [.«汇聚融合»] }]

-- 优化 · 平台对应的效果为改进优化上述功能使用前述信息
def paragraph_8457 : Clause :=
  clause 8457 "@8457" "b59ac06c3d2fe578" [
    express .provider .effect .user [.«改进优化上述功能使用前述信息»]] (sources := [7483])

-- 营销 · 平台可能发送验证服务调研或商业信息
def paragraph_8502 : Clause :=
  clause 8502 "@8502" "66ddc1ca37223e4a" [
    express .provider .possibility .user [.«发送验证服务调研或商业信息»],
    express .user .permission .provider [.«短信邮件或客服退订商业信息»] { required := [.«不愿接收»] },
    express .user .permission .provider [.«经弹窗关闭推送»]]

-- 推送 · 平台对应的效果为使用自启动及关联启动并经通讯消息推送
def paragraph_8765 : Clause :=
  clause 8765 "@8765" "b8ac1eef6d24a8e3" [
    express .provider .effect .user [.«使用自启动及关联启动并经通讯消息推送»],
    express .provider .permission .user [.«通过音箱推送»] { required := [.«用户自主设置»] },
    express .user .permission .provider [.«在设备权限或消息设置调整»]]

-- 客服 · 联系平台或提出服务争议申请时，用户应提供必要身份核验信息
def paragraph_8958 : Clause :=
  clause 8958 "@8958" "a6f493ca75abb6e5" [
    express .user .duty .provider [.«提供必要身份核验信息»] { alternatives := [.«联系平台», .«提出服务争议申请»] }]

-- 订单 · 客服沟通时，平台可能保存通信通话账号订单证明联系信息
def paragraph_9026 : Clause :=
  clause 9026 "@9026" "98e150819cb51739" [
    express .provider .possibility .user [.«保存通信通话账号订单证明联系信息»] { required := [.«客服沟通»] },
    express .provider .effect .user [.«使用账号订单资料»] { required := [.«就具体订单咨询投诉建议»] },
    express .user .duty .provider [.«提供抬头税号及收件邮箱»] { required := [.«需开发票»] }]

-- 改进 · 提供改进服务合理需要时，平台可能使用客服及问卷等信息
def paragraph_9204 : Clause :=
  clause 9204 "@9204" "c61e4182d0271807" [
    express .provider .possibility .user [.«使用客服及问卷等信息»] { required := [.«提供改进服务合理需要»] }]

-- 智能客服 · 退出训练路径仅见占位，区别同轮上下文
def paragraph_9277 : Clause :=
  clause 9277 "@9277" "0e27811a26edbe04" [
    express .provider .effect .user [.«用深度学习问答语音客服并依记录改进»],
    express .provider .duty .user [.«沟通记录及内容去标识化», .«服务期间显著提示»] { required := [.«使用智能客服»] },
    express .provider .effect .user [.«用沟通记录内容训练客服模型»]
      { required := [.«沟通记录去标识化», .«不能识别身份»],
        excluded := [.«关闭客服训练开关»] },
    express .user .permission .provider [.«关闭客服训练开关»],
    express .provider .duty .user [.«停用上述信息训练»] { required := [.«关闭客服训练开关»] },
    express .provider .possibility .user [.«同轮用上下文回答»]
      { required := [.«同轮对话»] }]
    (needs := ["训练开关路径待核"])

-- 标识 · 使用服务时，平台可能发送Cookie等保障安全效率排查故障
def paragraph_9543 : Clause :=
  clause 9543 "@9543" "144caa2217f95b00" [
    express .provider .possibility .user [.«发送Cookie等保障安全效率排查故障»] { required := [.«使用服务»] },
    express .provider .ban .user [.«用于政策外目的»] { required := [.«使用Cookie»] }]

-- 管理 · 用户可管理删除浏览器及软件Cookie
def paragraph_9744 : Clause :=
  clause 9744 "@9744" "14f7d15189bf3403" [
    express .user .permission .provider [.«管理删除浏览器及软件Cookie»],
    express .user .possibility .provider [.«所依赖功能不可用»] { required := [.«已清除Cookie»] }]

-- 他人 · 含其他用户个人信息时，用户应提供前确保合法授权
def paragraph_9878 : Clause :=
  clause 9878 "1@9878" "872aa6fc0b327906" [
    express .user .duty .provider [.«提供前确保合法授权»] { required := [.«含其他用户个人信息»] },
    express .user .duty .provider [.«发布提供前取得儿童监护人同意»] { required := [.«涉儿童信息»] },
    express .guardian .permission .provider [.«要求更正或删除»] { required := [.«涉儿童信息»] }]

-- 同意 · 未载明用途或改变原目的或主动向第三方获取时，平台应事先取得同意
def paragraph_10016 : Clause :=
  clause 10016 "2@10016" "b486ec3069281e06" [
    express .provider .duty .user [.«事先取得同意»] { alternatives := [.«未载明用途», .«改变原目的», .«主动向第三方获取»] }]

-- 训练 · 安全加密严格去标识化且无法重新识别时，平台对应的效果为用于机器学习训练分析辅助产品体验及商业决策
def paragraph_10093 : Clause :=
  clause 10093 "2@10093" "5c4e6f2707147ab1" [
    express .provider .effect .user [.«用于机器学习训练分析辅助产品体验及商业决策»]
      { required := [.«安全加密严格去标识化», .«无法重新识别»] }]
    (needs := ["算法说明@ATJA"])

-- 间接 · 间接取得个人信息时，平台应事前书面要求合法同意告知及来源承诺、安全加固且保护不低于自有标准
def paragraph_10231 : Clause :=
  clause 10231 "2@10231" "64e75ed56512ea4e" [
    express .provider .duty .user [.«事前书面要求合法同意告知及来源承诺», .«安全加固且保护不低于自有标准»]
      { required := [.«间接取得个人信息»] },
    express .provider .duty .user [.«要求提供前明确确认»] { required := [.«间接取得个人信息», .«涉及敏感信息»] },
    express .provider .duty .user [.«要求第三方担责»] { required := [.«第三方违规»] }]

-- 例外 · 下列免同意场景还可能不响应更正删除注销撤回索取
def paragraph_10490 : Clause :=
  clause 10490 "@10490" "be949ab1e97dc749" [] (reason := "下列免同意场景还可能不响应更正删除注销撤回索取")

-- 法定 · 履行法定职责义务必要时，平台无须对采集使用征同意
def paragraph_10566 : Clause :=
  clause 10566 "3(1)" "94b4b44e12653e08" [
    express .provider .noDuty .user [.«对采集使用征同意»] { required := [.«履行法定职责义务必要»] },
    express .provider .possibility .user [.«不响应权利请求»]
      { required := [.«履行法定职责义务必要»] }] (sources := [10490])

-- 合同 · 订立履行本人合同必要时，平台无须对采集使用征同意
def paragraph_10593 : Clause :=
  clause 10593 "3(2)" "8b367db3e1d49333" [
    express .provider .noDuty .user [.«对采集使用征同意»] { required := [.«订立履行本人合同必要»] },
    express .provider .possibility .user [.«不响应权利请求»]
      { required := [.«订立履行本人合同必要»] }] (sources := [10490])

-- 紧急 · 公共卫生应急必要或紧急保护人身财产必要时，平台无须对采集使用征同意
def paragraph_10618 : Clause :=
  clause 10618 "3(3)" "e2e61f635dbdf298" [
    express .provider .noDuty .user [.«对采集使用征同意»] { alternatives := [.«公共卫生应急必要», .«紧急保护人身财产必要»] },
    express .provider .possibility .user [.«不响应权利请求»]
      { alternatives := [.«公共卫生应急必要», .«紧急保护人身财产必要»] }] (sources := [10490])

-- 公开 · 依法合理处理自行或合法公开信息时，平台无须对采集使用征同意
def paragraph_10661 : Clause :=
  clause 10661 "3(4)" "ecc1c4be0a224b58" [
    express .provider .noDuty .user [.«对采集使用征同意»] { required := [.«依法合理处理自行或合法公开信息»] },
    express .provider .possibility .user [.«不响应权利请求»]
      { required := [.«依法合理处理自行或合法公开信息»] }] (sources := [10490])

-- 其他 · 其他法定免同意情况时，平台无须对采集使用征同意
def paragraph_10697 : Clause :=
  clause 10697 "3(5)" "71a08b7c5af51521" [
    express .provider .noDuty .user [.«对采集使用征同意»] { required := [.«其他法定免同意情况»] },
    express .provider .possibility .user [.«不响应权利请求»]
      { required := [.«其他法定免同意情况»] }] (sources := [10490])

-- 处理后 · 依适用法律，接收者不能重识别且不可复原或去标识研究统计预测用于改进布局合法决策等时，平台无须另行通知并获同意
def paragraph_10716 : Clause :=
  clause 10716 "@10716" "d324f03e36034a87" [
    express .provider .noDuty .user [.«另行通知并获同意»]
      { required := [.«依适用法律»],
        alternatives := [.«接收者不能重识别且不可复原», .«去标识研究统计预测用于改进布局合法决策等»] }]

-- 停运 · 停止运营时，平台应停止收集逐一通知或公告并删除或匿名化
def paragraph_10917 : Clause :=
  clause 10917 "4" "e367dd7bf4638e41" [
    express .provider .duty .user [.«停止收集逐一通知或公告并删除或匿名化»] { required := [.«停止运营»] },
    express .provider .duty .guardian [.«及时通知»] { required := [.«停止运营», .«涉及儿童»] }]

-- 新功能 · 处理规则尚未告知时，平台应另告场景目的种类方式取得同意或其他合法基础
def paragraph_11043 : Clause :=
  clause 11043 "5" "9f8b6a474f1b4d5e" [
    express .provider .duty .user [.«另告场景目的种类方式取得同意或其他合法基础»] { required := [.«处理规则尚未告知»] }]

-- 合作 · 合作信息处理原则
def paragraph_11205 : Clause :=
  clause 11205 "@11205" "82e0e25d711f1a5a" [] (reason := "合作信息处理原则")

-- 必要 · 合作处理时，相关主体应确保合法基础正当目的最小必要
def paragraph_11224 : Clause :=
  clause 11224 "1)@11224" "98a213177d816a7c" [
    express .group .duty .provider [.«确保合法基础正当目的最小必要»]
      { required := [.«合作处理»] }] (sources := [11205])

-- 知情 · 合作处理时，相关主体应尊重用户知情决定权
def paragraph_11276 : Clause :=
  clause 11276 "2)@11276" "97fbe054b9e8eecb" [
    express .group .duty .provider [.«尊重用户知情决定权»] { required := [.«合作处理»] }] (sources := [11205])

-- 安全 · 合作处理时，平台应安保并评估合作方目的能力要求遵守协议
def paragraph_11327 : Clause :=
  clause 11327 "3)" "08aa14d8f208b9d8" [
    express .provider .duty .user [.«安保并评估合作方目的能力要求遵守协议»]
      { required := [.«合作处理»] }] (sources := [11205])

-- 名单 · 用户被建议查看信息共享和组件清单
def paragraph_11415 : Clause :=
  clause 11415 "3)@11415" "5f5c685708912024" [
    express .user .advice .provider [.«查看信息共享和组件清单»]] (needs := ["信息共享及SDK信息收集使用清单"])

-- 范围 · 相关功能由其提供时，平台对应的效果为包括关联方及第三方
def paragraph_11522 : Clause :=
  clause 11522 "@11522" "6d34cbdf12d38eb5" [
    express .provider .effect .user [.«包括关联方及第三方»] { required := [.«相关功能由其提供»] }]

-- 委托 · 必要影响评估完成时，平台可能委托第三方
def paragraph_11576 : Clause :=
  clause 11576 "@11576" "19aed00bde7180a0" [
    express .provider .possibility .user [.«委托第三方»] { required := [.«必要影响评估完成»] },
    express .provider .duty .user [.«签委托协议或共守处理规则明确权义»] { required := [.«委托处理»] },
    express .external .duty .provider [.«限授权范围并保密安全»] { required := [.«委托处理»] },
    express .external .duty .user [.«单独征同意»] { required := [.«超委托用途»] }]

-- 共同 · 共同处理时，相关主体应依法签协议分配权义确保合规安全
def paragraph_11801 : Clause :=
  clause 11801 "@11801" "b2c3f2ddd5250b6e" [
    express .group .duty .provider [.«依法签协议分配权义确保合规安全»] { required := [.«共同处理»] }]

-- 支付物流 · 通过精灵商城时，平台适用顺序为购物支付物流处理
def paragraph_11906 : Clause :=
  clause 11906 "@11906" "c938ef4da942af78" [
    express .provider .priority .user [.«购物支付物流处理»]
      { required := [.«通过精灵商城»] }
      (takesPriority := ["商城隐私政策@ATJMP"]),
    express .provider .priority .user [.«购物支付物流处理»]
      { required := [.«通过淘宝平台»] }
      (takesPriority := ["淘宝平台隐私权政策"])] (sources := [7186])
    (needs := ["商城隐私政策@ATJMP", "淘宝平台隐私权政策"])

-- 主子 · 明确同意共享时，平台对应的效果为共享个人信息
def paragraph_12016 : Clause :=
  clause 12016 "@12016" "c15257c4018f75c3" [
    express .provider .effect .user [.«共享个人信息»] { required := [.«明确同意共享»] },
    express .provider .effect .user [.«主账号名设备和交互信息同步给子号», .«子号名与交互信息同步给主号»]
      { required := [.«主子同意绑定», .«绑定成功»] }]

-- 技能 · 使用第三方技能时，平台对应的效果为提供对应资料给技能服务方
def paragraph_12227 : Clause :=
  clause 12227 "@12227" "3ab82f500f02e5de" [
    express .provider .effect .user [.«提供对应资料给技能服务方»] { required := [.«使用第三方技能»] },
    express .user .permission .provider [.«在技能广场查询开发者»]] (needs := ["第三方技能章节"])

-- 物联 · 合作伙伴含生产服务及控制服务方
def paragraph_12335 : Clause :=
  clause 12335 "@12335" "0f4ddd73ab0b4bec" [] (reason := "合作伙伴含生产服务及控制服务方")

-- 设备 · 第三方设备时，第三方对应的效果为保障设备正常可用
def paragraph_12404 : Clause :=
  clause 12404 "a" "5926b32253f82e6d" [
    express .external .effect .provider [.«保障设备正常可用»] { required := [.«第三方设备»] },
    express .provider .permission .external [.«共享设备基本及使用信息»]
      { required := [.«账号匿名处理», .«保障改进设备服务»] }] (sources := [12335])

-- 画像 · 推荐物联商品服务时，平台可能向合作方共享群体画像
def paragraph_12596 : Clause :=
  clause 12596 "b" "ca31911e81cca10a" [
    express .provider .possibility .user [.«向合作方共享群体画像»] { required := [.«推荐物联商品服务»] },
    express .provider .duty .user [.«仅经关联广告分析推送服务»] { required := [.«物联画像共享»] },
    express .user .possibility .provider [.«收到物联商品或广告»] { required := [.«浏览关联公司产品»] },
    express .external .ban .provider [.«单独以其他形式发送商品广告»]
      { excluded := [.«另行授权或同意»] }] (sources := [12335])

-- 列表 · 用户选择且展示控制设备所需，同时使用内置车载服务或同时使用集成控制服务时，平台可能与车载或集成服务方共享设备列表
def paragraph_12855 : Clause :=
  clause 12855 "c" "2d838f6563b78ee7" [
    express .provider .possibility .user [.«与车载或集成服务方共享设备列表»]
      { required := [.«用户选择», .«展示控制设备所需»],
        alternatives := [.«同时使用内置车载服务», .«同时使用集成控制服务»] }] (sources := [12335])

-- 账号 · 平台适用顺序为账号信息共享
def paragraph_13024 : Clause :=
  clause 13024 "d" "d706cf313aaf76a9" [
    express .provider .priority .user [.«账号信息共享»]
      (takesPriority := ["绑定时淘宝账号授权协议"])] (sources := [12335])
    (needs := ["绑定时淘宝账号授权协议"])

-- 广告 · 采用通用安全技术时，平台对应的效果为委托处理广告投放覆盖效果
def paragraph_13069 : Clause :=
  clause 13069 "@13069" "250537161522c1c7" [
    express .provider .effect .user [.«委托处理广告投放覆盖效果»] { required := [.«采用通用安全技术»] },
    express .provider .ban .user [.«委托处理身份信息»] { required := [.«广告分析合作»] }]

-- 安全 · 保障使用安全时，第三方可能使用必要设备账号日志
def paragraph_13146 : Clause :=
  clause 13146 "1@13146" "b738bd589ffb6c80" [
    express .external .possibility .provider [.«使用必要设备账号日志»] { required := [.«保障使用安全»] }]

-- 分析 · 分析稳定性时，第三方可能使用服务设备标识应用安装使用信息
def paragraph_13224 : Clause :=
  clause 13224 "2@13224" "703f57ce2a38f7e5" [
    express .external .possibility .provider [.«使用服务设备标识应用安装使用信息»] { required := [.«分析稳定性»] }]

-- 研究 · 学术研究且安全且目的正当时，相关主体可能合作使用去标识或匿名数据
def paragraph_13297 : Clause :=
  clause 13297 "3" "452732bc100e38c3" [
    express .group .possibility .provider [.«合作使用去标识或匿名数据»] { required := [.«学术研究», .«安全且目的正当»] }]

-- 关联 · 依法共同服务安全便利一致体验时，平台对应的效果为同账号或关联方共享必要信息
def paragraph_13401 : Clause :=
  clause 13401 "@13401" "b4a65f6fc1e7447b" [
    express .provider .effect .user [.«同账号或关联方共享必要信息»] { required := [.«依法共同服务安全便利一致体验»] },
    express .provider .duty .user [.«再征授权同意»] { alternatives := [.«共享敏感个人信息», .«接收者改变目的»] }]

-- 同号 · 有效授权，监管需要或账号安全或一致展示或联系本人时，平台可能同账号共享账号信息
def paragraph_13589 : Clause :=
  clause 13589 "@13589" "5b635782bfcec3b5" [
    express .provider .possibility .user [.«同账号共享账号信息»]
      { required := [.«有效授权»],
        alternatives := [.«监管需要», .«账号安全», .«一致展示», .«联系本人»] }]

-- 业务 · 技术设施或使用分析或会员客服等时，平台可能委托其他支持合作方处理信息
def paragraph_13668 : Clause :=
  clause 13668 "@13668" "65096c8c7ec8c16d" [
    express .provider .possibility .user [.«委托其他支持合作方处理信息»]
      { alternatives := [.«技术设施», .«使用分析», .«会员客服等»] }]

-- 组件 · 平台对应的效果为嵌入合作方组件
def paragraph_13752 : Clause :=
  clause 13752 "@13752" "be44f604af894c4b" [
    express .provider .effect .user [.«嵌入合作方组件»],
    express .provider .duty .user [.«严格安全检测并约定保护措施»] { required := [.«嵌入组件»] },
    express .external .duty .provider [.«遵守政策及保密安全措施»]
      { required := [.«合作组件处理信息»],
        excluded := [.«合作方单独取得同意»] }]

-- 转让 · 排除明确同意转让或并购破产清算涉转让或依法免同意时，平台不得转让个人信息
def paragraph_13932 : Clause :=
  clause 13932 "@13932" "2d367254c9392ea0" [
    express .provider .ban .user [.«转让个人信息»] { excluded := [.«明确同意转让», .«并购破产清算涉转让», .«依法免同意»] }]

-- 同意 · 明确同意转让时，平台对应的效果为向其他方转让
def paragraph_13966 : Clause :=
  clause 13966 "1@13966" "b4b6293087ec65e9" [
    express .provider .effect .user [.«向其他方转让»] { required := [.«明确同意转让»] }] (sources := [13932])

-- 并购 · 并购破产清算涉转让时，平台应要求新方继续受约束否则要求其重新征同意
def paragraph_14009 : Clause :=
  clause 14009 "2@14009" "807b528f7b9c79bb" [
    express .provider .duty .user [.«要求新方继续受约束否则要求其重新征同意»]
      { required := [.«并购破产清算涉转让»] }] (sources := [13932])

-- 公开 · 限下列公开披露情形
def paragraph_14132 : Clause :=
  clause 14132 "@14132" "b65aca31ffb9ce5c" [] (reason := "限下列公开披露情形")

-- 同意 · 明确同意或主动选择时，平台可能公开披露
def paragraph_14155 : Clause :=
  clause 14155 "1@14155" "043eed7e29c034f4" [
    express .provider .possibility .user [.«公开披露»]
      { alternatives := [.«明确同意», .«主动选择»] }] (sources := [14132])

-- 安全 · 此处写天猫及其相关协议，保留主体
def paragraph_14191 : Clause :=
  clause 14191 "2@14191" "7abdaed982ae3ef3" [
    express .provider .possibility .user [.«披露个人信息含违规及措施»]
      { required := [.«根据法律或天猫协议规则征得同意»],
        alternatives := [.«确定违法», .«确定严重违反天猫规则», .«保护天猫及关联方用户或公众人身财产»] }] (sources := [14132])

-- 停运 · 停止运营时，平台应及时停止收集并逐一通知或公告、删除或匿名化相关信息
def paragraph_14323 : Clause :=
  clause 14323 "@14323" "c34e9150dbecfd45" [
    express .provider .duty .user [.«及时停止收集并逐一通知或公告», .«删除或匿名化相关信息»] { required := [.«停止运营»] }]

-- 例外 · 依法免同意限合作方使用或平台转移和公开
def paragraph_14441 : Clause :=
  clause 14441 "@14441" "6b9fa730c520f0d8" [] (reason := "依法免同意限合作方使用或平台转移和公开")

-- 合同 · 依要求订立履行合同必要时，相关主体无须对相应处理征同意
def paragraph_14497 : Clause :=
  clause 14497 "1@14497" "b3c849f32ef4598b" [
    express .group .noDuty .provider [.«对相应处理征同意»] { required := [.«依要求订立履行合同必要»] },
    express .provider .effect .user [.«依用户选择共享交易配送售后必要订单信息»]
      { alternatives := [.«商城购买», .«淘宝购买»] }] (sources := [14441])

-- 法定 · 履行法定职责义务必要时，相关主体无须对相应处理征同意
def paragraph_14617 : Clause :=
  clause 14617 "2@14617" "7f972848817e1004" [
    express .group .noDuty .provider [.«对相应处理征同意»] { required := [.«履行法定职责义务必要»] },
    express .provider .possibility .user [.«共享个人信息»]
      { alternatives := [.«法律诉讼争议必要», .«行政司法机关依法要求», .«其他法定义务需要»] }] (sources := [14441])

-- 紧急 · 应对公共卫生突发必要或紧急保护自然人生命健康财产必要时，相关主体无须对相应处理征同意
def paragraph_14702 : Clause :=
  clause 14702 "3@14702" "9498a11416358649" [
    express .group .noDuty .provider [.«对相应处理征同意»]
      { alternatives := [.«应对公共卫生突发必要», .«紧急保护自然人生命健康财产必要»] }] (sources := [14441])

-- 公开 · 合理范围，本人自行公开或其他合法公开时，相关主体无须对相应处理征同意
def paragraph_14745 : Clause :=
  clause 14745 "4@14745" "0c8137cd42460a0a" [
    express .group .noDuty .provider [.«对相应处理征同意»]
      { required := [.«合理范围»],
        alternatives := [.«本人自行公开», .«其他合法公开»] }] (sources := [14441])

-- 其他 · 法规另有免同意情形时，相关主体无须对相应处理征同意
def paragraph_14813 : Clause :=
  clause 14813 "5@14813" "5dea3f9792b8dcb7" [
    express .group .noDuty .provider [.«对相应处理征同意»]
      { required := [.«法规另有免同意情形»] }] (sources := [14441])

-- 防护 · 平台对应的效果为说明加密防护访问控制及培训
def paragraph_14857 : Clause :=
  clause 14857 "@14857" "c56394a9f27c184c" [
    express .provider .effect .user [.«说明加密防护访问控制及培训»],
    express .provider .effort .user [.«保障仅授权人员访问»]]

-- 儿童 · 接触儿童信息时，平台应最小授权并记录管控员工处理
def paragraph_15082 : Clause :=
  clause 15082 "@15082" "62387347845b616c" [
    express .provider .duty .user [.«最小授权并记录管控员工处理»] { required := [.«接触儿童信息»] }]

-- 管理 · 安全体系及测评为服务方自述
def paragraph_15180 : Clause :=
  clause 15180 "@15180" "3418548aace8712f" [
    express .provider .effect .user [.«全周期管理并接受集团监督检查»]]

-- 期限 · 平台尽力避免采集无关个人信息
def paragraph_15376 : Clause :=
  clause 15376 "@15376" "2e3e98b236c75186" [
    express .provider .effort .user [.«避免采集无关个人信息»],
    express .provider .duty .user [.«仅保留目的所需期限»] { excluded := [.«法律强制留存»] },
    express .provider .duty .user [.«商品服务交易信息自交易完成至少三年»] { required := [.«交易完成»] }]

-- 因素 · 确定期限时，平台对应的效果为考量履约交易记录及查询投诉
def paragraph_15509 : Clause :=
  clause 15509 "1@15509" "eabd0da7aaac8c36" [
    express .provider .effect .user [.«考量履约交易记录及查询投诉»]
      { required := [.«确定期限»] }] (sources := [15376])

-- 质量 · 确定期限时，平台对应的效果为考量服务安全和质量
def paragraph_15556 : Clause :=
  clause 15556 "2@15556" "7775a7d41b9123b4" [
    express .provider .effect .user [.«考量服务安全和质量»] { required := [.«确定期限»] }] (sources := [15376])

-- 同意 · 确定期限时，平台对应的效果为考量同意更长留存与否
def paragraph_15579 : Clause :=
  clause 15579 "3@15579" "5f2f246cfd36f8ad" [
    express .provider .effect .user [.«考量同意更长留存与否»] { required := [.«确定期限»] }] (sources := [15376])

-- 约定 · 确定期限时，平台对应的效果为考量特别约定
def paragraph_15595 : Clause :=
  clause 15595 "4@15595" "731627b151bf6814" [
    express .provider .effect .user [.«考量特别约定»] { required := [.«确定期限»] }] (sources := [15376])

-- 素材 · 超出保留期间时，平台应依法删除或匿名化
def paragraph_15614 : Clause :=
  clause 15614 "4@15614" "2646e2b4dac359f5" [
    express .provider .duty .user [.«依法删除或匿名化»] { required := [.«超出保留期间»] },
    express .provider .duty .user [.«语音素材最长保存一百八十日»] { required := [.«属语音素材»] }]

-- 风险 · 平台可能仍可能有非法访问或误导
def paragraph_15693 : Clause :=
  clause 15693 "@15693" "ea2b584ebb8b1c51" [
    express .provider .possibility .user [.«仍可能有非法访问或误导»]]

-- 交易 · 使用第三方交易时，用户对应的效果为不可避免向对方或潜在对方披露个人信息
def paragraph_15822 : Clause :=
  clause 15822 "@15822" "6b6e1efffc2ed8e1" [
    express .user .effect .provider [.«不可避免向对方或潜在对方披露个人信息»] { required := [.«使用第三方交易»] },
    express .user .advice .provider [.«仅必要时提供并保护信息»],
    express .user .advice .provider [.«立即联系客服»] { required := [.«发现泄露»] }]

-- 保管 · 用户应妥善保管账号密码
def paragraph_15969 : Clause :=
  clause 15969 "@15969" "f3c27d9bd3d2e1e7" [
    express .user .duty .provider [.«妥善保管账号密码»],
    express .user .advice .provider [.«使用复杂密码并仅必要时给个人信息»],
    express .user .advice .provider [.«立即联系客服»] { required := [.«发现泄露»] },
    express .provider .effort .user [.«保护发送信息»],
    express .provider .liability .user [.«相应法律责任»] { required := [.«防护破坏导致信息泄露篡改等», .«权益受损»] }]

-- 事件 · 个人信息安全事件时，平台应依法告知情况影响措施建议补救
def paragraph_16205 : Clause :=
  clause 16205 "@16205" "204fecc36bc21f35" [
    express .provider .duty .user [.«依法告知情况影响措施建议补救»] { required := [.«个人信息安全事件»] },
    express .provider .duty .user [.«有效公告»] { required := [.«个人信息安全事件», .«逐一告知困难»] }]

-- 儿童 · 平台对应的效果为制定预案组织培训演练
def paragraph_16351 : Clause :=
  clause 16351 "@16351" "0260462ff6829f28" [
    express .provider .effect .user [.«制定预案组织培训演练»],
    express .provider .duty .user [.«依法及时通知儿童及监护人»] { required := [.«儿童信息安全事件»] },
    express .provider .duty .user [.«发布相关警示»] { required := [.«儿童信息安全事件», .«逐一告知困难»] },
    express .provider .duty .authority [.«主动上报处置»] { required := [.«儿童信息安全事件»] },
    express .provider .liability .user [.«相应法律责任»] { required := [.«儿童或监护人权益受损»] }]

-- 上报 · 个人信息安全事件时，平台应按要求上报处置情况
def paragraph_16653 : Clause :=
  clause 16653 "@16653" "161c7f48a876ebc8" [
    express .provider .duty .authority [.«按要求上报处置情况»] { required := [.«个人信息安全事件»] }]

-- 权利 · 用户可按下列路径查管信息
def paragraph_16695 : Clause :=
  clause 16695 "@16695" "29c884adbdb3121d" [
    express .user .permission .provider [.«按下列路径查管信息»],
    express .provider .duty .user [.«响应请求»] { required := [.«符合法规要求»] }]

-- 自助 · 用户可查询更正复制补充信息
def paragraph_16758 : Clause :=
  clause 16758 "@16758" "834b506276c7238b" [
    express .user .permission .provider [.«查询更正复制补充信息»]]

-- 淘宝 · 登录淘宝时，用户可从淘宝账户设置查改补淘宝资料
def paragraph_16792 : Clause :=
  clause 16792 "1@16792" "8ff14652fa17353f" [
    express .user .permission .provider [.«从淘宝账户设置查改补淘宝资料»]
      { required := [.«登录淘宝»] }] (sources := [16758])

-- 基本 · 用户可从我的或生活服务页查改复制补充填报资料
def paragraph_16954 : Clause :=
  clause 16954 "2@16954" "85c63881f247e967" [
    express .user .permission .provider [.«从我的或生活服务页查改复制补充填报资料»]] (sources := [16758])

-- 语音 · 用户可经精灵家消息访问本人或已授权主子号语音交互
def paragraph_17080 : Clause :=
  clause 17080 "3@17080" "dfca84149a24ec5d" [
    express .user .permission .provider [.«经精灵家消息访问本人或已授权主子号语音交互»]] (sources := [16758])

-- 声纹 · 用户可声纹管理查改删除已添加声纹
def paragraph_17140 : Clause :=
  clause 17140 "4@17140" "3f495532fc281ea5" [
    express .user .permission .provider [.«声纹管理查改删除已添加声纹»]] (sources := [16758])

-- 联系 · 用户可通讯录查改补删联系人
def paragraph_17201 : Clause :=
  clause 17201 "5@17201" "b559f21978192cba" [
    express .user .permission .provider [.«通讯录查改补删联系人»]] (sources := [16758])

-- 绑定 · 用户可精灵家查增或解绑设备
def paragraph_17248 : Clause :=
  clause 17248 "6" "db9204eb1fcf94e3" [
    express .user .permission .provider [.«精灵家查增或解绑设备»]] (sources := [16758])

-- 人工 · 无法按路径访问查询复制时，用户可联系客服
def paragraph_17290 : Clause :=
  clause 17290 "6@17290" "b281ba399a08fe55" [
    express .user .permission .provider [.«联系客服»] { required := [.«无法按路径访问查询复制»] },
    express .provider .duty .user [.«十五工作日内回复»] { required := [.«收到访问请求»] }]

-- 复制 · 经淘宝功能提交时，用户可赴淘宝复制下载订单投诉购物车及账号等信息
def paragraph_17360 : Clause :=
  clause 17360 "6@17360" "6dfcd64c3ebac847" [
    express .user .permission .provider [.«赴淘宝复制下载订单投诉购物车及账号等信息»] { required := [.«经淘宝功能提交»] },
    express .user .permission .provider [.«在提交页复制购物地址等»] { required := [.«经精灵提交»] }]

-- 其他 · 平台应依响应安排提供其他个人信息
def paragraph_17457 : Clause :=
  clause 17457 "6@17457" "552e8d7e2ac9ebbb" [
    express .provider .duty .user [.«依响应安排提供其他个人信息»]] (needs := ["第一部分第四条第八项"])

-- 车机 · 车机版登录时，用户对应的效果为只能在车机应用查设备且登录后自动显示
def paragraph_17516 : Clause :=
  clause 17516 "6@17516" "b183d68038f60fc6" [
    express .user .effect .provider [.«只能在车机应用查设备且登录后自动显示»] { required := [.«车机版登录»] }]

-- 删除 · 用户可经自助路径删除部分信息、申请注销删除全部信息
def paragraph_17585 : Clause :=
  clause 17585 "@17585" "2d5331643d627cf8" [
    express .user .permission .provider [.«经自助路径删除部分信息», .«申请注销删除全部信息»]] (sources := [16758])

-- 请求 · 下列情况可联系客服提出删除请求
def paragraph_17639 : Clause :=
  clause 17639 "@17639" "0ea3c9b864cbf1b9" [] (reason := "下列情况可联系客服提出删除请求")

-- 违法 · 处理违法时，用户可请求删除
def paragraph_17674 : Clause :=
  clause 17674 "1@17674" "caef760178fbcb9f" [
    express .user .permission .provider [.«请求删除»] { required := [.«处理违法»] }] (sources := [17639])

-- 同意 · 收集使用，排除取得明确同意时，用户可请求删除
def paragraph_17697 : Clause :=
  clause 17697 "2@17697" "86ee20516d62ce83" [
    express .user .permission .provider [.«请求删除»]
      { required := [.«收集使用»],
        excluded := [.«取得明确同意»] }] (sources := [17639])

-- 违约 · 处理严重违约时，用户可请求删除
def paragraph_17727 : Clause :=
  clause 17727 "3@17727" "855a4b34b714ba51" [
    express .user .permission .provider [.«请求删除»] { required := [.«处理严重违约»] }] (sources := [17639])

-- 目的 · 目的已实现或目的无法实现或已非必要时，用户可请求删除
def paragraph_17754 : Clause :=
  clause 17754 "4@17754" "1e6d64780b33c99f" [
    express .user .permission .provider [.«请求删除»]
      { alternatives := [.«目的已实现», .«目的无法实现», .«已非必要»] }] (sources := [17639])

-- 到期 · 停止服务或保存期满时，用户可请求删除
def paragraph_17788 : Clause :=
  clause 17788 "5@17788" "35985d9700ac5ce5" [
    express .user .permission .provider [.«请求删除»]
      { alternatives := [.«停止服务», .«保存期满»] }] (sources := [17639])

-- 下游 · 决定响应删除，排除法规另定或下游独立获权时，平台尽力通知接收者要求及时删除
def paragraph_17817 : Clause :=
  clause 17817 "5@17817" "fa3022300518fb06" [
    express .provider .effort .user [.«通知接收者要求及时删除»]
      { required := [.«决定响应删除»],
        excluded := [.«法规另定», .«下游独立获权»] }]

-- 备份 · 已删除相关信息且法律安全技术限制时，平台可能无法立即清除备份
def paragraph_17895 : Clause :=
  clause 17895 "5@17895" "c60890dc18eba5c4" [
    express .provider .possibility .user [.«无法立即清除备份»] { required := [.«已删除相关信息», .«法律安全技术限制»] },
    express .provider .duty .user [.«安全存储并限制进一步处理至清除或匿名化»] { required := [.«备份未能立即清除»] }]

-- 授权 · 用户可改变或撤回授权
def paragraph_18007 : Clause :=
  clause 18007 "@18007" "2b56787fb5713e3b" [
    express .user .permission .provider [.«改变或撤回授权»]]

-- 渠道 · 用户可在系统权限管理设置
def paragraph_18043 : Clause :=
  clause 18043 "@18043" "30895254f5387508" [
    express .user .permission .provider [.«在系统权限管理设置»],
    express .user .permission .provider [.«经客服修改授权»] { required := [.«不能直接设置»] },
    express .provider .effect .user [.«无法响应调整»]
      { alternatives := [.«基本功能必需», .«法定义务必需»] }] (sources := [18007])

-- 撤回 · 撤回授权时，平台应停止相应处理
def paragraph_18188 : Clause :=
  clause 18188 "@18188" "cf82a0b706ea59ac" [
    express .provider .duty .user [.«停止相应处理»] { required := [.«撤回授权»] },
    express .user .effect .provider [.«不影响此前授权处理»] { required := [.«撤回授权»] }] (sources := [18007])

-- 两路 · 用户可按需求选择申请服务注销路径
def paragraph_18255 : Clause :=
  clause 18255 "@18255" "ae05cf454eb84ab0" [
    express .user .permission .provider [.«按需求选择申请服务注销路径»]]

-- 版本 · 应用至少六点三点一时，用户可申请单独注销精灵
def paragraph_18302 : Clause :=
  clause 18302 "@18302" "766976a2873573c2" [
    express .user .permission .provider [.«申请单独注销精灵»]
      { required := [.«应用至少六点三点一»] }] (sources := [18255])

-- 范围 · 申请单独注销精灵时，用户无须注销淘宝
def paragraph_18333 : Clause :=
  clause 18333 "@18333" "7eb0c9688552d926" [
    express .user .noDuty .provider [.«注销淘宝»] { required := [.«申请单独注销精灵»] }] (sources := [18302])

-- 设置 · 应用至少六点三点一时，用户可客户端设置提交注销
def paragraph_18358 : Clause :=
  clause 18358 "@18358" "6e6e72143ff55da2" [
    express .user .permission .provider [.«客户端设置提交注销»]
      { required := [.«应用至少六点三点一»] }] (sources := [18302])

-- 后果 · 单独注销精灵时，平台应停服依法依展示规则删除或匿名化
def paragraph_18399 : Clause :=
  clause 18399 "@18399" "2bdeb94e631e5ec7" [
    express .provider .duty .user [.«停服依法依展示规则删除或匿名化»] { required := [.«单独注销精灵»] },
    express .user .effect .provider [.«三日内无法重新注册精灵»]
      { required := [.«单独注销精灵»] }] (sources := [18302])

-- 淘宝 · 用户可手机淘宝账户安全提交注销
def paragraph_18515 : Clause :=
  clause 18515 "1@18515" "aed97a87f7ac8422" [
    express .user .permission .provider [.«手机淘宝账户安全提交注销»]] (sources := [18255])

-- 帮助 · 用户可淘宝网或应用客服协助申请注销
def paragraph_18559 : Clause :=
  clause 18559 "2@18559" "dc46b4b70474a05f" [
    express .user .permission .provider [.«淘宝网或应用客服协助申请注销»]] (sources := [18255])

-- 联动 · 已绑定淘宝且已注销淘宝时，用户对应的效果为绑定精灵账号同步注销不可单独恢复数据权益
def paragraph_18624 : Clause :=
  clause 18624 "2@18624" "98967d9fe7ef5cde" [
    express .user .effect .provider [.«绑定精灵账号同步注销不可单独恢复数据权益»] { required := [.«已绑定淘宝», .«已注销淘宝»] },
    express .provider .duty .user [.«停供并依法删除或匿名化»] { required := [.«已绑定淘宝», .«已注销淘宝»] },
    express .provider .duty .user [.«匿名化或仅存储及必要安全处理»]
      { required := [.«已绑定淘宝», .«已注销淘宝», .«技术上难以删除»],
        excluded := [.«法规另定»] }] (sources := [18515, 18559])

-- 车机 · 天猫精灵车机版时，平台对应的效果为暂不支持直接注销
def paragraph_18791 : Clause :=
  clause 18791 "2@18791" "8f04f662edd401b9" [
    express .provider .effect .user [.«暂不支持直接注销»] { required := [.«天猫精灵车机版»] },
    express .user .permission .provider [.«退出登录解绑当前设备»] { required := [.«天猫精灵车机版»] }]

-- 决策 · 平台可能仅自动决策
def paragraph_18853 : Clause :=
  clause 18853 "@18853" "bb00b82363ce64a5" [
    express .provider .possibility .user [.«仅自动决策»],
    express .user .claim .provider [.«要求解释»] { required := [.«自动决定显著影响合法权益»] },
    express .provider .duty .user [.«提供申诉方法»]
      { required := [.«自动决定显著影响合法权益»],
        excluded := [.«侵害商业秘密», .«侵害其他用户权益», .«侵害公共利益»] }]

-- 救济 · 用户可投诉求助
def paragraph_18975 : Clause :=
  clause 18975 "@18975" "767cbbc5abc05ad2" [
    express .user .permission .provider [.«投诉求助»],
    express .user .permission .authority [.«向监管投诉举报或向有管辖权法院起诉»] { required := [.«不满意答复»] }]

-- 近亲 · 本人逝世且自身合法正当利益，排除生前另作安排时，第三方可近亲联系获取指引行使法定权利
def paragraph_19094 : Clause :=
  clause 19094 "@19094" "df78e585b52e5357" [
    express .external .permission .provider [.«近亲联系获取指引行使法定权利»]
      { required := [.«本人逝世», .«自身合法正当利益»],
        excluded := [.«生前另作安排»] }]

-- 核实 · 收到权利请求时，平台可能先验证身份要求书面请求等
def paragraph_19200 : Clause :=
  clause 19200 "@19200" "c139727d9a055b6d" [
    express .provider .possibility .user [.«先验证身份要求书面请求等»] { required := [.«收到权利请求»] }]

-- 期限 · 收到权利请求时，平台应十五工作日内回复
def paragraph_19259 : Clause :=
  clause 19259 "@19259" "96d93bb933c2cbaa" [
    express .provider .duty .user [.«十五工作日内回复»] { required := [.«收到权利请求»] },
    express .user .permission .provider [.«向客服或负责人投诉»] { required := [.«不满意答复»] }]

-- 费用 · 合理请求时，平台对应的效果为合理请求原则免费
def paragraph_19335 : Clause :=
  clause 19335 "@19335" "7ae0b9f35c726cf3" [
    express .provider .effect .user [.«合理请求原则免费»] { required := [.«合理请求»] },
    express .provider .power .user [.«视情收成本费»] { required := [.«多次重复且超合理限度»] },
    express .provider .possibility .user [.«拒绝响应»]
      { alternatives := [.«身份不相关», .«无理重复», .«技术负担过重», .«危及他人合法权益», .«不切实际»] }]

-- 限定 · 下列情形依法无法响应
def paragraph_19475 : Clause :=
  clause 19475 "@19475" "48053a2fb7cfa6ac" [] (reason := "下列情形依法无法响应")

-- 国家 · 国家国防安全相关时，平台对应的效果为无法响应请求
def paragraph_19504 : Clause :=
  clause 19504 "1@19504" "cee37131908bfae0" [
    express .provider .effect .user [.«无法响应请求»] { required := [.«国家国防安全相关»] }] (sources := [19475])

-- 公共 · 公共安全卫生重大公益相关时，平台对应的效果为无法响应请求
def paragraph_19521 : Clause :=
  clause 19521 "2@19521" "076ae0de50c4120e" [
    express .provider .effect .user [.«无法响应请求»]
      { required := [.«公共安全卫生重大公益相关»] }] (sources := [19475])

-- 刑事 · 侦诉审判执行相关时，平台对应的效果为无法响应请求
def paragraph_19545 : Clause :=
  clause 19545 "3@19545" "1e166ec81f8267fd" [
    express .provider .effect .user [.«无法响应请求»] { required := [.«侦诉审判执行相关»] }] (sources := [19475])

-- 滥用 · 充分证据表明恶意或滥权时，平台对应的效果为无法响应请求
def paragraph_19569 : Clause :=
  clause 19569 "4@19569" "dd2797a9f87b3b62" [
    express .provider .effect .user [.«无法响应请求»]
      { required := [.«充分证据表明恶意或滥权»] }] (sources := [19475])

-- 他人 · 将严重损害个人或组织合法权益时，平台对应的效果为无法响应请求
def paragraph_19598 : Clause :=
  clause 19598 "5@19598" "5ca6b097f1a6c727" [
    express .provider .effect .user [.«无法响应请求»]
      { required := [.«将严重损害个人或组织合法权益»] }] (sources := [19475])

-- 商密 · 涉及商业秘密时，平台对应的效果为无法响应请求
def paragraph_19632 : Clause :=
  clause 19632 "6@19632" "9823acff4182a3e9" [
    express .provider .effect .user [.«无法响应请求»] { required := [.«涉及商业秘密»] }] (sources := [19475])

-- 地区 · 境内产生或收集时，平台应境内服务器存储
def paragraph_19671 : Clause :=
  clause 19671 "@19671" "935c20b2cb16d493" [
    express .provider .duty .user [.«境内服务器存储»] { required := [.«境内产生或收集»] }]

-- 出境 · 境内产生或收集，排除单独同意或为履约或遵守法定义务或法律明定或明确授权或主动跨境行为时，平台不得向境外提供个人信息
def paragraph_19707 : Clause :=
  clause 19707 "@19707" "ac12b9b10e5ed7a6" [
    express .provider .ban .user [.«向境外提供个人信息»]
      { required := [.«境内产生或收集»],
        excluded := [.«单独同意», .«为履约», .«遵守法定义务», .«法律明定», .«明确授权», .«主动跨境行为»] }]

-- 法律 · 法律明定时，平台对应的效果为境外提供禁止例外
def paragraph_19782 : Clause :=
  clause 19782 "1@19782" "c583f1c0893c4a2f" [
    express .provider .effect .user [.«境外提供禁止例外»] { required := [.«法律明定»] }] (sources := [19707])

-- 授权 · 明确授权时，平台对应的效果为境外提供禁止例外
def paragraph_19796 : Clause :=
  clause 19796 "2@19796" "4a8f293b54f49539" [
    express .provider .effect .user [.«境外提供禁止例外»] { required := [.«明确授权»] }] (sources := [19707])

-- 跨境 · 主动跨境行为时，平台对应的效果为境外提供禁止例外
def paragraph_19808 : Clause :=
  clause 19808 "3@19808" "4855ea3816864b90" [
    express .provider .effect .user [.«境外提供禁止例外»] { required := [.«主动跨境行为»] }] (sources := [19707])

-- 评估 · 前述情形且确需向境外机构服务器传输时，平台应确保足够保护并完成出境安全评估
def paragraph_19831 : Clause :=
  clause 19831 "3@19831" "eb53a2082bc34575" [
    express .provider .duty .user [.«确保足够保护并完成出境安全评估»]
      { required := [.«前述情形», .«确需向境外机构服务器传输»] }] (sources := [19707])

-- 保存 · 排除法律强制留存或再次同意时，平台应限目的必要期间留存
def paragraph_19959 : Clause :=
  clause 19959 "@19959" "da2a5765ca869e35" [
    express .provider .duty .user [.«限目的必要期间留存»] { excluded := [.«法律强制留存», .«再次同意»] },
    express .provider .duty .user [.«至少保存订单信息三年»] { required := [.«订单信息»] },
    express .provider .duty .user [.«依法删除或匿名化»] { alternatives := [.«超出保留期间», .«撤回隐私政策同意»] }]

-- 能力 · 平台对应的效果为只向成年人主动销售智能设备
def paragraph_20104 : Clause :=
  clause 20104 "@20104" "f954ae8f74d304d1" [
    express .provider .effect .user [.«只向成年人主动销售智能设备»],
    express .user .effect .provider [.«推定具备相应民事能力»] { required := [.«使用产品服务»] },
    express .minor .duty .provider [.«监护人阅读政策和指引同意后再用或提供信息»]
      { required := [.«未成年»] }]
    (needs := ["未成年人个人信息保护指引"])

-- 儿童 · 识别儿童用户时，平台应监护人同意儿童信息规则后提供服务
def paragraph_20294 : Clause :=
  clause 20294 "@20294" "7b8fd0e483ecd3e6" [
    express .provider .duty .user [.«监护人同意儿童信息规则后提供服务»] { required := [.«识别儿童用户»] },
    express .provider .ban .user [.«处理共享转让披露儿童信息»]
      { required := [.«监护人同意使用后收集»],
        excluded := [.«法律允许», .«监护人明确同意», .«保护儿童必要»] }]

-- 监护 · 监护人被建议关注授权情况并依公示方式咨询
def paragraph_20427 : Clause :=
  clause 20427 "@20427" "19bcda9cc2d763d3" [
    express .guardian .advice .provider [.«关注授权情况并依公示方式咨询»]]

-- 模式 · 用户可设置守护模式和时间
def paragraph_20515 : Clause :=
  clause 20515 "@20515" "2b9fe47f225d2197" [
    express .user .permission .provider [.«设置守护模式和时间»],
    express .user .advice .provider [.«使用童脸识别»] { required := [.«有屏幕摄像头设备»] },
    express .provider .effect .user [.«自动进未成年模式»] { required := [.«童脸识别出未成年»] }]

-- 更新 · 平台可能更新政策
def paragraph_20666 : Clause :=
  clause 20666 "@20666" "6c0378473f27d94a" [
    express .provider .possibility .user [.«更新政策»],
    express .provider .ban .user [.«限制既有权利»] { excluded := [.«明确同意»] },
    express .provider .duty .user [.«在关于天猫精灵专页展示最新版»]]

-- 重大 · 政策重大变更时，平台应更显著通知
def paragraph_20752 : Clause :=
  clause 20752 "@20752" "e2ba651fa56af1ec" [
    express .provider .duty .user [.«更显著通知»] { required := [.«政策重大变更»] }]

-- 列举 · 重大变更为开放清单
def paragraph_20807 : Clause :=
  clause 20807 "@20807" "184ee70294e63202" [] (reason := "重大变更为开放清单")

-- 模式 · 服务模式重大变化时，平台对应的效果为属重大变更
def paragraph_20825 : Clause :=
  clause 20825 "1@20825" "352f4b53ae0272ee" [
    express .provider .effect .user [.«属重大变更»] { required := [.«服务模式重大变化»] }] (sources := [20807])

-- 架构 · 控制或组织重大变化时，平台对应的效果为属重大变更
def paragraph_20864 : Clause :=
  clause 20864 "2@20864" "d815aba29533ca00" [
    express .provider .effect .user [.«属重大变更»] { required := [.«控制或组织重大变化»] }] (sources := [20807])

-- 对象 · 共享转让公开主要对象变化时，平台对应的效果为属重大变更
def paragraph_20903 : Clause :=
  clause 20903 "3@20903" "4b592b45a1d7caef" [
    express .provider .effect .user [.«属重大变更»]
      { required := [.«共享转让公开主要对象变化»] }] (sources := [20807])

-- 权利 · 信息权利或行使重大变化时，平台对应的效果为属重大变更
def paragraph_20930 : Clause :=
  clause 20930 "4@20930" "25cacd84b3a613f6" [
    express .provider .effect .user [.«属重大变更»]
      { required := [.«信息权利或行使重大变化»] }] (sources := [20807])

-- 联系 · 责任部门联系投诉渠道改变时，平台对应的效果为属重大变更
def paragraph_20960 : Clause :=
  clause 20960 "5@20960" "d380b77ac9d0f48b" [
    express .provider .effect .user [.«属重大变更»]
      { required := [.«责任部门联系投诉渠道改变»] }] (sources := [20807])

-- 评估 · 影响评估高风险时，平台对应的效果为属重大变更
def paragraph_20996 : Clause :=
  clause 20996 "6@20996" "cc29c6405737dec4" [
    express .provider .effect .user [.«属重大变更»] { required := [.«影响评估高风险»] }] (sources := [20807])

-- 联系 · 收到联系请求时，平台应十五工作日内回复
def paragraph_21030 : Clause :=
  clause 21030 "@21030" "b081debeb09d447a" [
    express .provider .duty .user [.«十五工作日内回复»] { required := [.«收到联系请求»] }]

-- 咨询 · 用户可经旗舰店电话人工或反馈功能咨询政策及儿童信息
def paragraph_21064 : Clause :=
  clause 21064 "1@21064" "55965e595f5850a9" [
    express .user .permission .provider [.«经旗舰店电话人工或反馈功能咨询政策及儿童信息»]] (sources := [21030])

-- 泄露 · 发现可能泄露时，用户可经阿里一一零投诉举报
def paragraph_21173 : Clause :=
  clause 21173 "2@21173" "b07a8e7f7cb89ac5" [
    express .user .permission .provider [.«经阿里一一零投诉举报»]
      { required := [.«发现可能泄露»] }] (sources := [21030])

-- 专职 · 平台对应的效果为设置专职部门负责人及儿童信息专人
def paragraph_21204 : Clause :=
  clause 21204 "3@21204" "4cf779ae1af2d1a3" [
    express .provider .effect .user [.«设置专职部门负责人及儿童信息专人»],
    express .user .permission .provider [.«通过精灵负责人或集团专职部门邮箱等联系»]] (sources := [21030])

-- 扩展 · 使用应用扩展服务时，平台可能收用扩展个人信息
def paragraph_21454 : Clause :=
  clause 21454 "@21454" "02007d6cbdc58670" [
    express .provider .possibility .user [.«收用扩展个人信息»] { required := [.«使用应用扩展服务»] },
    express .user .effect .provider [.«注册及基本浏览不受影响»] { required := [.«拒供扩展信息»] },
    express .user .possibility .provider [.«扩展体验受限»] { required := [.«拒供扩展信息»] }]

-- 设备地址 · 请求位置服务，排除开启移动定位权限时，平台对应的效果为按网络地址模糊估位
def paragraph_21644 : Clause :=
  clause 21644 "1(1)" "7512eb7579802410" [
    express .provider .effect .user [.«按网络地址模糊估位»]
      { required := [.«请求位置服务»],
        excluded := [.«开启移动定位权限»] },
    express .provider .effect .user [.«获取精确移动位置作设备地址»] { required := [.«开启移动定位权限»] }]

-- 地址 · 用户可淘宝导入或填写服务地址
def paragraph_21850 : Clause :=
  clause 21850 "1(2)" "afde8f456b3bcbb1" [
    express .user .permission .provider [.«淘宝导入或填写服务地址»],
    express .provider .effect .user [.«用于语音购物外卖收货及附近推荐»] { required := [.«有服务地址»] }]

-- 录音 · 开启麦克风权限时，用户可录音留言
def paragraph_21996 : Clause :=
  clause 21996 "@21996" "6b5ac2be29902c3b" [
    express .user .permission .provider [.«录音留言»] { required := [.«开启麦克风权限»] },
    express .provider .effect .user [.«收集录音传递并播放»] { required := [.«语音留言»] }]

-- 提醒 · 用户可设置闹钟日程和备忘
def paragraph_22093 : Clause :=
  clause 22093 "@22093" "1a0cb8292f558834" [
    express .user .permission .provider [.«设置闹钟日程和备忘»],
    express .provider .effect .user [.«收集时间戳同步»] { required := [.«设置提醒»] },
    express .provider .effect .user [.«采集日程备忘用于播报»] { required := [.«开启日历读写», .«设置提醒»] }]

-- 识人 · 用户可添加本人或授权用户面容声纹
def paragraph_22222 : Clause :=
  clause 22222 "@22222" "3e357657b249a811" [
    express .user .permission .provider [.«添加本人或授权用户面容声纹»],
    express .provider .effect .user [.«收集所加声纹面容区分用户做推荐»]
      { required := [.«开启智能识人»] }]
    (needs := ["智能识人须知"])

-- 支付 · 开通声纹购时，用户应另签协议
def paragraph_22354 : Clause :=
  clause 22354 "@22354" "08016413c3d6dff4" [
    express .user .duty .provider [.«另签协议»] { required := [.«开通声纹购»] },
    express .external .effect .provider [.«淘宝中国软件收集所加适用声纹»] { required := [.«开通声纹购»] },
    express .user .effect .provider [.«声纹验证即可付无需支付密码»]
      { required := [.«开通声纹购», .«语音购物», .«声纹验证通过»] }]
    (needs := ["声纹购协议"])

-- 健康 · 提供展示分析且明确授权健康权限时，平台可采集展示步数
def paragraph_22492 : Clause :=
  clause 22492 "@22492" "47374b0e200bed6f" [
    express .provider .permission .user [.«采集展示步数»] { required := [.«提供展示分析», .«明确授权健康权限»] },
    express .provider .permission .user [.«采集展示本人家人手填或同步健康轨迹设备运行位置等»]
      { required := [.«提供展示分析», .«已连接智能设备»] }]

-- 剪切板 · 使用淘口令或使用歌单导入时，平台对应的效果为读取剪切板
def paragraph_22769 : Clause :=
  clause 22769 "@22769" "5b9b4ae1702f24c6" [
    express .provider .effect .user [.«读取剪切板»] { alternatives := [.«使用淘口令», .«使用歌单导入»] }]

-- 开关 · 使用相应服务时，平台可能要求开启位置麦克风通讯录等
def paragraph_22803 : Clause :=
  clause 22803 "@22803" "256266f646b77063" [
    express .provider .possibility .user [.«要求开启位置麦克风通讯录等»] { required := [.«使用相应服务»] },
    express .user .permission .provider [.«逐项查看随时开关权限»],
    express .provider .permission .user [.«收用对应个人信息提供相关服务»] { required := [.«开启权限»] },
    express .user .effect .provider [.«取消对应授权且不影响此前处理»] { required := [.«关闭权限»] },
    express .provider .duty .user [.«停止依对应权限收用»] { required := [.«关闭权限»] },
    express .provider .effect .user [.«不能继续提供对应服务»] { required := [.«关闭权限»] }]

-- 说明 · 用户可查看应用权限说明
def paragraph_23069 : Clause :=
  clause 23069 "@23069" "b814eeb46d99a6ec" [
    express .user .permission .provider [.«查看应用权限说明»]] (needs := ["应用权限说明"])

-- 告知 · 未提及服务收集信息时，平台应另告内容范围目的并征同意
def paragraph_23092 : Clause :=
  clause 23092 "@23092" "5a281e5995a318e5" [
    express .provider .duty .user [.«另告内容范围目的并征同意»] { required := [.«未提及服务收集信息»] }]

-- 语音 · 唤醒设备时，平台对应的效果为启麦自动记录会话音频并执行指令
def paragraph_23244 : Clause :=
  clause 23244 "@23244" "c373234ca8ed326a" [
    express .provider .effect .user [.«启麦自动记录会话音频并执行指令»] { required := [.«唤醒设备»] },
    express .provider .possibility .user [.«以语音素材训练改进模型»]
      { required := [.«收集语音素材»],
        excluded := [.«已关闭语音训练»] },
    express .provider .ban .user [.«将音频与账号标识关联»],
    express .provider .duty .user [.«限时修饰等进一步匿名化»] { required := [.«已收音频»] },
    express .user .permission .provider [.«关闭语音训练»],
    express .provider .duty .user [.«停止用音频文件训练»] { required := [.«已关闭语音训练»] },
    express .provider .possibility .user [.«应答准确度受影响»] { required := [.«已关闭语音训练»] }]

-- 远场 · 远场模式且唤醒功能开启且听到唤醒词时，平台对应的效果为唤醒设备
def paragraph_23651 : Clause :=
  clause 23651 "@23651" "9ffffd2f18bc88d5" [
    express .provider .effect .user [.«唤醒设备»] { required := [.«远场模式», .«唤醒功能开启», .«听到唤醒词»] },
    express .provider .ban .user [.«收集语音»]
      { required := [.«远场模式», .«唤醒功能开启»],
        excluded := [.«听到唤醒词»] },
    express .user .permission .provider [.«设置闭麦时长»],
    express .user .advice .provider [.«关闭收音或不唤醒»] { required := [.«拒绝收集语音»] },
    express .user .effect .provider [.«无法获得语音服务»] { alternatives := [.«已闭麦», .«未唤醒»] }]

-- 近场 · 近场模式且持续按住开麦键时，平台对应的效果为持续收音
def paragraph_23839 : Clause :=
  clause 23839 "@23839" "53f9cb7b101cb5e4" [
    express .provider .effect .user [.«持续收音»] { required := [.«近场模式», .«持续按住开麦键»] },
    express .provider .ban .user [.«收集语音»] { required := [.«近场模式»], excluded := [.«持续按住开麦键»] },
    express .user .advice .provider [.«松开开麦键»] { required := [.«拒绝收集语音», .«近场模式»] },
    express .user .effect .provider [.«无法获得语音服务»] { required := [.«近场模式», .«已松开»] }]

-- 酒店 · 使用酒店版本时，用户无须登录精灵或淘宝账号
def paragraph_23971 : Clause :=
  clause 23971 "@23971" "e2befe33fa421c01" [
    express .user .noDuty .provider [.«登录精灵或淘宝账号»] { required := [.«使用酒店版本»] },
    express .external .effect .provider [.«酒店或后台管理员绑定登录»] { required := [.«使用酒店版本»] },
    express .provider .effect .user [.«移除摄像头且不反馈完整原文», .«转成酒店标准服务指令»] { required := [.«使用酒店版本»] },
    express .provider .ban .user [.«接收记录转达非标准指令»] { required := [.«使用酒店版本»] },
    express .provider .possibility .user [.«集成第三方系统服务»] { required := [.«使用酒店版本»] },
    express .user .duty .provider [.«阅读第三方隐私后自主选择»] { required := [.«使用酒店第三方服务前»] },
    express .provider .duty .user [.«屏幕提示来自第三方»]
      { required := [.«使用酒店第三方服务»] }]
    (needs := ["第三方隐私说明"])

-- 附加 · 使用语音助手附加服务时，平台可能采集使用附加信息
def paragraph_24453 : Clause :=
  clause 24453 "@24453" "f57ab3cf41643c29" [
    express .provider .possibility .user [.«采集使用附加信息»] { required := [.«使用语音助手附加服务»] },
    express .user .effect .provider [.«不影响成为用户及基本语音»] { required := [.«拒供附加信息»] },
    express .user .possibility .provider [.«相关体验受限»] { required := [.«拒供附加信息»] }]

-- 识别 · 开启相机权限时，用户可扫码识物通话拍摄用于各项识别看护
def paragraph_24622 : Clause :=
  clause 24622 "1@24622" "21cd583ae5dd3a1e" [
    express .user .permission .provider [.«扫码识物通话拍摄用于各项识别看护»] { required := [.«开启相机权限»] },
    express .user .duty .provider [.«另签功能须知»] { required := [.«启用相关功能»] },
    express .provider .effect .user [.«摄像采集部分面部特征用于识别儿童»]
      { required := [.«开启智能童脸识别»] }]
    (needs := ["儿童模式自动切换须知", "功能使用须知"])

-- 相册 · 开启相册权限时，用户可上传照片视频制家庭相册并在带屏端展示
def paragraph_24913 : Clause :=
  clause 24913 "2@24913" "c3b953d288f90c07" [
    express .user .permission .provider [.«上传照片视频制家庭相册并在带屏端展示»] { required := [.«开启相册权限»] }]

-- 家庭 · 特定版本且用户主动开启且明确授权且录入面部声纹等时，平台对应的效果为模糊分析年龄性别家庭身份并个性推荐
def paragraph_25021 : Clause :=
  clause 25021 "@25021" "05df969374696b6e" [
    express .provider .effect .user [.«模糊分析年龄性别家庭身份并个性推荐»]
      { required := [.«特定版本», .«用户主动开启», .«明确授权», .«录入面部声纹等»] },
    express .provider .ban .user [.«识别社会身份»] { required := [.«家庭推荐»] },
    express .provider .ban .user [.«采集对应信息»] { excluded := [.«明确授权»] },
    express .provider .ban .user [.«采集对应信息»] { excluded := [.«用户主动开启»] }]

-- 关闭 · 用户可经个性化推荐设置一并关闭家庭推荐
def paragraph_25255 : Clause :=
  clause 25255 "@25255" "1235c8032b8c5e44" [
    express .user .permission .provider [.«经个性化推荐设置一并关闭家庭推荐»]] (sources := [25021])

-- 物联 · 使用适配物联设备时，平台对应的效果为采集连接控制所需信息
def paragraph_25325 : Clause :=
  clause 25325 "@25325" "d88af0853d59fbc3" [
    express .provider .effect .user [.«采集连接控制所需信息»] { required := [.«使用适配物联设备»] }]

-- 连接 · 用户可应用或带屏设备手动添加或自动发现连接
def paragraph_25448 : Clause :=
  clause 25448 "@25448" "8b3cc922607cff29" [
    express .user .permission .provider [.«应用或带屏设备手动添加或自动发现连接»]]

-- 自动 · 用户可语音发起扫描连接、拒绝连接、在发现设置关闭扫描
def paragraph_25517 : Clause :=
  clause 25517 "@25517" "34de421361bbcf3a" [
    express .user .permission .provider [.«语音发起扫描连接», .«拒绝连接», .«在发现设置关闭扫描»],
    express .provider .permission .user [.«自动识别附近设备并提示帮助连接»]
      { required := [.«已开始使用精灵设备»],
        excluded := [.«已关闭发现»] }]

-- 闪电连 · 淘宝购生态设备时，用户可订单页管理及下单前关闭闪电连
def paragraph_25745 : Clause :=
  clause 25745 "@25745" "8a67f440a3ac2438" [
    express .user .permission .provider [.«订单页管理及下单前关闭闪电连»] { required := [.«淘宝购生态设备»] },
    express .provider .permission .user [.«获取当前淘宝订单信息»] { required := [.«淘宝购生态设备», .«同意闪电连»] },
    express .provider .effect .user [.«自动连接»]
      { required := [.«淘宝购生态设备», .«同意闪电连», .«已通电», .«在连接范围»] }]

-- 连接信息 · 连接管理物联设备时，平台可能为连接发现管理收集网络位置账号手机设备及绑定关系
def paragraph_25866 : Clause :=
  clause 25866 "@25866" "50a140fde9529c0f" [
    express .provider .possibility .user [.«为连接发现管理收集网络位置账号手机设备及绑定关系»]
      { required := [.«连接管理物联设备»] }]

-- 账号 · 连接管理物联设备时，平台可能收集淘宝账号昵称头像
def paragraph_26006 : Clause :=
  clause 26006 "1(1)@26006" "a3b72101b7454583" [
    express .provider .possibility .user [.«收集淘宝账号昵称头像»]
      { required := [.«连接管理物联设备»] }] (sources := [25866])

-- 手机 · 连接管理物联设备时，平台可能收集型号系统环境标识及获权位置传感器
def paragraph_26034 : Clause :=
  clause 26034 "1(2)@26034" "893180312caa916d" [
    express .provider .possibility .user [.«收集型号系统环境标识及获权位置传感器»]
      { required := [.«连接管理物联设备»] }] (sources := [25866])

-- 网络 · 连接管理物联设备时，平台可能依类型收集网络标识密码及设备蓝牙地址等
def paragraph_26146 : Clause :=
  clause 26146 "1(3)" "aac25ce1759f1b99" [
    express .provider .possibility .user [.«依类型收集网络标识密码及设备蓝牙地址等»]
      { required := [.«连接管理物联设备»] }] (sources := [25866])

-- 管理 · 用户可经应用带屏音箱或语音管理
def paragraph_26267 : Clause :=
  clause 26267 "@26267" "e2ced841a34ce7ee" [
    express .user .permission .provider [.«经应用带屏音箱或语音管理»]]

-- 日志 · 原引第一条第四项，保留其实际题名差异
def paragraph_26303 : Clause :=
  clause 26303 "@26303" "038fdaa3a9ce308e" [
    express .provider .effect .user [.«通常采集品牌型号图片空间标识等»] { required := [.«管理物联设备»] },
    express .provider .effect .user [.«日志记录使用时间指令状态执行»]
      { required := [.«使用物联设备»] }]
    (needs := ["第一条第四项"])

-- 特殊 · 面板和摄像设备
def paragraph_26430 : Clause :=
  clause 26430 "@26430" "b294f6a86ae2d94e" [] (reason := "面板和摄像设备")

-- 面板 · 账号设备至少一件时，平台对应的效果为应用及带屏设备展示设备面板提供触控
def paragraph_26436 : Clause :=
  clause 26436 "2(1)" "1fad6523ad715893" [
    express .provider .effect .user [.«应用及带屏设备展示设备面板提供触控»]
      { required := [.«账号设备至少一件»] }] (sources := [26430])

-- 摄像 · 摄像设备回看时，平台可云存储图像视频
def paragraph_26553 : Clause :=
  clause 26553 "2(2)" "d7e8ab348b7d709b" [
    express .provider .permission .user [.«云存储图像视频»] { required := [.«摄像设备回看»] },
    express .user .permission .provider [.«本地下载或删除»] { required := [.«摄像设备回看»] },
    express .provider .effect .user [.«需要手机存储权限»] { required := [.«下载回看内容»] }] (sources := [26430])

-- 房间 · 构建家庭管理时，平台可能采集房间设置
def paragraph_26679 : Clause :=
  clause 26679 "@26679" "a1e8d2de04a21b19" [
    express .provider .possibility .user [.«采集房间设置»] { required := [.«构建家庭管理»] }]

-- 场景 · 用户可创建规则联动并在应用管理场景
def paragraph_26781 : Clause :=
  clause 26781 "@26781" "16e0202f6703ff89" [
    express .user .permission .provider [.«创建规则联动并在应用管理场景»],
    express .provider .effect .user [.«依设备操作特点推荐场景»] { required := [.«创建智能场景»] }]

-- 共享 · 用户可通过精灵账号共享设备、从共享管理控制分享
def paragraph_26965 : Clause :=
  clause 26965 "@26965" "d7a40eb4f20f9ff3" [
    express .user .permission .provider [.«通过精灵账号共享设备», .«从共享管理控制分享»],
    express .otherUser .permission .user [.«控制已分享设备»] { required := [.«已获设备分享»] },
    express .provider .possibility .user [.«收集双方账号标识及设备共享信息以共控和显示状态»] { required := [.«使用共享功能»] }]

-- 推荐 · 已绑定智能设备时，平台可能使用绑定资料推荐可联动设备
def paragraph_27180 : Clause :=
  clause 27180 "@27180" "8a7d557516117b96" [
    express .provider .possibility .user [.«使用绑定资料推荐可联动设备»] { required := [.«已绑定智能设备»] }]

-- 升级 · 平台可能以应用版本和手机型号提供应用升级、收集设备列表版本提供固件升级
def paragraph_27259 : Clause :=
  clause 27259 "@27259" "50d5461a268079d5" [
    express .provider .possibility .user [.«以应用版本和手机型号提供应用升级», .«收集设备列表版本提供固件升级»]]

-- 移动 · 控制两轮车车载等设备
def paragraph_27407 : Clause :=
  clause 27407 "@27407" "e92b387a5b21495b" [] (reason := "控制两轮车车载等设备")

-- 管理 · 移动物联远程管理时，平台可能要求蓝牙和授权位置判断管理权
def paragraph_27466 : Clause :=
  clause 27466 "8(1)" "83a7bdc7bfcdc744" [
    express .provider .possibility .user [.«要求蓝牙和授权位置判断管理权»]
      { required := [.«移动物联远程管理»] }] (sources := [27407])

-- 展示 · 移动物联远程管理时，平台对应的效果为获取展示设备状态流量定位等
def paragraph_27518 : Clause :=
  clause 27518 "8(2)" "06531b1c61ee36c7" [
    express .provider .effect .user [.«获取展示设备状态流量定位等»] { required := [.«移动物联远程管理»] },
    express .user .duty .provider [.«同意厂商同步信息»] { required := [.«移动物联远程管理»] }] (sources := [27407])

-- 提示 · 同意自动提示时，用户应自主设置
def paragraph_27627 : Clause :=
  clause 27627 "8(3)" "b763067325ae829b" [
    express .user .duty .provider [.«自主设置»] { required := [.«同意自动提示»] },
    express .provider .permission .user [.«发送通知»]
      { required := [.«同意自动提示», .«达到触发条件»] }] (sources := [27407])

-- 报警 · 支持手机异常提示且设备异常时，平台可向绑定手机发短信警报
def paragraph_27675 : Clause :=
  clause 27675 "8(4)" "46d0f3a0980aaafd" [
    express .provider .permission .user [.«向绑定手机发短信警报»]
      { required := [.«支持手机异常提示», .«设备异常»] }] (sources := [27407])

-- 面容 · 物联产品有识别功能时，第三方对应的效果为设备方负责收用人脸信息
def paragraph_27749 : Clause :=
  clause 27749 "@27749" "c3fc5acac8220d0e" [
    express .external .effect .provider [.«设备方负责收用人脸信息»] { required := [.«物联产品有识别功能»] },
    express .provider .effect .user [.«仅提供设备连接控制»] { required := [.«物联产品有识别功能»] }]

-- 人脸 · 已连接支持识别的物联设备时，用户可开关人脸识别及增删人脸素材
def paragraph_27830 : Clause :=
  clause 27830 "@27830" "296a94d540eaa9fd" [
    express .user .permission .provider [.«开关人脸识别及增删人脸素材»] { required := [.«已连接支持识别的物联设备»] },
    express .provider .effect .user [.«标记并推送消息»] { required := [.«识别到被标注人脸»] },
    express .user .duty .provider [.«遵法不侵权»] { required := [.«使用人脸识别»] }] (sources := [27749])

-- 反馈 · 质疑识别结果时，用户可向设备方反馈
def paragraph_28146 : Clause :=
  clause 28146 "@28146" "f9815ee8e2331359" [
    express .user .permission .provider [.«向设备方反馈»] { required := [.«质疑识别结果»] },
    express .external .possibility .provider [.«收集主动反馈的问题视频»] { required := [.«向设备方反馈»] },
    express .provider .possibility .user [.«收集主动反馈的问题视频»] { required := [.«向平台反馈»] },
    express .group .ban .provider [.«用于模型算法优化以外目的»]
      { required := [.«反馈识别视频»] }] (sources := [27749])

-- 快捷 · 用户可选择快捷验证或仍输密码
def paragraph_28271 : Clause :=
  clause 28271 "@28271" "c9975c3b3daf1967" [
    express .user .permission .provider [.«选择快捷验证或仍输密码»],
    express .provider .effect .user [.«调用手机系统验证仅接收结果»] { required := [.«使用快捷验证»] },
    express .provider .ban .user [.«收集生物信息»] { required := [.«使用快捷验证»] }]

-- 淘宝 · 使用淘宝服务时，第三方可能收用相关信息
def paragraph_28462 : Clause :=
  clause 28462 "@28462" "10293641ab3d2e5f" [
    express .external .possibility .provider [.«收用相关信息»] { required := [.«使用淘宝服务»] },
    express .user .effect .provider [.«不影响注册基本浏览»] { required := [.«拒供附加资料»] },
    express .user .possibility .provider [.«部分体验受限»]
      { required := [.«拒供附加资料»] }]
    (needs := ["淘宝平台隐私权政策"])

-- 推荐 · 使用淘宝模块时，第三方对应的效果为依绑定账号在淘宝模块收用浏览搜索记录、结合设备日志获权信息预测排序并引入多样性
def paragraph_28722 : Clause :=
  clause 28722 "@28722" "5e7bddc973d0966c" [
    express .external .effect .provider [.«依绑定账号在淘宝模块收用浏览搜索记录», .«结合设备日志获权信息预测排序并引入多样性»]
      { required := [.«使用淘宝模块»] },
    express .external .possibility .provider [.«跨应用推荐广告及商业短信»],
    express .provider .effect .user [.«主播应用等不涉及个性展示»],
    express .user .permission .provider [.«在淘宝关闭推荐和广告»]] (needs := ["淘宝平台隐私权政策"])

-- 删除 · 用户可在足迹和历史搜索删除记录
def paragraph_29262 : Clause :=
  clause 29262 "1@29262" "e6d196e19fc3b543" [
    express .user .permission .provider [.«在足迹和历史搜索删除记录»]] (sources := [28722])

-- 广告 · 用户可回复短信或其他方式退订淘宝广告
def paragraph_29310 : Clause :=
  clause 29310 "2@29310" "6f64a216920b21fb" [
    express .user .permission .provider [.«回复短信或其他方式退订淘宝广告»]] (sources := [28722])

-- 排序 · 淘宝搜索时，用户可筛选销量价格或通用排序
def paragraph_29365 : Clause :=
  clause 29365 "3@29365" "bf931c6e64527828" [
    express .user .permission .provider [.«筛选销量价格或通用排序»]
      { required := [.«淘宝搜索»] }] (sources := [28722])

-- 屏蔽 · 淘宝首页推荐或支付完成页推荐时，用户可长按屏蔽相似或类别
def paragraph_29447 : Clause :=
  clause 29447 "4@29447" "36dc9cba5ba1a67a" [
    express .user .permission .provider [.«长按屏蔽相似或类别»]
      { alternatives := [.«淘宝首页推荐», .«支付完成页推荐»] }] (sources := [28722])

-- 广告 · 用户可经淘宝广告管理设置个性广告
def paragraph_29536 : Clause :=
  clause 29536 "5@29536" "e2fa6c8c77b10996" [
    express .user .permission .provider [.«经淘宝广告管理设置个性广告»]] (sources := [28722])

-- 内容 · 用户可经淘宝推荐管理设置个性内容
def paragraph_29600 : Clause :=
  clause 29600 "6@29600" "f41294279848cc48" [
    express .user .permission .provider [.«经淘宝推荐管理设置个性内容»]] (sources := [28722])

-- 订单 · 订购官方自营或订购淘宝模块商品服务时，第三方对应的效果为淘宝生成订单并向精灵共享收件及订单信息
def paragraph_29677 : Clause :=
  clause 29677 "@29677" "71793be5019a1f08" [
    express .external .effect .provider [.«淘宝生成订单并向精灵共享收件及订单信息»]
      { alternatives := [.«订购官方自营», .«订购淘宝模块商品服务»] },
    express .user .duty .provider [.«按订购要求提供收件等信息»] { alternatives := [.«订购官方自营», .«订购淘宝模块商品服务»] },
    express .provider .effect .user [.«收集用于交易安全查询售后等已告知目的»] { required := [.«淘宝回流订单»] }]

-- 第三方 · 订购其他第三方服务商品时，平台可提供下单必要资料
def paragraph_29941 : Clause :=
  clause 29941 "@29941" "8f9081201171b4aa" [
    express .provider .permission .external [.«提供下单必要资料»] { required := [.«订购其他第三方服务商品»] },
    express .provider .permission .user [.«取得必要订单回流用于交易售后等»] { required := [.«订购其他第三方服务商品»] }]

-- 公开 · 用户可通过淘宝功能公开评价点赞分享
def paragraph_30205 : Clause :=
  clause 30205 "@30205" "4d20c993d55afd49" [
    express .user .permission .provider [.«通过淘宝功能公开评价点赞分享»]]

-- 提醒 · 用户被建议谨慎公开个人敏感信息
def paragraph_30262 : Clause :=
  clause 30262 "@30262" "e1abf4c179366c54" [
    express .user .advice .provider [.«谨慎公开个人敏感信息»],
    express .user .duty .provider [.«发布前取得监护同意»] { required := [.«涉儿童信息»] }] (sources := [30205])

-- 功能 · 用户可通过淘宝收藏加购关注分享
def paragraph_30416 : Clause :=
  clause 30416 "@30416" "062e09c2602d1e8a" [
    express .user .permission .provider [.«通过淘宝收藏加购关注分享»],
    express .external .effect .provider [.«收集对应日志用于功能等明示目的»] { required := [.«淘宝收藏加购关注分享»] }]

-- 查看 · 用户可通过淘宝收藏夹购物车查管
def paragraph_30587 : Clause :=
  clause 30587 "@30587" "be85f1735da91e8f" [
    express .user .permission .provider [.«通过淘宝收藏夹购物车查管»]] (sources := [30416])

-- 美妆 · 使用美妆镜时，用户可提供照片接受淘宝皮肤技术分析
def paragraph_30632 : Clause :=
  clause 30632 "@30632" "faf61fc27438e3ae" [
    express .user .permission .provider [.«提供照片接受淘宝皮肤技术分析»] { required := [.«使用美妆镜»] }]

-- 通话 · 平台对应的效果为支持同异账号设备应用间音视频通话
def paragraph_30720 : Clause :=
  clause 30720 "@30720" "73fbdb2b0c651c24" [
    express .provider .effect .user [.«支持同异账号设备应用间音视频通话»],
    express .external .effect .provider [.«浙江淘宝网络提供技术并收集通讯录与通话记录»] { required := [.«使用音视频通话»] }]

-- 看护 · 开启爱家看护时，平台对应的效果为应用向终端单向免接通
def paragraph_30890 : Clause :=
  clause 30890 "@30890" "7e5d5f45daf445bc" [
    express .provider .effect .user [.«应用向终端单向免接通»] { required := [.«开启爱家看护»] }]

-- 支付 · 完成订单支付时，用户应提供支付宝账号选择付款
def paragraph_30959 : Clause :=
  clause 30959 "@30959" "875a58a65692ded5" [
    express .user .duty .provider [.«提供支付宝账号选择付款»] { required := [.«完成订单支付»] },
    express .provider .effect .user [.«经组件等与支付宝共享双账号名订单设备反洗钱必要资料»] { required := [.«完成订单支付»] },
    express .provider .effect .user [.«向所选金融机构共享必要银行卡资料»] { required := [.«其他金融机构支付»] }]

-- 代付 · 用户可请人代付
def paragraph_31150 : Clause :=
  clause 31150 "@31150" "85daf42480f4a524" [
    express .user .permission .provider [.«请人代付»],
    express .user .duty .provider [.«提供代付人支付宝或手机号»] { required := [.«代付»] }]

-- 进度 · 支付确认售后争议所需时，平台可向交易方支付宝或金融机构收集支付进度
def paragraph_31188 : Clause :=
  clause 31188 "@31188" "ed1010e8d2e3984c" [
    express .provider .permission .user [.«向交易方支付宝或金融机构收集支付进度»] { required := [.«支付确认售后争议所需»] }]

-- 小程序 · 使用精灵小程序时，相关主体对应的效果为与蚂蚁小程序技术方共同支持并收集必要设备日志
def paragraph_31281 : Clause :=
  clause 31281 "@31281" "b759f70f28a3a23f" [
    express .group .effect .provider [.«与蚂蚁小程序技术方共同支持并收集必要设备日志»] { required := [.«使用精灵小程序»] }]

-- 电费 · 用户可绑定已关联淘宝的支付宝开启电费查询、解绑关闭电费查询
def paragraph_31493 : Clause :=
  clause 31493 "@31493" "92e7e862e5d1169d" [
    express .user .permission .provider [.«绑定已关联淘宝的支付宝开启电费查询», .«解绑关闭电费查询»],
    express .provider .effect .user [.«按页面收集账户账单信息»] { required := [.«使用电费查询»] }]

-- 技能 · 选择第三方技能或使用第三方技能时，平台可提供必要指令播放历史等
def paragraph_31647 : Clause :=
  clause 31647 "@31647" "3dc48b171e26ec47" [
    express .provider .permission .external [.«提供必要指令播放历史等»]
      { alternatives := [.«选择第三方技能», .«使用第三方技能»] },
    express .provider .permission .user [.«获取必要执行反馈播放历史等»]
      { alternatives := [.«选择第三方技能», .«使用第三方技能»] },
    express .user .duty .provider [.«选择前了解功能隐私并查第三方政策»],
    express .user .ban .provider [.«使用对应技能»] { required := [.«拒绝采集技能必要信息»] },
    express .user .effect .provider [.«不影响基本功能»] { required := [.«拒绝采集技能必要信息»] },
    express .provider .possibility .user [.«提供第三方及广告链接»]] (needs := ["第三方隐私政策"])

-- 语音 · 用户可经阿里通信或运营商普通通话、手动添加联系人
def paragraph_32013 : Clause :=
  clause 32013 "@32013" "9ebb47783d555255" [
    express .user .permission .provider [.«经阿里通信或运营商普通通话», .«手动添加联系人»],
    express .user .duty .provider [.«另签使用协议»] { required := [.«启用普通通话»] },
    express .provider .effect .user [.«收集通讯录»] { required := [.«开启通讯录权限»] }] (needs := ["通话协议"])

-- 电话 · 相关主体对应的效果为精灵与阿里巴巴通信技术北京共同提供
def paragraph_32192 : Clause :=
  clause 32192 "@32192" "a6332a9efe7ab62c" [
    express .group .effect .provider [.«精灵与阿里巴巴通信技术北京共同提供»],
    express .user .duty .provider [.«另签协议»] { required := [.«启用智能电话助理»] },
    express .group .effect .provider [.«收集手机号»] { required := [.«开通电话助理»] },
    express .user .duty .provider [.«开启发送短信权限»] { required := [.«设置接管»] },
    express .provider .effect .user [.«按场景呼叫转移»] { required := [.«完成接管设置»] },
    express .group .effect .provider [.«接收记录通话供查看»] { required := [.«助理接听»] },
    express .external .effect .provider [.«运营商按标准计呼转费通常每分钟一角»] { required := [.«转接号码应答»] },
    express .user .permission .provider [.«设置上限或关闭电话助理»]] (needs := ["电话助理使用协议"])

-- 组件 · 平台对应的效果为嵌入授权伙伴组件
def paragraph_32541 : Clause :=
  clause 32541 "@32541" "aeb42a5d17aeba79" [
    express .provider .effect .user [.«嵌入授权伙伴组件»],
    express .user .permission .provider [.«查看组件详情»]] (needs := ["组件详情"])

-- 检测 · 平台应严格检测接口组件并约定保护措施
def paragraph_32630 : Clause :=
  clause 32630 "@32630" "43ba2e2f26fc2ddd" [
    express .provider .duty .user [.«严格检测接口组件并约定保护措施»],
    express .external .duty .provider [.«按政策及保密安全措施处理»]
      { required := [.«授权合作»] }] (sources := [32541])

-- 上门 · 第三方对应的效果为安时达提供上门服务
def paragraph_32750 : Clause :=
  clause 32750 "@32750" "5a380ca02935e005" [
    express .external .effect .provider [.«安时达提供上门服务»],
    express .provider .effect .user [.«生成含商品地址联系支付备注等订单给合作方»] { required := [.«使用上门服务»] }]

-- 记录 · 用户被建议谨慎提供展示订单
def paragraph_32911 : Clause :=
  clause 32911 "@32911" "7e89f0d80a2091b8" [
    express .user .advice .provider [.«谨慎提供展示订单»],
    express .provider .effort .user [.«展示中可用前提下标识化处理»],
    express .group .effect .provider [.«用于核验交易结算配送查单广告分析客服售后»] { required := [.«上门服务订单»] },
    express .provider .duty .user [.«协助实名但不收身份证信息»]
      { required := [.«相关业务依法需实名»] }] (sources := [32750])

-- 活动 · 平台对应的效果为不定时发布营销众测
def paragraph_33119 : Clause :=
  clause 33119 "@33119" "8baabd7a46d92e7c" [
    express .provider .effect .user [.«不定时发布营销众测»],
    express .provider .possibility .user [.«要求活动报名抽奖兑奖个人资料»] { required := [.«参加特别活动»] },
    express .provider .duty .user [.«另告采集使用范围并获同意»] { required := [.«参加特别活动»] }]

-- 联办 · 参加联办活动且用户同意时，平台对应的效果为共享必要信息或绑定淘宝账号或同步进度
def paragraph_33286 : Clause :=
  clause 33286 "@33286" "29d889432793b739" [
    express .provider .effect .user [.«共享必要信息或绑定淘宝账号或同步进度»] { required := [.«参加联办活动», .«用户同意»] }]

-- 研究 · 参加特别活动时，平台可能活动资料用于研发统计分析
def paragraph_33414 : Clause :=
  clause 33414 "@33414" "4077a43ccc973baa" [
    express .provider .possibility .user [.«活动资料用于研发统计分析»] { required := [.«参加特别活动»] },
    express .provider .possibility .user [.«活动资料另用»] { required := [.«参加特别活动», .«经同意其他用途»] }]

-- 核验 · 按活动页提供手机号账号证件等时，平台对应的效果为核对身份真实唯一
def paragraph_33477 : Clause :=
  clause 33477 "@33477" "5c8f1f58f255fa52" [
    express .provider .effect .user [.«核对身份真实唯一»] { required := [.«按活动页提供手机号账号证件等»] },
    express .provider .priority .user [.«所需身份资料»] (takesPriority := ["活动页面"])] (needs := ["活动页面"])

-- 发放 · 按活动页提供收件信息时，平台对应的效果为发实物奖品纪念品测试品
def paragraph_33560 : Clause :=
  clause 33560 "@33560" "a7c80dc2c2111246" [
    express .provider .effect .user [.«发实物奖品纪念品测试品»] { required := [.«按活动页提供收件信息»] },
    express .provider .priority .user [.«发放资料»] (takesPriority := ["活动页面"])] (needs := ["活动页面"])

-- 限制 · 相关活动资料时，平台应严格保护仅用于对应活动
def paragraph_33638 : Clause :=
  clause 33638 "@33638" "54d004a197840849" [
    express .provider .duty .user [.«严格保护仅用于对应活动»] { required := [.«相关活动资料»] },
    express .provider .ban .user [.«挪作他用»] { required := [.«相关活动资料»] }]

def agreement : Agreement where
  version := "alibaba-tmallgenie-privacy-cn-dc3dbced55706ba0"
  operator := "浙江艾克斯精灵人工智能科技有限公司及其关联公司"
  clauses := [
    paragraph_50, paragraph_189, paragraph_209, paragraph_284,
    paragraph_400, paragraph_724, paragraph_920, paragraph_1113,
    paragraph_1177, paragraph_1404, paragraph_1479, paragraph_1591,
    paragraph_1765, paragraph_3024, paragraph_3380, paragraph_3450,
    paragraph_3526, paragraph_3670, paragraph_3723, paragraph_3936,
    paragraph_4069, paragraph_4171, paragraph_4315, paragraph_4499,
    paragraph_4550, paragraph_4567, paragraph_4610, paragraph_4642,
    paragraph_4658, paragraph_4766, paragraph_4820, paragraph_4913,
    paragraph_5012, paragraph_5020, paragraph_5134, paragraph_5350,
    paragraph_5394, paragraph_5681, paragraph_5999, paragraph_6221,
    paragraph_6609, paragraph_6716, paragraph_6838, paragraph_6980,
    paragraph_7121, paragraph_7143, paragraph_7169, paragraph_7186,
    paragraph_7339, paragraph_7483, paragraph_7705, paragraph_7882,
    paragraph_8015, paragraph_8083, paragraph_8151, paragraph_8250,
    paragraph_8457, paragraph_8502, paragraph_8765, paragraph_8958,
    paragraph_9026, paragraph_9204, paragraph_9277, paragraph_9543,
    paragraph_9744, paragraph_9878, paragraph_10016, paragraph_10093,
    paragraph_10231, paragraph_10490, paragraph_10566, paragraph_10593,
    paragraph_10618, paragraph_10661, paragraph_10697, paragraph_10716,
    paragraph_10917, paragraph_11043, paragraph_11205, paragraph_11224,
    paragraph_11276, paragraph_11327, paragraph_11415, paragraph_11522,
    paragraph_11576, paragraph_11801, paragraph_11906, paragraph_12016,
    paragraph_12227, paragraph_12335, paragraph_12404, paragraph_12596,
    paragraph_12855, paragraph_13024, paragraph_13069, paragraph_13146,
    paragraph_13224, paragraph_13297, paragraph_13401, paragraph_13589,
    paragraph_13668, paragraph_13752, paragraph_13932, paragraph_13966,
    paragraph_14009, paragraph_14132, paragraph_14155, paragraph_14191,
    paragraph_14323, paragraph_14441, paragraph_14497, paragraph_14617,
    paragraph_14702, paragraph_14745, paragraph_14813, paragraph_14857,
    paragraph_15082, paragraph_15180, paragraph_15376, paragraph_15509,
    paragraph_15556, paragraph_15579, paragraph_15595, paragraph_15614,
    paragraph_15693, paragraph_15822, paragraph_15969, paragraph_16205,
    paragraph_16351, paragraph_16653, paragraph_16695, paragraph_16758,
    paragraph_16792, paragraph_16954, paragraph_17080, paragraph_17140,
    paragraph_17201, paragraph_17248, paragraph_17290, paragraph_17360,
    paragraph_17457, paragraph_17516, paragraph_17585, paragraph_17639,
    paragraph_17674, paragraph_17697, paragraph_17727, paragraph_17754,
    paragraph_17788, paragraph_17817, paragraph_17895, paragraph_18007,
    paragraph_18043, paragraph_18188, paragraph_18255, paragraph_18302,
    paragraph_18333, paragraph_18358, paragraph_18399, paragraph_18515,
    paragraph_18559, paragraph_18624, paragraph_18791, paragraph_18853,
    paragraph_18975, paragraph_19094, paragraph_19200, paragraph_19259,
    paragraph_19335, paragraph_19475, paragraph_19504, paragraph_19521,
    paragraph_19545, paragraph_19569, paragraph_19598, paragraph_19632,
    paragraph_19671, paragraph_19707, paragraph_19782, paragraph_19796,
    paragraph_19808, paragraph_19831, paragraph_19959, paragraph_20104,
    paragraph_20294, paragraph_20427, paragraph_20515, paragraph_20666,
    paragraph_20752, paragraph_20807, paragraph_20825, paragraph_20864,
    paragraph_20903, paragraph_20930, paragraph_20960, paragraph_20996,
    paragraph_21030, paragraph_21064, paragraph_21173, paragraph_21204,
    paragraph_21454, paragraph_21644, paragraph_21850, paragraph_21996,
    paragraph_22093, paragraph_22222, paragraph_22354, paragraph_22492,
    paragraph_22769, paragraph_22803, paragraph_23069, paragraph_23092,
    paragraph_23244, paragraph_23651, paragraph_23839, paragraph_23971,
    paragraph_24453, paragraph_24622, paragraph_24913, paragraph_25021,
    paragraph_25255, paragraph_25325, paragraph_25448, paragraph_25517,
    paragraph_25745, paragraph_25866, paragraph_26006, paragraph_26034,
    paragraph_26146, paragraph_26267, paragraph_26303, paragraph_26430,
    paragraph_26436, paragraph_26553, paragraph_26679, paragraph_26781,
    paragraph_26965, paragraph_27180, paragraph_27259, paragraph_27407,
    paragraph_27466, paragraph_27518, paragraph_27627, paragraph_27675,
    paragraph_27749, paragraph_27830, paragraph_28146, paragraph_28271,
    paragraph_28462, paragraph_28722, paragraph_29262, paragraph_29310,
    paragraph_29365, paragraph_29447, paragraph_29536, paragraph_29600,
    paragraph_29677, paragraph_29941, paragraph_30205, paragraph_30262,
    paragraph_30416, paragraph_30587, paragraph_30632, paragraph_30720,
    paragraph_30890, paragraph_30959, paragraph_31150, paragraph_31188,
    paragraph_31281, paragraph_31493, paragraph_31647, paragraph_32013,
    paragraph_32192, paragraph_32541, paragraph_32630, paragraph_32750,
    paragraph_32911, paragraph_33119, paragraph_33286, paragraph_33414,
    paragraph_33477, paragraph_33560, paragraph_33638]

end Lean4Terms.Corporations.Alibaba.TmallGenie.CN.Privacy.Effective20250905Hdc3dbced
