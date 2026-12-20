import Lean4Terms.Domains.Terms.Agreement

namespace Lean4Terms.Corporations.Alibaba.Quark.CN.Document.Effective20230606Hd802a03d

open Lean4Terms.Agreements

-- 欢迎 · 使用夸克文档
def paragraph_58 : Clause :=
  clause 58 "@58" "cb960a4fd261c39e" [] (reason := "使用夸克文档")

-- 范围 · 双方对应的效果为购买者与动悦及合作单位共同缔结有效合同
def paragraph_69 : Clause :=
  clause 69 "@69" "2d41003dabf601a4" [
    express .parties .effect .provider [.«购买者与动悦及合作单位共同缔结有效合同»]]

-- 审阅 · 用户应购买前认真阅读理解决定是否接受
def paragraph_158 : Clause :=
  clause 158 "@158" "3550e49562517982" [
    express .user .duty .provider [.«购买前认真阅读理解决定是否接受»],
    express .provider .duty .user [.«加粗下划线提示免责限制管辖等重大条款»],
    express .user .duty .provider [.«停止后续操作»] { required := [.«认为权益可能受损»] },
    express .provider .effect .user [.«有理由相信已理解同意»] { required := [.«后续继续操作»] },
    express .minor .duty .provider [.«监护人陪同阅读确认»] { required := [.«未满十八岁»] }]

-- 更新 · 平台对应的效果为更新公布即替代旧条款
def paragraph_430 : Clause :=
  clause 430 "@430" "e856d7cee60c3f1c" [
    express .provider .effect .user [.«更新公布即替代旧条款»],
    express .user .duty .provider [.«立即停用»] { required := [.«不同意修改»] },
    express .user .effect .provider [.«视为接受修改»] { required := [.«继续使用»] }]

-- 形态 · 夸克移动端文档频道资源平台
def paragraph_517 : Clause :=
  clause 517 "1.1" "f5f59dcd4ff3e3fe" [] (reason := "夸克移动端文档频道资源平台")

-- 主体 · 广州市动悦信息技术有限公司
def paragraph_557 : Clause :=
  clause 557 "1.2" "0d765ad6a7d66750" [] (reason := "广州市动悦信息技术有限公司")

-- 生效 · 双方对应的效果为确认接受与使用付费服务孰先生效
def paragraph_604 : Clause :=
  clause 604 "2.1" "2d4cb2e4e99d8f05" [
    express .parties .effect .provider [.«确认接受与使用付费服务孰先生效»]]

-- 组成 · 双方对应的效果为纳入隐私及用户协议等
def paragraph_662 : Clause :=
  clause 662 "2.2" "479a1f28d7569a9d" [
    express .parties .effect .provider [.«纳入隐私及用户协议等»],
    express .user .effect .provider [.«视为同意相关规则»]
      { required := [.«使用付费相关服务»] }]
    (needs := ["隐私政策", "夸克用户协议"])

-- 渠道 · 用户对应的效果为合法渠道下载安装并使用夸克是取得服务前提
def paragraph_740 : Clause :=
  clause 740 "3.1" "bc6fb4fd671b0150" [
    express .user .effect .provider [.«合法渠道下载安装并使用夸克是取得服务前提»]]

-- 服务 · 平台有权按实际提供并不时增删修改调整暂停终止
def paragraph_797 : Clause :=
  clause 797 "3.2" "6fecbb4466b0859c" [
    express .provider .power .user [.«按实际提供并不时增删修改调整暂停终止»]]

-- 内容 · 需单独购买才可用的演示文稿和合同模板期刊论文等
def paragraph_854 : Clause :=
  clause 854 "3.2(1)" "26996e2981a8b3c5" [] (sources := [797]) (reason := "需单独购买才可用的演示文稿和合同模板期刊论文等")

-- 通信 · 用户承担的责任为付费过程通信及上网费用
def paragraph_920 : Clause :=
  clause 920 "3.2(2)" "8c9a82b9f4fc311f" [
    express .user .liability .provider [.«付费过程通信及上网费用»]] (sources := [797])

