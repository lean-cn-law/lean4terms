import Lean4Terms.Domains.Terms.Agreement

namespace Lean4Terms.Corporations.Alibaba.Quark.CN.Accounting.Effective20230606Hec62e29c

open Lean4Terms.Agreements

-- 欢迎 · 使用夸克初会题库会员
def paragraph_66 : Clause :=
  clause 66 "@66" "00dd301c8cd327ee" [] (reason := "使用夸克初会题库会员")

-- 范围 · 双方对应的效果为购买者与动悦及合作单位共同缔结有效合同
def paragraph_84 : Clause :=
  clause 84 "@84" "c2ac8dadbfc4b453" [
    express .parties .effect .provider [.«购买者与动悦及合作单位共同缔结有效合同»]]

-- 审阅 · 用户应购买前认真阅读理解决定是否接受
def paragraph_198 : Clause :=
  clause 198 "@198" "ad27314c5a34091a" [
    express .user .duty .provider [.«购买前认真阅读理解决定是否接受»],
    express .provider .duty .user [.«加粗下划线提示免责限制管辖等重大条款»],
    express .user .duty .provider [.«停止后续操作»] { required := [.«认为权益可能受损»] },
    express .provider .effect .user [.«有理由相信已理解同意»] { required := [.«后续继续操作»] },
    express .minor .duty .provider [.«监护人陪同阅读确认»] { required := [.«未满十八岁»] }]

-- 更新 · 平台对应的效果为更新公布即替代旧条款
def paragraph_475 : Clause :=
  clause 475 "@475" "db222d485591a6d8" [
    express .provider .effect .user [.«更新公布即替代旧条款»],
    express .user .duty .provider [.«立即停用»] { required := [.«不同意修改»] },
    express .user .effect .provider [.«视为接受修改»] { required := [.«继续使用»] }]

-- 形态 · 夸克移动端初会频道题库及文档资源
def paragraph_567 : Clause :=
  clause 567 "1.1" "3716537c4f16c982" [] (reason := "夸克移动端初会频道题库及文档资源")

-- 会员 · 初会频道题库及文档付费服务
def paragraph_618 : Clause :=
  clause 618 "1.2" "bad22395afddce77" [] (reason := "初会频道题库及文档付费服务")

-- 主体 · 广州市动悦信息技术有限公司
def paragraph_671 : Clause :=
  clause 671 "1.3" "2637fbe9793d3e0a" [] (reason := "广州市动悦信息技术有限公司")

-- 生效 · 双方对应的效果为确认接受与使用付费服务孰先生效
def paragraph_719 : Clause :=
  clause 719 "2.1" "b2eeef2254f40d88" [
    express .parties .effect .provider [.«确认接受与使用付费服务孰先生效»]]

-- 组成 · 双方对应的效果为纳入隐私及用户协议等
def paragraph_782 : Clause :=
  clause 782 "2.2" "de086cd05c95a602" [
    express .parties .effect .provider [.«纳入隐私及用户协议等»],
    express .user .effect .provider [.«视为同意相关规则»]
      { required := [.«使用付费相关服务»] }]
    (needs := ["夸克隐私政策", "夸克用户协议"])

-- 渠道 · 用户对应的效果为合法渠道下载安装并使用夸克是取得服务前提
def paragraph_870 : Clause :=
  clause 870 "3.1" "9d652e900ec8889b" [
    express .user .effect .provider [.«合法渠道下载安装并使用夸克是取得服务前提»]]

-- 服务 · 平台有权按实际提供并不时增删修改调整暂停终止
def paragraph_932 : Clause :=
  clause 932 "3.2" "422b8b7a5e78f7ed" [
    express .provider .power .user [.«按实际提供并不时增删修改调整暂停终止»]]

-- 范围 · 专项试卷章节练习及资料等需购买初会题库会员
def paragraph_994 : Clause :=
  clause 994 "3.2(1)" "88519fd24044484b" [] (sources := [932]) (reason := "专项试卷章节练习及资料等需购买初会题库会员")

