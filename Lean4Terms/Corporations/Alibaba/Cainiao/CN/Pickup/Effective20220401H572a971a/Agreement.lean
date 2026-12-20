import Lean4Terms.Domains.Terms.Agreement

namespace Lean4Terms.Corporations.Alibaba.Cainiao.CN.Pickup.Effective20220401H572a971a

open Lean4Terms.Agreements

-- 日期 · 版本发布日期
def paragraph_18 : Clause :=
  clause 18 "@18" "65447c3238226623" [] (reason := "版本发布日期")

-- 日期 · 版本生效日期
def paragraph_42 : Clause :=
  clause 42 "@42" "dbaf994f6ad4ae5e" [] (reason := "版本生效日期")

-- 历史 · 提供历史版本索引
def paragraph_67 : Clause :=
  clause 67 "@67" "c1d6e315d4fe6b84" [] (needs := ["历史版本"]) (reason := "提供历史版本索引")

-- 订约 · 双方对应的效果为用户与杭州菜鸟供应链订约使用裹裹上门取件
def paragraph_90 : Clause :=
  clause 90 "@90" "d5edcb991be2aa8d" [
    express .parties .effect .provider [.«用户与杭州菜鸟供应链订约使用裹裹上门取件»]]

-- 阅读 · 用户应同意前阅读理解尤其限责法律和争议
def paragraph_194 : Clause :=
  clause 194 "@194" "b2d299eb7a6a0c79" [
    express .user .duty .provider [.«同意前阅读理解尤其限责法律和争议»],
    express .provider .effect .user [.«免责限责加粗下划线»],
    express .user .permission .provider [.«咨询菜鸟客服»] { required := [.«有疑问»] }]

-- 合意 · 填写勾选并点击立即下单或以其他方式同意时，用户对应的效果为全部接受
def paragraph_381 : Clause :=
  clause 381 "@381" "996969cb09677e43" [
    express .user .effect .provider [.«全部接受»] { alternatives := [.«填写勾选并点击立即下单», .«以其他方式同意»] },
    express .user .duty .provider [.«立即停用»] { required := [.«不同意任一条款»] }]

-- 解释 · 双方对应的效果为标题不影响含义解释
def paragraph_534 : Clause :=
  clause 534 "@534" "696ffe94e1c477ae" [
    express .parties .effect .provider [.«标题不影响含义解释»],
    express .user .advice .provider [.«细读各条»]]

-- 服务 · 用户委托时，平台应统一运营并对用户负责、协调关联方提供技术信息、委托物流商线下履约
def paragraph_601 : Clause :=
  clause 601 "1.1" "eb20b1e7a607c044" [
    express .provider .duty .user [.«统一运营并对用户负责», .«协调关联方提供技术信息», .«委托物流商线下履约»]
      { required := [.«用户委托»] },
    express .provider .effect .user [.«综合服务含匹配管理履约及客诉»]]

-- 系统 · 客户端与运力端技术系统均由菜鸟运营
def paragraph_766 : Clause :=
  clause 766 "1.2" "2408a056d5458c3d" [] (reason := "客户端与运力端技术系统均由菜鸟运营")

-- 功能 · 平台对应的效果为订单规则价格活动管理咨询投诉等以系统页面为准
def paragraph_863 : Clause :=
  clause 863 "1.2.1" "acc9e86a724f5cdf" [
    express .provider .effect .user [.«订单规则价格活动管理咨询投诉等以系统页面为准»]]

-- 页面 · 平台对应的效果为下单含自营及嵌入淘宝天猫闲鱼支付宝等第三方的页面
def paragraph_1007 : Clause :=
  clause 1007 "1.2.1(1)" "664d9219b0f8c248" [
    express .provider .effect .user [.«下单含自营及嵌入淘宝天猫闲鱼支付宝等第三方的页面»]] (sources := [863])

-- 接口 · 平台对应的效果为下单含接口或其他技术方式
def paragraph_1101 : Clause :=
  clause 1101 "1.2.1(2)" "6fae401d0f66484e" [
    express .provider .effect .user [.«下单含接口或其他技术方式»]] (sources := [863])

-- 运力 · 平台对应的效果为物流商裹裹镖局及包裹侠等工具功能以系统页面为准
def paragraph_1123 : Clause :=
  clause 1123 "1.2.2" "55d3ce2863340e30" [
    express .provider .effect .user [.«物流商裹裹镖局及包裹侠等工具功能以系统页面为准»]]

-- 匹配 · 填写并下单时，平台对应的效果为技术匹配并展示回传人员信息
def paragraph_1255 : Clause :=
  clause 1255 "1.3" "405bceea85f5d8ff" [
    express .provider .effect .user [.«技术匹配并展示回传人员信息»] { required := [.«填写并下单»] },
    express .carrier .effect .user [.«约时上门揽收核费回传单号及详情并配送至指定地址»] { required := [.«人员获指派并回传»] }]

-- 主体 · 物流企业对应的效果为物流商应具相应许可备案服务能力和资源
def paragraph_1422 : Clause :=
  clause 1422 "1.4" "971ad29aa45ffc1b" [
    express .carrier .effect .user [.«物流商应具相应许可备案服务能力和资源»],
    express .provider .effect .user [.«展示回传人员信息»] { required := [.«匹配成功»] }]

-- 支付宝 · 指支付宝中国网络技术有限公司
def paragraph_1614 : Clause :=
  clause 1614 "1.5" "bffab84cebdd359b" [] (reason := "指支付宝中国网络技术有限公司")

-- 大促 · 平台对应的效果为其他大促以菜鸟通知为准
def paragraph_1641 : Clause :=
  clause 1641 "1.6" "53e13a2dc95ed663" [
    express .provider .effect .user [.«其他大促以菜鸟通知为准»],
    express .provider .priority .user [.«服务标准按系统另行公布»]
      { required := [.«大促期间»] }
      (takesPriority := ["平日服务标准"])]
    (needs := ["平日服务标准", "活动公告"])

-- 货值 · 系统在线下单且阿里自有或合法运营平台可核实成交价且支付在先与回传相差至多一百八十天且菜鸟确认，排除特别约定或闲鱼交易时，用户对应的效果为成交价可作有效货值
def paragraph_1719 : Clause :=
  clause 1719 "1.7" "c0e7c562334927a6" [
    express .user .effect .provider [.«成交价可作有效货值»]
      { required := [.«系统在线下单», .«阿里自有或合法运营平台可核实成交价», .«支付在先与回传相差至多一百八十天», .«菜鸟确认»],
        excluded := [.«特别约定», .«闲鱼交易»] }]

-- 逆向 · 系统在线下单且阿里自有或合法运营平台且平台内嵌专用退货系统且针对退货场景，排除闲鱼交易或退货功能外下单时，用户对应的效果为属淘系逆向件
def paragraph_1922 : Clause :=
  clause 1922 "1.8" "b9c7bd27fa8766f2" [
    express .user .effect .provider [.«属淘系逆向件»]
      { required := [.«系统在线下单», .«阿里自有或合法运营平台», .«平台内嵌专用退货系统», .«针对退货场景»],
        excluded := [.«闲鱼交易», .«退货功能外下单»] },
    express .user .effect .provider [.«不属淘系逆向件»] { alternatives := [.«退货功能外下单», .«闲鱼交易»] }]

