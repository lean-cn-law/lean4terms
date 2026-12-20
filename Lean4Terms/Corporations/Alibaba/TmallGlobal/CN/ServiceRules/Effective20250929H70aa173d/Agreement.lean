import Lean4Terms.Domains.Terms.Agreement

namespace Lean4Terms.Corporations.Alibaba.TmallGlobal.CN.ServiceRules.Effective20250929H70aa173d

open Lean4Terms.Agreements

-- 栏目 · 网页顶部另见2024年9月29日时间，不替代条内明确的公示与生效日期
def paragraph_267 : Clause :=
  clause 267 "@267" "9f71a6ca6dc30f8b" [] (reason := "网页顶部另见2024年9月29日时间，不替代条内明确的公示与生效日期")

-- 施行 · 双方对应的效果为二〇二五年九月二十二日公示九月二十九日生效执行
def paragraph_284 : Clause :=
  clause 284 "@284" "499616955e37ad93" [
    express .parties .effect .provider [.«二〇二五年九月二十二日公示九月二十九日生效执行»]]

-- 中文范围 · 用户应仔细阅读并遵守服务规则
def paragraph_324 : Clause :=
  clause 324 "第一条" "3a15577b51db9958" [
    express .user .duty .provider [.«仔细阅读并遵守服务规则»],
    express .parties .effect .provider [.«为用户与商户两份协议的同效补充», .«适用天猫国际网站电子市场交易交流工具服务»]]
    (needs := ["天猫国际网站用户协议@ATX", "天猫国际商户服务协议"])

-- 英文范围 · 用户应仔细阅读并遵守服务规则
def paragraph_543 : Clause :=
  clause 543 "@543" "ff52bb46c419930f" [
    express .user .duty .provider [.«仔细阅读并遵守服务规则»]] (needs := ["天猫国际网站用户协议@ATX", "天猫国际商户服务协议"])

-- 英文补充 · 双方对应的效果为为用户与商户两份协议的同效补充、适用天猫国际网站电子市场交易交流工具服务
def paragraph_869 : Clause :=
  clause 869 "@869" "a5ddd63ff6a0e8c1" [
    express .parties .effect .provider [.«为用户与商户两份协议的同效补充», .«适用天猫国际网站电子市场交易交流工具服务»]]
    (needs := ["天猫国际网站用户协议@ATX", "天猫国际商户服务协议"])

-- 中文接受 · 进入网站且使用服务时，用户对应的效果为视为已读理解并接受
def paragraph_1334 : Clause :=
  clause 1334 "(一)" "a0b7627b58c71008" [
    express .user .effect .provider [.«视为已读理解并接受»] { required := [.«进入网站», .«使用服务»] }]

-- 英文接受 · 进入网站且使用服务时，用户对应的效果为视为已读理解并接受
def paragraph_1384 : Clause :=
  clause 1384 "@1384" "f0dc784619b94039" [
    express .user .effect .provider [.«视为已读理解并接受»] { required := [.«进入网站», .«使用服务»] }]

-- 中文构成 · 双方对应的效果为并入所提协议规则及已发或将发规则规范标准且同效
def paragraph_1552 : Clause :=
  clause 1552 "(二)" "c5daebc572a1a928" [
    express .parties .effect .provider [.«并入所提协议规则及已发或将发规则规范标准且同效»]] (needs := ["其他协议与规则规范标准"])

-- 英文构成 · 双方对应的效果为并入所提协议规则及已发或将发规则规范标准且同效
def paragraph_1649 : Clause :=
  clause 1649 "@1649" "61a0e76f91c2d0a1" [
    express .parties .effect .provider [.«并入所提协议规则及已发或将发规则规范标准且同效»]] (needs := ["其他协议与规则规范标准"])

-- 中文修订 · 平台有权按业务需要酌改任一条款
def paragraph_2013 : Clause :=
  clause 2013 "(三)" "31e111d071915966" [
    express .provider .power .user [.«按业务需要酌改任一条款»],
    express .provider .duty .user [.«网站公告更新»] { required := [.«条款修订»] },
    express .provider .effect .user [.«不单独通知»] { required := [.«条款修订»] },
    express .parties .effect .provider [.«公布即生效»] { required := [.«网站公布修订»] },
    express .user .duty .provider [.«立即停止使用»] { required := [.«不同意修订»] },
    express .user .effect .provider [.«视为接受修订»] { required := [.«修订后继续使用»] },
    express .provider .priority .user [.«最新条款优先»]
      { required := [.«用户与公司发生争议»] }
      (takesPriority := ["本规则旧条款"])]
    (needs := ["本规则旧条款"])

-- 英文修订 · 平台有权按业务需要修改任一条款
def paragraph_2153 : Clause :=
  clause 2153 "@2153" "ac480db4d026a394" [
    express .provider .power .user [.«按业务需要修改任一条款»],
    express .provider .duty .user [.«网站公布修订重述»] { required := [.«条款修订»] },
    express .provider .effect .user [.«不单独通知»] { required := [.«条款修订»] },
    express .user .duty .provider [.«立即停止使用»] { required := [.«不同意修订»] },
    express .user .effect .provider [.«视为接受修订»] { required := [.«修订后继续使用»] },
    express .provider .priority .user [.«最新条款优先»]
      { required := [.«用户与公司发生争议»] }
      (takesPriority := ["本规则旧条款"])]
    (needs := ["本规则旧条款"])

-- 中文违法 · 用户应遵守相关国家地区法律法规规章等
def paragraph_2637 : Clause :=
  clause 2637 "(四)" "de9f82cc791b3b25" [
    express .user .duty .provider [.«遵守相关国家地区法律法规规章等»],
    express .parties .effect .provider [.«适用本规则处理»] { required := [.«涉嫌违法违规», .«本规则有规定»] },
    express .provider .power .user [.«酌情处理涉嫌违法违规»]
      { required := [.«涉嫌违法违规»],
        excluded := [.«本规则有规定»] },
    express .user .effect .provider [.«不免用户法律责任»] { required := [.«已依此处理»] }]

-- 英文违法 · 用户应遵守相关国家地区法律法规规章等
def paragraph_2762 : Clause :=
  clause 2762 "@2762" "0cf8c942439cca2e" [
    express .user .duty .provider [.«遵守相关国家地区法律法规规章等»],
    express .parties .effect .provider [.«适用本规则处理»] { required := [.«涉嫌违法违规», .«本规则有规定»] },
    express .provider .power .user [.«酌情处理涉嫌违法违规»]
      { required := [.«涉嫌违法违规»],
        excluded := [.«本规则有规定»] },
    express .user .effect .provider [.«不免用户法律责任»] { required := [.«已依此处理»] }]

-- 中文分站 · 平台对应的效果为区分天猫国际域名与淘宝及天猫域名
def paragraph_3377 : Clause :=
  clause 3377 "第三条.(一)" "4207a3ec9645ef70" [
    express .provider .effect .user [.«区分天猫国际域名与淘宝及天猫域名»]]

-- 英文分站 · 平台对应的效果为区分天猫国际域名与淘宝及天猫域名
def paragraph_3434 : Clause :=
  clause 3434 "@3434" "fe18aefd285fa590" [
    express .provider .effect .user [.«区分天猫国际域名与淘宝及天猫域名»]]

-- 中文用户 · 使用天猫国际网站服务时，用户对应的效果为属本规则用户
def paragraph_3599 : Clause :=
  clause 3599 "第三条.(二)" "871b904c216332c4" [
    express .user .effect .provider [.«属本规则用户»] { required := [.«使用天猫国际网站服务»] }]

-- 英文用户 · 使用天猫国际网站服务时，用户对应的效果为属本规则用户
def paragraph_3619 : Clause :=
  clause 3619 "@3619" "e66a18c8931d7a81" [
    express .user .effect .provider [.«属本规则用户»] { required := [.«使用天猫国际网站服务»] }]

-- 中文会员 · 已完成注册，签用户协议或签商户服务协议时，用户对应的效果为属天猫国际会员
def paragraph_3680 : Clause :=
  clause 3680 "第三条.(三)" "3bd1e418153dfc2b" [
    express .user .effect .provider [.«属天猫国际会员»]
      { required := [.«已完成注册»],
        alternatives := [.«签用户协议», .«签商户服务协议»] }]
    (needs := ["天猫国际网站用户协议@ATX", "天猫国际商户服务协议"])

-- 英文会员 · 已完成注册，签用户协议或签商户服务协议时，用户对应的效果为属天猫国际会员
def paragraph_3733 : Clause :=
  clause 3733 "@3733" "a9bf1f2d09efe98e" [
    express .user .effect .provider [.«属天猫国际会员»]
      { required := [.«已完成注册»],
        alternatives := [.«签用户协议», .«签商户服务协议»] }]
    (needs := ["天猫国际网站用户协议@ATX", "天猫国际商户服务协议"])

-- 中文买家 · 天猫国际会员，站内浏览商品或站内购买商品时，用户对应的效果为属买家
def paragraph_3922 : Clause :=
  clause 3922 "第三条.(四)" "0b0f39de8c64ad60" [
    express .user .effect .provider [.«属买家»]
      { required := [.«天猫国际会员»],
        alternatives := [.«站内浏览商品», .«站内购买商品»] }]

-- 英文买家 · 天猫国际会员，站内浏览商品或站内购买商品时，用户对应的效果为属买家
def paragraph_3949 : Clause :=
  clause 3949 "@3949" "104a40d6d2638d0c" [
    express .user .effect .provider [.«属买家»]
      { required := [.«天猫国际会员»],
        alternatives := [.«站内浏览商品», .«站内购买商品»] }]

-- 中文卖家 · 会员发布商品时，第三方对应的效果为会员发布商品即卖家亦称商家
def paragraph_4037 : Clause :=
  clause 4037 "第三条.(五)" "011043e67c5ca883" [
    express .external .effect .provider [.«会员发布商品即卖家亦称商家»] { required := [.«会员发布商品»] }]

-- 英文卖家 · 会员发布商品时，第三方对应的效果为会员发布商品即卖家亦称商家
def paragraph_4073 : Clause :=
  clause 4073 "@4073" "72b82cd9b4a41ca0" [
    express .external .effect .provider [.«会员发布商品即卖家亦称商家»] { required := [.«会员发布商品»] }]

-- 中文拍下 · 买家点击并确认购买时，用户对应的效果为构成拍下
def paragraph_4191 : Clause :=
  clause 4191 "第三条.(六)" "7c075b6429446607" [
    express .user .effect .provider [.«构成拍下»] { required := [.«买家点击并确认购买»] }]

-- 英文拍下 · 买家点击并确认购买时，用户对应的效果为构成拍下
def paragraph_4218 : Clause :=
  clause 4218 "@4218" "1ad30de7e49ab44e" [
    express .user .effect .provider [.«构成拍下»] { required := [.«买家点击并确认购买»] }]

-- 中文订单 · 同时向单一商家拍下一款或多款时，用户对应的效果为构成一份订单、每款商品为独立交易
def paragraph_4311 : Clause :=
  clause 4311 "第三条.(七)" "a439300a4753a2a3" [
    express .user .effect .provider [.«构成一份订单», .«每款商品为独立交易»] { required := [.«同时向单一商家拍下一款或多款»] }]

-- 英文订单 · 同时向单一商家拍下一款或多款时，用户对应的效果为构成一份订单、每款商品为独立交易
def paragraph_4364 : Clause :=
  clause 4364 "@4364" "867835c5dbdaeb76" [
    express .user .effect .provider [.«构成一份订单», .«每款商品为独立交易»] { required := [.«同时向单一商家拍下一款或多款»] }]

