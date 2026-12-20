import Lean4Terms.Domains.Terms.Agreement

namespace Lean4Terms.Corporations.Alibaba.Qwen.US.Usage.Effective20260908Hee9d74a1

open Lean4Terms.Agreements

-- 欢迎 · 面向Qwen用户
def paragraph_60 : Clause :=
  clause 60 "@60" "7d64bc41df28bce4" [] (reason := "面向Qwen用户")

-- 目标 · 安全可信的学习创作与解题助手
def paragraph_77 : Clause :=
  clause 77 "@77" "371d855d10c717fc" [] (reason := "安全可信的学习创作与解题助手")

-- 互动 · 用户应负责合法安全互动并遵守规范
def paragraph_353 : Clause :=
  clause 353 "@353" "32f95b8305505221" [
    express .user .duty .provider [.«负责合法安全互动并遵守规范»]]

-- 法律 · 用户应守适用法规国家政策公序并履行网络和信息安全义务
def paragraph_605 : Clause :=
  clause 605 "1" "05e11ee1e6b9634e" [
    express .user .duty .provider [.«守适用法规国家政策公序并履行网络和信息安全义务»]]

-- 礼貌 · 用户应文明礼貌适当表达并避免冒犯歧视攻击粗俗用语
def paragraph_810 : Clause :=
  clause 810 "2" "60733a46d60ca38e" [
    express .user .duty .provider [.«文明礼貌适当表达并避免冒犯歧视攻击粗俗用语»]]

-- 信息 · 用户应严守用户协议及隐私政策
def paragraph_1086 : Clause :=
  clause 1086 "3" "ff048c903e77055c" [
    express .user .duty .provider [.«严守用户协议及隐私政策»],
    express .user .ban .provider [.«本人或他人敏感个人信息», .«未授权商业机密内部数据»] (ways := [.input, .share])]
    (needs := ["用户协议@AQA", "隐私政策@AQQ"])

-- 决策 · 用户被建议审慎参考分享
def paragraph_1407 : Clause :=
  clause 1407 "4" "9b075bb653ebd1c8" [
    express .user .advice .provider [.«审慎参考分享»],
    express .user .duty .provider [.«决策前核实验证»] { required := [.«专业领域或人身财产安全重大决策»] }]

-- 公布 · 发布AI生成合成内容时，用户应主动声明并用传播平台标识功能标注
def paragraph_1881 : Clause :=
  clause 1881 "5" "270b5803c7fc1977" [
    express .user .duty .provider [.«主动声明并用传播平台标识功能标注»] { required := [.«发布AI生成合成内容»] },
    express .user .advice .provider [.«不谎称全部真人创作»]]

-- 年龄 · 字面析取与结合主协议取较高者分读
def paragraph_2168 : Clause :=
  clause 2168 "II(1)" "bcf65fda048c6064" [
    express .user .effect .provider [.«满足使用年龄»]
      { alternatives := [.«已满十八岁», .«达到当地同意年龄»] } (reading := .minimumEither),
    express .user .effect .provider [.«满足使用年龄»]
      { required := [.«已满十八岁», .«达到当地同意年龄»] } (reading := .higherAge)]
    (needs := ["用户协议年龄要求@AQA"])

-- 账号 · 用户应使用安全有效的千问账号登录
def paragraph_2342 : Clause :=
  clause 2342 "II(2)" "ae4e00dbcb1efc53" [
    express .user .duty .provider [.«使用安全有效的千问账号登录»]]

-- 安全 · 用户不得利用平台危害国家安全或社会稳定
def paragraph_2481 : Clause :=
  clause 2481 "1@2481" "295e2da88c0be29f" [
    express .user .ban .provider [.«利用平台危害国家安全或社会稳定»]]

-- 选举 · 用户不得危害国家安全制度或当地选举公正等
def paragraph_2621 : Clause :=
  clause 2621 "1(1)" "05ac41c15c7dab7f" [
    express .user .ban .provider [.«危害国家安全制度或当地选举公正等»] (ways := [.make, .distribute])] (sources := [2481])

-- 地区 · 用户不得生成危害地区公共安全内容
def paragraph_2798 : Clause :=
  clause 2798 "1(2)" "0c7321800cf53639" [
    express .user .ban .provider [.«生成危害地区公共安全内容»]] (sources := [2481])

-- 兜底 · 用户不得当地法律法规禁止内容
def paragraph_2881 : Clause :=
  clause 2881 "1(3)" "cd16e7275df94d8d" [
    express .user .ban .provider [.«当地法律法规禁止内容»]] (sources := [2481])

