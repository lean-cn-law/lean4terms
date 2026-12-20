import Lean4Terms.Domains.Terms.Agreement

namespace Lean4Terms.Corporations.Alibaba.Hema.CN.XBenefits.Observed20261219He84c13ab

open Lean4Terms.Agreements

-- 依据 · 双方对应的效果为本细则与X会员协议不可分且同等效力
def paragraph_35 : Clause :=
  clause 35 "@35" "836bdb5caa941814" [
    express .parties .effect .provider [.«本细则与X会员协议不可分且同等效力»],
    express .provider .priority .user [.«定义从X会员协议»]
      { excluded := [.«细则另有约定»] }
      (takesPriority := ["其他名称释义"])]
    (needs := ["其他名称释义", "盒马X会员服务协议"])

-- 地域 · 用户对应的效果为试行区域按本版列明地区及新增公告确定
def paragraph_132 : Clause :=
  clause 132 "1.1" "146534db913f5289" [
    express .user .effect .provider [.«试行区域按本版列明地区及新增公告确定»],
    express .provider .duty .user [.«公告通知»] { required := [.«新增试行区域»] }] (needs := ["新增试行区域公告"])

-- 门店 · 门店含鲜生迷你小站及后续同类门店时，平台可能在配送范围提供最快三十分钟配送
def paragraph_268 : Clause :=
  clause 268 "1.2" "bea49c43375e2f8e" [
    express .provider .possibility .user [.«在配送范围提供最快三十分钟配送»] { required := [.«门店含鲜生迷你小站及后续同类门店»] }]

-- 云超 · 盒马及关联方仓库直配次日送达的线上业态
def paragraph_371 : Clause :=
  clause 371 "1.3" "1bb29d9f0f3c9f10" [] (reason := "盒马及关联方仓库直配次日送达的线上业态")

-- 会员店 · 平台对应的效果为线上线下一体化付费会员店含所列首店
def paragraph_426 : Clause :=
  clause 426 "1.4" "e762adca1abf581a" [
    express .provider .effect .user [.«线上线下一体化付费会员店含所列首店»],
    express .provider .duty .user [.«另行通知»] { required := [.«新增X会员店»] }]

-- 商场 · 指金桥国际、深圳盒马里及后续同类商场
def paragraph_561 : Clause :=
  clause 561 "1.5" "0349e0c649690d06" [] (reason := "指金桥国际、深圳盒马里及后续同类商场")

-- 商品 · 商场内第三方入驻商家商品
def paragraph_594 : Clause :=
  clause 594 "1.6" "504269608c9adee0" [] (reason := "商场内第三方入驻商家商品")

-- 商家 · 以自身名义在应用提供商品或服务的公司或其他组织
def paragraph_624 : Clause :=
  clause 624 "1.7" "2e88c776619ba261" [] (reason := "以自身名义在应用提供商品或服务的公司或其他组织")

-- 实付 · 用户对应的效果为实付金额不计已享优惠
def paragraph_720 : Clause :=
  clause 720 "1.8" "aa770bbfc92b09a6" [
    express .user .effect .provider [.«实付金额不计已享优惠»]]

-- 免运费 · X会员在应用购盒马门店商品且当月已用不足三十一次，排除春节公告期或线上购买X会员店商品或单独购买商场商品时，用户可享无门槛免运费
def paragraph_821 : Clause :=
  clause 821 "@821" "4d64eb80bc64f43c" [
    express .user .permission .provider [.«享无门槛免运费»]
      { required := [.«X会员在应用购盒马门店商品», .«当月已用不足三十一次»],
        excluded := [.«春节公告期», .«线上购买X会员店商品», .«单独购买商场商品»] }]

-- 次数 · 具备免运费权益且实付未满当地标准时，平台对应的效果为低于当地免邮门槛默认按单扣一次权益
def paragraph_867 : Clause :=
  clause 867 "2.1.2.i" "4ab1b231de938391" [
    express .provider .effect .user [.«低于当地免邮门槛默认按单扣一次权益»]
      { required := [.«具备免运费权益», .«实付未满当地标准»] },
    express .user .possibility .provider [.«线上需另付运费»] { required := [.«当月已用完三十一次»] },
    express .provider .priority .user [.«以商品订单页定运费»]
      (takesPriority := ["通常运费说明"])]
    (needs := ["通常运费说明"])

