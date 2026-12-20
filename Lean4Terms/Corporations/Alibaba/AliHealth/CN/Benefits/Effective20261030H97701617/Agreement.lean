import Lean4Terms.Domains.Terms.Agreement

namespace Lean4Terms.Corporations.Alibaba.AliHealth.CN.Benefits.Effective20261030H97701617

open Lean4Terms.Agreements

-- 依据 · 平台对应的效果为据全家卡主协议提供家庭健康管理服务并迭代权益
def paragraph_67 : Clause :=
  clause 67 "@67" "fb77aad90112d864" [
    express .provider .effect .user [.«据全家卡主协议提供家庭健康管理服务并迭代权益»],
    express .provider .duty .user [.«经会员服务页面及规则通知公告»]
      { required := [.«调整权益»] }]
    (needs := ["全家卡用户协议@AAH"])

-- 免费 · 用户可经88会员等渠道领取三个月免费卡
def paragraph_345 : Clause :=
  clause 345 "1" "50422de2f22c6b49" [
    express .user .permission .provider [.«经88会员等渠道领取三个月免费卡»],
    express .user .ban .provider [.«同一会员重复开通免费卡»]]

-- 年卡 · 用户可按年付费九十九元或经免费升级储值赠送存量升级等取得十二个月年卡
def paragraph_403 : Clause :=
  clause 403 "2" "11761e4cbb6907f3" [
    express .user .permission .provider [.«按年付费九十九元或经免费升级储值赠送存量升级等取得十二个月年卡»]]

-- 重复 · 用户不得同时持多张全家卡
def paragraph_484 : Clause :=
  clause 484 "3" "3f952e1b26b6916d" [
    express .user .ban .provider [.«同时持多张全家卡»],
    express .provider .effect .user [.«校验拦截»] { required := [.«重复开卡申请»] }]

-- 会籍月 · 用户对应的效果为每月按开通日至次月对应日前一天计算
def paragraph_534 : Clause :=
  clause 534 "1@534" "277260c2e10bbe17" [
    express .user .effect .provider [.«每月按开通日至次月对应日前一天计算»]]

-- 特期 · 平台可能按权益设特殊效期
def paragraph_617 : Clause :=
  clause 617 "2@617" "bbc75f9892d7c779" [
    express .provider .possibility .user [.«按权益设特殊效期»],
    express .provider .priority .user [.«依各项使用规则决定特期»]
      (takesPriority := ["会籍期一般说明"])]
    (needs := ["会籍期一般说明"])

-- 升级 · 免费升级年卡成功付款时，用户对应的效果为年卡立即生效并取消免费身份、十二个月叠加免费剩余期、同项保留并增发差额
def paragraph_679 : Clause :=
  clause 679 "1@679" "5ee75be4f7082571" [
    express .user .effect .provider [.«年卡立即生效并取消免费身份», .«十二个月叠加免费剩余期», .«同项保留并增发差额»]
      { required := [.«免费升级年卡成功付款»] }]

-- 迁移 · 原卡升级成功时，用户对应的效果为原闪购免费转免费及年卡转年卡并按新周期计
def paragraph_796 : Clause :=
  clause 796 "2@796" "5169d81f831733c8" [
    express .user .effect .provider [.«原闪购免费转免费及年卡转年卡并按新周期计»] { required := [.«原卡升级成功»] },
    express .user .effect .provider [.«保留原会员身份权益»] { required := [.«原卡升级失败»] }]

-- 续费 · 年卡到期前时，平台应经页面站内等提示续费
def paragraph_906 : Clause :=
  clause 906 "3@906" "9eb0c1f890beb6d1" [
    express .provider .duty .user [.«经页面站内等提示续费»] { required := [.«年卡到期前»] },
    express .user .effect .provider [.«从到期次日起延长十二个月»] { required := [.«续费成功»] },
    express .user .effect .provider [.«转已过期并按细则失效或清零»]
      { required := [.«会籍到期»],
        excluded := [.«已续费»] },
    express .user .effect .provider [.«视为新开按新逻辑重算及发放»]
      { required := [.«到期后重开»] }]
    (needs := ["续费入口页"])

-- 名额 · 年卡主卡人时，用户可创建家庭账户并邀请至多三人共享指定权益
def paragraph_1112 : Clause :=
  clause 1112 "1@1112" "da6f2596f1af6b5b" [
    express .user .permission .provider [.«创建家庭账户并邀请至多三人共享指定权益»] { required := [.«年卡主卡人»] },
    express .user .duty .provider [.«确保家庭成员为淘宝注册用户»] { required := [.«邀请家庭成员»] },
    express .user .permission .provider [.«查看家庭权益消费记录»] { required := [.«主卡人»] },
    express .user .effect .provider [.«家庭成员权益同步失效»] { required := [.«主卡会籍失效»] }]

-- 额度 · 平台适用顺序为按细项及实时页面定共享额度
def paragraph_1204 : Clause :=
  clause 1204 "2@1204" "ad23ac7539bb8482" [
    express .provider .priority .user [.«按细项及实时页面定共享额度»]
      (takesPriority := ["一般额度说明"])]
    (needs := ["一般额度说明"])

-- 退出 · 主卡人时，用户有权换绑解绑成员
def paragraph_1245 : Clause :=
  clause 1245 "3@1245" "939619196201709d" [
    express .user .power .provider [.«换绑解绑成员»] { required := [.«主卡人»] },
    express .provider .priority .user [.«页面次数限制优先»] (takesPriority := ["换绑解绑通常次数"]),
    express .user .permission .provider [.«申请退出家庭账户»] { required := [.«家庭成员»] },
    express .user .effect .provider [.«共享权益即时终止», .«后续订单不再共享»] { required := [.«成员退出»] },
    express .user .effect .provider [.«该成员已下单且履约中订单不受影响»]
      { required := [.«成员退出», .«该成员下单仍在履约»] }]
    (needs := ["换绑解绑通常次数"])

-- 范围 · 平台适用顺序为依共享列与页面定范围
def paragraph_1351 : Clause :=
  clause 1351 "4" "0707533f950b0360" [
    express .provider .priority .user [.«依共享列与页面定范围»]
      (takesPriority := ["笼统共享说明"])]
    (needs := ["笼统共享说明"])

-- 总览 · 平台适用顺序为依开卡及权益页面定具体权益频次范围
def paragraph_1403 : Clause :=
  clause 1403 "@1403" "9b13672423910cda" [
    express .provider .priority .user [.«依开卡及权益页面定具体权益频次范围»]
      (takesPriority := ["权益总览表"])]
    (needs := ["权益总览表"])

-- 类别 · 表首列是权益所属类别
def paragraph_1471 : Clause :=
  clause 1471 "@1471" "b8326a3853b5f690" [] (reason := "表首列是权益所属类别")

-- 名称 · 第二列识别具体权益
def paragraph_1474 : Clause :=
  clause 1474 "@1474" "c9f97bb0919295da" [] (reason := "第二列识别具体权益")

-- 年卡 · 第三列标示付费年卡
def paragraph_1477 : Clause :=
  clause 1477 "@1477" "96b5fe606ca101fc" [] (reason := "第三列标示付费年卡")

-- 免费 · 第四列标示免费卡
def paragraph_1484 : Clause :=
  clause 1484 "@1484" "29689e2fc50b0cff" [] (reason := "第四列标示免费卡")

-- 共享 · 第五列标示家庭共享性
def paragraph_1490 : Clause :=
  clause 1490 "@1490" "8c16b3d91412028b" [] (reason := "第五列标示家庭共享性")

-- 优惠 · 本组列五种优惠权益
def paragraph_1495 : Clause :=
  clause 1495 "@1495" "6f18830b339155cf" [] (reason := "本组列五种优惠权益")

