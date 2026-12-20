import Lean4Terms.Domains.Terms.Agreement

namespace Lean4Terms.Corporations.Alibaba.Cainiao.CN.Dispatch.Effective20230710H4c0db0e4

open Lean4Terms.Agreements

-- 日期 · 版本生效日期
def paragraph_11 : Clause :=
  clause 11 "@11" "f86082db764bf4de" [] (reason := "版本生效日期")

-- 订约 · 双方对应的效果为用户与杭州菜鸟供应链订约使用千牛在线寄件
def paragraph_40 : Clause :=
  clause 40 "@40" "390012b0b5132190" [
    express .parties .effect .provider [.«用户与杭州菜鸟供应链订约使用千牛在线寄件»]]

-- 阅读 · 用户应同意前阅读理解尤其限责法律和争议
def paragraph_136 : Clause :=
  clause 136 "@136" "088153b8ced128cd" [
    express .user .duty .provider [.«同意前阅读理解尤其限责法律和争议»],
    express .provider .effect .user [.«免责限责加粗下划线»],
    express .user .permission .provider [.«咨询菜鸟客服»] { required := [.«有疑问»] }]

-- 合意 · 填写勾选并点击寄件或以其他方式同意时，用户对应的效果为全部接受
def paragraph_286 : Clause :=
  clause 286 "@286" "62f9db335f93cdaf" [
    express .user .effect .provider [.«全部接受»] { alternatives := [.«填写勾选并点击寄件», .«以其他方式同意»] },
    express .user .duty .provider [.«立即停用»] { required := [.«不同意任一条款»] }]

-- 解释 · 双方对应的效果为标题不影响含义解释
def paragraph_426 : Clause :=
  clause 426 "@426" "e912fe666de2bab2" [
    express .parties .effect .provider [.«标题不影响含义解释»],
    express .user .advice .provider [.«细读各条»]]

-- 服务 · 用户委托时，平台应统一运营并对用户负责、协调关联方提供技术信息、委托物流商线下履约
def paragraph_496 : Clause :=
  clause 496 "1.1" "a9c75aeb9e9e72cf" [
    express .provider .duty .user [.«统一运营并对用户负责», .«协调关联方提供技术信息», .«委托物流商线下履约»]
      { required := [.«用户委托»] },
    express .provider .effect .user [.«综合服务含匹配管理履约及客诉»]]

-- 系统 · 客户端与运力端技术系统均由菜鸟运营
def paragraph_653 : Clause :=
  clause 653 "1.2" "0100846f95b3c339" [] (reason := "客户端与运力端技术系统均由菜鸟运营")

-- 功能 · 平台对应的效果为订单规则价格活动管理咨询投诉等以系统页面为准
def paragraph_738 : Clause :=
  clause 738 "1.2.1" "e286dd5a5b8bf037" [
    express .provider .effect .user [.«订单规则价格活动管理咨询投诉等以系统页面为准»]]

-- 运力 · 平台对应的效果为支付宝菜鸟云打印小程序等工具功能以系统页面为准
def paragraph_860 : Clause :=
  clause 860 "1.2.2" "779bbc4d5a76f8b2" [
    express .provider .effect .user [.«支付宝菜鸟云打印小程序等工具功能以系统页面为准»]]

-- 匹配 · 填写并下单时，平台对应的效果为技术匹配物流服务商
def paragraph_944 : Clause :=
  clause 944 "1.3" "0ce214223beaa8c7" [
    express .provider .effect .user [.«技术匹配物流服务商»] { required := [.«填写并下单»] },
    express .carrier .effect .user [.«约时上门揽收核费回传单号及详情并配送至指定地址»] { required := [.«人员获指派并回传»] }]

-- 主体 · 物流企业对应的效果为物流商应具相应许可备案服务能力和资源
def paragraph_1083 : Clause :=
  clause 1083 "1.4" "8614a837e0362084" [
    express .carrier .effect .user [.«物流商应具相应许可备案服务能力和资源»]]

-- 支付宝 · 指支付宝中国网络技术有限公司
def paragraph_1232 : Clause :=
  clause 1232 "1.5" "bffab84cebdd359b" [] (reason := "指支付宝中国网络技术有限公司")

-- 大促 · 平台对应的效果为其他大促以菜鸟通知为准
def paragraph_1259 : Clause :=
  clause 1259 "1.6" "b348649c72b851c5" [
    express .provider .effect .user [.«其他大促以菜鸟通知为准»],
    express .provider .priority .user [.«服务标准按系统另行公布»]
      { required := [.«大促期间»] }
      (takesPriority := ["平日服务标准"])]
    (needs := ["平日服务标准", "活动公告"])

-- 货值 · 线上核价排除闲鱼等二手平台，线下证据独立检验
def paragraph_1337 : Clause :=
  clause 1337 "1.7" "9ce2575e43383669" [
    express .user .effect .provider [.«成交价可作有效货值»]
      { required := [.«系统在线下单», .«电商平台可核实成交价», .«支付在先与回传相差至多一百八十天», .«菜鸟确认»],
        excluded := [.«特别约定», .«二手平台交易»] },
    express .user .effect .provider [.«成交价可作有效货值»]
      { required := [.«系统在线下单», .«线下交易凭证等充分证明», .«支付在先与回传相差至多一百八十天», .«菜鸟确认»],
        excluded := [.«特别约定»] } (reading := .excludePlatformProof),
    express .user .effect .provider [.«成交价可作有效货值»]
      { required := [.«系统在线下单», .«线下交易凭证等充分证明», .«支付在先与回传相差至多一百八十天», .«菜鸟确认»],
        excluded := [.«特别约定», .«二手平台交易»] } (reading := .excludeTransaction)]

-- 下单 · 用户可填写提交订单估价评价、选购可用增值服务及保价
def paragraph_1583 : Clause :=
  clause 1583 "2.1" "e5a6860d1196d690" [
    express .user .permission .provider [.«填写提交订单估价评价», .«选购可用增值服务及保价»],
    express .provider .effect .user [.«自动代扣服务费»] { required := [.«物流商承接确认揽收»] },
    express .provider .power .user [.«不时调整服务和页面产品»],
    express .provider .effect .user [.«产品服务依页面»]]