-- 中文数量 · 第三方对应的效果为发布数量为在售及线上库存款数之和
def paragraph_4548 : Clause :=
  clause 4548 "第三条.(八)" "b8419cbb2010d2cb" [
    express .external .effect .provider [.«发布数量为在售及线上库存款数之和»]]

-- 英文数量 · 第三方对应的效果为发布数量为已售及线上库存总和
def paragraph_4586 : Clause :=
  clause 4586 "@4586" "bd1d03b56303f2d3" [
    express .external .effect .provider [.«发布数量为已售及线上库存总和»]]

-- 中文节点 · 会员违规扣分累计达标被处理时，用户对应的效果为构成节点处理
def paragraph_4727 : Clause :=
  clause 4727 "第三条.(九)" "cbdb05f43f0ad4d7" [
    express .user .effect .provider [.«构成节点处理»] { required := [.«会员违规扣分累计达标被处理»] }]

-- 英文节点 · 会员违规扣分累计达标被处理时，用户对应的效果为构成节点处理
def paragraph_4763 : Clause :=
  clause 4763 "@4763" "2a19000db3386c83" [
    express .user .effect .provider [.«构成节点处理»] { required := [.«会员违规扣分累计达标被处理»] }]

-- 中文店铺 · 第三方对应的效果为招牌分类公告促销广告等模块属装修区
def paragraph_4939 : Clause :=
  clause 4939 "第三条.(十)" "3540a752df94dcae" [
    express .external .effect .provider [.«招牌分类公告促销广告等模块属装修区»]]

-- 英文店铺 · 第三方对应的效果为招牌分类公告促销广告等模块属装修区
def paragraph_4979 : Clause :=
  clause 4979 "@4979" "e4cd7e83594badcf" [
    express .external .effect .provider [.«招牌分类公告促销广告等模块属装修区»]]

-- 中文成交 · 已拍下且成功付款到支付宝时，用户对应的效果为构成成交
def paragraph_5137 : Clause :=
  clause 5137 "第三条.(十一)" "32fee2f0a3f0475f" [
    express .user .effect .provider [.«构成成交»] { required := [.«已拍下», .«成功付款到支付宝»] }]

-- 英文成交 · 已拍下且成功付款到支付宝时，用户对应的效果为构成成交
def paragraph_5168 : Clause :=
  clause 5168 "@5168" "6d6181a8fb398040" [
    express .user .effect .provider [.«构成成交»] { required := [.«已拍下», .«成功付款到支付宝»] }]

-- 中文下架 · 在售转线上仓库时，第三方对应的效果为构成下架
def paragraph_5276 : Clause :=
  clause 5276 "第三条.(十二)" "5259c175ffc7a231" [
    express .external .effect .provider [.«构成下架»] { required := [.«在售转线上仓库»] }]

-- 英文下架 · 在售转线上仓库时，第三方对应的效果为构成下架
def paragraph_5301 : Clause :=
  clause 5301 "@5301" "b9ca2762d37c7257" [
    express .external .effect .provider [.«构成下架»] { required := [.«在售转线上仓库»] }]

-- 中文资格 · 完成注册或以允许方式实际使用时，用户应具完全民事权利能力和相应行为能力
def paragraph_5396 : Clause :=
  clause 5396 "第四条" "d86fc5955b94f04f" [
    express .user .duty .provider [.«具完全民事权利能力和相应行为能力»] { alternatives := [.«完成注册», .«以允许方式实际使用»] },
    express .user .ban .provider [.«使用服务»] { excluded := [.«具备前述资格»] },
    express .user .liability .provider [.«自负后果»] { required := [.«使用服务»], excluded := [.«具备前述资格»] },
    express .provider .power .user [.«注销账号并索偿»] { required := [.«使用服务»], excluded := [.«具备前述资格»] },
    express .user .duty .provider [.«保证有权使其受约束»] { required := [.«代表其他法律主体注册»] }]

-- 英文资格 · 完成注册或以允许方式实际使用时，用户应具完全民事权利能力和相应行为能力
def paragraph_5622 : Clause :=
  clause 5622 "@5622" "9b34e3fe367b6f54" [
    express .user .duty .provider [.«具完全民事权利能力和相应行为能力»] { alternatives := [.«完成注册», .«以允许方式实际使用»] },
    express .user .ban .provider [.«使用服务»] { excluded := [.«具备前述资格»] },
    express .user .liability .provider [.«自负后果»] { required := [.«使用服务»], excluded := [.«具备前述资格»] },
    express .provider .power .user [.«注销账号并索偿»] { required := [.«使用服务»], excluded := [.«具备前述资格»] },
    express .user .duty .provider [.«保证有权使其受约束»] { required := [.«代表其他法律主体注册»] }]

-- 中文账号 · 买家完成激活流程且授权成功时，用户可免注册以淘宝账号登录天猫国际
def paragraph_6397 : Clause :=
  clause 6397 "第五条" "9fff46488a1be07b" [
    express .user .permission .provider [.«免注册以淘宝账号登录天猫国际»] { required := [.«买家完成激活流程», .«授权成功»] },
    express .provider .permission .group [.«向全部阿里网站披露账号信息以便使用服务»] { required := [.«授权成功»] },
    express .group .permission .user [.«使用所披露账号信息以便使用服务»]
      { required := [.«授权成功»] }]
    (needs := ["淘宝平台服务协议@T"])

-- 英文账号 · 买家完成激活流程且授权成功时，用户可免注册以淘宝账号登录天猫国际
def paragraph_6569 : Clause :=
  clause 6569 "第五条@6569" "cb787c9beb8ab9e5" [
    express .user .permission .provider [.«免注册以淘宝账号登录天猫国际»] { required := [.«买家完成激活流程», .«授权成功»] },
    express .provider .permission .group [.«向全部阿里网站披露账号信息以便使用服务»] { required := [.«授权成功»] },
    express .group .permission .user [.«使用所披露账号信息以便使用服务»]
      { required := [.«授权成功»] }]
    (needs := ["淘宝平台服务协议@T"])

-- 中文准入 · 商家商品满足当年标准且有效签署商户及附属协议且满足其他合理条件时，第三方可使用卖家服务
def paragraph_7284 : Clause :=
  clause 7284 "(一)@7284" "38a12923384f0c41" [
    express .external .permission .provider [.«使用卖家服务»]
      { required := [.«商家商品满足当年标准», .«有效签署商户及附属协议», .«满足其他合理条件»] }]

-- 英文准入 · 商家商品满足当年标准且有效签署商户及附属协议且满足其他合理条件时，第三方可使用卖家服务
def paragraph_7305 : Clause :=
  clause 7305 "@7305" "61067a263ea90836" [
    express .external .permission .provider [.«使用卖家服务»]
      { required := [.«商家商品满足当年标准», .«有效签署商户及附属协议», .«满足其他合理条件»] }]

-- 中文招商 · 第三方应商品及商家满足当年招商标准
def paragraph_7393 : Clause :=
  clause 7393 "1" "849e5ee2d583b1d5" [
    express .external .duty .provider [.«商品及商家满足当年招商标准»]] (sources := [7284])
    (needs := ["当年天猫国际招商标准"])

-- 英文招商 · 第三方应商品及商家满足当年招商标准
def paragraph_7423 : Clause :=
  clause 7423 "1@7423" "bcf94d014594252a" [
    express .external .duty .provider [.«商品及商家满足当年招商标准»]] (sources := [7305])
    (needs := ["当年天猫国际招商标准"])

-- 中文签约 · 第三方应有效签署商户及附属协议
def paragraph_7523 : Clause :=
  clause 7523 "2" "b3ef45049d4bb346" [
    express .external .duty .provider [.«有效签署商户及附属协议»]] (sources := [7284])
    (needs := ["天猫国际商户服务协议及附属协议"])

-- 英文签约 · 第三方应有效签署商户及附属协议
def paragraph_7554 : Clause :=
  clause 7554 "2@7554" "c93eaf73d6400b8f" [
    express .external .duty .provider [.«有效签署商户及附属协议»]] (sources := [7305])
    (needs := ["天猫国际商户服务协议及附属协议"])

-- 中文条件 · 第三方应满足平台要求的其他合理条件
def paragraph_7676 : Clause :=
  clause 7676 "3" "28709a2773d8d0db" [
    express .external .duty .provider [.«满足平台要求的其他合理条件»]] (sources := [7284])

-- 英文条件 · 第三方应满足平台要求的其他合理条件
def paragraph_7701 : Clause :=
  clause 7701 "3@7701" "1dbcb23dda3127cd" [
    express .external .duty .provider [.«满足平台要求的其他合理条件»]] (sources := [7305])

-- 中文保证 · 以下为商家保证
def paragraph_7820 : Clause :=
  clause 7820 "3.(二)" "43abae05402687e2" [] (reason := "以下为商家保证")

-- 英文保证 · 以下为商家保证
def paragraph_7829 : Clause :=
  clause 7829 "3@7829" "1c89d225def25c2b" [] (reason := "以下为商家保证")

-- 中文直供 · 第三方应保证中国大陆境外直供含港澳台
def paragraph_7855 : Clause :=
  clause 7855 "1@7855" "f81e40e679d7cb45" [
    express .external .duty .provider [.«保证中国大陆境外直供含港澳台»]] (sources := [7820])

-- 英文直供 · 第三方应保证中国大陆境外直供含港澳台
def paragraph_7903 : Clause :=
  clause 7903 "1@7903" "13f723aa7902a6d7" [
    express .external .duty .provider [.«保证中国大陆境外直供含港澳台»]] (sources := [7829])

-- 中文注册 · 第三方应保证注册地中国境外
def paragraph_8097 : Clause :=
  clause 8097 "2@8097" "359ae31c971118a4" [
    express .external .duty .provider [.«保证注册地中国境外»]] (sources := [7820])

-- 英文注册 · 第三方应保证注册地中国大陆境外
def paragraph_8113 : Clause :=
  clause 8113 "2@8113" "12235ae97ef072d2" [
    express .external .duty .provider [.«保证注册地中国大陆境外»]] (sources := [7829])

-- 中文退货 · 第三方应提供当地指定退货地点及正规渠道
def paragraph_8169 : Clause :=
  clause 8169 "3@8169" "f22de96c9bf2b9b8" [
    express .external .duty .user [.«提供当地指定退货地点及正规渠道»],
    express .external .duty .user [.«提供大陆指定退货地点»] { required := [.«销往中国大陆»] },
    express .external .duty .user [.«提供香港指定退货地点»] { required := [.«销往香港»] },
    express .external .duty .user [.«提供台湾指定退货地点»] { required := [.«销往台湾»] }] (sources := [7820])

-- 英文退货 · 第三方应提供当地指定退货地点及正规渠道
def paragraph_8265 : Clause :=
  clause 8265 "3@8265" "42b9a5fa34792f40" [
    express .external .duty .user [.«提供当地指定退货地点及正规渠道»],
    express .external .duty .user [.«提供大陆指定退货地点»] { required := [.«销往中国大陆»] },
    express .external .duty .user [.«提供香港指定退货地点»] { required := [.«销往香港»] },
    express .external .duty .user [.«提供台湾指定退货地点»] { required := [.«销往台湾»] }] (sources := [7829])

-- 中文申报 · 第三方应委托境内工商登记企业办理海关注册如实申报接受监管担连带责任
def paragraph_8668 : Clause :=
  clause 8668 "4" "e46c075c69ff7067" [
    express .external .duty .provider [.«委托境内工商登记企业办理海关注册如实申报接受监管担连带责任»]] (sources := [7820])

