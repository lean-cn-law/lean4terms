import Lean4Terms.Domains.Terms.Agreement

namespace Lean4Terms.Corporations.Alibaba.Damai.US.Website.Effective20201118H43cfa8e0

open Lean4Terms.Agreements

-- 范围 · 仅按实际以英文协议访问大麦网站研究，未显示美国专版
def paragraph_851 : Clause :=
  clause 851 "@851" "b95ba3dccc2ca0e0" [
    express .user .duty .provider [.«使用前阅读并注意加粗条款»]]

-- 成立 · 依页面完成注册信息且同意协议时，双方对应的效果为协议成立生效
def paragraph_1319 : Clause :=
  clause 1319 "1" "9b80e45ed2d90d2e" [
    express .parties .effect .provider [.«协议成立生效»] { required := [.«依页面完成注册信息», .«同意协议»] },
    express .user .effect .provider [.«成为网站会员»] { required := [.«依页面完成注册信息», .«同意协议»] }]

-- 补充与年龄 · 选择相应服务时，用户应同意所选服务条款
def paragraph_1604 : Clause :=
  clause 1604 "2" "f8659791300ea41b" [
    express .user .duty .provider [.«同意所选服务条款»] { required := [.«选择相应服务»] },
    express .minor .duty .provider [.«监护参与下注册使用»] { required := [.«未满十八岁»] },
    express .minor .effect .provider [.«下单视为符合监护条件»] { required := [.«未满十八岁», .«已下单»] },
    express .guardian .liability .provider [.«按法律协议承担责任»] { required := [.«未满十八岁», .«已下单»] },
    express .minor .liability .provider [.«按法律协议承担责任»]
      { required := [.«未满十八岁», .«已下单»] }]
    (needs := ["英文订票条款@ADEE", "新增服务条款"])

-- 异议 · 有疑问时，用户可询问条款
def paragraph_2188 : Clause :=
  clause 2188 "2@2188" "534af919c2ce8ec9" [
    express .user .permission .provider [.«询问条款»] { required := [.«有疑问»] },
    express .provider .duty .user [.«解释条款»] { required := [.«收到用户咨询»] },
    express .user .permission .provider [.«停止注册», .«拒绝服务»]
      { alternatives := [.«条款有异议», .«无法准确理解»] }]

-- 变更 · 双方对应的效果为已发布或将来发布且合理通知的条款限制要求同效
def paragraph_2633 : Clause :=
  clause 2633 "3" "11041a1cd43f67df" [
    express .parties .effect .provider [.«已发布或将来发布且合理通知的条款限制要求同效»],
    express .provider .power .user [.«酌改协议»] { alternatives := [.«规范变动», .«主管要求», .«服务变化»] },
    express .provider .permission .user [.«公告或弹窗通知»] { required := [.«修改协议»] },
    express .parties .effect .provider [.«通知后七日生效»] { required := [.«已发变更通知»] },
    express .user .permission .provider [.«立即停用»] { required := [.«不接受变更»] }]

-- 购票 · 用户可查询演出赛事场次信息选购
def paragraph_3632 : Clause :=
  clause 3632 "1@3632" "243a127e65357837" [
    express .user .permission .provider [.«查询演出赛事场次信息选购»]]

-- 核验 · 平台应售票前审慎查阅项目审批及主承办证照资质
def paragraph_3874 : Clause :=
  clause 3874 "2@3874" "827f82eba32d35b7" [
    express .provider .duty .user [.«售票前审慎查阅项目审批及主承办证照资质»],
    express .provider .disclaimer .user [.«保证资料真实及如期举行质量»] { required := [.«非大麦主办»] }]

-- 实名 · 依法须实名或特殊项目行政要求时，用户应实名认证
def paragraph_4480 : Clause :=
  clause 4480 "3@4480" "d16440a36e92a7f2" [
    express .user .duty .provider [.«实名认证»] { alternatives := [.«依法须实名», .«特殊项目行政要求»] },
    express .provider .effect .user [.«不能提供相应服务»]
      { alternatives := [.«依法须实名», .«特殊项目行政要求»],
        excluded := [.«已完成实名»] }]

