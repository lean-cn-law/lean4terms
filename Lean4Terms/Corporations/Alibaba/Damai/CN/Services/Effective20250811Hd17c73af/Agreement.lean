import Lean4Terms.Domains.Terms.Agreement

namespace Lean4Terms.Corporations.Alibaba.Damai.CN.Services.Effective20250811Hd17c73af

open Lean4Terms.Agreements

-- 平台与提示 · 网站、应用、移动网页及小程序的共同入口
def paragraph_64 : Clause :=
  clause 64 "@64" "23871df402103d3d" [
    express .user .duty .provider [.«使用前阅读并注意加粗条款»]]

-- 成立 · 依页面完成注册信息且同意协议时，双方对应的效果为协议成立生效
def paragraph_234 : Clause :=
  clause 234 "1" "be8ba0957e376976" [
    express .parties .effect .provider [.«协议成立生效»] { required := [.«依页面完成注册信息», .«同意协议»] }]

-- 补充与年龄 · 选择相应服务时，用户应同意所选服务条款
def paragraph_284 : Clause :=
  clause 284 "2" "cafeefc7d42d3792" [
    express .user .duty .provider [.«同意所选服务条款»] { required := [.«选择相应服务»] },
    express .minor .duty .provider [.«监护参与下注册使用»] { required := [.«未满十八岁»] },
    express .minor .effect .provider [.«下单视为符合监护条件»] { required := [.«未满十八岁», .«已下单»] },
    express .guardian .liability .provider [.«按法律协议承担责任»] { required := [.«未满十八岁», .«已下单»] },
    express .minor .liability .provider [.«按法律协议承担责任»]
      { required := [.«未满十八岁», .«已下单»] }]
    (needs := ["演出订票服务条款@ADE", "电影退改签服务协议@ADF", "新增服务条款"])

-- 异议 · 有疑问时，用户可询问条款
def paragraph_452 : Clause :=
  clause 452 "2@452" "31d3e9904d0b62b3" [
    express .user .permission .provider [.«询问条款»] { required := [.«有疑问»] },
    express .provider .duty .user [.«解释条款»] { required := [.«收到用户咨询»] },
    express .user .permission .provider [.«停止注册», .«拒绝服务»]
      { alternatives := [.«条款有异议», .«无法准确理解»] }]

-- 变更 · 已公布的协议与规则或将来发布并合理通知的规则时，双方对应的效果为补充与正文同效
def paragraph_582 : Clause :=
  clause 582 "3" "0f70e0a796c661b4" [
    express .parties .effect .provider [.«补充与正文同效»]
      { alternatives := [.«已公布的协议与规则», .«将来发布并合理通知的规则»] },
    express .provider .power .user [.«酌改协议»]
      { alternatives := [.«规范变动», .«主管要求», .«服务变化», .«其他变更事由»] },
    express .provider .duty .user [.«公告或弹窗通知»] { required := [.«修改协议»] },
    express .provider .possibility .user [.«多处展示或多次确认»] { required := [.«修改协议»] },
    express .parties .effect .provider [.«自首次确认同意日起生效»] { required := [.«首次确认新版»] },
    express .user .permission .provider [.«立即停用»] { required := [.«不接受变更»] },
    express .user .effect .provider [.«视为知悉接受变动»] { required := [.«变动后继续用»] }]

-- 平台交易 · 平台对应的效果为提供第三方票务及商品服务交易场所
def paragraph_884 : Clause :=
  clause 884 "1@884" "4491f8b24c849579" [
    express .provider .effect .user [.«提供第三方票务及商品服务交易场所»],
    express .external .effect .provider [.«提供制定排期选座价格和交易规则»],
    express .external .permission .provider [.«依市场自主定价调整»] { required := [.«依法依规»] },
    express .provider .priority .user [.«成交价格»]
      { required := [.«结算»] }
      (takesPriority := ["订单结算页价格"]),
    express .user .duty .provider [.«与服务方协商»] { required := [.«价格争议»] },
    express .provider .permission .user [.«提供必要信息协商协助»]
      { required := [.«价格争议»] }]
    (needs := ["订单结算页价格", "购买页"])

-- 审核 · 平台应依法审核服务方、保存发布及交易信息
def paragraph_1266 : Clause :=
  clause 1266 "2@1266" "194ba54be65de673" [
    express .provider .duty .user [.«依法审核服务方», .«保存发布及交易信息»],
    express .provider .duty .user [.«更正显示错误»] { required := [.«发现信息有误»] },
    express .provider .noDuty .user [.«事前实时逐一审查商品信息与质量»],
    express .user .advice .provider [.«谨慎判断交易信息»],
    express .provider .disclaimer .user [.«保证资料真实合法及如期举行质量»] { required := [.«非大麦主办»] },
    express .user .permission .provider [.«向大麦或机关投诉举报»] { alternatives := [.«信息违法», .«侵害权益»] }]

-- 实名 · 依法须实名或特殊项目行政要求时，用户应实名认证
def paragraph_1692 : Clause :=
  clause 1692 "3@1692" "45e2e5230fe2f25c" [
    express .user .duty .provider [.«实名认证»] { alternatives := [.«依法须实名», .«特殊项目行政要求»] },
    express .provider .effect .user [.«不能提供相应服务»]
      { alternatives := [.«依法须实名», .«特殊项目行政要求»],
        excluded := [.«已完成实名»] }]