-- 英文申报 · 第三方应委托境内工商登记企业办理海关注册如实申报接受监管担连带责任
def paragraph_8731 : Clause :=
  clause 8731 "4@8731" "b888a6bd40c89dd9" [
    express .external .duty .provider [.«委托境内工商登记企业办理海关注册如实申报接受监管担连带责任»]] (sources := [7829])

-- 中文安全 · 用户应保密淘宝账户及天猫国际登录名昵称密码
def paragraph_9073 : Clause :=
  clause 9073 "第七条" "2452b37e171a3c56" [
    express .user .duty .provider [.«保密淘宝账户及天猫国际登录名昵称密码»],
    express .user .liability .provider [.«对凭据下全部活动负责含披露发布提交同意续约购买»] { required := [.«凭据下发生操作»] }]

-- 中文泄露 · 发现账户凭据遭擅用或发现其他违反保密情形时，用户应立即通知并授权同步阿里网站
def paragraph_9190 : Clause :=
  clause 9190 "第七条.(a)" "33c0aaa5db1b9f47" [
    express .user .duty .provider [.«立即通知并授权同步阿里网站»]
      { alternatives := [.«发现账户凭据遭擅用», .«发现其他违反保密情形»] }] (sources := [9073])

-- 中文退出 · 用户应每次结束正确退出
def paragraph_9278 : Clause :=
  clause 9278 "第七条.(b)" "7892824c524fd771" [
    express .user .duty .provider [.«每次结束正确退出»],
    express .provider .disclaimer .user [.«未遵本款损毁»] { required := [.«未遵本款导致损毁»] },
    express .provider .effect .user [.«响应需合理时间»],
    express .provider .disclaimer .user [.«行动前已产生后果»] { required := [.«行动前产生后果»] },
    express .user .ban .provider [.«转让赠与继承淘宝账号密码»] { excluded := [.«法律规定或司法裁定»] },
    express .user .ban .provider [.«转让赠与继承淘宝账号密码»] { excluded := [.«天猫国际同意»] }] (sources := [9073])

-- 英文安全 · 用户应保密淘宝账户及天猫国际登录名昵称密码
def paragraph_9456 : Clause :=
  clause 9456 "第七条@9456" "e4dff890dd52f3dc" [
    express .user .duty .provider [.«保密淘宝账户及天猫国际登录名昵称密码»],
    express .user .liability .provider [.«对凭据下全部活动负责含披露发布提交同意续约购买»] { required := [.«凭据下发生操作»] }]

-- 英文泄露 · 发现账户凭据遭擅用或发现其他违反保密情形时，用户应立即通知并授权同步阿里网站
def paragraph_9938 : Clause :=
  clause 9938 "第七条.(a)@9938" "510bc20dc93e781e" [
    express .user .duty .provider [.«立即通知并授权同步阿里网站»]
      { alternatives := [.«发现账户凭据遭擅用», .«发现其他违反保密情形»] }] (sources := [9456])

-- 英文退出 · 用户应每次结束正确退出
def paragraph_10240 : Clause :=
  clause 10240 "第七条.(b)@10240" "d6f6546d12c9efdc" [
    express .user .duty .provider [.«每次结束正确退出»],
    express .provider .disclaimer .user [.«未遵本款损毁»] { required := [.«未遵本款导致损毁»] },
    express .provider .effect .user [.«响应需合理时间»],
    express .provider .disclaimer .user [.«行动前已产生后果»] { required := [.«行动前产生后果»] },
    express .user .ban .provider [.«转让赠与继承淘宝账号密码»] { excluded := [.«法律规定或司法裁定»] },
    express .user .ban .provider [.«转让赠与继承淘宝账号密码»] { excluded := [.«天猫国际同意»] }] (sources := [9456])

-- 中文清退 · 以下任一事由可清退商户
def paragraph_10931 : Clause :=
  clause 10931 "第八条" "5336569f5d060ba6" [] (reason := "以下任一事由可清退商户")

-- 英文清退 · 以下任一事由可清退商户
def paragraph_10957 : Clause :=
  clause 10957 "第八条@10957" "c31df642d601d221" [] (reason := "以下任一事由可清退商户")

-- 中文招商 · 违反招商标准时，平台有权清退商家
def paragraph_11072 : Clause :=
  clause 11072 "第八条.(一)" "c459f62f7bad7617" [
    express .provider .power .external [.«清退商家»]
      { required := [.«违反招商标准»] }] (sources := [10931])
    (needs := ["天猫国际招商标准"])

-- 英文招商 · 违反招商标准时，平台有权清退商家
def paragraph_11092 : Clause :=
  clause 11092 "第八条(1)" "1b1025381bd66825" [
    express .provider .power .external [.«清退商家»]
      { required := [.«违反招商标准»] }] (sources := [10957])
    (needs := ["天猫国际招商标准"])

-- 中文扣分 · 严重违规扣分达四十八分时，平台有权清退商家
def paragraph_11164 : Clause :=
  clause 11164 "第八条(1).(二)" "01311c48d246f5c5" [
    express .provider .power .external [.«清退商家»]
      { required := [.«严重违规扣分达四十八分»] }] (sources := [10931])

-- 英文扣分 · 严重违规扣分达四十八分时，平台有权清退商家
def paragraph_11180 : Clause :=
  clause 11180 "第八条(2)" "d426df712e5c3db1" [
    express .provider .power .external [.«清退商家»]
      { required := [.«严重违规扣分达四十八分»] }] (sources := [10957])

-- 中文发布 · 第三方应按网站系统流程要求发布商品
def paragraph_11266 : Clause :=
  clause 11266 "第九条" "09e4eac5118fff2e" [
    express .external .duty .provider [.«按网站系统流程要求发布商品»]]

-- 英文发布 · 第三方应按网站系统流程要求发布商品
def paragraph_11296 : Clause :=
  clause 11296 "第九条@11296" "ee2af52a6179b940" [
    express .external .duty .provider [.«按网站系统流程要求发布商品»]]

-- 中文承诺 · 第三方应遵守正品保障跨境直供当地退货等承诺
def paragraph_11418 : Clause :=
  clause 11418 "第十条" "6e54975c77b2bfe1" [
    express .external .duty .provider [.«遵守正品保障跨境直供当地退货等承诺»]] (needs := ["天猫国际服务承诺"])

-- 英文承诺 · 第三方应遵守正品保障跨境直供当地退货等承诺
def paragraph_11467 : Clause :=
  clause 11467 "第十条@11467" "5f31a0036fce59ff" [
    express .external .duty .provider [.«遵守正品保障跨境直供当地退货等承诺»]] (needs := ["天猫国际服务承诺"])

-- 中文命名 · 第三方应会员及店铺名称严格遵守命名规范
def paragraph_11661 : Clause :=
  clause 11661 "第十一条" "563046b8f483f828" [
    express .external .duty .provider [.«会员及店铺名称严格遵守命名规范»]] (needs := ["天猫国际店铺命名规范"])

-- 英文命名 · 第三方应会员及店铺名称严格遵守命名规范
def paragraph_11699 : Clause :=
  clause 11699 "第十一条@11699" "e0717a2b1f7809b0" [
    express .external .duty .provider [.«会员及店铺名称严格遵守命名规范»]] (needs := ["天猫国际店铺命名规范"])

-- 中文出入境 · 用户应遵守相关地区进出口法规并协助配合
def paragraph_11847 : Clause :=
  clause 11847 "第十二条" "94edc91876260167" [
    express .user .duty .provider [.«遵守相关地区进出口法规并协助配合»]]

-- 英文出入境 · 用户应遵守相关地区进出口法规并协助配合
def paragraph_11894 : Clause :=
  clause 11894 "第十二条@11894" "e43bea7dd7cbe93e" [
    express .user .duty .provider [.«遵守相关地区进出口法规并协助配合»]]

-- 中文交易 · 用户应遵守下列交易规定
def paragraph_12119 : Clause :=
  clause 12119 "第十三条" "27177269190530f4" [
    express .user .duty .provider [.«遵守下列交易规定»]]

-- 英文交易 · 用户应遵守下列交易规定
def paragraph_12150 : Clause :=
  clause 12150 "第十三条@12150" "5c18be5b969f153f" [
    express .user .duty .provider [.«遵守下列交易规定»]]

-- 中文流程 · 天猫国际会员时，用户应按系统设置流程交易
def paragraph_12274 : Clause :=
  clause 12274 "第十三条.(一)" "284b4c90bf88f70a" [
    express .user .duty .provider [.«按系统设置流程交易»]
      { required := [.«天猫国际会员»] }] (sources := [12119])
    (needs := ["网站交易流程"])

-- 英文流程 · 天猫国际会员时，用户应按系统设置流程交易
def paragraph_12312 : Clause :=
  clause 12312 "第十三条@12312" "5cd5d417dbcfcba5" [
    express .user .duty .provider [.«按系统设置流程交易»]
      { required := [.«天猫国际会员»] }] (sources := [12150])
    (needs := ["网站交易流程"])

-- 中文关单 · 一小时限制有标识商品承接与全体退款两读，不用英语缺句消去中文
def paragraph_12451 : Clause :=
  clause 12451 "第十三条.(二)" "295196ff975bb422" [
    express .provider .effect .user [.«交易关闭»]
      { alternatives := [.«拍下后二十四小时内未付», .«官网直供拍下两小时内未付», .«付款十五日内因买家未给有效证件或姓名不符无法发货», .«年度个人跨境零售进口超二万六千元无法发货»] },
    express .user .permission .provider [.«申请退款»] { required := [.«商品标一小时可退», .«付款成功后一小时内»] },
    express .provider .effect .user [.«交易关闭»] { required := [.«商品标一小时可退», .«付款成功后一小时内», .«已申请退款»] },
    express .provider .effect .user [.«不支持买家退款»]
      { required := [.«付款一小时后», .«商品标一小时可退»] } (reading := .markedRefunds),
    express .provider .effect .user [.«不支持买家退款»]
      { required := [.«付款一小时后»] } (reading := .allRefunds),
    express .provider .effect .user [.«自动退款并关闭交易», .«不支持缺货赔付»] { required := [.«物流显示寻货失败»] },
    express .provider .effect .user [.«不支持买家退款»] { required := [.«付款后», .«需卖家确认订单», .«物流显示订单已确认»] },
    express .provider .possibility .user [.«支持关闭交易»]
      { required := [.«付款后三百六十五天内未发货», .«实付低于二千元»] }] (sources := [12119])

-- 英文关单 · 拍下后二十四小时内未付或官网直供拍下两小时内未付或付款十五日内因买家未给有效证件或姓名不符无法发货或年度个人跨境零售进口超二万六千元无法发货时，平台对应的效果为交易关闭
def paragraph_12823 : Clause :=
  clause 12823 "第十三条@12823" "8670967b48c10bdd" [
    express .provider .effect .user [.«交易关闭»]
      { alternatives := [.«拍下后二十四小时内未付», .«官网直供拍下两小时内未付», .«付款十五日内因买家未给有效证件或姓名不符无法发货», .«年度个人跨境零售进口超二万六千元无法发货»] },
    express .provider .possibility .user [.«支持关闭交易»]
      { required := [.«付款后三百六十五天内未发货», .«实付低于二千元»] }] (sources := [12150])