-- 保价 · 平台对应的效果为菜鸟提供的增值服务且所列称呼为便于理解
def paragraph_2068 : Clause :=
  clause 2068 "1.9" "88efa79bd74493d9" [
    express .provider .effect .user [.«菜鸟提供的增值服务且所列称呼为便于理解»]]

-- 下单 · 用户可填写提交订单选择时间估价评价、选购可用增值服务及保价
def paragraph_2166 : Clause :=
  clause 2166 "2.1" "672133a0580bd019" [
    express .user .permission .provider [.«填写提交订单选择时间估价评价», .«选购可用增值服务及保价»],
    express .user .permission .provider [.«在线支付服务费»] { required := [.«物流商承接确认揽收»] },
    express .provider .power .user [.«不时调整服务和页面产品»],
    express .provider .effect .user [.«产品服务依页面»]]

-- 物流 · 平台应制定物流商准入和服务标准并委托履约
def paragraph_2401 : Clause :=
  clause 2401 "2.2" "75fea11317b0f4c3" [
    express .provider .duty .user [.«制定物流商准入和服务标准并委托履约»],
    express .user .duty .provider [.«向菜鸟支付物流综合服务费»],
    express .user .effect .provider [.«认可菜鸟选择的物流商»],
    express .provider .power .user [.«自主决定匹配标准质量结算运营»]]

-- 实际 · 平台对应的效果为菜鸟统一负责但未实际参与线下履约
def paragraph_2578 : Clause :=
  clause 2578 "2.3" "abe26ba798caafad" [
    express .provider .effect .user [.«菜鸟统一负责但未实际参与线下履约»],
    express .user .duty .carrier [.«遵守寄件安全等规定并配合实名验视»] { required := [.«使用物流商服务»] }]

-- 查询 · 用户可通过客服运单或公示查询物流商
def paragraph_2719 : Clause :=
  clause 2719 "2.4" "20680fb72ca25c2f" [
    express .user .permission .provider [.«通过客服运单或公示查询物流商»],
    express .user .permission .provider [.«电话或页面求助»] { required := [.«服务有问题»] }]

-- 边界 · 平台对应的效果为责任仅限系统线上订单明列服务且未概括承诺物流商全部行为
def paragraph_2841 : Clause :=
  clause 2841 "2.5" "14a072b11be27e97" [
    express .provider .effect .user [.«责任仅限系统线上订单明列服务且未概括承诺物流商全部行为»],
    express .parties .priority .provider [.«单独约定为准»]
      { required := [.«绕开系统另约服务»] }
      (takesPriority := ["本系统订单范围"]),
    express .provider .permission .user [.«介入协调»] { required := [.«绕开系统另约服务», .«纠纷需协助»] },
    express .provider .disclaimer .user [.«担保和连带责任»]
      { required := [.«绕开系统另约服务»] }]
    (needs := ["本系统订单范围", "用户与物流商另约"])

-- 信息 · 系统在线下单时，用户应细填寄收资料时间类型保价并保证准确有效完整
def paragraph_3101 : Clause :=
  clause 3101 "3.1" "dfc340972b855856" [
    express .user .duty .provider [.«细填寄收资料时间类型保价并保证准确有效完整»] { required := [.«系统在线下单»] },
    express .user .liability .provider [.«依填写问题承担全部责任»] { required := [.«不准确无效不全致无法顺利履行»] }]

-- 准备 · 系统在线下单时，平台对应的效果为匹配物流商
def paragraph_3291 : Clause :=
  clause 3291 "3.2" "3df857bb4c1ca070" [
    express .provider .effect .user [.«匹配物流商»] { required := [.«系统在线下单»] },
    express .user .duty .provider [.«到达前备妥物品和寄件人有效证件», .«配合依法验件验人»] { required := [.«系统在线下单»] },
    express .group .duty .user [.«菜鸟和物流商保障验视信息安全»] { required := [.«系统在线下单»] }]

-- 核身 · 人员到达时，用户应交件验视前核对订单对应人员身份
def paragraph_3462 : Clause :=
  clause 3462 "3.3" "3bdf19054d6e5568" [
    express .user .duty .provider [.«交件验视前核对订单对应人员身份»] { required := [.«人员到达»] },
    express .user .permission .carrier [.«拒交»] { required := [.«核验不一致»] },
    express .user .liability .provider [.«自担由此损失»] { required := [.«核验不一致», .«仍交付致损»] }]

-- 实名 · 物流企业应依法采集实名信息含证件或账号实名
def paragraph_3634 : Clause :=
  clause 3634 "3.4.1" "0ac159026d2a4ba4" [
    express .carrier .duty .user [.«依法采集实名信息含证件或账号实名»]]

-- 证件 · 证件实名时，物流企业可手输或拍照识别姓名证件号
def paragraph_3702 : Clause :=
  clause 3702 "3.4.1(1)" "f014a6ad68c8a2d7" [
    express .carrier .permission .user [.«手输或拍照识别姓名证件号»] { required := [.«证件实名»] },
    express .user .permission .carrier [.«出示所列身份证户口簿驾照通行证护照等»]
      { required := [.«证件实名»] }] (sources := [3634])

-- 账号 · 用户可授权使用淘宝支付宝所绑姓名证件号向人员提供
def paragraph_3841 : Clause :=
  clause 3841 "3.4.1(2)" "7b8abbc56017af52" [
    express .user .permission .provider [.«授权使用淘宝支付宝所绑姓名证件号向人员提供»],
    express .carrier .effect .user [.«经包裹侠或嵌入其组件的应用采集»]
      { required := [.«选账号实名»] }] (sources := [3634])

-- 信息 · 用户应配合收集录入并保证真实有效完整且与寄件人一致
def paragraph_3994 : Clause :=
  clause 3994 "3.4.2" "3a287d302e4f4c79" [
    express .user .duty .provider [.«配合收集录入并保证真实有效完整且与寄件人一致»],
    express .provider .effect .user [.«提供给物流商后由其交邮管部门备案»] { required := [.«采集实名信息»] },
    express .carrier .power .user [.«拒绝提供服务»] { required := [.«不配合实名»] },
    express .user .liability .provider [.«承担因此责任»]
      { alternatives := [.«实名虚假», .«实名无效», .«与寄件人不符»] }]

-- 重用 · 已认证录入且再次用上门服务且同一物流商且同一人员时，平台对应的效果为预先脱敏显示最近一次实名供核验
def paragraph_4205 : Clause :=
  clause 4205 "3.4.3" "d63d242e9b5d948e" [
    express .provider .effect .user [.«预先脱敏显示最近一次实名供核验»]
      { required := [.«已认证录入», .«再次用上门服务», .«同一物流商», .«同一人员»] },
    express .carrier .duty .user [.«当场核对»] { required := [.«预显实名»] },
    express .user .duty .provider [.«配合采集正确信息»] { required := [.«现场核验不符»] },
    express .user .claim .provider [.«电话要求删除预录实名»]]

