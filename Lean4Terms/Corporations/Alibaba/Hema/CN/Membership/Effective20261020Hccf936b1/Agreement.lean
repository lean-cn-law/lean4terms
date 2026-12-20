import Lean4Terms.Domains.Terms.Agreement

namespace Lean4Terms.Corporations.Alibaba.Hema.CN.Membership.Effective20261020Hccf936b1

open Lean4Terms.Agreements

-- 引言 · 指向盒马服务
def paragraph_39 : Clause :=
  clause 39 "@39" "a6faacf240f281e6" [] (reason := "指向盒马服务")

-- 同意 · 免责提示的对象按本版文字指向用户
def paragraph_57 : Clause :=
  clause 57 "@57" "b748d18645565180" [
    express .user .duty .provider [.«事先审阅各条并重点阅读用户限责免责及争议等»],
    express .provider .duty .user [.«以加粗下划线提示用户免责法律及管辖等»],
    express .user .effect .provider [.«视为已阅读理解并接受约束»] { required := [.«点击同意»] },
    express .user .duty .provider [.«不同意协议并停止注册登录使用»] { required := [.«不接受本协议»] }]

-- 其他协议 · 用户可用已注册淘宝账户或其他认可方式登录
def paragraph_256 : Clause :=
  clause 256 "@256" "367cfcf966a51654" [
    express .user .permission .provider [.«用已注册淘宝账户或其他认可方式登录»],
    express .provider .effect .user [.«使用所填或授权要素对应淘宝账户最终登录使用»] { required := [.«通过盒马认可快捷方式登录»] },
    express .user .duty .provider [.«阅读理解并接受淘宝及支付宝服务和隐私协议»],
    express .user .effect .provider [.«视为接受四份关联协议»] { required := [.«同意盒马协议»] },
    express .user .duty .provider [.«立即停止注册登录»] { required := [.«不同意前述任一约定»] },
    express .user .effect .provider [.«无法使用盒马服务»]
      { required := [.«不同意前述任一约定»] }]
    (needs := ["淘宝平台服务协议@T", "淘宝网隐私权政策", "支付宝服务协议", "支付宝隐私权政策"])

-- 签约 · 双方对应的效果为用户与上海盒礼网络技术服务有限公司签约
def paragraph_588 : Clause :=
  clause 588 "@588" "2f88ff1432bc858a" [
    express .parties .effect .provider [.«用户与上海盒礼网络技术服务有限公司签约»]]

-- 用户 · 覆盖使用平台的自然人、法人及其他组织
def paragraph_645 : Clause :=
  clause 645 "1" "26201499391b4489" [] (reason := "覆盖使用平台的自然人、法人及其他组织")

-- 运营 · 平台对应的效果为上海盒礼受上海盒马网络科技有限公司委托推广运营平台
def paragraph_681 : Clause :=
  clause 681 "2" "1a49866ec1f9bc4f" [
    express .provider .effect .user [.«上海盒礼受上海盒马网络科技有限公司委托推广运营平台»]]

-- 服务 · 包含线上渠道和盒马或关联方实体门店的零售配套服务
def paragraph_754 : Clause :=
  clause 754 "3" "40149275626ad42f" [] (reason := "包含线上渠道和盒马或关联方实体门店的零售配套服务")

-- 商家 · 平台可能引进非盒马及关联方的第三方商家
def paragraph_846 : Clause :=
  clause 846 "4" "a357571cb9a8274c" [
    express .provider .possibility .user [.«引进非盒马及关联方的第三方商家»]]

-- 渠道 · 平台可能在现有或将开各端提供不同商品服务或优惠
def paragraph_923 : Clause :=
  clause 923 "5" "309b170f1030bd1d" [
    express .provider .possibility .user [.«在现有或将开各端提供不同商品服务或优惠»],
    express .user .permission .provider [.«登录多个开放系统渠道»]]

-- 关联 · 关联公司以集团最新上市年报披露为识别依据
def paragraph_1079 : Clause :=
  clause 1079 "6" "d507f224dc6c14f8" [] (needs := ["阿里巴巴集团控股有限公司最新年报"]) (reason := "关联公司以集团最新上市年报披露为识别依据")

-- 单列 · 仅确立适用关系，未笼统判断冲突胜负
def paragraph_1155 : Clause :=
  clause 1155 "6@1155" "8080d69632dc8199" [
    express .parties .effect .provider [.«对相应产品适用独立服务协议»]
      { required := [.«盒马或关联公司另设用户服务协议»] }]
    (needs := ["相应产品服务协议"])

-- 补充 · 双方对应的效果为现有未来规则规范协议等组成本文且效力相同
def paragraph_1211 : Clause :=
  clause 1211 "1@1211" "10ac5705d6728b38" [
    express .parties .effect .provider [.«现有未来规则规范协议等组成本文且效力相同»],
    express .provider .effect .user [.«依法规及秩序和消费者保护需要不时修改»],
    express .provider .duty .user [.«经法定或约定程序事先公布», .«按本协议通知方式通知»]
      { required := [.«修改协议»] }]
    (needs := ["盒马其他规则规范协议"])

-- 异议 · 不同意变更时，用户可生效前联系盒马反馈
def paragraph_1412 : Clause :=
  clause 1412 "2@1412" "8c5da5ec1e8bc8b7" [
    express .user .permission .provider [.«生效前联系盒马反馈»] { required := [.«不同意变更»] },
    express .provider .effect .user [.«酌情调整»] { required := [.«意见获采纳»] },
    express .user .duty .provider [.«生效日起停止使用平台和服务»] { required := [.«仍不同意已生效变更»] },
    express .user .effect .provider [.«变更对其不生效»] { required := [.«仍不同意已生效变更», .«自生效日起停用»] },
    express .provider .power .user [.«视作同意变更»] { required := [.«变更生效后继续使用平台或服务»] }]

