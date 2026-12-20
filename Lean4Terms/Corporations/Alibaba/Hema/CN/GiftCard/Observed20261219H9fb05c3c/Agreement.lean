import Lean4Terms.Domains.Terms.Agreement

namespace Lean4Terms.Corporations.Alibaba.Hema.CN.GiftCard.Observed20261219H9fb05c3c

open Lean4Terms.Agreements

-- 审阅 · 拟购买或使用时，用户应事前通读理解并重点读免责限责与争议条款
def paragraph_20 : Clause :=
  clause 20 "@20" "398067a1b15d6e12" [
    express .user .duty .provider [.«事前通读理解并重点读免责限责与争议条款»] { required := [.«拟购买或使用»] },
    express .provider .duty .user [.«粗体标注限责免责争议条款»],
    express .user .effect .provider [.«视为详阅无异议准确理解并同意遵守»] { required := [.«购买或使用本凭证»] }]

-- 范围 · 平台对应的效果为上海盒马网络科技有限公司制定章程
def paragraph_228 : Clause :=
  clause 228 "第一条" "8b57bd1cf1d9c6d3" [
    express .provider .effect .user [.«上海盒马网络科技有限公司制定章程»],
    express .parties .effect .provider [.«发行出售兑付退换注销购买使用转让挂补等适用本章程»]]

-- 标的 · 不可挂失的实物卡或不记名虚拟卡，自动申请延期不等于已延期
def paragraph_392 : Clause :=
  clause 392 "第二条" "f756c8b1cda9ac32" [
    express .user .effect .provider [.«激活起三十六个月有效且无息», .«不可挂失且不可循环充值», .«单张资金限额千元»],
    express .provider .effect .user [.«过期前三天自动发起延期申请»] { required := [.«临近到期»] },
    express .user .effect .provider [.«延期每次一年可循环»] { required := [.«延期获准»] },
    express .user .duty .provider [.«先激活并绑定本人盒马应用账户»] { required := [.«使用本凭证»] }]

-- 购买人 · 日常生活消费目的且个人或单位直接从盒马官方渠道购买时，用户对应的效果为属本文件购买人
def paragraph_573 : Clause :=
  clause 573 "第二条@573" "6c06e738375df149" [
    express .user .effect .provider [.«属本文件购买人»] { required := [.«日常生活消费目的», .«个人或单位直接从盒马官方渠道购买»] }]

-- 使用人 · 本人盒马账户绑定已激活凭证且通过绑定账户在约定范围兑付时，用户对应的效果为属本文件使用人
def paragraph_673 : Clause :=
  clause 673 "第二条@673" "2c193ebb944e1378" [
    express .user .effect .provider [.«属本文件使用人»]
      { required := [.«本人盒马账户绑定已激活凭证», .«通过绑定账户在约定范围兑付»] }]

-- 权利 · 本凭证售出时，用户对应的效果为附带权益仅归购买人
def paragraph_753 : Clause :=
  clause 753 "第三条" "3e96d9d1b24ff2af" [
    express .user .effect .provider [.«附带权益仅归购买人»] { required := [.«本凭证售出»] },
    express .user .effect .provider [.«使用人视为已获购买人合法授权»] { required := [.«本凭证售出», .«购买人与使用人不同»] }]

-- 渠道 · 用户应直接向盒马官方渠道购买
def paragraph_873 : Clause :=
  clause 873 "第四条" "d3de7eca1e79e90f" [
    express .user .duty .provider [.«直接向盒马官方渠道购买»],
    express .user .liability .provider [.«购买人或使用人自担损失»] { required := [.«从非官方渠道购买致损»] }]

-- 登记 · 本条由购卡人转称购券人，依上下文按本标的处理
def paragraph_966 : Clause :=
  clause 966 "第五条" "2b3b3b8c7ddac7be" [
    express .user .duty .provider [.«购买人及代理人出具有效身份证件并留姓名或单位名证件号及联系方式»]
      { required := [.«单次购买至少一万元»] }]

