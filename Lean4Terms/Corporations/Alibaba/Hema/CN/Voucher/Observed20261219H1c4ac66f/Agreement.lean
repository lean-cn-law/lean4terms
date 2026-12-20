import Lean4Terms.Domains.Terms.Agreement

namespace Lean4Terms.Corporations.Alibaba.Hema.CN.Voucher.Observed20261219H1c4ac66f

open Lean4Terms.Agreements

-- 审阅 · 拟购买或使用时，用户应事前通读理解并重点读免责限责与争议条款
def paragraph_20 : Clause :=
  clause 20 "@20" "23f55cbf09a5cdd4" [
    express .user .duty .provider [.«事前通读理解并重点读免责限责与争议条款»] { required := [.«拟购买或使用»] },
    express .provider .duty .user [.«粗体标注限责免责争议条款»],
    express .user .effect .provider [.«视为详阅无异议准确理解并同意遵守»] { required := [.«购买或使用本凭证»] }]

-- 标的 · 不记名实物或虚拟提货券，延期申请与批准有别
def paragraph_227 : Clause :=
  clause 227 "第一条" "94d6134b0a125766" [
    express .user .effect .provider [.«激活起三十六个月有效且无息», .«不可挂失且不可循环充值», .«单张资金限额千元»],
    express .provider .effect .user [.«过期前三天自动发起延期申请»] { required := [.«临近到期»] },
    express .user .effect .provider [.«延期每次一年可循环»] { required := [.«延期获准»] },
    express .user .duty .provider [.«先激活并绑定本人盒马应用账户»] { required := [.«使用本凭证»] }]

-- 购买人 · 日常生活消费目的且个人或单位直接从盒马官方渠道购买时，用户对应的效果为属本文件购买人
def paragraph_391 : Clause :=
  clause 391 "第一条@391" "b2c6aa0cd56112d2" [
    express .user .effect .provider [.«属本文件购买人»] { required := [.«日常生活消费目的», .«个人或单位直接从盒马官方渠道购买»] }]

-- 使用人 · 本人盒马账户绑定已激活凭证且通过绑定账户在约定范围兑付时，用户对应的效果为属本文件使用人
def paragraph_487 : Clause :=
  clause 487 "第一条@487" "5cc013c96e090e6b" [
    express .user .effect .provider [.«属本文件使用人»]
      { required := [.«本人盒马账户绑定已激活凭证», .«通过绑定账户在约定范围兑付»] }]

-- 权利 · 本凭证售出时，用户对应的效果为附带权益仅归购买人
def paragraph_566 : Clause :=
  clause 566 "第二条" "62812efe7d45da6d" [
    express .user .effect .provider [.«附带权益仅归购买人»] { required := [.«本凭证售出»] },
    express .user .effect .provider [.«使用人视为已获购买人合法授权»] { required := [.«本凭证售出», .«购买人与使用人不同»] }]

-- 渠道 · 用户应直接向盒马官方渠道购买
def paragraph_686 : Clause :=
  clause 686 "第三条" "30b16397233883a3" [
    express .user .duty .provider [.«直接向盒马官方渠道购买»],
    express .user .liability .provider [.«购买人或使用人自担损失»] { required := [.«从非官方渠道购买致损»] }]

-- 登记 · 单次购买至少一万元时，用户应购买人及代理人出具有效身份证件并留姓名或单位名证件号及联系方式
def paragraph_779 : Clause :=
  clause 779 "第四条" "5f04a14a21b55183" [
    express .user .duty .provider [.«购买人及代理人出具有效身份证件并留姓名或单位名证件号及联系方式»]
      { required := [.«单次购买至少一万元»] }]

-- 单位 · 购买人为单位时，组织对应的效果为证件可为营业执照法人证书税务登记证或组织机构代码证等
def paragraph_870 : Clause :=
  clause 870 "第四条@870" "02f4aa7dd81698a6" [
    express .organization .effect .provider [.«证件可为营业执照法人证书税务登记证或组织机构代码证等»]
      { required := [.«购买人为单位»] }] (sources := [779])

-- 个人 · 购买人为个人时，用户对应的效果为证件可为身份证军警证件港澳台通行证或护照等
def paragraph_916 : Clause :=
  clause 916 "第四条@916" "02453c126a9e3820" [
    express .user .effect .provider [.«证件可为身份证军警证件港澳台通行证或护照等»]
      { required := [.«购买人为个人»] }] (sources := [779])