-- 其他商品 · 用户可购买衍生品券卡等
def paragraph_4873 : Clause :=
  clause 4873 "4" "0f8470bcd2dd2e13" [
    express .user .permission .provider [.«购买衍生品券卡等»],
    express .provider .priority .user [.«其他商品内容提供方和规则»]
      (takesPriority := ["商品页面"])]
    (needs := ["商品页面"])

-- 发布 · 用户可发布演出赛事评论话题图片视频
def paragraph_5187 : Clause :=
  clause 5187 "5" "aacb6a5f44ba91a5" [
    express .user .permission .provider [.«发布演出赛事评论话题图片视频»],
    express .provider .effect .user [.«仅提供存储空间»],
    express .userOrThird .liability .provider [.«内容提供者承担责任»],
    express .provider .disclaimer .user [.«内容责任»],
    express .provider .power .user [.«停止展示保存记录报告机关»]]

-- 中止与终止 · 平台有权变更中断终止部分或全部服务、随实际调整服务
def paragraph_5963 : Clause :=
  clause 5963 "1@5963" "cf43706bb3b9a574" [
    express .provider .power .user [.«变更中断终止部分或全部服务», .«随实际调整服务»],
    express .provider .effort .user [.«事先公告»] { required := [.«调整服务»] },
    express .provider .duty .user [.«提前三十日以上公示»] { required := [.«终止服务»] }]

-- 冻结 · 收到行政或司法机关通知，排除收到解除通知时，平台有权立即中断冻结账户及余额
def paragraph_6418 : Clause :=
  clause 6418 "2@6418" "30b2d71605e3617b" [
    express .provider .power .user [.«立即中断冻结账户及余额»]
      { required := [.«收到行政或司法机关通知»],
        excluded := [.«收到解除通知»] }]

-- 密码 · 已成为大麦会员时，用户可随时改密码
def paragraph_6759 : Clause :=
  clause 6759 "1@6759" "55d94f53430b7683" [
    express .user .permission .provider [.«随时改密码»] { required := [.«已成为大麦会员»] },
    express .user .duty .provider [.«谨慎保存使用密码»] { required := [.«已成为大麦会员»] }]

-- 安全 · 用户应保密账户名昵称密码
def paragraph_6948 : Clause :=
  clause 6948 "2@6948" "f90185ab8151a1e5" [
    express .user .duty .provider [.«保密账户名昵称密码»],
    express .user .liability .provider [.«凭账户发生的所有活动»]]

-- 采集 · 已成为大麦会员且服务必要时，平台可能收集姓名性别生日邮箱银行卡收货地址等
def paragraph_7273 : Clause :=
  clause 7273 "2(1)" "c583d6be97de3899" [
    express .provider .possibility .user [.«收集姓名性别生日邮箱银行卡收货地址等»]
      { required := [.«已成为大麦会员», .«服务必要»] }] (sources := [6948])

-- 登出 · 每次上网结束时，用户应正确登出
def paragraph_7493 : Clause :=
  clause 7493 "2(2)" "c748656f6e2d8e30" [
    express .user .duty .provider [.«正确登出»] { required := [.«每次上网结束»] },
    express .provider .disclaimer .user [.«未登出所致损失»] { required := [.«未按要求退出»] },
    express .provider .effect .user [.«处理请求需合理时间»],
    express .provider .disclaimer .user [.«行动前已生后果»]
      { required := [.«采取行动之前»] }] (sources := [6948])

-- 盗用 · 发现未授权使用时，用户可立即通知授权采取限制措施
def paragraph_7938 : Clause :=
  clause 7938 "2(3)" "7c892c316684bed2" [
    express .user .permission .provider [.«立即通知授权采取限制措施»] { required := [.«发现未授权使用»] },
    express .provider .disclaimer .user [.«主动泄露或攻击诈骗损失»]
      { alternatives := [.«主动泄露而受损», .«遭攻击诈骗而受损»] },
    express .user .duty .external [.«向侵权人追偿»]
      { alternatives := [.«主动泄露而受损», .«遭攻击诈骗而受损»] }] (sources := [6948])

-- 账户财产 · 排除相关财产权益或平台同意时，用户不得转让赠与继承大麦账户
def paragraph_8404 : Clause :=
  clause 8404 "2(4)" "4342eaab09310e62" [
    express .user .ban .provider [.«转让赠与继承大麦账户»] { excluded := [.«相关财产权益», .«平台同意»] },
    express .user .ban .provider [.«转让赠与继承大麦账户»]
      { excluded := [.«相关财产权益», .«有法律规定», .«有司法裁定»] }] (sources := [6948])