-- 物流 · 平台应制定物流商准入和服务标准并委托履约
def paragraph_1793 : Clause :=
  clause 1793 "2.2" "0a6f4da8074fc886" [
    express .provider .duty .user [.«制定物流商准入和服务标准并委托履约»],
    express .user .duty .provider [.«向菜鸟支付物流综合服务费»],
    express .user .effect .provider [.«认可菜鸟选择的物流商»],
    express .provider .power .user [.«自主决定匹配标准质量结算运营»]]

-- 实际 · 平台对应的效果为菜鸟统一负责但未实际参与线下履约
def paragraph_1970 : Clause :=
  clause 1970 "2.3" "7042d855a6a2a55f" [
    express .provider .effect .user [.«菜鸟统一负责但未实际参与线下履约»],
    express .user .duty .carrier [.«遵守寄件安全等规定并配合实名验视»] { required := [.«使用物流商服务»] }]

-- 边界 · 平台对应的效果为责任仅限系统线上订单明列服务且未概括承诺物流商全部行为
def paragraph_2110 : Clause :=
  clause 2110 "2.4" "b9e64f809fcda12e" [
    express .provider .effect .user [.«责任仅限系统线上订单明列服务且未概括承诺物流商全部行为»],
    express .parties .priority .provider [.«单独约定为准»]
      { required := [.«绕开系统另约服务»] }
      (takesPriority := ["本系统订单范围"]),
    express .provider .permission .user [.«介入协调»] { required := [.«绕开系统另约服务», .«纠纷需协助»] },
    express .provider .disclaimer .user [.«担保和连带责任»]
      { required := [.«绕开系统另约服务»] }]
    (needs := ["本系统订单范围", "用户与物流商另约"])

-- 信息 · 系统在线下单时，用户应细填寄收资料时间类型保价并保证准确有效完整
def paragraph_2367 : Clause :=
  clause 2367 "3.1" "ddc38d81c58ac015" [
    express .user .duty .provider [.«细填寄收资料时间类型保价并保证准确有效完整»] { required := [.«系统在线下单»] },
    express .user .liability .provider [.«依填写问题承担全部责任»] { required := [.«不准确无效不全致无法顺利履行»] }]

-- 准备 · 系统在线下单时，平台对应的效果为委托物流商
def paragraph_2555 : Clause :=
  clause 2555 "3.2" "1865bb9a00ff9157" [
    express .provider .effect .user [.«委托物流商»] { required := [.«系统在线下单»] },
    express .user .duty .provider [.«到达前备妥物品和寄件人有效证件», .«配合依法验件验人»] { required := [.«系统在线下单»] },
    express .group .duty .user [.«菜鸟和物流商保障验视信息安全»] { required := [.«系统在线下单»] }]

-- 核身 · 人员到达时，用户应交件验视前核对订单对应人员身份
def paragraph_2723 : Clause :=
  clause 2723 "3.3" "938d362b8ef0879c" [
    express .user .duty .provider [.«交件验视前核对订单对应人员身份»] { required := [.«人员到达»] },
    express .user .permission .carrier [.«拒交»] { required := [.«核验不一致»] },
    express .user .liability .provider [.«自担由此损失»] { required := [.«核验不一致», .«仍交付致损»] }]

-- 实名 · 物流企业应依法采集实名信息使用线下证件实名
def paragraph_2895 : Clause :=
  clause 2895 "3.4.1" "08cbd4bf2386deaf" [
    express .carrier .duty .user [.«依法采集实名信息使用线下证件实名»]]

-- 证件 · 证件实名时，物流企业可手输或拍照识别姓名证件号
def paragraph_2959 : Clause :=
  clause 2959 "3.4.1@2959" "be4b064c8dd62524" [
    express .carrier .permission .user [.«手输或拍照识别姓名证件号»] { required := [.«证件实名»] },
    express .user .permission .carrier [.«出示所列身份证户口簿驾照通行证护照等»]
      { required := [.«证件实名»] }] (sources := [2895])

-- 信息 · 选择线下证件实名信息不符合法规时，用户应配合采集录入
def paragraph_3104 : Clause :=
  clause 3104 "3.4.2" "5f13997c8c2aa6ee" [
    express .user .duty .provider [.«配合采集录入»] { required := [.«选择线下证件实名信息不符合法规»] },
    express .user .duty .provider [.«保证真实有效完整且与寄件人一致»],
    express .provider .effect .user [.«提供给物流商后由其交邮管部门备案»] { required := [.«采集实名信息»] },
    express .carrier .power .user [.«拒绝提供服务»] { required := [.«不配合实名»] },
    express .user .liability .provider [.«承担因此责任»]
      { alternatives := [.«实名虚假», .«实名无效», .«与寄件人不符»] }]

-- 验视 · 用户应遵守法规和寄递告知
def paragraph_3337 : Clause :=
  clause 3337 "3.5" "0fe1b3b9d90345b4" [
    express .user .duty .provider [.«遵守法规和寄递告知»],
    express .user .ban .provider [.«寄递国家禁寄品»],
    express .carrier .power .user [.«拒绝服务并可依法报告»] { required := [.«寄递禁寄品»] },
    express .user .liability .provider [.«承担全部相关责任»] { required := [.«寄递禁寄品»] },
    express .carrier .power .user [.«依能力开箱后决定是否揽收»]
      { required := [.«限制寄递品»],
        excluded := [.«国家禁止寄递»] },
    express .carrier .liability .user [.«对揽收范围负责»]] (needs := ["禁限物品及贵重物品寄递告知"])

-- 凭证 · 用户应确保线上信息与包裹面单一致并索要纸质留存联
def paragraph_3577 : Clause :=
  clause 3577 "3.6" "f71351d8c1557223" [
    express .user .duty .provider [.«确保线上信息与包裹面单一致并索要纸质留存联»],
    express .provider .disclaimer .user [.«无法主张寄递履行权利所致责任»]
      { required := [.«无法据此主张权利»],
        alternatives := [.«因用户导致面单不一致», .«投诉不能证明单号或运单»] }]

