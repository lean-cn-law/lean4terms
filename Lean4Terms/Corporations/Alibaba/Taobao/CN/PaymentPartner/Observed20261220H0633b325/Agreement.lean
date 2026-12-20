import Lean4Terms.Domains.Terms.Agreement

namespace Lean4Terms.Corporations.Alibaba.Taobao.CN.PaymentPartner.Observed20261220H0633b325

open Lean4Terms.Agreements

-- 版本 · 原文仅标二零二六年九月三日版本
def paragraph_14 : Clause :=
  clause 14 "@14" "e03ac8ecf98d68cd" [] (reason := "原文仅标二零二六年九月三日版本")

-- 签约 · 网络点击确认或其他核验流程接受协议时，双方对应的效果为与支付宝支付科技达成协议并接受全部约定
def paragraph_25 : Clause :=
  clause 25 "@25" "d8d22cd12bccf5c9" [
    express .parties .effect .provider [.«与支付宝支付科技达成协议并接受全部约定»]
      { alternatives := [.«网络点击确认», .«其他核验流程接受协议»] },
    express .user .duty .provider [.«接受前细读尤其加粗部分»],
    express .user .ban .provider [.«继续后续操作»] { alternatives := [.«不同意任意内容», .«不能准确理解解释»] },
    express .user .permission .provider [.«致电官方热线»] { required := [.«疑问»] },
    express .provider .duty .user [.«客服提供解释»] { required := [.«用户询问»] }]

-- 授权 · 获特定第三方授权且与用户有交易业务时，第三方可向支付宝发送扣款指令
def paragraph_300 : Clause :=
  clause 300 "1" "d06849f55e2431f1" [
    express .external .permission .provider [.«向支付宝发送扣款指令»]
      { required := [.«获特定第三方授权», .«与用户有交易业务»] },
    express .provider .permission .user [.«依令扣至指定账户», .«转交其他付款渠道执行»]
      { required := [.«收到获授权第三方指令»] },
    express .user .noDuty .provider [.«再输密码短信等验证»] { required := [.«依授权执行划款»] }]

-- 预授权 · 用户事先授权且符合约定扣款条件时，平台可直接扣至指定账户、转交其他付款渠道执行
def paragraph_494 : Clause :=
  clause 494 "2" "47edf9692f1099aa" [
    express .provider .permission .user [.«直接扣至指定账户», .«转交其他付款渠道执行»]
      { required := [.«用户事先授权», .«符合约定扣款条件»] }]

-- 开通 · 平台应页面等说明适用情形与内容
def paragraph_585 : Clause :=
  clause 585 "3" "625d6135819138ad" [
    express .provider .duty .user [.«页面等说明适用情形与内容»],
    express .user .duty .provider [.«按提示完成必要身份和交易验证»]
      { required := [.«开通付款授权时»] }]
    (needs := ["付款授权服务页面"])

-- 责任 · 用户对应的效果为服务指令视为本人真意
def paragraph_699 : Clause :=
  clause 699 "1@699" "4a2b899d54bc9770" [
    express .user .effect .provider [.«服务指令视为本人真意»],
    express .user .liability .provider [.«对指令真实有效及行为后果独立负责»],
    express .user .duty .provider [.«谨慎操作保护信息财产»]]

-- 违规 · 用户不得借服务违法违反目的或侵害他人
def paragraph_812 : Clause :=
  clause 812 "2@812" "3a3eace882f4b34a" [
    express .user .ban .provider [.«借服务违法违反目的或侵害他人»],
    express .provider .power .user [.«单方终止服务»]
      { alternatives := [.«利用服务非法», .«违反协议目的», .«侵害他人权益»] },
    express .user .liability .provider [.«依法承担相应责任»] { required := [.«造成支付宝损失»] }]