-- 限制对象 · 用户应保证非受限人且不向其直接间接提供资金商品服务
def paragraph_8656 : Clause :=
  clause 8656 "3@8656" "7164f64579f33353" [
    express .user .duty .provider [.«保证非受限人且不向其直接间接提供资金商品服务»],
    express .user .duty .provider [.«停用»] { alternatives := [.«系受制裁限制对象», .«向受限对象提供资金商品服务»] },
    express .user .possibility .provider [.«不能正常注册使用»]
      { alternatives := [.«系受制裁限制对象», .«向受限对象提供资金商品服务»] }]

-- 履约主体 · 服务需要时，平台有权变更增加履约方
def paragraph_9164 : Clause :=
  clause 9164 "4@9164" "0a4a2fed36a520d1" [
    express .provider .power .user [.«变更增加履约方»] { required := [.«服务需要»] },
    express .user .effect .provider [.«视为同意新履约相对方»] { required := [.«履约方变动后继续用»] }]

-- 隐私 · 使用大麦时，平台可依政策收集使用分享存储保护个人信息
def paragraph_9504 : Clause :=
  clause 9504 "1@9504" "eeb52b25928eaefe" [
    express .provider .permission .user [.«依政策收集使用分享存储保护个人信息»] { required := [.«使用大麦»] },
    express .user .advice .provider [.«阅读完整隐私政策»]] (needs := ["PrivacyPolicy"])

-- 身份信息 · 用户应保证用户名昵称全部信息合法有权
def paragraph_10005 : Clause :=
  clause 10005 "2@10005" "6ef16eddd9553375" [
    express .user .duty .provider [.«保证用户名昵称全部信息合法有权»],
    express .provider .power .user [.«删除或屏蔽用户名昵称»] { excluded := [.«合法拥有资料权利»] }]

-- 名称 · 用户不得使用领导人名人真名字号艺名笔名作资料
def paragraph_10332 : Clause :=
  clause 10332 "2.(a)" "bc4065f4a2bc65c9" [
    express .user .ban .provider [.«使用领导人名人真名字号艺名笔名作资料»]] (sources := [10005])

-- 机构 · 用户不得用机关机构名称或不文明歧视侮辱猥亵词语为名
def paragraph_10453 : Clause :=
  clause 10453 "2.(b)" "a04fc63c998769b4" [
    express .user .ban .provider [.«用机关机构名称或不文明歧视侮辱猥亵词语为名»]] (sources := [10005])

-- 误导 · 用户不得使用歧义误导违法资料
def paragraph_10613 : Clause :=
  clause 10613 "2.(c)" "74dcc822e4c0c33a" [
    express .user .ban .provider [.«使用歧义误导违法资料»]] (sources := [10005])

-- 盗用 · 用户不得盗用头像资料或冒用他人名义
def paragraph_10684 : Clause :=
  clause 10684 "2.(d)" "fe2e0f43b17f4677" [
    express .user .ban .provider [.«盗用头像资料或冒用他人名义»]] (sources := [10005])

-- 侵权 · 用户不得使用侵害肖像版权商标商业秘密等的资料
def paragraph_10759 : Clause :=
  clause 10759 "2.(f)" "193667eae5aba949" [
    express .user .ban .provider [.«使用侵害肖像版权商标商业秘密等的资料»]] (sources := [10005])

-- 交易 · 用户不得使用强制诱导欺骗违规交易资料
def paragraph_10881 : Clause :=
  clause 10881 "2.(g)" "117c9f80b9746ea8" [
    express .user .ban .provider [.«使用强制诱导欺骗违规交易资料»]] (sources := [10005])

-- 禁限信息 · 用户不得使用其他规范禁限资料
def paragraph_10980 : Clause :=
  clause 10980 "2.(h)" "28f7d6a7be04fdd1" [
    express .user .ban .provider [.«使用其他规范禁限资料»]] (sources := [10005])

