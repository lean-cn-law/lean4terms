import Lean4Terms.Domains.Terms.Agreement

namespace Lean4Terms.Corporations.Alibaba.Damai.CN.HelpAgreement.Effective20240326H4a34e1bc

open Lean4Terms.Agreements

-- 平台与提示 · 网站、应用、移动网页及小程序的共同入口
def paragraph_756 : Clause :=
  clause 756 "@756" "23871df402103d3d" [
    express .user .duty .provider [.«使用前阅读并注意加粗条款»]]

-- 成立 · 依页面完成注册信息且同意协议时，双方对应的效果为协议成立生效
def paragraph_924 : Clause :=
  clause 924 "1" "d6b68da96ea1e051" [
    express .parties .effect .provider [.«协议成立生效»] { required := [.«依页面完成注册信息», .«同意协议»] }]

-- 补充与年龄 · 选择相应服务时，用户应同意所选服务条款
def paragraph_973 : Clause :=
  clause 973 "2" "126c911b4cdb1ba2" [
    express .user .duty .provider [.«同意所选服务条款»] { required := [.«选择相应服务»] },
    express .minor .duty .provider [.«监护参与下注册使用»] { required := [.«未满十八岁»] },
    express .minor .effect .provider [.«下单视为符合监护条件»] { required := [.«未满十八岁», .«已下单»] },
    express .guardian .liability .provider [.«按法律协议承担责任»] { required := [.«未满十八岁», .«已下单»] },
    express .minor .liability .provider [.«按法律协议承担责任»]
      { required := [.«未满十八岁», .«已下单»] }]
    (needs := ["订票服务条款", "新增服务条款"])

-- 异议 · 有疑问时，用户可询问条款
def paragraph_1128 : Clause :=
  clause 1128 "2@1128" "31d3e9904d0b62b3" [
    express .user .permission .provider [.«询问条款»] { required := [.«有疑问»] },
    express .provider .duty .user [.«解释条款»] { required := [.«收到用户咨询»] },
    express .user .permission .provider [.«停止注册», .«拒绝服务»]
      { alternatives := [.«条款有异议», .«无法准确理解»] }]

-- 变更 · 已公布的协议与规则或将来发布并合理通知的规则时，双方对应的效果为补充与正文同效
def paragraph_1258 : Clause :=
  clause 1258 "3" "53d509810e33c991" [
    express .parties .effect .provider [.«补充与正文同效»]
      { alternatives := [.«已公布的协议与规则», .«将来发布并合理通知的规则»] },
    express .provider .power .user [.«酌改协议»]
      { alternatives := [.«规范变动», .«主管要求», .«服务变化», .«其他变更事由»] },
    express .provider .duty .user [.«公告或弹窗通知»] { required := [.«修改协议»] },
    express .provider .possibility .user [.«多处展示或多次确认»] { required := [.«修改协议»] },
    express .parties .effect .provider [.«自首次确认同意日起生效»] { required := [.«首次确认新版»] },
    express .user .permission .provider [.«立即停用»] { required := [.«不接受变更»] },
    express .user .effect .provider [.«视为知悉接受变动»] { required := [.«变动后继续用»] }]

-- 购票 · 用户可查询演出赛事场次信息选购
def paragraph_1541 : Clause :=
  clause 1541 "1@1541" "a8dcb5151f52ba2f" [
    express .user .permission .provider [.«查询演出赛事场次信息选购»]]

-- 核验 · 平台应售票前审慎查阅项目审批及主承办证照资质
def paragraph_1609 : Clause :=
  clause 1609 "2@1609" "7364a9f90251a51a" [
    express .provider .duty .user [.«售票前审慎查阅项目审批及主承办证照资质»],
    express .provider .disclaimer .user [.«保证资料真实及如期举行质量»] { required := [.«非大麦主办»] }]