-- 单位 · 购买人为单位时，组织对应的效果为证件可为营业执照法人证书税务登记证或组织机构代码证等
def paragraph_1057 : Clause :=
  clause 1057 "第五条@1057" "544aa8f6a70d6e67" [
    express .organization .effect .provider [.«证件可为营业执照法人证书税务登记证或组织机构代码证等»]
      { required := [.«购买人为单位»] }] (sources := [966])

-- 个人 · 购买人为个人时，用户对应的效果为证件可为身份证军警证件港澳台通行证或护照等
def paragraph_1103 : Clause :=
  clause 1103 "第五条@1103" "6c96c625004976b0" [
    express .user .effect .provider [.«证件可为身份证军警证件港澳台通行证或护照等»]
      { required := [.«购买人为个人»] }] (sources := [966])

-- 真实 · 用户应提供本人或本单位真实有效信息及证明
def paragraph_1153 : Clause :=
  clause 1153 "第五条@1153" "548e97149034931e" [
    express .user .duty .provider [.«提供本人或本单位真实有效信息及证明»],
    express .user .ban .provider [.«冒用身份或使用伪造变造证明»]] (sources := [966])

-- 支付 · 平台对应的效果为购卡不支持叠加礼品卡福利券优惠券等
def paragraph_1215 : Clause :=
  clause 1215 "第六条" "b1f147867793b720" [
    express .provider .effect .user [.«购卡不支持叠加礼品卡福利券优惠券等»],
    express .provider .effect .user [.«不收现金»]
      { alternatives := [.«单位单次至少五千元», .«个人单次至少五万元», .«非现场购买»] },
    express .user .duty .provider [.«经银行或支付宝付款»]
      { alternatives := [.«单位单次至少五千元», .«个人单次至少五万元», .«非现场购买»] }]

-- 查询 · 拟购卡时，用户应事前至上海协同监管平台查对接情况和评级
def paragraph_1344 : Clause :=
  clause 1344 "第七条" "2a505892f812d23d" [
    express .user .duty .provider [.«事前至上海协同监管平台查对接情况和评级»] { required := [.«拟购卡»] },
    express .user .effect .provider [.«视为已查询并接受基本情况»]
      { required := [.«已购卡»] }]
    (needs := ["上海市单用途预付消费卡协同监管服务平台"])

-- 开票 · 段内名称作购物卡，保留该称谓
def paragraph_1495 : Clause :=
  clause 1495 "第七条@1495" "0a414280a7ca962c" [
    express .provider .duty .user [.«依法开相应金额增值税普通发票»] { required := [.«买盒马购物卡»] },
    express .provider .effect .user [.«用余额购物不另开票»] { required := [.«使用购物卡金额支付»] }]

-- 书面 · 需要书面购买协议时，用户应向公司提出签约需求
def paragraph_1569 : Clause :=
  clause 1569 "第七条@1569" "432d56b2ecd15325" [
    express .user .duty .provider [.«向公司提出签约需求»] { required := [.«需要书面购买协议»] },
    express .provider .duty .user [.«与购买人签书面协议»] { required := [.«已提出书面签约需求»] }]

-- 检查 · 购买时时，用户应检查实物完好或虚拟凭证可绑定
def paragraph_1612 : Clause :=
  clause 1612 "第八条" "70ba270983f6bd21" [
    express .user .duty .provider [.«检查实物完好或虚拟凭证可绑定»] { required := [.«购买时»] },
    express .user .duty .provider [.«购买当时明确要求更换»] { alternatives := [.«发现损坏», .«发现无法绑定»] }]

-- 余额 · 购卡次日时，用户可经协同监管平台查余额
def paragraph_1685 : Clause :=
  clause 1685 "第八条@1685" "6e0ffeacf8d0fca6" [
    express .user .permission .provider [.«经协同监管平台查余额»] { required := [.«购卡次日»] }]

-- 适用 · 属购买人或使用人时，用户可在门店或盒马应用使用本凭证
def paragraph_1740 : Clause :=
  clause 1740 "第九条" "12ba1f12b7c90408" [
    express .user .permission .provider [.«在门店或盒马应用使用本凭证»] { required := [.«属购买人或使用人»] },
    express .provider .priority .user [.«以应用或门店公告定使用范围»] (takesPriority := ["通常适用范围"]),
    express .user .permission .provider [.«经客服电话应用或链接查看范围»]]
    (needs := ["通常适用范围", "盒马礼品卡提货券使用范围@AHS"])