-- 验视 · 用户应遵守法规和寄递告知
def paragraph_4503 : Clause :=
  clause 4503 "@4503" "be2ddf6815da936c" [
    express .user .duty .provider [.«遵守法规和寄递告知»],
    express .user .ban .provider [.«寄递国家禁寄品»],
    express .carrier .power .user [.«拒绝服务并可依法报告»] { required := [.«寄递禁寄品»] },
    express .user .liability .provider [.«承担全部相关责任»] { required := [.«寄递禁寄品»] },
    express .carrier .power .user [.«依能力开箱后决定是否揽收»]
      { required := [.«限制寄递品»],
        excluded := [.«国家禁止寄递»] },
    express .carrier .liability .user [.«对揽收范围负责»]] (needs := ["禁限物品及贵重物品寄递告知"])

-- 凭证 · 用户应确保线上信息与包裹面单一致并索要纸质留存联
def paragraph_4727 : Clause :=
  clause 4727 "3.6" "739da8d5c0582d11" [
    express .user .duty .provider [.«确保线上信息与包裹面单一致并索要纸质留存联»],
    express .provider .disclaimer .user [.«无法主张寄递履行权利所致责任»]
      { required := [.«无法据此主张权利»],
        alternatives := [.«因用户导致面单不一致», .«投诉不能证明单号或运单»] }]

-- 信息 · 以第三方平台身份下单时，平台有权自第三方取账号资质联络地址订单交易保险理赔信息
def paragraph_4988 : Clause :=
  clause 4988 "@4988" "e0da3241d6c372dd" [
    express .provider .power .user [.«自第三方取账号资质联络地址订单交易保险理赔信息»] { required := [.«以第三方平台身份下单»] },
    express .provider .noDuty .user [.«再征单独授权»]
      { required := [.«以第三方平台身份下单»],
        excluded := [.«法律有更高要求»] },
    express .provider .duty .user [.«另行获得单独授权»] { required := [.«以第三方平台身份下单», .«法律有更高要求»] },
    express .user .effect .provider [.«无法继续使用相应服务»] { required := [.«拒绝单独授权申请», .«服务依赖必要信息»] },
    express .provider .power .user [.«向物流商或必要第三方提供披露相关信息»] { required := [.«以第三方平台身份下单»] },
    express .provider .duty .user [.«督促接收方履行安全义务»] { required := [.«提供给物流商或第三方»] },
    express .external .liability .user [.«对用户承担信息安全责任»] { required := [.«接收相关信息»] },
    express .provider .permission .user [.«用用户提供信息推送广告信息或商业短信»] { required := [.«为展示商品服务信息»] }]

-- 预估 · 平台对应的效果为预估据地址重量增值等下单内容只作参考
def paragraph_5497 : Clause :=
  clause 5497 "4.1" "38a3f9e7ccfc2c5a" [
    express .provider .effect .user [.«预估据地址重量增值等下单内容只作参考»]]

-- 账单 · 平台对应的效果为依上门核重地址和增值项目统一计算
def paragraph_5621 : Clause :=
  clause 5621 "4.2" "72b7a7da33233fd8" [
    express .provider .effect .user [.«依上门核重地址和增值项目统一计算»],
    express .provider .priority .user [.«以系统支付账单金额为准»] (takesPriority := ["预估金额"]),
    express .user .permission .provider [.«通过电话或在线客服咨询费用»]] (needs := ["预估金额"])

-- 支付 · 用户被建议通过支付宝在线或系统其他方式支付
def paragraph_5775 : Clause :=
  clause 5775 "4.3" "2543e9ca04a81d9b" [
    express .user .advice .provider [.«通过支付宝在线或系统其他方式支付»],
    express .user .duty .provider [.«留足额可对应订单或运单凭证»] { required := [.«线下交服务人员转付»] },
    express .provider .power .user [.«视为未支付»]
      { required := [.«线下交服务人员转付», .«综合调查后仍无法认定已付»],
        excluded := [.«有效足额支付证明»] },
    express .provider .power .user [.«暂停未完成部分或全部服务»]
      { required := [.«仍有未完成服务»],
        alternatives := [.«支付失败», .«未按账单足额支付»] },
    express .provider .power .user [.«催缴已完成服务款项»]
      { required := [.«已有已完成服务»],
        alternatives := [.«支付失败», .«未按账单足额支付»] },
    express .provider .power .user [.«限冻下单权限或暂停部分全部服务»] { required := [.«尚未付清欠费»] },
    express .user .liability .provider [.«自担不便并承担所致平台与物流商损失»] { required := [.«未及时付清»] },
    express .provider .power .user [.«从应赔用户款项扣未足费用及损失»] { required := [.«未及时付清», .«客诉判定菜鸟应向用户赔付»] }]

-- 保价 · 购买保价时，用户应遵守保价或增值约定、充分理解后审慎选购
def paragraph_6242 : Clause :=
  clause 6242 "4.4" "399a432ee366cdc3" [
    express .user .duty .provider [.«遵守保价或增值约定», .«充分理解后审慎选购»] { required := [.«购买保价»] },
    express .user .advice .provider [.«购买保价服务»] { required := [.«寄递贵重物品»] },
    express .provider .disclaimer .user [.«因提示保价产生的保证担保连带责任»]] (needs := ["保价协议", "其他增值服务说明协议"])

-- 发票 · 用户实际支付物流费，排除另有开票义务人时，用户可请求按实付额要求开票
def paragraph_6430 : Clause :=
  clause 6430 "4.5" "ddc6c94f034db148" [
    express .user .claim .provider [.«按实付额要求开票»]
      { required := [.«用户实际支付物流费»],
        excluded := [.«另有开票义务人»] },
    express .provider .duty .user [.«按实付额开票»]
      { required := [.«用户实际支付物流费», .«用户要求开票»],
        excluded := [.«另有开票义务人»] },
    express .user .permission .provider [.«通过在线发票入口客服或电话申请»],
    express .provider .priority .user [.«增值或保价开票另约优先»]
      { required := [.«另有开票约定»] }
      (takesPriority := ["通常开票义务"]),
    express .provider .noDuty .user [.«开票»]
      { required := [.«另有开票义务人»] }]
    (needs := ["通常开票义务", "增值服务或保价协议"])

-- 运费险 · 运费险被保险人且垫付额度内且符合适用资格，排除违反寄递法律时，平台对应的效果为按页面账单提供额度内垫付
def paragraph_6619 : Clause :=
  clause 6619 "4.6.1(1)" "869568eee1d1e84d" [
    express .provider .effect .user [.«按页面账单提供额度内垫付»]
      { required := [.«运费险被保险人», .«垫付额度内», .«符合适用资格»],
        excluded := [.«违反寄递法律»] },
    express .user .noDuty .provider [.«预付垫付范围内物流费»]
      { required := [.«获运费险垫付»] }]
    (needs := ["运费险条款", "支付页面"])

-- 理赔 · 获运费险垫付且保险认定符合理赔标准时，平台有权代用户直接领取理赔款
def paragraph_6820 : Clause :=
  clause 6820 "4.6.1(2)" "01ac4128dd5b7f9a" [
    express .provider .power .user [.«代用户直接领取理赔款»] { required := [.«获运费险垫付», .«保险认定符合理赔标准»] },
    express .provider .power .user [.«要求用户进一步支付垫付费»]
      { required := [.«获运费险垫付»],
        alternatives := [.«保险认定不符标准», .«保险另因拒付»] },
    express .user .effect .provider [.«需否支付依菜鸟通知»]
      { required := [.«获运费险垫付»],
        alternatives := [.«保险认定不符标准», .«保险另因拒付»] }] (sources := [6619])
    (needs := ["菜鸟短信推送电话等通知"])