-- 其他商品 · 用户可购买衍生品券卡等
def paragraph_1767 : Clause :=
  clause 1767 "4" "5b9e3f8f99e19799" [
    express .user .permission .provider [.«购买衍生品券卡等»],
    express .user .duty .provider [.«购买前阅读规则»] { required := [.«购买其他商品服务»] },
    express .provider .priority .user [.«其他商品内容提供方和规则»]
      (takesPriority := ["商品页面"])]
    (needs := ["商品页面"])

-- 发票 · 消费时时，用户可向实际服务方索取发票及凭证
def paragraph_1864 : Clause :=
  clause 1864 "5" "0d57933e47086988" [
    express .user .permission .external [.«向实际服务方索取发票及凭证»] { required := [.«消费时»] },
    express .external .effect .provider [.«以实付价款为发票金额»]]

-- 消费目的 · 用户应出于真实消费交易
def paragraph_1933 : Clause :=
  clause 1933 "6" "5d577e34541be4d1" [
    express .user .duty .provider [.«出于真实消费交易»],
    express .user .ban .provider [.«交易»] { alternatives := [.«转售目的», .«营利目的», .«其他商业目的», .«非法目的»] }]

-- 价格与服务费 · 在线购票时，平台应披露所付票款情况
def paragraph_1983 : Clause :=
  clause 1983 "7" "14ba843877fb257a" [
    express .provider .duty .user [.«披露所付票款情况»] { required := [.«在线购票»] },
    express .provider .possibility .user [.«披露原价所含服务费»] { required := [.«在线购票»] },
    express .user .permission .provider [.«查电影服务费说明»] { required := [.«购买电影票»] },
    express .provider .possibility .user [.«纸质影票与线上明细不同»] { required := [.«影院系统差异»] },
    express .provider .priority .user [.«线上购票价款与构成»]
      { required := [.«电影票»] }
      (takesPriority := ["购票页面总价实付", "服务费说明@ADJ"]),
    express .user .permission .provider [.«在线购券»],
    express .provider .priority .user [.«其他商品规则»]
      (takesPriority := ["商品页面"])]
    (needs := ["购票页面总价实付", "服务费说明@ADJ", "商品页面"])

-- 退改规则 · 事前已购票，自身原因无法前往或不可抗力无法前往或拟调整安排时，平台适用顺序为演出电影演旅等退换改
def paragraph_2279 : Clause :=
  clause 2279 "8" "9c301035a7f53d26" [
    express .provider .priority .user [.«演出电影演旅等退换改»]
      { required := [.«事前已购票»],
        alternatives := [.«自身原因无法前往», .«不可抗力无法前往», .«拟调整安排»] }
      (takesPriority := ["相应订单展示信息"])]
    (needs := ["相应订单展示信息", "监管要求", "服务方规则"])

-- 下单前 · 提交订单前时，用户应核对下单需求及身体行程、阅读认可项目页所有信息、确认能满足观看需求
def paragraph_2439 : Clause :=
  clause 2439 "8@2439" "022ba885f1ef2c1a" [
    express .user .duty .provider [.«核对下单需求及身体行程», .«阅读认可项目页所有信息», .«确认能满足观看需求»]
      { required := [.«提交订单前»] }]
    (needs := ["演出订票服务条款@ADE", "电影退改签@ADF", "购票须知"])

-- 券 · 平台适用顺序为兑换券代金券使用
def paragraph_2571 : Clause :=
  clause 2571 "9" "dc984366e99ab07e" [
    express .provider .priority .user [.«兑换券代金券使用»] (takesPriority := ["公示规则"]),
    express .user .duty .provider [.«在规定日期范围内合理正当用券»]
      { required := [.«使用代金兑换券»] }]
    (needs := ["公示规则"])

-- 分享 · 用户可发布分享评价话题图片视频
def paragraph_2635 : Clause :=
  clause 2635 "10" "8e380c35592b98e9" [
    express .user .permission .provider [.«发布分享评价话题图片视频»],
    express .user .liability .provider [.«账号行为及后果», .«发布使用风险»],
    express .user .duty .provider [.«保证真实准确合法适当»] { required := [.«发布内容»] },
    express .provider .duty .user [.«依法形式审核»] { required := [.«用户发布内容»] },
    express .provider .disclaimer .user [.«发布风险所致损失»],
    express .provider .power .user [.«删除或屏蔽相关内容»] { alternatives := [.«平台自行决定», .«权利人要求»] },
    express .user .duty .provider [.«足额赔偿含商誉应诉成本»] { required := [.«侵权致大麦损失»] }]

-- 中止与终止 · 平台有权变更中断终止部分或全部服务、随实际调整服务
def paragraph_2930 : Clause :=
  clause 2930 "1@2930" "df75f0aee9c8a431" [
    express .provider .power .user [.«变更中断终止部分或全部服务», .«随实际调整服务»],
    express .provider .effort .user [.«事先公告»] { required := [.«调整服务»] },
    express .provider .duty .user [.«提前三十日以上公示»] { required := [.«终止服务»] }]