-- 期限 · 购买付费内容时，平台对应的效果为购买之日起在线有效三年
def paragraph_1087 : Clause :=
  clause 1087 "3.2(2)" "e15fea954c0b5f00" [
    express .provider .effect .user [.«购买之日起在线有效三年»] { required := [.«购买付费内容»] },
    express .user .permission .provider [.«在本地永久使用»] { required := [.«三年有效期内存至本地»] },
    express .user .permission .provider [.«在网盘永久使用»]
      { required := [.«三年有效期内存至网盘»] }] (sources := [932])

-- 通信 · 用户承担的责任为付费过程通信及上网费用
def paragraph_1153 : Clause :=
  clause 1153 "3.2(3)" "737a1df6996bbf53" [
    express .user .liability .provider [.«付费过程通信及上网费用»]] (sources := [932])

-- 优惠 · 平台适用顺序为优惠
def paragraph_1183 : Clause :=
  clause 1183 "3.3" "469b197b9798d349" [
    express .provider .priority .user [.«优惠»] (takesPriority := ["初会题库会员相关平台实时信息"]),
    express .provider .power .user [.«自定优惠内容条件期限并调整终止»]] (needs := ["初会题库会员相关平台实时信息"])

-- 价格 · 购买付费内容时，平台对应的效果为公司收费
def paragraph_1315 : Clause :=
  clause 1315 "3.4" "eb7b245ddf720f59" [
    express .provider .effect .user [.«公司收费»] { required := [.«购买付费内容»] },
    express .provider .duty .user [.«具体页面明示收费»] { required := [.«使用相关服务»] },
    express .user .advice .provider [.«审慎决定是否购买»],
    express .user .effect .provider [.«付费内容不退换且无法转移»],
    express .user .permission .provider [.«联系客服处理»] { alternatives := [.«不满意付费服务», .«付费服务有问题»] }]

-- 到期 · 用户可能版权到期无法继续在线打开
def paragraph_1448 : Clause :=
  clause 1448 "3.5" "9244392a893a667e" [
    express .user .possibility .provider [.«版权到期无法继续在线打开»]]

-- 陪同 · 未成年人应监护人陪同购买
def paragraph_1505 : Clause :=
  clause 1505 "3.6" "0073e8621a1bc76a" [
    express .minor .duty .provider [.«监护人陪同购买»]]