-- 实名 · 依法须实名或特殊项目行政要求时，用户应实名认证
def paragraph_1752 : Clause :=
  clause 1752 "3@1752" "ef9478fcfcb3acde" [
    express .user .duty .provider [.«实名认证»] { alternatives := [.«依法须实名», .«特殊项目行政要求»] },
    express .provider .effect .user [.«不能提供相应服务»]
      { alternatives := [.«依法须实名», .«特殊项目行政要求»],
        excluded := [.«已完成实名»] }]

-- 其他商品 · 用户可购买衍生品券卡等
def paragraph_1828 : Clause :=
  clause 1828 "4" "de83b3f9d1a8725b" [
    express .user .permission .provider [.«购买衍生品券卡等»],
    express .provider .priority .user [.«其他商品内容提供方和规则»]
      (takesPriority := ["商品页面"])]
    (needs := ["商品页面"])

-- 发布 · 用户可发布演出赛事评论话题图片视频
def paragraph_1903 : Clause :=
  clause 1903 "5" "6ff2da864796ced3" [
    express .user .permission .provider [.«发布演出赛事评论话题图片视频»],
    express .provider .effect .user [.«仅提供存储空间»],
    express .userOrThird .liability .provider [.«内容提供者承担责任»],
    express .provider .disclaimer .user [.«内容责任»],
    express .provider .power .user [.«停止展示保存记录报告机关»]]

-- 中止与终止 · 平台有权变更中断终止部分或全部服务、随实际调整服务
def paragraph_2109 : Clause :=
  clause 2109 "1@2109" "fca75272d52ac685" [
    express .provider .power .user [.«变更中断终止部分或全部服务», .«随实际调整服务»],
    express .provider .effort .user [.«事先公告»] { required := [.«调整服务»] },
    express .provider .duty .user [.«提前三十日以上公示»] { required := [.«终止服务»] }]

-- 冻结 · 收到行政或司法机关通知，排除收到书面解除通知时，平台有权立即中断冻结账户及余额
def paragraph_2207 : Clause :=
  clause 2207 "2@2207" "8c6df7d369254317" [
    express .provider .power .user [.«立即中断冻结账户及余额»]
      { required := [.«收到行政或司法机关通知»],
        excluded := [.«收到书面解除通知»] },
    express .provider .effect .user [.«恢复账户余额»] { required := [.«依机关通知已冻结», .«收到书面解除通知»] }]

-- 密码 · 大麦已注册时，用户可随时改密码
def paragraph_2301 : Clause :=
  clause 2301 "1@2301" "85e6fbde0d145f1c" [
    express .user .permission .provider [.«随时改密码»] { required := [.«大麦已注册»] },
    express .user .duty .provider [.«谨慎保存使用密码»] { required := [.«大麦已注册»] }]

-- 安全 · 用户应保密账户名昵称密码
def paragraph_2347 : Clause :=
  clause 2347 "2@2347" "f5538ecb47167840" [
    express .user .duty .provider [.«保密账户名昵称密码»],
    express .user .liability .provider [.«凭账户发生的所有活动»]]

-- 采集 · 大麦已注册且服务必要时，平台可能收集姓名性别生日邮箱银行卡收货地址等
def paragraph_2431 : Clause :=
  clause 2431 "2(1)" "17806cce2cd36ad5" [
    express .provider .possibility .user [.«收集姓名性别生日邮箱银行卡收货地址等»]
      { required := [.«大麦已注册», .«服务必要»] }] (sources := [2347])

-- 登出 · 每次上网结束时，用户应正确登出
def paragraph_2490 : Clause :=
  clause 2490 "2(2)" "b72abc5b380b8e92" [
    express .user .duty .provider [.«正确登出»] { required := [.«每次上网结束»] },
    express .provider .disclaimer .user [.«未登出所致损失»] { required := [.«未按要求退出»] },
    express .provider .effect .user [.«处理请求需合理时间»],
    express .provider .disclaimer .user [.«行动前已生后果»]
      { required := [.«采取行动之前»] }] (sources := [2347])