-- 冻结 · 收到行政或司法机关通知，排除收到书面解除通知时，平台有权立即中断冻结账户及余额
def paragraph_3029 : Clause :=
  clause 3029 "2@3029" "8c6df7d369254317" [
    express .provider .power .user [.«立即中断冻结账户及余额»]
      { required := [.«收到行政或司法机关通知»],
        excluded := [.«收到书面解除通知»] },
    express .provider .effect .user [.«恢复账户余额»] { required := [.«依机关通知已冻结», .«收到书面解除通知»] }]

-- 密码 · 大麦已注册时，用户可随时改密码
def paragraph_3123 : Clause :=
  clause 3123 "1@3123" "85e6fbde0d145f1c" [
    express .user .permission .provider [.«随时改密码»] { required := [.«大麦已注册»] },
    express .user .duty .provider [.«谨慎保存使用密码»] { required := [.«大麦已注册»] }]

-- 安全 · 用户应保密账户名昵称密码
def paragraph_3169 : Clause :=
  clause 3169 "2@3169" "f5538ecb47167840" [
    express .user .duty .provider [.«保密账户名昵称密码»],
    express .user .liability .provider [.«凭账户发生的所有活动»]]

-- 信息采集 · 大麦已注册且服务必要时，平台可能收集姓名电话邮箱地址等
def paragraph_3253 : Clause :=
  clause 3253 "2(1)" "ae1b8e416679652a" [
    express .provider .possibility .user [.«收集姓名电话邮箱地址等»]
      { required := [.«大麦已注册», .«服务必要»] }] (sources := [3169])
    (needs := ["详情页面", "大麦隐私政策"])

-- 登出 · 每次上网结束时，用户应正确登出
def paragraph_3321 : Clause :=
  clause 3321 "2(2)" "b72abc5b380b8e92" [
    express .user .duty .provider [.«正确登出»] { required := [.«每次上网结束»] },
    express .provider .disclaimer .user [.«未登出所致损失»] { required := [.«未按要求退出»] },
    express .provider .effect .user [.«处理请求需合理时间»],
    express .provider .disclaimer .user [.«行动前已生后果»]
      { required := [.«采取行动之前»] }] (sources := [3169])

-- 盗用 · 发现未授权使用时，用户可立即通知授权采取限制措施
def paragraph_3437 : Clause :=
  clause 3437 "2(3)" "21aa7443fb2907fa" [
    express .user .permission .provider [.«立即通知授权采取限制措施»] { required := [.«发现未授权使用»] },
    express .user .ban .provider [.«泄露账户密码»],
    express .provider .duty .user [.«不主动索取账号密码», .«持续更新技术措施»],
    express .provider .effort .user [.«保护服务器端账号安全»],
    express .user .duty .provider [.«立即通知»] { required := [.«怀疑不安全»] },
    express .user .permission .external [.«向侵权人追偿»] { alternatives := [.«主动泄露而受损», .«遭攻击诈骗而受损»] },
    express .provider .effort .user [.«法律框架内协助»] { required := [.«用户求助»] }] (sources := [3169])

-- 账户财产 · 排除相关财产权益或平台同意时，用户不得转让赠与继承大麦账户
def paragraph_3693 : Clause :=
  clause 3693 "2(4)" "61c45376bdf9d396" [
    express .user .ban .provider [.«转让赠与继承大麦账户»] { excluded := [.«相关财产权益», .«平台同意»] },
    express .user .ban .provider [.«转让赠与继承大麦账户»]
      { excluded := [.«相关财产权益», .«有法律规定», .«有司法裁定»] }] (sources := [3169])
    (needs := ["第4条第7款"])

-- 限制对象 · 用户应保证非受限人且不向其直接间接提供资金商品服务
def paragraph_3758 : Clause :=
  clause 3758 "3@3758" "95895334c4c8e146" [
    express .user .duty .provider [.«保证非受限人且不向其直接间接提供资金商品服务»],
    express .user .duty .provider [.«停用»] { alternatives := [.«系受制裁限制对象», .«向受限对象提供资金商品服务»] },
    express .user .possibility .provider [.«不能正常注册使用»]
      { alternatives := [.«系受制裁限制对象», .«向受限对象提供资金商品服务»] }]

-- 履约主体 · 服务需要时，平台有权变更增加履约方
def paragraph_3873 : Clause :=
  clause 3873 "4@3873" "95f4d7689e8dc414" [
    express .provider .power .user [.«变更增加履约方»] { required := [.«服务需要»] },
    express .user .effect .provider [.«视为同意新履约相对方»] { required := [.«履约方变动后继续用»] }]

-- 注册证明 · 注册账号或使用账号时，用户应提供真实准确合法有效身份证明及必要信息
def paragraph_3935 : Clause :=
  clause 3935 "5@3935" "1cf921a70e025e18" [
    express .user .duty .provider [.«提供真实准确合法有效身份证明及必要信息»] { alternatives := [.«注册账号», .«使用账号»] },
    express .user .duty .provider [.«及时更新»] { required := [.«注册信息变动»] },
    express .provider .power .user [.«要求更正补充», .«拒绝相关服务»]
      { alternatives := [.«信息不实不准不合法», .«有理由存疑»] },
    express .user .possibility .provider [.«无法修改初始实名验证信息»] { required := [.«安全识别需要»] }]