-- 信息 · 以第三方平台身份下单时，平台有权自第三方取账号资质联络地址订单交易保险理赔信息
def paragraph_3815 : Clause :=
  clause 3815 "3.7" "61b5d90eb56b0d39" [
    express .provider .power .user [.«自第三方取账号资质联络地址订单交易保险理赔信息»] { required := [.«以第三方平台身份下单»] },
    express .provider .noDuty .user [.«再征单独授权»]
      { required := [.«以第三方平台身份下单»],
        excluded := [.«法律有更高要求»] },
    express .provider .duty .user [.«另行获得单独授权»] { required := [.«以第三方平台身份下单», .«法律有更高要求»] },
    express .user .effect .provider [.«无法继续使用相应服务»] { required := [.«拒绝单独授权申请», .«服务依赖必要信息»] },
    express .provider .power .user [.«向物流商或必要第三方提供披露相关信息»] { required := [.«以第三方平台身份下单»] },
    express .provider .duty .user [.«督促接收方履行安全义务»] { required := [.«提供给物流商或第三方»] },
    express .external .liability .user [.«对用户承担信息安全责任»] { required := [.«接收相关信息»] }]

-- 营销 · 为展示商品服务信息时，平台可依合法所得个人信息推送广告服务通知或商业短信
def paragraph_4239 : Clause :=
  clause 4239 "3.8" "d62397ea73750356" [
    express .provider .permission .user [.«依合法所得个人信息推送广告服务通知或商业短信»] { required := [.«为展示商品服务信息»] },
    express .provider .permission .user [.«利用合法所得个人信息问卷电话等调研»] { required := [.«为改善服务体验»] }]

-- 预估 · 平台对应的效果为预估据地址重量增值等下单内容只作参考
def paragraph_4425 : Clause :=
  clause 4425 "4.1" "0044dd1a8fa0bbb8" [
    express .provider .effect .user [.«预估据地址重量增值等下单内容只作参考»]]

-- 账单 · 平台对应的效果为依上门核重地址和增值项目统一计算
def paragraph_4550 : Clause :=
  clause 4550 "4.2" "fd6748405de273bf" [
    express .provider .effect .user [.«依上门核重地址和增值项目统一计算»],
    express .provider .priority .user [.«以系统支付账单金额为准»] (takesPriority := ["预估金额"]),
    express .user .permission .provider [.«通过电话或在线客服咨询费用»]] (needs := ["预估金额"])