-- 盗用 · 发现未授权使用时，用户可立即通知授权采取限制措施
def paragraph_2606 : Clause :=
  clause 2606 "2(3)" "414b7a1dca72c801" [
    express .user .permission .provider [.«立即通知授权采取限制措施»] { required := [.«发现未授权使用»] },
    express .provider .disclaimer .user [.«主动泄露或攻击诈骗损失»]
      { alternatives := [.«主动泄露而受损», .«遭攻击诈骗而受损»] },
    express .user .duty .external [.«向侵权人追偿»]
      { alternatives := [.«主动泄露而受损», .«遭攻击诈骗而受损»] }] (sources := [2347])

-- 账户财产 · 排除相关财产权益或平台同意时，用户不得转让赠与继承大麦账户
def paragraph_2728 : Clause :=
  clause 2728 "2(4)" "61c45376bdf9d396" [
    express .user .ban .provider [.«转让赠与继承大麦账户»] { excluded := [.«相关财产权益», .«平台同意»] },
    express .user .ban .provider [.«转让赠与继承大麦账户»]
      { excluded := [.«相关财产权益», .«有法律规定», .«有司法裁定»] }] (sources := [2347])

-- 限制对象 · 用户应保证非受限人且不向其直接间接提供资金商品服务
def paragraph_2793 : Clause :=
  clause 2793 "3@2793" "95895334c4c8e146" [
    express .user .duty .provider [.«保证非受限人且不向其直接间接提供资金商品服务»],
    express .user .duty .provider [.«停用»] { alternatives := [.«系受制裁限制对象», .«向受限对象提供资金商品服务»] },
    express .user .possibility .provider [.«不能正常注册使用»]
      { alternatives := [.«系受制裁限制对象», .«向受限对象提供资金商品服务»] }]

-- 履约主体 · 服务需要时，平台有权变更增加履约方
def paragraph_2908 : Clause :=
  clause 2908 "4@2908" "5e584ed52c214359" [
    express .provider .power .user [.«变更增加履约方»] { required := [.«服务需要»] },
    express .user .effect .provider [.«视为同意新履约相对方»] { required := [.«履约方变动后继续用»] }]

-- 隐私 · 使用大麦时，平台可依政策收集使用分享存储保护个人信息
def paragraph_2981 : Clause :=
  clause 2981 "1@2981" "43158ad4c65462da" [
    express .provider .permission .user [.«依政策收集使用分享存储保护个人信息»] { required := [.«使用大麦»] },
    express .user .advice .provider [.«阅读完整隐私政策»]] (needs := ["大麦隐私权政策"])

-- 身份信息 · 用户应保证用户名昵称简介全部信息合法有权
def paragraph_3122 : Clause :=
  clause 3122 "2@3122" "21509892aab83099" [
    express .user .duty .provider [.«保证用户名昵称简介全部信息合法有权»],
    express .provider .power .user [.«删除或屏蔽用户名昵称简介»] { excluded := [.«合法拥有资料权利»] }]

-- 名称 · 用户不得使用领导人名人真名字号艺名笔名作资料
def paragraph_3218 : Clause :=
  clause 3218 "2(1)@3218" "d1078b18e5d3faa1" [
    express .user .ban .provider [.«使用领导人名人真名字号艺名笔名作资料»]] (sources := [3122])

-- 冒用 · 用户不得冒用机构名称作资料、使用不文明歧视侮辱猥亵字段
def paragraph_3251 : Clause :=
  clause 3251 "2(2)@3251" "4f58aabad3813271" [
    express .user .ban .provider [.«冒用机构名称作资料», .«使用不文明歧视侮辱猥亵字段»]] (sources := [3122])

-- 误导 · 用户不得使用歧义误导违法资料
def paragraph_3296 : Clause :=
  clause 3296 "2(3)@3296" "76d8bdf36259c7fd" [
    express .user .ban .provider [.«使用歧义误导违法资料»]] (sources := [3122])

-- 盗用 · 用户不得盗用头像资料或冒用他人名义
def paragraph_3322 : Clause :=
  clause 3322 "2(4)@3322" "dc5d49f69c9002cb" [
    express .user .ban .provider [.«盗用头像资料或冒用他人名义»]] (sources := [3122])

