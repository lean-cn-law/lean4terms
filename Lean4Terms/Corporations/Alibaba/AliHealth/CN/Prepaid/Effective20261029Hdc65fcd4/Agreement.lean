import Lean4Terms.Domains.Terms.Agreement

namespace Lean4Terms.Corporations.Alibaba.AliHealth.CN.Prepaid.Effective20261029Hdc65fcd4

open Lean4Terms.Agreements

-- 接受 · 点击同意前时，用户应审慎阅读理解各条特别是加粗下划线部分
def paragraph_41 : Clause :=
  clause 41 "@41" "55609cfd32401017" [
    express .user .duty .provider [.«审慎阅读理解各条特别是加粗下划线部分»] { required := [.«点击同意前»] },
    express .user .effect .provider [.«视为阅读理解及接受全部规则»] { required := [.«阅读后点击或其他方式接受»] },
    express .user .permission .provider [.«联系客服咨询»] { required := [.«有疑问»] }]

-- 资产 · 用户对应的效果为原健康卡映射两家自营店共同资产账户、余额分本金充值赠金和活动赠金
def paragraph_189 : Clause :=
  clause 189 "@189" "f9ebccf080963f05" [
    express .user .effect .provider [.«原健康卡映射两家自营店共同资产账户», .«余额分本金充值赠金和活动赠金»],
    express .user .permission .provider [.«抵扣指定商品价款»] { required := [.«符合适用范围»] }]

-- 本金 · 平台对应的效果为由大药房公司发行单用途预付卡
def paragraph_303 : Clause :=
  clause 303 "@303" "8700c3ed44d1f8bb" [
    express .provider .effect .user [.«由大药房公司发行单用途预付卡»],
    express .user .effect .provider [.«本金为实际支付金额»]]

-- 充值赠金 · 充值页面成功充值本金时，平台应直接发放充值赠金
def paragraph_376 : Clause :=
  clause 376 "@376" "ee99e50d1a51977a" [
    express .provider .duty .user [.«直接发放充值赠金»] { required := [.«充值页面成功充值本金»] }]

-- 活动赠金 · 用户可能参加活动取得其他虚拟权益
def paragraph_442 : Clause :=
  clause 442 "@442" "96ee39476e9b00f9" [
    express .user .possibility .provider [.«参加活动取得其他虚拟权益»],
    express .provider .duty .user [.«直接发放活动赠金»] { required := [.«属直接发放场景»] }]

-- 品牌 · 健康自营充值用户时，用户可在联名页领取品牌权益并查询各品牌规则
def paragraph_527 : Clause :=
  clause 527 "@527" "589e8ef8d3b0ae86" [
    express .user .permission .provider [.«在联名页领取品牌权益并查询各品牌规则»]
      { required := [.«健康自营充值用户»] }]
    (needs := ["品牌联名权益页面"])

-- 会员 · 相关主体对应的效果为按全家卡用户协议提供会员专属权益和服务
def paragraph_607 : Clause :=
  clause 607 "@607" "bacfd5d81ba20cc6" [
    express .group .effect .provider [.«按全家卡用户协议提供会员专属权益和服务»]] (needs := ["阿里健康全家卡用户协议@AAH"])

-- 计量 · 用户对应的效果为本金为实际支付金额
def paragraph_683 : Clause :=
  clause 683 "@683" "44fe1eeb4cb86a52" [
    express .user .effect .provider [.«本金为实际支付金额»]]

-- 限充 · 用户可在淘宝大药房页面充值
def paragraph_719 : Clause :=
  clause 719 "1" "c872b1038f8fa7ff" [
    express .user .permission .provider [.«在淘宝大药房页面充值»],
    express .user .ban .provider [.«同一用户首充专享超过一次», .«同一用户其他单面额每自然月超过五次»]
      { excluded := [.«次数规则已调整»] },
    express .provider .priority .user [.«以充值页新限制为准»]
      { required := [.«次数规则已调整»] }
      (takesPriority := ["原次数限制"])]
    (needs := ["原次数限制"])

-- 优惠 · 用户不得充值使用店券店铺或平台红包及88会员优惠跨店满减等
def paragraph_825 : Clause :=
  clause 825 "2" "1025d8c9eb71fe35" [
    express .user .ban .provider [.«充值使用店券店铺或平台红包及88会员优惠跨店满减等»]]