-- 能力 · 用户应具备中国法上相应民事行为能力
def paragraph_1579 : Clause :=
  clause 1579 "1@1579" "a2fa798f990a5c3c" [
    express .user .duty .provider [.«具备中国法上相应民事行为能力»],
    express .provider .effect .user [.«在电商活动推定具备能力»],
    express .user .duty .provider [.«监护陪读并在注册下单支付或其他使用前征得其同意»] { excluded := [.«具相应民事行为能力»] }]

-- 用户 · 依支持方式完成注册登录时，用户对应的效果为成为盒马平台用户
def paragraph_1715 : Clause :=
  clause 1715 "2@1715" "2e5db839ebc3d3d3" [
    express .user .effect .provider [.«成为盒马平台用户»] { required := [.«依支持方式完成注册登录»] },
    express .user .effect .provider [.«成为盒马会员»]
      { required := [.«下载盒马客户端并注册登录»],
        excluded := [.«协议另有约定»] },
    express .provider .priority .user [.«依协议另约»]
      { required := [.«协议另有约定»] }
      (takesPriority := ["一般会员取得规则"])]
    (needs := ["一般会员取得规则"])

-- 门店 · 用户可经前述方式或到门店线上注册登录成为会员
def paragraph_1804 : Clause :=
  clause 1804 "3@1804" "ad53e47e65c9df6e" [
    express .user .permission .provider [.«经前述方式或到门店线上注册登录成为会员»]] (sources := [1715])

-- 分级 · 用户对应的效果为普通会员注册登录免费
def paragraph_1892 : Clause :=
  clause 1892 "4@1892" "b6f976af506cc027" [
    express .user .effect .provider [.«普通会员注册登录免费»],
    express .user .duty .provider [.«先成为会员并支付开通费与关联方签约»] { required := [.«拟开通盒马X会员»] },
    express .provider .duty .user [.«收费实施前提前公示并取得用户同意»] { required := [.«拟对会员服务额外收费»] },
    express .provider .power .user [.«在合法范围增设其他付费会员»],
    express .user .power .provider [.«选择是否成为相应付费会员»]] (needs := ["X会员协议", "盒马平台提示"])

-- 身份 · 首次经支持方式登录时，用户对应的效果为获得标识盒马用户的账户
def paragraph_2105 : Clause :=
  clause 2105 "1@2105" "88773d5c3e674620" [
    express .user .effect .provider [.«获得标识盒马用户的账户»] { required := [.«首次经支持方式登录»] },
    express .provider .priority .user [.«以授权登录自行设置的对应资料为准»] (takesPriority := ["其他账户信息"]),
    express .user .duty .provider [.«自行保管账户信息»],
    express .user .liability .provider [.«承担自身原因账户丢失等责任»]
      { required := [.«个人原因导致账户丢失等»] }]
    (needs := ["其他账户信息"])

-- 重复 · 多次重复注册或登录多个账户或为协议外目的向第三方共享账户时，平台有权质疑身份真实性及开户动机
def paragraph_2248 : Clause :=
  clause 2248 "2@2248" "500161ab51c9e93e" [
    express .provider .power .user [.«质疑身份真实性及开户动机»]
      { alternatives := [.«多次重复注册», .«登录多个账户», .«为协议外目的向第三方共享账户»] },
    express .provider .effect .user [.«拒绝或直接注销相关重复共享及被判动机不合理账户», .«终止对相关账户服务»]
      { alternatives := [.«多次重复注册», .«登录多个账户», .«为协议外目的向第三方共享账户»],
        excluded := [.«能合理解释相关操作»] }]

-- 跨渠道 · 任一盒马渠道已判定异常时，用户对应的效果为所有盒马渠道均不能登录及接受服务
def paragraph_2429 : Clause :=
  clause 2429 "3@2429" "b44b708820c22d08" [
    express .user .effect .provider [.«所有盒马渠道均不能登录及接受服务»]
      { required := [.«任一盒马渠道已判定异常»] }]
    (needs := ["本条第二款第三项"])

-- 处置 · 违反法律法规或具备以下五类情形之一时，平台有权随时免通知删除屏蔽或关单停发权益限制交易、暂停终止或限制开通X会员、警告限用关闭封禁或注销
def paragraph_2493 : Clause :=
  clause 2493 "4@2493" "ae34bb5ee3923bbe" [
    express .provider .power .user [.«随时免通知删除屏蔽或关单停发权益限制交易», .«暂停终止或限制开通X会员», .«警告限用关闭封禁或注销»]
      { alternatives := [.«违反法律法规», .«具备以下五类情形之一»] },
    express .provider .power .user [.«拒绝重新注册或登录»]
      { required := [.«已因此被盒马注销», .«重新注册或登录», .«经评估确认同一用户»] }]

-- 技术 · 技术手段注册登录或多账户漏洞或作弊取优惠或妨碍平台或用户正常使用时，平台有权依本项免通知处置
def paragraph_2709 : Clause :=
  clause 2709 "4(1)" "a54d5767c527b113" [
    express .provider .power .user [.«依本项免通知处置»]
      { alternatives := [.«技术手段注册登录», .«多账户漏洞或作弊取优惠», .«妨碍平台或用户正常使用»] }] (sources := [2493])

-- 消费 · 领优惠买特价等，非真实消费需要或非个人消费需要时，平台有权依本项免通知处置
def paragraph_2777 : Clause :=
  clause 2777 "4(2)" "9cfd75d77c6f7cc1" [
    express .provider .power .user [.«依本项免通知处置»]
      { required := [.«领优惠买特价等»],
        alternatives := [.«非真实消费需要», .«非个人消费需要»] }] (sources := [2493])

