import Lean4Terms.Domains.Terms.Agreement

namespace Lean4Terms.Corporations.Alibaba.Taobao.US.OverseasShopping.Effective20250902H6706bb0e

open Lean4Terms.Agreements

-- 中文服务 · 顿号连接分别按任一项与结合阅读，境外含港澳台
def paragraph_191 : Clause :=
  clause 191 "@191" "a0d9c2aabd8b5ea2" [
    express .parties .effect .provider [.«落入购物特别约定»]
      { alternatives := [.«境外浏览», .«境外购买», .«收货地在境外»] } (reading := .browseOrBuy),
    express .parties .effect .provider [.«落入购物特别约定»]
      { required := [.«境外浏览», .«境外购买»] } (reading := .browseAndBuy),
    express .parties .effect .provider [.«落入购物特别约定»]
      { required := [.«收货地在境外»] } (reading := .browseAndBuy)]

-- 英文服务 · 浏览购买以并列连词连接，另有境外收货
def paragraph_348 : Clause :=
  clause 348 "@348" "39ad6f8aa82f685e" [
    express .parties .effect .provider [.«落入购物特别约定»] { required := [.«境外浏览», .«境外购买»] },
    express .parties .effect .provider [.«落入购物特别约定»] { required := [.«收货地在境外»] }]

-- 中文确认 · 接受与提交订单生效分列
def paragraph_970 : Clause :=
  clause 970 "@970" "c11800f920e31d9f" [
    express .user .effect .provider [.«同意购物协议»]
      { required := [.«订单确认页面»],
        alternatives := [.«点击提交订单», .«点击去支付»] },
    express .user .advice .provider [.«阅读全部协议»] { required := [.«提交订单前»] },
    express .user .advice .provider [.«咨询客服»] { required := [.«疑问»] }]

-- 英文确认 · 订单确认页面，点击提交订单或点击去支付时，用户对应的效果为同意购物协议
def paragraph_1054 : Clause :=
  clause 1054 "@1054" "381174e3db87ddb1" [
    express .user .effect .provider [.«同意购物协议»]
      { required := [.«订单确认页面»],
        alternatives := [.«点击提交订单», .«点击去支付»] },
    express .user .advice .provider [.«阅读全部协议»] { required := [.«提交订单前»] },
    express .user .advice .provider [.«咨询客服»] { required := [.«疑问»] }]

-- 中文优先 · 仅就本服务已规定事项优先
def paragraph_1370 : Clause :=
  clause 1370 "@1370" "f1749ba010d42c6c" [
    express .provider .priority .user [.«购物特别约定优先»]
      { required := [.«本项购物服务适用», .«购物协议有对应规定»] }
      (takesPriority := ["淘宝境外服务中文@ATC"])]
    (needs := ["淘宝境外服务中文@ATC"])

-- 英文优先 · 需具体服务与事项同时落入
def paragraph_1438 : Clause :=
  clause 1438 "@1438" "02f88e2706b925ff" [
    express .provider .priority .user [.«购物特别约定优先»]
      { required := [.«本项购物服务适用», .«购物协议有对应规定»] }
      (takesPriority := ["淘宝境外服务英文@ATO"])]
    (needs := ["淘宝境外服务英文@ATO"])

-- 中文选购 · 境外地区时，用户可在境外使用淘宝
def paragraph_1758 : Clause :=
  clause 1758 "@1758" "785929436608ab3d" [
    express .user .permission .provider [.«在境外使用淘宝»] { required := [.«境外地区»] },
    express .user .advice .provider [.«全面了解商品信息»] { required := [.«购买»] }]

-- 英文选购 · 境外地区时，用户可在境外使用淘宝应用
def paragraph_1815 : Clause :=
  clause 1815 "@1815" "7b31fad719f8fe8d" [
    express .user .permission .provider [.«在境外使用淘宝应用»] { required := [.«境外地区»] },
    express .user .advice .provider [.«全面了解商品信息»] { required := [.«购买»] }]

-- 中文电器 · 购买电子电器时，用户可能插座电压等标准不一
def paragraph_2093 : Clause :=
  clause 2093 "I(1)" "f57d3bb93b1d56f0" [
    express .user .possibility .provider [.«插座电压等标准不一»] { required := [.«购买电子电器»] },
    express .user .advice .provider [.«按需购买适用电器或转换器»]
      { required := [.«购买电子电器»] }] (sources := [1758])