-- 中文退款 · 一般退款与电子凭证另列，发货与处理缺一或俱缺分别检验
def paragraph_13669 : Clause :=
  clause 13669 "第十三条.(三)" "b4029a61df8db75b" [
    express .user .permission .provider [.«申请退款»] { required := [.«付款后»] },
    express .provider .duty .user [.«通知支付宝向买家退款»]
      { required := [.«发货前申请退款»],
        alternatives := [.«申请起二十四小时内仍未发货», .«申请起二十四小时内未处理退款»] } (reading := .shipAndHandle),
    express .provider .duty .user [.«通知支付宝向买家退款»]
      { required := [.«发货前申请退款», .«申请起二十四小时内仍未发货», .«申请起二十四小时内未处理退款»] } (reading := .shipOrHandle),
    express .provider .effect .user [.«自动关闭交易»] { required := [.«电子凭证», .«拍下未付款超过两小时»] },
    express .provider .effect .user [.«自动确认收货交易成功»] { required := [.«电子凭证», .«有效期内核销成功满两小时»] },
    express .user .permission .provider [.«发起退款或售后»] { required := [.«电子凭证», .«付款后», .«商家未发货»] },
    express .provider .effect .user [.«自动关闭交易»]
      { required := [.«电子凭证», .«付款后», .«商家未发货», .«售后或退款申请二十四小时未处理»] },
    express .external .duty .user [.«向买家赔付违约金»] { required := [.«付款后», .«订单未符发货原则且超期仍未发货»] },
    express .provider .effect .user [.«自动退款并关闭交易»]
      { required := [.«付款后», .«订单未符发货原则且超期仍未发货»] }] (sources := [12119])
    (needs := ["发货原则"])

-- 英文退款 · 英文凭证段有重复，前段另列两小时不发货，后段改指买家不符规则
def paragraph_13919 : Clause :=
  clause 13919 "第十三条.III" "8b0f1880ce7e451b" [
    express .user .permission .provider [.«申请退款»] { required := [.«付款后»] },
    express .provider .duty .user [.«经支付宝向买家退款»]
      { required := [.«发货前申请退款»],
        alternatives := [.«申请起二十四小时内仍未发货», .«申请起二十四小时内未处理退款»] } (reading := .shipAndHandle),
    express .provider .duty .user [.«经支付宝向买家退款»]
      { required := [.«发货前申请退款», .«申请起二十四小时内仍未发货», .«申请起二十四小时内未处理退款»] } (reading := .shipOrHandle),
    express .provider .effect .user [.«自动关闭交易»] { required := [.«电子凭证», .«拍下未付款超过两小时»] },
    express .provider .effect .user [.«自动确认收货交易成功»] { required := [.«电子凭证», .«有效期内取消满两小时»] },
    express .user .permission .provider [.«发起退款或售后»] { required := [.«电子凭证», .«付款后», .«商家未发货»] },
    express .provider .effect .user [.«自动关闭交易»]
      { required := [.«电子凭证», .«付款后», .«商家未发货», .«售后或退款申请二十四小时未处理»] },
    express .provider .effect .user [.«自动退款并关闭交易»] { required := [.«电子凭证», .«付款后两小时仍未发货»] },
    express .external .duty .user [.«向买家赔付违约金»] { required := [.«付款后», .«买家未符发货原则且商家超期仍未发货»] },
    express .provider .effect .user [.«自动退款并关闭交易»]
      { required := [.«付款后», .«买家未符发货原则且商家超期仍未发货»] }] (sources := [12150])
    (needs := ["发货原则"])

-- 保税早签 · 保税进口且发货后第十天前显示已签收且发货满十天，排除买家申请退款时，平台对应的效果为点击发货满十天成功并自动确认收货
def paragraph_15951 : Clause :=
  clause 15951 "1@15951" "e6a51a24bd564aff" [
    express .provider .effect .user [.«点击发货满十天成功并自动确认收货»]
      { required := [.«保税进口», .«发货后第十天前显示已签收», .«发货满十天»],
        excluded := [.«买家申请退款»] },
    express .provider .duty .external [.«通知支付宝付款给卖家»]
      { required := [.«保税进口», .«发货后第十天前显示已签收», .«发货满十天»],
        excluded := [.«买家申请退款»] }] (sources := [12119])

-- 保税晚签 · 保税进口且发货后第十至三十天显示已签收且签收满二十四小时，排除买家申请退款时，平台对应的效果为签收满二十四小时成功并自动确认收货
def paragraph_16052 : Clause :=
  clause 16052 "2@16052" "30d62131b432162b" [
    express .provider .effect .user [.«签收满二十四小时成功并自动确认收货»]
      { required := [.«保税进口», .«发货后第十至三十天显示已签收», .«签收满二十四小时»],
        excluded := [.«买家申请退款»] },
    express .provider .duty .external [.«通知支付宝付款给卖家»]
      { required := [.«保税进口», .«发货后第十至三十天显示已签收», .«签收满二十四小时»],
        excluded := [.«买家申请退款»] }] (sources := [12119])

-- 保税未签 · 保税进口且发货满三十天且三十天内无物流或未显示签收，排除买家申请退款或买家点击确认收货时，平台对应的效果为点击发货满三十天自动确认收货
def paragraph_16152 : Clause :=
  clause 16152 "3@16152" "3fb0006340099ea0" [
    express .provider .effect .user [.«点击发货满三十天自动确认收货»]
      { required := [.«保税进口», .«发货满三十天», .«三十天内无物流或未显示签收»],
        excluded := [.«买家申请退款», .«买家点击确认收货»] },
    express .provider .duty .external [.«通知支付宝付款给卖家»]
      { required := [.«保税进口», .«发货满三十天», .«三十天内无物流或未显示签收»],
        excluded := [.«买家申请退款», .«买家点击确认收货»] }] (sources := [12119])

-- 非保早签 · 非保税跨境零售且发货后第二十天前显示已签收且发货满二十天，排除买家申请退款时，平台对应的效果为点击发货满二十天成功并自动确认收货
def paragraph_16271 : Clause :=
  clause 16271 "4@16271" "bfd3f3129bc4d3fa" [
    express .provider .effect .user [.«点击发货满二十天成功并自动确认收货»]
      { required := [.«非保税跨境零售», .«发货后第二十天前显示已签收», .«发货满二十天»],
        excluded := [.«买家申请退款»] },
    express .provider .duty .external [.«通知支付宝付款给卖家»]
      { required := [.«非保税跨境零售», .«发货后第二十天前显示已签收», .«发货满二十天»],
        excluded := [.«买家申请退款»] }] (sources := [12119])

-- 非保晚签 · 非保税跨境零售且发货后第二十至九十天显示已签收且签收满二十四小时，排除买家申请退款时，平台对应的效果为签收满二十四小时成功并自动确认收货
def paragraph_16380 : Clause :=
  clause 16380 "5" "211571b764b07cd9" [
    express .provider .effect .user [.«签收满二十四小时成功并自动确认收货»]
      { required := [.«非保税跨境零售», .«发货后第二十至九十天显示已签收», .«签收满二十四小时»],
        excluded := [.«买家申请退款»] },
    express .provider .duty .external [.«通知支付宝付款给卖家»]
      { required := [.«非保税跨境零售», .«发货后第二十至九十天显示已签收», .«签收满二十四小时»],
        excluded := [.«买家申请退款»] }] (sources := [12119])

-- 非保未签 · 非保税跨境零售且发货满九十天且九十天内无物流或未显示签收，排除买家申请退款或买家点击确认收货时，平台对应的效果为点击发货满九十天自动确认收货
def paragraph_16486 : Clause :=
  clause 16486 "6" "55aec52e5f0a6d29" [
    express .provider .effect .user [.«点击发货满九十天自动确认收货»]
      { required := [.«非保税跨境零售», .«发货满九十天», .«九十天内无物流或未显示签收»],
        excluded := [.«买家申请退款», .«买家点击确认收货»] },
    express .provider .duty .external [.«通知支付宝付款给卖家»]
      { required := [.«非保税跨境零售», .«发货满九十天», .«九十天内无物流或未显示签收»],
        excluded := [.«买家申请退款», .«买家点击确认收货»] }] (sources := [12119])

-- 非保破损 · 非保税跨境零售且点击发货后物流显示破损无法发货时，平台对应的效果为自动关单
def paragraph_16611 : Clause :=
  clause 16611 "7" "4caa058a3aec30e0" [
    express .provider .effect .user [.«自动关单»] { required := [.«非保税跨境零售», .«点击发货后物流显示破损无法发货»] },
    express .provider .duty .user [.«通知支付宝向买家退款»]
      { required := [.«非保税跨境零售», .«点击发货后物流显示破损无法发货»] }] (sources := [12119])

-- 中文仅退 · 发货后交易成功前申请仅退款或售后申请仅退款时，用户对应的效果为适用仅退款流程
def paragraph_16689 : Clause :=
  clause 16689 "7.(五)" "f3c93c3ba9bc677e" [
    express .user .effect .provider [.«适用仅退款流程»]
      { alternatives := [.«发货后交易成功前申请仅退款», .«售后申请仅退款»] }] (sources := [12119])

-- 英文仅退 · 发货后交易成功前申请仅退款或售后申请仅退款时，用户对应的效果为适用仅退款流程
def paragraph_16736 : Clause :=
  clause 16736 "7.V" "3933b6413f0b76bf" [
    express .user .effect .provider [.«适用仅退款流程»]
      { alternatives := [.«发货后交易成功前申请仅退款», .«售后申请仅退款»] }] (sources := [12150])

-- 中文仅退 · 适用仅退款流程，申请起四十八小时内未处理或申请起四十八小时内同意退款时，平台应通知支付宝向买家退款
def paragraph_16948 : Clause :=
  clause 16948 "1@16948" "dea05d9c004f94f5" [
    express .provider .duty .user [.«通知支付宝向买家退款»]
      { required := [.«适用仅退款流程»],
        alternatives := [.«申请起四十八小时内未处理», .«申请起四十八小时内同意退款»] } (reading := .noReplyOrApproval),
    express .provider .duty .user [.«通知支付宝向买家退款»]
      { required := [.«适用仅退款流程», .«申请起四十八小时内未处理»],
        excluded := [.«申请起四十八小时内同意退款»] } (reading := .neitherReplyNorApproval)] (sources := [16689])

-- 英文仅退 · 适用仅退款流程，申请起四十八小时内未处理或申请起四十八小时内同意退款时，平台应经支付宝向买家退款
def paragraph_16995 : Clause :=
  clause 16995 "1@16995" "9933a2d274943f17" [
    express .provider .duty .user [.«经支付宝向买家退款»]
      { required := [.«适用仅退款流程»],
        alternatives := [.«申请起四十八小时内未处理», .«申请起四十八小时内同意退款»] } (reading := .noReplyOrApproval),
    express .provider .duty .user [.«经支付宝向买家退款»]
      { required := [.«适用仅退款流程», .«申请起四十八小时内未处理»],
        excluded := [.«申请起四十八小时内同意退款»] } (reading := .neitherReplyNorApproval)] (sources := [16736])

-- 中文拒绝 · 适用仅退款流程且商家拒绝退款时，用户有权修改退款协议
def paragraph_17177 : Clause :=
  clause 17177 "2@17177" "02e2bb158944bb3d" [
    express .user .power .provider [.«修改退款协议»] { required := [.«适用仅退款流程», .«商家拒绝退款»] },
    express .provider .effect .user [.«关闭退款流程并正常交易»]
      { required := [.«适用仅退款流程», .«商家拒绝退款», .«拒绝起一百二十小时内未操作»] }] (sources := [16689])

-- 英文拒绝 · 适用仅退款流程且商家拒绝退款时，用户有权修改退款协议
def paragraph_17238 : Clause :=
  clause 17238 "2@17238" "2b30281f06e847ad" [
    express .user .power .provider [.«修改退款协议»] { required := [.«适用仅退款流程», .«商家拒绝退款»] },
    express .provider .effect .user [.«关闭退款流程并正常交易»]
      { required := [.«适用仅退款流程», .«商家拒绝退款», .«拒绝起一百二十小时内未操作»] }] (sources := [16736])