-- 发布 · 发布信息，违法禁止内容或政治迷信低俗赌博暴恐或教唆等或欺诈虚假或误导或侵知识产权商业秘密等或侮辱诽谤恐吓或涉隐私等或违反公共利益道德公序诚信时，平台有权依本项免通知处置
def paragraph_2814 : Clause :=
  clause 2814 "4(3)" "f4baea3c5173a683" [
    express .provider .power .user [.«依本项免通知处置»]
      { required := [.«发布信息»],
        alternatives := [.«违法禁止内容», .«政治迷信低俗赌博暴恐或教唆等», .«欺诈虚假或误导», .«侵知识产权商业秘密等», .«侮辱诽谤恐吓或涉隐私等», .«违反公共利益道德公序诚信»] }] (sources := [2493])

-- 信息 · 发布传送传播广告垃圾信息或编造平台商品服务等不实信息时，平台有权依本项免通知处置
def paragraph_2974 : Clause :=
  clause 2974 "4(4)" "4a89638b1e169b9a" [
    express .provider .power .user [.«依本项免通知处置»]
      { alternatives := [.«发布传送传播广告垃圾信息», .«编造平台商品服务等不实信息»] }] (sources := [2493])

-- 平台 · 技术编译破坏平台软件渠道系统等时，平台有权依本项免通知处置
def paragraph_3030 : Clause :=
  clause 3030 "4(5)" "3fe0117443c16b6a" [
    express .provider .power .user [.«依本项免通知处置»] { required := [.«技术编译破坏平台软件渠道系统等»] },
    express .provider .power .user [.«依本项免通知处置»]
      { required := [.«将盒马平台信息复制转发等用于站外»],
        excluded := [.«盒马同意»] }] (sources := [2493])

-- 支付 · 完成盒马注册登录及非现金支付授权时，平台对应的效果为账户操作默认用户本人行为
def paragraph_3116 : Clause :=
  clause 3116 "1@3116" "650d80b491457fed" [
    express .provider .effect .user [.«账户操作默认用户本人行为»] { required := [.«完成盒马注册登录及非现金支付授权»] },
    express .user .possibility .provider [.«发生债务资信等不利影响»] { required := [.«交他人使用支付关联账户»] },
    express .user .liability .provider [.«独立承担操作后果»]
      { required := [.«完成盒马注册登录及非现金支付授权», .«通过该账户操作»] }]

-- 他用 · 发现账户被他人使用时，用户应立即通知盒马
def paragraph_3296 : Clause :=
  clause 3296 "2@3296" "b3fdfeb3a3c7211d" [
    express .user .duty .provider [.«立即通知盒马»] { required := [.«发现账户被他人使用»] },
    express .user .permission .authority [.«向公安报案»] { required := [.«发现账户被他人使用»] },
    express .provider .duty .user [.«合理时间内最大限度防止扩大», .«立即同步排查责任»] { required := [.«收到他用通知»] },
    express .provider .disclaimer .user [.«账户风险与损失赔偿»] { excluded := [.«由盒马责任导致»] }]

-- 异常 · 违反相应法律法规或非真实不诚信或非真实消费目的购获或产生异常订单或按淘宝规则滥用会员权利或违反盒马用户行为规范时，平台对应的效果为判为异常账户
def paragraph_3449 : Clause :=
  clause 3449 "3@3449" "893e82fc9d4f060e" [
    express .provider .effect .user [.«判为异常账户»]
      { alternatives := [.«违反相应法律法规», .«非真实不诚信或非真实消费目的购获», .«产生异常订单», .«按淘宝规则滥用会员权利», .«违反盒马用户行为规范»] },
    express .provider .power .user [.«拒绝服务或暂停访问», .«注销异常账户», .«拒绝购买要约», .«回收已享优惠获益»]
      { required := [.«已判定异常账户»] }]
    (needs := ["淘宝相关规则", "盒马用户行为规范@AHG"])

-- 手机 · 下四项针对改号、失效、错绑和绑定查询
def paragraph_3660 : Clause :=
  clause 3660 "4@3660" "122164a869ca12e8" [] (reason := "下四项针对改号、失效、错绑和绑定查询")

-- 修改 · 需要修改绑定号码时，用户可经淘宝账号安全修改手机号
def paragraph_3673 : Clause :=
  clause 3673 "4(1)@3673" "79bcddb7f19c380d" [
    express .user .permission .provider [.«经淘宝账号安全修改手机号»]
      { required := [.«需要修改绑定号码»] }] (sources := [3660])

-- 失效 · 原号停用致无法登录时，用户可经淘宝登录问题入口请求改号
def paragraph_3738 : Clause :=
  clause 3738 "4(2)@3738" "d33fe8e72f35f84c" [
    express .user .permission .provider [.«经淘宝登录问题入口请求改号»]
      { required := [.«原号停用致无法登录»] }] (sources := [3660])

-- 错绑 · 本人号码下绑定他人账户时，用户可经淘宝登录问题入口申请解绑
def paragraph_3815 : Clause :=
  clause 3815 "4(3)@3815" "80b806aad7e2c4d4" [
    express .user .permission .provider [.«经淘宝登录问题入口申请解绑»]
      { required := [.«本人号码下绑定他人账户»] }] (sources := [3660])

-- 查询 · 需要了解绑定关系时，用户可在淘宝账号与安全查询名下其他账号
def paragraph_3875 : Clause :=
  clause 3875 "4(4)@3875" "4911817298a5314c" [
    express .user .permission .provider [.«在淘宝账号与安全查询名下其他账号»]
      { required := [.«需要了解绑定关系»] }] (sources := [3660])