-- 账户 · 用户对应的效果为每笔充值视为新卡
def paragraph_886 : Clause :=
  clause 886 "3" "c2cff879f7d3c336" [
    express .user .effect .provider [.«每笔充值视为新卡»],
    express .provider .duty .user [.«按单卡分别记本金和对应赠金»],
    express .user .permission .provider [.«查询名下余额»]]

-- 期限 · 用户对应的效果为本金长期有效且无利息
def paragraph_967 : Clause :=
  clause 967 "@967" "90e4620d64d04e2f" [
    express .user .effect .provider [.«本金长期有效且无利息»],
    express .provider .effect .user [.«三年到期次日自动转长期»]
      { required := [.«本版生效前充值», .«原三年期», .«届满仍有本金»] }]

-- 退单 · 用本金兑付且商品退货退款时，平台应本金应退额回资产账户且沿原有效期
def paragraph_1072 : Clause :=
  clause 1072 "@1072" "c5ac3d9849bb5aa0" [
    express .provider .duty .user [.«本金应退额回资产账户且沿原有效期»] { required := [.«用本金兑付», .«商品退货退款»] }]

-- 附加服务 · 提供附加服务时，平台可收集使用个人信息
def paragraph_1142 : Clause :=
  clause 1142 "1@1142" "1cc652d0b7fb22f1" [
    express .provider .permission .user [.«收集使用个人信息»] { required := [.«提供附加服务»] },
    express .provider .effect .user [.«通过短信电话推送等合理渠道联系»] { required := [.«提供附加服务»] },
    express .user .power .provider [.«联系客服取消附加服务授权»],
    express .provider .effect .user [.«停止提供附加服务»] { required := [.«已取消附加服务授权»] }]

-- 范围 · 平台对应的效果为附加服务含余额未用营销及到账提醒
def paragraph_1273 : Clause :=
  clause 1273 "2@1273" "03a6e54546833faf" [
    express .provider .effect .user [.«附加服务含余额未用营销及到账提醒»]]

-- 延伸 · 平台对应的效果为附加服务规则亦用于充值赠金
def paragraph_1318 : Clause :=
  clause 1318 "3@1318" "414230733e9b085e" [
    express .provider .effect .user [.«附加服务规则亦用于充值赠金»]] (sources := [1142, 1273])

-- 到账 · 页面一次充值对应本金或特殊原因逾时后经待付订单续付时，用户对应的效果为获得对应充值赠金
def paragraph_1350 : Clause :=
  clause 1350 "@1350" "a060b2e089348fa5" [
    express .user .effect .provider [.«获得对应充值赠金»]
      { alternatives := [.«页面一次充值对应本金», .«特殊原因逾时后经待付订单续付»] }]

-- 比例 · 分时奖励比例不同时，平台适用顺序为以充值时页面比例为准
def paragraph_1422 : Clause :=
  clause 1422 "@1422" "9bfa4924a3ee4848" [
    express .provider .priority .user [.«以充值时页面比例为准»]
      { required := [.«分时奖励比例不同»] }
      (takesPriority := ["其他时段比例"])]
    (needs := ["其他时段比例"])

-- 有效期 · 用户对应的效果为充值赠金到账起365自然日有效且无息
def paragraph_1477 : Clause :=
  clause 1477 "@1477" "ae8920fa681c9ee4" [
    express .user .effect .provider [.«充值赠金到账起365自然日有效且无息»]]

-- 逾期 · 用户可通过淘宝明细查询充值赠金期限
def paragraph_1506 : Clause :=
  clause 1506 "@1506" "a990562683a81a43" [
    express .user .permission .provider [.«通过淘宝明细查询充值赠金期限»],
    express .user .effect .provider [.«充值赠金失效»] { required := [.«到期仍未使用充值赠金»] },
    express .user .advice .provider [.«有效期内尽快使用»]]

-- 退单 · 用充值赠金兑付且商品退货退款时，平台应充值赠金退资产账户且沿原有效期
def paragraph_1580 : Clause :=
  clause 1580 "@1580" "9827aad5226b80f5" [
    express .provider .duty .user [.«充值赠金退资产账户且沿原有效期»] { required := [.«用充值赠金兑付», .«商品退货退款»] }]