-- 优惠 · 平台适用顺序为优惠
def paragraph_950 : Clause :=
  clause 950 "3.3" "821aaf407da73c9c" [
    express .provider .priority .user [.«优惠»] (takesPriority := ["文档相关平台实时信息"]),
    express .provider .power .user [.«自定优惠内容条件期限并调整终止»]] (needs := ["文档相关平台实时信息"])

-- 价格 · 购买付费内容时，平台对应的效果为公司及关联方收费
def paragraph_1072 : Clause :=
  clause 1072 "3.4" "e88fe019612e8dda" [
    express .provider .effect .user [.«公司及关联方收费»] { required := [.«购买付费内容»] },
    express .provider .duty .user [.«具体页面明示收费»] { required := [.«使用相关服务»] },
    express .user .advice .provider [.«审慎决定是否购买»],
    express .user .effect .provider [.«付费内容不退换且无法转移»],
    express .user .permission .provider [.«联系客服处理»] { alternatives := [.«不满意付费服务», .«付费服务有问题»] }]

-- 到期 · 用户可能版权到期无法继续在线打开
def paragraph_1206 : Clause :=
  clause 1206 "3.5" "7e5f97cab41ccc39" [
    express .user .possibility .provider [.«版权到期无法继续在线打开»],
    express .user .advice .provider [.«及时存本地或网盘»] { required := [.«购买付费内容»] },
    express .provider .disclaimer .user [.«版权到期无法继续在线打开的责任»]
      { required := [.«版权到期无法继续在线打开»],
        excluded := [.«已及时存本地或网盘»] }]

-- 陪同 · 未成年人应监护人陪同购买
def paragraph_1325 : Clause :=
  clause 1325 "3.6" "0073e8621a1bc76a" [
    express .minor .duty .provider [.«监护人陪同购买»]]

-- 账号 · 用户应保管账号
def paragraph_1359 : Clause :=
  clause 1359 "3.7" "7a70354f36aa996b" [
    express .user .duty .provider [.«保管账号»],
    express .user .ban .provider [.«倒卖转让出借出租出售分享给他人»],
    express .provider .power .user [.«视情暂封或永久查封»] { required := [.«将账号给他人使用»] },
    express .user .duty .provider [.«立即通知»] { required := [.«账号被未经授权使用»] },
    express .user .effect .provider [.«视为本人行为»]
      { required := [.«账号被未经授权使用»],
        excluded := [.«立即通知»] },
    express .user .ban .provider [.«通过卖转盗租账号等获取付费内容»],
    express .user .liability .provider [.«利用账号活动所致一切损失»],
    express .provider .disclaimer .user [.«账号活动致损责任»]]

-- 违约 · 使用付费服务期间违规时，平台有权继续行权追责
def paragraph_1545 : Clause :=
  clause 1545 "3.8" "c2c78317b72f6fa8" [
    express .provider .power .user [.«继续行权追责»] { required := [.«使用付费服务期间违规»] }]

-- 权利 · 平台对应的效果为拥有文档服务和知识产权
def paragraph_1609 : Clause :=
  clause 1609 "4.1" "85375327bb2eab4e" [
    express .provider .effect .user [.«拥有文档服务和知识产权»],
    express .user .ban .provider [.«删改版权商标及其他声明标识»],
    express .anyone .ban .provider [.«任意下载复制改编传播等超范围使用»],
    express .provider .power .user [.«视情暂封或永久查封并要求赔偿»] { required := [.«发现超范围使用»] }]

-- 限制 · 用户不得反向工程反编译反汇编尝试获取源码、发行出租网络传播翻译服务软件
def paragraph_1788 : Clause :=
  clause 1788 "4.2" "f2b061f5eb022fde" [
    express .user .ban .provider [.«反向工程反编译反汇编尝试获取源码», .«发行出租网络传播翻译服务软件»]]

-- 监视 · 排除公司事先许可时，任何人不得经自动设备或手动程序监视复制文档及内容
def paragraph_1870 : Clause :=
  clause 1870 "4.3" "e2afb985dc57ad8c" [
    express .anyone .ban .provider [.«经自动设备或手动程序监视复制文档及内容»] { excluded := [.«公司事先许可»] },
    express .provider .power .user [.«依法追责»] { required := [.«未许可程序监视复制»] }]

