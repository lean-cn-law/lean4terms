import Lean4Terms.Domains.Terms.Agreement

namespace Lean4Terms.Corporations.Alibaba.Quark.CN.Learning.Effective20230606H532d2f9b

open Lean4Terms.Agreements

-- 审阅 · 开头动悦含关联公司，定义另指公司
def paragraph_59 : Clause :=
  clause 59 "@59" "c9961569014c3f88" [
    express .user .duty .provider [.«使用前充分阅读理解选择接受与否尤其免责限制争议»],
    express .minor .duty .provider [.«监护人陪读»]] (needs := ["夸克服务协议", "夸克隐私权政策"])

-- 更新 · 平台对应的效果为更新公布即替代旧条款
def paragraph_234 : Clause :=
  clause 234 "@234" "bed4480a017d75a1" [
    express .provider .effect .user [.«更新公布即替代旧条款»],
    express .user .permission .provider [.«软件内查看最新协议»],
    express .user .duty .provider [.«立即停用»] { required := [.«不同意修改»] },
    express .user .effect .provider [.«视为接受修改»] { required := [.«继续使用»] }]

-- 形态 · 夸克移动端学习服务平台
def paragraph_345 : Clause :=
  clause 345 "1.1" "a22a28a77b239344" [] (reason := "夸克移动端学习服务平台")

-- 主体 · 广州市动悦信息技术有限公司
def paragraph_380 : Clause :=
  clause 380 "1.2" "0d765ad6a7d66750" [] (reason := "广州市动悦信息技术有限公司")

-- 生效 · 双方对应的效果为确认接受与使用夸克孰先生效
def paragraph_427 : Clause :=
  clause 427 "2.1" "0d5c1d19538b8173" [
    express .parties .effect .provider [.«确认接受与使用夸克孰先生效»]]

-- 组成 · 双方对应的效果为纳入隐私网盘会员及实验室等规则
def paragraph_479 : Clause :=
  clause 479 "2.2" "c69d00ab62db4a26" [
    express .parties .effect .provider [.«纳入隐私网盘会员及实验室等规则»],
    express .user .effect .provider [.«视为同意相关规则»]
      { required := [.«使用夸克»] }]
    (needs := ["夸克隐私权政策", "网盘会员协议", "实验室使用须知"])

-- 渠道 · 用户对应的效果为合法渠道下载安装并使用夸克是授权前提
def paragraph_560 : Clause :=
  clause 560 "3.1" "3583fc3016b9178b" [
    express .user .effect .provider [.«合法渠道下载安装并使用夸克是授权前提»]]

-- 内容 · 平台有权按实际提供并不时增删修改调整
def paragraph_625 : Clause :=
  clause 625 "3.2" "cd89b95e392007d4" [
    express .provider .power .user [.«按实际提供并不时增删修改调整»]]

-- 试听 · 课程标识试听时，用户可免费试学
def paragraph_680 : Clause :=
  clause 680 "3.2(1)" "9a9135b1871e9848" [
    express .user .permission .provider [.«免费试学»] { required := [.«课程标识试听»] }] (sources := [625])

-- 付费 · 用户可购买课程
def paragraph_713 : Clause :=
  clause 713 "3.2(2)" "50945cd175e93a0f" [
    express .user .permission .provider [.«购买课程»],
    express .user .liability .provider [.«自负课程费用»],
    express .provider .possibility .user [.«因教学安排等调整老师或时间»],
    express .provider .priority .user [.«授课»]
      (takesPriority := ["实际安排"])] (sources := [625])
    (needs := ["实际安排"])

-- 流量 · 用户承担的责任为通信及上网费用
def paragraph_798 : Clause :=
  clause 798 "3.2(3)" "16e6b2814953c46a" [
    express .user .liability .provider [.«通信及上网费用»]] (sources := [625])

-- 保管 · 用户应保管账号密码
def paragraph_830 : Clause :=
  clause 830 "3.3" "22dfea43e1a0c78a" [
    express .user .duty .provider [.«保管账号密码»],
    express .user .ban .provider [.«倒卖转让出借出租出售分享给他人»],
    express .provider .power .user [.«视情暂封或永久查封»] { required := [.«将账号密码提供给他人»] },
    express .user .duty .provider [.«立即通知»] { required := [.«账号密码被未经授权使用»] },
    express .user .effect .provider [.«视为本人行为»]
      { required := [.«账号密码被未经授权使用»],
        excluded := [.«立即通知»] }]