-- 代付 · 被选定享受代付权益且代付额度内，排除违反寄递法律时，第三方对应的效果为商家或平台按页面账单代付
def paragraph_7038 : Clause :=
  clause 7038 "4.6.2(1)" "4a9dc65c44197b5e" [
    express .external .effect .user [.«商家或平台按页面账单代付»]
      { required := [.«被选定享受代付权益», .«代付额度内»],
        excluded := [.«违反寄递法律»] },
    express .user .noDuty .provider [.«支付额度内物流费»]
      { required := [.«被选定享受代付权益», .«代付额度内»],
        excluded := [.«违反寄递法律»] },
    express .user .duty .provider [.«另付超额物流费»]
      { required := [.«享受商家或第三方代付», .«超过代付额度»] }]
    (needs := ["支付页面账单"])

-- 发票 · 因特殊支付条款实际未付，排除法律法规另有规定时，平台无须向用户开票
def paragraph_7254 : Clause :=
  clause 7254 "4.6.3" "a8de4fb68cbae7ae" [
    express .provider .noDuty .user [.«向用户开票»]
      { required := [.«因特殊支付条款实际未付»],
        excluded := [.«法律法规另有规定»] }] (sources := [6619, 7038])

-- 抵扣 · 有应付物流费且发现体系内有资金账号且避免菜鸟损失时，平台有权从阿里体系内发现的有资金账号抵扣用户应付物流费
def paragraph_7305 : Clause :=
  clause 7305 "4.7" "b7e6ec4d18b0cb94" [
    express .provider .power .user [.«从阿里体系内发现的有资金账号抵扣用户应付物流费»]
      { required := [.«有应付物流费», .«发现体系内有资金账号», .«避免菜鸟损失»] },
    express .provider .power .user [.«诉讼等追回费用损失»] { required := [.«抵扣不足弥补损失»] },
    express .user .liability .provider [.«负担所致损失含取证律师费»] { required := [.«追偿导致损失»] }]

-- 承诺 · 系统在线下单且线上与线下面单一致时，用户可请求适用菜鸟赔付承诺
def paragraph_7483 : Clause :=
  clause 7483 "5.1" "e8fd0af8a97613ac" [
    express .user .claim .provider [.«适用菜鸟赔付承诺»] { required := [.«系统在线下单», .«线上与线下面单一致»] }]

-- 破损 · 未依约妥善保管致外包装破损并引起物品破损时，平台对应的效果为属物品破损
def paragraph_7579 : Clause :=
  clause 7579 "5.1.1" "bdd09b63b8aacfdc" [
    express .provider .effect .user [.«属物品破损»]
      { required := [.«未依约妥善保管致外包装破损并引起物品破损»] }] (sources := [7483])

-- 部分 · 系统在线下单且线上与线下面单一致且属条款破损且能证明有效货值，排除保价或影响主要功能时，平台应按有效货值两成赔且最高三百元
def paragraph_7632 : Clause :=
  clause 7632 "5.1.1@7632" "0eaaeced36888c4a" [
    express .provider .duty .user [.«按有效货值两成赔且最高三百元»]
      { required := [.«系统在线下单», .«线上与线下面单一致», .«属条款破损», .«能证明有效货值»],
        excluded := [.«保价», .«影响主要功能»] },
    express .provider .duty .user [.«按至多十倍服务费赔且最高三百元»]
      { required := [.«系统在线下单», .«线上与线下面单一致», .«属条款破损»],
        excluded := [.«保价», .«影响主要功能», .«能证明有效货值»] },
    express .group .disclaimer .user [.«菜鸟及指定物流商不赔»]
      { required := [.«仅包装破损物品完好»],
        excluded := [.«保价»] }] (sources := [7483, 7579])

-- 主要 · 系统在线下单且线上与线下面单一致且属条款破损且影响主要功能，排除保价时，平台对应的效果为适用无保价丢失标准
def paragraph_7773 : Clause :=
  clause 7773 "5.1.1@7773" "f8b970b1c3f6a0ef" [
    express .provider .effect .user [.«适用无保价丢失标准»]
      { required := [.«系统在线下单», .«线上与线下面单一致», .«属条款破损», .«影响主要功能»],
        excluded := [.«保价»] }] (sources := [7483, 7579, 7632])
    (needs := ["本协议未保价丢失条款"])

-- 已保 · 系统在线下单且线上与线下面单一致且属条款破损且保价且有保价约定时，平台对应的效果为按保价协议赔付
def paragraph_7820 : Clause :=
  clause 7820 "5.1.1@7820" "d84525db6466320c" [
    express .provider .effect .user [.«按保价协议赔付»]
      { required := [.«系统在线下单», .«线上与线下面单一致», .«属条款破损», .«保价», .«有保价约定»] }] (sources := [7483, 7579])
    (needs := ["保价协议"])

-- 丢失 · 保留两个待定情形各自充分和同时要求的读法，已核实未丢均排除
def paragraph_7855 : Clause :=
  clause 7855 "5.1.2" "f78116b8237ab37f" [
    express .provider .effect .user [.«属物品丢失»] { required := [.«未依约妥善保管致少件或整件丢失»] },
    express .provider .effect .user [.«视为丢失»]
      { excluded := [.«双方核实未实际丢失»],
        alternatives := [.«首条物流后节点停更四天», .«应签收时效加三天后仍无签收信息»] } (reading := .eitherDelay),
    express .provider .effect .user [.«视为丢失»]
      { required := [.«首条物流后节点停更四天», .«应签收时效加三天后仍无签收信息»],
        excluded := [.«双方核实未实际丢失»] } (reading := .combinedDelay)] (sources := [7483])

-- 停更 · 首条物流后节点停更四天时，平台对应的效果为停更指标成立
def paragraph_7953 : Clause :=
  clause 7953 "5.1.2.(A)" "13ab33e2356839fd" [
    express .provider .effect .user [.«停更指标成立»]
      { required := [.«首条物流后节点停更四天»] }] (sources := [7855])

-- 未签 · 应签收时效加三天后仍无签收信息时，平台对应的效果为签收指标成立
def paragraph_7980 : Clause :=
  clause 7980 "5.1.2.(B)" "84e80d8bd6b85530" [
    express .provider .effect .user [.«签收指标成立»]
      { required := [.«应签收时效加三天后仍无签收信息»] }] (sources := [7855])

-- 整件 · 菜鸟或指定物流商给付，无证明末句是否覆盖逆向件留两读
def paragraph_8004 : Clause :=
  clause 8004 "5.1.2@8004" "8b9e94c4ab8c7dff" [
    express .user .claim .group [.«按整件有效货值赔»]
      { required := [.«系统在线下单», .«线上与线下面单一致», .«整件丢失», .«淘系逆向件», .«能证明有效货值»],
        excluded := [.«保价»] },
    express .user .claim .group [.«按整件有效货值赔且最高六百元»]
      { required := [.«系统在线下单», .«线上与线下面单一致», .«整件丢失», .«能证明有效货值»],
        excluded := [.«保价», .«淘系逆向件»] },
    express .user .claim .group [.«整件按最多十倍运费且最高六百元赔»]
      { required := [.«系统在线下单», .«线上与线下面单一致», .«整件丢失»],
        excluded := [.«保价», .«能证明有效货值»] } (reading := .allUnproven),
    express .user .claim .group [.«整件按最多十倍运费且最高六百元赔»]
      { required := [.«系统在线下单», .«线上与线下面单一致», .«整件丢失»],
        excluded := [.«保价», .«能证明有效货值», .«淘系逆向件»] } (reading := .ordinaryUnproven)] (sources := [7483, 7855, 1719, 1922])

