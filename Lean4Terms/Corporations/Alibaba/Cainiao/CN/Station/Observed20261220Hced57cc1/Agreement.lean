import Lean4Terms.Domains.Terms.Agreement

namespace Lean4Terms.Corporations.Alibaba.Cainiao.CN.Station.Observed20261220Hced57cc1

open Lean4Terms.Agreements

-- 签约 · 用户对应的效果为与平台所选驿站缔约
def paragraph_22 : Clause :=
  clause 22 "@22" "b1fd75e78ea49052" [
    express .user .effect .station [.«与平台所选驿站缔约»],
    express .user .duty .station [.«点击同意前审慎阅读理解»]]

-- 免责 · 用户应阅读免责限责
def paragraph_123 : Clause :=
  clause 123 "@123" "85fae0e4bd6b68fc" [
    express .user .duty .station [.«阅读免责限责»]] (sources := [22])

-- 争议 · 用户应阅读法律适用和管辖
def paragraph_139 : Clause :=
  clause 139 "@139" "0a33c2dcbad3a9f3" [
    express .user .duty .station [.«阅读法律适用和管辖»]] (sources := [22])

-- 重点 · 用户应阅读其他粗体下划线要点
def paragraph_155 : Clause :=
  clause 155 "@155" "a5c7a9acc2847afb" [
    express .user .duty .station [.«阅读其他粗体下划线要点»]] (sources := [22])

-- 咨询 · 有疑问时，用户可咨询客服
def paragraph_172 : Clause :=
  clause 172 "@172" "62e9a7696da39bad" [
    express .user .permission .provider [.«咨询客服»] { required := [.«有疑问»] }]

-- 接受 · 依提示阅读并点选同意时，用户对应的效果为接受全部协议
def paragraph_198 : Clause :=
  clause 198 "@198" "3d4150c479928332" [
    express .user .effect .station [.«接受全部协议»] { required := [.«依提示阅读并点选同意»] },
    express .user .duty .station [.«立即停止签约放弃服务»] { required := [.«不同意任一条款»] }]

-- 驿站 · 平台对应的效果为所列驿站商标权归菜鸟
def paragraph_300 : Clause :=
  clause 300 "@300" "2c4b60336eb9002d" [
    express .provider .effect .user [.«所列驿站商标权归菜鸟»],
    express .station .effect .user [.«第三方自费提供场地人员设备受托提供代派代寄等服务»]]

-- 物流 · 物流企业定义段所称乙方未在开头明确定义，不据此改写代寄缔约主体
def paragraph_457 : Clause :=
  clause 457 "@457" "779eea9008271b34" [
    express .external .effect .user [.«乙方保证许可备案和签署及寄递主体资格»]]

-- 代寄 · 物流商与用户均授权时，驿站对应的效果为经授权提供代揽代寄临时保管
def paragraph_544 : Clause :=
  clause 544 "@544" "a5a4e181f7eee95a" [
    express .station .effect .user [.«经授权提供代揽代寄临时保管»] { required := [.«物流商与用户均授权»] },
    express .user .effect .station [.«视为授权代寄»] { required := [.«选择代寄站点»] },
    express .user .effect .station [.«交件付费后站点向物流商转交寄递费与包裹»] { required := [.«到站实际委托»] }]

-- 平台 · 平台对应的效果为菜鸟提供技术服务
def paragraph_718 : Clause :=
  clause 718 "@718" "5deedaeda79a6d2f" [
    express .provider .effect .user [.«菜鸟提供技术服务»],
    express .user .permission .provider [.«填发订单保价估价查询评价»],
    express .user .permission .provider [.«在线支付运费»] { required := [.«物流商承接确认揽收»] },
    express .provider .power .user [.«不时优化升级调整产品服务»],
    express .provider .effect .user [.«依平台页面»]]

-- 标识 · 平台可技术匹配站点
def paragraph_900 : Clause :=
  clause 900 "@900" "5536cdf848d2adc6" [
    express .provider .permission .user [.«技术匹配站点»],
    express .user .effect .carrier [.«寄递关系在用户与物流企业间»],
    express .provider .effect .user [.«菜鸟不参与寄递关系不因官方合作标识改变»]]

-- 责任 · 用户对应的效果为代寄双方为用户和站点
def paragraph_1060 : Clause :=
  clause 1060 "@1060" "94fa40f6b457022d" [
    express .user .effect .station [.«代寄双方为用户和站点»],
    express .user .effect .carrier [.«寄递关系在用户与物流企业间»],
    express .provider .disclaimer .user [.«对驿站或物流商与用户权利义务担保或连带责任»]]