-- 守护金 · 此行记录积分使用权益
def paragraph_1500 : Clause :=
  clause 1500 "@1500" "abab42672e034b88" [] (reason := "此行记录积分使用权益")

-- 年卡 · 用户对应的效果为年卡列有守护金
def paragraph_1506 : Clause :=
  clause 1506 "@1506" "a6815db95ff5ad9f" [
    express .user .effect .provider [.«年卡列有守护金»]] (sources := [1477, 1500])

-- 免费 · 用户对应的效果为免费卡列有守护金
def paragraph_1508 : Clause :=
  clause 1508 "@1508" "a6815db95ff5ad9f" [
    express .user .effect .provider [.«免费卡列有守护金»]] (sources := [1484, 1500])

-- 共享 · 用户对应的效果为守护金使用不共享
def paragraph_1510 : Clause :=
  clause 1510 "@1510" "17181719edbe7662" [
    express .user .effect .provider [.«守护金使用不共享»]] (sources := [1490, 1500])

-- 报销 · 此行为买药报销
def paragraph_1514 : Clause :=
  clause 1514 "@1514" "d6b6523dda72fdc7" [] (reason := "此行为买药报销")

-- 年卡 · 用户对应的效果为年卡列有报销
def paragraph_1519 : Clause :=
  clause 1519 "@1519" "a6815db95ff5ad9f" [
    express .user .effect .provider [.«年卡列有报销»]] (sources := [1477, 1514])

-- 免费 · 用户对应的效果为免费卡列有报销
def paragraph_1521 : Clause :=
  clause 1521 "@1521" "a6815db95ff5ad9f" [
    express .user .effect .provider [.«免费卡列有报销»]] (sources := [1484, 1514])

-- 共享 · 用户对应的效果为报销可共享
def paragraph_1523 : Clause :=
  clause 1523 "@1523" "66c4cc1d7e684dca" [
    express .user .effect .provider [.«报销可共享»]] (sources := [1490, 1514])

-- 膨胀 · 此行为自营充值加赠
def paragraph_1527 : Clause :=
  clause 1527 "@1527" "e7a27b1d606fd8fb" [] (reason := "此行为自营充值加赠")

-- 年卡 · 用户对应的效果为年卡列有膨胀金
def paragraph_1536 : Clause :=
  clause 1536 "@1536" "a6815db95ff5ad9f" [
    express .user .effect .provider [.«年卡列有膨胀金»]] (sources := [1477, 1527])

-- 免费 · 用户对应的效果为免费卡未配膨胀金
def paragraph_1538 : Clause :=
  clause 1538 "@1538" "ece907fd8fddbb23" [
    express .user .effect .provider [.«免费卡未配膨胀金»]] (sources := [1484, 1527])

-- 共享 · 用户对应的效果为膨胀金权益可共享
def paragraph_1540 : Clause :=
  clause 1540 "@1540" "66c4cc1d7e684dca" [
    express .user .effect .provider [.«膨胀金权益可共享»]] (sources := [1490, 1527])

-- 零元 · 此行为守护零元领
def paragraph_1544 : Clause :=
  clause 1544 "@1544" "f2b06dedd8c908ad" [] (reason := "此行为守护零元领")

-- 年卡 · 用户对应的效果为年卡列有零元领
def paragraph_1552 : Clause :=
  clause 1552 "@1552" "a6815db95ff5ad9f" [
    express .user .effect .provider [.«年卡列有零元领»]] (sources := [1477, 1544])

-- 免费 · 用户对应的效果为免费卡未配零元领
def paragraph_1554 : Clause :=
  clause 1554 "@1554" "ece907fd8fddbb23" [
    express .user .effect .provider [.«免费卡未配零元领»]] (sources := [1484, 1544])

-- 共享 · 用户对应的效果为零元领不共享
def paragraph_1556 : Clause :=
  clause 1556 "@1556" "17181719edbe7662" [
    express .user .effect .provider [.«零元领不共享»]] (sources := [1490, 1544])

-- 专享 · 此行为健康专享价
def paragraph_1560 : Clause :=
  clause 1560 "@1560" "b6b69dbb9da4a2de" [] (reason := "此行为健康专享价")

-- 年卡 · 用户对应的效果为年卡列有专享价
def paragraph_1566 : Clause :=
  clause 1566 "@1566" "a6815db95ff5ad9f" [
    express .user .effect .provider [.«年卡列有专享价»]] (sources := [1477, 1560])

-- 免费 · 用户对应的效果为免费卡列有专享价
def paragraph_1568 : Clause :=
  clause 1568 "@1568" "a6815db95ff5ad9f" [
    express .user .effect .provider [.«免费卡列有专享价»]] (sources := [1484, 1560])

-- 共享 · 用户对应的效果为专享价可共享
def paragraph_1570 : Clause :=
  clause 1570 "@1570" "66c4cc1d7e684dca" [
    express .user .effect .provider [.«专享价可共享»]] (sources := [1490, 1560])

-- 物流 · 以下列出两种配送服务
def paragraph_1572 : Clause :=
  clause 1572 "@1572" "b874b4806d966d30" [] (reason := "以下列出两种配送服务")

-- 急送 · 此行为一对一急送
def paragraph_1579 : Clause :=
  clause 1579 "@1579" "d5a4a5779277d9b0" [] (reason := "此行为一对一急送")

-- 年卡 · 用户对应的效果为年卡列有一对一急送
def paragraph_1585 : Clause :=
  clause 1585 "@1585" "a6815db95ff5ad9f" [
    express .user .effect .provider [.«年卡列有一对一急送»]] (sources := [1477, 1579])

-- 免费 · 用户对应的效果为免费卡列有一对一急送
def paragraph_1587 : Clause :=
  clause 1587 "@1587" "a6815db95ff5ad9f" [
    express .user .effect .provider [.«免费卡列有一对一急送»]] (sources := [1484, 1579])

-- 共享 · 用户对应的效果为急送可共享
def paragraph_1589 : Clause :=
  clause 1589 "@1589" "66c4cc1d7e684dca" [
    express .user .effect .provider [.«急送可共享»]] (sources := [1490, 1579])

-- 速递 · 此行为顺丰速递
def paragraph_1593 : Clause :=
  clause 1593 "@1593" "7442321954a0e3b6" [] (reason := "此行为顺丰速递")

-- 年卡 · 用户对应的效果为年卡列有顺丰发货
def paragraph_1600 : Clause :=
  clause 1600 "@1600" "a6815db95ff5ad9f" [
    express .user .effect .provider [.«年卡列有顺丰发货»]] (sources := [1477, 1593])

-- 免费 · 用户对应的效果为免费卡列有顺丰发货
def paragraph_1602 : Clause :=
  clause 1602 "@1602" "a6815db95ff5ad9f" [
    express .user .effect .provider [.«免费卡列有顺丰发货»]] (sources := [1484, 1593])

-- 共享 · 用户对应的效果为顺丰发货可共享
def paragraph_1604 : Clause :=
  clause 1604 "@1604" "66c4cc1d7e684dca" [
    express .user .effect .provider [.«顺丰发货可共享»]] (sources := [1490, 1593])

-- 医疗 · 以下列出三种医疗服务权益
def paragraph_1606 : Clause :=
  clause 1606 "@1606" "dab894ddfa5a5f0e" [] (reason := "以下列出三种医疗服务权益")

-- 到家 · 此行为医护到家
def paragraph_1613 : Clause :=
  clause 1613 "@1613" "967918743c29b6b2" [] (reason := "此行为医护到家")

-- 年卡 · 用户对应的效果为年卡列有医护到家
def paragraph_1618 : Clause :=
  clause 1618 "@1618" "a6815db95ff5ad9f" [
    express .user .effect .provider [.«年卡列有医护到家»]] (sources := [1477, 1613])