-- 身份 · 提供服务商户或商户与用户共同确认的第三方时，第三方对应的效果为属可授权特定第三方
def paragraph_900 : Clause :=
  clause 900 "3@900" "e6b9e556ab607bdb" [
    express .external .effect .provider [.«属可授权特定第三方»]
      { alternatives := [.«提供服务商户», .«商户与用户共同确认的第三方»] },
    express .external .effect .provider [.«属可授权特定第三方»]
      { required := [.«未及时足额付款», .«服务机构已经代偿商户», .«机构依法享有债权»] },
    express .external .permission .provider [.«向支付宝发送扣款指令»] { required := [.«获特定第三方授权»] },
    express .provider .permission .user [.«依令扣至指定账户», .«转交其他付款渠道执行»]
      { required := [.«收到获授权第三方指令»] }]

-- 组合 · 排除另有约定时，用户可使用余额快捷银行卡等支持渠道
def paragraph_1105 : Clause :=
  clause 1105 "4" "a8d16bed05ac23cb" [
    express .user .permission .provider [.«使用余额快捷银行卡等支持渠道»] { excluded := [.«另有约定»] },
    express .user .permission .provider [.«使用其他实际支持且经收款人选择渠道»] { excluded := [.«另有约定»] },
    express .provider .permission .user [.«按设定顺序组合多渠道扣款»]
      { required := [.«单渠道资金或额度不足», .«产品支持组合», .«已设置支付顺序»] },
    express .provider .permission .user [.«按付款习惯组合多渠道扣款»]
      { required := [.«单渠道资金或额度不足», .«产品支持组合»],
        excluded := [.«已设置支付顺序»] }]
    (needs := ["实际支持功能"])

-- 顺序 · 已设置支付顺序，排除另行设置或同意场景或渠道响应超时或扣款失败时，平台应按用户所设支付顺序提供服务
def paragraph_1332 : Clause :=
  clause 1332 "5" "ef7b3293e0de5887" [
    express .provider .duty .user [.«按用户所设支付顺序提供服务»]
      { required := [.«已设置支付顺序»],
        excluded := [.«另行设置或同意场景», .«渠道响应超时», .«扣款失败»] },
    express .provider .permission .user [.«按付款习惯提供服务»] { excluded := [.«已设置支付顺序»] },
    express .user .power .provider [.«随时经客户端设置支付顺序»]]

-- 限额 · 相关主体有权按监管场景习惯风险配置渠道额度
def paragraph_1476 : Clause :=
  clause 1476 "6" "3e10d048b77ebaae" [
    express .group .power .user [.«按监管场景习惯风险配置渠道额度»],
    express .provider .effect .user [.«一般每日交易不超过一千元»] { excluded := [.«周期性扣款等除外场景», .«已调整额度»] },
    express .provider .power .user [.«按交易习惯风险等调额»],
    express .provider .effect .user [.«不受该日常额度限制»] { required := [.«周期性扣款等除外场景»] }]

-- 风险 · 授权划转时，用户无须划转时再输入密码短信或生物核验
def paragraph_1660 : Clause :=
  clause 1660 "7" "6be55bb75eb3d85f" [
    express .user .noDuty .provider [.«划转时再输入密码短信或生物核验»] { required := [.«授权划转»] },
    express .provider .possibility .user [.«发生免密冒用»]
      { alternatives := [.«密码关联账户生物信息泄露», .«移动终端丢失被盗»] },
    express .user .liability .provider [.«承担相应经济损失»] { required := [.«泄露或丢失致免密冒用损失»] },
    express .user .duty .provider [.«谨慎保管个人信息和移动设备»]]

-- 执行 · 平台对应的效果为仅执行或传递被授权指令
def paragraph_1808 : Clause :=
  clause 1808 "8" "57fafb9bb2329a41" [
    express .provider .effect .user [.«仅执行或传递被授权指令»],
    express .provider .disclaimer .user [.«本服务损失»] { excluded := [.«未遵照指令或授权», .«操作或传递错误»] },
    express .user .duty .provider [.«与特定第三方协商或自负相关损失责任»]
      { required := [.«有上述损失»],
        excluded := [.«未遵照指令或授权», .«操作或传递错误»] }]