-- 利益 · 用户不得使用可能损害平台和其他用户利益的资料
def paragraph_11128 : Clause :=
  clause 11128 "2.(i)" "7dd99b809bd47de8" [
    express .user .ban .provider [.«使用可能损害平台和其他用户利益的资料»]] (sources := [10005])

-- 共享 · 文中列举淘宝天猫闲鱼虾米等，不推断当前归属
def paragraph_11226 : Clause :=
  clause 11226 "3@11226" "553c01115d4ab758" [
    express .provider .possibility .user [.«共享必要个人信息»]
      { required := [.«集团下经营者», .«改善服务», .«符合隐私政策»] },
    express .provider .ban .user [.«共享非必要个人信息»]
      { required := [.«关联共享»] }]
    (needs := ["PrivacyPolicy"])

-- 权属 · 平台对应的效果为服务内容归平台或权利人
def paragraph_11770 : Clause :=
  clause 11770 "1@11770" "3a8dea58ff127ffc" [
    express .provider .effect .user [.«服务内容归平台或权利人»],
    express .provider .effect .user [.«支撑软件系统及知识产权归平台»] { excluded := [.«另有约定»] },
    express .user .ban .provider [.«删改遮盖权利声明», .«展示使用处理商标»] { excluded := [.«大麦事先书面同意»] }]

-- 发布许可 · 上传内容或发布内容时，用户应保证有著作权或合法授权且不侵害第三方权益
def paragraph_12474 : Clause :=
  clause 12474 "2@12474" "d9155f203bc8a8d2" [
    express .user .duty .provider [.«保证有著作权或合法授权且不侵害第三方权益»] { alternatives := [.«上传内容», .«发布内容»] },
    express .group .permission .provider [.«全球免费不可撤销无期限可转授权使用»]
      { alternatives := [.«上传内容», .«发布内容»] }]

-- 开发推广 · 大麦开发宣传等用途，上传内容或发布内容时，平台可复制翻译编入现有未来作品媒体技术
def paragraph_12994 : Clause :=
  clause 12994 "2(1)@12994" "689d74f23ff39667" [
    express .provider .permission .user [.«复制翻译编入现有未来作品媒体技术»]
      { required := [.«大麦开发宣传等用途»],
        alternatives := [.«上传内容», .«发布内容»] }] (sources := [12474])

-- 媒体 · 大麦推广等用途，上传内容或发布内容时，平台可授权合作媒体运营商播放传播
def paragraph_13245 : Clause :=
  clause 13245 "2(2)@13245" "34358bb51a487b88" [
    express .provider .permission .user [.«授权合作媒体运营商播放传播»]
      { required := [.«大麦推广等用途»],
        alternatives := [.«上传内容», .«发布内容»] }] (sources := [12474])

-- 善意授权 · 上传内容或发布内容时，相关主体可其他善意或另获授权使用
def paragraph_13500 : Clause :=
  clause 13500 "2(3)@13500" "3943db2eed989a25" [
    express .group .permission .provider [.«其他善意或另获授权使用»]
      { alternatives := [.«上传内容», .«发布内容»] }] (sources := [12474])

-- 权属 · 授予内容许可时，相关主体对应的效果为授权不变知识产权不影响用户行权
def paragraph_13623 : Clause :=
  clause 13623 "2@13623" "77ba142fe5db17f5" [
    express .group .effect .provider [.«授权不变知识产权不影响用户行权»]
      { required := [.«授予内容许可»] }] (sources := [12474])

-- 处置 · 发布内容时，相关主体可审查删除修改
def paragraph_13865 : Clause :=
  clause 13865 "3@13865" "0e46d64d0dffc8ed" [
    express .group .permission .provider [.«审查删除修改»] { required := [.«发布内容»] }]

-- 合作 · 第二个编号三
def paragraph_13984 : Clause :=
  clause 13984 "3@13984" "66e74382549a5aba" [
    express .provider .claim .user [.«优先合作»] { alternatives := [.«上传内容», .«发布内容»] }]

-- 内容处置 · 用户承担的责任为发表上传传送内容全部责任
def paragraph_14155 : Clause :=
  clause 14155 "@14155" "5c9af6420815fbd6" [
    express .user .liability .provider [.«发表上传传送内容全部责任»],
    express .provider .power .user [.«删除或屏蔽相关信息»] { required := [.«违反禁发规则»] }]