-- 免费 · 用户对应的效果为免费卡未配医护到家
def paragraph_1620 : Clause :=
  clause 1620 "@1620" "ece907fd8fddbb23" [
    express .user .effect .provider [.«免费卡未配医护到家»]] (sources := [1484, 1613])

-- 共享 · 用户对应的效果为医护到家可共享
def paragraph_1622 : Clause :=
  clause 1622 "@1622" "66c4cc1d7e684dca" [
    express .user .effect .provider [.«医护到家可共享»]] (sources := [1490, 1613])

-- 到店 · 此行为到店健康
def paragraph_1626 : Clause :=
  clause 1626 "@1626" "76b347a79ad0147f" [] (reason := "此行为到店健康")

-- 年卡 · 用户对应的效果为年卡列有到店服务
def paragraph_1631 : Clause :=
  clause 1631 "@1631" "a6815db95ff5ad9f" [
    express .user .effect .provider [.«年卡列有到店服务»]] (sources := [1477, 1626])

-- 免费 · 用户对应的效果为免费卡列有到店服务
def paragraph_1633 : Clause :=
  clause 1633 "@1633" "a6815db95ff5ad9f" [
    express .user .effect .provider [.«免费卡列有到店服务»]] (sources := [1484, 1626])

-- 共享 · 用户对应的效果为到店服务可共享
def paragraph_1635 : Clause :=
  clause 1635 "@1635" "66c4cc1d7e684dca" [
    express .user .effect .provider [.«到店服务可共享»]] (sources := [1490, 1626])

-- 问诊 · 此行为阿福问诊
def paragraph_1639 : Clause :=
  clause 1639 "@1639" "537483b18755e06e" [] (reason := "此行为阿福问诊")

-- 年卡 · 用户对应的效果为年卡列有阿福问诊
def paragraph_1644 : Clause :=
  clause 1644 "@1644" "a6815db95ff5ad9f" [
    express .user .effect .provider [.«年卡列有阿福问诊»]] (sources := [1477, 1639])

-- 免费 · 用户对应的效果为免费卡列有阿福问诊
def paragraph_1646 : Clause :=
  clause 1646 "@1646" "a6815db95ff5ad9f" [
    express .user .effect .provider [.«免费卡列有阿福问诊»]] (sources := [1484, 1639])

-- 共享 · 用户对应的效果为阿福问诊不共享
def paragraph_1648 : Clause :=
  clause 1648 "@1648" "17181719edbe7662" [
    express .user .effect .provider [.«阿福问诊不共享»]] (sources := [1490, 1639])

-- 周期 · 平台对应的效果为按会籍月发放周期性权益
def paragraph_1663 : Clause :=
  clause 1663 "1@1663" "4004e8082b94b769" [
    express .provider .effect .user [.«按会籍月发放周期性权益»],
    express .provider .effect .user [.«过期不补发周期权益»] { required := [.«当月未领或未用»] },
    express .provider .priority .user [.«具体权益细项优先»]
      (takesPriority := ["一般会籍月规则"])]
    (needs := ["一般会籍月规则"])

-- 限制 · 排除另有说明时，用户不得非本人及共享范围内成员使用、转让出借售卖权益
def paragraph_1714 : Clause :=
  clause 1714 "2@1714" "d60f2603ef2e997b" [
    express .user .ban .provider [.«非本人及共享范围内成员使用», .«转让出借售卖权益»] { excluded := [.«另有说明»] }]

-- 冲突 · 领取使用权益时，用户应同时遵守本规则平台规则及页面规则
def paragraph_1763 : Clause :=
  clause 1763 "3@1763" "24b2b239228a1974" [
    express .user .duty .provider [.«同时遵守本规则平台规则及页面规则»] { required := [.«领取使用权益»] },
    express .provider .priority .user [.«页面展示优先»]
      { required := [.«本规则与页面不一致»] }
      (takesPriority := ["本权益规则"])]
    (needs := ["本权益规则", "平台规则", "对应权益页面"])

-- 积分 · 用户对应的效果为守护金按百比一折算现金仅限主卡指定场景使用
def paragraph_1837 : Clause :=
  clause 1837 "1@1837" "928e9b771bb30dd7" [
    express .user .effect .provider [.«守护金按百比一折算现金仅限主卡指定场景使用»],
    express .user .ban .provider [.«提现转让或转赠健康守护金»]]

-- 渠道 · 下列分开卡、报销、迁移与活动四种来源
def paragraph_1919 : Clause :=
  clause 1919 "2@1919" "cdac2fb02c3aa3a4" [] (reason := "下列分开卡、报销、迁移与活动四种来源")

-- 开卡 · 年卡开通或续费时，平台对应的效果为赠一千守护金积分
def paragraph_1928 : Clause :=
  clause 1928 "2(1)" "7726acfd0ab99b3b" [
    express .provider .effect .user [.«赠一千守护金积分»] { required := [.«年卡开通或续费»] },
    express .provider .effect .user [.«赠五百守护金积分»] { required := [.«开通免费卡»] },
    express .provider .effect .user [.«原五百外叠加一千»] { required := [.«免费升级年卡»] }] (sources := [1919])

-- 消费 · 会籍有效且主卡或家庭成员账户且买指定商品且已确认收货时，用户可能获守护金积分返还
def paragraph_2046 : Clause :=
  clause 2046 "2(2)" "7b18bb91dd4ac785" [
    express .user .possibility .provider [.«获守护金积分返还»]
      { required := [.«会籍有效», .«主卡或家庭成员账户», .«买指定商品», .«已确认收货»] },
    express .provider .priority .user [.«以实际发放及报销细则定数量»]
      (takesPriority := ["笼统返还说明"])] (sources := [1919])
    (needs := ["笼统返还说明", "商品标签"])

-- 迁移 · 属闪购公示迁移对象时，平台对应的效果为按方案将原积分全额转入
def paragraph_2155 : Clause :=
  clause 2155 "2(3)" "d3311dceeef4f677" [
    express .provider .effect .user [.«按方案将原积分全额转入»] { required := [.«属闪购公示迁移对象»] },
    express .provider .priority .user [.«按公告或页面确定对象数量和时间»]
      (takesPriority := ["一般迁移说明"])] (sources := [1919])
    (needs := ["一般迁移说明", "迁移公告"])

-- 其他 · 用户可能经互动等活动获取积分
def paragraph_2232 : Clause :=
  clause 2232 "2(4)" "1b2d97c7dfcfed5f" [
    express .user .possibility .provider [.«经互动等活动获取积分»]] (sources := [1919]) (needs := ["活动规则及页面"])

-- 使用 · 以下列主体、费用类型和最低实付
def paragraph_2277 : Clause :=
  clause 2277 "3@2277" "83ab947f2f000035" [] (reason := "以下列主体、费用类型和最低实付")

-- 主体 · 主卡账户且页面指定商品时，用户可用守护金下单抵扣
def paragraph_2286 : Clause :=
  clause 2286 "3(1)" "dff151c7294be127" [
    express .user .permission .provider [.«用守护金下单抵扣»]
      { required := [.«主卡账户», .«页面指定商品»] }] (sources := [2277])

-- 场景 · 主卡账户且页面指定商品时，用户可在天猫或淘宝闪购抵商品价款
def paragraph_2334 : Clause :=
  clause 2334 "3(2)" "f144813293bc1f2a" [
    express .user .permission .provider [.«在天猫或淘宝闪购抵商品价款»] { required := [.«主卡账户», .«页面指定商品»] },
    express .user .ban .provider [.«积分抵包装配送增值费等附加项»]] (sources := [2277])

-- 最低 · 用守护金抵扣时，用户应单笔实付至少一分钱
def paragraph_2400 : Clause :=
  clause 2400 "3(3)" "1290ee9c7f59c2c5" [
    express .user .duty .provider [.«单笔实付至少一分钱»] { required := [.«用守护金抵扣»] },
    express .provider .priority .user [.«依结算页判断互斥»]
      { required := [.«存在红包或商户权益互斥»] }
      (takesPriority := ["一般叠加说明"])] (sources := [2277])
    (needs := ["一般叠加说明"])