-- 调整 · 拟调整使用范围时，平台应调整前在应用规则中心公示
def paragraph_1850 : Clause :=
  clause 1850 "第九条@1850" "0e4e6b301b28ffd5" [
    express .provider .duty .user [.«调整前在应用规则中心公示»] { required := [.«拟调整使用范围»] },
    express .user .effect .provider [.«仍适用通常退回条款»]
      { required := [.«因调整范围要求退回»] }]
    (needs := ["本章程第十九条"])

-- 激活 · 应用购买已支付时，平台对应的效果为支付后自动激活且订单详情展示识别码及密码
def paragraph_1924 : Clause :=
  clause 1924 "第十条" "e5038f8bb9477d13" [
    express .provider .effect .user [.«支付后自动激活且订单详情展示识别码及密码»] { required := [.«应用购买已支付»] },
    express .provider .effect .user [.«线下自动激活»] { required := [.«现场已付», .«公司确认到账»] }]

-- 绑定 · 已激活且已绑定本人盒马账户时，用户可经盒马账户使用凭证
def paragraph_2031 : Clause :=
  clause 2031 "第十一条" "4286ccd891af9208" [
    express .user .permission .provider [.«经盒马账户使用凭证»] { required := [.«已激活», .«已绑定本人盒马账户»] },
    express .user .ban .provider [.«解绑凭证», .«重新绑定凭证», .«跨应用用户使用»] { required := [.«已绑定本人盒马账户»] }]

-- 范围 · 用户应按约定范围方式使用
def paragraph_2111 : Clause :=
  clause 2111 "第十二条" "dfddebd03ea61fae" [
    express .user .duty .provider [.«按约定范围方式使用»],
    express .user .liability .provider [.«使用人自担损失»]
      { required := [.«未按本文件或购买协议使用致损»] }]
    (needs := ["购买协议"])

-- 处置 · 购买使用不合相应约定或交易违法或违反诚信或办理过程欺诈不诚信或取得不当利益或拒绝依法核实身份交易或其他损害公司及第三方合法权益时，平台有权暂停或终止使用
def paragraph_2170 : Clause :=
  clause 2170 "第十三条" "9fada741614a129d" [
    express .provider .power .user [.«暂停或终止使用»]
      { alternatives := [.«购买使用不合相应约定», .«交易违法或违反诚信», .«办理过程欺诈不诚信或取得不当利益», .«拒绝依法核实身份交易», .«其他损害公司及第三方合法权益»] },
    express .provider .power .user [.«要求购买人或使用人赔偿»]
      { required := [.«有相应损害»],
        alternatives := [.«购买使用不合相应约定», .«交易违法或违反诚信», .«办理过程欺诈不诚信或取得不当利益», .«拒绝依法核实身份交易», .«其他损害公司及第三方合法权益»] }]

-- 购买 · 购买使用不合相应约定时，平台有权暂停或终止使用
def paragraph_2228 : Clause :=
  clause 2228 "第十三条.(一)" "69b249aa300a3e4e" [
    express .provider .power .user [.«暂停或终止使用»]
      { required := [.«购买使用不合相应约定»] }] (sources := [2170])
    (needs := ["购买协议"])

-- 交易 · 交易违法或违反诚信时，平台有权暂停或终止使用
def paragraph_2261 : Clause :=
  clause 2261 "第十三条.(二)" "1a4f45cb5d6c1b9f" [
    express .provider .power .user [.«暂停或终止使用»] { required := [.«交易违法或违反诚信»] }] (sources := [2170])

-- 诚信 · 办理过程欺诈不诚信或取得不当利益时，平台有权暂停或终止使用
def paragraph_2302 : Clause :=
  clause 2302 "第十三条.(三)" "8535ee003df42187" [
    express .provider .power .user [.«暂停或终止使用»]
      { required := [.«办理过程欺诈不诚信或取得不当利益»] }] (sources := [2170])