-- 流程 · 用户应依页面流程指定驿站
def paragraph_1159 : Clause :=
  clause 1159 "@1159" "cc4e8d0c266bd6b2" [
    express .user .duty .station [.«依页面流程指定驿站»],
    express .station .power .user [.«拒收»] { required := [.«未按正常流程生成订单»] },
    express .user .liability .station [.«承担由此损失»] { required := [.«未按正常流程生成订单», .«因此拒收致损»] }]

-- 体积 · 普通包裹和圆卷使用各自几何指标
def paragraph_1298 : Clause :=
  clause 1298 "@1298" "02639d89f8108c5f" [
    express .station .power .user [.«拒收»]
      { required := [.«普通包裹»],
        alternatives := [.«最长边超过五十五厘米», .«三边合计超一百一十厘米»] } (reading := .distinctShapes),
    express .station .power .user [.«拒收»]
      { alternatives := [.«最长边超过五十五厘米», .«三边合计超一百一十厘米»] } (reading := .allShapes),
    express .station .power .user [.«拒收»]
      { required := [.«圆卷»],
        alternatives := [.«长超九十厘米», .«直径加长超一百一十厘米»] }]

-- 破损 · 收件时外包装明显破损时，驿站有权拒收
def paragraph_1391 : Clause :=
  clause 1391 "@1391" "bad36436f3cd57dd" [
    express .station .power .user [.«拒收»] { required := [.«收件时外包装明显破损»] }]

-- 交易 · 站点获授权且为本协议目的时，驿站可知悉并使用相关交易信息含收件人姓名和联系方式
def paragraph_1427 : Clause :=
  clause 1427 "@1427" "7529adc8013204f0" [
    express .station .permission .user [.«知悉并使用相关交易信息含收件人姓名和联系方式»]
      { required := [.«站点获授权», .«为本协议目的»] }]

-- 赔偿 · 转交物流商之前且站点保管不当致丢失少件破损，驿站故意或驿站重大过失时，驿站应赔偿寄件损失
def paragraph_1486 : Clause :=
  clause 1486 "@1486" "bb09fb64ca457d72" [
    express .station .duty .user [.«赔偿寄件损失»]
      { required := [.«转交物流商之前», .«站点保管不当致丢失少件破损»],
        alternatives := [.«驿站故意», .«驿站重大过失»] },
    express .user .duty .carrier [.«直接向物流商主张»] { required := [.«物流企业原因致丢失少件破损»] },
    express .carrier .duty .user [.«赔偿寄件损失»] { required := [.«物流企业原因致丢失少件破损»] }]

-- 禁寄 · 寄递列明禁止物品时，驿站对应的效果为拒收
def paragraph_1618 : Clause :=
  clause 1618 "@1618" "85522c2f679acd60" [
    express .station .effect .user [.«拒收»] { required := [.«寄递列明禁止物品»] }] (needs := ["禁止寄递物品管理规定"])

-- 贵重 · 寄递贵重物品时，用户被建议委托站点向物流商购买保价
def paragraph_1691 : Clause :=
  clause 1691 "@1691" "3135ade5dafb92b5" [
    express .user .advice .station [.«委托站点向物流商购买保价»] { required := [.«寄递贵重物品»] }]

-- 运费 · 平台对应的效果为页面参考价不等于实际应付
def paragraph_1766 : Clause :=
  clause 1766 "@1766" "897ca775cf38adfa" [
    express .provider .effect .user [.«页面参考价不等于实际应付»],
    express .parties .priority .provider [.«依所选物流商收费标准»]
      { required := [.«到站实际委托»] }
      (takesPriority := ["页面参考价"])]
    (needs := ["页面参考价", "物流企业收费标准"])

-- 填单 · 系统在线下单时，用户应细填寄件收件联系地址物品类型并保证准确有效完整
def paragraph_1868 : Clause :=
  clause 1868 "@1868" "c6fa7c88be28691a" [
    express .user .duty .provider [.«细填寄件收件联系地址物品类型并保证准确有效完整»] { required := [.«系统在线下单»] },
    express .user .liability .provider [.«承担因此全部责任»] { required := [.«用户信息不准无效不全致无法寄递»] }]