-- 退还 · 订单逆向处理退款完成且已用守护金时，平台应退款完成后一工作日内将已用积分全退主卡
def paragraph_2455 : Clause :=
  clause 2455 "4@2455" "728a046a36c704e5" [
    express .provider .duty .user [.«退款完成后一工作日内将已用积分全退主卡»]
      { required := [.«订单逆向处理退款完成», .«已用守护金»] },
    express .provider .effect .user [.«回收相应已发积分»] { required := [.«发生退货退款等逆向流程», .«订单已发积分»] },
    express .provider .power .user [.«自相应退款扣积分»] { required := [.«发生退货退款等逆向流程», .«已发积分已消耗且无法回收»] }]

-- 期限 · 用户对应的效果为守护金期限同取得当年会籍期
def paragraph_2561 : Clause :=
  clause 2561 "5" "caff825524f43a24" [
    express .user .effect .provider [.«守护金期限同取得当年会籍期»],
    express .provider .effect .user [.«清零且不补发非报销积分»]
      { required := [.«会籍到期»],
        excluded := [.«已续费», .«报销取得»] }]

-- 查询 · 用户可经全家卡页面实时查余额明细
def paragraph_2643 : Clause :=
  clause 2643 "6" "54b40c1b44a3bbba" [
    express .user .permission .provider [.«经全家卡页面实时查余额明细»]]

-- 上限 · 会籍有效且主卡或家庭成员账户且指定闪购药交易成功且付费年卡时，用户可能按实付最高百分之十五获积分报销
def paragraph_2690 : Clause :=
  clause 2690 "1@2690" "9cfce07a8de144f9" [
    express .user .possibility .provider [.«按实付最高百分之十五获积分报销»]
      { required := [.«会籍有效», .«主卡或家庭成员账户», .«指定闪购药交易成功», .«付费年卡»] },
    express .user .possibility .provider [.«免费卡体验一次报销最高百分之十五»]
      { required := [.«会籍有效», .«主卡或家庭成员账户», .«指定闪购药交易成功», .«免费卡»],
        excluded := [.«已用体验»] },
    express .user .effect .provider [.«年卡每会籍期封顶十万积分»] { required := [.«付费年卡»] },
    express .user .effect .provider [.«免费体验上限五百积分»] { required := [.«免费卡»] }]

-- 基数 · 用户对应的效果为报销按商品实付剔除附加费用
def paragraph_2847 : Clause :=
  clause 2847 "2@2847" "9da572910697932f" [
    express .user .effect .provider [.«报销按商品实付剔除附加费用»],
    express .provider .priority .user [.«依商品标签和页面定范围比例»]
      (takesPriority := ["一般报销示例"])]
    (needs := ["一般报销示例"])

-- 发放 · 平台对应的效果为支持手动及自动报销
def paragraph_2912 : Clause :=
  clause 2912 "3@2912" "bdd92ce64e407526" [
    express .provider .effect .user [.«支持手动及自动报销»],
    express .provider .duty .user [.«统一发到主卡守护金账户»] { required := [.«产生报销»] },
    express .user .permission .provider [.«查阅报销明细»]]

-- 自动 · 开卡二十四小时后时，用户可在订单或权益页勾选自动报销
def paragraph_2978 : Clause :=
  clause 2978 "3(1)@2978" "aebb236afc50bab2" [
    express .user .permission .provider [.«在订单或权益页勾选自动报销»] { required := [.«开卡二十四小时后»] },
    express .provider .effect .user [.«完单后二十四小时自动发起报销»] { required := [.«已启用自动报销», .«合格订单已完成»] }]

-- 手动 · 次日起算与括注含完单日并列，分别检验起算和截止端点
def paragraph_3055 : Clause :=
  clause 3055 "3(2)@3055" "651c95f8181878fc" [
    express .user .permission .provider [.«申请手动报销»]
      { required := [.«完单次日起九十日内»],
        excluded := [.«已启用自动报销»] } (reading := .fromNextDay),
    express .provider .effect .user [.«不再受理手动报销»]
      { required := [.«完单次日起已过九十日»],
        excluded := [.«已启用自动报销»] } (reading := .fromNextDay),
    express .user .permission .provider [.«申请手动报销»]
      { required := [.«含完单日共九十日内»],
        excluded := [.«已启用自动报销»] } (reading := .includingCompletion),
    express .provider .effect .user [.«不再受理手动报销»]
      { required := [.«含完单日已过九十日»],
        excluded := [.«已启用自动报销»] } (reading := .includingCompletion),
    express .user .permission .provider [.«申请手动报销»]
      { required := [.«完单当日至次日起第九十日»],
        excluded := [.«已启用自动报销»] } (reading := .includeBothEnds),
    express .provider .effect .user [.«不再受理手动报销»]
      { required := [.«完单次日起已过九十日»],
        excluded := [.«已启用自动报销»] } (reading := .includeBothEnds)]

-- 追回 · 可报销订单退货退款时，平台有权追回或扣除该单已报销守护金
def paragraph_3115 : Clause :=
  clause 3115 "4@3115" "f4e317deb2f803fa" [
    express .provider .power .user [.«追回或扣除该单已报销守护金»] { required := [.«可报销订单退货退款»] }]

-- 共享 · 用户对应的效果为报销家庭共享且共同占用十万积分等限额
def paragraph_3161 : Clause :=
  clause 3161 "5@3161" "0bb5e8985b3ab57a" [
    express .user .effect .provider [.«报销家庭共享且共同占用十万积分等限额»]]

-- 到期 · 会籍到期时，用户对应的效果为不能产生新报销
def paragraph_3211 : Clause :=
  clause 3211 "6@3211" "29c1defc29a13286" [
    express .user .effect .provider [.«不能产生新报销»] { required := [.«会籍到期»] },
    express .user .effect .provider [.«已发放的报销积分转按守护金有效期规则»] { required := [.«会籍到期»] }]

-- 膨胀 · 付费年卡且会籍有效且主卡或家庭成员账户且指定自营店合格充值时，用户可享额外充值膨胀金
def paragraph_3270 : Clause :=
  clause 3270 "1@3270" "181c463ef7f325c4" [
    express .user .permission .provider [.«享额外充值膨胀金»]
      { required := [.«付费年卡», .«会籍有效», .«主卡或家庭成员账户», .«指定自营店合格充值»] },
    express .provider .priority .user [.«以充值页面定比例金额面额档位»]
      (takesPriority := ["总览描述"])]
    (needs := ["总览描述"])

-- 到账 · 付费年卡且会籍有效且指定自营店合格充值时，平台对应的效果为加赠随本金常规赠金到账无须单领
def paragraph_3414 : Clause :=
  clause 3414 "2@3414" "ba98a249ca1dd2a7" [
    express .provider .effect .user [.«加赠随本金常规赠金到账无须单领»]
      { required := [.«付费年卡», .«会籍有效», .«指定自营店合格充值»] }] (sources := [3270])

-- 使用 · 用户对应的效果为范围次序期限遵循储值规则
def paragraph_3477 : Clause :=
  clause 3477 "3@3477" "89806cf7ba103b90" [
    express .user .effect .provider [.«范围次序期限遵循储值规则»],
    express .provider .priority .user [.«依储值页面公示»]
      (takesPriority := ["一般加赠说明"])]
    (needs := ["一般加赠说明", "健康自营充值金使用规则@AHC"])

-- 共享 · 家庭成员且付费年卡且会籍有效且指定自营店合格充值时，用户可共享充值加赠
def paragraph_3529 : Clause :=
  clause 3529 "4@3529" "c23d1da2f09b9d13" [
    express .user .permission .provider [.«共享充值加赠»]
      { required := [.«家庭成员», .«付费年卡», .«会籍有效», .«指定自营店合格充值»] }]