-- 账号 · 用户应保管账号
def paragraph_1539 : Clause :=
  clause 1539 "3.7" "7a70354f36aa996b" [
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
def paragraph_1725 : Clause :=
  clause 1725 "3.8" "c2c78317b72f6fa8" [
    express .provider .power .user [.«继续行权追责»] { required := [.«使用付费服务期间违规»] }]

-- 权利 · 平台对应的效果为拥有初会题库会员服务和知识产权
def paragraph_1789 : Clause :=
  clause 1789 "4.1" "6097c79011c1ed0f" [
    express .provider .effect .user [.«拥有初会题库会员服务和知识产权»],
    express .user .ban .provider [.«删改版权商标及其他声明标识»],
    express .anyone .ban .provider [.«任意下载复制改编传播等超范围使用»],
    express .provider .power .user [.«视情暂封或永久查封并要求赔偿»] { required := [.«发现超范围使用»] }]

-- 限制 · 用户不得对初会服务反向工程反编译反汇编、尝试取得初会题库服务源码、发行出租网络传播翻译初会题库会员软件
def paragraph_1978 : Clause :=
  clause 1978 "4.2" "d59c8ee44de28c9b" [
    express .user .ban .provider [.«对初会服务反向工程反编译反汇编», .«尝试取得初会题库服务源码», .«发行出租网络传播翻译初会题库会员软件»]]

-- 监视 · 排除公司事先许可时，任何人不得经自动设备或手动程序监视复制初会题库会员及内容
def paragraph_2067 : Clause :=
  clause 2067 "4.3" "eec0df12ca688d52" [
    express .anyone .ban .provider [.«经自动设备或手动程序监视复制初会题库会员及内容»] { excluded := [.«公司事先许可»] },
    express .provider .power .user [.«依法追责»] { required := [.«未许可程序监视复制»] }]

-- 义务 · 用户应遵法守约使用软件
def paragraph_2159 : Clause :=
  clause 2159 "4.4" "415243d66e4f0159" [
    express .user .duty .provider [.«遵法守约使用软件»]]

-- 信息 · 用户不得技术删改权利管理电子信息
def paragraph_2201 : Clause :=
  clause 2201 "4.4(1)" "88422c02fe4fdeef" [
    express .user .ban .provider [.«技术删改权利管理电子信息»]] (sources := [2159])

-- 保护 · 用户不得故意避开破坏著作权技术措施
def paragraph_2235 : Clause :=
  clause 2235 "4.4(2)" "b4edc7c71007174c" [
    express .user .ban .provider [.«故意避开破坏著作权技术措施»]] (sources := [2159])

-- 干扰 · 用户不得违规增删改干扰他人手机信息系统致无法正常运行
def paragraph_2271 : Clause :=
  clause 2271 "4.4(3)" "ebddf7bf2998a3af" [
    express .user .ban .provider [.«违规增删改干扰他人手机信息系统致无法正常运行»]] (sources := [2159])

-- 其他 · 用户不得其他损害夸克利益行为
def paragraph_2327 : Clause :=
  clause 2327 "4.4(4)" "318c1b0c7439d799" [
    express .user .ban .provider [.«其他损害夸克利益行为»]] (sources := [2159])

-- 购买 · 用户对应的效果为购买不转移知识产权
def paragraph_2350 : Clause :=
  clause 2350 "5.1" "8d4e6a9c3d9e1af7" [
    express .user .effect .provider [.«购买不转移知识产权»],
    express .user .ban .provider [.«超出本人学习使用已购内容»],
    express .user .effect .provider [.«属侵权»] { alternatives := [.«非法传播», .«牟利»] },
    express .provider .power .user [.«追究责任»] { alternatives := [.«非法传播», .«牟利»] },
    express .external .power .user [.«追究责任»]
      { required := [.«相关权利人»],
        alternatives := [.«非法传播», .«牟利»] }]

-- 规范 · 使用付费内容时，用户应遵守中国法律
def paragraph_2467 : Clause :=
  clause 2467 "5.2" "7fb01698a987ad70" [
    express .user .duty .provider [.«遵守中国法律»] { required := [.«使用付费内容»] },
    express .user .ban .provider [.«利用付费内容违法违规违策侵权»],
    express .provider .power .user [.«暂时或永久封禁»] { required := [.«行为违法违约»] },
    express .user .duty .provider [.«赔偿全部损失»] { required := [.«行为致动悦受损或第三人纠纷诉讼索赔»] }]

-- 禁用 · 依约依规依法限制冻结或终止时，用户承担的责任为限制冻结终止所致损失
def paragraph_2639 : Clause :=
  clause 2639 "5.3" "9450fa6a9db65eb9" [
    express .user .liability .provider [.«限制冻结终止所致损失»] { required := [.«依约依规依法限制冻结或终止»] },
    express .provider .effect .user [.«不恢复相关数据»]
      { required := [.«依约依规依法限制冻结或终止»] }]
    (needs := ["相关平台规则"])

-- 资料 · 资料泄露丢失盗用篡改等免责情形
def paragraph_2749 : Clause :=
  clause 2749 "@2749" "e5cad4156ed33deb" [] (reason := "资料泄露丢失盗用篡改等免责情形")

-- 政府 · 管制关闭下线等不可抗力致资料损害时，平台声明免于承担资料损害责任
def paragraph_2793 : Clause :=
  clause 2793 "六(1)" "07dbd9cc2c4b60bc" [
    express .provider .disclaimer .user [.«资料损害责任»]
      { required := [.«管制关闭下线等不可抗力致资料损害»] }] (sources := [2749])

-- 系统 · 计算机问题攻击病毒等致资料损害时，平台声明免于承担资料损害责任
def paragraph_2840 : Clause :=
  clause 2840 "六(2)" "5a9a1f3c61512c2d" [
    express .provider .disclaimer .user [.«资料损害责任»]
      { required := [.«计算机问题攻击病毒等致资料损害»] }] (sources := [2749])

-- 账户 · 网络安全致账号银行卡信息泄漏时，平台声明免于承担资料损害责任
def paragraph_2873 : Clause :=
  clause 2873 "六(3)" "12ad16a55030be36" [
    express .provider .disclaimer .user [.«资料损害责任»] { required := [.«网络安全致账号银行卡信息泄漏»] },
    express .user .possibility .provider [.«发生经济损失»]
      { required := [.«网络安全致账号银行卡信息泄漏»] }] (sources := [2749])

-- 维护 · 检修维护致网络服务合理时间中断时，平台声明免于承担合理时间中断责任
def paragraph_2916 : Clause :=
  clause 2916 "六(4)" "5ae2262d6e0962e1" [
    express .provider .disclaimer .user [.«合理时间中断责任»] { required := [.«检修维护致网络服务合理时间中断»] },
    express .provider .power .user [.«不预告因维护升级等暂停全部或部分网络服务»]] (sources := [2749])

-- 其他 · 其他不可归责于公司原因致资料损害时，平台声明免于承担资料损害责任
def paragraph_3030 : Clause :=
  clause 3030 "六(5)" "7f65c491c93a9390" [
    express .provider .disclaimer .user [.«资料损害责任»]
      { required := [.«其他不可归责于公司原因致资料损害»] }] (sources := [2749])

-- 维权 · 发现侵权内容时，用户应立即经邮箱或详情页举报并提供初步权利证据
def paragraph_3052 : Clause :=
  clause 3052 "7.1" "cfea623ec531b672" [
    express .user .duty .provider [.«立即经邮箱或详情页举报并提供初步权利证据»] { required := [.«发现侵权内容»] },
    express .provider .duty .user [.«依法及时处理»] { required := [.«投诉侵权»] },
    express .user .duty .provider [.«及时经邮箱联系»] { required := [.«被权利人投诉侵权»] }]

-- 顺序 · 平台适用顺序为未尽事项
def paragraph_3232 : Clause :=
  clause 3232 "7.2" "a76049bc84ab0c09" [
    express .provider .priority .user [.«未尽事项»] (takesPriority := ["夸克用户协议"]),
    express .provider .priority .user [.«付费条款冲突»]
      { required := [.«与夸克用户协议冲突»] }
      (takesPriority := ["本付费协议"])]
    (needs := ["夸克用户协议", "本付费协议"])

-- 法律 · 双方对应的效果为适用中华人民共和国法律
def paragraph_3270 : Clause :=
  clause 3270 "7.3" "cf37156c9b1c4ebc" [
    express .parties .effect .provider [.«适用中华人民共和国法律»],
    express .parties .effect .provider [.«其余条款有效有约束力»] { required := [.«某条全部或部分无效»] }]

-- 争议 · 协议争议时，双方应友好协商
def paragraph_3345 : Clause :=
  clause 3345 "7.4" "fecc18c401c3b9fd" [
    express .parties .duty .provider [.«友好协商»] { required := [.«协议争议»] },
    express .parties .effect .provider [.«提交广州互联网法院诉讼»] { required := [.«协议争议», .«协商不成»] }]

def agreement : Agreement where
  version := "alibaba-quark-accounting-cn-ec62e29cb9f88118"
  operator := "广州市动悦信息技术有限公司及其合作单位"
  clauses := [
    paragraph_66, paragraph_84, paragraph_198, paragraph_475,
    paragraph_567, paragraph_618, paragraph_671, paragraph_719,
    paragraph_782, paragraph_870, paragraph_932, paragraph_994,
    paragraph_1087, paragraph_1153, paragraph_1183, paragraph_1315,
    paragraph_1448, paragraph_1505, paragraph_1539, paragraph_1725,
    paragraph_1789, paragraph_1978, paragraph_2067, paragraph_2159,
    paragraph_2201, paragraph_2235, paragraph_2271, paragraph_2327,
    paragraph_2350, paragraph_2467, paragraph_2639, paragraph_2749,
    paragraph_2793, paragraph_2840, paragraph_2873, paragraph_2916,
    paragraph_3030, paragraph_3052, paragraph_3232, paragraph_3270,
    paragraph_3345]

end Lean4Terms.Corporations.Alibaba.Quark.CN.Accounting.Effective20230606Hec62e29c