-- 英文电器 · 购买电子电器时，用户可能插座电压等标准不一
def paragraph_2189 : Clause :=
  clause 2189 "@2189" "c5f411f69c92536d" [
    express .user .possibility .provider [.«插座电压等标准不一»] { required := [.«购买电子电器»] },
    express .user .advice .provider [.«按需购买适用电器或转换器»]
      { required := [.«购买电子电器»] }] (sources := [1815])

-- 中文地区 · 适用安全人群场景版本等地区要求时，用户被建议谨慎选购
def paragraph_2677 : Clause :=
  clause 2677 "I(2)" "4d8956ae2bbc9271" [
    express .user .advice .provider [.«谨慎选购»]
      { required := [.«适用安全人群场景版本等地区要求»] }] (sources := [1758])

-- 英文地区 · 适用安全人群场景版本等地区要求时，用户被建议谨慎选购及使用
def paragraph_2749 : Clause :=
  clause 2749 "@2749" "f4e6340fdff8a67d" [
    express .user .advice .provider [.«谨慎选购及使用»]
      { required := [.«适用安全人群场景版本等地区要求»] }] (sources := [1815])

-- 中文保修 · 用户可能生产商质保售后不覆盖使用地
def paragraph_3060 : Clause :=
  clause 3060 "I(3)" "aff816d581f4543b" [
    express .user .possibility .provider [.«生产商质保售后不覆盖使用地»],
    express .user .advice .provider [.«关注卖家售后约定»]] (sources := [1758])

-- 英文保修 · 用户可能生产商质保售后不覆盖使用地
def paragraph_3103 : Clause :=
  clause 3103 "@3103" "182b6c8a712e9f82" [
    express .user .possibility .provider [.«生产商质保售后不覆盖使用地»],
    express .user .advice .provider [.«关注卖家售后约定»]] (sources := [1815])

-- 中文风险 · 境内交付地点与实际交付时间分开
def paragraph_3314 : Clause :=
  clause 3314 "@3314" "31b0e48f3666860f" [
    express .parties .effect .provider [.«中国大陆交付»]
      { excluded := [.«另有约定»],
        alternatives := [.«自行运往境外», .«委托跨境物流运往境外»] },
    express .user .effect .provider [.«承受灭失损坏风险»]
      { required := [.«商家在大陆交给本人或指定第三方»],
        excluded := [.«另有约定»],
        alternatives := [.«自行运往境外», .«委托跨境物流运往境外»] },
    express .user .duty .provider [.«遵守使用地进出境和税收法律», .«负责合法进口»] { required := [.«跨境进口»] },
    express .user .possibility .provider [.«被记为进口人»] { required := [.«跨境进口»] },
    express .user .duty .authority [.«申报并缴纳税费»] { required := [.«被列为进口人»] }]

-- 英文风险 · 独立委托限定物流分支
def paragraph_3493 : Clause :=
  clause 3493 "@3493" "a3cbec2b2b604008" [
    express .parties .effect .provider [.«中国大陆交付»]
      { excluded := [.«另有约定»],
        alternatives := [.«自行运往境外», .«独立委托跨境物流运往境外»] },
    express .user .effect .provider [.«承受灭失损坏风险»]
      { required := [.«商家在大陆交给本人或指定第三方»],
        excluded := [.«另有约定»],
        alternatives := [.«自行运往境外», .«独立委托跨境物流运往境外»] },
    express .user .duty .provider [.«遵守使用地进出境和税收法律», .«负责合法进口»] { required := [.«跨境进口»] },
    express .user .possibility .provider [.«被记为进口人»] { required := [.«跨境进口»] },
    express .user .duty .authority [.«申报并缴纳税费»] { required := [.«被列为进口人»] }]

-- 中文数据 · 含列名的新加坡关联公司与订约或履约服务方
def paragraph_4352 : Clause :=
  clause 4352 "@4352" "70e92203f646c722" [
    express .group .duty .provider [.«从平台取得使用个人及订单信息»]
      { required := [.«属本条合作方或境外关联公司»],
        alternatives := [.«提供本服务», .«优化本服务»] }]