-- 期限 · 平台适用顺序为以储值规则及页面定膨胀金有效期
def paragraph_3573 : Clause :=
  clause 3573 "5@3573" "fd21000b5a201470" [
    express .provider .priority .user [.«以储值规则及页面定膨胀金有效期»] (takesPriority := ["一般会籍期限"]),
    express .user .effect .provider [.«到期不再获新加赠»] { required := [.«会籍到期»] },
    express .user .effect .provider [.«既有加赠按充值规则使用或失效»]
      { required := [.«会籍到期», .«膨胀金已到账»] }]
    (needs := ["一般会籍期限", "健康自营充值金使用规则@AHC"])

-- 交易 · 平台适用顺序为以储值协议和页面定购买充值及退款
def paragraph_3642 : Clause :=
  clause 3642 "6@3642" "59327798d451f7fd" [
    express .provider .priority .user [.«以储值协议和页面定购买充值及退款»] (takesPriority := ["一般会员说明"]),
    express .provider .priority .user [.«活动公示优先»]
      { required := [.«加赠活动规则与本条冲突»] }
      (takesPriority := ["本条加赠安排"])]
    (needs := ["一般会员说明", "本条加赠安排", "健康自营充值金使用规则@AHC", "加赠活动公示"])

-- 零元领 · 付费年卡且会籍有效且主卡账户时，用户可按规则在指定池免费选一件
def paragraph_3724 : Clause :=
  clause 3724 "1@3724" "97cd0f413d7a4ea4" [
    express .user .permission .provider [.«按规则在指定池免费选一件»]
      { required := [.«付费年卡», .«会籍有效», .«主卡账户»] }]

-- 回补 · 用户对应的效果为零元领不支持折现退款或共享、退换货遵平台规则
def paragraph_3784 : Clause :=
  clause 3784 "2@3784" "d03b998afd017d92" [
    express .user .effect .provider [.«零元领不支持折现退款或共享», .«退换货遵平台规则»],
    express .provider .effect .user [.«退货完成自动返还相应权益»] { required := [.«已用零元领订单退货完成»] },
    express .user .permission .provider [.«重新使用零元领»]
      { required := [.«主卡账户», .«会籍有效», .«权益已退回»] }]
    (needs := ["平台正常交易规则"])

-- 折扣 · 会籍有效且主卡或家庭成员账户时，用户可依公告购买指定池折扣商品
def paragraph_3891 : Clause :=
  clause 3891 "1@3891" "506d321bbdd7c82a" [
    express .user .permission .provider [.«依公告购买指定池折扣商品»] { required := [.«会籍有效», .«主卡或家庭成员账户»] }]

-- 限定 · 平台适用顺序为以权益页定场次范围件数力度及名额
def paragraph_3959 : Clause :=
  clause 3959 "2@3959" "5d1dedd636c8d2ac" [
    express .provider .priority .user [.«以权益页定场次范围件数力度及名额»]
      (takesPriority := ["一般折扣说明"])]
    (needs := ["一般折扣说明"])

-- 共享 · 用户对应的效果为专享价可共享
def paragraph_4006 : Clause :=
  clause 4006 "3@4006" "d1838397945179fa" [
    express .user .effect .provider [.«专享价可共享»]]

-- 到期 · 会籍到期时，用户对应的效果为不可再参与专享场次
def paragraph_4027 : Clause :=
  clause 4027 "4@4027" "e3593277d003ae51" [
    express .user .effect .provider [.«不可再参与专享场次»] { required := [.«会籍到期»] },
    express .user .effect .provider [.«既有专享价订单不受影响»] { required := [.«会籍到期», .«已下专享订单»] }]

-- 其他 · 用户对应的效果为退换货遵平台规则
def paragraph_4061 : Clause :=
  clause 4061 "5@4061" "aabf204455709c18" [
    express .user .effect .provider [.«退换货遵平台规则»],
    express .provider .effect .user [.«按注意事项处理»]
      { required := [.«黄牛套现等异常»] }]
    (needs := ["平台正常交易规则"])

-- 急送 · 会籍有效且同等条件时，平台对应的效果为主卡每会籍月四次每名家庭成员两次自动下发
def paragraph_4121 : Clause :=
  clause 4121 "1@4121" "d5447d518097b900" [
    express .provider .effect .user [.«主卡每会籍月四次每名家庭成员两次自动下发»] { required := [.«会籍有效», .«同等条件»] },
    express .group .effect .provider [.«调整并行配送量加速配送»] { required := [.«匹配急送»] },
    express .provider .effect .user [.«急送超时不赔付»] { required := [.«使用一对一急送», .«配送超时»] }]

-- 使用 · 下列分地域、订单、匹配和次数
def paragraph_4307 : Clause :=
  clause 4307 "2@4307" "f739ad0ed4886df9" [] (reason := "下列分地域、订单、匹配和次数")

-- 地域 · 用户对应的效果为限平台指定城市用急送
def paragraph_4316 : Clause :=
  clause 4316 "2(1)@4316" "2165aeabab0c3cc4" [
    express .user .effect .provider [.«限平台指定城市用急送»]] (sources := [4307]) (needs := ["平台页面"])

-- 类型 · 用户对应的效果为仅即时配送即刻单且暂不支持预约单
def paragraph_4342 : Clause :=
  clause 4342 "2(2)@4342" "3c7c9ba61aa197a4" [
    express .user .effect .provider [.«仅即时配送即刻单且暂不支持预约单»]] (sources := [4307])

-- 匹配 · 符合急送条件时，平台对应的效果为自动匹配无需手选
def paragraph_4384 : Clause :=
  clause 4384 "2(3)@4384" "516ea0ea9123b43b" [
    express .provider .effect .user [.«自动匹配无需手选»] { required := [.«符合急送条件»] }] (sources := [4307])

-- 月末 · 会籍月到期时，平台对应的效果为清零未用急送次数
def paragraph_4410 : Clause :=
  clause 4410 "2(4)@4410" "85a52bb9dfb1a780" [
    express .provider .effect .user [.«清零未用急送次数»] { required := [.«会籍月到期»] }] (sources := [4307])

-- 退还 · 先列配送超时，后列单方原因免责与无须退次数
def paragraph_4436 : Clause :=
  clause 4436 "3@4436" "46f3d3505371a232" [] (reason := "先列配送超时，后列单方原因免责与无须退次数")

-- 超时 · 使用一对一急送且配送超时时，平台应一工作日内退急送次数
def paragraph_4446 : Clause :=
  clause 4446 "3(1)@4446" "5cc559c18768964a" [
    express .provider .duty .user [.«一工作日内退急送次数»]
      { required := [.«使用一对一急送», .«配送超时»] }] (sources := [4436])

-- 单方 · 仅用户原因导致迟延或无法送达时，平台声明免于承担延误或无法送达责任
def paragraph_4480 : Clause :=
  clause 4480 "3(2)@4480" "72aa3a38c3a42c23" [
    express .provider .disclaimer .user [.«延误或无法送达责任»] { required := [.«仅用户原因导致迟延或无法送达»] },
    express .provider .noDuty .user [.«退款赔付或退还急送次数»]
      { required := [.«仅用户原因导致迟延或无法送达»] }] (sources := [4436])

-- 地址 · 单方更换错填地址失联无人收或拒收等导致延误或无法送达时，平台无须退款赔付或退还急送次数
def paragraph_4550 : Clause :=
  clause 4550 "①" "1c1251ad080edfa2" [
    express .provider .noDuty .user [.«退款赔付或退还急送次数»]
      { required := [.«单方更换错填地址失联无人收或拒收等导致延误或无法送达»] }] (sources := [4480])