-- 注销 · 将未核对与确有未清权益、注销直接清零与作放弃处理后清零分别检验，实际后果依页面
def paragraph_3948 : Clause :=
  clause 3948 "1@3948" "5aadcd27dd9b430f" [
    express .user .power .provider [.«按页面提示注销盒马服务»],
    express .user .duty .provider [.«确认无未完结订单及未消费资产等权益»] { required := [.«拟提交注销申请»] },
    express .provider .possibility .user [.«视为放弃有关权益»]
      { required := [.«提交盒马注销申请»],
        excluded := [.«已按要求确认清结»] } (reading := .uncheckedExit),
    express .provider .possibility .user [.«视为放弃有关权益»]
      { required := [.«提交盒马注销申请»],
        alternatives := [.«仍有未完结订单», .«仍有未消费资产等权益»] } (reading := .remainingInterests),
    express .provider .effect .user [.«清零未消费礼品卡余额或优惠券等»]
      { required := [.«盒马服务注销完成», .«账户内有未消费卡券或余额»] } (reading := .directClearance),
    express .provider .effect .user [.«清零未消费礼品卡余额或优惠券等»]
      { required := [.«盒马服务注销完成», .«账户内有未消费卡券或余额», .«已对该权益作放弃处理»] } (reading := .followingWaiver),
    express .provider .priority .user [.«具体注销后果依注销页为准»]
      (takesPriority := ["注销一般后果"])]
    (needs := ["注销一般后果", "注销页面提示"])

-- 重返 · 已注销后再次注册或登录，相同手机号或相同账号时，用户对应的效果为不再判为新用户且不享受新用户权益
def paragraph_4064 : Clause :=
  clause 4064 "2@4064" "b50fdb041aad6af5" [
    express .user .effect .provider [.«不再判为新用户且不享受新用户权益»]
      { required := [.«已注销后再次注册或登录»],
        alternatives := [.«相同手机号», .«相同账号»] }]

-- 交易 · 享受盒马服务时，用户应理解同意并遵守交易规则
def paragraph_4129 : Clause :=
  clause 4129 "1@4129" "b8a3e1014dea85fb" [
    express .user .duty .provider [.«理解同意并遵守交易规则»] { required := [.«享受盒马服务»] }]

-- 分工 · 平台对应的效果为委托盒风堂线上信息展示和涓花市场推广
def paragraph_4172 : Clause :=
  clause 4172 "1(1)" "6b82e6c52739be60" [
    express .provider .effect .user [.«委托盒风堂线上信息展示和涓花市场推广»],
    express .group .liability .user [.«盒风堂负责非商家线上展示真实合法», .«涓花负责非商家推广真实合法»],
    express .external .effect .user [.«商家自行提供或维护其线上信息和推广»]] (sources := [4129])

-- 审单 · 盒马关联方或商家已接单时，相关主体有权依库存真实性合理性等判断下单是否涉嫌违反约定
def paragraph_4546 : Clause :=
  clause 4546 "1(2)" "0535513efcece494" [
    express .group .power .user [.«依库存真实性合理性等判断下单是否涉嫌违反约定»] { required := [.«盒马关联方或商家已接单»] },
    express .group .power .user [.«拒绝发货或提供服务并退款»] { required := [.«下单涉及不实不诚滥权或非个人消费等»] },
    express .group .power .user [.«冻结账户或移交公安等»] { required := [.«涉及违法犯罪»] }] (sources := [4129])

-- 缺货 · 相关主体可能基于库存或其他用户权益限量
def paragraph_4724 : Clause :=
  clause 4724 "1(3)" "6a1731d03aefcbef" [
    express .group .possibility .user [.«基于库存或其他用户权益限量»],
    express .group .effect .user [.«无法提供该部分商品服务»] { alternatives := [.«发生缺货», .«超过限购数量»] },
    express .group .duty .user [.«配送前通知再取消相应部分订单»]
      { required := [.«已下单»],
        alternatives := [.«发生缺货», .«超过限购数量»] },
    express .user .power .provider [.«自行取消订单»]
      { required := [.«已下单»],
        alternatives := [.«发生缺货», .«超过限购数量»] }] (sources := [4129])

-- 用途 · 相关主体对应的效果为仅服务个人生活消费用户
def paragraph_4874 : Clause :=
  clause 4874 "1(4)" "7c83787070942e45" [
    express .group .effect .provider [.«仅服务个人生活消费用户»],
    express .user .effect .provider [.«订单视为无效»] { required := [.«利用盒马服务获取经济利益»] },
    express .provider .power .user [.«依法撤销订单不问已否履行»]
      { required := [.«利用盒马服务获取经济利益»] }] (sources := [4129])

-- 配送 · 用户应理解同意遵守配送自提规则
def paragraph_5073 : Clause :=
  clause 5073 "2@5073" "814bcfbe7458a679" [
    express .user .duty .provider [.«理解同意遵守配送自提规则»]]

-- 地址 · 用户应准确填写真实收货人地址联系方式
def paragraph_5117 : Clause :=
  clause 5117 "2(1)" "a28b03a61e54a176" [
    express .user .duty .provider [.«准确填写真实收货人地址联系方式»],
    express .provider .disclaimer .user [.«迟延或未送达赔偿补偿»] { required := [.«非盒马责任如地址错误或无人接收导致迟延未送达»] },
    express .user .possibility .provider [.«需承担额外配送费»]
      { required := [.«更改时间或地址再配送»] }] (sources := [5073])

-- 估时 · 已生成订单时，用户可查看预计配送自提时间
def paragraph_5268 : Clause :=
  clause 5268 "2(2)" "de6ec1f869e4ef04" [
    express .user .permission .provider [.«查看预计配送自提时间»] { required := [.«已生成订单»] },
    express .provider .effect .user [.«系统依库存拣货地点物流等估算不承诺准确»],
    express .user .possibility .provider [.«受库存单量外部因素影响提前或推迟»]] (sources := [5073])