-- 英文数据 · 属本条合作方或境外关联公司，提供本服务或优化本服务时，相关主体应从平台取得使用个人及订单信息
def paragraph_4513 : Clause :=
  clause 4513 "@4513" "be1bc06d0f226ebb" [
    express .group .duty .provider [.«从平台取得使用个人及订单信息»]
      { required := [.«属本条合作方或境外关联公司»],
        alternatives := [.«提供本服务», .«优化本服务»] }]

-- 中文物流 · 选定第三方承运商时，用户应向选定承运商提供收件人与通关证件等必要信息
def paragraph_5075 : Clause :=
  clause 5075 "@5075" "c3b2d5979493d9a9" [
    express .user .duty .external [.«向选定承运商提供收件人与通关证件等必要信息»] { required := [.«选定第三方承运商»] },
    express .user .duty .authority [.«向境外海关或有关部门提供必要信息»] { required := [.«为清关和合法合规»] }]

-- 英文物流 · 选定第三方承运商时，用户应向选定承运商提供收件人与通关证件等必要信息
def paragraph_5170 : Clause :=
  clause 5170 "@5170" "8c9af2c2e8367e89" [
    express .user .duty .external [.«向选定承运商提供收件人与通关证件等必要信息»] { required := [.«选定第三方承运商»] },
    express .user .duty .authority [.«向境外海关或有关部门提供必要信息»] { required := [.«为清关和合法合规»] }]

-- 中文存储 · 本项购物服务适用时，平台应将所收集产生个人信息存于中国境内
def paragraph_5619 : Clause :=
  clause 5619 "@5619" "d4d05f4ab8909c02" [
    express .provider .duty .user [.«将所收集产生个人信息存于中国境内»] { required := [.«本项购物服务适用»] },
    express .group .possibility .user [.«取得必要信息»] { required := [.«属列明的境外关联方合作方承运商或报关单位»] },
    express .group .ban .user [.«超出履行协议目的使用个人信息»] { required := [.«属列明的境外关联方合作方承运商或报关单位»] }]

-- 英文存储 · 本项购物服务适用时，平台应将所收集产生个人信息存于中国境内
def paragraph_5724 : Clause :=
  clause 5724 "@5724" "750ab1aa6def617a" [
    express .provider .duty .user [.«将所收集产生个人信息存于中国境内»] { required := [.«本项购物服务适用»] },
    express .group .possibility .user [.«取得必要信息»] { required := [.«属列明的境外关联方合作方承运商或报关单位»] },
    express .group .ban .user [.«超出履行协议目的使用个人信息»] { required := [.«属列明的境外关联方合作方承运商或报关单位»] }]

-- 中文回寄 · 境外买家且需跨境回寄时，平台应仅开放境内卖家退货收件人必要信息远程访问
def paragraph_6238 : Clause :=
  clause 6238 "@6238" "74dbcbbef34ad61a" [
    express .provider .duty .user [.«仅开放境内卖家退货收件人必要信息远程访问»] { required := [.«境外买家», .«需跨境回寄»] },
    express .provider .effect .user [.«原则上不在中国境外存储该收件信息»],
    express .user .possibility .provider [.«在所在地区存储收件信息»]
      { alternatives := [.«复制收件信息», .«下载收件信息», .«保存收件信息»] }]

-- 英文回寄 · 境外买家且需跨境回寄时，平台应仅开放境内卖家退货收件人必要信息远程访问
def paragraph_6425 : Clause :=
  clause 6425 "@6425" "90954ffb14006110" [
    express .provider .duty .user [.«仅开放境内卖家退货收件人必要信息远程访问»] { required := [.«境外买家», .«需跨境回寄»] },
    express .provider .effect .user [.«原则上不在中国境外存储该收件信息»],
    express .user .possibility .provider [.«在所在地区存储收件信息»]
      { alternatives := [.«复制收件信息», .«下载收件信息», .«保存收件信息»] }]