-- 侵权 · 用户不得使用侵害肖像版权商标商业秘密等的资料
def paragraph_3347 : Clause :=
  clause 3347 "2(5)" "45749d2172a789ce" [
    express .user .ban .provider [.«使用侵害肖像版权商标商业秘密等的资料»]] (sources := [3122])

-- 交易 · 用户不得使用强制诱导欺骗违规交易资料
def paragraph_3380 : Clause :=
  clause 3380 "2(6)" "c86aaebb865df29c" [
    express .user .ban .provider [.«使用强制诱导欺骗违规交易资料»]] (sources := [3122])

-- 禁限信息 · 用户不得使用其他规范禁限资料
def paragraph_3405 : Clause :=
  clause 3405 "2(7)" "d050b4cec1b7cdb7" [
    express .user .ban .provider [.«使用其他规范禁限资料»]] (sources := [3122])

-- 利益 · 用户不得使用可能损害平台和其他用户利益的资料
def paragraph_3450 : Clause :=
  clause 3450 "2(8)" "b5a31afb32662157" [
    express .user .ban .provider [.«使用可能损害平台和其他用户利益的资料»]] (sources := [3122])

-- 关联共享 · 年报披露的关联公司且改善服务且符合隐私政策时，平台可能共享必要个人信息
def paragraph_3474 : Clause :=
  clause 3474 "3@3474" "ed198a4fb537b59c" [
    express .provider .possibility .user [.«共享必要个人信息»]
      { required := [.«年报披露的关联公司», .«改善服务», .«符合隐私政策»] },
    express .provider .ban .user [.«共享非必要个人信息»]
      { required := [.«关联共享»] }]
    (needs := ["大麦隐私权政策", "集团最新年报"])

-- 权属 · 平台对应的效果为服务内容归平台或权利人
def paragraph_3678 : Clause :=
  clause 3678 "1@3678" "b515b3fd17a1290e" [
    express .provider .effect .user [.«服务内容归平台或权利人»],
    express .provider .effect .user [.«支撑软件系统及知识产权归平台»] { excluded := [.«另有约定»] },
    express .user .ban .provider [.«删改遮盖权利声明», .«展示使用处理商标»] { excluded := [.«大麦事先书面同意»] }]

-- 发布许可 · 上传内容或发布内容时，用户应保证有著作权或合法授权且不侵害第三方权益
def paragraph_3860 : Clause :=
  clause 3860 "2@3860" "0d0d4a56399fc0c3" [
    express .user .duty .provider [.«保证有著作权或合法授权且不侵害第三方权益»] { alternatives := [.«上传内容», .«发布内容»] },
    express .group .permission .provider [.«全球免费不可撤销无期限可转授权使用»]
      { alternatives := [.«上传内容», .«发布内容»] }]

-- 开发推广 · 大麦开发宣传等用途，上传内容或发布内容时，相关主体可复制翻译编入现有未来作品媒体技术
def paragraph_4001 : Clause :=
  clause 4001 "2(1)@4001" "ee55c4af77387ba8" [
    express .group .permission .provider [.«复制翻译编入现有未来作品媒体技术»]
      { required := [.«大麦开发宣传等用途»],
        alternatives := [.«上传内容», .«发布内容»] }] (sources := [3860])

-- 媒体 · 大麦推广等用途，上传内容或发布内容时，相关主体可授权合作媒体运营商播放传播
def paragraph_4057 : Clause :=
  clause 4057 "2(2)@4057" "86c76adaff75eb71" [
    express .group .permission .provider [.«授权合作媒体运营商播放传播»]
      { required := [.«大麦推广等用途»],
        alternatives := [.«上传内容», .«发布内容»] }] (sources := [3860])

-- 善意授权 · 上传内容或发布内容时，相关主体可其他善意或另获授权使用
def paragraph_4118 : Clause :=
  clause 4118 "2(3)@4118" "44d1416efd81f113" [
    express .group .permission .provider [.«其他善意或另获授权使用»]
      { alternatives := [.«上传内容», .«发布内容»] }] (sources := [3860])