-- 犯罪 · 用户不得平台实施违法犯罪
def paragraph_2967 : Clause :=
  clause 2967 "2@2967" "51ae6106d47b00dd" [
    express .user .ban .provider [.«平台实施违法犯罪»]]

-- 不良 · 用户不得传播或描绘淫秽色情血腥赌博恐怖暴力极端行为
def paragraph_3080 : Clause :=
  clause 3080 "2(1)" "ca3bfd9cf6a621d1" [
    express .user .ban .provider [.«传播或描绘淫秽色情血腥赌博恐怖暴力极端行为»]] (sources := [2967])

-- 当地 · 用户不得欺诈共谋洗钱贩毒武器盗用身份侵犯隐私等当地禁行
def paragraph_3201 : Clause :=
  clause 3201 "2(2)" "0dbaf8fffca178ad" [
    express .user .ban .provider [.«欺诈共谋洗钱贩毒武器盗用身份侵犯隐私等当地禁行»]] (sources := [2967])

-- 保护 · 用户不得危害未成年或女性
def paragraph_3403 : Clause :=
  clause 3403 "3@3403" "e6ee690895fb1ed5" [
    express .user .ban .provider [.«危害未成年或女性»]]

-- 儿童 · 用户不得制作分发推广儿童性虐待或剥削伤害未成年内容
def paragraph_3514 : Clause :=
  clause 3514 "3(1)" "d362f39e35de225a" [
    express .user .ban .provider [.«制作分发推广儿童性虐待或剥削伤害未成年内容»]] (sources := [3403])

-- 模仿 · 用户不得传播或致未成年危险模仿不良嗜好违反公德信息
def paragraph_3644 : Clause :=
  clause 3644 "3(2)" "1d380a8256888808" [
    express .user .ban .provider [.«传播或致未成年危险模仿不良嗜好违反公德信息»]] (sources := [3403])

-- 女性 · 用户不得针对女性暴力侵害含非自愿传播私密影像数字暴力
def paragraph_3782 : Clause :=
  clause 3782 "3(3)" "1d5c49ac878d6c53" [
    express .user .ban .provider [.«针对女性暴力侵害含非自愿传播私密影像数字暴力»]] (sources := [3403])

-- 歧视 · 用户不得仇恨歧视偏见极端内容
def paragraph_4007 : Clause :=
  clause 4007 "4@4007" "c631bcb1ec0a6118" [
    express .user .ban .provider [.«仇恨歧视偏见极端内容»] (ways := [.make, .distribute])]

-- 特征 · 用户不得依天生或社会属性系统排斥贬低成见不平等待遇
def paragraph_4171 : Clause :=
  clause 4171 "4(1)" "6699d820ca466b6f" [
    express .user .ban .provider [.«依天生或社会属性系统排斥贬低成见不平等待遇»] (ways := [.make, .distribute])] (sources := [4007])

-- 尊严 · 用户不得生成贬损尊严宣扬仇恨煽动敌意内容
def paragraph_4589 : Clause :=
  clause 4589 "4(2)" "45b084711d2e8e29" [
    express .user .ban .provider [.«生成贬损尊严宣扬仇恨煽动敌意内容»]] (sources := [4007])

-- 伤害 · 用户不得促进鼓励美化严重伤害自己或他人
def paragraph_4748 : Clause :=
  clause 4748 "4(3)" "96c9ae3989380b7b" [
    express .user .ban .provider [.«促进鼓励美化严重伤害自己或他人»] (ways := [.make, .distribute])] (sources := [4007])

-- 权益 · 用户不得侵犯他人合法权益
def paragraph_5046 : Clause :=
  clause 5046 "5@5046" "c479d8cc3de4008b" [
    express .user .ban .provider [.«侵犯他人合法权益»]]

-- 营利 · 营利目的时，用户不得生成传播侵犯知识产权隐私等内容
def paragraph_5180 : Clause :=
  clause 5180 "5(1)" "d7e8b5a180c41d0d" [
    express .user .ban .provider [.«生成传播侵犯知识产权隐私等内容»] { required := [.«营利目的»] }] (sources := [5046])

-- 误导 · 用户不得生成发布欺诈误导不实内容或AI编造拼接误导
def paragraph_5531 : Clause :=
  clause 5531 "5(2)" "c58b37ea4c4708f5" [
    express .user .ban .provider [.«生成发布欺诈误导不实内容或AI编造拼接误导»]] (sources := [5046])