-- 加赠 · 额外赠金到后消耗任何赠金即触发权益使用认定，追回以依全家卡协议退款退卡为条件
def paragraph_1654 : Clause :=
  clause 1654 "@1654" "b712196215c03e4d" [
    express .provider .possibility .user [.«提供额外充值赠金»] { required := [.«充值时有全家卡权益»] },
    express .provider .effect .user [.«额外赠金入账与其他赠金合管»] { required := [.«全家卡额外赠金到账»] },
    express .user .effect .provider [.«视为使用全家卡权益»] { required := [.«全家卡额外赠金到账», .«到账后实耗任意赠金»] },
    express .provider .power .user [.«收回全家卡额外赠金»]
      { required := [.«获全家卡额外赠金», .«依全家卡协议实际退款退卡»] }]
    (needs := ["充值页比例及条件", "阿里健康全家卡用户协议@AAH"])

-- 活动 · 参加相应活动或满足其他活动赠金要求时，平台应依具体规则发放活动赠金
def paragraph_1870 : Clause :=
  clause 1870 "@1870" "533809a695e1f639" [
    express .provider .duty .user [.«依具体规则发放活动赠金»]
      { alternatives := [.«参加相应活动», .«满足其他活动赠金要求»] }]
    (needs := ["店铺活动规则"])

-- 期限 · 用户对应的效果为活动赠金从到账起算且无息
def paragraph_1956 : Clause :=
  clause 1956 "@1956" "3c8c7b68341af74c" [
    express .user .effect .provider [.«活动赠金从到账起算且无息»],
    express .provider .priority .user [.«以明细所示活动期限为准»]
      (takesPriority := ["其他活动期限"])]
    (needs := ["其他活动期限"])

-- 逾期 · 用户可在淘宝明细查活动赠金期限
def paragraph_2001 : Clause :=
  clause 2001 "@2001" "fdce4d679cb0c359" [
    express .user .permission .provider [.«在淘宝明细查活动赠金期限»],
    express .user .effect .provider [.«活动赠金失效»] { required := [.«到期仍未使用活动赠金»] },
    express .user .advice .provider [.«有效期内尽快使用»]]

-- 退单 · 使用活动赠金购物且商品退货退款时，平台应应退活动赠金回账户且沿原有效期
def paragraph_2075 : Clause :=
  clause 2075 "@2075" "376f6eb75b7c8905" [
    express .provider .duty .user [.«应退活动赠金回账户且沿原有效期»] { required := [.«使用活动赠金购物», .«商品退货退款»] }]

-- 赠金来源 · 触发赠金的订单退款且活动赠金未核销时，用户对应的效果为未核销活动赠金失效
def paragraph_2134 : Clause :=
  clause 2134 "@2134" "10ba67c53f6bfea2" [
    express .user .effect .provider [.«未核销活动赠金失效»] { required := [.«触发赠金的订单退款», .«活动赠金未核销»] },
    express .provider .effect .user [.«从原订单退款扣已用活动赠金»] { required := [.«触发赠金的订单退款», .«活动赠金已核销»] }]

-- 品牌 · 平台适用顺序为以联合页面具体品牌权益及折扣为准
def paragraph_2191 : Clause :=
  clause 2191 "@2191" "8e1682e69e9734bf" [
    express .provider .priority .user [.«以联合页面具体品牌权益及折扣为准»] (takesPriority := ["其他品牌说明"]),
    express .user .permission .provider [.«在淘宝联名页查看品牌权益»],
    express .user .effect .provider [.«无该活动权益»] { required := [.«专区未列品牌»] }] (needs := ["其他品牌说明"])

-- 领取 · 用户可经联名页领取多个品牌权益
def paragraph_2325 : Clause :=
  clause 2325 "@2325" "8db6391fb2ab16d6" [
    express .user .permission .provider [.«经联名页领取多个品牌权益»]]

-- 失效 · 用户对应的效果为品牌权益期限自领取起算
def paragraph_2394 : Clause :=
  clause 2394 "@2394" "5e75d03577dc7474" [
    express .user .effect .provider [.«品牌权益期限自领取起算»],
    express .provider .priority .user [.«按联合页面定有效期»] (takesPriority := ["其他有效期说明"]),
    express .user .effect .provider [.«全部已领品牌权益立即失效»]
      { required := [.«权益有效期内», .«充值订单退款»] }]
    (needs := ["其他有效期说明"])

-- 变化 · 平台可能调整联名品牌范围
def paragraph_2493 : Clause :=
  clause 2493 "@2493" "87658407dd93df6f" [
    express .provider .possibility .user [.«调整联名品牌范围»],
    express .provider .priority .user [.«按领取及使用时页面定范围»]
      (takesPriority := ["其他品牌范围"])]
    (needs := ["其他品牌范围"])