-- 真实 · 用户应提供本人或本单位真实有效信息及证明
def paragraph_966 : Clause :=
  clause 966 "第四条@966" "00bf01d1d12a2f02" [
    express .user .duty .provider [.«提供本人或本单位真实有效信息及证明»],
    express .user .ban .provider [.«冒用身份或使用伪造变造证明»]] (sources := [779])

-- 支付 · 平台对应的效果为购券不支持叠加礼品卡提货券福利券优惠券等
def paragraph_1028 : Clause :=
  clause 1028 "第五条" "347ed6586eb677cd" [
    express .provider .effect .user [.«购券不支持叠加礼品卡提货券福利券优惠券等»],
    express .provider .effect .user [.«不收现金»]
      { alternatives := [.«单位单次至少五千元», .«个人单次至少五万元», .«非现场购买»] },
    express .user .duty .provider [.«经银行或支付宝付款»]
      { alternatives := [.«单位单次至少五千元», .«个人单次至少五万元», .«非现场购买»] }]

-- 开票 · 购买提货券时，平台应依法开相应金额增值税发票
def paragraph_1163 : Clause :=
  clause 1163 "第六条" "6a89a5f29ffbb5e9" [
    express .provider .duty .user [.«依法开相应金额增值税发票»] { required := [.«购买提货券»] },
    express .provider .effect .user [.«用余额购物不另开票»] { required := [.«使用提货券金额支付»] }]

-- 书面 · 需要书面购买协议时，用户应向公司提出签约需求
def paragraph_1239 : Clause :=
  clause 1239 "第六条@1239" "676cc8167322bee4" [
    express .user .duty .provider [.«向公司提出签约需求»] { required := [.«需要书面购买协议»] },
    express .provider .duty .user [.«与购买人签书面协议»] { required := [.«已提出书面签约需求»] }]

-- 检查 · 购买时时，用户应检查实物完好或虚拟凭证可绑定
def paragraph_1282 : Clause :=
  clause 1282 "第七条" "1bf106abbbe0e773" [
    express .user .duty .provider [.«检查实物完好或虚拟凭证可绑定»] { required := [.«购买时»] },
    express .user .duty .provider [.«购买当时明确要求更换»] { alternatives := [.«发现损坏», .«发现无法绑定»] }]

-- 适用 · 属购买人或使用人时，用户可在门店或盒马应用使用本凭证
def paragraph_1368 : Clause :=
  clause 1368 "第八条" "b8c47034c2f4b1ca" [
    express .user .permission .provider [.«在门店或盒马应用使用本凭证»] { required := [.«属购买人或使用人»] },
    express .provider .priority .user [.«以应用或门店公告定使用范围»] (takesPriority := ["通常适用范围"]),
    express .user .permission .provider [.«经客服电话应用查看范围»]] (needs := ["通常适用范围", "应用或门店使用范围公告"])

-- 调整 · 拟调整使用范围时，平台应调整前在应用规则中心公示
def paragraph_1461 : Clause :=
  clause 1461 "第八条@1461" "5b87c4eae6b4533b" [
    express .provider .duty .user [.«调整前在应用规则中心公示»] { required := [.«拟调整使用范围»] },
    express .user .effect .provider [.«仍适用通常退回条款»]
      { required := [.«因调整范围要求退回»] }]
    (needs := ["本规则第十八条"])

-- 激活 · 应用购买已支付时，平台对应的效果为支付后自动激活且订单详情展示识别码及密码
def paragraph_1535 : Clause :=
  clause 1535 "第九条" "22a0bf0aced12288" [
    express .provider .effect .user [.«支付后自动激活且订单详情展示识别码及密码»] { required := [.«应用购买已支付»] },
    express .provider .effect .user [.«线下自动激活»] { required := [.«现场已付», .«公司确认到账»] }]

-- 绑定 · 已激活且已绑定本人盒马账户时，用户可经盒马账户使用凭证
def paragraph_1642 : Clause :=
  clause 1642 "第十条" "ab10c1dd9ac66615" [
    express .user .permission .provider [.«经盒马账户使用凭证»] { required := [.«已激活», .«已绑定本人盒马账户»] },
    express .user .ban .provider [.«解绑凭证», .«重新绑定凭证», .«跨应用用户使用»] { required := [.«已绑定本人盒马账户»] }]

-- 范围 · 用户应按约定范围方式使用
def paragraph_1721 : Clause :=
  clause 1721 "第十一条" "bb405a40eb1fa10c" [
    express .user .duty .provider [.«按约定范围方式使用»],
    express .user .liability .provider [.«使用人自担损失»]
      { required := [.«未按本文件或购买协议使用致损»] }]
    (needs := ["购买协议"])