-- 提前终止 · 用户可查阅开通详情、依指引或客服申请提前终止
def paragraph_1934 : Clause :=
  clause 1934 "9" "015de56146d4b159" [
    express .user .permission .provider [.«查阅开通详情», .«依指引或客服申请提前终止»],
    express .provider .possibility .user [.«要求未完结订单及存续付款义务等条件»]
      { alternatives := [.«申请终止付款服务», .«申请撤回特定第三方付款授权»] },
    express .provider .possibility .user [.«继续执行相关授权指令»] { required := [.«限制支付账户功能», .«付款授权尚未终止»] },
    express .provider .priority .user [.«适用特定场景条件说明»]
      (takesPriority := ["一般终止说明"])]
    (needs := ["一般终止说明", "特定场景条件"])

-- 隐私 · 平台应依支付隐私政策保护处理资料
def paragraph_2146 : Clause :=
  clause 2146 "1@2146" "ed3efca34dbad5c5" [
    express .provider .duty .user [.«依支付隐私政策保护处理资料»],
    express .user .possibility .provider [.«同时需要第三方服务»],
    express .user .duty .provider [.«同时使用芝麻信用服务»] { required := [.«使用指明信用免押或免预付»] },
    express .external .permission .provider [.«依约必要范围向支付宝收集用户资料»]
      { required := [.«使用相关第三方服务», .«第三方协议约定»] }]
    (needs := ["支付宝支付隐私权政策", "第三方服务协议"])

-- 展示 · 扣款涉及交易时，相关主体应经客户端账单短信等展示交易
def paragraph_2304 : Clause :=
  clause 2304 "2@2304" "38cc26a12d824148" [
    express .group .duty .user [.«经客户端账单短信等展示交易»] { required := [.«扣款涉及交易»] }]

-- 中止 · 平台尽力全力保障权益改善服务
def paragraph_2369 : Clause :=
  clause 2369 "1@2369" "0b853492679862fb" [
    express .provider .effort .user [.«全力保障权益改善服务»],
    express .provider .power .user [.«暂停中止或终止付款授权服务»] { required := [.«任一所列事由成立»] }]

-- 监管 · 法规监管政策或监管要求或风控需要时，平台对应的效果为属停止服务事由
def paragraph_2431 : Clause :=
  clause 2431 "1.1" "5eb2a1e57d8006a6" [
    express .provider .effect .user [.«属停止服务事由»]
      { alternatives := [.«法规监管政策», .«监管要求», .«风控需要»] }] (sources := [2369])

-- 违规 · 情节严重，违反法律法规或违反本协议时，平台对应的效果为属停止服务事由
def paragraph_2465 : Clause :=
  clause 2465 "1.2" "b23500e39675ce16" [
    express .provider .effect .user [.«属停止服务事由»]
      { required := [.«情节严重»],
        alternatives := [.«违反法律法规», .«违反本协议»] }] (sources := [2369])

-- 用途 · 用于非法目的或利用服务侵害他人时，平台对应的效果为属停止服务事由
def paragraph_2492 : Clause :=
  clause 2492 "1.3" "86d37f4107b5f7fe" [
    express .provider .effect .user [.«属停止服务事由»]
      { alternatives := [.«用于非法目的», .«利用服务侵害他人»] }] (sources := [2369])

-- 账号 · 支付账户注销或限制支付账户功能时，平台对应的效果为属停止服务事由
def paragraph_2527 : Clause :=
  clause 2527 "1.4" "df3b92113b068852" [
    express .provider .effect .user [.«属停止服务事由»]
      { alternatives := [.«支付账户注销», .«限制支付账户功能»] }] (sources := [2369])