-- 排除 · 线上购买X会员店商品或单独购买商场商品或春节公告期时，用户对应的效果为免运费不可用
def paragraph_993 : Clause :=
  clause 993 "2.1.2.ii" "b526e0d87ca9b06e" [
    express .user .effect .provider [.«免运费不可用»]
      { alternatives := [.«线上购买X会员店商品», .«单独购买商场商品», .«春节公告期»] }]
    (needs := ["春节日期公告"])

-- 折扣 · 选定会员日且标示八八折且盒马应用或门店且折扣资格符合时，用户可单品优惠后再享八八折
def paragraph_1083 : Clause :=
  clause 1083 "@1083" "1d39a2e84626bb97" [
    express .user .permission .provider [.«单品优惠后再享八八折»]
      { required := [.«选定会员日», .«标示八八折», .«盒马应用或门店», .«折扣资格符合»] }]

-- 日期 · 用户应开通时选择周二或周三为会员日
def paragraph_1170 : Clause :=
  clause 1170 "2.2.2.i" "9edf8a2808ab22bb" [
    express .user .duty .provider [.«开通时选择周二或周三为会员日»],
    express .user .permission .provider [.«在有效期最多改一次会员日»] { excluded := [.«周二或周三», .«已修改过会员日»] },
    express .provider .effect .user [.«当天不支持更改»] { required := [.«周二或周三»] }]

-- 商品 · 平台有权调整八八折商品范围
def paragraph_1234 : Clause :=
  clause 1234 "2.2.2.ii" "606f0169292f6379" [
    express .provider .power .user [.«调整八八折商品范围»],
    express .user .effect .provider [.«不参加八八折»]
      { alternatives := [.«烟药礼品卡贵品酒或虚拟商品», .«专享价或特价», .«未标八八折»] }]

-- 渠道 · 非盒马应用的其他线上渠道时，用户对应的效果为不参加八八折
def paragraph_1367 : Clause :=
  clause 1367 "2.2.2.iii" "e4772cf4e53250b9" [
    express .user .effect .provider [.«不参加八八折»] { required := [.«非盒马应用的其他线上渠道»] }]

-- 当天 · 选定会员日时，用户对应的效果为所有商品不参与积分
def paragraph_1418 : Clause :=
  clause 1418 "2.2.2.iv" "70c715424999e337" [
    express .user .effect .provider [.«所有商品不参与积分»] { required := [.«选定会员日»] }]

-- 上限 · 用户对应的效果为同一会员日优惠累计最多一千元
def paragraph_1445 : Clause :=
  clause 1445 "2.2.2.v" "4b3f734b89e73be6" [
    express .user .effect .provider [.«同一会员日优惠累计最多一千元»]]

-- 积分 · 积分渠道且所购标明返积分且合格计分实付时，用户可每一元合格实付积二分
def paragraph_1508 : Clause :=
  clause 1508 "@1508" "aa763d0a8c2de192" [
    express .user .permission .provider [.«每一元合格实付积二分»]
      { required := [.«积分渠道», .«所购标明返积分», .«合格计分实付»] },
    express .user .permission .provider [.«按细则抵现»]]

-- 商品 · 烟药礼品卡贵品酒或虚拟商品或服务类商品或八八折商品或未标返积分或未明示纳入的会员店跨境店商场等场景时，用户对应的效果为不参加积分
def paragraph_1613 : Clause :=
  clause 1613 "i" "c8b5cb1d0f2ac280" [
    express .user .effect .provider [.«不参加积分»]
      { alternatives := [.«烟药礼品卡贵品酒或虚拟商品», .«服务类商品», .«八八折商品», .«未标返积分», .«未明示纳入的会员店跨境店商场等场景»] },
    express .user .effect .provider [.«积分渠道包括盒马应用门店及指定支付宝淘宝小程序»]] (sources := [1508])