-- 中文退货 · 发货后交易成功前申请退货或交易成功后申请退货时，用户对应的效果为适用退货流程
def paragraph_17508 : Clause :=
  clause 17508 "2.(六)" "08c4aaafd2690105" [
    express .user .effect .provider [.«适用退货流程»]
      { alternatives := [.«发货后交易成功前申请退货», .«交易成功后申请退货»] }] (sources := [12119])

-- 英文退货 · 发货后交易成功前申请退货或交易成功后申请退货时，用户对应的效果为适用退货流程
def paragraph_17552 : Clause :=
  clause 17552 "2.VI" "b116f179a0e45e98" [
    express .user .effect .provider [.«适用退货流程»]
      { alternatives := [.«发货后交易成功前申请退货», .«交易成功后申请退货»] }] (sources := [12150])

-- 中文默认 · 适用退货流程，申请起四十八小时内未处理或申请起四十八小时内同意退货时，平台对应的效果为默认同意并通知买家退货
def paragraph_17737 : Clause :=
  clause 17737 "1@17737" "6cf52d9fdaee2109" [
    express .provider .effect .user [.«默认同意并通知买家退货»]
      { required := [.«适用退货流程»],
        alternatives := [.«申请起四十八小时内未处理», .«申请起四十八小时内同意退货»] } (reading := .noReplyOrApproval),
    express .provider .effect .user [.«默认同意并通知买家退货»]
      { required := [.«适用退货流程», .«申请起四十八小时内未处理»],
        excluded := [.«申请起四十八小时内同意退货»] } (reading := .neitherReplyNorApproval)] (sources := [17508])

-- 英文默认 · 适用退货流程且申请起四十八小时内未处理，排除申请起四十八小时内同意退货时，第三方对应的效果为视为商家同意退货
def paragraph_17790 : Clause :=
  clause 17790 "1@17790" "ebd8394d1cca6ff0" [
    express .external .effect .provider [.«视为商家同意退货»]
      { required := [.«适用退货流程», .«申请起四十八小时内未处理»],
        excluded := [.«申请起四十八小时内同意退货»] },
    express .external .duty .user [.«通知买家退货»]
      { required := [.«适用退货流程», .«申请起四十八小时内未处理»],
        excluded := [.«申请起四十八小时内同意退货»] }] (sources := [17552])

-- 中文拒绝 · 此处前句拒绝退货，后句写拒绝退款
def paragraph_18009 : Clause :=
  clause 18009 "2@18009" "9850d20dc0c6a3f7" [
    express .user .power .provider [.«修改退款协议»] { required := [.«适用退货流程», .«商家拒绝退货»] },
    express .provider .effect .user [.«关闭退款流程并正常交易»]
      { required := [.«适用退货流程», .«商家拒绝退款», .«拒绝起一百二十小时内未操作»] }] (sources := [17508])

-- 英文拒绝 · 适用退货流程且商家拒绝退货时，用户有权修改退款协议
def paragraph_18070 : Clause :=
  clause 18070 "2@18070" "11f7013f52c97f3d" [
    express .user .power .provider [.«修改退款协议»] { required := [.«适用退货流程», .«商家拒绝退货»] },
    express .provider .effect .user [.«关闭退款流程并正常交易»]
      { required := [.«适用退货流程», .«商家拒绝退货», .«拒绝起一百二十小时内未操作»] }] (sources := [17552])

-- 中文未填 · 适用退货流程且商家同意退货且同意起一百六十八小时内未填退货信息，排除买家发起上门取件时，平台对应的效果为关闭退款流程并正常交易
def paragraph_18332 : Clause :=
  clause 18332 "3@18332" "4936dbc897f5ee75" [
    express .provider .effect .user [.«关闭退款流程并正常交易»]
      { required := [.«适用退货流程», .«商家同意退货», .«同意起一百六十八小时内未填退货信息»],
        excluded := [.«买家发起上门取件»] }] (sources := [17508])

-- 英文未填 · 适用退货流程且商家同意退货且同意起一百六十八小时内未填退货信息，排除买家发起上门取件时，平台对应的效果为关闭退款流程并正常交易
def paragraph_18391 : Clause :=
  clause 18391 "3@18391" "daa30216480ae474" [
    express .provider .effect .user [.«关闭退款流程并正常交易»]
      { required := [.«适用退货流程», .«商家同意退货», .«同意起一百六十八小时内未填退货信息»],
        excluded := [.«买家发起上门取件»] }] (sources := [17552])

-- 中文取件 · 适用退货流程且买家发起上门取件时，平台对应的效果为发起时停止原计时
def paragraph_18664 : Clause :=
  clause 18664 "3@18664" "7b2e612747ffff45" [
    express .provider .effect .user [.«发起时停止原计时»] { required := [.«适用退货流程», .«买家发起上门取件»] },
    express .provider .effect .user [.«进入第四项计时»]
      { required := [.«适用退货流程», .«买家发起上门取件»],
        alternatives := [.«买家上传物流», .«取件公司回传物流»] },
    express .provider .effect .user [.«关闭退款流程»]
      { required := [.«适用退货流程», .«买家发起上门取件», .«取件后续已取消», .«取消起一百六十八小时内未填退货信息»] }] (sources := [18332])
    (needs := ["本条第六项第四目"])

-- 英文取件 · 适用退货流程且预约取件时退货请求已超时终止，买家上传物流或快递更新物流时，平台对应的效果为进入第四项计时
def paragraph_18781 : Clause :=
  clause 18781 "3@18781" "f1a5510b3612909e" [
    express .provider .effect .user [.«进入第四项计时»]
      { required := [.«适用退货流程», .«预约取件时退货请求已超时终止»],
        alternatives := [.«买家上传物流», .«快递更新物流»] },
    express .provider .effect .user [.«关闭退款流程»]
      { required := [.«适用退货流程», .«买家发起上门取件», .«取件后续已取消», .«取消起一百六十八小时内未填退货信息»] }] (sources := [18391])
    (needs := ["本条第六项第四目"])

-- 中文收货 · 适用退货流程且买家已填退货信息且填写起二百四十小时内商家未确认收货，快递退货或平邮退货时，平台应通知支付宝向买家退款
def paragraph_19198 : Clause :=
  clause 19198 "4@19198" "01a594dbca3b0fe7" [
    express .provider .duty .user [.«通知支付宝向买家退款»]
      { required := [.«适用退货流程», .«买家已填退货信息», .«填写起二百四十小时内商家未确认收货»],
        alternatives := [.«快递退货», .«平邮退货»] }] (sources := [17508])

-- 英文收货 · 适用退货流程且买家已填退货信息且填写起二百四十小时内买家未确认收货，快递退货或平邮退货时，平台应经支付宝向买家退款
def paragraph_19262 : Clause :=
  clause 19262 "4@19262" "a4ce43f65fc06274" [
    express .provider .duty .user [.«经支付宝向买家退款»]
      { required := [.«适用退货流程», .«买家已填退货信息», .«填写起二百四十小时内买家未确认收货»],
        alternatives := [.«快递退货», .«平邮退货»] }] (sources := [17552])

-- 中文退后拒绝 · 适用退货流程且买家已退货且商家拒绝退款且拒绝起一百二十小时内未修改退款协议时，平台对应的效果为关闭退款流程并正常交易
def paragraph_19541 : Clause :=
  clause 19541 "5@19541" "a3906b312c7c0767" [
    express .provider .effect .user [.«关闭退款流程并正常交易»]
      { required := [.«适用退货流程», .«买家已退货», .«商家拒绝退款», .«拒绝起一百二十小时内未修改退款协议»] }] (sources := [17508])

-- 英文退后拒绝 · 适用退货流程且买家已退货且商家拒绝退款且拒绝起一百二十小时内未修改退款协议时，平台对应的效果为关闭退款流程并正常交易
def paragraph_19599 : Clause :=
  clause 19599 "5@19599" "744e03188d80e478" [
    express .provider .effect .user [.«关闭退款流程并正常交易»]
      { required := [.«适用退货流程», .«买家已退货», .«商家拒绝退款», .«拒绝起一百二十小时内未修改退款协议»] }] (sources := [17552])

-- 中文评价 · 真实交易且交易成功后十五天内时，用户可发布交易相关信息并互评
def paragraph_19850 : Clause :=
  clause 19850 "(一)@19850" "261ed8e969ce85cd" [
    express .user .permission .external [.«发布交易相关信息并互评»] { required := [.«真实交易», .«交易成功后十五天内»] },
    express .external .permission .user [.«发布交易相关信息并互评»] { required := [.«真实交易», .«交易成功后十五天内»] },
    express .provider .effect .user [.«评价工具含店铺评分和图文评论»]]

-- 英文评价 · 真实交易且交易成功后十五天内时，用户可发布交易相关信息并互评
def paragraph_19948 : Clause :=
  clause 19948 "@19948" "fbca0b1858f50473" [
    express .user .permission .external [.«发布交易相关信息并互评»] { required := [.«真实交易», .«交易成功后十五天内»] },
    express .external .permission .user [.«发布交易相关信息并互评»] { required := [.«真实交易», .«交易成功后十五天内»] },
    express .provider .effect .user [.«评价工具含店铺评分和图文评论»]]

-- 中文评分 · 平台对应的效果为买家就描述相符卖家服务跨境物流分别评分、每项取连续前六月全部评分算术平均
def paragraph_20260 : Clause :=
  clause 20260 "(二)@20260" "46d4e362102ad836" [
    express .provider .effect .user [.«买家就描述相符卖家服务跨境物流分别评分», .«每项取连续前六月全部评分算术平均»],
    express .user .effect .provider [.«信用加一»] { required := [.«完成描述相符评分»] }]

-- 英文评分 · 平台对应的效果为买家就描述相符卖家服务跨境物流分别评分、每项取连续前六月全部评分算术平均
def paragraph_20370 : Clause :=
  clause 20370 "@20370" "8b506e5fcf43da04" [
    express .provider .effect .user [.«买家就描述相符卖家服务跨境物流分别评分», .«每项取连续前六月全部评分算术平均»],
    express .user .effect .provider [.«信用加一»] { required := [.«完成描述相符评分»] }]

-- 中文限次 · 平台对应的效果为同自然月同买卖双方店铺评分仅计前三次、已提交评分不可修改
def paragraph_20853 : Clause :=
  clause 20853 "(三)@20853" "d12600aa03812722" [
    express .provider .effect .user [.«同自然月同买卖双方店铺评分仅计前三次», .«已提交评分不可修改»]]

-- 英文限次 · 平台对应的效果为同自然月同买卖双方店铺评分仅计前三次、已提交评分不可修改
def paragraph_20901 : Clause :=
  clause 20901 "@20901" "d25748d1b669ca67" [
    express .provider .effect .user [.«同自然月同买卖双方店铺评分仅计前三次», .«已提交评分不可修改»]]

-- 中文追加 · 已评店铺且交易成功起一百八十天内含当日时，用户可追加评论
def paragraph_21091 : Clause :=
  clause 21091 "(四)@21091" "ef40b04dbf33cdee" [
    express .user .permission .provider [.«追加评论»] { required := [.«已评店铺», .«交易成功起一百八十天内含当日»] },
    express .provider .effect .user [.«追评不可修改且不影响店铺评分»],
    express .external .permission .user [.«解释追评»] { required := [.«存在追评»] }]