-- 禁入 · 地址处禁止骑手入内致延误或无法送达时，平台无须退款赔付或退还急送次数
def paragraph_4599 : Clause :=
  clause 4599 "②" "618b23516ee365ce" [
    express .provider .noDuty .user [.«退款赔付或退还急送次数»]
      { required := [.«地址处禁止骑手入内致延误或无法送达»] }] (sources := [4480])

-- 其他 · 其他用户原因致延误或无法送达时，平台无须退款赔付或退还急送次数
def paragraph_4631 : Clause :=
  clause 4631 "③" "6b5c778417f6a184" [
    express .provider .noDuty .user [.«退款赔付或退还急送次数»]
      { required := [.«其他用户原因致延误或无法送达»] }] (sources := [4480])

-- 家庭 · 用户对应的效果为急送可共享且各账户次数按说明
def paragraph_4655 : Clause :=
  clause 4655 "4@4655" "26c7310807111387" [
    express .user .effect .provider [.«急送可共享且各账户次数按说明»]] (sources := [4121])

-- 期限 · 会籍到期时，平台对应的效果为清零未用急送次数
def paragraph_4700 : Clause :=
  clause 4700 "5@4700" "a8716014a0a04392" [
    express .provider .effect .user [.«清零未用急送次数»] { required := [.«会籍到期»] }]

-- 顺丰 · 会籍有效时，平台对应的效果为每会籍月主卡成员自动获顺丰发货权益
def paragraph_4739 : Clause :=
  clause 4739 "1@4739" "9d8508a38927951f" [
    express .provider .effect .user [.«每会籍月主卡成员自动获顺丰发货权益»] { required := [.«会籍有效»] },
    express .user .effect .provider [.«仅用于自营药品快递订单»],
    express .provider .priority .user [.«按页面定药品及次数»]
      (takesPriority := ["概括配置"])]
    (needs := ["概括配置"])

-- 使用 · 以下按费用、范围和月结分列
def paragraph_4873 : Clause :=
  clause 4873 "2@4873" "f739ad0ed4886df9" [] (reason := "以下按费用、范围和月结分列")

-- 运费 · 使用顺丰权益且商品包邮时，平台对应的效果为直接升级顺丰无额外运费
def paragraph_4882 : Clause :=
  clause 4882 "2(1)@4882" "e91db8f277811699" [
    express .provider .effect .user [.«直接升级顺丰无额外运费»] { required := [.«使用顺丰权益», .«商品包邮»] },
    express .user .duty .provider [.«先付基础运费及附加费»]
      { required := [.«使用顺丰权益»],
        alternatives := [.«商品不包邮», .«存在其他附加费»] },
    express .provider .effect .user [.«升级顺丰»]
      { required := [.«使用顺丰权益», .«已付所需运费及附加费»] }] (sources := [4873])

-- 范围 · 平台适用顺序为按页面确定适用商品店铺
def paragraph_4982 : Clause :=
  clause 4982 "2(2)@4982" "a11f748ad4732de7" [
    express .provider .priority .user [.«按页面确定适用商品店铺»]
      (takesPriority := ["一般适用范围"])] (sources := [4873])
    (needs := ["一般适用范围"])

-- 月末 · 月末尚有顺丰次数时，平台对应的效果为次月清零未用顺丰次数不结转
def paragraph_5003 : Clause :=
  clause 5003 "2(3)@5003" "8adb76f13673cca5" [
    express .provider .effect .user [.«次月清零未用顺丰次数不结转»]
      { required := [.«月末尚有顺丰次数»] }] (sources := [4873])

-- 退还 · 顺丰订单全额退款且非会员原因时，平台应一工作日内退顺丰次数
def paragraph_5042 : Clause :=
  clause 5042 "3@5042" "ba25653a37f82ab2" [
    express .provider .duty .user [.«一工作日内退顺丰次数»] { required := [.«顺丰订单全额退款», .«非会员原因»] }]

-- 共享 · 用户对应的效果为顺丰发货可共享且共用月次数
def paragraph_5087 : Clause :=
  clause 5087 "4@5087" "b61c2aab4eae3136" [
    express .user .effect .provider [.«顺丰发货可共享且共用月次数»]]

-- 到期 · 会籍到期时，平台对应的效果为清零未用顺丰次数
def paragraph_5126 : Clause :=
  clause 5126 "5@5126" "727ee8d39ea173b5" [
    express .provider .effect .user [.«清零未用顺丰次数»] { required := [.«会籍到期»] }]

-- 到家 · 会籍有效且付费年卡时，用户可主卡和家庭合计享一次医护到家
def paragraph_5161 : Clause :=
  clause 5161 "1@5161" "859fbb521da49dde" [
    express .user .permission .provider [.«主卡和家庭合计享一次医护到家»] { required := [.«会籍有效», .«付费年卡»] },
    express .provider .priority .user [.«依权益页定清单资格及次数»]
      (takesPriority := ["概括服务说明"])]
    (needs := ["概括服务说明"])

-- 预约 · 用户应经权益页领取预约
def paragraph_5240 : Clause :=
  clause 5240 "2@5240" "d3c9780336d575e7" [
    express .user .duty .provider [.«经权益页领取预约»],
    express .user .ban .provider [.«单账户重复领取医护到家»],
    express .provider .priority .user [.«依页面定城市及档期»] (takesPriority := ["一般范围"]),
    express .user .effect .provider [.«领取预约受每日数量限制»],
    express .user .advice .provider [.«次日领取后预约»] { required := [.«当日已满»] }] (needs := ["一般范围"])

-- 服务 · 第三方应具执业资质并依法提供服务、由合资格检测机构出具报告
def paragraph_5329 : Clause :=
  clause 5329 "3@5329" "d480a35538a3e17b" [
    express .external .duty .provider [.«具执业资质并依法提供服务», .«由合资格检测机构出具报告»],
    express .user .effect .provider [.«报告仅供健康管理参考»]]

-- 共享 · 用户对应的效果为医护到家可共享且共用次数
def paragraph_5394 : Clause :=
  clause 5394 "4@5394" "581648177708c34a" [
    express .user .effect .provider [.«医护到家可共享且共用次数»]]

-- 期限 · 用户对应的效果为医护到家领取起三十日有效
def paragraph_5433 : Clause :=
  clause 5433 "5@5433" "859ba5b0c32503cd" [
    express .user .effect .provider [.«医护到家领取起三十日有效»],
    express .user .advice .provider [.«在期限内使用»] { required := [.«已预约»] },
    express .user .effect .provider [.«失效且不能重新领取»] { required := [.«医护到家超期未用»] }]

-- 主体 · 第三方对应的效果为有资格第三方提供到家服务
def paragraph_5490 : Clause :=
  clause 5490 "6@5490" "dd6640d874b34242" [
    express .external .effect .user [.«有资格第三方提供到家服务»],
    express .provider .priority .user [.«按服务协议及法律确定医疗责任»]
      (takesPriority := ["一般服务描述"])]
    (needs := ["一般服务描述", "第三方服务协议"])

-- 到店 · 会籍有效且主卡或家庭成员账户且指定城市及门店时，用户可兑换到店服务
def paragraph_5547 : Clause :=
  clause 5547 "1@5547" "e6a914c4855c0a28" [
    express .user .permission .provider [.«兑换到店服务»]
      { required := [.«会籍有效», .«主卡或家庭成员账户», .«指定城市及门店»] },
    express .provider .priority .user [.«以权益页和下单列表定范围及资格次数»] (takesPriority := ["概括服务说明"]),
    express .provider .effect .user [.«不补发或退差价»]
      { required := [.«所在城市无门店», .«已下单并取得核销码»] }]
    (needs := ["概括服务说明"])

-- 选择 · 用户应通过页面领取下单时选择实际门店
def paragraph_5698 : Clause :=
  clause 5698 "2@5698" "7a13cc8a8d5b0687" [
    express .user .duty .provider [.«通过页面领取下单时选择实际门店»],
    express .provider .effect .user [.«生成仅限所选门店的不可改二维码»] { required := [.«提交到店订单成功»] }]