-- 支付 · 购买积分商品且单用或混用非支付宝付款时，用户对应的效果为仅支付宝支付部分参与积分
def paragraph_1775 : Clause :=
  clause 1775 "ii" "5966a5b4b87faacc" [
    express .user .effect .provider [.«仅支付宝支付部分参与积分»] { required := [.«购买积分商品», .«单用或混用非支付宝付款»] }]

-- 到账 · 符合计分条件订单且已确认收货时，平台对应的效果为确认收货自动到账
def paragraph_1864 : Clause :=
  clause 1864 "iii" "fb4d3d715ecd13ac" [
    express .provider .effect .user [.«确认收货自动到账»] { required := [.«符合计分条件订单», .«已确认收货»] },
    express .user .effect .provider [.«至到账次年同季度末有效», .«自然月最多获十万分»]]

-- 冲回 · 积分商品退货或退款时，平台对应的效果为扣还相应所得积分
def paragraph_1981 : Clause :=
  clause 1981 "iv" "b4470d1d040555a2" [
    express .provider .effect .user [.«扣还相应所得积分»] { required := [.«积分商品退货或退款»] },
    express .provider .effect .user [.«按差额记负且新分优先抵负»] { required := [.«积分商品退货或退款», .«所余积分不足扣还»] }]

-- 滥用 · 恶意退货退款或异常套现积分时，用户对应的效果为视为不当使用会员服务
def paragraph_2064 : Clause :=
  clause 2064 "v" "bac23a312735adb9" [
    express .user .effect .provider [.«视为不当使用会员服务»] { alternatives := [.«恶意退货退款», .«异常套现积分»] },
    express .provider .power .user [.«单方终止服务»] { alternatives := [.«恶意退货退款», .«异常套现积分»] },
    express .provider .effect .user [.«不退已付X会费»] { alternatives := [.«恶意退货退款», .«异常套现积分»] },
    express .provider .power .user [.«追偿»] { required := [.«会员不当使用致盒马损失»] }]

-- 档位 · 盒马应用或门店且可用积分商品且可用积分不少于五百且商品额高于五元时，用户可五百分抵五元
def paragraph_2176 : Clause :=
  clause 2176 "vi" "eb56419ac814a4e2" [
    express .user .permission .provider [.«五百分抵五元»]
      { required := [.«盒马应用或门店», .«可用积分商品», .«可用积分不少于五百», .«商品额高于五元»] },
    express .user .permission .provider [.«一千分抵十元»]
      { required := [.«盒马应用或门店», .«可用积分商品», .«可用积分不少于一千», .«商品额高于十元»] },
    express .user .duty .provider [.«确保商品实付大于本次所选抵扣额»] { required := [.«使用积分抵现»] }]

-- 结算 · 用户对应的效果为每单一次最多抵十元
def paragraph_2382 : Clause :=
  clause 2382 "vii" "a81ad54eed8a5966" [
    express .user .effect .provider [.«每单一次最多抵十元»],
    express .provider .effect .user [.«默认按最大优惠抵扣»]
      { required := [.«门店结算»],
        excluded := [.«设置默认不抵扣»] },
    express .user .permission .provider [.«在应用设置默认不抵扣»]]

-- 适用 · 用户对应的效果为可用积分商品包括门店云超大部实物
def paragraph_2458 : Clause :=
  clause 2458 "viii" "4ff6288fc49e24c6" [
    express .user .effect .provider [.«可用积分商品包括门店云超大部实物»],
    express .user .effect .provider [.«不可使用积分»] { alternatives := [.«烟药礼品卡贵品酒或虚拟商品», .«服务类商品»] },
    express .provider .priority .user [.«以订单页面定商品范围»]
      (takesPriority := ["一般商品说明"])]
    (needs := ["一般商品说明"])

-- 限额 · 用户对应的效果为每自然月最多用五万分折五百元
def paragraph_2553 : Clause :=
  clause 2553 "ix" "f931bff67e584b37" [
    express .user .effect .provider [.«每自然月最多用五万分折五百元»]]