-- 中文处理 · 境外买家且处理回寄信息时，用户可远程收集收件信息、删除收件信息
def paragraph_7328 : Clause :=
  clause 7328 "@7328" "08f226be221cdf98" [
    express .user .permission .provider [.«远程收集收件信息», .«删除收件信息»]
      { required := [.«境外买家», .«处理回寄信息»] },
    express .user .permission .provider [.«存储收件信息»]
      { required := [.«境外买家»],
        alternatives := [.«复制收件信息», .«下载收件信息», .«保存收件信息»] },
    express .user .permission .external [.«向物流承运商提供收件信息»] { required := [.«境外买家», .«为跨境回寄»] },
    express .user .ban .provider [.«采取所列之外的处理方式»] { required := [.«境外买家», .«处理回寄信息»] }]

-- 英文处理 · 境外买家且处理回寄信息时，用户可远程收集收件信息、删除收件信息
def paragraph_7422 : Clause :=
  clause 7422 "@7422" "85043dd0aacb13a7" [
    express .user .permission .provider [.«远程收集收件信息», .«删除收件信息»]
      { required := [.«境外买家», .«处理回寄信息»] },
    express .user .permission .provider [.«存储收件信息»]
      { required := [.«境外买家»],
        alternatives := [.«复制收件信息», .«下载收件信息», .«保存收件信息»] },
    express .user .permission .external [.«向物流承运商提供收件信息»] { required := [.«境外买家», .«为跨境回寄»] },
    express .user .ban .provider [.«采取所列之外的处理方式»] { required := [.«境外买家», .«处理回寄信息»] }]

-- 中文守法 · 使用回寄信息时，用户应遵守大陆及所在地法律
def paragraph_7795 : Clause :=
  clause 7795 "@7795" "3037288777e547d8" [
    express .user .duty .provider [.«遵守大陆及所在地法律»] { required := [.«使用回寄信息»] },
    express .user .ban .provider [.«违反与物流方等第三人的约定»] { required := [.«使用回寄信息», .«存在相应约定»] },
    express .user .liability .provider [.«承担继续保护消除影响赔偿等相应责任»]
      { required := [.«违反回寄信息合规要求»] }]
    (needs := ["适用法", "与第三人约定"])

-- 英文守法 · 使用回寄信息时，用户应遵守大陆及所在地法律
def paragraph_7974 : Clause :=
  clause 7974 "@7974" "78cff808ae5f83e4" [
    express .user .duty .provider [.«遵守大陆及所在地法律»] { required := [.«使用回寄信息»] },
    express .user .ban .provider [.«违反与物流方等第三人的约定»] { required := [.«使用回寄信息», .«存在相应约定»] },
    express .user .liability .provider [.«承担继续保护消除影响赔偿等相应责任»]
      { required := [.«违反回寄信息合规要求»] }]
    (needs := ["适用法", "与第三人约定"])

-- 中文用途 · 用户不得将卖家信息用于回寄以外目的、非法向他人提供该个人信息
def paragraph_8785 : Clause :=
  clause 8785 "@8785" "9d5c9fc84d6d784e" [
    express .user .ban .provider [.«将卖家信息用于回寄以外目的», .«非法向他人提供该个人信息»],
    express .user .ban .provider [.«使用回寄信息»] { excluded := [.«卖家明确同意», .«淘宝明确同意»] },
    express .user .ban .provider [.«使用回寄信息»] { required := [.«超出卖家及淘宝授权范围»] }]

-- 英文用途 · 用户不得将卖家信息用于回寄以外目的
def paragraph_8885 : Clause :=
  clause 8885 "@8885" "f589b8e6cc6f49b5" [
    express .user .ban .provider [.«将卖家信息用于回寄以外目的»],
    express .user .ban .provider [.«使用回寄信息», .«非法向他人提供该个人信息»]
      { excluded := [.«卖家明确同意», .«淘宝明确同意»] },
    express .user .ban .provider [.«使用回寄信息», .«非法向他人提供该个人信息»] { required := [.«超出卖家及淘宝授权范围»] }]