-- 二次放号 · 使用期间且验证二次放号时，平台可向运营商及相关合作方查询核实处理手机注册等信息
def paragraph_4138 : Clause :=
  clause 4138 "6@4138" "276c6f12c40f1714" [
    express .provider .permission .user [.«向运营商及相关合作方查询核实处理手机注册等信息»]
      { required := [.«使用期间», .«验证二次放号»] }]

-- 权属及风险 · 平台对应的效果为账号归大麦
def paragraph_4224 : Clause :=
  clause 4224 "7@4224" "2b45e00c3538dbf5" [
    express .provider .effect .user [.«账号归大麦»],
    express .user .permission .provider [.«使用大麦账户»] { required := [.«完成注册»] },
    express .user .ban .provider [.«提供他人使用或处分大麦账号»],
    express .user .duty .provider [.«妥善保管账号密码»],
    express .user .liability .provider [.«账号行为后果»],
    express .user .duty .provider [.«及时通知»] { required := [.«账号非本人操作或使用»] },
    express .provider .power .user [.«终止相关服务»]
      { required := [.«识别账号或软件信息安全风险»],
        excluded := [.«本人可信请求恢复»] },
    express .provider .power .user [.«终止相关服务»]
      { required := [.«识别账号或软件信息安全风险»],
        excluded := [.«软件信息威胁消除»] }]
    (needs := ["第4条第2项"])

-- 隐私 · 使用大麦时，平台可依政策收集使用分享存储保护个人信息
def paragraph_4489 : Clause :=
  clause 4489 "1@4489" "4582c7ed03226500" [
    express .provider .permission .user [.«依政策收集使用分享存储保护个人信息»] { required := [.«使用大麦»] },
    express .user .advice .provider [.«阅读完整隐私政策»]] (needs := ["大麦隐私政策"])

-- 身份信息 · 用户应保证用户名昵称简介全部信息合法有权
def paragraph_4627 : Clause :=
  clause 4627 "2@4627" "21509892aab83099" [
    express .user .duty .provider [.«保证用户名昵称简介全部信息合法有权»],
    express .provider .power .user [.«删除或屏蔽用户名昵称简介»] { excluded := [.«合法拥有资料权利»] }]

-- 名称 · 用户不得使用领导人名人真名字号艺名笔名作资料
def paragraph_4723 : Clause :=
  clause 4723 "2(1)@4723" "d1078b18e5d3faa1" [
    express .user .ban .provider [.«使用领导人名人真名字号艺名笔名作资料»]] (sources := [4627])

-- 冒用 · 用户不得冒用机构名称作资料、使用不文明歧视侮辱猥亵字段
def paragraph_4756 : Clause :=
  clause 4756 "2(2)@4756" "4f58aabad3813271" [
    express .user .ban .provider [.«冒用机构名称作资料», .«使用不文明歧视侮辱猥亵字段»]] (sources := [4627])

-- 误导 · 用户不得使用歧义误导违法资料
def paragraph_4801 : Clause :=
  clause 4801 "2(3)@4801" "5beedce76e392058" [
    express .user .ban .provider [.«使用歧义误导违法资料»]] (sources := [4627])

-- 盗用 · 用户不得盗用头像资料或冒用他人名义
def paragraph_4829 : Clause :=
  clause 4829 "2(4)@4829" "dc5d49f69c9002cb" [
    express .user .ban .provider [.«盗用头像资料或冒用他人名义»]] (sources := [4627])

-- 侵权 · 用户不得使用侵害人格知识产权商业秘密等的资料
def paragraph_4854 : Clause :=
  clause 4854 "2(5)" "ef7ac2a2080502c0" [
    express .user .ban .provider [.«使用侵害人格知识产权商业秘密等的资料»]] (sources := [4627])

-- 交易 · 用户不得使用强制诱导欺骗违规交易资料
def paragraph_4887 : Clause :=
  clause 4887 "2(6)" "c86aaebb865df29c" [
    express .user .ban .provider [.«使用强制诱导欺骗违规交易资料»]] (sources := [4627])

-- 禁限信息 · 用户不得使用其他规范禁限资料
def paragraph_4912 : Clause :=
  clause 4912 "2(7)" "d050b4cec1b7cdb7" [
    express .user .ban .provider [.«使用其他规范禁限资料»]] (sources := [4627])

-- 利益 · 用户不得使用可能损害平台用户公共利益的资料
def paragraph_4957 : Clause :=
  clause 4957 "2(8)" "206f6fde0312c7a7" [
    express .user .ban .provider [.«使用可能损害平台用户公共利益的资料»]] (sources := [4627])

-- 关联共享 · 年报披露的关联公司且改善服务且符合隐私政策时，平台可能共享必要个人信息
def paragraph_4988 : Clause :=
  clause 4988 "3@4988" "a3da8c99b56d118b" [
    express .provider .possibility .user [.«共享必要个人信息»]
      { required := [.«年报披露的关联公司», .«改善服务», .«符合隐私政策»] },
    express .provider .ban .user [.«共享非必要个人信息»]
      { required := [.«关联共享»] }]
    (needs := ["大麦隐私政策", "集团最新年报"])