-- 少件 · 菜鸟或指定物流商给付，少件没有最多二字
def paragraph_8204 : Clause :=
  clause 8204 "5.1.2@8204" "11466a7435abe76f" [
    express .user .claim .group [.«按少件有效货值赔»]
      { required := [.«系统在线下单», .«线上与线下面单一致», .«少件丢失», .«淘系逆向件», .«能证明有效货值»],
        excluded := [.«保价»] },
    express .user .claim .group [.«按少件有效货值赔且最高六百元»]
      { required := [.«系统在线下单», .«线上与线下面单一致», .«少件丢失», .«能证明有效货值»],
        excluded := [.«保价», .«淘系逆向件»] },
    express .user .claim .group [.«少件按十倍运费赔且最高六百元»]
      { required := [.«系统在线下单», .«线上与线下面单一致», .«少件丢失»],
        excluded := [.«保价», .«能证明有效货值»] } (reading := .allUnproven),
    express .user .claim .group [.«少件按十倍运费赔且最高六百元»]
      { required := [.«系统在线下单», .«线上与线下面单一致», .«少件丢失»],
        excluded := [.«保价», .«能证明有效货值», .«淘系逆向件»] } (reading := .ordinaryUnproven)] (sources := [7483, 7855, 1719, 1922])

-- 保价 · 系统在线下单且线上与线下面单一致且属条款丢失且保价且有保价约定时，平台对应的效果为按保价协议赔付
def paragraph_8393 : Clause :=
  clause 8393 "5.1.2@8393" "821fc5b64bf81beb" [
    express .provider .effect .user [.«按保价协议赔付»]
      { required := [.«系统在线下单», .«线上与线下面单一致», .«属条款丢失», .«保价», .«有保价约定»] }] (sources := [7483, 7855])
    (needs := ["保价协议"])

-- 投诉 · 用户可致电官方客服投诉
def paragraph_8428 : Clause :=
  clause 8428 "5.2" "4586a8d6d0ec598f" [
    express .user .permission .provider [.«致电官方客服投诉»],
    express .group .duty .user [.«菜鸟及指定物流商直接向用户按标准赔付»] { required := [.«投诉成立»] },
    express .provider .power .user [.«最终判责»],
    express .provider .effect .user [.«不支持同单重复赔付»]]

-- 代付 · 分开按客户要求与依特别指示的收款人，不把同单赔两次
def paragraph_8550 : Clause :=
  clause 8550 "5.3.1" "bb6f0fcbc10b4a85" [
    express .provider .duty .external [.«优先向合作客户赔付»]
      { required := [.«代付场景», .«货物丢损等应赔», .«合作客户要求统一赔付»],
        excluded := [.«特别约定»] },
    express .external .effect .user [.«客户统一处理消费者权益»] { required := [.«统一赔付客户»] },
    express .provider .duty .user [.«依约直接赔给用户»]
      { required := [.«代付场景», .«货物丢损等应赔», .«特别指示仅赔用户»],
        excluded := [.«重复赔付»] }]
    (needs := ["合作客户定制约定"])

-- 后续 · 代付场景时，平台对应的效果为不介入合作客户与用户权益纠纷
def paragraph_8764 : Clause :=
  clause 8764 "5.3.2" "f163e48700f95221" [
    express .provider .effect .user [.«不介入合作客户与用户权益纠纷»] { required := [.«代付场景»] },
    express .provider .disclaimer .user [.«对客户处理结果承诺担保或连带责任»]
      { required := [.«代付场景»] }] (sources := [8550])

-- 权益 · 平台对应的效果为权益补贴扶持商业利益以公告或产品活动页为准
def paragraph_8872 : Clause :=
  clause 8872 "六" "16a2f734e45d598f" [
    express .provider .effect .user [.«权益补贴扶持商业利益以公告或产品活动页为准»],
    express .user .ban .provider [.«单独或串通欺诈异常获取优惠利益»],
    express .provider .power .user [.«没收违法违规所得», .«限制或注销账号资格», .«向用户及第三人追责»]
      { alternatives := [.«用户违规获取», .«第三人违规获取»] }]
    (needs := ["公告和活动规则"])

-- 违约 · 违反协议或违反法律法规时，平台有权屏蔽删除订单信息、暂停或终止服务、要求承担相应责任
def paragraph_9117 : Clause :=
  clause 9117 "七" "8ccc366b8b9b6e80" [
    express .provider .power .user [.«屏蔽删除订单信息», .«暂停或终止服务», .«要求承担相应责任»]
      { alternatives := [.«违反协议», .«违反法律法规»] },
    express .provider .noDuty .user [.«事先同意或提前通知»] { alternatives := [.«违反协议», .«违反法律法规»] }]

-- 免责 · 下列情形声明不承担含利润商誉使用数据名誉等损害
def paragraph_9253 : Clause :=
  clause 9253 "8.1" "a1f1f761f0b31d4d" [] (reason := "下列情形声明不承担含利润商誉使用数据名誉等损害")

-- 未用 · 未使用菜鸟服务引起时，平台声明免于承担相关损害
def paragraph_9328 : Clause :=
  clause 9328 "8.1@9328" "caf399b91e026109" [
    express .provider .disclaimer .user [.«相关损害»]
      { required := [.«未使用菜鸟服务引起»] }] (sources := [9253])

-- 未授权 · 第三方未授权使用账号或变更数据引起时，平台声明免于承担相关损害
def paragraph_9340 : Clause :=
  clause 9340 "8.1@9340" "56ab01598ccf072a" [
    express .provider .disclaimer .user [.«相关损害»]
      { required := [.«第三方未授权使用账号或变更数据引起»] }] (sources := [9253])

-- 误解 · 用户误解服务引起时，平台声明免于承担相关损害
def paragraph_9367 : Clause :=
  clause 9367 "8.1@9367" "1f97bdd29226ab2c" [
    express .provider .disclaimer .user [.«相关损害»] { required := [.«用户误解服务引起»] }] (sources := [9253])

-- 其他 · 其他非菜鸟原因有关服务损失时，平台声明免于承担相关损害
def paragraph_9383 : Clause :=
  clause 9383 "8.1@9383" "babf29e515165506" [
    express .provider .disclaimer .user [.«相关损害»]
      { required := [.«其他非菜鸟原因有关服务损失»] }] (sources := [9253])

-- 故障 · 不可抗力或不可控原因致系统崩溃或异常且导致服务未完成或丢记录时，平台声明免于承担未能完成或信息记录丢失责任
def paragraph_9415 : Clause :=
  clause 9415 "8.2" "c62306319f72f258" [
    express .provider .disclaimer .user [.«未能完成或信息记录丢失责任»]
      { required := [.«不可抗力或不可控原因致系统崩溃或异常», .«导致服务未完成或丢记录»] },
    express .provider .effort .user [.«合理善后并避免用户经济损失»]
      { required := [.«不可抗力或不可控原因致系统崩溃或异常», .«导致服务未完成或丢记录»] }]