-- 核实 · 原文从第三项跳至第五项
def paragraph_2359 : Clause :=
  clause 2359 "第十三条.(五)" "6bf3327a7a66d7ef" [
    express .provider .power .user [.«暂停或终止使用»] { required := [.«拒绝依法核实身份交易»] }] (sources := [2170])

-- 侵害 · 其他损害公司及第三方合法权益时，平台有权暂停或终止使用
def paragraph_2398 : Clause :=
  clause 2398 "第十三条.(六)" "fffbb4c21fc45821" [
    express .provider .power .user [.«暂停或终止使用»]
      { required := [.«其他损害公司及第三方合法权益»] }] (sources := [2170])

-- 明细 · 属购买人或使用人时，用户可经盒马应用查询余额及明细
def paragraph_2429 : Clause :=
  clause 2429 "第十四条" "c9c965f97fe1d7c8" [
    express .user .permission .provider [.«经盒马应用查询余额及明细»] { required := [.«属购买人或使用人»] }]

-- 透支 · 用户不得透支使用、直接或变相提取现金
def paragraph_2467 : Clause :=
  clause 2467 "第十五条" "edd4fb35610ec76a" [
    express .user .ban .provider [.«透支使用», .«直接或变相提取现金»]]

-- 退货 · 三个目的地依次为原标的、购买人其他同类凭证、使用人账户余额
def paragraph_2499 : Clause :=
  clause 2499 "第十六条" "db0a21f2428f1f4b" [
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
def paragraph_2649 : Clause :=
  clause 2649 "第十七条" "5b9fcf5166eea29a" [
    express .user .duty .provider [.«保管凭证及账号密码相关身份信息»],
    express .provider .effect .user [.«不受理挂失且遗失不补»],
    express .user .liability .provider [.«自担经济损失»] { required := [.«保管不善致遗失灭失冒用篡改或恶意冻结等»] }]

-- 补发 · 凭证因此无法使用且备齐有效身份证购买凭证及原凭证，非人为损坏或使用人盒马账户不可用或其他非购买人或使用人原因时，用户可到适用线下门店办理补发
def paragraph_2761 : Clause :=
  clause 2761 "第十八条" "3be25dfc89548b23" [
    express .user .permission .provider [.«到适用线下门店办理补发»]
      { required := [.«凭证因此无法使用», .«备齐有效身份证购买凭证及原凭证»],
        alternatives := [.«非人为损坏», .«使用人盒马账户不可用», .«其他非购买人或使用人原因»] }]

-- 退回 · 将停止经营列为独立原因，通常条件按对应身份和凭证类型合取
def paragraph_2874 : Clause :=
  clause 2874 "第十九条" "030a68977d5e072d" [
    express .provider .permission .user [.«提供免手续费退回»]
      { required := [.«符合法律法规», .«留存身份相符», .«已交原票及付款凭证», .«从未消费该凭证», .«满足身份证明及留存要求», .«符合相应实体或虚拟办理条件», .«已满足异人同意条件或同一人»] },
    express .provider .permission .user [.«提供免手续费退回»] { required := [.«符合法律法规», .«公司终止该凭证业务»] }]

-- 身份 · 申请退回凭证时，用户应身份与购买时预留一致
def paragraph_2931 : Clause :=
  clause 2931 "第十九条.(一)" "1c1ab890b49e1964" [
    express .user .duty .provider [.«身份与购买时预留一致»] { required := [.«申请退回凭证»] },
    express .user .duty .provider [.«提交使用人签字同意书及有效身份证复印件»]
      { required := [.«购买人办理退回», .«购买人与使用人不同»] }] (sources := [2874])

-- 凭证 · 申请退回凭证时，用户应出示交还原始发票原件及付款凭证
def paragraph_3013 : Clause :=
  clause 3013 "第十九条.(二)" "be32dcbe950245b1" [
    express .user .duty .provider [.«出示交还原始发票原件及付款凭证»]
      { required := [.«申请退回凭证»] }] (sources := [2874])

-- 未用 · 从未消费该凭证时，用户对应的效果为满足通常退回未用条件
def paragraph_3044 : Clause :=
  clause 3044 "第十九条.(三)" "e9447a687fb61105" [
    express .user .effect .provider [.«满足通常退回未用条件»]
      { required := [.«从未消费该凭证»] }] (sources := [2874])

-- 完好 · 申请退回凭证且实体凭证时，用户应实体完好且密码覆盖区未刮开损毁
def paragraph_3063 : Clause :=
  clause 3063 "第十九条.(四)" "b1a69553a1a1f424" [
    express .user .duty .provider [.«实体完好且密码覆盖区未刮开损毁»]
      { required := [.«申请退回凭证», .«实体凭证»] }] (sources := [2874])

-- 登记 · 申请退回凭证时，用户应出示本人有效证件原件及留存姓名证号联系方式编号和金额等
def paragraph_3092 : Clause :=
  clause 3092 "第十九条.(五)" "144bd7373a5feab1" [
    express .user .duty .provider [.«出示本人有效证件原件及留存姓名证号联系方式编号和金额等»] { required := [.«申请退回凭证»] },
    express .organization .duty .provider [.«另交盖章申请及证照复印件或单位证明及授权书代理人身份证原件»]
      { required := [.«单位申请退回»] }] (sources := [2874])

-- 到场 · 申请退回凭证且实体凭证时，用户应现场办理
def paragraph_3208 : Clause :=
  clause 3208 "第十九条.(六)" "13e903b4ad0021c7" [
    express .user .duty .provider [.«现场办理»] { required := [.«申请退回凭证», .«实体凭证»] },
    express .provider .effect .user [.«不受理电话网上退回»] { required := [.«实体凭证»] }] (sources := [2874])

-- 虚拟 · 申请退回凭证且虚拟凭证时，用户应联系在线客服或电话核实办理
def paragraph_3235 : Clause :=
  clause 3235 "第十九条.(七)" "83f87f785b6e8471" [
    express .user .duty .provider [.«联系在线客服或电话核实办理»]
      { required := [.«申请退回凭证», .«虚拟凭证»] }] (sources := [2874])

-- 去向 · 购买人办理退回，排除原购买银行账户已注销时，平台应银行转账至原购买银行账户
def paragraph_3271 : Clause :=
  clause 3271 "第二十条" "c41651fb25d42df8" [
    express .provider .duty .user [.«银行转账至原购买银行账户»]
      { required := [.«购买人办理退回»],
        excluded := [.«原购买银行账户已注销»] },
    express .provider .duty .user [.«退至购买人提供的本人其他银行账户»]
      { required := [.«购买人办理退回», .«原购买银行账户已注销», .«已提供本人其他银行账户»] }]

-- 特殊 · 有疑问或特殊需求时，用户被建议电话咨询退回事宜
def paragraph_3352 : Clause :=
  clause 3352 "第二十一条" "aa7ae9aa7fc47c35" [
    express .user .advice .provider [.«电话咨询退回事宜»] { required := [.«有疑问或特殊需求»] }]

-- 公示 · 平台对应的效果为在盒马应用规则中心协议专区公示
def paragraph_3402 : Clause :=
  clause 3402 "第二十二条" "3377cb6874ac12c5" [
    express .provider .effect .user [.«在盒马应用规则中心协议专区公示»]]

-- 信息 · 平台应加强个人信息保护防止泄露滥用
def paragraph_3447 : Clause :=
  clause 3447 "第二十三条" "e8be19a89ebed5e1" [
    express .provider .duty .user [.«加强个人信息保护防止泄露滥用»],
    express .provider .ban .user [.«将个人信息用于本业务外目的»]
      { excluded := [.«相关人同意», .«司法行政机关要求», .«法规另有规定»] }]

-- 资金 · 平台应按上海预付消费卡管理规定保障资金安全
def paragraph_3572 : Clause :=
  clause 3572 "第二十四条" "7ea9327ae606b9cf" [
    express .provider .duty .user [.«按上海预付消费卡管理规定保障资金安全»]]

-- 争议 · 本文件引发争议时，双方应协商解决
def paragraph_3614 : Clause :=
  clause 3614 "第二十五条" "35a4663319e22c33" [
    express .parties .duty .provider [.«协商解决»] { required := [.«本文件引发争议»] },
    express .parties .effect .provider [.«适用中国法律»] { required := [.«本文件引发争议», .«协商不成»] },
    express .parties .duty .provider [.«在公司所在地有管辖权法院诉讼»] { required := [.«本文件引发争议», .«协商不成»] }]

-- 变更 · 变更章程时，平台应提前七日在应用规则中心协议专区公告
def paragraph_3712 : Clause :=
  clause 3712 "第二十六条" "3d57d29bbb864eba" [
    express .provider .duty .user [.«提前七日在应用规则中心协议专区公告»] { required := [.«变更章程»] },
    express .provider .effect .user [.«七日届满次日生效»] { required := [.«变更章程»] },
    express .user .power .provider [.«选择是否继续购买使用»] { required := [.«不接受修改»] },
    express .user .effect .provider [.«仍适用通常退回条款»] { required := [.«因修改要求退回»] },
    express .user .effect .provider [.«视为接受修改»]
      { required := [.«修改后继续购买及使用»] }]
    (needs := ["本章程第十九条"])

-- 补缺 · 本文件未尽时，双方对应的效果为按国家法规规章及行业惯例处理
def paragraph_3860 : Clause :=
  clause 3860 "第二十七条" "51929ece9256da50" [
    express .parties .effect .provider [.«按国家法规规章及行业惯例处理»] { required := [.«本文件未尽»] },
    express .provider .priority .user [.«书面购卡协议另约优先»]
      { required := [.«书面购卡协议另有约定»] }
      (takesPriority := ["本文件相应内容"])]
    (needs := ["本文件相应内容", "书面购卡协议"])

-- 职责 · 平台对应的效果为公司负责制定修改
def paragraph_3921 : Clause :=
  clause 3921 "第二十八条" "cab301bc970b7088" [
    express .provider .effect .user [.«公司负责制定修改»]]

-- 生效 · 平台对应的效果为自公示日次日起算第八日生效
def paragraph_3943 : Clause :=
  clause 3943 "第二十九条" "84974953066062df" [
    express .provider .effect .user [.«自公示日次日起算第八日生效»]]

-- 落款 · 上海盒马网络科技有限公司署名
def paragraph_3967 : Clause :=
  clause 3967 "第二十九条@3967" "64d09fd927bfc3d3" [] (reason := "上海盒马网络科技有限公司署名")

-- 日期 · 标示二〇二一年四月三十日，未推定即公示日
def paragraph_3980 : Clause :=
  clause 3980 "第二十九条@3980" "9181d4bf8c829d1d" [] (reason := "标示二〇二一年四月三十日，未推定即公示日")

def agreement : Agreement where
  version := "alibaba-hema-giftcard-cn-9fb05c3c2d5b39ba"
  operator := "上海盒马网络科技有限公司"
  clauses := [
    paragraph_20, paragraph_228, paragraph_392, paragraph_573,
    paragraph_673, paragraph_753, paragraph_873, paragraph_966,
    paragraph_1057, paragraph_1103, paragraph_1153, paragraph_1215,
    paragraph_1344, paragraph_1495, paragraph_1569, paragraph_1612,
    paragraph_1685, paragraph_1740, paragraph_1850, paragraph_1924,
    paragraph_2031, paragraph_2111, paragraph_2170, paragraph_2228,
    paragraph_2261, paragraph_2302, paragraph_2359, paragraph_2398,
    paragraph_2429, paragraph_2467, paragraph_2499, paragraph_2649,
    paragraph_2761, paragraph_2874, paragraph_2931, paragraph_3013,
    paragraph_3044, paragraph_3063, paragraph_3092, paragraph_3208,
    paragraph_3235, paragraph_3271, paragraph_3352, paragraph_3402,
    paragraph_3447, paragraph_3572, paragraph_3614, paragraph_3712,
    paragraph_3860, paragraph_3921, paragraph_3943, paragraph_3967,
    paragraph_3980]

end Lean4Terms.Corporations.Alibaba.Hema.CN.GiftCard.Observed20261219H9fb05c3c