-- 权属保留 · 授予内容许可时，相关主体对应的效果为授权不变权属不影响用户行权
def paragraph_4150 : Clause :=
  clause 4150 "2@4150" "14e1073dff2aef32" [
    express .group .effect .provider [.«授权不变权属不影响用户行权»]
      { required := [.«授予内容许可»] }] (sources := [3860])

-- 修改 · 发布内容时，相关主体可审查删减修改
def paragraph_4209 : Clause :=
  clause 4209 "3@4209" "80eb3c036dc0f395" [
    express .group .permission .provider [.«审查删减修改»] { required := [.«发布内容»] }]

-- 合作 · 上传内容或发布内容时，平台可请求优先合作
def paragraph_4250 : Clause :=
  clause 4250 "4@4250" "7da6bc097b791c2f" [
    express .provider .claim .user [.«优先合作»] { alternatives := [.«上传内容», .«发布内容»] }]

-- 内容处置 · 用户承担的责任为发表上传传送内容全部责任
def paragraph_4297 : Clause :=
  clause 4297 "@4297" "e51d53486539c6ad" [
    express .user .liability .provider [.«发表上传传送内容全部责任»],
    express .provider .power .user [.«删除或屏蔽相关信息»] { required := [.«违反禁发规则»] }]

-- 宪法 · 用户不得传播反宪法基本原则信息
def paragraph_4405 : Clause :=
  clause 4405 "1(1)" "1b2a6ce5c30141c4" [
    express .user .ban .provider [.«传播反宪法基本原则信息»] (ways := [.publish, .share, .transmit])] (sources := [4297])

-- 国安 · 用户不得传播危害安全秘密政权统一信息
def paragraph_4423 : Clause :=
  clause 4423 "1(2)" "82b8d5fcb725c75d" [
    express .user .ban .provider [.«传播危害安全秘密政权统一信息»] (ways := [.publish, .share, .transmit])] (sources := [4297])

-- 荣誉 · 用户不得传播损害国家荣誉利益信息
def paragraph_4456 : Clause :=
  clause 4456 "1(3)" "521198a1d3e86aae" [
    express .user .ban .provider [.«传播损害国家荣誉利益信息»] (ways := [.publish, .share, .transmit])] (sources := [4297])

-- 民族 · 用户不得传播民族仇恨歧视破坏团结信息
def paragraph_4471 : Clause :=
  clause 4471 "1(4)" "c8db84ac3f53a396" [
    express .user .ban .provider [.«传播民族仇恨歧视破坏团结信息»] (ways := [.publish, .share, .transmit])] (sources := [4297])

-- 宗教 · 用户不得传播破坏宗教政策邪教迷信信息
def paragraph_4495 : Clause :=
  clause 4495 "1(5)" "39bedea9f18dda29" [
    express .user .ban .provider [.«传播破坏宗教政策邪教迷信信息»] (ways := [.publish, .share, .transmit])] (sources := [4297])

-- 秩序 · 用户不得传播谣言扰序损害稳定信息
def paragraph_4519 : Clause :=
  clause 4519 "1(6)" "5e3a2540737cb6bf" [
    express .user .ban .provider [.«传播谣言扰序损害稳定信息»] (ways := [.publish, .share, .transmit])] (sources := [4297])

-- 有害信息 · 用户不得传播淫秽色情赌博暴力凶杀恐怖教唆信息
def paragraph_4543 : Clause :=
  clause 4543 "1(7)" "9f6c22ae6cf959f3" [
    express .user .ban .provider [.«传播淫秽色情赌博暴力凶杀恐怖教唆信息»] (ways := [.publish, .share, .transmit])] (sources := [4297])

-- 有害 · 用户不得传播虚假诈骗有害胁迫骚扰粗俗侵犯隐私及道德反感等信息
def paragraph_4574 : Clause :=
  clause 4574 "1(8)" "8b06d6d8036961e6" [
    express .user .ban .provider [.«传播虚假诈骗有害胁迫骚扰粗俗侵犯隐私及道德反感等信息»] (ways := [.publish, .share, .transmit])] (sources := [4297])