-- 运费 · 平台适用顺序为按提交订单时显示运费为准
def paragraph_5442 : Clause :=
  clause 5442 "2(3)" "724e39acb44c613f" [
    express .provider .priority .user [.«按提交订单时显示运费为准»]
      (takesPriority := ["一般配送费说明"])] (sources := [5073])
    (needs := ["一般配送费说明"])

-- 联系 · 平台对应的效果为经推送短信电话等提供订单物流营销优惠信息
def paragraph_5497 : Clause :=
  clause 5497 "3@5497" "78c8173a22e46aac" [
    express .provider .effect .user [.«经推送短信电话等提供订单物流营销优惠信息»],
    express .user .power .provider [.«退阅或设置拒收»] { required := [.«不想接收上述信息»] }]

-- 隐私 · 使用服务时，平台应依平台公布的隐私政策收集使用个人信息
def paragraph_5621 : Clause :=
  clause 5621 "@5621" "8f0c5b2b49c12e84" [
    express .provider .duty .user [.«依平台公布的隐私政策收集使用个人信息»] { required := [.«使用服务»] },
    express .user .advice .provider [.«完整阅读隐私政策»],
    express .user .duty .provider [.«立即停止使用平台及服务»]
      { alternatives := [.«不同意隐私政策内容», .«不同意授权收集或使用»] }]
    (needs := ["盒马隐私政策"])

-- 权属 · 上传提交存储或发布内容时，用户应保证原创或有合法授权、保证不侵犯他人知识产权等权益
def paragraph_5810 : Clause :=
  clause 5810 "1@5810" "ffec7dc29107a211" [
    express .user .duty .provider [.«保证原创或有合法授权», .«保证不侵犯他人知识产权等权益»]
      { required := [.«上传提交存储或发布内容»] },
    express .user .effect .provider [.«用户或原著作权人保有知识产权»] { required := [.«上传提交存储或发布内容»] }]

-- 许可 · 盒马或其关联公司且提供发布或服务中形成且非个人信息且法定保护期内时，相关主体可免费非独占不限地域使用非个人信息、存储复制修订编辑发布展示翻译分发、制作衍生并纳入其他作品、再许可第三方、以自身名义对侵权取证诉讼
def paragraph_5964 : Clause :=
  clause 5964 "2@5964" "f37f7fbf5b72da98" [
    express .group .permission .user [.«免费非独占不限地域使用非个人信息», .«存储复制修订编辑发布展示翻译分发», .«制作衍生并纳入其他作品», .«再许可第三方», .«以自身名义对侵权取证诉讼»]
      { required := [.«盒马或其关联公司», .«提供发布或服务中形成», .«非个人信息», .«法定保护期内»] }]

-- 保障 · 平台尽力尽最大努力依法保障技术及信息安全有效准确可靠
def paragraph_6179 : Clause :=
  clause 6179 "1@6179" "96e1744b43865863" [
    express .provider .effort .user [.«尽最大努力依法保障技术及信息安全有效准确可靠»]]

-- 外力 · 不可抗力因素造成履约障碍瑕疵延后或变更时，平台声明免于承担履约障碍等致直接间接损失
def paragraph_6298 : Clause :=
  clause 6298 "1(1)@6298" "2404eb41a1a4f1aa" [
    express .provider .disclaimer .user [.«履约障碍等致直接间接损失»]
      { required := [.«不可抗力因素造成履约障碍瑕疵延后或变更»] }] (sources := [6179])

-- 公服 · 电信调整或网络故障等公共服务因素造成履约障碍等时，平台声明免于承担履约障碍等致直接间接损失
def paragraph_6341 : Clause :=
  clause 6341 "1(2)@6341" "18628fa6376b02ae" [
    express .provider .disclaimer .user [.«履约障碍等致直接间接损失»]
      { required := [.«电信调整或网络故障等公共服务因素造成履约障碍等»] }] (sources := [6179])

-- 设备 · 用户设备软件系统硬件线路故障致履约障碍等或非协议方式使用致履约障碍等时，平台声明免于承担履约障碍等致直接间接损失
def paragraph_6372 : Clause :=
  clause 6372 "1(3)@6372" "b8eda744924b48d4" [
    express .provider .disclaimer .user [.«履约障碍等致直接间接损失»]
      { alternatives := [.«用户设备软件系统硬件线路故障致履约障碍等», .«非协议方式使用致履约障碍等»] }] (sources := [6179])

-- 维护 · 已善意管理且紧急设备系统故障维护或网络信息数据安全等致履约障碍时，平台声明免于承担履约障碍等致直接间接损失
def paragraph_6427 : Clause :=
  clause 6427 "1(4)@6427" "b5b7eed02ecbc39d" [
    express .provider .disclaimer .user [.«履约障碍等致直接间接损失»]
      { required := [.«已善意管理», .«紧急设备系统故障维护或网络信息数据安全等致履约障碍»] }] (sources := [6179])

-- 依赖 · 小程序等依赖第三方故障致履约障碍等时，平台声明免于承担履约障碍等致直接间接损失
def paragraph_6469 : Clause :=
  clause 6469 "1(5)" "038e6c6a91a667a8" [
    express .provider .disclaimer .user [.«履约障碍等致直接间接损失»]
      { required := [.«小程序等依赖第三方故障致履约障碍等»] }] (sources := [6179])

-- 地区 · 列明系统终端且中国大陆地区时，用户可在列明终端于中国大陆使用
def paragraph_6520 : Clause :=
  clause 6520 "1@6520" "daad44c20eb46a05" [
    express .user .permission .provider [.«在列明终端于中国大陆使用»] { required := [.«列明系统终端», .«中国大陆地区»] },
    express .user .ban .provider [.«超出所列终端或大陆地域使用»],
    express .user .possibility .provider [.«软硬件功能受损»] { required := [.«安装在非对应终端»] }]