-- 关联 · 双方对应的效果为补充服务协议和隐私保护指引并同效
def paragraph_9528 : Clause :=
  clause 9528 "9.1" "1c0f931d62350bbe" [
    express .parties .effect .provider [.«补充服务协议和隐私保护指引并同效»]] (needs := ["菜鸟服务协议", "菜鸟隐私保护指引"])

-- 修订 · 双方对应的效果为当前及将来规则并入同效
def paragraph_9573 : Clause :=
  clause 9573 "9.2" "b346a366d43059e3" [
    express .parties .effect .provider [.«当前及将来规则并入同效»],
    express .provider .power .user [.«制修协议和规则»] { alternatives := [.«法规更新», .«产品服务规则调整需要»] },
    express .provider .duty .user [.«菜鸟应用或寄件页或官网公示»] { required := [.«制修协议或规则»] },
    express .parties .effect .provider [.«自发布日生效»] { excluded := [.«特殊约定»] },
    express .user .effect .provider [.«接受修订»] { required := [.«修订后继续使用»] }] (needs := ["已发布和未来规则"])

-- 争议 · 双方对应的效果为订立执行解释争议适用中国法
def paragraph_9773 : Clause :=
  clause 9773 "9.3" "cf0e1c3429473d03" [
    express .parties .effect .provider [.«订立执行解释争议适用中国法»],
    express .parties .effort .provider [.«友好协商»] { required := [.«协议内容或执行争议»] },
    express .parties .permission .provider [.«向菜鸟住所地法院起诉»] { required := [.«协议内容或执行争议», .«协商不成»] }]

-- 贵重 · 寄递贵重物品时，用户被建议向物流商购买保价
def paragraph_9891 : Clause :=
  clause 9891 "@9891" "27c4c3e14f1f9673" [
    express .user .advice .provider [.«向物流商购买保价»] { required := [.«寄递贵重物品»] }]

-- 禁寄 · 用户不得寄递枪支仿制主要零部件弹药
def paragraph_9955 : Clause :=
  clause 9955 "1" "0af706c2451ab7b0" [
    express .user .ban .provider [.«寄递枪支仿制主要零部件弹药»]] (sources := [4503])

-- 枪支 · 用户不得寄递列举枪支仿制品及主要零部件等
def paragraph_9974 : Clause :=
  clause 9974 "1(1)" "3ce48e4da26d0272" [
    express .user .ban .provider [.«寄递列举枪支仿制品及主要零部件等»]] (sources := [9955])

-- 弹药 · 用户不得寄递弹药类所列物品等
def paragraph_10033 : Clause :=
  clause 10033 "1(2)" "9c0593b225c5d4fe" [
    express .user .ban .provider [.«寄递弹药类所列物品等»]] (sources := [9955])

-- 管制 · 用户不得寄递管制器具
def paragraph_10101 : Clause :=
  clause 10101 "2" "4633ffb69bee6899" [
    express .user .ban .provider [.«寄递管制器具»]] (sources := [4503])

-- 刀具 · 用户不得寄递管制刀具
def paragraph_10108 : Clause :=
  clause 10108 "2(1)" "aa1a37b3dd68eaf4" [
    express .user .ban .provider [.«寄递管制刀具»]] (sources := [10101])

-- 其他 · 用户不得寄递其他列举管制器具等
def paragraph_10159 : Clause :=
  clause 10159 "2(2)" "ec53b2aee20af79f" [
    express .user .ban .provider [.«寄递其他列举管制器具等»]] (sources := [10101])

-- 爆炸 · 用户不得寄递爆炸物品
def paragraph_10182 : Clause :=
  clause 10182 "3" "31bae544604a7174" [
    express .user .ban .provider [.«寄递爆炸物品»]] (sources := [4503])

-- 器材 · 用户不得寄递爆破器材
def paragraph_10189 : Clause :=
  clause 10189 "3(1)" "fdd8285cc6bb9e46" [
    express .user .ban .provider [.«寄递爆破器材»]] (sources := [10182])

-- 烟花 · 用户不得寄递烟花爆竹及该项其他列举物
def paragraph_10218 : Clause :=
  clause 10218 "3(2)" "4f3d6fe5c254ae56" [
    express .user .ban .provider [.«寄递烟花爆竹及该项其他列举物»]] (sources := [10182])

-- 其他 · 用户不得寄递其他所列爆炸物品
def paragraph_10269 : Clause :=
  clause 10269 "3(3)" "7223f488ebefbbc4" [
    express .user .ban .provider [.«寄递其他所列爆炸物品»]] (sources := [10182])

-- 气体 · 用户不得寄递压缩液化气体及其容器
def paragraph_10295 : Clause :=
  clause 10295 "4" "bd47c2c4132b53ac" [
    express .user .ban .provider [.«寄递压缩液化气体及其容器»]] (sources := [4503])

-- 易燃 · 用户不得寄递所列易燃气体等
def paragraph_10309 : Clause :=
  clause 10309 "4(1)" "71b8857a17ed10e1" [
    express .user .ban .provider [.«寄递所列易燃气体等»]] (sources := [10295])

-- 有毒 · 用户不得寄递有毒气体
def paragraph_10355 : Clause :=
  clause 10355 "4(2)" "9ef534cda2d801b0" [
    express .user .ban .provider [.«寄递有毒气体»]] (sources := [10295])

-- 其他 · 用户不得寄递易爆窒息助燃气体
def paragraph_10379 : Clause :=
  clause 10379 "4(3)" "9bb6f6bf8afff63c" [
    express .user .ban .provider [.«寄递易爆窒息助燃气体»]] (sources := [10295])

-- 液体 · 用户不得寄递易燃液体
def paragraph_10415 : Clause :=
  clause 10415 "5" "0e60a40b896181de" [
    express .user .ban .provider [.«寄递易燃液体»]] (sources := [4503])

-- 固体 · 用户不得寄递易燃固体自燃或遇水易燃物
def paragraph_10458 : Clause :=
  clause 10458 "6" "3c88ad1fcd58af4f" [
    express .user .ban .provider [.«寄递易燃固体自燃或遇水易燃物»]] (sources := [4503])

-- 固体 · 用户不得寄递易燃固体
def paragraph_10477 : Clause :=
  clause 10477 "6(1)" "d38213238851e986" [
    express .user .ban .provider [.«寄递易燃固体»]] (sources := [10458])

-- 自燃 · 用户不得寄递自燃物
def paragraph_10513 : Clause :=
  clause 10513 "6(2)" "87323252c859a00f" [
    express .user .ban .provider [.«寄递自燃物»]] (sources := [10458])

-- 遇水 · 用户不得寄递遇水易燃物
def paragraph_10543 : Clause :=
  clause 10543 "6(3)" "9189693142829e47" [
    express .user .ban .provider [.«寄递遇水易燃物»]] (sources := [10458])

-- 氧化 · 用户不得寄递氧化剂或过氧化物
def paragraph_10586 : Clause :=
  clause 10586 "7" "541b6bacacefd2f8" [
    express .user .ban .provider [.«寄递氧化剂或过氧化物»]] (sources := [4503])