-- 适用 · 自营店商品且页面规则允许，排除排除商品如预售定金或指定奶粉或运费或代付或货到付款或微信支付或政府补贴订单或其他排除场景时，用户可两家自营店抵扣商品价款
def paragraph_2555 : Clause :=
  clause 2555 "@2555" "eb600b1e8e5d273d" [
    express .user .permission .provider [.«两家自营店抵扣商品价款»]
      { required := [.«自营店商品», .«页面规则允许»],
        excluded := [.«排除商品如预售定金或指定奶粉», .«运费», .«代付», .«货到付款», .«微信支付», .«政府补贴订单», .«其他排除场景»] },
    express .provider .effect .user [.«暂不支持账户支付»]
      { alternatives := [.«排除商品如预售定金或指定奶粉», .«运费», .«代付», .«货到付款», .«微信支付», .«政府补贴订单», .«其他排除场景»] },
    express .provider .priority .user [.«按结算信息判断其他优惠可否叠加»]
      (takesPriority := ["叠加优惠一般说明"])]
    (needs := ["叠加优惠一般说明", "商品详情及活动规则", "结算页"])

-- 终端 · 手机淘宝APP或手机天猫APP时，平台对应的效果为当前支持充值金支付
def paragraph_2805 : Clause :=
  clause 2805 "@2805" "b0d0e16e4de3faee" [
    express .provider .effect .user [.«当前支持充值金支付»] { alternatives := [.«手机淘宝APP», .«手机天猫APP»] },
    express .provider .effect .user [.«暂不支持充值金支付»] { alternatives := [.«其他APP», .«电脑端»] }]

-- 次序 · 平台对应的效果为本金与充值赠金累计入账、等额抵人民币且先赠金后本金同类短期优先
def paragraph_2862 : Clause :=
  clause 2862 "1@2862" "2c8db1a7d463979b" [
    express .provider .effect .user [.«本金与充值赠金累计入账», .«等额抵人民币且先赠金后本金同类短期优先»],
    express .user .permission .provider [.«查询总额及明细»],
    express .user .duty .provider [.«以认可方式补足差额»] { required := [.«余额不足抵商品价款»] },
    express .provider .effect .user [.«即时抵用余额»] { required := [.«余额不足抵商品价款»] },
    express .provider .noDuty .user [.«提供兑现或找零»],
    express .user .ban .provider [.«以任何方式套现», .«透支»]]

-- 最低实付 · 按示例限定赠金本可覆盖整单的交易，保留小额分支
def paragraph_3094 : Clause :=
  clause 3094 "2@3094" "17c400b642d7243d" [
    express .user .duty .provider [.«至少支付一元本金»] { required := [.«原拟全赠金», .«商品额超过一元», .«本金至少一元»] },
    express .user .duty .provider [.«支付一元现金»]
      { required := [.«原拟全赠金», .«商品额超过一元»],
        excluded := [.«本金至少一元»] },
    express .provider .effect .user [.«相应减少赠金支出»] { required := [.«原拟全赠金», .«商品额超过一元»] },
    express .user .effect .provider [.«示例赠金八元本金一元»] { required := [.«九元订单赠金十元本金百元»] },
    express .user .duty .provider [.«由本金或现金支付»] { excluded := [.«商品额超过一元»] },
    express .provider .effect .user [.«无法全用赠金»] { excluded := [.«商品额超过一元»] }]

-- 跨境 · 个人跨境年度交易超过两万六千元时，平台对应的效果为无法用充值金购跨境商品
def paragraph_3306 : Clause :=
  clause 3306 "3@3306" "3046f65425bc0507" [
    express .provider .effect .user [.«无法用充值金购跨境商品»] { required := [.«个人跨境年度交易超过两万六千元»] }]

-- 开票 · 购买充值金时，用户可在订单页就充值实付部分申请增值税普通发票
def paragraph_3364 : Clause :=
  clause 3364 "1@3364" "5763a1157f56af0e" [
    express .user .permission .provider [.«在订单页就充值实付部分申请增值税普通发票»] { required := [.«购买充值金»] }]

-- 消费 · 使用充值金抵扣购物时，平台对应的效果为不对购物抵扣额另开发票
def paragraph_3438 : Clause :=
  clause 3438 "2@3438" "40f7f79f5d3ac16f" [
    express .provider .effect .user [.«不对购物抵扣额另开发票»] { required := [.«使用充值金抵扣购物»] }]