-- 权属 · 平台对应的效果为服务内容归平台或权利人
def paragraph_5195 : Clause :=
  clause 5195 "1@5195" "9b2b8477a14e4cd0" [
    express .provider .effect .user [.«服务内容归平台或权利人»],
    express .provider .effect .user [.«支撑软件系统秘密及知识产权归平台»] { excluded := [.«另有约定»] },
    express .user .ban .provider [.«删改遮盖权利声明», .«展示使用处理商标»] { excluded := [.«大麦事先书面同意»] }]

-- 发布许可 · 上传内容或发布内容时，用户应保证有著作权或合法授权且合法不侵权
def paragraph_5383 : Clause :=
  clause 5383 "2@5383" "82dc594cf8166eb3" [
    express .user .duty .provider [.«保证有著作权或合法授权且合法不侵权»] { alternatives := [.«上传内容», .«发布内容»] },
    express .group .permission .provider [.«全球免费不可撤销无期限可转授权使用»]
      { alternatives := [.«上传内容», .«发布内容»] }]

-- 开发推广 · 大麦开发宣传等用途，上传内容或发布内容时，相关主体可复制翻译编入现有未来作品媒体技术
def paragraph_5544 : Clause :=
  clause 5544 "2(1)@5544" "ee55c4af77387ba8" [
    express .group .permission .provider [.«复制翻译编入现有未来作品媒体技术»]
      { required := [.«大麦开发宣传等用途»],
        alternatives := [.«上传内容», .«发布内容»] }] (sources := [5383])

-- 媒体 · 大麦推广等用途，上传内容或发布内容时，相关主体可授权合作媒体运营商播放传播
def paragraph_5600 : Clause :=
  clause 5600 "2(2)@5600" "86c76adaff75eb71" [
    express .group .permission .provider [.«授权合作媒体运营商播放传播»]
      { required := [.«大麦推广等用途»],
        alternatives := [.«上传内容», .«发布内容»] }] (sources := [5383])

-- 善意 · 上传内容或发布内容时，相关主体可其他善意使用
def paragraph_5661 : Clause :=
  clause 5661 "2(3)@5661" "59d254071c33e1a6" [
    express .group .permission .provider [.«其他善意使用»]
      { alternatives := [.«上传内容», .«发布内容»] }] (sources := [5383])

-- 权属保留 · 授予内容许可时，相关主体对应的效果为授权不变权属不影响用户行权
def paragraph_5685 : Clause :=
  clause 5685 "2@5685" "14e1073dff2aef32" [
    express .group .effect .provider [.«授权不变权属不影响用户行权»]
      { required := [.«授予内容许可»] }] (sources := [5383])

-- 编辑 · 发布内容时，相关主体可审查删减编辑修改
def paragraph_5744 : Clause :=
  clause 5744 "3@5744" "f43fe1834197e94c" [
    express .group .permission .provider [.«审查删减编辑修改»] { required := [.«发布内容»] }]

-- 合作 · 上传内容或发布内容时，平台可请求优先合作
def paragraph_5788 : Clause :=
  clause 5788 "4@5788" "7da6bc097b791c2f" [
    express .provider .claim .user [.«优先合作»] { alternatives := [.«上传内容», .«发布内容»] }]

-- 内容处置 · 用户承担的责任为发表上传传送内容全部责任
def paragraph_5835 : Clause :=
  clause 5835 "@5835" "e51d53486539c6ad" [
    express .user .liability .provider [.«发表上传传送内容全部责任»],
    express .provider .power .user [.«删除或屏蔽相关信息»] { required := [.«违反禁发规则»] }]

-- 宪法 · 用户不得传播反宪法基本原则信息
def paragraph_5943 : Clause :=
  clause 5943 "1(1)" "1b2a6ce5c30141c4" [
    express .user .ban .provider [.«传播反宪法基本原则信息»] (ways := [.publish, .share, .transmit])] (sources := [5835])

-- 国安 · 用户不得传播危害安全秘密政权统一信息
def paragraph_5961 : Clause :=
  clause 5961 "1(2)" "82b8d5fcb725c75d" [
    express .user .ban .provider [.«传播危害安全秘密政权统一信息»] (ways := [.publish, .share, .transmit])] (sources := [5835])

-- 荣誉 · 用户不得传播损害国家荣誉利益信息
def paragraph_5994 : Clause :=
  clause 5994 "1(3)" "521198a1d3e86aae" [
    express .user .ban .provider [.«传播损害国家荣誉利益信息»] (ways := [.publish, .share, .transmit])] (sources := [5835])

-- 民族 · 用户不得传播民族仇恨歧视破坏团结信息
def paragraph_6009 : Clause :=
  clause 6009 "1(4)" "c8db84ac3f53a396" [
    express .user .ban .provider [.«传播民族仇恨歧视破坏团结信息»] (ways := [.publish, .share, .transmit])] (sources := [5835])

-- 宗教 · 用户不得传播破坏宗教政策邪教迷信信息
def paragraph_6033 : Clause :=
  clause 6033 "1(5)" "39bedea9f18dda29" [
    express .user .ban .provider [.«传播破坏宗教政策邪教迷信信息»] (ways := [.publish, .share, .transmit])] (sources := [5835])

-- 秩序 · 用户不得传播谣言扰序损害稳定公益信息
def paragraph_6057 : Clause :=
  clause 6057 "1(6)" "7da3a8f30a65784a" [
    express .user .ban .provider [.«传播谣言扰序损害稳定公益信息»] (ways := [.publish, .share, .transmit])] (sources := [5835])