-- 自用 · 用户应仅限非商业个人合理自用
def paragraph_6614 : Clause :=
  clause 6614 "2@6614" "e39fa6021c5d2294" [
    express .user .duty .provider [.«仅限非商业个人合理自用»],
    express .user .ban .provider [.«为商业运营安装使用或运行»]]

-- 自动化 · 第三方智能体或自动化程序，排除盒马事先明确书面许可时，第三方不得访问调用或操作产品服务含登录交易售后经营
def paragraph_6664 : Clause :=
  clause 6664 "3@6664" "5f4ad10dddca057d" [
    express .external .ban .provider [.«访问调用或操作产品服务含登录交易售后经营»]
      { required := [.«第三方智能体或自动化程序»],
        excluded := [.«盒马事先明确书面许可»] },
    express .external .ban .provider [.«访问调用或操作产品服务含登录交易售后经营»]
      { required := [.«第三方智能体或自动化程序»],
        excluded := [.«完成必要安全合规评估»] },
    express .external .ban .provider [.«隐匿或伪装身份授权», .«规避校验及安全措施»] { required := [.«第三方智能体或自动化程序»] },
    express .external .duty .provider [.«如实配合安全校验»] { required := [.«第三方智能体或自动化程序», .«触发校验»] },
    express .provider .power .user [.«依法依约技术限制及风险处置», .«依法追责主张赔偿»]
      { required := [.«违反自动化要求»] }]
    (needs := ["平台协议及规则"])

-- 更新 · 平台对应的效果为不定期更新修改服务界面增删功能
def paragraph_7027 : Clause :=
  clause 7027 "4@7027" "cccf6a188dff6602" [
    express .provider .effect .user [.«不定期更新修改服务界面增删功能»],
    express .user .permission .provider [.«根据变更后实际取得相应授权并适用本协议»]]

-- 规范 · 用户应规范使用平台
def paragraph_7162 : Clause :=
  clause 7162 "1@7162" "1001eb327f81186d" [
    express .user .duty .provider [.«规范使用平台»]]

-- 安全 · 用户不得从事网络危害欺诈盗用等犯罪、传播存储发表侵知识产权商业秘密等内容、违法违规扰乱公序损害公益
def paragraph_7190 : Clause :=
  clause 7190 "1(1)@7190" "3c888b055357500a" [
    express .user .ban .provider [.«从事网络危害欺诈盗用等犯罪», .«传播存储发表侵知识产权商业秘密等内容», .«违法违规扰乱公序损害公益»]] (sources := [7162])

-- 平台 · 用户不得擅自出租出借再许可复制修改链接转载汇编发表出版或镜像、擅自借平台开发衍生兼容互联推广或劫持等
def paragraph_7284 : Clause :=
  clause 7284 "1(2)@7284" "1b4ab058310ce3f8" [
    express .user .ban .provider [.«擅自出租出借再许可复制修改链接转载汇编发表出版或镜像», .«擅自借平台开发衍生兼容互联推广或劫持等»]] (sources := [7162])

-- 外接 · 用户不得用非开发授权认可第三方兼容工具登录使用、使用未经开发授权认证插件外挂
def paragraph_7386 : Clause :=
  clause 7386 "1(3)@7386" "2489f3a5b387f658" [
    express .user .ban .provider [.«用非开发授权认可第三方兼容工具登录使用», .«使用未经开发授权认证插件外挂»]] (sources := [7162])

-- 标记 · 用户不得删除版权信息、修改删除规避知识产权保护措施
def paragraph_7464 : Clause :=
  clause 7464 "1(4)@7464" "105079fca14d422f" [
    express .user .ban .provider [.«删除版权信息», .«修改删除规避知识产权保护措施»]] (sources := [7162])

-- 数据 · 用户不得截取获取复制修改平台终端交互数据或作衍生、含借第三方工具非授权接入等
def paragraph_7522 : Clause :=
  clause 7522 "1(5)@7522" "1d688d89cdc30d68" [
    express .user .ban .provider [.«截取获取复制修改平台终端交互数据或作衍生», .«含借第三方工具非授权接入等»]] (sources := [7162])

-- 功能 · 用户不得改造指令数据改变复制功能效果、传播运营具此用途软件
def paragraph_7636 : Clause :=
  clause 7636 "1(6)" "88f07904f18ac660" [
    express .user .ban .provider [.«改造指令数据改变复制功能效果», .«传播运营具此用途软件»]] (sources := [7162])

-- 其他 · 用户不得以非法方式目的或不符约定的方式使用
def paragraph_7718 : Clause :=
  clause 7718 "1(7)" "6372563632136298" [
    express .user .ban .provider [.«以非法方式目的或不符约定的方式使用»]] (sources := [7162])

-- 涉嫌 · 涉嫌违反使用规范时，平台可能采取一至多项措施
def paragraph_7763 : Clause :=
  clause 7763 "2@7763" "bc3d522d2fc99182" [
    express .provider .possibility .user [.«采取一至多项措施»] { required := [.«涉嫌违反使用规范»] }]

-- 停止 · 涉嫌违反使用规范时，平台可能中止或终止平台与服务
def paragraph_7805 : Clause :=
  clause 7805 "2(1)@7805" "701adabf2c410b6a" [
    express .provider .possibility .user [.«中止或终止平台与服务»]
      { required := [.«涉嫌违反使用规范»] }] (sources := [7763])

-- 内容 · 涉嫌违反使用规范时，平台可能删除涉嫌违法违规侵权违约信息
def paragraph_7828 : Clause :=
  clause 7828 "2(2)@7828" "461f6c94873462ab" [
    express .provider .possibility .user [.«删除涉嫌违法违规侵权违约信息»]
      { required := [.«涉嫌违反使用规范»] }] (sources := [7763])