-- 预约 · 用户被建议到店前与门店预约确认
def paragraph_5775 : Clause :=
  clause 5775 "3@5775" "2220a35cdf44f499" [
    express .user .advice .provider [.«到店前与门店预约确认»],
    express .user .effect .provider [.«依实际排期热门时段先约先得»],
    express .user .effect .provider [.«视为已用且不补发退还折现»]
      { required := [.«致权益无法履约»],
        alternatives := [.«未按预约到店», .«自行放弃»],
        excluded := [.«门店原因无法接待»] }]

-- 升级 · 免费升级年卡时，用户可继续用未用到店权益
def paragraph_5900 : Clause :=
  clause 5900 "4@5900" "29a3733d99777a83" [
    express .user .permission .provider [.«继续用未用到店权益»] { required := [.«免费升级年卡»] },
    express .provider .effect .user [.«已用服务不重复发»] { required := [.«免费升级年卡»] }]

-- 共享 · 用户对应的效果为到店服务可共享、每会员单服务限一次
def paragraph_5962 : Clause :=
  clause 5962 "5@5962" "c5a366bd1544abbd" [
    express .user .effect .provider [.«到店服务可共享», .«每会员单服务限一次»],
    express .provider .effect .user [.«按同一会员认定»] { alternatives := [.«同淘宝账号», .«同手机号», .«同身份证号»] },
    express .user .effect .provider [.«多号或家庭超领部分不可用»] { required := [.«超额领取»] }]

-- 期限 · 用户对应的效果为到店权益自领取起九十日有效
def paragraph_6047 : Clause :=
  clause 6047 "6@6047" "6712e392bf069d13" [
    express .user .effect .provider [.«到店权益自领取起九十日有效»],
    express .provider .effect .user [.«过期未核销不补发»] { required := [.«到店超期未核销»] },
    express .user .effect .provider [.«到期后不得新领到店权益»] { required := [.«会籍到期»] },
    express .user .permission .provider [.«继续使用到店权益»]
      { required := [.«会籍到期», .«已领取到店权益», .«到店领取九十日内»] }]

-- 提供 · 第三方对应的效果为合作医疗机构提供到店服务
def paragraph_6108 : Clause :=
  clause 6108 "7" "9795687149641f94" [
    express .external .effect .user [.«合作医疗机构提供到店服务»],
    express .provider .priority .user [.«机构资质依页面且争议依双方协议及法规»]
      (takesPriority := ["一般服务说明"])]
    (needs := ["一般服务说明", "合作医疗机构服务协议"])

-- 问诊 · 会籍有效且主卡账户时，用户可使用阿福问诊
def paragraph_6168 : Clause :=
  clause 6168 "1@6168" "8bda8e61f7cf4e58" [
    express .user .permission .provider [.«使用阿福问诊»] { required := [.«会籍有效», .«主卡账户»] },
    express .provider .priority .user [.«以权益页定清单资格次数方式退还»]
      (takesPriority := ["一般说明"])]
    (needs := ["一般说明"])

-- 期限 · 用户对应的效果为问诊权益与会籍同效期
def paragraph_6253 : Clause :=
  clause 6253 "2@6253" "530a4fa9bf043bca" [
    express .user .effect .provider [.«问诊权益与会籍同效期»],
    express .user .effect .provider [.«到期不得再用问诊»] { required := [.«会籍到期»] }]

-- 秩序 · 用户应依公平诚信取得使用权益
def paragraph_6298 : Clause :=
  clause 6298 "1@6298" "e6eb0c2bc981b756" [
    express .user .duty .provider [.«依公平诚信取得使用权益»],
    express .user .ban .provider [.«损害阿里健康或其他用户权益»]]

-- 活动 · 用户不得不正当或违反诚信参与活动及作弊刷权益
def paragraph_6367 : Clause :=
  clause 6367 "1(1)" "40c2ac7a7433b808" [
    express .user .ban .provider [.«不正当或违反诚信参与活动及作弊刷权益»]] (sources := [6298])

-- 交易 · 用户不得不正当或违反诚信交易含虚假批量订单及套取优惠报销
def paragraph_6462 : Clause :=
  clause 6462 "1(2)" "efd53e5898aa95d5" [
    express .user .ban .provider [.«不正当或违反诚信交易含虚假批量订单及套取优惠报销»]] (sources := [6298])

-- 目的 · 用户不得超出个人家庭合理消费、利用权益或共享为他人获物获利
def paragraph_6570 : Clause :=
  clause 6570 "1(3)" "e2e59d56be265e40" [
    express .user .ban .provider [.«超出个人家庭合理消费», .«利用权益或共享为他人获物获利»]] (sources := [6298])

-- 退货 · 欠缺交易意愿时，用户不得恶购退货多次退款或重复退换等
def paragraph_6620 : Clause :=
  clause 6620 "1(4)" "a0951de61aeb237a" [
    express .user .ban .provider [.«恶购退货多次退款或重复退换等»]
      { required := [.«欠缺交易意愿»] }] (sources := [6298])

-- 多号 · 用户不得售卖转让出借会员权益、短期异常频率消耗、同一会员多账号获取或使用权益
def paragraph_6680 : Clause :=
  clause 6680 "1(5)" "9d74eb95c30ce890" [
    express .user .ban .provider [.«售卖转让出借会员权益», .«短期异常频率消耗», .«同一会员多账号获取或使用权益»],
    express .provider .effect .user [.«按同一会员认定»]
      { alternatives := [.«账户支付收货联系方式网络日志订单等任一信息相同相似», .«批量标记分析多项相同相似»] }] (sources := [6298])

-- 身份 · 用户不得使用虚假冒用身份或健康信息、借他人处方医保凭证等获取药品权益
def paragraph_6902 : Clause :=
  clause 6902 "1(6)" "020e2fa074391a93" [
    express .user .ban .provider [.«使用虚假冒用身份或健康信息», .«借他人处方医保凭证等获取药品权益»]] (sources := [6298])

-- 系统 · 用户不得恶意攻击入侵逆向工程、自动化批量取用权益干扰运营
def paragraph_6964 : Clause :=
  clause 6964 "1(7)" "8546f62e9108c687" [
    express .user .ban .provider [.«恶意攻击入侵逆向工程», .«自动化批量取用权益干扰运营»]] (sources := [6298])

-- 其他 · 用户不得其他违反公平诚信和平台规则行为
def paragraph_7035 : Clause :=
  clause 7035 "1(8)" "6ef8269c811b0af1" [
    express .user .ban .provider [.«其他违反公平诚信和平台规则行为»]] (sources := [6298])

-- 认定 · 平台有权以风控综合评估不当行为、综合注册登录交易惯例和常识等
def paragraph_7064 : Clause :=
  clause 7064 "2@7064" "337f28f809cad90b" [
    express .provider .power .user [.«以风控综合评估不当行为», .«综合注册登录交易惯例和常识等»],
    express .provider .power .user [.«采取一项或多项处理»] { required := [.«合理判定现在或曾有不当行为»] }]

-- 资格 · 合理判定现在或曾有不当行为时，平台有权取消申请开通资格
def paragraph_7212 : Clause :=
  clause 7212 "2(1)@7212" "efaa0b8f8041f4bf" [
    express .provider .power .user [.«取消申请开通资格»]
      { required := [.«合理判定现在或曾有不当行为»] }] (sources := [7064])

-- 暂停 · 合理判定现在或曾有不当行为时，平台有权终止或中止已开通会员服务
def paragraph_7236 : Clause :=
  clause 7236 "2(2)@7236" "e3f313892f27cf63" [
    express .provider .power .user [.«终止或中止已开通会员服务»]
      { required := [.«合理判定现在或曾有不当行为»] }] (sources := [7064])