-- 宪法 · 用户不得传播反宪法基本原则信息
def paragraph_14616 : Clause :=
  clause 14616 "1.(a)" "b79a72c5b919d6fd" [
    express .user .ban .provider [.«传播反宪法基本原则信息»] (ways := [.publish, .share, .transmit])] (sources := [14155])

-- 国安 · 用户不得传播危害安全秘密政权统一信息
def paragraph_14682 : Clause :=
  clause 14682 "1.(b)" "b41ea421f8adbd1f" [
    express .user .ban .provider [.«传播危害安全秘密政权统一信息»] (ways := [.publish, .share, .transmit])] (sources := [14155])

-- 荣誉 · 用户不得传播损害国家荣誉利益信息
def paragraph_14789 : Clause :=
  clause 14789 "1.(c)" "885f135a0e4816aa" [
    express .user .ban .provider [.«传播损害国家荣誉利益信息»] (ways := [.publish, .share, .transmit])] (sources := [14155])

-- 民族 · 用户不得传播民族仇恨歧视破坏团结信息
def paragraph_14832 : Clause :=
  clause 14832 "1.(d)" "4dc466cea61a7b8a" [
    express .user .ban .provider [.«传播民族仇恨歧视破坏团结信息»] (ways := [.publish, .share, .transmit])] (sources := [14155])

-- 宗教 · 用户不得传播破坏宗教政策邪教迷信信息
def paragraph_14928 : Clause :=
  clause 14928 "1.(e)" "4d995eddc48f11a5" [
    express .user .ban .provider [.«传播破坏宗教政策邪教迷信信息»] (ways := [.publish, .share, .transmit])] (sources := [14155])

-- 秩序 · 用户不得传播谣言扰序损害稳定信息
def paragraph_15019 : Clause :=
  clause 15019 "1.(f)" "a6396002d5541228" [
    express .user .ban .provider [.«传播谣言扰序损害稳定信息»] (ways := [.publish, .share, .transmit])] (sources := [14155])

-- 有害信息 · 用户不得传播淫秽色情赌博暴力凶杀恐怖教唆信息
def paragraph_15095 : Clause :=
  clause 15095 "1.(g)" "a790e35d15a322b7" [
    express .user .ban .provider [.«传播淫秽色情赌博暴力凶杀恐怖教唆信息»] (ways := [.publish, .share, .transmit])] (sources := [14155])

-- 有害 · 用户不得传播虚假诈骗有害胁迫骚扰粗俗侵犯隐私及道德反感等信息
def paragraph_15199 : Clause :=
  clause 15199 "1.(h)" "9042be8847625788" [
    express .user .ban .provider [.«传播虚假诈骗有害胁迫骚扰粗俗侵犯隐私及道德反感等信息»] (ways := [.publish, .share, .transmit])] (sources := [14155])

-- 侮辱 · 用户不得传播侮辱诽谤侵权信息
def paragraph_15359 : Clause :=
  clause 15359 "1.(i)" "f4bf413f7425564a" [
    express .user .ban .provider [.«传播侮辱诽谤侵权信息»] (ways := [.publish, .share, .transmit])] (sources := [14155])

-- 侵权 · 用户不得传播侵害肖像版权商标商业秘密等内容
def paragraph_15439 : Clause :=
  clause 15439 "1.(j)" "08f14f81eb5f4d81" [
    express .user .ban .provider [.«传播侵害肖像版权商标商业秘密等内容»] (ways := [.publish, .share, .transmit])] (sources := [14155])

-- 规范 · 用户不得传播其他规范禁限内容
def paragraph_15565 : Clause :=
  clause 15565 "1.(k)" "79f2427d27edf64c" [
    express .user .ban .provider [.«传播其他规范禁限内容»] (ways := [.publish, .share, .transmit])] (sources := [14155])

-- 平台判断 · 用户不得传播平台认定不宜展示内容
def paragraph_15699 : Clause :=
  clause 15699 "1.(l)" "54d297198a1f7760" [
    express .user .ban .provider [.«传播平台认定不宜展示内容»] (ways := [.publish, .share, .transmit])] (sources := [14155])