-- 毒性 · 用户不得寄递毒性物质
def paragraph_10645 : Clause :=
  clause 10645 "8" "097ade67712c52f3" [
    express .user .ban .provider [.«寄递毒性物质»]] (sources := [4503])

-- 感染 · 用户不得寄递生化制品或传染感染性物质等
def paragraph_10685 : Clause :=
  clause 10685 "9" "b1d7356298e59abf" [
    express .user .ban .provider [.«寄递生化制品或传染感染性物质等»]] (sources := [4503])

-- 放射 · 用户不得寄递放射性物质
def paragraph_10752 : Clause :=
  clause 10752 "10" "8c3707a5b9b4ea32" [
    express .user .ban .provider [.«寄递放射性物质»]] (sources := [4503])

-- 腐蚀 · 用户不得寄递腐蚀性物质
def paragraph_10772 : Clause :=
  clause 10772 "11" "0b36853af191afd3" [
    express .user .ban .provider [.«寄递腐蚀性物质»]] (sources := [4503])

-- 违禁 · 用户不得寄递毒品及工具和不当用途药品化学品
def paragraph_10807 : Clause :=
  clause 10807 "12" "69cace85cdf2d94e" [
    express .user .ban .provider [.«寄递毒品及工具和不当用途药品化学品»]] (sources := [4503])

-- 药品 · 用户不得寄递本项所列毒品及麻醉精神类药品
def paragraph_10846 : Clause :=
  clause 10846 "12(1)" "c06e84dacf18125a" [
    express .user .ban .provider [.«寄递本项所列毒品及麻醉精神类药品»]] (sources := [10807])

-- 化学品 · 用户不得寄递本项所列易制毒化学品
def paragraph_10922 : Clause :=
  clause 10922 "12(2)" "d5e9f15fef4fc7d0" [
    express .user .ban .provider [.«寄递本项所列易制毒化学品»]] (sources := [10807])

-- 工具 · 用户不得寄递吸毒工具
def paragraph_10983 : Clause :=
  clause 10983 "12(3)" "fc6126189fc3a42a" [
    express .user .ban .provider [.«寄递吸毒工具»]] (sources := [10807])

-- 宣传 · 用户不得寄递非法出版印刷音像等宣传品
def paragraph_10997 : Clause :=
  clause 10997 "13" "0fa4036622b01e36" [
    express .user .ban .provider [.«寄递非法出版印刷音像等宣传品»]] (sources := [4503])

-- 器材 · 用户不得寄递间谍专用器材
def paragraph_11083 : Clause :=
  clause 11083 "14" "7e3ec9eca1aec465" [
    express .user .ban .provider [.«寄递间谍专用器材»]] (sources := [4503])

-- 伪造 · 用户不得寄递非法伪造物品
def paragraph_11146 : Clause :=
  clause 11146 "15" "c2cef7f7dd5c986c" [
    express .user .ban .provider [.«寄递非法伪造物品»]] (sources := [4503])

-- 侵权 · 用户不得寄递知识产权侵权和假冒伪劣品
def paragraph_11175 : Clause :=
  clause 11175 "16" "7395214402ee6f4b" [
    express .user .ban .provider [.«寄递知识产权侵权和假冒伪劣品»]] (sources := [4503])

-- 侵权 · 用户不得寄递侵犯专利商标著作权等物品
def paragraph_11192 : Clause :=
  clause 11192 "16(1)" "03f48eb4a716e545" [
    express .user .ban .provider [.«寄递侵犯专利商标著作权等物品»]] (sources := [11175])

-- 假冒 · 用户不得寄递假冒伪劣品
def paragraph_11226 : Clause :=
  clause 11226 "16(2)" "055504a70b403d9b" [
    express .user .ban .provider [.«寄递假冒伪劣品»]] (sources := [11175])

-- 动物 · 用户不得寄递濒危野生动物和制品
def paragraph_11266 : Clause :=
  clause 11266 "17" "b9db4e7f6856210b" [
    express .user .ban .provider [.«寄递濒危野生动物和制品»]] (sources := [4503])

-- 出境 · 用户不得寄递禁止进出境物品含涉密和传播疾病品
def paragraph_11297 : Clause :=
  clause 11297 "18" "62e81896086d1886" [
    express .user .ban .provider [.«寄递禁止进出境物品含涉密和传播疾病品»]] (sources := [4503])

-- 目录 · 用户不得寄递所引目录禁品及其他法定禁寄品
def paragraph_11365 : Clause :=
  clause 11365 "19" "5ee25a7fed7c5d5c" [
    express .user .ban .provider [.«寄递所引目录禁品及其他法定禁寄品»]] (sources := [4503])
    (needs := ["危险化学品等禁止目录", "禁止进出境物品表", "病原微生物名录第一二类"])

-- 限寄 · 下列四项为文本所载寄递限制
def paragraph_11518 : Clause :=
  clause 11518 "@11518" "c4688bf752f1f16f" [] (needs := ["禁止寄递物品管理规定"]) (reason := "下列四项为文本所载寄递限制")

-- 活物 · 用户不得邮寄活物
def paragraph_11561 : Clause :=
  clause 11561 "1@11561" "5c2f1d3930c8c9bc" [
    express .user .ban .provider [.«邮寄活物»]] (sources := [11518])

-- 手机 · 用户不得手机空运或其他非陆运
def paragraph_11571 : Clause :=
  clause 11571 "2@11571" "7824e1b17eba74be" [
    express .user .ban .provider [.«手机空运或其他非陆运»]] (sources := [11518])

-- 酒类 · 用户不得邮寄超过五十六度白酒或酒精
def paragraph_11586 : Clause :=
  clause 11586 "3@11586" "3b595560f2e8f7b6" [
    express .user .ban .provider [.«邮寄超过五十六度白酒或酒精»]] (sources := [11518])

-- 烟品 · 用户不得每人单份邮寄香烟超过两条
def paragraph_11606 : Clause :=
  clause 11606 "4@11606" "092bbf81cf57add7" [
    express .user .ban .provider [.«每人单份邮寄香烟超过两条»]] (sources := [11518])

-- 工艺 · 重货且单票保价五千元以上时，物流企业对应的效果为拒收列明工艺品
def paragraph_11645 : Clause :=
  clause 11645 "1@11645" "69908727a70301d8" [
    express .carrier .effect .user [.«拒收列明工艺品»] { required := [.«重货», .«单票保价五千元以上»] }]

-- 家具 · 重货时，平台对应的效果为所列家具机器类列入限制拒收目录
def paragraph_11721 : Clause :=
  clause 11721 "2@11721" "0134e27d295659a2" [
    express .provider .effect .user [.«所列家具机器类列入限制拒收目录»] { required := [.«重货»] }]

-- 食品 · 重货时，平台对应的效果为鲜肉鲜水产鲜蛋速冻食品列入限制拒收目录
def paragraph_11740 : Clause :=
  clause 11740 "3@11740" "b85433d6de06f26e" [
    express .provider .effect .user [.«鲜肉鲜水产鲜蛋速冻食品列入限制拒收目录»] { required := [.«重货»] }]