-- 合作 · 第三方合作暂停中止终止时，平台对应的效果为属停止服务事由
def paragraph_2549 : Clause :=
  clause 2549 "1.5" "0fea4c6ca7f27caf" [
    express .provider .effect .user [.«属停止服务事由»]
      { required := [.«第三方合作暂停中止终止»] }] (sources := [2369])

-- 告知 · 通过公告等提前通知停止服务时，平台对应的效果为属停止服务事由
def paragraph_2575 : Clause :=
  clause 2575 "1.6" "5293fd85e3a883fd" [
    express .provider .effect .user [.«属停止服务事由»]
      { required := [.«通过公告等提前通知停止服务»] }] (sources := [2369])

-- 存续 · 服务终止后发现此前违法或违规目的使用且造成支付宝损失时，平台可请求要求相应赔偿
def paragraph_2604 : Clause :=
  clause 2604 "1.6@2604" "dc8cf9432d9f7066" [
    express .provider .claim .user [.«要求相应赔偿»] { required := [.«服务终止后发现此前违法或违规目的使用», .«造成支付宝损失»] }]

-- 免责 · 所列原因致不能正常提供服务时，平台声明免于承担无法正常提供服务
def paragraph_2676 : Clause :=
  clause 2676 "1@2676" "f14167ce9fa72167" [
    express .provider .disclaimer .user [.«无法正常提供服务»] { required := [.«所列原因致不能正常提供服务»] }]

-- 维护 · 提前通知停机维护或升级时，平台对应的效果为属所列免责原因
def paragraph_2706 : Clause :=
  clause 2706 "1.1@2706" "33ecb9915a8975a4" [
    express .provider .effect .user [.«属所列免责原因»]
      { required := [.«提前通知停机维护或升级»] }] (sources := [2676])

-- 不可抗 · 灾害或恐袭等不可抗力时，平台对应的效果为属所列免责原因
def paragraph_2746 : Clause :=
  clause 2746 "1.2@2746" "cf1da0586e245fb9" [
    express .provider .effect .user [.«属所列免责原因»]
      { required := [.«灾害或恐袭等不可抗力»] }] (sources := [2676])

-- 设备 · 用户设备软件硬件线路供电故障时，平台对应的效果为属所列免责原因
def paragraph_2775 : Clause :=
  clause 2775 "1.3@2775" "c57fadfd9e7d371c" [
    express .provider .effect .user [.«属所列免责原因»]
      { required := [.«用户设备软件硬件线路供电故障»] }] (sources := [2676])

-- 操作 · 用户操作不当或未获授权认可的使用方式时，平台对应的效果为属所列免责原因
def paragraph_2804 : Clause :=
  clause 2804 "1.4@2804" "49acf746aed2833e" [
    express .provider .effect .user [.«属所列免责原因»]
      { alternatives := [.«用户操作不当», .«未获授权认可的使用方式»] }] (sources := [2676])

-- 管理 · 已善意管理，网络攻击拥堵不稳或系统设备通讯电力故障或银行原因或第三方瑕疵或政府行为等时，平台对应的效果为属所列免责原因
def paragraph_2837 : Clause :=
  clause 2837 "1.5@2837" "a0137bd76b15dfd3" [
    express .provider .effect .user [.«属所列免责原因»]
      { required := [.«已善意管理»],
        alternatives := [.«网络攻击拥堵不稳», .«系统设备通讯电力故障», .«银行原因», .«第三方瑕疵», .«政府行为等»] }] (sources := [2676])

-- 恢复 · 无法正常提供服务时，平台尽力采取合理行动积极促使恢复
def paragraph_2919 : Clause :=
  clause 2919 "1.5@2919" "283438a73e0a29b0" [
    express .provider .effort .user [.«采取合理行动积极促使恢复»]
      { required := [.«无法正常提供服务»] }] (sources := [2676])