-- 处置 · 购买使用不合相应约定或交易违法或违反诚信或办理过程欺诈不诚信或取得不当利益或拒绝依法核实身份交易或其他损害公司及第三方合法权益时，平台有权暂停或终止使用
def paragraph_1780 : Clause :=
  clause 1780 "第十二条" "c05a0cd66d25f4b8" [
    express .provider .power .user [.«暂停或终止使用»]
      { alternatives := [.«购买使用不合相应约定», .«交易违法或违反诚信», .«办理过程欺诈不诚信或取得不当利益», .«拒绝依法核实身份交易», .«其他损害公司及第三方合法权益»] },
    express .provider .power .user [.«要求购买人或使用人赔偿»]
      { required := [.«有相应损害»],
        alternatives := [.«购买使用不合相应约定», .«交易违法或违反诚信», .«办理过程欺诈不诚信或取得不当利益», .«拒绝依法核实身份交易», .«其他损害公司及第三方合法权益»] }]

-- 购买 · 购买使用不合相应约定时，平台有权暂停或终止使用
def paragraph_1838 : Clause :=
  clause 1838 "第十二条.(一)" "da1e99383ac8ad6d" [
    express .provider .power .user [.«暂停或终止使用»]
      { required := [.«购买使用不合相应约定»] }] (sources := [1780])
    (needs := ["购买协议"])

-- 交易 · 交易违法或违反诚信时，平台有权暂停或终止使用
def paragraph_1871 : Clause :=
  clause 1871 "第十二条.(二)" "1d948f8f36e0b822" [
    express .provider .power .user [.«暂停或终止使用»] { required := [.«交易违法或违反诚信»] }] (sources := [1780])

-- 诚信 · 办理过程欺诈不诚信或取得不当利益时，平台有权暂停或终止使用
def paragraph_1912 : Clause :=
  clause 1912 "第十二条.(三)" "9aee5fb232543d18" [
    express .provider .power .user [.«暂停或终止使用»]
      { required := [.«办理过程欺诈不诚信或取得不当利益»] }] (sources := [1780])

-- 核实 · 原文从第三项跳至第五项
def paragraph_1968 : Clause :=
  clause 1968 "第十二条.(五)" "02243b9d70f92bdd" [
    express .provider .power .user [.«暂停或终止使用»] { required := [.«拒绝依法核实身份交易»] }] (sources := [1780])

-- 侵害 · 其他损害公司及第三方合法权益时，平台有权暂停或终止使用
def paragraph_2007 : Clause :=
  clause 2007 "第十二条.(六)" "cd48d44b91ca110b" [
    express .provider .power .user [.«暂停或终止使用»]
      { required := [.«其他损害公司及第三方合法权益»] }] (sources := [1780])

-- 明细 · 属购买人或使用人时，用户可经盒马应用查询余额及明细
def paragraph_2038 : Clause :=
  clause 2038 "第十三条" "f6c497d682db1677" [
    express .user .permission .provider [.«经盒马应用查询余额及明细»] { required := [.«属购买人或使用人»] }]

-- 透支 · 用户不得透支使用、直接或变相提取现金
def paragraph_2076 : Clause :=
  clause 2076 "第十四条" "94f2025c2a974874" [
    express .user .ban .provider [.«透支使用», .«直接或变相提取现金»]]

-- 退货 · 三个目的地依次为原标的、购买人其他同类凭证、使用人账户余额
def paragraph_2108 : Clause :=
  clause 2108 "第十五条" "e41b28bfa336e73b" [
    express .provider .duty .user [.«退回使用人绑定原凭证»]
      { required := [.«使用本凭证购物退货», .«原凭证存在»],
        excluded := [.«退款后超单张限额»] },
    express .provider .duty .user [.«退到购买人其他同类凭证»]
      { required := [.«使用本凭证购物退货», .«购买人有其他同类凭证»],
        excluded := [.«原凭证存在»] },
    express .provider .duty .user [.«退到购买人其他同类凭证»]
      { required := [.«使用本凭证购物退货», .«购买人有其他同类凭证», .«退款后超单张限额»] },
    express .provider .duty .user [.«退到使用人盒马账户余额»]
      { required := [.«使用本凭证购物退货»],
        excluded := [.«原凭证存在», .«购买人有其他同类凭证»] },
    express .provider .duty .user [.«退到使用人盒马账户余额»]
      { required := [.«使用本凭证购物退货», .«退款后超单张限额»],
        excluded := [.«购买人有其他同类凭证»] }]