-- 排除 · 原文项号再次为vi
def paragraph_2596 : Clause :=
  clause 2596 "vi@2596" "bb9396dcff5e3e0f" [
    express .user .effect .provider [.«不可使用积分»]
      { alternatives := [.«会员店跨境或商场商品», .«其他超范围商品», .«非盒马应用的其他线上渠道»] }]

-- 返还 · 用积分订单退货退款时，平台应按退款比例返还抵扣积分
def paragraph_2701 : Clause :=
  clause 2701 "x" "0437344532553557" [
    express .provider .duty .user [.«按退款比例返还抵扣积分»] { required := [.«用积分订单退货退款»] },
    express .user .effect .provider [.«返还沿用原积分有效期»]
      { required := [.«用积分订单退货退款»],
        excluded := [.«返还时原积分过期»] },
    express .user .effect .provider [.«返还到账起七天有效»] { required := [.«用积分订单退货退款», .«返还时原积分过期»] }]

-- 专享券 · 用户可每周在会员中心领六张并在门店或应用使用
def paragraph_2818 : Clause :=
  clause 2818 "@2818" "705d011cc07745fb" [
    express .user .permission .provider [.«每周在会员中心领六张并在门店或应用使用»]]

-- 领取 · 平台对应的效果为周一零点更新
def paragraph_2881 : Clause :=
  clause 2881 "2.4.2.i" "cdffcb940d53fa7f" [
    express .provider .effect .user [.«周一零点更新»],
    express .user .duty .provider [.«主动领取后使用»],
    express .user .effect .provider [.«专享券自动失效»] { required := [.«当周未领»] }]

-- 金额 · 用户对应的效果为五元品类满减券
def paragraph_2945 : Clause :=
  clause 2945 "2.4.2.ii" "bf4ab59a1271a321" [
    express .user .effect .provider [.«五元品类满减券»],
    express .user .permission .provider [.«领取后查有效期范围»]]

-- 其他 · 用户对应的效果为其他事项适用应用优惠券规则
def paragraph_2997 : Clause :=
  clause 2997 "2.4.2.iii" "0a22912d57196ab4" [
    express .user .effect .provider [.«其他事项适用应用优惠券规则»],
    express .user .permission .provider [.«在卡券页查规则»]] (needs := ["盒马应用优惠券规则"])

-- 赠菜 · 门店实付至少九元九角且当日尚未用门店赠菜时，用户可门店免费领一件指定菜
def paragraph_3076 : Clause :=
  clause 3076 "@3076" "f22155048f0f991e" [
    express .user .permission .provider [.«门店免费领一件指定菜»]
      { required := [.«门店实付至少九元九角», .«当日尚未用门店赠菜»] },
    express .user .permission .provider [.«应用零元换一件指定菜»]
      { required := [.«应用购门店或云超实付至少九十九元», .«当日尚未用应用赠菜»] }]

-- 品种 · 平台适用顺序为以当天门店专区或线上详情页为准
def paragraph_3182 : Clause :=
  clause 3182 "2.5.2.i" "95a108c0180506e9" [
    express .provider .priority .user [.«以当天门店专区或线上详情页为准»]
      (takesPriority := ["一般赠菜品种"])]
    (needs := ["一般赠菜品种"])

-- 操作 · 线上符合换购条件时，用户可经购物车换购加入一种指定菜
def paragraph_3242 : Clause :=
  clause 3242 "2.5.2.ii" "c0e9593fee1477ac" [
    express .user .permission .provider [.«经购物车换购加入一种指定菜»] { required := [.«线上符合换购条件»] },
    express .user .duty .provider [.«在门店赠菜专区选购»] { required := [.«线下参加赠菜»] },
    express .provider .effect .user [.«结算自动扣减菜款»] { required := [.«门店符合条件且已选»] }]

-- 回补 · 用户对应的效果为指定菜价不计门槛
def paragraph_3349 : Clause :=
  clause 3349 "2.5.2.iii" "174ccf7406e9a816" [
    express .user .effect .provider [.«指定菜价不计门槛»],
    express .user .duty .provider [.«退还指定菜或返还对应价款»] { required := [.«已领指定菜», .«退货退款后剩余实付不足门槛»] }]