-- 单据 · 用户应确保线上线下寄件信息完全一致
def paragraph_2014 : Clause :=
  clause 2014 "@2014" "45ee6f0a7f33757a" [
    express .user .duty .carrier [.«确保线上线下寄件信息完全一致»],
    express .group .disclaimer .user [.«菜鸟或站点不担无法主张权利责任»]
      { required := [.«无法据此向物流商主张权利»],
        alternatives := [.«因用户导致面单含实名不一致», .«投诉不能证明单号或运单»] }]

-- 验视 · 驿站对应的效果为受物流商委托代寄
def paragraph_2212 : Clause :=
  clause 2212 "@2212" "f3558ddfef85bec5" [
    express .station .effect .user [.«受物流商委托代寄»],
    express .carrier .duty .user [.«依法严格执行实名与开箱验视»],
    express .provider .effect .carrier [.«菜鸟提供核验技术支持»]]

-- 扫码 · 用户可用支付宝实名或阿里实人通行证提供实名
def paragraph_2370 : Clause :=
  clause 2370 "(1)" "b4605ed081b15e70" [
    express .user .permission .carrier [.«用支付宝实名或阿里实人通行证提供实名»]]

-- 证件 · 用户可出示所列有效证件
def paragraph_2443 : Clause :=
  clause 2443 "(2)" "c3013fafd9cfa600" [
    express .user .permission .carrier [.«出示所列有效证件»],
    express .carrier .permission .user [.«手动输入或拍照识别有效证件信息»] { required := [.«当场出示有效证件»] }]

-- 身份 · 用户应配合快递员采集录入并保证真实有效完整且与订单一致
def paragraph_2558 : Clause :=
  clause 2558 "(3)" "a7a07dea27e1a481" [
    express .user .duty .carrier [.«配合快递员采集录入并保证真实有效完整且与订单一致»],
    express .carrier .effect .authority [.«最终向邮政管理机关备案»],
    express .provider .permission .user [.«用支付宝或阿里预留实名快速核验»],
    express .provider .permission .user [.«将预留信息脱敏展示供现场核验»] { required := [.«录入与预留不一致»] },
    express .user .duty .provider [.«配合采集正确信息»] { required := [.«现场核验不符»] },
    express .provider .power .user [.«拒绝代寄»] { required := [.«现场核验不符»], excluded := [.«配合采集正确信息»] },
    express .carrier .power .user [.«拒绝寄递»] { required := [.«现场核验不符»], excluded := [.«配合采集正确信息»] },
    express .provider .power .user [.«拒绝代寄»]
      { alternatives := [.«实名虚假», .«实名无效», .«实名不完整», .«与寄件人不符»] },
    express .carrier .power .user [.«拒绝寄递»]
      { alternatives := [.«实名虚假», .«实名无效», .«实名不完整», .«与寄件人不符»] },
    express .user .liability .provider [.«承担因此责任»]
      { alternatives := [.«实名虚假», .«实名无效», .«实名不完整», .«与寄件人不符»] }]

-- 开箱 · 用户应配合站点或快递员验视并遵守寄递告知
def paragraph_3050 : Clause :=
  clause 3050 "@3050" "5c602f0d376e991a" [
    express .user .duty .group [.«配合站点或快递员验视并遵守寄递告知»],
    express .user .ban .provider [.«寄递国家禁寄品»],
    express .station .power .user [.«拒绝揽收并依法报告»] { required := [.«寄递禁寄品»] },
    express .carrier .power .user [.«拒绝揽收并依法报告»] { required := [.«寄递禁寄品»] },
    express .user .liability .provider [.«承担全部相关责任»] { required := [.«寄递禁寄品»] },
    express .carrier .power .user [.«验视后依能力决定揽收»]
      { excluded := [.«国家禁止寄递»],
        alternatives := [.«限制寄递品», .«贵重品», .«重物等»] },
    express .carrier .liability .user [.«对揽收范围负责»]] (needs := ["禁限物品及贵重物品寄递告知"])