-- 义务 · 用户应遵法守约使用软件
def paragraph_1957 : Clause :=
  clause 1957 "4.4" "415243d66e4f0159" [
    express .user .duty .provider [.«遵法守约使用软件»]]

-- 信息 · 用户不得技术删改权利管理电子信息
def paragraph_1999 : Clause :=
  clause 1999 "4.4(1)" "88422c02fe4fdeef" [
    express .user .ban .provider [.«技术删改权利管理电子信息»]] (sources := [1957])

-- 保护 · 用户不得故意避开破坏著作权技术措施
def paragraph_2033 : Clause :=
  clause 2033 "4.4(2)" "b4edc7c71007174c" [
    express .user .ban .provider [.«故意避开破坏著作权技术措施»]] (sources := [1957])

-- 干扰 · 用户不得违规增删改干扰他人手机信息系统致无法正常运行
def paragraph_2069 : Clause :=
  clause 2069 "4.4(3)" "ebddf7bf2998a3af" [
    express .user .ban .provider [.«违规增删改干扰他人手机信息系统致无法正常运行»]] (sources := [1957])

-- 其他 · 用户不得其他损害夸克利益行为
def paragraph_2125 : Clause :=
  clause 2125 "4.4(4)" "318c1b0c7439d799" [
    express .user .ban .provider [.«其他损害夸克利益行为»]] (sources := [1957])

-- 购买 · 用户对应的效果为购买不转移知识产权
def paragraph_2148 : Clause :=
  clause 2148 "5.1" "985c7285fc038f57" [
    express .user .effect .provider [.«购买不转移知识产权»],
    express .user .ban .provider [.«超出本人学习使用已购内容»],
    express .user .effect .provider [.«属侵权»] { alternatives := [.«非法传播», .«牟利»] },
    express .provider .power .user [.«追究责任»] { alternatives := [.«非法传播», .«牟利»] },
    express .external .power .user [.«追究责任»]
      { required := [.«相关权利人»],
        alternatives := [.«非法传播», .«牟利»] }]

-- 规范 · 使用付费内容时，用户应遵守中国法律
def paragraph_2262 : Clause :=
  clause 2262 "5.2" "de86e6d322c65377" [
    express .user .duty .provider [.«遵守中国法律»] { required := [.«使用付费内容»] },
    express .user .ban .provider [.«利用付费内容违法违规违策侵权»],
    express .provider .power .user [.«暂时或永久封禁»] { required := [.«行为违法违约»] },
    express .user .duty .provider [.«赔偿全部损失»] { required := [.«行为致动悦受损或第三人纠纷诉讼索赔»] }]

-- 禁用 · 依约依规依法限制冻结或终止时，用户承担的责任为限制冻结终止所致损失
def paragraph_2429 : Clause :=
  clause 2429 "5.3" "6cd68a8f81970a20" [
    express .user .liability .provider [.«限制冻结终止所致损失»] { required := [.«依约依规依法限制冻结或终止»] },
    express .provider .effect .user [.«不恢复相关数据»]
      { required := [.«依约依规依法限制冻结或终止»] }]
    (needs := ["相关平台规则"])

-- 资料 · 资料泄露丢失盗用篡改等免责情形
def paragraph_2534 : Clause :=
  clause 2534 "@2534" "e5cad4156ed33deb" [] (reason := "资料泄露丢失盗用篡改等免责情形")

-- 政府 · 管制关闭下线等不可抗力致资料损害时，平台声明免于承担资料损害责任
def paragraph_2578 : Clause :=
  clause 2578 "六(1)" "07dbd9cc2c4b60bc" [
    express .provider .disclaimer .user [.«资料损害责任»]
      { required := [.«管制关闭下线等不可抗力致资料损害»] }] (sources := [2534])

-- 系统 · 计算机问题攻击病毒等致资料损害时，平台声明免于承担资料损害责任
def paragraph_2625 : Clause :=
  clause 2625 "六(2)" "5a9a1f3c61512c2d" [
    express .provider .disclaimer .user [.«资料损害责任»]
      { required := [.«计算机问题攻击病毒等致资料损害»] }] (sources := [2534])