-- 定价 · 平台对应的效果为通常收费
def paragraph_948 : Clause :=
  clause 948 "3.4" "dfe0a1f85566709e" [
    express .provider .effect .user [.«通常收费»],
    express .provider .power .user [.«自主定价调整»],
    express .user .permission .provider [.«联系客服处理»]
      { required := [.«不满意付费服务»],
        excluded := [.«特价课»] }]

-- 优惠 · 平台适用顺序为优惠
def paragraph_1036 : Clause :=
  clause 1036 "3.5" "6c394c3e100c2a55" [
    express .provider .priority .user [.«优惠»] (takesPriority := ["学习平台实时信息"]),
    express .provider .power .user [.«自定优惠内容条件期限并调整终止»],
    express .provider .effect .user [.«不退款»] { required := [.«优惠课程购买成功»] }] (needs := ["学习平台实时信息"])

-- 陪同 · 未成年人应监护人陪同购买
def paragraph_1176 : Clause :=
  clause 1176 "3.6" "b46e3978ccb30914" [
    express .minor .duty .provider [.«监护人陪同购买»]]

-- 留存 · 服务已终止时，平台有权保留全部使用信息
def paragraph_1210 : Clause :=
  clause 1210 "3.7" "48da837d11d6cfaf" [
    express .provider .power .user [.«保留全部使用信息»] { required := [.«服务已终止»] },
    express .provider .power .user [.«追究法律责任»] { required := [.«使用付费服务期间违规»] }]

-- 产权 · 平台对应的效果为拥有学习产品和知识产权
def paragraph_1295 : Clause :=
  clause 1295 "4.1" "67ac5ec3ac8d8e5b" [
    express .provider .effect .user [.«拥有学习产品和知识产权»],
    express .user .ban .provider [.«删改版权商标及其他声明标识»]]

-- 限制 · 用户不得对夸克及学习反向工程反编译反汇编、尝试获取学习源码、发行出租网络传播翻译学习软件
def paragraph_1382 : Clause :=
  clause 1382 "4.2" "e95eb5ec8e995348" [
    express .user .ban .provider [.«对夸克及学习反向工程反编译反汇编», .«尝试获取学习源码», .«发行出租网络传播翻译学习软件»]]

-- 课程 · 平台对应的效果为享有课程完全知识产权
def paragraph_1461 : Clause :=
  clause 1461 "4.3" "d265b0e4a99d9167" [
    express .provider .effect .user [.«享有课程完全知识产权»],
    express .anyone .ban .provider [.«任意下载复制含录屏翻录改编课程等超范围使用»] { excluded := [.«公司事先书面许可»] },
    express .provider .power .user [.«视情暂封或永久查封并要求赔偿»] { required := [.«发现课程超范围使用»] }]

-- 监视 · 排除公司事先许可时，任何人不得经自动设备或手动程序监视复制学习页面内容
def paragraph_1594 : Clause :=
  clause 1594 "4.4" "cb28a4ae5c839fe1" [
    express .anyone .ban .provider [.«经自动设备或手动程序监视复制学习页面内容»] { excluded := [.«公司事先许可»] },
    express .provider .power .user [.«依法追责»] { required := [.«未许可程序监视复制»] }]

-- 义务 · 用户应遵法守约使用软件
def paragraph_1683 : Clause :=
  clause 1683 "4.5" "0f7679e2efba36b9" [
    express .user .duty .provider [.«遵法守约使用软件»]]

-- 信息 · 用户不得技术删改权利管理电子信息
def paragraph_1725 : Clause :=
  clause 1725 "4.5(1)" "4545bd3c468f3794" [
    express .user .ban .provider [.«技术删改权利管理电子信息»]] (sources := [1683])

-- 保护 · 用户不得故意避开破坏著作权技术措施
def paragraph_1760 : Clause :=
  clause 1760 "4.5(2)" "b4edc7c71007174c" [
    express .user .ban .provider [.«故意避开破坏著作权技术措施»]] (sources := [1683])

-- 干扰 · 用户不得违规增删改干扰他人手机信息系统致无法正常运行
def paragraph_1796 : Clause :=
  clause 1796 "4.5(3)" "ebddf7bf2998a3af" [
    express .user .ban .provider [.«违规增删改干扰他人手机信息系统致无法正常运行»]] (sources := [1683])

-- 广告 · 用户不得发布非法广告
def paragraph_1852 : Clause :=
  clause 1852 "4.6" "0a2dda0a0f082ea4" [
    express .user .ban .provider [.«发布非法广告»],
    express .provider .disclaimer .user [.«广告所致后果»],
    express .user .advice .provider [.«营造良好网络环境»],
    express .provider .power .user [.«终止服务追责»] { required := [.«发现违法»] }]