-- 支付 · 用户应使用支付宝在线签约代扣支付
def paragraph_4706 : Clause :=
  clause 4706 "4.3" "4a29292abda241e6" [
    express .user .duty .provider [.«使用支付宝在线签约代扣支付»],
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
def paragraph_5160 : Clause :=
  clause 5160 "4.4" "33f2f218c564a35b" [
    express .user .duty .provider [.«遵守保价或增值约定», .«充分理解后审慎选购»] { required := [.«购买保价»] },
    express .user .duty .provider [.«事先声明»] { required := [.«寄递贵重物品»] },
    express .user .liability .provider [.«自担损失»] { required := [.«寄递贵重物品», .«因未声明且未保价导致损失»] },
    express .user .advice .provider [.«购买保价服务»] { required := [.«寄递贵重物品»] },
    express .provider .disclaimer .user [.«因提示保价产生的保证担保连带责任»]] (needs := ["保价协议", "其他增值服务说明协议"])

-- 发票 · 用户实际支付物流费，排除另有开票义务人时，用户可请求按实付额要求开票
def paragraph_5400 : Clause :=
  clause 5400 "4.5" "89c805661cc4f927" [
    express .user .claim .provider [.«按实付额要求开票»]
      { required := [.«用户实际支付物流费»],
        excluded := [.«另有开票义务人»] },
    express .provider .duty .user [.«按实付额开票»]
      { required := [.«用户实际支付物流费», .«用户要求开票»],
        excluded := [.«另有开票义务人»] },
    express .user .permission .provider [.«通过在线客服或电话申请»],
    express .provider .priority .user [.«增值或保价开票另约优先»]
      { required := [.«另有开票约定»] }
      (takesPriority := ["通常开票义务"]),
    express .provider .noDuty .user [.«开票»]
      { required := [.«另有开票义务人»] }]
    (needs := ["通常开票义务", "增值服务或保价协议"])

-- 抵扣 · 有应付物流费且发现体系内有资金账号且避免菜鸟损失时，平台有权从阿里体系内发现的有资金账号抵扣用户应付物流费
def paragraph_5546 : Clause :=
  clause 5546 "4.6" "0bc6c36cd3149300" [
    express .provider .power .user [.«从阿里体系内发现的有资金账号抵扣用户应付物流费»]
      { required := [.«有应付物流费», .«发现体系内有资金账号», .«避免菜鸟损失»] },
    express .provider .power .user [.«诉讼等追回费用损失»] { required := [.«抵扣不足弥补损失»] },
    express .user .liability .provider [.«负担所致损失含取证律师费»] { required := [.«追偿导致损失»] }]

-- 承诺 · 系统在线下单且线上与线下面单一致时，用户可请求适用菜鸟赔付承诺
def paragraph_5725 : Clause :=
  clause 5725 "5.1" "658b82b900f166cd" [
    express .user .claim .provider [.«适用菜鸟赔付承诺»] { required := [.«系统在线下单», .«线上与线下面单一致»] }]

-- 破损 · 未依约妥善保管致外包装破损并引起物品破损时，平台对应的效果为属物品破损
def paragraph_5818 : Clause :=
  clause 5818 "5.1.1" "aa169dc1ced54eb0" [
    express .provider .effect .user [.«属物品破损»]
      { required := [.«未依约妥善保管致外包装破损并引起物品破损»] }] (sources := [5725])

-- 部分 · 系统在线下单且线上与线下面单一致且属条款破损且能证明有效货值，排除保价或影响主要功能时，平台应按有效货值两成赔且最高三百元
def paragraph_5872 : Clause :=
  clause 5872 "5.1.1@5872" "e3174012fe0e28fe" [
    express .provider .duty .user [.«按有效货值两成赔且最高三百元»]
      { required := [.«系统在线下单», .«线上与线下面单一致», .«属条款破损», .«能证明有效货值»],
        excluded := [.«保价», .«影响主要功能»] },
    express .provider .duty .user [.«按至多三倍服务费赔且最高三百元»]
      { required := [.«系统在线下单», .«线上与线下面单一致», .«属条款破损»],
        excluded := [.«保价», .«影响主要功能», .«能证明有效货值»] },
    express .group .disclaimer .user [.«菜鸟及指定物流商不赔»]
      { required := [.«仅包装破损物品完好»],
        excluded := [.«保价»] }] (sources := [5725, 5818])

-- 主要 · 系统在线下单且线上与线下面单一致且属条款破损且影响主要功能，排除保价时，平台对应的效果为适用无保价丢失标准
def paragraph_6011 : Clause :=
  clause 6011 "5.1.1@6011" "b080c0761539265a" [
    express .provider .effect .user [.«适用无保价丢失标准»]
      { required := [.«系统在线下单», .«线上与线下面单一致», .«属条款破损», .«影响主要功能»],
        excluded := [.«保价»] }] (sources := [5725, 5818, 5872])
    (needs := ["本协议未保价丢失条款"])

-- 已保 · 系统在线下单且线上与线下面单一致且属条款破损且保价且有保价约定时，平台对应的效果为按保价协议赔付
def paragraph_6057 : Clause :=
  clause 6057 "5.1.1@6057" "d84525db6466320c" [
    express .provider .effect .user [.«按保价协议赔付»]
      { required := [.«系统在线下单», .«线上与线下面单一致», .«属条款破损», .«保价», .«有保价约定»] }] (sources := [5725, 5818])
    (needs := ["保价协议"])

-- 丢失 · 保留两个待定情形各自充分和同时要求的读法，已核实未丢均排除
def paragraph_6092 : Clause :=
  clause 6092 "5.1.2" "f78116b8237ab37f" [
    express .provider .effect .user [.«属物品丢失»] { required := [.«未依约妥善保管致少件或整件丢失»] },
    express .provider .effect .user [.«视为丢失»]
      { excluded := [.«双方核实未实际丢失»],
        alternatives := [.«首条物流后节点停更十四天», .«应签收时效加七天后仍无签收信息»] } (reading := .eitherDelay),
    express .provider .effect .user [.«视为丢失»]
      { required := [.«首条物流后节点停更十四天», .«应签收时效加七天后仍无签收信息»],
        excluded := [.«双方核实未实际丢失»] } (reading := .combinedDelay)] (sources := [5725])

-- 停更 · 首条物流后节点停更十四天时，平台对应的效果为停更指标成立
def paragraph_6190 : Clause :=
  clause 6190 "5.1.2.(A)" "ade26e5bf9cb0178" [
    express .provider .effect .user [.«停更指标成立»]
      { required := [.«首条物流后节点停更十四天»] }] (sources := [6092])

-- 未签 · 应签收时效加七天后仍无签收信息时，平台对应的效果为签收指标成立
def paragraph_6218 : Clause :=
  clause 6218 "5.1.2.(B)" "16565380dd9daf37" [
    express .provider .effect .user [.«签收指标成立»]
      { required := [.«应签收时效加七天后仍无签收信息»] }] (sources := [6092])

-- 整件 · 菜鸟或指定物流商给付，无证明末句是否覆盖逆向件留两读
def paragraph_6242 : Clause :=
  clause 6242 "5.1.2@6242" "5fbad604e7e76155" [
    express .user .claim .group [.«按整件有效货值赔»]
      { required := [.«系统在线下单», .«线上与线下面单一致», .«整件丢失», .«淘系逆向件», .«能证明有效货值»],
        excluded := [.«保价»] },
    express .user .claim .group [.«按整件有效货值赔且最高三百元»]
      { required := [.«系统在线下单», .«线上与线下面单一致», .«整件丢失», .«能证明有效货值»],
        excluded := [.«保价», .«淘系逆向件»] },
    express .user .claim .group [.«整件按最多三倍运费且最高三百元赔»]
      { required := [.«系统在线下单», .«线上与线下面单一致», .«整件丢失»],
        excluded := [.«保价», .«能证明有效货值»] } (reading := .allUnproven),
    express .user .claim .group [.«整件按最多三倍运费且最高三百元赔»]
      { required := [.«系统在线下单», .«线上与线下面单一致», .«整件丢失»],
        excluded := [.«保价», .«能证明有效货值», .«淘系逆向件»] } (reading := .ordinaryUnproven)] (sources := [5725, 6092, 1337])
    (needs := ["淘系逆向件定义待核"])

-- 少件 · 菜鸟或指定物流商给付，少件没有最多二字
def paragraph_6439 : Clause :=
  clause 6439 "5.1.2@6439" "65c666ada4fe854a" [
    express .user .claim .group [.«按少件有效货值赔»]
      { required := [.«系统在线下单», .«线上与线下面单一致», .«少件丢失», .«淘系逆向件», .«能证明有效货值»],
        excluded := [.«保价»] },
    express .user .claim .group [.«按少件有效货值赔且最高三百元»]
      { required := [.«系统在线下单», .«线上与线下面单一致», .«少件丢失», .«能证明有效货值»],
        excluded := [.«保价», .«淘系逆向件»] },
    express .user .claim .group [.«少件按三倍运费赔且最高三百元»]
      { required := [.«系统在线下单», .«线上与线下面单一致», .«少件丢失»],
        excluded := [.«保价», .«能证明有效货值»] } (reading := .allUnproven),
    express .user .claim .group [.«少件按三倍运费赔且最高三百元»]
      { required := [.«系统在线下单», .«线上与线下面单一致», .«少件丢失»],
        excluded := [.«保价», .«能证明有效货值», .«淘系逆向件»] } (reading := .ordinaryUnproven)] (sources := [5725, 6092, 1337])
    (needs := ["淘系逆向件定义待核"])

-- 保价 · 系统在线下单且线上与线下面单一致且属条款丢失且保价且有保价约定时，平台对应的效果为按保价协议赔付
def paragraph_6624 : Clause :=
  clause 6624 "5.1.2@6624" "821fc5b64bf81beb" [
    express .provider .effect .user [.«按保价协议赔付»]
      { required := [.«系统在线下单», .«线上与线下面单一致», .«属条款丢失», .«保价», .«有保价约定»] }] (sources := [5725, 6092])
    (needs := ["保价协议"])

-- 投诉 · 用户可致电官方客服投诉
def paragraph_6659 : Clause :=
  clause 6659 "5.2" "3e1f7ecbd8d1e276" [
    express .user .permission .provider [.«致电官方客服投诉»],
    express .group .duty .user [.«菜鸟及指定物流商直接向用户按标准赔付»] { required := [.«投诉成立»] },
    express .provider .power .user [.«最终判责»],
    express .provider .effect .user [.«不支持同单重复赔付»]]

-- 代付 · 分开按客户要求与依特别指示的收款人，不把同单赔两次
def paragraph_6777 : Clause :=
  clause 6777 "5.3.1" "7e43af0d0e5e123e" [
    express .provider .duty .external [.«优先向合作客户赔付»]
      { required := [.«代付场景», .«货物丢损等应赔», .«合作客户要求统一赔付»],
        excluded := [.«特别约定»] },
    express .external .effect .user [.«客户统一处理消费者权益»] { required := [.«统一赔付客户»] },
    express .provider .duty .user [.«依约直接赔给用户»]
      { required := [.«代付场景», .«货物丢损等应赔», .«特别指示仅赔用户»],
        excluded := [.«重复赔付»] }]
    (needs := ["合作客户定制约定"])

-- 后续 · 代付场景时，平台对应的效果为不介入合作客户与用户权益纠纷
def paragraph_6994 : Clause :=
  clause 6994 "5.3.2" "f163e48700f95221" [
    express .provider .effect .user [.«不介入合作客户与用户权益纠纷»] { required := [.«代付场景»] },
    express .provider .disclaimer .user [.«对客户处理结果承诺担保或连带责任»]
      { required := [.«代付场景»] }] (sources := [6777])

-- 权益 · 平台对应的效果为权益补贴扶持商业利益以公告或产品活动页为准
def paragraph_7102 : Clause :=
  clause 7102 "六" "170cdc41d5c5f76e" [
    express .provider .effect .user [.«权益补贴扶持商业利益以公告或产品活动页为准»],
    express .user .ban .provider [.«单独或串通欺诈异常获取优惠利益»],
    express .provider .power .user [.«没收违法违规所得», .«限制或注销账号资格», .«向用户及第三人追责»]
      { alternatives := [.«用户违规获取», .«第三人违规获取»] }]
    (needs := ["公告和活动规则"])

-- 违约 · 违反协议或违反法律法规时，平台有权屏蔽删除订单信息、暂停或终止服务、要求承担相应责任
def paragraph_7347 : Clause :=
  clause 7347 "七" "21c9526b31243f13" [
    express .provider .power .user [.«屏蔽删除订单信息», .«暂停或终止服务», .«要求承担相应责任»]
      { alternatives := [.«违反协议», .«违反法律法规»] },
    express .provider .noDuty .user [.«事先同意或提前通知»] { alternatives := [.«违反协议», .«违反法律法规»] }]

-- 免责 · 下列情形声明不承担含利润商誉使用数据名誉等损害
def paragraph_7484 : Clause :=
  clause 7484 "8.1" "6ade0bf361320f1c" [] (reason := "下列情形声明不承担含利润商誉使用数据名誉等损害")

-- 未用 · 未使用菜鸟服务引起时，平台声明免于承担相关损害
def paragraph_7560 : Clause :=
  clause 7560 "8.1@7560" "caf399b91e026109" [
    express .provider .disclaimer .user [.«相关损害»]
      { required := [.«未使用菜鸟服务引起»] }] (sources := [7484])

-- 未授权 · 第三方未授权使用账号或变更数据引起时，平台声明免于承担相关损害
def paragraph_7572 : Clause :=
  clause 7572 "8.1@7572" "56ab01598ccf072a" [
    express .provider .disclaimer .user [.«相关损害»]
      { required := [.«第三方未授权使用账号或变更数据引起»] }] (sources := [7484])

-- 误解 · 用户误解服务引起时，平台声明免于承担相关损害
def paragraph_7599 : Clause :=
  clause 7599 "8.1@7599" "1f97bdd29226ab2c" [
    express .provider .disclaimer .user [.«相关损害»] { required := [.«用户误解服务引起»] }] (sources := [7484])

-- 其他 · 其他非菜鸟原因有关服务损失时，平台声明免于承担相关损害
def paragraph_7615 : Clause :=
  clause 7615 "8.1@7615" "babf29e515165506" [
    express .provider .disclaimer .user [.«相关损害»]
      { required := [.«其他非菜鸟原因有关服务损失»] }] (sources := [7484])

-- 故障 · 不可抗力或不可控原因致系统崩溃或异常且导致服务未完成或丢记录时，平台声明免于承担未能完成或信息记录丢失责任
def paragraph_7647 : Clause :=
  clause 7647 "8.2" "d908e732d79f1a04" [
    express .provider .disclaimer .user [.«未能完成或信息记录丢失责任»]
      { required := [.«不可抗力或不可控原因致系统崩溃或异常», .«导致服务未完成或丢记录»] },
    express .provider .effort .user [.«合理善后并避免用户经济损失»]
      { required := [.«不可抗力或不可控原因致系统崩溃或异常», .«导致服务未完成或丢记录»] }]

-- 关联 · 双方对应的效果为补充服务协议和网络隐私政策并同效
def paragraph_7759 : Clause :=
  clause 7759 "9.1" "2d0cc4f24bd49a3a" [
    express .parties .effect .provider [.«补充服务协议和网络隐私政策并同效»]]
    (needs := ["菜鸟服务协议@ACM", "菜鸟网络隐私权政策@ACH"])

-- 修订 · 双方对应的效果为当前及将来规则并入同效
def paragraph_7807 : Clause :=
  clause 7807 "9.2" "0be645802519fcab" [
    express .parties .effect .provider [.«当前及将来规则并入同效»],
    express .provider .power .user [.«制修协议和规则»] { alternatives := [.«法规更新», .«产品服务规则调整需要»] },
    express .provider .duty .user [.«寄件页或官网公示»] { required := [.«制修协议或规则»] },
    express .parties .effect .provider [.«自发布日生效»] { excluded := [.«特殊约定»] },
    express .user .effect .provider [.«接受修订»] { required := [.«修订后继续使用»] }] (needs := ["已发布和未来规则"])

-- 争议 · 双方对应的效果为订立执行解释争议适用中国法
def paragraph_7999 : Clause :=
  clause 7999 "9.3" "9b7edb463b1e94d2" [
    express .parties .effect .provider [.«订立执行解释争议适用中国法»],
    express .parties .effort .provider [.«友好协商»] { required := [.«协议内容或执行争议»] },
    express .parties .duty .provider [.«向菜鸟住所地法院起诉»] { required := [.«协议内容或执行争议», .«协商不成»] }]

-- 贵重 · 寄递贵重物品时，用户被建议向物流商购买保价
def paragraph_8114 : Clause :=
  clause 8114 "@8114" "8c386b36bd1ff13d" [
    express .user .advice .provider [.«向物流商购买保价»] { required := [.«寄递贵重物品»] },
    express .provider .priority .user [.«以用户与物流商签署的寄件协议为准»]
      { required := [.«寄递贵重物品»] }
      (takesPriority := ["一般保价说明"])]
    (needs := ["一般保价说明", "寄件协议"])

-- 禁寄 · 用户不得寄递枪支仿制主要零部件弹药
def paragraph_8200 : Clause :=
  clause 8200 "1" "0af706c2451ab7b0" [
    express .user .ban .provider [.«寄递枪支仿制主要零部件弹药»]] (sources := [3337])

-- 枪支 · 用户不得寄递列举枪支仿制品及主要零部件等
def paragraph_8219 : Clause :=
  clause 8219 "1(1)" "3ce48e4da26d0272" [
    express .user .ban .provider [.«寄递列举枪支仿制品及主要零部件等»]] (sources := [8200])

-- 弹药 · 用户不得寄递弹药类所列物品等
def paragraph_8278 : Clause :=
  clause 8278 "1(2)" "9c0593b225c5d4fe" [
    express .user .ban .provider [.«寄递弹药类所列物品等»]] (sources := [8200])

-- 管制 · 用户不得寄递管制器具
def paragraph_8346 : Clause :=
  clause 8346 "2" "4633ffb69bee6899" [
    express .user .ban .provider [.«寄递管制器具»]] (sources := [3337])

-- 刀具 · 用户不得寄递管制刀具
def paragraph_8353 : Clause :=
  clause 8353 "2(1)" "aa1a37b3dd68eaf4" [
    express .user .ban .provider [.«寄递管制刀具»]] (sources := [8346])

-- 其他 · 用户不得寄递其他列举管制器具等
def paragraph_8404 : Clause :=
  clause 8404 "2(2)" "ec53b2aee20af79f" [
    express .user .ban .provider [.«寄递其他列举管制器具等»]] (sources := [8346])

-- 爆炸 · 用户不得寄递爆炸物品
def paragraph_8427 : Clause :=
  clause 8427 "3" "31bae544604a7174" [
    express .user .ban .provider [.«寄递爆炸物品»]] (sources := [3337])

-- 器材 · 用户不得寄递爆破器材
def paragraph_8434 : Clause :=
  clause 8434 "3(1)" "fdd8285cc6bb9e46" [
    express .user .ban .provider [.«寄递爆破器材»]] (sources := [8427])

-- 烟花 · 用户不得寄递烟花爆竹及该项其他列举物
def paragraph_8463 : Clause :=
  clause 8463 "3(2)" "4f3d6fe5c254ae56" [
    express .user .ban .provider [.«寄递烟花爆竹及该项其他列举物»]] (sources := [8427])

-- 其他 · 用户不得寄递其他所列爆炸物品
def paragraph_8514 : Clause :=
  clause 8514 "3(3)" "7223f488ebefbbc4" [
    express .user .ban .provider [.«寄递其他所列爆炸物品»]] (sources := [8427])

-- 气体 · 用户不得寄递压缩液化气体及其容器
def paragraph_8540 : Clause :=
  clause 8540 "4" "bd47c2c4132b53ac" [
    express .user .ban .provider [.«寄递压缩液化气体及其容器»]] (sources := [3337])

-- 易燃 · 用户不得寄递所列易燃气体等
def paragraph_8554 : Clause :=
  clause 8554 "4(1)" "71b8857a17ed10e1" [
    express .user .ban .provider [.«寄递所列易燃气体等»]] (sources := [8540])

-- 有毒 · 用户不得寄递有毒气体
def paragraph_8600 : Clause :=
  clause 8600 "4(2)" "9ef534cda2d801b0" [
    express .user .ban .provider [.«寄递有毒气体»]] (sources := [8540])

-- 其他 · 用户不得寄递易爆窒息助燃气体
def paragraph_8624 : Clause :=
  clause 8624 "4(3)" "9bb6f6bf8afff63c" [
    express .user .ban .provider [.«寄递易爆窒息助燃气体»]] (sources := [8540])

-- 液体 · 用户不得寄递易燃液体
def paragraph_8660 : Clause :=
  clause 8660 "5" "0e60a40b896181de" [
    express .user .ban .provider [.«寄递易燃液体»]] (sources := [3337])

-- 固体 · 用户不得寄递易燃固体自燃或遇水易燃物
def paragraph_8703 : Clause :=
  clause 8703 "6" "3c88ad1fcd58af4f" [
    express .user .ban .provider [.«寄递易燃固体自燃或遇水易燃物»]] (sources := [3337])

-- 固体 · 用户不得寄递易燃固体
def paragraph_8722 : Clause :=
  clause 8722 "6(1)" "d38213238851e986" [
    express .user .ban .provider [.«寄递易燃固体»]] (sources := [8703])

-- 自燃 · 用户不得寄递自燃物
def paragraph_8758 : Clause :=
  clause 8758 "6(2)" "87323252c859a00f" [
    express .user .ban .provider [.«寄递自燃物»]] (sources := [8703])

-- 遇水 · 用户不得寄递遇水易燃物
def paragraph_8788 : Clause :=
  clause 8788 "6(3)" "9189693142829e47" [
    express .user .ban .provider [.«寄递遇水易燃物»]] (sources := [8703])

-- 氧化 · 用户不得寄递氧化剂或过氧化物
def paragraph_8831 : Clause :=
  clause 8831 "7" "541b6bacacefd2f8" [
    express .user .ban .provider [.«寄递氧化剂或过氧化物»]] (sources := [3337])

-- 毒性 · 用户不得寄递毒性物质
def paragraph_8890 : Clause :=
  clause 8890 "8" "097ade67712c52f3" [
    express .user .ban .provider [.«寄递毒性物质»]] (sources := [3337])

-- 感染 · 用户不得寄递生化制品或传染感染性物质等
def paragraph_8930 : Clause :=
  clause 8930 "9" "b1d7356298e59abf" [
    express .user .ban .provider [.«寄递生化制品或传染感染性物质等»]] (sources := [3337])

-- 放射 · 用户不得寄递放射性物质
def paragraph_8997 : Clause :=
  clause 8997 "10" "8c3707a5b9b4ea32" [
    express .user .ban .provider [.«寄递放射性物质»]] (sources := [3337])

-- 腐蚀 · 用户不得寄递腐蚀性物质
def paragraph_9017 : Clause :=
  clause 9017 "11" "0b36853af191afd3" [
    express .user .ban .provider [.«寄递腐蚀性物质»]] (sources := [3337])

-- 违禁 · 用户不得寄递毒品及工具和不当用途药品化学品
def paragraph_9052 : Clause :=
  clause 9052 "12" "69cace85cdf2d94e" [
    express .user .ban .provider [.«寄递毒品及工具和不当用途药品化学品»]] (sources := [3337])

-- 药品 · 用户不得寄递本项所列毒品及麻醉精神类药品
def paragraph_9091 : Clause :=
  clause 9091 "12(1)" "c06e84dacf18125a" [
    express .user .ban .provider [.«寄递本项所列毒品及麻醉精神类药品»]] (sources := [9052])

-- 化学品 · 用户不得寄递本项所列易制毒化学品
def paragraph_9167 : Clause :=
  clause 9167 "12(2)" "d5e9f15fef4fc7d0" [
    express .user .ban .provider [.«寄递本项所列易制毒化学品»]] (sources := [9052])

-- 工具 · 用户不得寄递吸毒工具
def paragraph_9228 : Clause :=
  clause 9228 "12(3)" "fc6126189fc3a42a" [
    express .user .ban .provider [.«寄递吸毒工具»]] (sources := [9052])

-- 宣传 · 用户不得寄递非法出版印刷音像等宣传品
def paragraph_9242 : Clause :=
  clause 9242 "13" "0fa4036622b01e36" [
    express .user .ban .provider [.«寄递非法出版印刷音像等宣传品»]] (sources := [3337])

-- 器材 · 用户不得寄递间谍专用器材
def paragraph_9328 : Clause :=
  clause 9328 "14" "7e3ec9eca1aec465" [
    express .user .ban .provider [.«寄递间谍专用器材»]] (sources := [3337])

-- 伪造 · 用户不得寄递非法伪造物品
def paragraph_9391 : Clause :=
  clause 9391 "15" "c2cef7f7dd5c986c" [
    express .user .ban .provider [.«寄递非法伪造物品»]] (sources := [3337])

-- 侵权 · 用户不得寄递知识产权侵权和假冒伪劣品
def paragraph_9420 : Clause :=
  clause 9420 "16" "7395214402ee6f4b" [
    express .user .ban .provider [.«寄递知识产权侵权和假冒伪劣品»]] (sources := [3337])

-- 侵权 · 用户不得寄递侵犯专利商标著作权等物品
def paragraph_9437 : Clause :=
  clause 9437 "16(1)" "03f48eb4a716e545" [
    express .user .ban .provider [.«寄递侵犯专利商标著作权等物品»]] (sources := [9420])

-- 假冒 · 用户不得寄递假冒伪劣品
def paragraph_9471 : Clause :=
  clause 9471 "16(2)" "055504a70b403d9b" [
    express .user .ban .provider [.«寄递假冒伪劣品»]] (sources := [9420])

-- 动物 · 用户不得寄递濒危野生动物和制品
def paragraph_9511 : Clause :=
  clause 9511 "17" "b9db4e7f6856210b" [
    express .user .ban .provider [.«寄递濒危野生动物和制品»]] (sources := [3337])

-- 出境 · 用户不得寄递禁止进出境物品含涉密和传播疾病品
def paragraph_9542 : Clause :=
  clause 9542 "18" "62e81896086d1886" [
    express .user .ban .provider [.«寄递禁止进出境物品含涉密和传播疾病品»]] (sources := [3337])

-- 目录 · 用户不得寄递所引目录禁品及其他法定禁寄品
def paragraph_9610 : Clause :=
  clause 9610 "19" "5ee25a7fed7c5d5c" [
    express .user .ban .provider [.«寄递所引目录禁品及其他法定禁寄品»]] (sources := [3337])
    (needs := ["危险化学品等禁止目录", "禁止进出境物品表", "病原微生物名录第一二类"])

-- 限寄 · 下列四项为文本所载寄递限制
def paragraph_9763 : Clause :=
  clause 9763 "@9763" "c4688bf752f1f16f" [] (needs := ["禁止寄递物品管理规定"]) (reason := "下列四项为文本所载寄递限制")

-- 活物 · 用户不得邮寄活物
def paragraph_9806 : Clause :=
  clause 9806 "1@9806" "5c2f1d3930c8c9bc" [
    express .user .ban .provider [.«邮寄活物»]] (sources := [9763])

-- 手机 · 用户不得手机空运或其他非陆运
def paragraph_9816 : Clause :=
  clause 9816 "2@9816" "7824e1b17eba74be" [
    express .user .ban .provider [.«手机空运或其他非陆运»]] (sources := [9763])

-- 酒类 · 用户不得邮寄超过五十六度白酒或酒精
def paragraph_9831 : Clause :=
  clause 9831 "3@9831" "3b595560f2e8f7b6" [
    express .user .ban .provider [.«邮寄超过五十六度白酒或酒精»]] (sources := [9763])

-- 烟品 · 用户不得每人单份邮寄香烟超过两条
def paragraph_9851 : Clause :=
  clause 9851 "4@9851" "092bbf81cf57add7" [
    express .user .ban .provider [.«每人单份邮寄香烟超过两条»]] (sources := [9763])

-- 工艺 · 重货且单票保价五千元以上时，物流企业对应的效果为拒收列明工艺品
def paragraph_9890 : Clause :=
  clause 9890 "1@9890" "69908727a70301d8" [
    express .carrier .effect .user [.«拒收列明工艺品»] { required := [.«重货», .«单票保价五千元以上»] }]

-- 家具 · 重货时，平台对应的效果为所列家具机器类列入限制拒收目录
def paragraph_9966 : Clause :=
  clause 9966 "2@9966" "0134e27d295659a2" [
    express .provider .effect .user [.«所列家具机器类列入限制拒收目录»] { required := [.«重货»] }]

-- 食品 · 重货时，平台对应的效果为鲜肉鲜水产鲜蛋速冻食品列入限制拒收目录
def paragraph_9985 : Clause :=
  clause 9985 "3@9985" "b85433d6de06f26e" [
    express .provider .effect .user [.«鲜肉鲜水产鲜蛋速冻食品列入限制拒收目录»] { required := [.«重货»] }]

-- 不定 · 重货时，平台对应的效果为所列证件文件合同等不确定价值品列入限制拒收目录
def paragraph_10015 : Clause :=
  clause 10015 "4@10015" "6c28c6fd5ae94137" [
    express .provider .effect .user [.«所列证件文件合同等不确定价值品列入限制拒收目录»] { required := [.«重货»] }]

-- 易碎 · 重货，排除灯具或生活器皿类或含玻璃仪表仪器时，平台对应的效果为纯玻璃制品列入限制拒收目录
def paragraph_10072 : Clause :=
  clause 10072 "5@10072" "dcb111c3b5db605e" [
    express .provider .effect .user [.«纯玻璃制品列入限制拒收目录»]
      { required := [.«重货»],
        excluded := [.«灯具», .«生活器皿类», .«含玻璃仪表仪器»] },
    express .provider .effect .user [.«亚克力大理石及玻璃面积超最大面三成家具列入限制拒收目录»] { required := [.«重货»] }]

-- 显示 · 重货时，平台对应的效果为非原厂包装LED电视显示器显示屏列入限制拒收目录
def paragraph_10151 : Clause :=
  clause 10151 "6@10151" "34b689507907cdde" [
    express .provider .effect .user [.«非原厂包装LED电视显示器显示屏列入限制拒收目录»] { required := [.«重货»] },
    express .user .duty .provider [.«使用蜂窝纸箱»] { required := [.«重货», .«非原厂包装LED设备»] }]

-- 液晶 · 重货时，平台对应的效果为非原厂包装液晶电视显示器显示屏列入限制拒收目录
def paragraph_10211 : Clause :=
  clause 10211 "7@10211" "a662513905c184a5" [
    express .provider .effect .user [.«非原厂包装液晶电视显示器显示屏列入限制拒收目录»] { required := [.«重货»] },
    express .user .duty .provider [.«使用蜂窝纸箱»] { required := [.«重货», .«非原厂包装液晶设备»] }]

-- 等离子 · 重货时，平台对应的效果为非原厂包装等离子电视显示器显示屏列入限制拒收目录
def paragraph_10267 : Clause :=
  clause 10267 "8@10267" "9f783c64bf76a53b" [
    express .provider .effect .user [.«非原厂包装等离子电视显示器显示屏列入限制拒收目录»] { required := [.«重货»] },
    express .user .duty .provider [.«使用蜂窝纸箱»] { required := [.«重货», .«非原厂包装等离子设备»] }]

-- 特殊 · 重货时，平台对应的效果为所列特殊物及需冷藏防晒等列入限制拒收目录
def paragraph_10327 : Clause :=
  clause 10327 "9@10327" "c73d8d79eecb7a78" [
    express .provider .effect .user [.«所列特殊物及需冷藏防晒等列入限制拒收目录»] { required := [.«重货»] }]

-- 重货 · 仅有体积重量项目名，未列换算方式和标准
def paragraph_10381 : Clause :=
  clause 10381 "10@10381" "a6430fe10a7110cd" [] (reason := "仅有体积重量项目名，未列换算方式和标准")

-- 异常 · 保留原版体积单位和商家条件，不替文本补单位
def paragraph_10390 : Clause :=
  clause 10390 "11@10390" "644f4ff6c96086db" [
    express .provider .effect .user [.«异常货物列入限制拒收目录»]
      { required := [.«重货»],
        alternatives := [.«单件长三点一至五米且超五十公斤», .«单件长超五米», .«单件体积达所列三F条件», .«不合超重货操作规范», .«商家超四米», .«商家不可倒置且高超一点八米»] }]
    (needs := ["超重货操作规范"])

-- 包装 · 出厂包装且内部缓冲完整且所列三类显示设备时，平台对应的效果为原厂包装条件满足
def paragraph_10519 : Clause :=
  clause 10519 "11@10519" "38fccea1864fef90" [
    express .provider .effect .user [.«原厂包装条件满足»] { required := [.«出厂包装», .«内部缓冲完整», .«所列三类显示设备»] }]

def agreement : Agreement where
  version := "alibaba-cainiao-dispatch-cn-4c0db0e4a1c1e147"
  operator := "杭州菜鸟供应链管理有限公司（千牛在线寄件，仅考察个人实际适用时）"
  clauses := [
    paragraph_11, paragraph_40, paragraph_136, paragraph_286,
    paragraph_426, paragraph_496, paragraph_653, paragraph_738,
    paragraph_860, paragraph_944, paragraph_1083, paragraph_1232,
    paragraph_1259, paragraph_1337, paragraph_1583, paragraph_1793,
    paragraph_1970, paragraph_2110, paragraph_2367, paragraph_2555,
    paragraph_2723, paragraph_2895, paragraph_2959, paragraph_3104,
    paragraph_3337, paragraph_3577, paragraph_3815, paragraph_4239,
    paragraph_4425, paragraph_4550, paragraph_4706, paragraph_5160,
    paragraph_5400, paragraph_5546, paragraph_5725, paragraph_5818,
    paragraph_5872, paragraph_6011, paragraph_6057, paragraph_6092,
    paragraph_6190, paragraph_6218, paragraph_6242, paragraph_6439,
    paragraph_6624, paragraph_6659, paragraph_6777, paragraph_6994,
    paragraph_7102, paragraph_7347, paragraph_7484, paragraph_7560,
    paragraph_7572, paragraph_7599, paragraph_7615, paragraph_7647,
    paragraph_7759, paragraph_7807, paragraph_7999, paragraph_8114,
    paragraph_8200, paragraph_8219, paragraph_8278, paragraph_8346,
    paragraph_8353, paragraph_8404, paragraph_8427, paragraph_8434,
    paragraph_8463, paragraph_8514, paragraph_8540, paragraph_8554,
    paragraph_8600, paragraph_8624, paragraph_8660, paragraph_8703,
    paragraph_8722, paragraph_8758, paragraph_8788, paragraph_8831,
    paragraph_8890, paragraph_8930, paragraph_8997, paragraph_9017,
    paragraph_9052, paragraph_9091, paragraph_9167, paragraph_9228,
    paragraph_9242, paragraph_9328, paragraph_9391, paragraph_9420,
    paragraph_9437, paragraph_9471, paragraph_9511, paragraph_9542,
    paragraph_9610, paragraph_9763, paragraph_9806, paragraph_9816,
    paragraph_9831, paragraph_9851, paragraph_9890, paragraph_9966,
    paragraph_9985, paragraph_10015, paragraph_10072, paragraph_10151,
    paragraph_10211, paragraph_10267, paragraph_10327, paragraph_10381,
    paragraph_10390, paragraph_10519]

end Lean4Terms.Corporations.Alibaba.Cainiao.CN.Dispatch.Effective20230710H4c0db0e4