-- 其他 · 涉嫌违反使用规范时，平台可能采取协议规则允许的其他限制
def paragraph_7889 : Clause :=
  clause 7889 "2(3)@7889" "7687ec964eb20e6f" [
    express .provider .possibility .user [.«采取协议规则允许的其他限制»]
      { required := [.«涉嫌违反使用规范»] }] (sources := [7763])
    (needs := ["相关规则"])

-- 第三方 · 平台可能提供合法授权的第三方功能服务
def paragraph_7917 : Clause :=
  clause 7917 "3@7917" "62c9cb2b9c5304c3" [
    express .provider .possibility .user [.«提供合法授权的第三方功能服务»],
    express .user .effect .provider [.«接受内含第三方服务»] { required := [.«阅读同意协议»] },
    express .user .duty .provider [.«立即停止注册及使用平台和服务»] { required := [.«拒绝第三方服务»] }]

-- 支持 · 原文明确写有义务，另列第三方实际提供与争议协助
def paragraph_8087 : Clause :=
  clause 8087 "3(1)" "0dffbb2e29cf2b28" [
    express .external .effect .user [.«第三方为实际服务提供者»],
    express .user .effect .external [.«用户与第三方订立服务规则»],
    express .provider .duty .user [.«提供第三方服务的使用授权保证及支持»],
    express .user .permission .external [.«向第三方咨询或协商解决»]
      { alternatives := [.«有使用疑问或需求», .«因使用发生争议»] },
    express .provider .duty .user [.«提供必要协助»]
      { required := [.«因使用发生争议»] }] (sources := [7917])
    (needs := ["第三方服务规则"])

-- 调整 · 平台可能增减内含第三方服务
def paragraph_8266 : Clause :=
  clause 8266 "3(2)" "459dc821b699763a" [
    express .provider .possibility .user [.«增减内含第三方服务»],
    express .parties .effect .provider [.«新增服务同样适用本条»]
      { required := [.«新增第三方服务», .«用户事先授权»] }] (sources := [7917])

-- 权利 · 相关主体对应的效果为盒马或关联公司享渠道使用授权商业秘密及相关知识产权文档
def paragraph_8356 : Clause :=
  clause 8356 "1@8356" "1682fa92fcfe8265" [
    express .group .effect .provider [.«盒马或关联公司享渠道使用授权商业秘密及相关知识产权文档»]]

-- 标识 · 相关主体对应的效果为盒马或关联公司拥有平台标识技术等知识产权
def paragraph_8420 : Clause :=
  clause 8420 "2@8420" "e96540ea96842d06" [
    express .group .effect .provider [.«盒马或关联公司拥有平台标识技术等知识产权»],
    express .user .ban .provider [.«复制模仿变形使用发布标识», .«修改删除产品标识及身份信息», .«自行实施利用转让或商业推广相关知识产权»]]

-- 违约 · 用户应按授权规范使用尊重知识产权履行义务
def paragraph_8576 : Clause :=
  clause 8576 "1@8576" "22d6a2e1ccdf88be" [
    express .user .duty .provider [.«按授权规范使用尊重知识产权履行义务»],
    express .provider .power .user [.«视实际违约中止终止或解除协议»] { required := [.«违反本协议»] }]

-- 依赖 · 因违反关联方规定被其停终服务时，用户可能不能正常使用其他任一渠道及服务
def paragraph_8682 : Clause :=
  clause 8682 "2@8682" "8ebf6f547a7b3782" [
    express .user .possibility .provider [.«不能正常使用其他任一渠道及服务»] { required := [.«因违反关联方规定被其停终服务»] },
    express .provider .power .user [.«视实际违约中止终止或解除协议»]
      { required := [.«因违反关联方规定被其停终服务»] }]
    (needs := ["盒马关联公司条款协议规则及通告"])

-- 承诺 · 对盒马或关联公司承诺且相关公司确认违反承诺且相关公司通知盒马依约处理时，平台有权依承诺或本协议限制含中止终止盒马服务
def paragraph_8820 : Clause :=
  clause 8820 "3@8820" "4997fef979738637" [
    express .provider .power .user [.«依承诺或本协议限制含中止终止盒马服务»]
      { required := [.«对盒马或关联公司承诺», .«相关公司确认违反承诺», .«相关公司通知盒马依约处理»] }]
    (needs := ["与相关公司约定"])

-- 存续 · 协议终止时，双方对应的效果为终止不影响终止前已产生的权利义务
def paragraph_8947 : Clause :=
  clause 8947 "4@8947" "8342de7c68b04a3a" [
    express .parties .effect .provider [.«终止不影响终止前已产生的权利义务»] { required := [.«协议终止»] },
    express .user .liability .provider [.«赔偿含合理律师和调查取证费用等损失开支»] { required := [.«自身原因致盒马被索赔处罚等»] },
    express .provider .power .user [.«要求公开媒体声明消除影响»] { required := [.«个人行为损害商誉»] }]

-- 法律 · 双方对应的效果为协议效力解释变更执行争议适用中国法律
def paragraph_9104 : Clause :=
  clause 9104 "1@9104" "e5e4574bbbeb14b5" [
    express .parties .effect .provider [.«协议效力解释变更执行争议适用中国法律»],
    express .parties .duty .provider [.«参照商业或行业惯例»] { required := [.«无相关法律规定»] }]

-- 当事人 · 双方对应的效果为本协议纠纷当事人为用户与盒马
def paragraph_9166 : Clause :=
  clause 9166 "2@9166" "c524d87270133828" [
    express .parties .effect .provider [.«本协议纠纷当事人为用户与盒马»],
    express .group .effect .user [.«具体销售子分公司关联方被许可人或商家作为当事人沟通解决»] { required := [.«具体订单买卖合同争议»] }]