-- 中文保留 · 最短必要与最迟期限并行，终止和届满分列
def paragraph_9341 : Clause :=
  clause 9341 "@9341" "6e39b02b7638fd44" [
    express .user .duty .otherUser [.«仅在回寄所需最短期间持有»] { required := [.«持有回寄信息»] },
    express .user .duty .otherUser [.«七个自然日内删除含所有备份»]
      { required := [.«持有回寄信息»],
        alternatives := [.«完成回寄», .«购物协议终止»] },
    express .user .effort .group [.«采取适当安全补救»]
      { required := [.«不可抗力致保障困难»],
        alternatives := [.«出境数据遇风险», .«公权调取致控制实变», .«所在地政策或网络环境重大变化»] },
    express .user .duty .group [.«及时告知卖家或淘宝»] { required := [.«已发生所述紧急情况», .«有通知必要»] }]

-- 英文保留 · 持有回寄信息时，用户应仅在回寄所需最短期间持有
def paragraph_9618 : Clause :=
  clause 9618 "@9618" "852a6001d5a6219c" [
    express .user .duty .otherUser [.«仅在回寄所需最短期间持有»] { required := [.«持有回寄信息»] },
    express .user .duty .otherUser [.«七个自然日内删除含所有备份»]
      { required := [.«持有回寄信息»],
        alternatives := [.«完成回寄», .«购物协议终止»] },
    express .user .effort .group [.«采取适当安全补救»]
      { required := [.«不可抗力致保障困难»],
        alternatives := [.«出境数据遇风险», .«公权调取致控制实变», .«所在地政策或网络环境重大变化»] },
    express .user .duty .group [.«及时告知卖家或淘宝»] { required := [.«已发生所述紧急情况», .«有通知必要»] }]

-- 中文提供 · 按两类例外都要确保保护水平解释，并另测法律要求独立作用
def paragraph_10742 : Clause :=
  clause 10742 "@10742" "42b8a4afb93defa1" [
    express .user .ban .provider [.«向境外第三人提供卖家收件信息»]
      { excluded := [.«必要回寄承运商», .«适用法律要求», .«卖家单独授权», .«淘宝单独授权»] } (reading := .safeguardBoth),
    express .user .ban .provider [.«向境外第三人提供卖家收件信息»]
      { excluded := [.«必要回寄承运商», .«确保保护水平相当»] } (reading := .safeguardBoth),
    express .user .ban .provider [.«向境外第三人提供卖家收件信息»]
      { excluded := [.«必要回寄承运商», .«适用法律要求», .«卖家单独授权», .«淘宝单独授权»] } (reading := .safeguardConsentOnly),
    express .user .ban .provider [.«向境外第三人提供卖家收件信息»]
      { excluded := [.«必要回寄承运商», .«确保保护水平相当», .«适用法律要求»] } (reading := .safeguardConsentOnly)]

-- 英文提供 · 另有保护水平要求，例外成立只排除此禁令
def paragraph_10841 : Clause :=
  clause 10841 "@10841" "133cafc8dc0c8bb7" [
    express .user .ban .provider [.«向境外第三人提供卖家收件信息»]
      { excluded := [.«必要回寄承运商», .«适用法律要求», .«卖家单独授权», .«淘宝单独授权»] },
    express .user .ban .provider [.«向境外第三人提供卖家收件信息»] { excluded := [.«必要回寄承运商», .«确保保护水平相当»] }]

-- 中文隐私 · 已接受其他隐私政策，排除本条特别约定时，平台对应的效果为已同意的其他隐私政策继续适用
def paragraph_11290 : Clause :=
  clause 11290 "@11290" "fc2771805c558ad2" [
    express .provider .effect .user [.«已同意的其他隐私政策继续适用»]
      { required := [.«已接受其他隐私政策»],
        excluded := [.«本条特别约定»] },
    express .provider .priority .user [.«回寄数据特别约定优先»]
      { required := [.«本条特别约定», .«已接受其他隐私政策»] }
      (takesPriority := ["已同意的淘宝平台隐私政策"])]
    (needs := ["已同意的淘宝平台隐私政策"])

-- 英文隐私 · 已接受其他隐私政策，排除本条特别约定时，平台对应的效果为已同意的其他隐私政策继续适用
def paragraph_11353 : Clause :=
  clause 11353 "@11353" "f259617b6f45c7f0" [
    express .provider .effect .user [.«已同意的其他隐私政策继续适用»]
      { required := [.«已接受其他隐私政策»],
        excluded := [.«本条特别约定»] },
    express .provider .priority .user [.«回寄数据特别约定优先»]
      { required := [.«本条特别约定», .«已接受其他隐私政策»] }
      (takesPriority := ["已同意的淘宝平台隐私政策"])]
    (needs := ["已同意的淘宝平台隐私政策"])