-- 资料 · 资料泄露丢失盗用篡改等免责情形
def paragraph_1952 : Clause :=
  clause 1952 "@1952" "5da8c02c52461b64" [] (reason := "资料泄露丢失盗用篡改等免责情形")

-- 政府 · 管制关闭下线等不可抗力致资料损害时，平台声明免于承担资料损害责任
def paragraph_1995 : Clause :=
  clause 1995 "五(1)" "19040c31a58eb2ed" [
    express .provider .disclaimer .user [.«资料损害责任»]
      { required := [.«管制关闭下线等不可抗力致资料损害»] }] (sources := [1952])

-- 系统 · 计算机问题攻击病毒等致资料损害时，平台声明免于承担资料损害责任
def paragraph_2040 : Clause :=
  clause 2040 "五(2)" "5a9a1f3c61512c2d" [
    express .provider .disclaimer .user [.«资料损害责任»]
      { required := [.«计算机问题攻击病毒等致资料损害»] }] (sources := [1952])

-- 账号 · 网络安全致账号银行卡信息泄漏时，平台声明免于承担资料损害责任
def paragraph_2073 : Clause :=
  clause 2073 "五(3)" "7f6a2b075a818477" [
    express .provider .disclaimer .user [.«资料损害责任»] { required := [.«网络安全致账号银行卡信息泄漏»] },
    express .user .possibility .provider [.«发生经济损失»]
      { required := [.«网络安全致账号银行卡信息泄漏»] }] (sources := [1952])

-- 其他 · 其他不可归责于公司原因致资料损害时，平台声明免于承担资料损害责任
def paragraph_2115 : Clause :=
  clause 2115 "五(4)" "c98d51be8fb41594" [
    express .provider .disclaimer .user [.«资料损害责任»]
      { required := [.«其他不可归责于公司原因致资料损害»] }] (sources := [1952])

-- 顺序 · 有子服务单独协议时，双方对应的效果为子服务受单独协议约束
def paragraph_2137 : Clause :=
  clause 2137 "1" "73561a596d8c69a4" [
    express .parties .effect .provider [.«子服务受单独协议约束»] { required := [.«有子服务单独协议»] },
    express .provider .priority .user [.«未尽事项»] (takesPriority := ["夸克用户协议"]),
    express .provider .priority .user [.«学习条款冲突»]
      { required := [.«与夸克用户协议冲突»] }
      (takesPriority := ["本学习协议"])]
    (needs := ["夸克用户协议", "本学习协议", "子服务单独协议"])

-- 法律 · 双方对应的效果为适用中华人民共和国法律
def paragraph_2223 : Clause :=
  clause 2223 "2" "c716801c3d911834" [
    express .parties .effect .provider [.«适用中华人民共和国法律»]]

-- 争议 · 协议争议时，双方应友好协商
def paragraph_2258 : Clause :=
  clause 2258 "3" "323ee22392425e43" [
    express .parties .duty .provider [.«友好协商»] { required := [.«协议争议»] },
    express .parties .effect .provider [.«提交广州互联网法院诉讼»] { required := [.«协议争议», .«协商不成»] }]

-- 联系 · 用户可经客服邮箱反馈建议
def paragraph_2305 : Clause :=
  clause 2305 "4" "f6481bc6641fe19c" [
    express .user .permission .provider [.«经客服邮箱反馈建议»]]

def agreement : Agreement where
  version := "alibaba-quark-learning-cn-532d2f9b3cb96444"
  operator := "广州市动悦信息技术有限公司及其关联公司"
  clauses := [
    paragraph_59, paragraph_234, paragraph_345, paragraph_380,
    paragraph_427, paragraph_479, paragraph_560, paragraph_625,
    paragraph_680, paragraph_713, paragraph_798, paragraph_830,
    paragraph_948, paragraph_1036, paragraph_1176, paragraph_1210,
    paragraph_1295, paragraph_1382, paragraph_1461, paragraph_1594,
    paragraph_1683, paragraph_1725, paragraph_1760, paragraph_1796,
    paragraph_1852, paragraph_1952, paragraph_1995, paragraph_2040,
    paragraph_2073, paragraph_2115, paragraph_2137, paragraph_2223,
    paragraph_2258, paragraph_2305]

end Lean4Terms.Corporations.Alibaba.Quark.CN.Learning.Effective20230606H532d2f9b