-- 行为处置 · 自行违规或允许他人用账号违规时，平台有权冻结部分或全部功能、删除屏蔽信息
def paragraph_15805 : Clause :=
  clause 15805 "@15805" "130ef28295ccfa6a" [
    express .provider .power .user [.«冻结部分或全部功能», .«删除屏蔽信息»]
      { alternatives := [.«自行违规», .«允许他人用账号违规»] }]

-- 他人 · 用户不得损害他人合法权益
def paragraph_16259 : Clause :=
  clause 16259 "2.(a)@16259" "d144fb512214dc2f" [
    express .user .ban .provider [.«损害他人合法权益»] (ways := [.direct, .allow])] (sources := [15805])

-- 冒充 · 用户不得冒充他人机构或谎称关联
def paragraph_16329 : Clause :=
  clause 16329 "2.(b)@16329" "91bbb9210be06835" [
    express .user .ban .provider [.«冒充他人机构或谎称关联»] (ways := [.direct, .allow])] (sources := [15805])

-- 资料 · 排除合法授权时，用户不得截获篡改收集存储删除他人资料
def paragraph_16484 : Clause :=
  clause 16484 "2.(c)@16484" "3c59d8f617a825ae" [
    express .user .ban .provider [.«截获篡改收集存储删除他人资料»]
      { excluded := [.«合法授权»] } (ways := [.direct, .allow]),
    express .user .ban .provider [.«非法或不当使用资料»] (ways := [.direct, .allow])] (sources := [15805])

-- 传播 · 用户不得发布传播第七条禁止内容
def paragraph_16721 : Clause :=
  clause 16721 "2.(d)@16721" "29d7ba55b080e247" [
    express .user .ban .provider [.«发布传播第七条禁止内容»] (ways := [.direct, .allow])] (sources := [15805, 14155])

-- 劝诱 · 用户不得发布传播促销优惠存票广告等劝诱材料
def paragraph_16797 : Clause :=
  clause 16797 "2.(e)" "6624253a93541c61" [
    express .user .ban .provider [.«发布传播促销优惠存票广告等劝诱材料»] (ways := [.direct, .allow])] (sources := [15805])

-- 商业 · 排除大麦明确许可时，用户不得商用服务或谋取第三方利益
def paragraph_16981 : Clause :=
  clause 16981 "2.(f)@16981" "aac92871999589b1" [
    express .user .ban .provider [.«商用服务或谋取第三方利益»]
      { excluded := [.«大麦明确许可»] } (ways := [.direct, .allow])] (sources := [15805])

-- 有害程序 · 用户不得传播干扰破坏购票秩序生态等的病毒
def paragraph_17129 : Clause :=
  clause 17129 "2.(g)@17129" "788ea0ab2d22e574" [
    express .user .ban .provider [.«传播干扰破坏购票秩序生态等的病毒»] (ways := [.direct, .allow])] (sources := [15805])

-- 秩序 · 用户不得干扰破坏服务网络或违反安全要求
def paragraph_17347 : Clause :=
  clause 17347 "2.(h)@17347" "8e9b3a780053f88d" [
    express .user .ban .provider [.«干扰破坏服务网络或违反安全要求»] (ways := [.direct, .allow])] (sources := [15805])

-- 规范 · 用户不得其他规范禁限行为
def paragraph_17541 : Clause :=
  clause 17541 "2.(i)@17541" "247ac9e680205198" [
    express .user .ban .provider [.«其他规范禁限行为»] (ways := [.direct, .allow])] (sources := [15805])

-- 其他 · 用户不得其他可能损害他人平台利益的行为
def paragraph_17651 : Clause :=
  clause 17651 "2.(j)" "a31632cc18a24824" [
    express .user .ban .provider [.«其他可能损害他人平台利益的行为»] (ways := [.direct, .allow])] (sources := [15805])

-- 争议 · 排除法律明确规定时，平台声明免于承担演出赛事票务代理责任
def paragraph_17751 : Clause :=
  clause 17751 "1@17751" "7de3127340525031" [
    express .provider .disclaimer .user [.«演出赛事票务代理责任»] { excluded := [.«法律明确规定»] },
    express .provider .effort .user [.«协调保障利益»] { required := [.«与主办方出现争议»] },
    express .provider .effect .user [.«无权处理争议»] { required := [.«与主办方出现争议»] },
    express .provider .disclaimer .user [.«保证协调结果»]]