-- 有害信息 · 用户不得传播淫秽色情赌博暴力凶杀恐怖教唆信息
def paragraph_6090 : Clause :=
  clause 6090 "1(7)" "9f6c22ae6cf959f3" [
    express .user .ban .provider [.«传播淫秽色情赌博暴力凶杀恐怖教唆信息»] (ways := [.publish, .share, .transmit])] (sources := [5835])

-- 不当内容 · 用户不得传播虚假诈骗有害胁迫骚扰粗俗侵犯隐私及违背公序等信息
def paragraph_6121 : Clause :=
  clause 6121 "1(8)" "38e974353c074523" [
    express .user .ban .provider [.«传播虚假诈骗有害胁迫骚扰粗俗侵犯隐私及违背公序等信息»] (ways := [.publish, .share, .transmit])] (sources := [5835])

-- 侮辱 · 用户不得传播侮辱诽谤侵权信息
def paragraph_6179 : Clause :=
  clause 6179 "1(9)" "1b31bafe73cd1e53" [
    express .user .ban .provider [.«传播侮辱诽谤侵权信息»] (ways := [.publish, .share, .transmit])] (sources := [5835])

-- 侵权 · 用户不得传播侵害人格知识产权商业秘密等内容
def paragraph_6202 : Clause :=
  clause 6202 "1(10)" "c6f2b8b61c2125bf" [
    express .user .ban .provider [.«传播侵害人格知识产权商业秘密等内容»] (ways := [.publish, .share, .transmit])] (sources := [5835])

-- 规范 · 用户不得传播其他规范禁限内容
def paragraph_6238 : Clause :=
  clause 6238 "1(11)" "c7fc85643505ef27" [
    express .user .ban .provider [.«传播其他规范禁限内容»] (ways := [.publish, .share, .transmit])] (sources := [5835])

-- 平台判断 · 用户不得传播平台认定不宜展示内容
def paragraph_6282 : Clause :=
  clause 6282 "1(12)" "75f6ebe7b3cbbbf1" [
    express .user .ban .provider [.«传播平台认定不宜展示内容»] (ways := [.publish, .share, .transmit])] (sources := [5835])

-- 行为处置 · 自行违规或允许他人用账号违规时，平台有权冻结部分或全部功能、删除屏蔽信息
def paragraph_6314 : Clause :=
  clause 6314 "@6314" "2e197f03231ccc9f" [
    express .provider .power .user [.«冻结部分或全部功能», .«删除屏蔽信息»]
      { alternatives := [.«自行违规», .«允许他人用账号违规»] }]

-- 他人 · 用户不得损害他人合法权益
def paragraph_6422 : Clause :=
  clause 6422 "2(1)@6422" "38a6684ee78ecc0e" [
    express .user .ban .provider [.«损害他人合法权益»] (ways := [.direct, .allow])] (sources := [6314])

-- 冒充 · 用户不得冒充他人机构或谎称关联
def paragraph_6441 : Clause :=
  clause 6441 "2(2)@6441" "45e347bc6aa55b1f" [
    express .user .ban .provider [.«冒充他人机构或谎称关联»] (ways := [.direct, .allow])] (sources := [6314])

-- 资料 · 排除合法授权时，用户不得截获篡改收集存储删除他人资料
def paragraph_6481 : Clause :=
  clause 6481 "2(3)@6481" "b85d7844ec85e5c5" [
    express .user .ban .provider [.«截获篡改收集存储删除他人资料»]
      { excluded := [.«合法授权»] } (ways := [.direct, .allow]),
    express .user .ban .provider [.«非法或不当使用资料»] (ways := [.direct, .allow])] (sources := [6314])

-- 传播 · 用户不得发布传播第七条禁止内容
def paragraph_6554 : Clause :=
  clause 6554 "2(4)@6554" "f3a4dcef2a170705" [
    express .user .ban .provider [.«发布传播第七条禁止内容»] (ways := [.direct, .allow])] (sources := [6314, 5835])

-- 劝诱 · 用户不得发布传播促销优惠存票广告等劝诱材料
def paragraph_6576 : Clause :=
  clause 6576 "2(5)@6576" "fc35f93908a05047" [
    express .user .ban .provider [.«发布传播促销优惠存票广告等劝诱材料»] (ways := [.direct, .allow])] (sources := [6314])

-- 商业 · 排除大麦明确许可时，用户不得商用服务或谋取第三方利益
def paragraph_6626 : Clause :=
  clause 6626 "2(6)@6626" "da58108a4f1c70ec" [
    express .user .ban .provider [.«商用服务或谋取第三方利益»]
      { excluded := [.«大麦明确许可»] } (ways := [.direct, .allow])] (sources := [6314])

-- 有害程序 · 用户不得传播干扰破坏购票秩序生态等的病毒
def paragraph_6668 : Clause :=
  clause 6668 "2(7)@6668" "2c4f700a74b94cdb" [
    express .user .ban .provider [.«传播干扰破坏购票秩序生态等的病毒»] (ways := [.direct, .allow])] (sources := [6314])