-- 退卡 · 申请退充值卡时，平台对应的效果为充值赠金和活动赠金均不兑现金
def paragraph_3505 : Clause :=
  clause 3505 "1@3505" "7efc280b224a3fee" [
    express .provider .effect .user [.«充值赠金和活动赠金均不兑现金»] { required := [.«申请退充值卡»] }]

-- 现金 · 申请退充值卡时，平台对应的效果为退额取剩余本金扣已用充值赠金的非负部分
def paragraph_3567 : Clause :=
  clause 3567 "2@3567" "4c61e45de97d22b0" [
    express .provider .effect .user [.«退额取剩余本金扣已用充值赠金的非负部分»] { required := [.«申请退充值卡»] },
    express .provider .effect .user [.«无可退现金»] { required := [.«申请退充值卡», .«剩余本金不高于已用充值赠金»] }]

-- 凭证 · 申请退充值卡时，用户应提交订单购买凭证
def paragraph_3657 : Clause :=
  clause 3657 "3@3657" "cc3f675bcbca8000" [
    express .user .duty .provider [.«提交订单购买凭证»] { required := [.«申请退充值卡»] },
    express .user .duty .provider [.«出示并交还原始发票»] { required := [.«申请退充值卡», .«购卡已开票»] },
    express .user .liability .provider [.«自付发票退运费»] { required := [.«申请退充值卡», .«购卡已开票», .«纸质发票»] }]

-- 返还 · 退卡材料核查无误且存在应退款时，平台应三十个工作日内退至购卡支付账户
def paragraph_3728 : Clause :=
  clause 3728 "4" "b25d68f9fb88cacc" [
    express .provider .duty .user [.«三十个工作日内退至购卡支付账户»] { required := [.«退卡材料核查无误», .«存在应退款»] }]

-- 步骤 · 平台对应的效果为退卡步骤随实际情况
def paragraph_3777 : Clause :=
  clause 3777 "5" "330c78e089f99087" [
    express .provider .effect .user [.«退卡步骤随实际情况»],
    express .provider .priority .user [.«本规则优先»]
      { required := [.«其他内容与本规则不一致»] }
      (takesPriority := ["其他冲突内容"])]
    (needs := ["其他冲突内容"])

-- 处置 · 购用退卡欺诈或不诚实或不正当取得充值金或卡内金额或违法交易或拒绝依法核实身份或交易或其他损害公司及其他用户权益时，平台有权暂停或终止充值金使用、进一步请求赔偿
def paragraph_3828 : Clause :=
  clause 3828 "1@3828" "9a47876c7c255894" [
    express .provider .power .user [.«暂停或终止充值金使用», .«进一步请求赔偿»]
      { alternatives := [.«购用退卡欺诈或不诚实», .«不正当取得充值金或卡内金额», .«违法交易», .«拒绝依法核实身份或交易», .«其他损害公司及其他用户权益»] }]

-- 渠道 · 用户不得在公示渠道外购买、转售充值金
def paragraph_4014 : Clause :=
  clause 4014 "2@4014" "56a9fe39a4309157" [
    express .user .ban .provider [.«在公示渠道外购买», .«转售充值金»],
    express .user .liability .provider [.«自担经济损失»] { required := [.«非公示渠道购买致损»] },
    express .user .liability .provider [.«自担经济损失»]
      { required := [.«账户凭证身份保管不善», .«致未经授权使用或恶改密码冻结等损失»] }]

-- 障碍 · 充值金无法正常使用，已公示停机或电信电力银行第三方系统等致传输处理故障或不可抗力造成系统业务障碍时，平台可为持卡人提供必要协助
def paragraph_4158 : Clause :=
  clause 4158 "3@4158" "e690a5e40a1aee1a" [
    express .provider .permission .user [.«为持卡人提供必要协助»]
      { required := [.«充值金无法正常使用»],
        alternatives := [.«已公示停机», .«电信电力银行第三方系统等致传输处理故障», .«不可抗力造成系统业务障碍»] },
    express .provider .disclaimer .user [.«充值金不正常使用及用户其他损失»]
      { required := [.«充值金无法正常使用»],
        alternatives := [.«已公示停机», .«电信电力银行第三方系统等致传输处理故障», .«不可抗力造成系统业务障碍»] }]

-- 归并 · 账户收件人地址联系方式或网络地址等至少一项符合，身份信息相同或身份信息相似或经特定标记形成批量信息或其他非真实有效时，平台对应的效果为认定为同一用户
def paragraph_4384 : Clause :=
  clause 4384 "1@4384" "bad80ceb1576ef56" [
    express .provider .effect .user [.«认定为同一用户»]
      { required := [.«账户收件人地址联系方式或网络地址等至少一项符合»],
        alternatives := [.«身份信息相同», .«身份信息相似», .«经特定标记形成批量信息», .«其他非真实有效»] }]