-- 账户 · 网络安全致账号银行卡信息泄漏时，平台声明免于承担资料损害责任
def paragraph_2658 : Clause :=
  clause 2658 "六(3)" "12ad16a55030be36" [
    express .provider .disclaimer .user [.«资料损害责任»] { required := [.«网络安全致账号银行卡信息泄漏»] },
    express .user .possibility .provider [.«发生经济损失»]
      { required := [.«网络安全致账号银行卡信息泄漏»] }] (sources := [2534])

-- 维护 · 检修维护致网络服务合理时间中断时，平台声明免于承担合理时间中断责任
def paragraph_2701 : Clause :=
  clause 2701 "六(4)" "5ae2262d6e0962e1" [
    express .provider .disclaimer .user [.«合理时间中断责任»] { required := [.«检修维护致网络服务合理时间中断»] },
    express .provider .power .user [.«不预告因维护升级等暂停全部或部分网络服务»]] (sources := [2534])

-- 其他 · 其他不可归责于公司原因致资料损害时，平台声明免于承担资料损害责任
def paragraph_2815 : Clause :=
  clause 2815 "六(5)" "7f65c491c93a9390" [
    express .provider .disclaimer .user [.«资料损害责任»]
      { required := [.«其他不可归责于公司原因致资料损害»] }] (sources := [2534])

-- 维权 · 发现侵权内容时，用户应立即经邮箱或详情页举报并提供初步权利证据
def paragraph_2837 : Clause :=
  clause 2837 "7.1" "09152b1267468077" [
    express .user .duty .provider [.«立即经邮箱或详情页举报并提供初步权利证据»] { required := [.«发现侵权内容»] },
    express .provider .duty .user [.«依法及时处理»] { required := [.«投诉侵权»] },
    express .user .duty .provider [.«及时经邮箱或详情页举报入口联系»] { required := [.«被权利人投诉侵权»] }]

-- 顺序 · 平台适用顺序为未尽事项
def paragraph_3025 : Clause :=
  clause 3025 "7.2" "a76049bc84ab0c09" [
    express .provider .priority .user [.«未尽事项»] (takesPriority := ["夸克用户协议"]),
    express .provider .priority .user [.«付费条款冲突»]
      { required := [.«与夸克用户协议冲突»] }
      (takesPriority := ["本付费协议"])]
    (needs := ["夸克用户协议", "本付费协议"])

-- 法律 · 双方对应的效果为适用中华人民共和国法律
def paragraph_3063 : Clause :=
  clause 3063 "7.3" "cf37156c9b1c4ebc" [
    express .parties .effect .provider [.«适用中华人民共和国法律»],
    express .parties .effect .provider [.«其余条款有效有约束力»] { required := [.«某条全部或部分无效»] }]

-- 争议 · 协议争议时，双方应友好协商
def paragraph_3138 : Clause :=
  clause 3138 "7.4" "fecc18c401c3b9fd" [
    express .parties .duty .provider [.«友好协商»] { required := [.«协议争议»] },
    express .parties .effect .provider [.«提交广州互联网法院诉讼»] { required := [.«协议争议», .«协商不成»] }]

def agreement : Agreement where
  version := "alibaba-quark-document-cn-d802a03d4c6623c8"
  operator := "广州市动悦信息技术有限公司及其合作单位"
  clauses := [
    paragraph_58, paragraph_69, paragraph_158, paragraph_430,
    paragraph_517, paragraph_557, paragraph_604, paragraph_662,
    paragraph_740, paragraph_797, paragraph_854, paragraph_920,
    paragraph_950, paragraph_1072, paragraph_1206, paragraph_1325,
    paragraph_1359, paragraph_1545, paragraph_1609, paragraph_1788,
    paragraph_1870, paragraph_1957, paragraph_1999, paragraph_2033,
    paragraph_2069, paragraph_2125, paragraph_2148, paragraph_2262,
    paragraph_2429, paragraph_2534, paragraph_2578, paragraph_2625,
    paragraph_2658, paragraph_2701, paragraph_2815, paragraph_2837,
    paragraph_3025, paragraph_3063, paragraph_3138]

end Lean4Terms.Corporations.Alibaba.Quark.CN.Document.Effective20230606Hd802a03d