-- 信息 · 以第三方平台身份下单时，平台有权自第三方取账号资质联络地址订单交易保险理赔信息
def paragraph_3308 : Clause :=
  clause 3308 "@3308" "e0da3241d6c372dd" [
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

-- 优惠 · 用户不得单独或串通欺诈异常获取优惠利益
def paragraph_3815 : Clause :=
  clause 3815 "@3815" "555f38a2f9f7b576" [
    express .user .ban .provider [.«单独或串通欺诈异常获取优惠利益»],
    express .provider .effect .user [.«以公告和活动规则为准»],
    express .provider .power .user [.«没收违规所得注销账号资格并追责»]
      { required := [.«违规获取»] }]
    (needs := ["公告和活动规则"])

-- 处理 · 违反协议或违反法律法规时，平台有权屏蔽删除订单信息、暂停或终止服务、要求承担相应责任
def paragraph_3978 : Clause :=
  clause 3978 "@3978" "115eb07d0241a3b8" [
    express .provider .power .user [.«屏蔽删除订单信息», .«暂停或终止服务», .«要求承担相应责任»]
      { alternatives := [.«违反协议», .«违反法律法规»] },
    express .provider .noDuty .user [.«事先同意或提前通知»] { alternatives := [.«违反协议», .«违反法律法规»] }]

-- 故障 · 不可抗力或不可控原因致系统崩溃或异常且导致服务未完成或丢记录时，平台声明免于承担未能完成或信息记录丢失责任
def paragraph_4095 : Clause :=
  clause 4095 "@4095" "cb6e5d72564c90d0" [
    express .provider .disclaimer .user [.«未能完成或信息记录丢失责任»]
      { required := [.«不可抗力或不可控原因致系统崩溃或异常», .«导致服务未完成或丢记录»] },
    express .provider .effort .user [.«合理善后并避免用户经济损失»]
      { required := [.«不可抗力或不可控原因致系统崩溃或异常», .«导致服务未完成或丢记录»] }]

-- 修订 · 双方对应的效果为当前及将来规则并入同效
def paragraph_4188 : Clause :=
  clause 4188 "@4188" "f42d840b86c4e515" [
    express .parties .effect .provider [.«当前及将来规则并入同效»],
    express .provider .power .user [.«制修协议和规则»]
      { alternatives := [.«法规更新», .«产品服务优化», .«规则升级调整需要»] },
    express .provider .duty .user [.«平台公示通知»] { required := [.«制修协议或规则»] },
    express .user .effect .provider [.«接受修订»] { required := [.«修订后继续使用»] }] (needs := ["已发布和未来规则"])

-- 争议 · 双方对应的效果为订立执行解释争议适用中国法
def paragraph_4361 : Clause :=
  clause 4361 "@4361" "01e20594e1427172" [
    express .parties .effect .provider [.«订立执行解释争议适用中国法»],
    express .parties .effort .provider [.«友好协商»] { required := [.«协议内容或执行争议»] },
    express .parties .duty .provider [.«向菜鸟住所地法院起诉»] { required := [.«协议内容或执行争议», .«协商不成»] }]

-- 生效 · 点选同意时，双方对应的效果为点选同意后生效
def paragraph_4443 : Clause :=
  clause 4443 "@4443" "eac295aaabf14a46" [
    express .parties .effect .provider [.«点选同意后生效»] { required := [.«点选同意»] },
    express .parties .priority .provider [.«生效时间按菜鸟系统标记»]
      (takesPriority := ["其他时间记录"])]
    (needs := ["其他时间记录"])

-- 转让 · 尽管开篇由站点缔约，末句明点菜鸟
def paragraph_4483 : Clause :=
  clause 4483 "@4483" "835362986cde2fc7" [
    express .provider .power .user [.«转让本协议权利义务给第三方»] { required := [.«提前五工作日通知»] },
    express .user .effect .provider [.«不持异议»] { required := [.«提前五工作日通知»] }]

def agreement : Agreement where
  version := "alibaba-cainiao-station-cn-ced57cc1ffe8722e"
  operator := "用户所选菜鸟驿站，物流企业提供寄递，菜鸟提供技术服务"
  clauses := [
    paragraph_22, paragraph_123, paragraph_139, paragraph_155,
    paragraph_172, paragraph_198, paragraph_300, paragraph_457,
    paragraph_544, paragraph_718, paragraph_900, paragraph_1060,
    paragraph_1159, paragraph_1298, paragraph_1391, paragraph_1427,
    paragraph_1486, paragraph_1618, paragraph_1691, paragraph_1766,
    paragraph_1868, paragraph_2014, paragraph_2212, paragraph_2370,
    paragraph_2443, paragraph_2558, paragraph_3050, paragraph_3308,
    paragraph_3815, paragraph_3978, paragraph_4095, paragraph_4188,
    paragraph_4361, paragraph_4443, paragraph_4483]

end Lean4Terms.Corporations.Alibaba.Cainiao.CN.Station.Observed20261220Hced57cc1