-- 免责 · 排除大麦单方故意过失致损时，平台声明免于承担用户损失
def paragraph_18196 : Clause :=
  clause 18196 "2@18196" "e550a46eb1db899e" [
    express .provider .disclaimer .user [.«用户损失»] { excluded := [.«大麦单方故意过失致损»] }]

-- 赔偿 · 违法或违反协议，造成大麦损失或第三人要求大麦赔偿或大麦受行政处罚时，平台有权终止侵权含停号删内容
def paragraph_18366 : Clause :=
  clause 18366 "@18366" "5a0e1027b7b723ef" [
    express .provider .power .user [.«终止侵权含停号删内容»]
      { required := [.«违法或违反协议»],
        alternatives := [.«造成大麦损失», .«第三人要求大麦赔偿», .«大麦受行政处罚»] },
    express .provider .claim .user [.«赔偿相应损失»]
      { required := [.«违法或违反协议»],
        alternatives := [.«造成大麦损失», .«第三人要求大麦赔偿», .«大麦受行政处罚»] }]

-- 不可控事件 · 不可控原因致系统异常，排除法律明确规定时，平台声明免于承担系统异常致交易失败信息丢失服务终止等
def paragraph_19145 : Clause :=
  clause 19145 "@19145" "fc902397f10b7fb4" [
    express .provider .disclaimer .user [.«系统异常致交易失败信息丢失服务终止等»]
      { required := [.«不可控原因致系统异常»],
        excluded := [.«法律明确规定»] },
    express .provider .effort .user [.«合理善后避免经济损失»] { required := [.«不可控原因致系统异常»] }]

-- 可分 · 裁定无效或不可执行时，双方可删除问题条款
def paragraph_19718 : Clause :=
  clause 19718 "1@19718" "88f99c2339984e88" [
    express .parties .permission .provider [.«删除问题条款»] { alternatives := [.«裁定无效», .«不可执行»] },
    express .parties .effect .provider [.«其余条款继续执行»]]

-- 管辖 · 双方对应的效果为适用中国法律
def paragraph_19933 : Clause :=
  clause 19933 "2@19933" "23728085e9023f72" [
    express .parties .effect .provider [.«适用中国法律»],
    express .parties .duty .provider [.«友好协商»] { required := [.«出现协议争议»] },
    express .parties .permission .provider [.«向北京东城区人民法院起诉»] { required := [.«协商不成»] }]

def agreement : Agreement where
  version := "alibaba-damai-website-us-43cfa8e0691f5674"
  operator := "Beijing Damai Cultural Media Development Co., Ltd.（damai.cn 英文网站协议）"
  clauses := [
    paragraph_851, paragraph_1319, paragraph_1604, paragraph_2188,
    paragraph_2633, paragraph_3632, paragraph_3874, paragraph_4480,
    paragraph_4873, paragraph_5187, paragraph_5963, paragraph_6418,
    paragraph_6759, paragraph_6948, paragraph_7273, paragraph_7493,
    paragraph_7938, paragraph_8404, paragraph_8656, paragraph_9164,
    paragraph_9504, paragraph_10005, paragraph_10332, paragraph_10453,
    paragraph_10613, paragraph_10684, paragraph_10759, paragraph_10881,
    paragraph_10980, paragraph_11128, paragraph_11226, paragraph_11770,
    paragraph_12474, paragraph_12994, paragraph_13245, paragraph_13500,
    paragraph_13623, paragraph_13865, paragraph_13984, paragraph_14155,
    paragraph_14616, paragraph_14682, paragraph_14789, paragraph_14832,
    paragraph_14928, paragraph_15019, paragraph_15095, paragraph_15199,
    paragraph_15359, paragraph_15439, paragraph_15565, paragraph_15699,
    paragraph_15805, paragraph_16259, paragraph_16329, paragraph_16484,
    paragraph_16721, paragraph_16797, paragraph_16981, paragraph_17129,
    paragraph_17347, paragraph_17541, paragraph_17651, paragraph_17751,
    paragraph_18196, paragraph_18366, paragraph_19145, paragraph_19718,
    paragraph_19933]

end Lean4Terms.Corporations.Alibaba.Damai.US.Website.Effective20201118H43cfa8e0