-- 中文期限及争议 · 提交订单时，双方对应的效果为购物协议生效并有效三年
def paragraph_11657 : Clause :=
  clause 11657 "@11657" "ee2f6ae4228e1618" [
    express .parties .effect .provider [.«购物协议生效并有效三年»] { required := [.«提交订单»] },
    express .parties .effect .provider [.«自动续约三年»]
      { required := [.«购物协议期限届满»],
        excluded := [.«与淘宝网协议到期终止»] },
    express .parties .effect .provider [.«自动续约结束»] { required := [.«与淘宝网协议到期终止»] },
    express .user .effect .provider [.«数据处理安全义务延续»] { required := [.«购物协议期限届满»] },
    express .parties .effect .provider [.«依中华人民共和国法律处理争议»] { required := [.«购物协议争议»] },
    express .parties .duty .provider [.«提交香港国际仲裁中心依通知时规则仲裁»]
      { required := [.«购物协议争议», .«协商不成», .«任一方请求仲裁», .«通知另一方»] },
    express .parties .effect .provider [.«独任仲裁地点香港使用中文或英文»] { required := [.«依本条仲裁»] },
    express .parties .effect .provider [.«裁决终局且约束双方»] { required := [.«本条仲裁已裁决»] }]

-- 英文期限 · 提交订单时，双方对应的效果为购物协议生效并有效三年
def paragraph_11917 : Clause :=
  clause 11917 "@11917" "74d12e77d50863d3" [
    express .parties .effect .provider [.«购物协议生效并有效三年»] { required := [.«提交订单»] },
    express .parties .effect .provider [.«自动续约三年»]
      { required := [.«购物协议期限届满»],
        excluded := [.«与淘宝网协议到期终止»] },
    express .parties .effect .provider [.«自动续约结束»] { required := [.«与淘宝网协议到期终止»] },
    express .user .effect .provider [.«数据处理安全义务延续»] { required := [.«购物协议期限届满»] },
    express .parties .effect .provider [.«依中华人民共和国法律处理争议»] { required := [.«购物协议争议»] }]

-- 英文仲裁 · 购物协议争议且协商不成且任一方请求仲裁且通知另一方时，双方应提交香港国际仲裁中心依通知时规则仲裁
def paragraph_12463 : Clause :=
  clause 12463 "@12463" "c66ebb83b094a4dd" [
    express .parties .duty .provider [.«提交香港国际仲裁中心依通知时规则仲裁»]
      { required := [.«购物协议争议», .«协商不成», .«任一方请求仲裁», .«通知另一方»] },
    express .parties .effect .provider [.«独任仲裁地点香港使用中文或英文»] { required := [.«依本条仲裁»] },
    express .parties .effect .provider [.«裁决终局且约束双方»]
      { required := [.«本条仲裁已裁决»] }] (sources := [11917])

def agreement : Agreement where
  version := "alibaba-taobao-overseasshopping-us-6706bb0ecf842458"
  operator := "淘宝平台境外业务经营者或其关联公司（双语同页，双方适用性另查）"
  clauses := [
    paragraph_191, paragraph_348, paragraph_970, paragraph_1054,
    paragraph_1370, paragraph_1438, paragraph_1758, paragraph_1815,
    paragraph_2093, paragraph_2189, paragraph_2677, paragraph_2749,
    paragraph_3060, paragraph_3103, paragraph_3314, paragraph_3493,
    paragraph_4352, paragraph_4513, paragraph_5075, paragraph_5170,
    paragraph_5619, paragraph_5724, paragraph_6238, paragraph_6425,
    paragraph_7328, paragraph_7422, paragraph_7795, paragraph_7974,
    paragraph_8785, paragraph_8885, paragraph_9341, paragraph_9618,
    paragraph_10742, paragraph_10841, paragraph_11290, paragraph_11353,
    paragraph_11657, paragraph_11917, paragraph_12463]

end Lean4Terms.Corporations.Alibaba.Taobao.US.OverseasShopping.Effective20250902H6706bb0e