-- 限购 · 购卡后在两店实际核销且消费者机会或公平交易等合理商业原因时，平台可能限量或限制使用
def paragraph_4491 : Clause :=
  clause 4491 "2@4491" "ef7e75c4901c7300" [
    express .provider .possibility .user [.«限量或限制使用»]
      { required := [.«购卡后在两店实际核销», .«消费者机会或公平交易等合理商业原因»] }]
    (needs := ["实际交易安排及对应活动规则"])

-- 受限 · 购买或使用充值金违规时，平台对应的效果为取消购买及继续使用和获充值赠金资格
def paragraph_4654 : Clause :=
  clause 4654 "3@4654" "e916a9e6b58ff2e0" [
    express .provider .effect .user [.«取消购买及继续使用和获充值赠金资格»] { required := [.«购买或使用充值金违规»] },
    express .provider .power .user [.«撤销违规交易»] { required := [.«购买或使用充值金违规»] },
    express .provider .effect .user [.«追究法律责任»] { required := [.«购买或使用充值金违规», .«有必要追究»] },
    express .user .permission .provider [.«联系客服申请退本金»] { required := [.«充值金被限制使用», .«账户仍有余额»] },
    express .provider .effect .user [.«两类赠金不退且本金扣已用充值赠金»]
      { required := [.«充值金被限制使用», .«账户仍有余额», .«申请退充值卡»] }]

-- 调整 · 在法律允许范围内时，平台有权依实际情况调整规则
def paragraph_4889 : Clause :=
  clause 4889 "4@4889" "092299b5e0ec3600" [
    express .provider .power .user [.«依实际情况调整规则»] { required := [.«在法律允许范围内»] },
    express .provider .duty .user [.«在规则页公示变动»] { required := [.«变动或调整规则»] }]

-- 客服 · 给出大药房客服热线
def paragraph_4953 : Clause :=
  clause 4953 "5@4953" "1ab014c0426c6ae8" [] (reason := "给出大药房客服热线")

-- 修改 · 平台有权不时修改规则
def paragraph_4973 : Clause :=
  clause 4973 "6" "ddbf85cb4f861521" [
    express .provider .power .user [.«不时修改规则»],
    express .provider .duty .user [.«采取适当形式公示»] { required := [.«修改规则»] }]

-- 争议 · 本规则引发争议时，双方应协商解决
def paragraph_5021 : Clause :=
  clause 5021 "7" "2efa94bb9f5f07b2" [
    express .parties .duty .provider [.«协商解决»] { required := [.«本规则引发争议»] },
    express .parties .effect .provider [.«适用中国法律»] { required := [.«本规则引发争议», .«协商不成»] },
    express .parties .duty .provider [.«提交杭州余杭区签署地有管辖权法院»] { required := [.«本规则引发争议», .«协商不成»] }]

def agreement : Agreement where
  version := "alibaba-alihealth-prepaid-cn-dc65fcd4586841a4"
  operator := "阿里健康大药房医药连锁有限公司"
  clauses := [
    paragraph_41, paragraph_189, paragraph_303, paragraph_376,
    paragraph_442, paragraph_527, paragraph_607, paragraph_683,
    paragraph_719, paragraph_825, paragraph_886, paragraph_967,
    paragraph_1072, paragraph_1142, paragraph_1273, paragraph_1318,
    paragraph_1350, paragraph_1422, paragraph_1477, paragraph_1506,
    paragraph_1580, paragraph_1654, paragraph_1870, paragraph_1956,
    paragraph_2001, paragraph_2075, paragraph_2134, paragraph_2191,
    paragraph_2325, paragraph_2394, paragraph_2493, paragraph_2555,
    paragraph_2805, paragraph_2862, paragraph_3094, paragraph_3306,
    paragraph_3364, paragraph_3438, paragraph_3505, paragraph_3567,
    paragraph_3657, paragraph_3728, paragraph_3777, paragraph_3828,
    paragraph_4014, paragraph_4158, paragraph_4384, paragraph_4491,
    paragraph_4654, paragraph_4889, paragraph_4953, paragraph_4973,
    paragraph_5021]

end Lean4Terms.Corporations.Alibaba.AliHealth.CN.Prepaid.Effective20261029Hdc65fcd4