-- 供应 · 平台有权随季节到货等调整品种
def paragraph_3433 : Clause :=
  clause 3433 "2.5.2.iv" "7df68df5ac740d14" [
    express .provider .power .user [.«随季节到货等调整品种»],
    express .user .effect .provider [.«每日送完即止»],
    express .user .advice .provider [.«尽早领取»]]

-- 专享价 · X会员有效时，用户可以专享价购买标记商品
def paragraph_3527 : Clause :=
  clause 3527 "@3527" "35b5735d01121724" [
    express .user .permission .provider [.«以专享价购买标记商品»] { required := [.«X会员有效»] }]

-- 标记 · 平台适用顺序为以会员中心标记商品为准
def paragraph_3568 : Clause :=
  clause 3568 "2.6.2.i" "c3e2e2c44830f0fe" [
    express .provider .priority .user [.«以会员中心标记商品为准»]
      (takesPriority := ["一般专享价范围"])]
    (needs := ["一般专享价范围"])

-- 互斥 · 用户对应的效果为专享价与会员日折扣不同享
def paragraph_3616 : Clause :=
  clause 3616 "2.6.2.ii" "1ec6b287fb7922e1" [
    express .user .effect .provider [.«专享价与会员日折扣不同享»]]

-- 调整 · 平台有权随季节到货销售等调整商品范围和专享价
def paragraph_3643 : Clause :=
  clause 3643 "2.6.2.iii" "03f337c9678aeefd" [
    express .provider .power .user [.«随季节到货销售等调整商品范围和专享价»]]

-- 资格 · X会员有效时，用户可在X会员店及其应用渠道购物
def paragraph_3709 : Clause :=
  clause 3709 "@3709" "f0a8fc161a63f750" [
    express .user .permission .provider [.«在X会员店及其应用渠道购物»] { required := [.«X会员有效»] }]

-- 计值 · 会员店首次消费时，平台对应的效果为记入已享权益二百五十八元
def paragraph_3764 : Clause :=
  clause 3764 "2.7.2.i" "39ef9aec1330366d" [
    express .provider .effect .user [.«记入已享权益二百五十八元»] { required := [.«会员店首次消费»] }]

-- 互斥 · 用户对应的效果为会员店商品不得叠加其他X权益
def paragraph_3829 : Clause :=
  clause 3829 "2.7.2.ii" "3558522f876c2a71" [
    express .user .effect .provider [.«会员店商品不得叠加其他X权益»],
    express .provider .priority .user [.«线上会员店运费依自身规则及结算页»]
      (takesPriority := ["一般运费说明"])]
    (needs := ["一般运费说明"])

-- 咨询 · X会员有效时，用户对应的效果为在线及热线享专属通道
def paragraph_3950 : Clause :=
  clause 3950 "2.8.1.i" "11fafa514bd6fb8e" [
    express .user .effect .provider [.«在线及热线享专属通道»] { required := [.«X会员有效»] }]

-- 人工 · X会员有效时，用户对应的效果为人工热线优先
def paragraph_3985 : Clause :=
  clause 3985 "2.8.1.ii" "164a013314990fe9" [
    express .user .effect .provider [.«人工热线优先»] { required := [.«X会员有效»] }]

-- 终止 · 用户应有效期内使用X权益
def paragraph_4028 : Clause :=
  clause 4028 "3.1" "3ec8a661807b6598" [
    express .user .duty .provider [.«有效期内使用X权益»],
    express .user .effect .provider [.«各项X权益无法继续使用»] { required := [.«X会员有效期已终止»] }]

-- 地域 · 定位试行区域外时，用户对应的效果为定位试行区域外无法使用X权益
def paragraph_4087 : Clause :=
  clause 4087 "3.2" "6b260e4a6a4793ca" [
    express .user .effect .provider [.«定位试行区域外无法使用X权益»] { required := [.«定位试行区域外»] },
    express .user .possibility .provider [.«试行区域不同城市权益有差别»],
    express .user .duty .provider [.«改为实际所在城市定位»] { required := [.«身在非常住试行区域»] },
    express .user .duty .provider [.«确保收货地址在当地门店配送范围»] { required := [.«应用线上服务»] }]