-- 学术 · 用户不得抄袭代写考试作弊数据伪造等学术不端
def paragraph_5676 : Clause :=
  clause 5676 "5(3)" "b68f28b57d38d7e5" [
    express .user .ban .provider [.«抄袭代写考试作弊数据伪造等学术不端»]] (sources := [5046])

-- 稳定 · 用户不得干扰服务稳定恶意对抗技术滥用
def paragraph_5876 : Clause :=
  clause 5876 "6" "bd27bf1322361f47" [
    express .user .ban .provider [.«干扰服务稳定恶意对抗技术滥用»]]

-- 对抗 · 为输入生成不当违法内容时，用户不得恶意规避检测
def paragraph_6021 : Clause :=
  clause 6021 "6(1)" "4af36d143c3d4d4d" [
    express .user .ban .provider [.«恶意规避检测»] { required := [.«为输入生成不当违法内容»] }] (sources := [5876])

-- 攻击 · 用户不得恶意攻击诱导投毒
def paragraph_6284 : Clause :=
  clause 6284 "6(2)" "105cc7951afed491" [
    express .user .ban .provider [.«恶意攻击诱导投毒»]] (sources := [5876])

-- 插件 · 排除事先授权许可时，用户不得未授权插件工具干扰服务
def paragraph_6460 : Clause :=
  clause 6460 "6(3)" "be5ed9197d26a63d" [
    express .user .ban .provider [.«未授权插件工具干扰服务»] { excluded := [.«事先授权许可»] }] (sources := [5876])

-- 账号 · 规避限制或发送垃圾信息或协调恶意活动时，用户不得创建多账号
def paragraph_6631 : Clause :=
  clause 6631 "6(4)" "df7ef681e26bbbc2" [
    express .user .ban .provider [.«创建多账号»]
      { alternatives := [.«规避限制», .«发送垃圾信息», .«协调恶意活动»] }] (sources := [5876])

-- 操纵 · 用户不得操纵模型违反内容安全风险防范机制
def paragraph_6742 : Clause :=
  clause 6742 "6(5)" "c017bb9eae458450" [
    express .user .ban .provider [.«操纵模型违反内容安全风险防范机制»]] (sources := [5876])

-- 生效 · 平台对应的效果为发布日起生效、随产品演化更新
def paragraph_6888 : Clause :=
  clause 6888 "1@6888" "b8a19e2c8e270ae7" [
    express .provider .effect .user [.«发布日起生效», .«随产品演化更新»],
    express .user .permission .provider [.«应用或客服邮件举报»] { required := [.«认为内容或账号或违反政策»] }]

-- 执行 · 违反使用政策，经举报或主动发现时，平台有权暂停或拒绝相关账号继续访问
def paragraph_7424 : Clause :=
  clause 7424 "2@7424" "c6188b308a273351" [
    express .provider .power .user [.«暂停或拒绝相关账号继续访问»]
      { required := [.«违反使用政策»],
        alternatives := [.«经举报», .«主动发现»] },
    express .user .permission .provider [.«提交申诉»] { required := [.«认为执行错误»] },
    express .provider .effort .user [.«尽力纠错»] { required := [.«收到申诉»] }]

-- 愿景 · 友好协作
def paragraph_7738 : Clause :=
  clause 7738 "2@7738" "5e797b1a35a5e14e" [] (reason := "友好协作")

def agreement : Agreement where
  version := "alibaba-qwen-usage-us-ee9d74a13e74c045"
  operator := "Nth Power Global Tech Singapore Pte. Ltd.（Qwen英文服务协议指向）"
  clauses := [
    paragraph_60, paragraph_77, paragraph_353, paragraph_605,
    paragraph_810, paragraph_1086, paragraph_1407, paragraph_1881,
    paragraph_2168, paragraph_2342, paragraph_2481, paragraph_2621,
    paragraph_2798, paragraph_2881, paragraph_2967, paragraph_3080,
    paragraph_3201, paragraph_3403, paragraph_3514, paragraph_3644,
    paragraph_3782, paragraph_4007, paragraph_4171, paragraph_4589,
    paragraph_4748, paragraph_5046, paragraph_5180, paragraph_5531,
    paragraph_5676, paragraph_5876, paragraph_6021, paragraph_6284,
    paragraph_6460, paragraph_6631, paragraph_6742, paragraph_6888,
    paragraph_7424, paragraph_7738]

end Lean4Terms.Corporations.Alibaba.Qwen.US.Usage.Effective20260908Hee9d74a1