-- 秩序 · 用户不得干扰破坏服务网络或违反安全要求
def paragraph_6735 : Clause :=
  clause 6735 "2(8)@6735" "f3bd276bb701770b" [
    express .user .ban .provider [.«干扰破坏服务网络或违反安全要求»] (ways := [.direct, .allow])] (sources := [6314])

-- 作弊 · 用户不得作弊套现虚假交易批量注册刷单刷分模拟客户端攻击等
def paragraph_6788 : Clause :=
  clause 6788 "2(9)" "af415b0b3e65f682" [
    express .user .ban .provider [.«作弊套现虚假交易批量注册刷单刷分模拟客户端攻击等»] (ways := [.direct, .allow])] (sources := [6314])

-- 源码 · 用户不得逆向或尝试发现源码
def paragraph_6849 : Clause :=
  clause 6849 "2(10)" "1eaae2a2fd93653c" [
    express .user .ban .provider [.«逆向或尝试发现源码»] (ways := [.direct, .allow])] (sources := [6314])

-- 工具 · 用户不得插件等干扰修改影响运行、自动化程序等接入
def paragraph_6889 : Clause :=
  clause 6889 "2(11)" "6ceffad7fd4a24ed" [
    express .user .ban .provider [.«插件等干扰修改影响运行», .«自动化程序等接入»] (ways := [.direct, .allow])] (sources := [6314])

-- 安全 · 排除获得许可时，用户不得探测弱点等破坏网络安全
def paragraph_6966 : Clause :=
  clause 6966 "2(12)" "2ee0361962a30ff2" [
    express .user .ban .provider [.«探测弱点等破坏网络安全»]
      { excluded := [.«获得许可»] } (ways := [.direct, .allow])] (sources := [6314])

-- 入侵 · 用户不得非法侵入干扰窃取等危害网络安全
def paragraph_7011 : Clause :=
  clause 7011 "2(13)" "405920051e9b5bc8" [
    express .user .ban .provider [.«非法侵入干扰窃取等危害网络安全»] (ways := [.direct, .allow])] (sources := [6314])

-- 规范 · 用户不得其他规范禁限行为
def paragraph_7049 : Clause :=
  clause 7049 "2(14)" "7a4d6eb041c98057" [
    express .user .ban .provider [.«其他规范禁限行为»] (ways := [.direct, .allow])] (sources := [6314])

-- 其他 · 用户不得其他可能损害他人公共平台利益的行为
def paragraph_7093 : Clause :=
  clause 7093 "2(15)" "2c0d29d691d818e6" [
    express .user .ban .provider [.«其他可能损害他人公共平台利益的行为»] (ways := [.direct, .allow])] (sources := [6314])

-- 维权 · 实际消费发生问题时，用户应与主办方或影院协商
def paragraph_7136 : Clause :=
  clause 7136 "1@7136" "4af94e42b9a45c9a" [
    express .user .duty .external [.«与主办方或影院协商»] { required := [.«实际消费发生问题»] },
    express .user .permission .provider [.«司法解决服务方争议»] { required := [.«协商不成»] },
    express .user .permission .provider [.«通知大麦»] { required := [.«实际消费发生问题»] },
    express .provider .duty .user [.«依法提供必要信息和协助»] { required := [.«接到消费问题通知»] }]

-- 合同 · 用户应核对页面并完全同意后提交付款
def paragraph_7266 : Clause :=
  clause 7266 "2@7266" "cafee36aa4d2af96" [
    express .user .duty .provider [.«核对页面并完全同意后提交付款»],
    express .user .effect .provider [.«接受订单内容并与服务方订立购买合同»] { required := [.«确认订单», .«完成付款»] },
    express .user .duty .provider [.«妥善保管票券»],
    express .user .liability .provider [.«自负遗失损失»] { required := [.«保管不当致票券遗失»] }]

-- 免责 · 排除大麦单方故意过失致损时，平台声明免于承担用户损失
def paragraph_7495 : Clause :=
  clause 7495 "3@7495" "a7520d5ddfdaa669" [
    express .provider .disclaimer .user [.«用户损失»] { excluded := [.«大麦单方故意过失致损»] }]

-- 违约 · 违反协议或违反公示规则时，平台有权采取必要措施追责终止账号删除内容
def paragraph_7544 : Clause :=
  clause 7544 "@7544" "da5f4e9eedcf3da5" [
    express .provider .power .user [.«采取必要措施追责终止账号删除内容»] { alternatives := [.«违反协议», .«违反公示规则»] },
    express .provider .power .user [.«处置同一用户其他账号»]
      { required := [.«同一用户多个大麦账号»],
        alternatives := [.«违反协议», .«违反公示规则»] }]

-- 追偿 · 违法或违反协议公示规则，造成相应损失或大麦受行政处罚时，用户应赔偿大麦关联方及第三方相应损失
def paragraph_7714 : Clause :=
  clause 7714 "@7714" "6d26f0920584fc9a" [
    express .user .duty .provider [.«赔偿大麦关联方及第三方相应损失»]
      { required := [.«违法或违反协议公示规则»],
        alternatives := [.«造成相应损失», .«大麦受行政处罚»] },
    express .group .claim .provider [.«追偿相应损失»] { required := [.«用户行为引起第三方主张», .«已向第三方履行给付等义务»] }]