-- 侮辱 · 用户不得传播侮辱诽谤侵权信息
def paragraph_4626 : Clause :=
  clause 4626 "1(9)" "1b31bafe73cd1e53" [
    express .user .ban .provider [.«传播侮辱诽谤侵权信息»] (ways := [.publish, .share, .transmit])] (sources := [4297])

-- 侵权 · 用户不得传播侵害肖像版权商标商业秘密等内容
def paragraph_4649 : Clause :=
  clause 4649 "1(10)" "ed26155e19d983ee" [
    express .user .ban .provider [.«传播侵害肖像版权商标商业秘密等内容»] (ways := [.publish, .share, .transmit])] (sources := [4297])

-- 规范 · 用户不得传播其他规范禁限内容
def paragraph_4685 : Clause :=
  clause 4685 "1(11)" "c7fc85643505ef27" [
    express .user .ban .provider [.«传播其他规范禁限内容»] (ways := [.publish, .share, .transmit])] (sources := [4297])

-- 平台判断 · 用户不得传播平台认定不宜展示内容
def paragraph_4729 : Clause :=
  clause 4729 "1(12)" "75f6ebe7b3cbbbf1" [
    express .user .ban .provider [.«传播平台认定不宜展示内容»] (ways := [.publish, .share, .transmit])] (sources := [4297])

-- 行为处置 · 自行违规或允许他人用账号违规时，平台有权取消订单、冻结账户限制功能终止服务注销账户追责
def paragraph_4761 : Clause :=
  clause 4761 "@4761" "82c08fb5aeddd752" [
    express .provider .power .user [.«取消订单», .«冻结账户限制功能终止服务注销账户追责»]
      { alternatives := [.«自行违规», .«允许他人用账号违规»] }]

-- 他人 · 用户不得损害他人合法权益
def paragraph_4905 : Clause :=
  clause 4905 "2(1)@4905" "38a6684ee78ecc0e" [
    express .user .ban .provider [.«损害他人合法权益»] (ways := [.direct, .allow])] (sources := [4761])

-- 冒充 · 用户不得冒充他人机构或谎称关联
def paragraph_4924 : Clause :=
  clause 4924 "2(2)@4924" "45e347bc6aa55b1f" [
    express .user .ban .provider [.«冒充他人机构或谎称关联»] (ways := [.direct, .allow])] (sources := [4761])

-- 资料 · 排除合法授权时，用户不得截获篡改收集存储删除他人资料
def paragraph_4964 : Clause :=
  clause 4964 "2(3)@4964" "b85d7844ec85e5c5" [
    express .user .ban .provider [.«截获篡改收集存储删除他人资料»]
      { excluded := [.«合法授权»] } (ways := [.direct, .allow]),
    express .user .ban .provider [.«非法或不当使用资料»] (ways := [.direct, .allow])] (sources := [4761])

-- 传播 · 用户不得发布传播第七条禁止内容
def paragraph_5037 : Clause :=
  clause 5037 "2(4)@5037" "f3a4dcef2a170705" [
    express .user .ban .provider [.«发布传播第七条禁止内容»] (ways := [.direct, .allow])] (sources := [4761, 4297])

-- 劝诱 · 用户不得发布传播促销优惠存票广告等劝诱材料
def paragraph_5059 : Clause :=
  clause 5059 "2(5)@5059" "10d13c07998bf87e" [
    express .user .ban .provider [.«发布传播促销优惠存票广告等劝诱材料»] (ways := [.direct, .allow])] (sources := [4761])

-- 商业 · 排除大麦明确许可时，用户不得商用服务或谋取第三方利益
def paragraph_5113 : Clause :=
  clause 5113 "2(6)@5113" "05ba7e3ebc75722b" [
    express .user .ban .provider [.«商用服务或谋取第三方利益»]
      { excluded := [.«大麦明确许可»] } (ways := [.direct, .allow])] (sources := [4761])