-- 英文追加 · 已评店铺且交易成功起一百八十天内含当日时，用户可追加评论
def paragraph_21174 : Clause :=
  clause 21174 "@21174" "525f80d0de3f74d0" [
    express .user .permission .provider [.«追加评论»] { required := [.«已评店铺», .«交易成功起一百八十天内含当日»] },
    express .provider .effect .user [.«追评不可修改且不影响店铺评分»],
    express .external .permission .user [.«解释追评»] { required := [.«存在追评»] }]

-- 中文解释 · 被评价人且评论或追评起三十天内时，用户可作出评价解释
def paragraph_21546 : Clause :=
  clause 21546 "(五)" "34f672e7ba30776d" [
    express .user .permission .provider [.«作出评价解释»] { required := [.«被评价人», .«评论或追评起三十天内»] }]

-- 英文解释 · 被评价人且评论或追评起三十天内时，用户可作出评价解释
def paragraph_21585 : Clause :=
  clause 21585 "@21585" "993c3ebec78e30de" [
    express .user .permission .provider [.«作出评价解释»] { required := [.«被评价人», .«评论或追评起三十天内»] }]

-- 中文变更 · 基于体验经营或运营需要时，平台有权调整评价工具适用范围或计算逻辑
def paragraph_21700 : Clause :=
  clause 21700 "(六)" "c3b341b7081d8531" [
    express .provider .power .user [.«调整评价工具适用范围或计算逻辑»] { required := [.«基于体验经营或运营需要»] },
    express .provider .duty .user [.«事先通知会员»] { required := [.«调整评价工具适用范围或计算逻辑»] }]

-- 英文变更 · 基于体验经营或运营需要时，平台有权调整评价工具适用范围或计算逻辑
def paragraph_21760 : Clause :=
  clause 21760 "@21760" "4e0a9fda97fcbfd7" [
    express .provider .power .user [.«调整评价工具适用范围或计算逻辑»] { required := [.«基于体验经营或运营需要»] },
    express .provider .duty .user [.«事先通知会员»] { required := [.«调整评价工具适用范围或计算逻辑»] }]

-- 中文原则 · 用平台评价工具发布评价时，用户应发布相关合法客观真实评价
def paragraph_21962 : Clause :=
  clause 21962 "(七)" "9ebfd26b16a77949" [
    express .user .duty .provider [.«发布相关合法客观真实评价»] { required := [.«用平台评价工具发布评价»] },
    express .user .ban .provider [.«利用评价工具侵权»],
    express .external .duty .provider [.«发布相关合法客观真实评价»] { required := [.«用平台评价工具发布评价»] },
    express .external .ban .provider [.«利用评价工具侵权»]]

-- 英文原则 · 用平台评价工具发布评价时，用户应发布相关合法客观真实评价
def paragraph_22079 : Clause :=
  clause 22079 "@22079" "ac700d98da822f39" [
    express .user .duty .provider [.«发布相关合法客观真实评价»] { required := [.«用平台评价工具发布评价»] },
    express .user .ban .provider [.«利用评价工具侵权»],
    express .external .duty .provider [.«发布相关合法客观真实评价»] { required := [.«用平台评价工具发布评价»] },
    express .external .ban .provider [.«利用评价工具侵权»]]

-- 中文处理 · 下列违反评价原则的情形时，平台应用有限技术处理不当评价含屏蔽或评分不累计
def paragraph_22558 : Clause :=
  clause 22558 "(八)" "470c2906069129e0" [
    express .provider .duty .user [.«用有限技术处理不当评价含屏蔽或评分不累计»] { required := [.«下列违反评价原则的情形»] }]

-- 英文处理 · 下列违反评价原则的情形时，平台应用有限技术处理不当评价含屏蔽或评分不累计
def paragraph_22625 : Clause :=
  clause 22625 "@22625" "877d20a5709b91d6" [
    express .provider .duty .user [.«用有限技术处理不当评价含屏蔽或评分不累计»] { required := [.«下列违反评价原则的情形»] }]

-- 中文违规 · 涉及违禁信息骗取财物虚假交易滥发等违规交易时，平台对应的效果为属不当评价处置范围
def paragraph_22845 : Clause :=
  clause 22845 "(1)" "23b25adb852e44f1" [
    express .provider .effect .user [.«属不当评价处置范围»]
      { required := [.«涉及违禁信息骗取财物虚假交易滥发等违规交易»] }] (sources := [22558])

-- 英文违规 · 涉及违禁信息骗取财物虚假交易滥发等违规交易时，平台对应的效果为属不当评价处置范围
def paragraph_22900 : Clause :=
  clause 22900 "@22900" "7a0a6d8cd4fbb1dd" [
    express .provider .effect .user [.«属不当评价处置范围»]
      { required := [.«涉及违禁信息骗取财物虚假交易滥发等违规交易»] }] (sources := [22625])

-- 中文恶评 · 发现会员恶意负评牟利交易时，平台对应的效果为属不当评价处置范围
def paragraph_23117 : Clause :=
  clause 23117 "(2)" "f562fb0c80769079" [
    express .provider .effect .user [.«属不当评价处置范围»]
      { required := [.«发现会员恶意负评牟利交易»] }] (sources := [22558])

-- 英文恶评 · 发现会员恶意负评牟利交易时，平台对应的效果为属不当评价处置范围
def paragraph_23172 : Clause :=
  clause 23172 "@23172" "4d43e41e88f847f1" [
    express .provider .effect .user [.«属不当评价处置范围»]
      { required := [.«发现会员恶意负评牟利交易»] }] (sources := [22625])

-- 中文内容 · 含辱骂泄露粗话广告无意义低俗或违反公序评论时，平台对应的效果为属不当评价处置范围
def paragraph_23377 : Clause :=
  clause 23377 "(3)" "b48b6571e9cf55c2" [
    express .provider .effect .user [.«属不当评价处置范围»]
      { required := [.«含辱骂泄露粗话广告无意义低俗或违反公序评论»] }] (sources := [22558])

-- 英文内容 · 含辱骂泄露粗话广告无意义低俗或违反公序评论时，平台对应的效果为属不当评价处置范围
def paragraph_23433 : Clause :=
  clause 23433 "@23433" "ad73df3363ab4b7a" [
    express .provider .effect .user [.«属不当评价处置范围»]
      { required := [.«含辱骂泄露粗话广告无意义低俗或违反公序评论»] }] (sources := [22625])

-- 中文异常 · 排查到其他异常交易时，平台对应的效果为属不当评价处置范围
def paragraph_23649 : Clause :=
  clause 23649 "(4)" "b4666aa3a60fddb9" [
    express .provider .effect .user [.«属不当评价处置范围»]
      { required := [.«排查到其他异常交易»] }] (sources := [22558])

-- 英文异常 · 排查到其他异常交易时，平台对应的效果为属不当评价处置范围
def paragraph_23669 : Clause :=
  clause 23669 "@23669" "f2db8b34e10ee448" [
    express .provider .effect .user [.«属不当评价处置范围»]
      { required := [.«排查到其他异常交易»] }] (sources := [22625])

-- 中文附加 · 会员违规时，平台有权验身屏蔽不累计限制评价工具或买家行为等
def paragraph_23725 : Clause :=
  clause 23725 "@23725" "59fad40c0fc83d44" [
    express .provider .power .user [.«验身屏蔽不累计限制评价工具或买家行为等»] { required := [.«会员违规»] }]

-- 英文附加 · 会员违规时，平台有权验身屏蔽不累计限制评价工具或买家行为等
def paragraph_23790 : Clause :=
  clause 23790 "@23790" "d91eb650c963def0" [
    express .provider .power .user [.«验身屏蔽不累计限制评价工具或买家行为等»] { required := [.«会员违规»] }]

-- 中文余分 · 评分不累计时，平台对应的效果为不对剩余评价重算评分
def paragraph_24054 : Clause :=
  clause 24054 "(4).(九)" "4e44cc096820ccb3" [
    express .provider .effect .user [.«不对剩余评价重算评分»] { required := [.«评分不累计»] }]

-- 英文余分 · 评分不累计时，平台对应的效果为不对剩余评价重算评分
def paragraph_24084 : Clause :=
  clause 24084 "@24084" "ca9fda92601c0dc1" [
    express .provider .effect .user [.«不对剩余评价重算评分»] { required := [.«评分不累计»] }]

-- 中文投诉 · 提出评价投诉时，用户应对方评价后三十天内投诉
def paragraph_24196 : Clause :=
  clause 24196 "(4).(十)" "f7a3c2cbcafabda0" [
    express .user .duty .provider [.«对方评价后三十天内投诉»] { required := [.«提出评价投诉»] },
    express .provider .effect .user [.«不受理投诉»] { required := [.«评价投诉超期»] }]

-- 英文投诉 · 提出评价投诉时，用户应对方评价后三十天内投诉
def paragraph_24238 : Clause :=
  clause 24238 "@24238" "687e50dff76977a7" [
    express .user .duty .provider [.«对方评价后三十天内投诉»] { required := [.«提出评价投诉»] },
    express .provider .effect .user [.«不受理投诉»] { required := [.«评价投诉超期»] }]

-- 中文调解 · 平台对应的效果为不介入交易当事人间法律关系纠纷
def paragraph_24410 : Clause :=
  clause 24410 "第十五条" "2c0d98180c7f132c" [
    express .provider .effect .user [.«不介入交易当事人间法律关系纠纷»],
    express .provider .permission .user [.«提供依争议规范的处理服务»]
      { required := [.«站内交易纠纷», .«用户申请处理»] }]
    (needs := ["天猫国际争议处理规范"])

-- 英文调解 · 平台对应的效果为不介入交易当事人间法律关系纠纷
def paragraph_24531 : Clause :=
  clause 24531 "第十五条@24531" "f289061e693e078e" [
    express .provider .effect .user [.«不介入交易当事人间法律关系纠纷»],
    express .provider .permission .user [.«提供依争议规范的处理服务»]
      { required := [.«站内交易纠纷», .«用户申请处理»] }]
    (needs := ["天猫国际争议处理规范"])

-- 中文措施 · 符合相应情形时，平台对应的效果为依规则对会员经营实施下列临时管控
def paragraph_25115 : Clause :=
  clause 25115 "第十六条" "90691a1ba2f5b850" [
    express .provider .effect .user [.«依规则对会员经营实施下列临时管控»] { required := [.«符合相应情形»] }]

-- 英文措施 · 符合相应情形时，平台对应的效果为依规则对会员经营实施下列临时管控
def paragraph_25186 : Clause :=
  clause 25186 "第十六条@25186" "d402c92874d22a0d" [
    express .provider .effect .user [.«依规则对会员经营实施下列临时管控»] { required := [.«符合相应情形»] }]

-- 中文警告 · 平台对应的效果为警告指口头书面提醒告诫会员不当行为
def paragraph_25473 : Clause :=
  clause 25473 "第十六条.(一)" "a1a19d85832838c6" [
    express .provider .effect .user [.«警告指口头书面提醒告诫会员不当行为»]] (sources := [25115])

-- 英文警告 · 平台对应的效果为警告指口头书面提醒告诫会员不当行为
def paragraph_25512 : Clause :=
  clause 25512 "第十六条@25512" "b1283e8328215ce7" [
    express .provider .effect .user [.«警告指口头书面提醒告诫会员不当行为»]] (sources := [25186])

-- 中文下架 · 平台对应的效果为下架指在售转至线上仓库
def paragraph_25637 : Clause :=
  clause 25637 "第十六条.(二)" "7b04fb3ce0dc4665" [
    express .provider .effect .user [.«下架指在售转至线上仓库»]] (sources := [25115])

-- 英文下架 · 平台对应的效果为下架指在售转至线上仓库
def paragraph_25664 : Clause :=
  clause 25664 "第十六条@25664" "6ff481ea2fc90b11" [
    express .provider .effect .user [.«下架指在售转至线上仓库»]] (sources := [25186])