-- 撤回 · 合理判定现在或曾有不当行为时，平台有权取消撤回已获或已用权益含撤销相关交易
def paragraph_7261 : Clause :=
  clause 7261 "2(3)@7261" "ffa5b40d31088524" [
    express .provider .power .user [.«取消撤回已获或已用权益含撤销相关交易»]
      { required := [.«合理判定现在或曾有不当行为»] }] (sources := [7064])

-- 连带影响 · 因不当行为已采取处理时，平台对应的效果为不退已付会费
def paragraph_7306 : Clause :=
  clause 7306 "2@7306" "fabff093526ee95f" [
    express .provider .effect .user [.«不退已付会费»] { required := [.«因不当行为已采取处理»] },
    express .provider .noDuty .user [.«赔偿或补偿»] { required := [.«因不当行为已采取处理»] },
    express .provider .power .user [.«对成员共享资格或家庭账户采取相同措施»] { required := [.«家庭成员有不当行为»] },
    express .user .liability .provider [.«赔偿含优惠补贴积分及合理维权费在内全部损失»] { required := [.«不当行为致损»] },
    express .provider .power .user [.«依法举报或报案»] { required := [.«涉嫌违法犯罪»] }]

-- 事变 · 已提前公示，不可抗力或情势变更时，平台对应的效果为临时中止或终止会员服务权益
def paragraph_7510 : Clause :=
  clause 7510 "3@7510" "f05d42e465737c1d" [
    express .provider .effect .user [.«临时中止或终止会员服务权益»]
      { required := [.«已提前公示»],
        alternatives := [.«不可抗力», .«情势变更»] },
    express .provider .power .user [.«依法主张免责»]
      { required := [.«已提前公示»],
        alternatives := [.«不可抗力», .«情势变更»] }]

-- 更新 · 平台对应的效果为持续汰换升级权益
def paragraph_7636 : Clause :=
  clause 7636 "4@7636" "8d784939f0c4946a" [
    express .provider .effect .user [.«持续汰换升级权益»],
    express .provider .power .user [.«随内容变化调整本规则»] { required := [.«在法律允许范围内»] },
    express .provider .duty .user [.«在全家卡规则处公布或及时适当通知»] { required := [.«调整本规则»] },
    express .provider .priority .user [.«页面和实际第三方规则为准»]
      { required := [.«本规则未明确部分权益»] }
      (takesPriority := ["一般规则"]),
    express .user .duty .provider [.«使用前了解联名内容及取得使用规则»] { required := [.«获取或使用联名权益»] },
    express .provider .disclaimer .user [.«第三方会员服务或商品»]
      { alternatives := [.«购买联合会员», .«购全家卡获得第三方会员»] },
    express .external .effect .user [.«执行解释自身权益使用收费规则»] { required := [.«第三方会员服务»] },
    express .user .permission .external [.«到第三方查询规则»]] (needs := ["一般规则", "页面及第三方规则"])

-- 失效 · 会籍到期或违规取消会员或暂停或终止会员或其他失去会员身份时，用户对应的效果为会员权益同步失效
def paragraph_8001 : Clause :=
  clause 8001 "5@8001" "9f6fd7b2f72da82a" [
    express .user .effect .provider [.«会员权益同步失效»]
      { alternatives := [.«会籍到期», .«违规取消会员», .«暂停或终止会员», .«其他失去会员身份»] }]

-- 关联 · 获取使用全家卡权益时，用户应遵守淘宝及闪购用户协议
def paragraph_8089 : Clause :=
  clause 8089 "6@8089" "8a6bb5cb314110aa" [
    express .user .duty .provider [.«遵守淘宝及闪购用户协议»] { required := [.«获取使用全家卡权益»] },
    express .group .power .user [.«依协议规则处理»]
      { alternatives := [.«未遵守关联协议», .«违反平台其他规则»] }]
    (needs := ["淘宝平台服务协议@T", "淘宝闪购用户服务协议@ASG"])

-- 咨询 · 有疑问时，用户被建议通过全家卡客服页咨询
def paragraph_8183 : Clause :=
  clause 8183 "7@8183" "fe533130e06449dc" [
    express .user .advice .provider [.«通过全家卡客服页咨询»] { required := [.«有疑问»] }]

def agreement : Agreement where
  version := "alibaba-alihealth-benefits-cn-97701617b8c0b8cb"
  operator := "阿里健康（全家卡权益提供者按用户协议第1.3条识别，三方另计）"
  clauses := [
    paragraph_67, paragraph_345, paragraph_403, paragraph_484,
    paragraph_534, paragraph_617, paragraph_679, paragraph_796,
    paragraph_906, paragraph_1112, paragraph_1204, paragraph_1245,
    paragraph_1351, paragraph_1403, paragraph_1471, paragraph_1474,
    paragraph_1477, paragraph_1484, paragraph_1490, paragraph_1495,
    paragraph_1500, paragraph_1506, paragraph_1508, paragraph_1510,
    paragraph_1514, paragraph_1519, paragraph_1521, paragraph_1523,
    paragraph_1527, paragraph_1536, paragraph_1538, paragraph_1540,
    paragraph_1544, paragraph_1552, paragraph_1554, paragraph_1556,
    paragraph_1560, paragraph_1566, paragraph_1568, paragraph_1570,
    paragraph_1572, paragraph_1579, paragraph_1585, paragraph_1587,
    paragraph_1589, paragraph_1593, paragraph_1600, paragraph_1602,
    paragraph_1604, paragraph_1606, paragraph_1613, paragraph_1618,
    paragraph_1620, paragraph_1622, paragraph_1626, paragraph_1631,
    paragraph_1633, paragraph_1635, paragraph_1639, paragraph_1644,
    paragraph_1646, paragraph_1648, paragraph_1663, paragraph_1714,
    paragraph_1763, paragraph_1837, paragraph_1919, paragraph_1928,
    paragraph_2046, paragraph_2155, paragraph_2232, paragraph_2277,
    paragraph_2286, paragraph_2334, paragraph_2400, paragraph_2455,
    paragraph_2561, paragraph_2643, paragraph_2690, paragraph_2847,
    paragraph_2912, paragraph_2978, paragraph_3055, paragraph_3115,
    paragraph_3161, paragraph_3211, paragraph_3270, paragraph_3414,
    paragraph_3477, paragraph_3529, paragraph_3573, paragraph_3642,
    paragraph_3724, paragraph_3784, paragraph_3891, paragraph_3959,
    paragraph_4006, paragraph_4027, paragraph_4061, paragraph_4121,
    paragraph_4307, paragraph_4316, paragraph_4342, paragraph_4384,
    paragraph_4410, paragraph_4436, paragraph_4446, paragraph_4480,
    paragraph_4550, paragraph_4599, paragraph_4631, paragraph_4655,
    paragraph_4700, paragraph_4739, paragraph_4873, paragraph_4882,
    paragraph_4982, paragraph_5003, paragraph_5042, paragraph_5087,
    paragraph_5126, paragraph_5161, paragraph_5240, paragraph_5329,
    paragraph_5394, paragraph_5433, paragraph_5490, paragraph_5547,
    paragraph_5698, paragraph_5775, paragraph_5900, paragraph_5962,
    paragraph_6047, paragraph_6108, paragraph_6168, paragraph_6253,
    paragraph_6298, paragraph_6367, paragraph_6462, paragraph_6570,
    paragraph_6620, paragraph_6680, paragraph_6902, paragraph_6964,
    paragraph_7035, paragraph_7064, paragraph_7212, paragraph_7236,
    paragraph_7261, paragraph_7306, paragraph_7510, paragraph_7636,
    paragraph_8001, paragraph_8089, paragraph_8183]

end Lean4Terms.Corporations.Alibaba.AliHealth.CN.Benefits.Effective20261030H97701617