-- 不定 · 重货时，平台对应的效果为所列证件文件合同等不确定价值品列入限制拒收目录
def paragraph_11770 : Clause :=
  clause 11770 "4@11770" "6c28c6fd5ae94137" [
    express .provider .effect .user [.«所列证件文件合同等不确定价值品列入限制拒收目录»] { required := [.«重货»] }]

-- 易碎 · 重货，排除灯具或生活器皿类或含玻璃仪表仪器时，平台对应的效果为纯玻璃制品列入限制拒收目录
def paragraph_11827 : Clause :=
  clause 11827 "5@11827" "dcb111c3b5db605e" [
    express .provider .effect .user [.«纯玻璃制品列入限制拒收目录»]
      { required := [.«重货»],
        excluded := [.«灯具», .«生活器皿类», .«含玻璃仪表仪器»] },
    express .provider .effect .user [.«亚克力大理石及玻璃面积超最大面三成家具列入限制拒收目录»] { required := [.«重货»] }]

-- 显示 · 重货时，平台对应的效果为非原厂包装LED电视显示器显示屏列入限制拒收目录
def paragraph_11906 : Clause :=
  clause 11906 "6@11906" "34b689507907cdde" [
    express .provider .effect .user [.«非原厂包装LED电视显示器显示屏列入限制拒收目录»] { required := [.«重货»] },
    express .user .duty .provider [.«使用蜂窝纸箱»] { required := [.«重货», .«非原厂包装LED设备»] }]

-- 液晶 · 重货时，平台对应的效果为非原厂包装液晶电视显示器显示屏列入限制拒收目录
def paragraph_11966 : Clause :=
  clause 11966 "7@11966" "a662513905c184a5" [
    express .provider .effect .user [.«非原厂包装液晶电视显示器显示屏列入限制拒收目录»] { required := [.«重货»] },
    express .user .duty .provider [.«使用蜂窝纸箱»] { required := [.«重货», .«非原厂包装液晶设备»] }]

-- 等离子 · 重货时，平台对应的效果为非原厂包装等离子电视显示器显示屏列入限制拒收目录
def paragraph_12022 : Clause :=
  clause 12022 "8@12022" "9f783c64bf76a53b" [
    express .provider .effect .user [.«非原厂包装等离子电视显示器显示屏列入限制拒收目录»] { required := [.«重货»] },
    express .user .duty .provider [.«使用蜂窝纸箱»] { required := [.«重货», .«非原厂包装等离子设备»] }]

-- 特殊 · 重货时，平台对应的效果为所列特殊物及需冷藏防晒等列入限制拒收目录
def paragraph_12082 : Clause :=
  clause 12082 "9@12082" "c73d8d79eecb7a78" [
    express .provider .effect .user [.«所列特殊物及需冷藏防晒等列入限制拒收目录»] { required := [.«重货»] }]

-- 重量 · 重货且体积过大时，平台对应的效果为体积过大按体积折算重量计费
def paragraph_12136 : Clause :=
  clause 12136 "10@12136" "3e2f4b8b099b618a" [
    express .provider .effect .user [.«体积过大按体积折算重量计费»] { required := [.«重货», .«体积过大»] },
    express .provider .priority .user [.«按承运公司换算标准»]
      { required := [.«重货», .«体积过大»] }
      (takesPriority := ["其他换算标准"])]
    (needs := ["其他换算标准", "快递公司体积换算标准"])

-- 异常 · 保留原版体积单位和门店条件，不替文本补单位
def paragraph_12182 : Clause :=
  clause 12182 "11@12182" "0640d1bbbd7c5240" [
    express .provider .effect .user [.«异常货物列入限制拒收目录»]
      { required := [.«重货»],
        alternatives := [.«单件长三点一至五米且超五十公斤», .«单件长超五米», .«单件体积达所列三F条件», .«不合超重货操作规范», .«开单至合伙门店超四米», .«开单至合伙门店不可倒置且高超一点八米»] }]
    (needs := ["超重货操作规范"])

-- 包装 · 出厂包装且内部缓冲完整且所列三类显示设备时，平台对应的效果为原厂包装条件满足
def paragraph_12327 : Clause :=
  clause 12327 "@12327" "b7f1e2ae3a4403e3" [
    express .provider .effect .user [.«原厂包装条件满足»] { required := [.«出厂包装», .«内部缓冲完整», .«所列三类显示设备»] }]

def agreement : Agreement where
  version := "alibaba-cainiao-pickup-cn-572a971a308acc18"
  operator := "杭州菜鸟供应链管理有限公司，物流商承担具体线下履约"
  clauses := [
    paragraph_18, paragraph_42, paragraph_67, paragraph_90,
    paragraph_194, paragraph_381, paragraph_534, paragraph_601,
    paragraph_766, paragraph_863, paragraph_1007, paragraph_1101,
    paragraph_1123, paragraph_1255, paragraph_1422, paragraph_1614,
    paragraph_1641, paragraph_1719, paragraph_1922, paragraph_2068,
    paragraph_2166, paragraph_2401, paragraph_2578, paragraph_2719,
    paragraph_2841, paragraph_3101, paragraph_3291, paragraph_3462,
    paragraph_3634, paragraph_3702, paragraph_3841, paragraph_3994,
    paragraph_4205, paragraph_4503, paragraph_4727, paragraph_4988,
    paragraph_5497, paragraph_5621, paragraph_5775, paragraph_6242,
    paragraph_6430, paragraph_6619, paragraph_6820, paragraph_7038,
    paragraph_7254, paragraph_7305, paragraph_7483, paragraph_7579,
    paragraph_7632, paragraph_7773, paragraph_7820, paragraph_7855,
    paragraph_7953, paragraph_7980, paragraph_8004, paragraph_8204,
    paragraph_8393, paragraph_8428, paragraph_8550, paragraph_8764,
    paragraph_8872, paragraph_9117, paragraph_9253, paragraph_9328,
    paragraph_9340, paragraph_9367, paragraph_9383, paragraph_9415,
    paragraph_9528, paragraph_9573, paragraph_9773, paragraph_9891,
    paragraph_9955, paragraph_9974, paragraph_10033, paragraph_10101,
    paragraph_10108, paragraph_10159, paragraph_10182, paragraph_10189,
    paragraph_10218, paragraph_10269, paragraph_10295, paragraph_10309,
    paragraph_10355, paragraph_10379, paragraph_10415, paragraph_10458,
    paragraph_10477, paragraph_10513, paragraph_10543, paragraph_10586,
    paragraph_10645, paragraph_10685, paragraph_10752, paragraph_10772,
    paragraph_10807, paragraph_10846, paragraph_10922, paragraph_10983,
    paragraph_10997, paragraph_11083, paragraph_11146, paragraph_11175,
    paragraph_11192, paragraph_11226, paragraph_11266, paragraph_11297,
    paragraph_11365, paragraph_11518, paragraph_11561, paragraph_11571,
    paragraph_11586, paragraph_11606, paragraph_11645, paragraph_11721,
    paragraph_11740, paragraph_11770, paragraph_11827, paragraph_11906,
    paragraph_11966, paragraph_12022, paragraph_12082, paragraph_12136,
    paragraph_12182, paragraph_12327]

end Lean4Terms.Corporations.Alibaba.Cainiao.CN.Pickup.Effective20220401H572a971a