-- 中文单降 · 平台对应的效果为单品降权指调整搜索排名
def paragraph_25760 : Clause :=
  clause 25760 "第十六条.(三)" "5de152a300272685" [
    express .provider .effect .user [.«单品降权指调整搜索排名»]] (sources := [25115])

-- 英文单降 · 平台对应的效果为单品降权指调整搜索排名
def paragraph_25789 : Clause :=
  clause 25789 "第十六条@25789" "ba08b908c86ad31c" [
    express .provider .effect .user [.«单品降权指调整搜索排名»]] (sources := [25186])

-- 中文全降 · 平台对应的效果为全店降权指调整所有商品搜索排名
def paragraph_25910 : Clause :=
  clause 25910 "第十六条.(四)" "15695a160a747cb0" [
    express .provider .effect .user [.«全店降权指调整所有商品搜索排名»]] (sources := [25115])

-- 英文全降 · 平台对应的效果为全店降权指调整所有商品搜索排名
def paragraph_25946 : Clause :=
  clause 25946 "第十六条@25946" "083315d12535d800" [
    express .provider .effect .user [.«全店降权指调整所有商品搜索排名»]] (sources := [25186])

-- 中文单屏 · 平台对应的效果为单品屏蔽指搜索不展现
def paragraph_26098 : Clause :=
  clause 26098 "第十六条.(五)" "54e57d4897aded8e" [
    express .provider .effect .user [.«单品屏蔽指搜索不展现»]] (sources := [25115])

-- 英文单屏 · 平台对应的效果为单品屏蔽指搜索不展现
def paragraph_26125 : Clause :=
  clause 26125 "第十六条@26125" "a2d59c2c34978584" [
    express .provider .effect .user [.«单品屏蔽指搜索不展现»]] (sources := [25186])

-- 中文单项 · 平台对应的效果为单品单维度搜索默认不展现
def paragraph_26224 : Clause :=
  clause 26224 "第十六条.(六)" "85b1f25d09c1fb7c" [
    express .provider .effect .user [.«单品单维度搜索默认不展现»],
    express .provider .possibility .user [.«经消费者主动选择展现»]
      { required := [.«商品单维度限制», .«消费者主动选择»] }] (sources := [25115])

-- 英文单项 · 平台对应的效果为单品单维度搜索默认不展现
def paragraph_26291 : Clause :=
  clause 26291 "第十六条@26291" "b1676fd19ce51a5f" [
    express .provider .effect .user [.«单品单维度搜索默认不展现»],
    express .provider .possibility .user [.«经消费者主动选择展现»]
      { required := [.«商品单维度限制», .«消费者主动选择»] }] (sources := [25186])

-- 中文全项 · 平台对应的效果为全店商品单维度搜索默认不展现
def paragraph_26572 : Clause :=
  clause 26572 "第十六条.(七)" "d27cf62052d6bdee" [
    express .provider .effect .user [.«全店商品单维度搜索默认不展现»],
    express .provider .possibility .user [.«经消费者主动选择展现»]
      { required := [.«全店单维度限制», .«消费者主动选择»] }] (sources := [25115])

-- 英文全项 · 平台对应的效果为全店商品单维度搜索默认不展现
def paragraph_26644 : Clause :=
  clause 26644 "第十六条@26644" "ba70ad737561976e" [
    express .provider .effect .user [.«全店商品单维度搜索默认不展现»],
    express .provider .possibility .user [.«经消费者主动选择展现»]
      { required := [.«全店单维度限制», .«消费者主动选择»] }] (sources := [25186])

-- 中文营销 · 平台对应的效果为限制商家参加天猫国际淘宝及天猫官方营销活动
def paragraph_26947 : Clause :=
  clause 26947 "第十六条.(八)" "13d7e418edfb76b9" [
    express .provider .effect .user [.«限制商家参加天猫国际淘宝及天猫官方营销活动»]] (sources := [25115])

-- 英文营销 · 平台对应的效果为限制商家参加天猫国际淘宝及天猫官方营销活动
def paragraph_26989 : Clause :=
  clause 26989 "第十六条@26989" "0400890f623d22d4" [
    express .provider .effect .user [.«限制商家参加天猫国际淘宝及天猫官方营销活动»]] (sources := [25186])

-- 中文监管 · 平台对应的效果为单品监管指限时搜索和链接等不可见
def paragraph_27195 : Clause :=
  clause 27195 "第十六条.(九)" "3167cdc1c122f6e3" [
    express .provider .effect .user [.«单品监管指限时搜索和链接等不可见»]] (sources := [25115])

-- 英文监管 · 平台对应的效果为单品监管指限时搜索和链接等不可见
def paragraph_27235 : Clause :=
  clause 27235 "第十六条@27235" "b9e3141e0612ace8" [
    express .provider .effect .user [.«单品监管指限时搜索和链接等不可见»]] (sources := [25186])

-- 中文店监 · 平台对应的效果为店铺监管指限时店铺全品搜索链接等不可见
def paragraph_27396 : Clause :=
  clause 27396 "第十六条.(十)" "9528e60e66db7a3a" [
    express .provider .effect .user [.«店铺监管指限时店铺全品搜索链接等不可见»]] (sources := [25115])

-- 英文店监 · 平台对应的效果为店铺监管指限时店铺全品搜索链接等不可见
def paragraph_27447 : Clause :=
  clause 27447 "第十六条@27447" "b00a4bcf709190c3" [
    express .provider .effect .user [.«店铺监管指限时店铺全品搜索链接等不可见»]] (sources := [25186])

-- 中文赔付 · 第三方对应的效果为依约定规则向买家或平台支付违约金
def paragraph_27631 : Clause :=
  clause 27631 "第十六条.(十一)" "77ba4fb45b1d74f3" [
    express .external .effect .provider [.«依约定规则向买家或平台支付违约金»]] (sources := [25115])
    (needs := ["相应协议及规则"])

-- 英文赔付 · 第三方对应的效果为依约定规则向买家或平台支付违约金
def paragraph_27680 : Clause :=
  clause 27680 "第十六条@27680" "b008e4db1876da7a" [
    express .external .effect .provider [.«依约定规则向买家或平台支付违约金»]] (sources := [25186])
    (needs := ["相应协议及规则"])

-- 中文支付 · 平台对应的效果为可取消商家绑定国际支付宝收款提现禁余额支付延账期暂停交易或停服务等
def paragraph_27851 : Clause :=
  clause 27851 "第十六条.(十二)" "dd2ca9ea50a80966" [
    express .provider .effect .user [.«可取消商家绑定国际支付宝收款提现禁余额支付延账期暂停交易或停服务等»]] (sources := [25115])

-- 英文支付 · 平台对应的效果为可取消商家绑定国际支付宝收款提现禁余额支付延账期暂停交易或停服务等
def paragraph_27955 : Clause :=
  clause 27955 "第十六条@27955" "493b7727a28140b7" [
    express .provider .effect .user [.«可取消商家绑定国际支付宝收款提现禁余额支付延账期暂停交易或停服务等»]] (sources := [25186])

-- 中文扶持 · 第三方应积极提升经营提供优质商品服务
def paragraph_28467 : Clause :=
  clause 28467 "第十七条" "44a6062199eb2488" [
    express .external .duty .provider [.«积极提升经营提供优质商品服务»],
    express .provider .duty .external [.«适当鼓励扶持»] { required := [.«商家商品好服务优等»] }]

-- 英文扶持 · 第三方应积极提升经营提供优质商品服务
def paragraph_28546 : Clause :=
  clause 28546 "第十七条@28546" "d88103a1698c3cb9" [
    express .external .duty .provider [.«积极提升经营提供优质商品服务»],
    express .provider .duty .external [.«适当鼓励扶持»] { required := [.«商家商品好服务优等»] }]

-- 中文交易 · 用户应按平台交易流程各项要求交易
def paragraph_28814 : Clause :=
  clause 28814 "第十八条" "c847fa7702fac324" [
    express .user .duty .provider [.«按平台交易流程各项要求交易»],
    express .external .duty .user [.«合理保障买家权益»]]

-- 中文安全 · 会员已危及交易或账户安全或会员可能即将危及交易或账户安全时，平台应按行为紧急严重程度临时管控
def paragraph_28855 : Clause :=
  clause 28855 "第十八条@28855" "e6d889ca756f5c4a" [
    express .provider .duty .user [.«按行为紧急严重程度临时管控»]
      { alternatives := [.«会员已危及交易或账户安全», .«会员可能即将危及交易或账户安全»] },
    express .provider .possibility .user [.«限国际支付宝关店监管限发货登录旺旺站内信延长超时限买家屏蔽降权»]
      { required := [.«已依本条采取临时管控»] },
    express .provider .duty .user [.«部分或全部解除管控»]
      { required := [.«已依本条采取临时管控», .«平台确认风险基本可控»] }] (sources := [28814])

-- 英文交易 · 用户应按平台交易流程各项要求交易
def paragraph_29041 : Clause :=
  clause 29041 "第十八条@29041" "08bccd6d133e0765" [
    express .user .duty .provider [.«按平台交易流程各项要求交易»],
    express .external .duty .user [.«合理保障买家权益»]]

-- 英文安全 · 会员已危及交易或账户安全或会员可能即将危及交易或账户安全时，平台应按行为紧急严重程度临时管控
def paragraph_29234 : Clause :=
  clause 29234 "第十八条@29234" "406f7cf9fe194e1a" [
    express .provider .duty .user [.«按行为紧急严重程度临时管控»]
      { alternatives := [.«会员已危及交易或账户安全», .«会员可能即将危及交易或账户安全»] },
    express .provider .possibility .user [.«限支付宝关店监管限发货登录旺旺站内信延长超时限买家屏蔽降权»]
      { required := [.«已依本条采取临时管控»] },
    express .provider .duty .user [.«部分或全部解除管控»]
      { required := [.«已依本条采取临时管控», .«平台确认风险已受控制»] }] (sources := [29041])

-- 中文抽检 · 政策曝光通报等线下不合格品牌品类批次或要求协查商品店铺或与官方抽检特定商品相同时，平台可能依严重程度限发下架删除监管屏蔽至查封账户
def paragraph_29894 : Clause :=
  clause 29894 "第十九条" "00f0ee228600b5e2" [
    express .provider .possibility .user [.«依严重程度限发下架删除监管屏蔽至查封账户»]
      { alternatives := [.«政策曝光通报等线下不合格品牌品类批次», .«要求协查商品店铺», .«与官方抽检特定商品相同»] }]

-- 英文抽检 · 政策曝光通报等线下不合格品牌品类批次或要求协查商品店铺或与官方抽检特定商品相同时，平台对应的效果为依严重程度限发下架删除监管屏蔽至查封账户
def paragraph_30058 : Clause :=
  clause 30058 "第十九条@30058" "6bc10a57910b01ca" [
    express .provider .effect .user [.«依严重程度限发下架删除监管屏蔽至查封账户»]
      { alternatives := [.«政策曝光通报等线下不合格品牌品类批次», .«要求协查商品店铺», .«与官方抽检特定商品相同»] }]

-- 中文他市 · 参加淘宝天猫天猫国际一淘等市场活动及展现时，第三方应同时遵守其他市场管理规定
def paragraph_30774 : Clause :=
  clause 30774 "第二十条" "34170d20bcd48ec9" [
    express .external .duty .provider [.«同时遵守其他市场管理规定»]
      { required := [.«参加淘宝天猫天猫国际一淘等市场活动及展现»] }]
    (needs := ["其他市场管理规定"])