-- 诉讼 · 本协议争议时，双方可友好协商解决
def paragraph_9269 : Clause :=
  clause 9269 "3@9269" "4930580a80510a7d" [
    express .parties .permission .provider [.«友好协商解决»] { required := [.«本协议争议»] },
    express .parties .permission .authority [.«到被告所在地有管辖权法院起诉»] { required := [.«本协议争议», .«协商不成»] }]

-- 分割 · 个别条款无效或不可执行时，双方对应的效果为个别条款可分不影响其余效力及执行
def paragraph_9334 : Clause :=
  clause 9334 "4@9334" "336844d41478565f" [
    express .parties .effect .provider [.«个别条款可分不影响其余效力及执行»] { required := [.«个别条款无效或不可执行»] }]

-- 送达 · 平台应通过公告短信站内信系统消息或寄件到提供地址等发送通知
def paragraph_9391 : Clause :=
  clause 9391 "@9391" "ec2b6b686c95d500" [
    express .provider .duty .user [.«通过公告短信站内信系统消息或寄件到提供地址等发送通知»],
    express .user .duty .provider [.«及时关注通知»],
    express .provider .effect .user [.«视为平台通知送达»] { required := [.«依约电子书面通知», .«发送成功»] },
    express .provider .effect .user [.«视为平台通知送达»] { required := [.«按提供地址交邮», .«交邮后满五个自然日»] }]

-- 文书 · 本协议引起纠纷时，有权机关可通过短信等现代通讯方式送达法律文书
def paragraph_9580 : Clause :=
  clause 9580 "@9580" "a2338449eb02c181" [
    express .authority .permission .user [.«通过短信等现代通讯方式送达法律文书»] { required := [.«本协议引起纠纷»] },
    express .user .effect .provider [.«指定登录盒马或淘宝绑定手机号码为文书接收号码»] { required := [.«本协议引起纠纷»] }]

-- 阶段 · 用户对应的效果为上述方式适用于各司法阶段含审级执行督促程序
def paragraph_9666 : Clause :=
  clause 9666 "@9666" "e6a68010d613469e" [
    express .user .effect .provider [.«上述方式适用于各司法阶段含审级执行督促程序»]] (sources := [9580])

-- 联系 · 用户应保证联系方式准确有效
def paragraph_9711 : Clause :=
  clause 9711 "@9711" "ba03700893b1aa5e" [
    express .user .duty .provider [.«保证联系方式准确有效»],
    express .user .liability .provider [.«承担无法或未及时送达的相应法律后果»]
      { required := [.«联系不确切或未及时更新致文书无法或迟延送达»] }]

-- 主体 · 平台可能因业务调整变更增加许可服务主体
def paragraph_9791 : Clause :=
  clause 9791 "@9791" "9fcc7e04aab90ad4" [
    express .provider .possibility .user [.«因业务调整变更增加许可服务主体»],
    express .group .effect .provider [.«新主体与用户共同履行并提供服务»] { required := [.«主体变更或增加»] },
    express .provider .effect .user [.«不另行通知»] { required := [.«主体变更或增加», .«变更不常见», .«不影响用户协议权益»] }]

-- 标题 · 双方对应的效果为标题只便利阅读不作解释依据
def paragraph_9894 : Clause :=
  clause 9894 "@9894" "cc0ad59734164b72" [
    express .parties .effect .provider [.«标题只便利阅读不作解释依据»]]

def agreement : Agreement where
  version := "alibaba-hema-membership-cn-ccf936b1caaec091"
  operator := "上海盒礼网络技术服务有限公司"
  clauses := [
    paragraph_39, paragraph_57, paragraph_256, paragraph_588,
    paragraph_645, paragraph_681, paragraph_754, paragraph_846,
    paragraph_923, paragraph_1079, paragraph_1155, paragraph_1211,
    paragraph_1412, paragraph_1579, paragraph_1715, paragraph_1804,
    paragraph_1892, paragraph_2105, paragraph_2248, paragraph_2429,
    paragraph_2493, paragraph_2709, paragraph_2777, paragraph_2814,
    paragraph_2974, paragraph_3030, paragraph_3116, paragraph_3296,
    paragraph_3449, paragraph_3660, paragraph_3673, paragraph_3738,
    paragraph_3815, paragraph_3875, paragraph_3948, paragraph_4064,
    paragraph_4129, paragraph_4172, paragraph_4546, paragraph_4724,
    paragraph_4874, paragraph_5073, paragraph_5117, paragraph_5268,
    paragraph_5442, paragraph_5497, paragraph_5621, paragraph_5810,
    paragraph_5964, paragraph_6179, paragraph_6298, paragraph_6341,
    paragraph_6372, paragraph_6427, paragraph_6469, paragraph_6520,
    paragraph_6614, paragraph_6664, paragraph_7027, paragraph_7162,
    paragraph_7190, paragraph_7284, paragraph_7386, paragraph_7464,
    paragraph_7522, paragraph_7636, paragraph_7718, paragraph_7763,
    paragraph_7805, paragraph_7828, paragraph_7889, paragraph_7917,
    paragraph_8087, paragraph_8266, paragraph_8356, paragraph_8420,
    paragraph_8576, paragraph_8682, paragraph_8820, paragraph_8947,
    paragraph_9104, paragraph_9166, paragraph_9269, paragraph_9334,
    paragraph_9391, paragraph_9580, paragraph_9666, paragraph_9711,
    paragraph_9791, paragraph_9894]

end Lean4Terms.Corporations.Alibaba.Hema.CN.Membership.Effective20261020Hccf936b1