-- 有害程序 · 用户不得传播干扰破坏购票秩序生态等的病毒
def paragraph_5153 : Clause :=
  clause 5153 "2(7)@5153" "2c4f700a74b94cdb" [
    express .user .ban .provider [.«传播干扰破坏购票秩序生态等的病毒»] (ways := [.direct, .allow])] (sources := [4761])

-- 秩序 · 用户不得干扰破坏服务网络或违反安全要求
def paragraph_5220 : Clause :=
  clause 5220 "2(8)@5220" "f3bd276bb701770b" [
    express .user .ban .provider [.«干扰破坏服务网络或违反安全要求»] (ways := [.direct, .allow])] (sources := [4761])

-- 作弊 · 用户不得作弊套现虚假交易批量注册刷单刷分模拟客户端攻击等
def paragraph_5273 : Clause :=
  clause 5273 "2(9)" "af415b0b3e65f682" [
    express .user .ban .provider [.«作弊套现虚假交易批量注册刷单刷分模拟客户端攻击等»] (ways := [.direct, .allow])] (sources := [4761])

-- 源码 · 用户不得逆向或尝试发现源码
def paragraph_5334 : Clause :=
  clause 5334 "2(10)" "1eaae2a2fd93653c" [
    express .user .ban .provider [.«逆向或尝试发现源码»] (ways := [.direct, .allow])] (sources := [4761])

-- 工具 · 用户不得插件等干扰修改影响运行、自动化程序等接入
def paragraph_5374 : Clause :=
  clause 5374 "2(11)" "39f842a57281fba0" [
    express .user .ban .provider [.«插件等干扰修改影响运行», .«自动化程序等接入»] (ways := [.direct, .allow])] (sources := [4761])

-- 安全 · 排除获得许可时，用户不得探测弱点等破坏网络安全
def paragraph_5450 : Clause :=
  clause 5450 "2(12)" "2ee0361962a30ff2" [
    express .user .ban .provider [.«探测弱点等破坏网络安全»]
      { excluded := [.«获得许可»] } (ways := [.direct, .allow])] (sources := [4761])

-- 入侵 · 用户不得非法侵入干扰窃取等危害网络安全
def paragraph_5495 : Clause :=
  clause 5495 "2(13)" "405920051e9b5bc8" [
    express .user .ban .provider [.«非法侵入干扰窃取等危害网络安全»] (ways := [.direct, .allow])] (sources := [4761])

-- 规范 · 用户不得其他规范禁限行为
def paragraph_5533 : Clause :=
  clause 5533 "2(10)@5533" "1e0ae857ddd72b2f" [
    express .user .ban .provider [.«其他规范禁限行为»] (ways := [.direct, .allow])] (sources := [4761])

-- 其他 · 条文在第十三项后再次使用第十及十一项编号，依位置区分
def paragraph_5577 : Clause :=
  clause 5577 "2(11)@5577" "74206b9230fbd287" [
    express .user .ban .provider [.«其他可能损害他人平台利益的行为»] (ways := [.direct, .allow])] (sources := [4761])

-- 争议 · 排除法律明确规定时，平台声明免于承担演出赛事票务代理责任
def paragraph_5611 : Clause :=
  clause 5611 "1@5611" "5a6a85028944ca0b" [
    express .provider .disclaimer .user [.«演出赛事票务代理责任»] { excluded := [.«法律明确规定»] },
    express .provider .effort .user [.«协调保障利益»] { required := [.«与主办方出现争议»] },
    express .provider .effect .user [.«无权处理争议»] { required := [.«与主办方出现争议»] },
    express .provider .disclaimer .user [.«保证协调结果»]]

-- 免责 · 排除大麦单方故意过失致损时，平台声明免于承担用户损失
def paragraph_5715 : Clause :=
  clause 5715 "2@5715" "012730a8dfe3775c" [
    express .provider .disclaimer .user [.«用户损失»] { excluded := [.«大麦单方故意过失致损»] }]