-- 不可控事件 · 不可控原因致系统异常，排除法律明确规定时，平台声明免于承担系统异常致交易失败信息丢失服务终止等
def paragraph_7887 : Clause :=
  clause 7887 "@7887" "68add0fd4098564e" [
    express .provider .disclaimer .user [.«系统异常致交易失败信息丢失服务终止等»]
      { required := [.«不可控原因致系统异常»],
        excluded := [.«法律明确规定»] },
    express .provider .effort .user [.«合理善后避免经济损失»] { required := [.«不可控原因致系统异常»] }]

-- 联系方式 · 用户应保持真实有效可联系且及时更新、及时关注通知
def paragraph_8015 : Clause :=
  clause 8015 "1@8015" "8a8b6b678f83192a" [
    express .user .duty .provider [.«保持真实有效可联系且及时更新», .«及时关注通知»],
    express .provider .permission .user [.«系统消息联系»],
    express .provider .duty .user [.«通过一项或多项联系方式通知»] { required := [.«发送通知»] }]

-- 通知 · 电子书面通知发送成功时，平台对应的效果为发送成功视为送达
def paragraph_8190 : Clause :=
  clause 8190 "2@8190" "7673f9ce20bb5e88" [
    express .provider .effect .user [.«发送成功视为送达»] { required := [.«电子书面通知发送成功»] },
    express .provider .effect .user [.«交邮后第五个自然日视为送达»] { required := [.«按所供地址交邮»] }]

-- 文书 · 大麦使用争议时，有权机关可以短信邮件邮寄公告等一种或多种送达
def paragraph_8341 : Clause :=
  clause 8341 "3@8341" "7f6e3bbb6c4a137e" [
    express .authority .permission .user [.«以短信邮件邮寄公告等一种或多种送达»] { required := [.«大麦使用争议»] },
    express .authority .effect .provider [.«向指定联系方式发出视为送达»] { required := [.«向注册或更新联系方式发法律文书»] },
    express .authority .effect .provider [.«以最先送达为准»] { required := [.«多种文书送达方式»] },
    express .authority .effect .provider [.«覆盖各司法阶段»],
    express .user .duty .provider [.«保证联系方式真实准确有效并实时更新»],
    express .user .liability .provider [.«误送迟送可能后果»] { required := [.«联系不确或未及时更新致送达问题»] }]

-- 可分 · 认定无效或不可执行时，双方可删除问题条款
def paragraph_8734 : Clause :=
  clause 8734 "1@8734" "8edb489ecea6c05d" [
    express .parties .permission .provider [.«删除问题条款»] { alternatives := [.«认定无效», .«不可执行»] },
    express .parties .effect .provider [.«其余条款继续执行»]]

-- 管辖 · 双方对应的效果为适用中国法律
def paragraph_8787 : Clause :=
  clause 8787 "2@8787" "15a92fe53629c8e7" [
    express .parties .effect .provider [.«适用中国法律»],
    express .parties .effort .provider [.«友好协商»] { required := [.«出现协议争议»] },
    express .parties .permission .provider [.«向北京互联网法院起诉»] { required := [.«协商不成»] }]

def agreement : Agreement where
  version := "alibaba-damai-services-cn-d17c73af2a2d2543"
  operator := "北京大麦文化传媒发展有限公司"
  clauses := [
    paragraph_64, paragraph_234, paragraph_284, paragraph_452,
    paragraph_582, paragraph_884, paragraph_1266, paragraph_1692,
    paragraph_1767, paragraph_1864, paragraph_1933, paragraph_1983,
    paragraph_2279, paragraph_2439, paragraph_2571, paragraph_2635,
    paragraph_2930, paragraph_3029, paragraph_3123, paragraph_3169,
    paragraph_3253, paragraph_3321, paragraph_3437, paragraph_3693,
    paragraph_3758, paragraph_3873, paragraph_3935, paragraph_4138,
    paragraph_4224, paragraph_4489, paragraph_4627, paragraph_4723,
    paragraph_4756, paragraph_4801, paragraph_4829, paragraph_4854,
    paragraph_4887, paragraph_4912, paragraph_4957, paragraph_4988,
    paragraph_5195, paragraph_5383, paragraph_5544, paragraph_5600,
    paragraph_5661, paragraph_5685, paragraph_5744, paragraph_5788,
    paragraph_5835, paragraph_5943, paragraph_5961, paragraph_5994,
    paragraph_6009, paragraph_6033, paragraph_6057, paragraph_6090,
    paragraph_6121, paragraph_6179, paragraph_6202, paragraph_6238,
    paragraph_6282, paragraph_6314, paragraph_6422, paragraph_6441,
    paragraph_6481, paragraph_6554, paragraph_6576, paragraph_6626,
    paragraph_6668, paragraph_6735, paragraph_6788, paragraph_6849,
    paragraph_6889, paragraph_6966, paragraph_7011, paragraph_7049,
    paragraph_7093, paragraph_7136, paragraph_7266, paragraph_7495,
    paragraph_7544, paragraph_7714, paragraph_7887, paragraph_8015,
    paragraph_8190, paragraph_8341, paragraph_8734, paragraph_8787]

end Lean4Terms.Corporations.Alibaba.Damai.CN.Services.Effective20250811Hd17c73af