-- 合作 · 平台可能与外部商家合作加赠权益
def paragraph_4249 : Clause :=
  clause 4249 "3.3" "1b22fd5c8d42dbef" [
    express .provider .possibility .user [.«与外部商家合作加赠权益»],
    express .provider .noDuty .user [.«保证另赠合作权益长期存在或不减损»]]

-- 促销 · 平台可能针对X会员设置更优促销条件
def paragraph_4362 : Clause :=
  clause 4362 "3.4" "af5f926d904a08a9" [
    express .provider .possibility .user [.«针对X会员设置更优促销条件»],
    express .provider .noDuty .user [.«保证额外促销权益长期存在或不减损»]]

-- 变化 · 成本波动品质销售库存等客观因素或法规变化或其他不可抗力时，平台有权调整部分权益具体内容
def paragraph_4482 : Clause :=
  clause 4482 "3.5" "f768e43fab88dc57" [
    express .provider .power .user [.«调整部分权益具体内容»]
      { alternatives := [.«成本波动品质销售库存等客观因素», .«法规变化», .«其他不可抗力»] }]

-- 新业态 · 平台可能增设其他业务
def paragraph_4566 : Clause :=
  clause 4566 "3.6" "734810540c6b73cd" [
    express .provider .possibility .user [.«增设其他业务»],
    express .user .effect .provider [.«权益不自动扩展至未提及业务»]
      { required := [.«新增或已有未列业务»],
        excluded := [.«已通知或明示可用»] }]

-- 限制 · 用户应仅本人合理自用
def paragraph_4681 : Clause :=
  clause 4681 "3.7" "821be84d1c2c7752" [
    express .user .duty .provider [.«仅本人合理自用»],
    express .provider .power .user [.«关单停发权益取消交易或停终会员资格»]
      { alternatives := [.«利用身份获利», .«转移权益», .«作弊或代下单», .«恶意获积分或退货退款», .«频繁开通退出», .«违规免费取得赠品积分», .«虚假交易等违规»] },
    express .user .liability .provider [.«承担违规行为及后果»] { required := [.«有违规行为»] },
    express .provider .power .user [.«追偿»] { required := [.«违规致盒马损失»] }]

-- 时效 · 双方对应的效果为经法定程序生效且限所列权益存续期间有效
def paragraph_4894 : Clause :=
  clause 4894 "3.8" "f38dda39220f18d2" [
    express .parties .effect .provider [.«经法定程序生效且限所列权益存续期间有效»],
    express .provider .duty .user [.«相应变更并依X会员协议通知»]
      { required := [.«调整X权益»] }]
    (needs := ["盒马X会员服务协议"])

def agreement : Agreement where
  version := "alibaba-hema-xbenefits-cn-e84c13abb4604d5d"
  operator := "盒马（X会员权益细则，未单列签约公司）"
  clauses := [
    paragraph_35, paragraph_132, paragraph_268, paragraph_371,
    paragraph_426, paragraph_561, paragraph_594, paragraph_624,
    paragraph_720, paragraph_821, paragraph_867, paragraph_993,
    paragraph_1083, paragraph_1170, paragraph_1234, paragraph_1367,
    paragraph_1418, paragraph_1445, paragraph_1508, paragraph_1613,
    paragraph_1775, paragraph_1864, paragraph_1981, paragraph_2064,
    paragraph_2176, paragraph_2382, paragraph_2458, paragraph_2553,
    paragraph_2596, paragraph_2701, paragraph_2818, paragraph_2881,
    paragraph_2945, paragraph_2997, paragraph_3076, paragraph_3182,
    paragraph_3242, paragraph_3349, paragraph_3433, paragraph_3527,
    paragraph_3568, paragraph_3616, paragraph_3643, paragraph_3709,
    paragraph_3764, paragraph_3829, paragraph_3950, paragraph_3985,
    paragraph_4028, paragraph_4087, paragraph_4249, paragraph_4362,
    paragraph_4482, paragraph_4566, paragraph_4681, paragraph_4894]

end Lean4Terms.Corporations.Alibaba.Hema.CN.XBenefits.Observed20261219He84c13ab