-- 更新 · 平台应持续更新服务
def paragraph_2953 : Clause :=
  clause 2953 "1@2953" "58d2828248ec2527" [
    express .provider .duty .user [.«持续更新服务»],
    express .provider .possibility .user [.«更新协议»],
    express .provider .duty .user [.«通过公告客户端等通知»] { required := [.«协议更新»] },
    express .provider .effect .user [.«通知指定日生效»] { required := [.«协议更新»] },
    express .user .power .provider [.«停止使用»] { required := [.«不接受更新»] },
    express .parties .permission .provider [.«另行变更服务或条款»] { required := [.«双方协商一致»] }]

-- 法律 · 双方对应的效果为成立生效履行解释适用中国法排除港澳台
def paragraph_3133 : Clause :=
  clause 3133 "2@3133" "34df9d3d4456099f" [
    express .parties .effect .provider [.«成立生效履行解释适用中国法排除港澳台»]]

-- 争议 · 履约争议时，双方应友好协商
def paragraph_3207 : Clause :=
  clause 3207 "3@3207" "a78c8a78120f0c21" [
    express .parties .duty .provider [.«友好协商»] { required := [.«履约争议»] },
    express .parties .permission .provider [.«向被告住所地有管辖权法院起诉»] { required := [.«履约争议», .«协商不成»] }]

-- 顺位 · 本协议有约定时，平台适用顺序为适用本授权服务协议
def paragraph_3269 : Clause :=
  clause 3269 "4@3269" "6c2fdcd6c9f0ef77" [
    express .provider .priority .user [.«适用本授权服务协议»]
      { required := [.«本协议有约定»] }
      (takesPriority := ["支付服务协议等规则"]),
    express .provider .priority .user [.«按支付服务协议等处理»]
      { excluded := [.«本协议有约定»] }
      (takesPriority := ["授权服务协议未尽事项"])]
    (needs := ["支付服务协议等规则", "授权服务协议未尽事项", "支付宝支付服务协议"])

-- 分离 · 条款被视为无效或条款无法执行时，双方对应的效果为不影响其余约定的效力和执行
def paragraph_3333 : Clause :=
  clause 3333 "5@3333" "a01e17c6ac1ee4a7" [
    express .parties .effect .provider [.«不影响其余约定的效力和执行»]
      { alternatives := [.«条款被视为无效», .«条款无法执行»] }]

-- 等效 · 双方对应的效果为各项补充修订变更与正文同效纳入
def paragraph_3393 : Clause :=
  clause 3393 "6@3393" "a6831e5cbd64ebd3" [
    express .parties .effect .provider [.«各项补充修订变更与正文同效纳入»],
    express .user .duty .provider [.«一并遵守补充修订变更»]] (needs := ["补充修订变更"])

def agreement : Agreement where
  version := "alibaba-taobao-paymentpartner-cn-0633b325936e6b6a"
  operator := "支付宝支付科技有限公司。88VIP 所引第三方付款授权材料，不据此认定企业归属"
  clauses := [
    paragraph_14, paragraph_25, paragraph_300, paragraph_494,
    paragraph_585, paragraph_699, paragraph_812, paragraph_900,
    paragraph_1105, paragraph_1332, paragraph_1476, paragraph_1660,
    paragraph_1808, paragraph_1934, paragraph_2146, paragraph_2304,
    paragraph_2369, paragraph_2431, paragraph_2465, paragraph_2492,
    paragraph_2527, paragraph_2549, paragraph_2575, paragraph_2604,
    paragraph_2676, paragraph_2706, paragraph_2746, paragraph_2775,
    paragraph_2804, paragraph_2837, paragraph_2919, paragraph_2953,
    paragraph_3133, paragraph_3207, paragraph_3269, paragraph_3333,
    paragraph_3393]

end Lean4Terms.Corporations.Alibaba.Taobao.CN.PaymentPartner.Observed20261220H0633b325