-- 遗失 · 用户应保管凭证及账号密码相关身份信息
def paragraph_2258 : Clause :=
  clause 2258 "第十六条" "fc0b6dd6523786e4" [
    express .user .duty .provider [.«保管凭证及账号密码相关身份信息»],
    express .provider .effect .user [.«不受理挂失且遗失不补»],
    express .user .liability .provider [.«自担经济损失»] { required := [.«保管不善致遗失灭失冒用篡改或恶意冻结等»] }]

-- 补发 · 凭证因此无法使用且备齐有效身份证购买凭证及原凭证，非人为损坏或使用人盒马账户不可用或其他非购买人或使用人原因时，用户可到适用线下门店办理补发
def paragraph_2370 : Clause :=
  clause 2370 "第十七条" "8bdc1e7a8ac87768" [
    express .user .permission .provider [.«到适用线下门店办理补发»]
      { required := [.«凭证因此无法使用», .«备齐有效身份证购买凭证及原凭证»],
        alternatives := [.«非人为损坏», .«使用人盒马账户不可用», .«其他非购买人或使用人原因»] }]

-- 退回 · 将停止经营列为独立原因，通常条件按对应身份和凭证类型合取
def paragraph_2483 : Clause :=
  clause 2483 "第十八条" "bd4f6dde232458a5" [
    express .provider .permission .user [.«提供免手续费退回»]
      { required := [.«符合法律法规», .«留存身份相符», .«已交原票及付款凭证», .«从未消费该凭证», .«满足身份证明及留存要求», .«符合相应实体或虚拟办理条件», .«已满足异人同意条件或同一人»] },
    express .provider .permission .user [.«提供免手续费退回»] { required := [.«符合法律法规», .«公司终止该凭证业务»] }]

-- 身份 · 申请退回凭证时，用户应身份与购买时预留一致
def paragraph_2540 : Clause :=
  clause 2540 "第十八条.(一)" "3b338d08f953bc48" [
    express .user .duty .provider [.«身份与购买时预留一致»] { required := [.«申请退回凭证»] },
    express .user .duty .provider [.«提交使用人签字同意书及有效身份证复印件»]
      { required := [.«购买人办理退回», .«购买人与使用人不同»] }] (sources := [2483])

-- 凭证 · 申请退回凭证时，用户应出示交还原始发票原件及付款凭证
def paragraph_2622 : Clause :=
  clause 2622 "第十八条.(二)" "67ce724d8ff65f75" [
    express .user .duty .provider [.«出示交还原始发票原件及付款凭证»]
      { required := [.«申请退回凭证»] }] (sources := [2483])

-- 未用 · 从未消费该凭证时，用户对应的效果为满足通常退回未用条件
def paragraph_2653 : Clause :=
  clause 2653 "第十八条.(三)" "0dc6732c551edd5c" [
    express .user .effect .provider [.«满足通常退回未用条件»]
      { required := [.«从未消费该凭证»] }] (sources := [2483])

-- 完好 · 申请退回凭证且实体凭证时，用户应实体完好且密码覆盖区未刮开损毁
def paragraph_2672 : Clause :=
  clause 2672 "第十八条.(四)" "ed45f4ed0f7e6483" [
    express .user .duty .provider [.«实体完好且密码覆盖区未刮开损毁»]
      { required := [.«申请退回凭证», .«实体凭证»] }] (sources := [2483])

-- 登记 · 申请退回凭证时，用户应出示本人有效证件原件及留存姓名证号联系方式编号和金额等
def paragraph_2699 : Clause :=
  clause 2699 "第十八条.(五)" "9cd51c31383f7ca0" [
    express .user .duty .provider [.«出示本人有效证件原件及留存姓名证号联系方式编号和金额等»] { required := [.«申请退回凭证»] },
    express .organization .duty .provider [.«另交盖章申请及证照复印件或单位证明及授权书代理人身份证原件»]
      { required := [.«单位申请退回»] }] (sources := [2483])

-- 到场 · 原文称实体券退卡
def paragraph_2815 : Clause :=
  clause 2815 "第十八条.(六)" "baa7f5022948d8af" [
    express .user .duty .provider [.«现场办理»] { required := [.«申请退回凭证», .«实体凭证»] },
    express .provider .effect .user [.«不受理电话网上退回»] { required := [.«实体凭证»] }] (sources := [2483])

-- 虚拟 · 申请退回凭证且虚拟凭证时，用户应联系线上客服电话核实办理
def paragraph_2842 : Clause :=
  clause 2842 "第十八条.(七)" "38e581b7b493b6e4" [
    express .user .duty .provider [.«联系线上客服电话核实办理»]
      { required := [.«申请退回凭证», .«虚拟凭证»] }] (sources := [2483])