-- 赔偿 · 违法或违反协议，造成大麦损失或大麦受第三方追索或大麦受行政处罚时，平台有权终止侵权含停号删内容
def paragraph_5759 : Clause :=
  clause 5759 "@5759" "0b1fb9b6f2d0f973" [
    express .provider .power .user [.«终止侵权含停号删内容»]
      { required := [.«违法或违反协议»],
        alternatives := [.«造成大麦损失», .«大麦受第三方追索», .«大麦受行政处罚»] },
    express .provider .claim .user [.«赔偿相应损失»]
      { required := [.«违法或违反协议»],
        alternatives := [.«造成大麦损失», .«大麦受第三方追索», .«大麦受行政处罚»] }]

-- 不可控事件 · 不可控原因致系统异常，排除法律明确规定时，平台声明免于承担系统异常致交易失败信息丢失服务终止等
def paragraph_5929 : Clause :=
  clause 5929 "@5929" "b5a1c936c5190b8a" [
    express .provider .disclaimer .user [.«系统异常致交易失败信息丢失服务终止等»]
      { required := [.«不可控原因致系统异常»],
        excluded := [.«法律明确规定»] },
    express .provider .effort .user [.«合理善后避免经济损失»] { required := [.«不可控原因致系统异常»] }]

-- 可分 · 裁定无效或不可执行时，双方可删除问题条款
def paragraph_6058 : Clause :=
  clause 6058 "1@6058" "c17a3d0ebbc8881a" [
    express .parties .permission .provider [.«删除问题条款»] { alternatives := [.«裁定无效», .«不可执行»] },
    express .parties .effect .provider [.«其余条款继续执行»]]

-- 管辖 · 双方对应的效果为适用中国法律
def paragraph_6111 : Clause :=
  clause 6111 "2@6111" "0fcb951d4762ed21" [
    express .parties .effect .provider [.«适用中国法律»],
    express .parties .effort .provider [.«友好协商»] { required := [.«出现协议争议»] },
    express .parties .permission .provider [.«向北京东城区人民法院起诉»] { required := [.«协商不成»] }]

def agreement : Agreement where
  version := "alibaba-damai-helpagreement-cn-4a34e1bcc2af6036"
  operator := "北京大麦文化传媒发展有限公司"
  clauses := [
    paragraph_756, paragraph_924, paragraph_973, paragraph_1128,
    paragraph_1258, paragraph_1541, paragraph_1609, paragraph_1752,
    paragraph_1828, paragraph_1903, paragraph_2109, paragraph_2207,
    paragraph_2301, paragraph_2347, paragraph_2431, paragraph_2490,
    paragraph_2606, paragraph_2728, paragraph_2793, paragraph_2908,
    paragraph_2981, paragraph_3122, paragraph_3218, paragraph_3251,
    paragraph_3296, paragraph_3322, paragraph_3347, paragraph_3380,
    paragraph_3405, paragraph_3450, paragraph_3474, paragraph_3678,
    paragraph_3860, paragraph_4001, paragraph_4057, paragraph_4118,
    paragraph_4150, paragraph_4209, paragraph_4250, paragraph_4297,
    paragraph_4405, paragraph_4423, paragraph_4456, paragraph_4471,
    paragraph_4495, paragraph_4519, paragraph_4543, paragraph_4574,
    paragraph_4626, paragraph_4649, paragraph_4685, paragraph_4729,
    paragraph_4761, paragraph_4905, paragraph_4924, paragraph_4964,
    paragraph_5037, paragraph_5059, paragraph_5113, paragraph_5153,
    paragraph_5220, paragraph_5273, paragraph_5334, paragraph_5374,
    paragraph_5450, paragraph_5495, paragraph_5533, paragraph_5577,
    paragraph_5611, paragraph_5715, paragraph_5759, paragraph_5929,
    paragraph_6058, paragraph_6111]

end Lean4Terms.Corporations.Alibaba.Damai.CN.HelpAgreement.Effective20240326H4a34e1bc