-- 英文他市 · 参加淘宝天猫天猫国际一淘等市场活动及展现时，第三方应同时遵守其他市场管理规定
def paragraph_30836 : Clause :=
  clause 30836 "第二十条@30836" "699048529bb57375" [
    express .external .duty .provider [.«同时遵守其他市场管理规定»]
      { required := [.«参加淘宝天猫天猫国际一淘等市场活动及展现»] }]
    (needs := ["其他市场管理规定"])

-- 中文保证 · 第三方应按协议规则缴足保证金
def paragraph_31079 : Clause :=
  clause 31079 "第二十一条" "c9d57330efe524f1" [
    express .external .duty .provider [.«按协议规则缴足保证金»],
    express .provider .effect .user [.«店铺监管至缴足»]
      { required := [.«保证金余额不足», .«催缴后十五天未缴足»] }]
    (needs := ["商家协议及保证金规则"])

-- 英文保证 · 第三方应按协议规则缴足保证金
def paragraph_31156 : Clause :=
  clause 31156 "第二十一条@31156" "b214efd896e69665" [
    express .external .duty .provider [.«按协议规则缴足保证金»],
    express .provider .effect .user [.«店铺监管至缴足»]
      { required := [.«保证金余额不足», .«催缴后十五天未缴足»] }]
    (needs := ["商家协议及保证金规则"])

-- 中文资质 · 第三方应按下列要求向平台提供资质
def paragraph_31526 : Clause :=
  clause 31526 "第二十二条" "35e388f0a83dcacf" [
    express .external .duty .provider [.«按下列要求向平台提供资质»]]

-- 英文资质 · 第三方应按下列要求向平台提供资质
def paragraph_31554 : Clause :=
  clause 31554 "第二十二条@31554" "48e46e7f45a4268f" [
    express .external .duty .provider [.«按下列要求向平台提供资质»]]

-- 中文更新 · 第三方应失效前提供有效资质
def paragraph_31677 : Clause :=
  clause 31677 "第二十二条.(一)" "0d0520e9e143a36e" [
    express .external .duty .provider [.«失效前提供有效资质»]] (sources := [31526])

-- 英文更新 · 第三方应失效前提供有效资质
def paragraph_31696 : Clause :=
  clause 31696 "第二十二条@31696" "ac18ee8a51383f9f" [
    express .external .duty .provider [.«失效前提供有效资质»]] (sources := [31554])

-- 中文复检 · 收到复检不合格通知时，第三方应收通知起十五天内提供合格资质
def paragraph_31798 : Clause :=
  clause 31798 "第二十二条.(二)" "e670f0cd125ca59f" [
    express .external .duty .provider [.«收通知起十五天内提供合格资质»]
      { required := [.«收到复检不合格通知»] }] (sources := [31526])

-- 中文监管 · 未依要求提供资质时，平台应店铺监管至提供合格资质
def paragraph_31831 : Clause :=
  clause 31831 "第二十二条@31831" "e0023591cce57abc" [
    express .provider .duty .external [.«店铺监管至提供合格资质»] { required := [.«未依要求提供资质»] },
    express .provider .power .external [.«清退商家»]
      { required := [.«未依要求提供资质», .«情节严重»] }] (sources := [31526, 31677, 31798])

-- 英文复检 · 收到复检不合格通知时，第三方应收通知起十五天内提供合格资质
def paragraph_31889 : Clause :=
  clause 31889 "第二十二条@31889" "61ccdcecf265d111" [
    express .external .duty .provider [.«收通知起十五天内提供合格资质»]
      { required := [.«收到复检不合格通知»] }] (sources := [31554])

-- 英文监管 · 未依要求提供资质时，平台应店铺监管至提供合格资质
def paragraph_32040 : Clause :=
  clause 32040 "第二十二条@32040" "2dd85e1900048783" [
    express .provider .duty .external [.«店铺监管至提供合格资质»] { required := [.«未依要求提供资质»] },
    express .provider .power .external [.«清退商家»]
      { required := [.«未依要求提供资质», .«情节严重»] }] (sources := [31554, 31696, 31889])

-- 中文发布 · 第三方应严格遵守行业标准及发布规范
def paragraph_32311 : Clause :=
  clause 32311 "第二十三条" "47ede9ad51f0097e" [
    express .external .duty .provider [.«严格遵守行业标准及发布规范»],
    express .provider .duty .external [.«下架违规商品并单品搜索降权三天»]
      { required := [.«违反商品发布规定»],
        excluded := [.«行业标准或发布规范另定措施»] },
    express .provider .priority .user [.«行业标准或发布规范措施优先»]
      { required := [.«违反商品发布规定», .«行业标准或发布规范另定措施»] }
      (takesPriority := ["一般发布违规措施"])]
    (needs := ["一般发布违规措施", "天猫国际行业标准", "天猫国际商品发布规范"])

-- 英文发布 · 第三方应严格遵守行业标准及发布规范
def paragraph_32462 : Clause :=
  clause 32462 "第二十三条@32462" "b18a5763b2b58ead" [
    express .external .duty .provider [.«严格遵守行业标准及发布规范»],
    express .provider .duty .external [.«下架违规商品并单品搜索降权三天»]
      { required := [.«违反商品发布规定»],
        excluded := [.«行业标准或发布规范另定措施»] }]
    (needs := ["天猫国际行业标准", "天猫国际商品发布规范"])

-- 英文优先 · 违反商品发布规定且行业标准或发布规范另定措施时，平台适用顺序为行业标准或发布规范措施优先
def paragraph_32868 : Clause :=
  clause 32868 "第二十三条@32868" "ab651ebebb323a17" [
    express .provider .priority .user [.«行业标准或发布规范措施优先»]
      { required := [.«违反商品发布规定», .«行业标准或发布规范另定措施»] }
      (takesPriority := ["一般发布违规措施"])] (sources := [32462])
    (needs := ["一般发布违规措施", "天猫国际行业标准", "天猫国际商品发布规范"])

-- 处理 · 用户风险行为或用户违规行为时，平台对应的效果为依市场管理规范处理
def paragraph_33157 : Clause :=
  clause 33157 "第二十四条" "8098e77aec4ff63a" [
    express .provider .effect .user [.«依市场管理规范处理»]
      { alternatives := [.«用户风险行为», .«用户违规行为»] }]
    (needs := ["天猫国际市场管理规范"])

-- 中文语言 · 服务规则中英文有歧义时，平台适用顺序为以服务规则中文版为准
def paragraph_33219 : Clause :=
  clause 33219 "@33219" "b0dfc3f18c58101c" [
    express .provider .priority .user [.«以服务规则中文版为准»]
      { required := [.«服务规则中英文有歧义»] }
      (takesPriority := ["本规则英文版"])]
    (needs := ["本规则英文版"])

-- 英文语言 · 服务规则中英文有歧义时，平台适用顺序为以服务规则中文版为准
def paragraph_33242 : Clause :=
  clause 33242 "@33242" "c99862228612191d" [
    express .provider .priority .user [.«以服务规则中文版为准»]
      { required := [.«服务规则中英文有歧义»] }
      (takesPriority := ["本规则英文版"])]
    (needs := ["本规则英文版"])

def agreement : Agreement where
  version := "alibaba-tmallglobal-servicerules-cn-70aa173daecda5f0"
  operator := "淘宝中国控股有限公司（规则英文页首 Taobao China Holdings Limited）"
  clauses := [
    paragraph_267, paragraph_284, paragraph_324, paragraph_543,
    paragraph_869, paragraph_1334, paragraph_1384, paragraph_1552,
    paragraph_1649, paragraph_2013, paragraph_2153, paragraph_2637,
    paragraph_2762, paragraph_3377, paragraph_3434, paragraph_3599,
    paragraph_3619, paragraph_3680, paragraph_3733, paragraph_3922,
    paragraph_3949, paragraph_4037, paragraph_4073, paragraph_4191,
    paragraph_4218, paragraph_4311, paragraph_4364, paragraph_4548,
    paragraph_4586, paragraph_4727, paragraph_4763, paragraph_4939,
    paragraph_4979, paragraph_5137, paragraph_5168, paragraph_5276,
    paragraph_5301, paragraph_5396, paragraph_5622, paragraph_6397,
    paragraph_6569, paragraph_7284, paragraph_7305, paragraph_7393,
    paragraph_7423, paragraph_7523, paragraph_7554, paragraph_7676,
    paragraph_7701, paragraph_7820, paragraph_7829, paragraph_7855,
    paragraph_7903, paragraph_8097, paragraph_8113, paragraph_8169,
    paragraph_8265, paragraph_8668, paragraph_8731, paragraph_9073,
    paragraph_9190, paragraph_9278, paragraph_9456, paragraph_9938,
    paragraph_10240, paragraph_10931, paragraph_10957, paragraph_11072,
    paragraph_11092, paragraph_11164, paragraph_11180, paragraph_11266,
    paragraph_11296, paragraph_11418, paragraph_11467, paragraph_11661,
    paragraph_11699, paragraph_11847, paragraph_11894, paragraph_12119,
    paragraph_12150, paragraph_12274, paragraph_12312, paragraph_12451,
    paragraph_12823, paragraph_13669, paragraph_13919, paragraph_15951,
    paragraph_16052, paragraph_16152, paragraph_16271, paragraph_16380,
    paragraph_16486, paragraph_16611, paragraph_16689, paragraph_16736,
    paragraph_16948, paragraph_16995, paragraph_17177, paragraph_17238,
    paragraph_17508, paragraph_17552, paragraph_17737, paragraph_17790,
    paragraph_18009, paragraph_18070, paragraph_18332, paragraph_18391,
    paragraph_18664, paragraph_18781, paragraph_19198, paragraph_19262,
    paragraph_19541, paragraph_19599, paragraph_19850, paragraph_19948,
    paragraph_20260, paragraph_20370, paragraph_20853, paragraph_20901,
    paragraph_21091, paragraph_21174, paragraph_21546, paragraph_21585,
    paragraph_21700, paragraph_21760, paragraph_21962, paragraph_22079,
    paragraph_22558, paragraph_22625, paragraph_22845, paragraph_22900,
    paragraph_23117, paragraph_23172, paragraph_23377, paragraph_23433,
    paragraph_23649, paragraph_23669, paragraph_23725, paragraph_23790,
    paragraph_24054, paragraph_24084, paragraph_24196, paragraph_24238,
    paragraph_24410, paragraph_24531, paragraph_25115, paragraph_25186,
    paragraph_25473, paragraph_25512, paragraph_25637, paragraph_25664,
    paragraph_25760, paragraph_25789, paragraph_25910, paragraph_25946,
    paragraph_26098, paragraph_26125, paragraph_26224, paragraph_26291,
    paragraph_26572, paragraph_26644, paragraph_26947, paragraph_26989,
    paragraph_27195, paragraph_27235, paragraph_27396, paragraph_27447,
    paragraph_27631, paragraph_27680, paragraph_27851, paragraph_27955,
    paragraph_28467, paragraph_28546, paragraph_28814, paragraph_28855,
    paragraph_29041, paragraph_29234, paragraph_29894, paragraph_30058,
    paragraph_30774, paragraph_30836, paragraph_31079, paragraph_31156,
    paragraph_31526, paragraph_31554, paragraph_31677, paragraph_31696,
    paragraph_31798, paragraph_31831, paragraph_31889, paragraph_32040,
    paragraph_32311, paragraph_32462, paragraph_32868, paragraph_33157,
    paragraph_33219, paragraph_33242]

end Lean4Terms.Corporations.Alibaba.TmallGlobal.CN.ServiceRules.Effective20250929H70aa173d