-- 去向 · 例外处原文称原购卡银行账户，依上下文按购券账户处理
def paragraph_2875 : Clause :=
  clause 2875 "第十九条" "6f394dcfd5e172e8" [
    express .provider .duty .user [.«银行转账至原购买银行账户»]
      { required := [.«购买人办理退回»],
        excluded := [.«原购买银行账户已注销»] },
    express .provider .duty .user [.«退至购买人提供的本人其他银行账户»]
      { required := [.«购买人办理退回», .«原购买银行账户已注销», .«已提供本人其他银行账户»] }]

-- 特殊 · 原文使用章程退卡的称谓
def paragraph_2956 : Clause :=
  clause 2956 "第二十条" "af93415e9ede44fa" [
    express .user .advice .provider [.«电话咨询退回事宜»] { required := [.«有疑问或特殊需求»] }]

-- 信息 · 平台应加强个人信息保护防止泄露滥用
def paragraph_3005 : Clause :=
  clause 3005 "第二十一条" "ac61117a59331e98" [
    express .provider .duty .user [.«加强个人信息保护防止泄露滥用»],
    express .provider .ban .user [.«将个人信息用于本业务外目的»]
      { excluded := [.«相关人同意», .«司法行政机关要求», .«法规另有规定»] }]

-- 争议 · 本文件引发争议时，双方应协商解决
def paragraph_3130 : Clause :=
  clause 3130 "第二十二条" "d148c6c84678676c" [
    express .parties .duty .provider [.«协商解决»] { required := [.«本文件引发争议»] },
    express .parties .effect .provider [.«适用中国法律»] { required := [.«本文件引发争议», .«协商不成»] },
    express .parties .duty .provider [.«在公司所在地有管辖权法院诉讼»] { required := [.«本文件引发争议», .«协商不成»] }]

-- 补缺 · 此处仍称书面购卡协议，与前文购券用词不同
def paragraph_3228 : Clause :=
  clause 3228 "第二十三条" "f681eaf27004c8a8" [
    express .parties .effect .provider [.«按国家法规规章及行业惯例处理»] { required := [.«本文件未尽»] },
    express .provider .priority .user [.«书面购卡协议另约优先»]
      { required := [.«书面购卡协议另有约定»] }
      (takesPriority := ["本文件相应内容"])]
    (needs := ["本文件相应内容", "书面购卡协议"])

-- 职责 · 平台对应的效果为公司负责制定修改解释
def paragraph_3289 : Clause :=
  clause 3289 "第二十四条" "67df659dfe63ee5f" [
    express .provider .effect .user [.«公司负责制定修改解释»]]

-- 落款 · 上海盒马网络科技有限公司署名
def paragraph_3314 : Clause :=
  clause 3314 "第二十四条@3314" "64d09fd927bfc3d3" [] (reason := "上海盒马网络科技有限公司署名")

-- 日期 · 落款二〇二二年四月十八日，不推定生效日
def paragraph_3327 : Clause :=
  clause 3327 "第二十四条@3327" "3889652f5d950cec" [] (reason := "落款二〇二二年四月十八日，不推定生效日")

def agreement : Agreement where
  version := "alibaba-hema-voucher-cn-1c4ac66fb21b46b8"
  operator := "上海盒马网络科技有限公司"
  clauses := [
    paragraph_20, paragraph_227, paragraph_391, paragraph_487,
    paragraph_566, paragraph_686, paragraph_779, paragraph_870,
    paragraph_916, paragraph_966, paragraph_1028, paragraph_1163,
    paragraph_1239, paragraph_1282, paragraph_1368, paragraph_1461,
    paragraph_1535, paragraph_1642, paragraph_1721, paragraph_1780,
    paragraph_1838, paragraph_1871, paragraph_1912, paragraph_1968,
    paragraph_2007, paragraph_2038, paragraph_2076, paragraph_2108,
    paragraph_2258, paragraph_2370, paragraph_2483, paragraph_2540,
    paragraph_2622, paragraph_2653, paragraph_2672, paragraph_2699,
    paragraph_2815, paragraph_2842, paragraph_2875, paragraph_2956,
    paragraph_3005, paragraph_3130, paragraph_3228, paragraph_3289,
    paragraph_3314, paragraph_3327]

end Lean4Terms.Corporations.Alibaba.Hema.CN.Voucher.Observed20261219H1c4ac66f
