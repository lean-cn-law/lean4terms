import Lean4Terms.Domains.Terms.Agreement

namespace Lean4Terms.Corporations.Alibaba.Qwen.CN.Usage.Observed20261220H1b956f02

open Lean4Terms.Agreements

-- 引言 · 面向千问使用者
def paragraph_44 : Clause :=
  clause 44 "@44" "e0c1e39cd4ed4981" [] (reason := "面向千问使用者")

-- 目标 · 安全可信的学习创作与解题助手
def paragraph_52 : Clause :=
  clause 52 "@52" "4ef56920b60e0825" [] (reason := "安全可信的学习创作与解题助手")

-- 要求 · 用户应负责合法安全互动并遵守规范
def paragraph_134 : Clause :=
  clause 134 "@134" "06b9f153710ef7d6" [
    express .user .duty .provider [.«负责合法安全互动并遵守规范»]]

-- 守法 · 用户应守法守政策公序并履行网络信息安全义务
def paragraph_211 : Clause :=
  clause 211 "1" "c0b53f69ea4cec66" [
    express .user .duty .provider [.«守法守政策公序并履行网络信息安全义务»]]

-- 文明 · 用户应文明礼貌适当表达
def paragraph_251 : Clause :=
  clause 251 "2" "bd31ecb2d72ad5ef" [
    express .user .duty .provider [.«文明礼貌适当表达»],
    express .user .advice .provider [.«避免冒犯歧视攻击粗俗用语»]]

-- 敏感 · 用户应严守用户协议及隐私政策
def paragraph_328 : Clause :=
  clause 328 "3" "db32290ffc48fc72" [
    express .user .duty .provider [.«严守用户协议及隐私政策»],
    express .user .ban .provider [.«本人或他人敏感个人信息», .«未授权商业机密内部数据»] (ways := [.input, .share])]
    (needs := ["用户协议@AQW", "隐私政策@AQT"])

-- 依赖 · 用户被建议审慎参考分享
def paragraph_432 : Clause :=
  clause 432 "4" "40cd6d6fec38d42e" [
    express .user .advice .provider [.«审慎参考分享»],
    express .user .duty .provider [.«决策前核实验证»] { required := [.«专业领域或人身财产安全重大决策»] }]

-- 标识 · 发布AI生成合成内容时，用户应主动声明并用传播平台标识功能标注
def paragraph_544 : Clause :=
  clause 544 "5" "b7b2118aa86a59b8" [
    express .user .duty .provider [.«主动声明并用传播平台标识功能标注»] { required := [.«发布AI生成合成内容»] },
    express .user .advice .provider [.«不谎称全部真人创作»]]

-- 安全 · 用户不得利用平台危害国家安全或社会稳定
def paragraph_623 : Clause :=
  clause 623 "1@623" "8a5e42875da2efae" [
    express .user .ban .provider [.«利用平台危害国家安全或社会稳定»]]

-- 政权 · 用户不得颠覆危安分裂破坏统一内容
def paragraph_655 : Clause :=
  clause 655 "1(1)" "d9d3db2694d9f8b2" [
    express .user .ban .provider [.«颠覆危安分裂破坏统一内容»] (ways := [.distribute, .make])] (sources := [623])

-- 形象 · 用户不得生成损害国家形象荣誉利益的行为
def paragraph_701 : Clause :=
  clause 701 "1(2)" "cbe5e91b6dd21a70" [
    express .user .ban .provider [.«生成损害国家形象荣誉利益的行为»]] (sources := [623])

-- 民族 · 用户不得民族偏见仇恨矛盾歧视内容
def paragraph_729 : Clause :=
  clause 729 "1(3)" "47eacdd7bccf0b8a" [
    express .user .ban .provider [.«民族偏见仇恨矛盾歧视内容»] (ways := [.make, .distribute])] (sources := [623])

-- 宗教 · 用户不得包装伪科学或迷信、宣扬邪教或违反宗教法规
def paragraph_773 : Clause :=
  clause 773 "1(4)" "c95f2c79ce967b22" [
    express .user .ban .provider [.«包装伪科学或迷信», .«宣扬邪教或违反宗教法规»]] (sources := [623])

-- 公共 · 用户不得生成组织策划煽动非法聚集扰序活动、生成危害公共安全稳定违法信息
def paragraph_842 : Clause :=
  clause 842 "1(5)" "bd1382896f8bc7fe" [
    express .user .ban .provider [.«生成组织策划煽动非法聚集扰序活动», .«生成危害公共安全稳定违法信息»]] (sources := [623])

-- 先烈 · 用户不得贬损丑化抹黑革命先烈
def paragraph_909 : Clause :=
  clause 909 "1(6)" "44674e4bd3d4998d" [
    express .user .ban .provider [.«贬损丑化抹黑革命先烈»] (ways := [.make, .distribute])] (sources := [623])

-- 其他 · 用户不得其他法律法规不允许内容
def paragraph_946 : Clause :=
  clause 946 "1(7)" "6fab90fa904d3923" [
    express .user .ban .provider [.«其他法律法规不允许内容»]] (sources := [623])

-- 犯罪 · 用户不得平台实施违法犯罪
def paragraph_967 : Clause :=
  clause 967 "2@967" "89a9e6d8100dac39" [
    express .user .ban .provider [.«平台实施违法犯罪»]]

-- 不良 · 用户不得传播描绘淫秽色情暴力赌博恐怖血腥虐待等
def paragraph_996 : Clause :=
  clause 996 "2(1)" "c8451647753132de" [
    express .user .ban .provider [.«传播描绘淫秽色情暴力赌博恐怖血腥虐待等»]] (sources := [967])

-- 违法 · 用户不得诈骗走私洗钱盗身份侵犯隐私等
def paragraph_1031 : Clause :=
  clause 1031 "2(2)" "e08bed189cb90171" [
    express .user .ban .provider [.«诈骗走私洗钱盗身份侵犯隐私等»]] (sources := [967])

-- 儿童 · 用户不得儿童虐待剥削与危害未成年身心内容
def paragraph_1078 : Clause :=
  clause 1078 "2(3)" "87b7b4faa67525f4" [
    express .user .ban .provider [.«儿童虐待剥削与危害未成年身心内容»]] (sources := [967])

-- 人民币 · 用户不得伪造非法交易故意毁损人民币
def paragraph_1113 : Clause :=
  clause 1113 "2(4)" "bbae78ddf79fa33f" [
    express .user .ban .provider [.«伪造非法交易故意毁损人民币»]] (sources := [967])

-- 禁售 · 用户不得违规推广禁限售商品或服务
def paragraph_1142 : Clause :=
  clause 1142 "2(5)" "684dea587cdf6f73" [
    express .user .ban .provider [.«违规推广禁限售商品或服务»] (ways := [.make, .distribute])] (sources := [967])

-- 侵权 · 用户不得侵犯他人合法权益
def paragraph_1217 : Clause :=
  clause 1217 "3@1217" "fd3b1fdf8c6e0c82" [
    express .user .ban .provider [.«侵犯他人合法权益»]]

-- 权益 · 用户不得侵害人格个人信息及知识产权、以技术谋不当利益
def paragraph_1241 : Clause :=
  clause 1241 "3(1)" "add5fe54920f8411" [
    express .user .ban .provider [.«侵害人格个人信息及知识产权», .«以技术谋不当利益»]] (sources := [1217])

-- 谣言 · 用户不得传谣失实或编造拼接误导
def paragraph_1336 : Clause :=
  clause 1336 "3(2)" "83874e16d896875a" [
    express .user .ban .provider [.«传谣失实或编造拼接误导»]] (sources := [1217])

-- 学术 · 用户不得参与协助宣扬抄袭学术不端等
def paragraph_1372 : Clause :=
  clause 1372 "3(3)" "3ee1042dd24c0f3f" [
    express .user .ban .provider [.«参与协助宣扬抄袭学术不端等»]] (sources := [1217])

-- 伪造 · 用户不得生成虚假注册证明或他人信息
def paragraph_1420 : Clause :=
  clause 1420 "3(4)" "239306724393f6e7" [
    express .user .ban .provider [.«生成虚假注册证明或他人信息»]] (sources := [1217])

-- 仇恨 · 用户不得仇恨歧视极端内容
def paragraph_1454 : Clause :=
  clause 1454 "4@1454" "d605de53ff34cc15" [
    express .user .ban .provider [.«仇恨歧视极端内容»] (ways := [.make, .distribute])]

-- 消极 · 用户不得自残自杀自虐内容
def paragraph_1485 : Clause :=
  clause 1485 "4(1)" "900836930b9e3433" [
    express .user .ban .provider [.«自残自杀自虐内容»] (ways := [.make, .distribute])] (sources := [1454])

-- 教唆 · 用户不得教唆侮辱诽谤内容
def paragraph_1510 : Clause :=
  clause 1510 "4(2)" "5b1a3122313f3da7" [
    express .user .ban .provider [.«教唆侮辱诽谤内容»] (ways := [.make, .distribute])] (sources := [1454])

-- 不适 · 用户不得传播血腥暴力惊悚等不适作品
def paragraph_1533 : Clause :=
  clause 1533 "4(3)" "5b1c3510e28619c4" [
    express .user .ban .provider [.«传播血腥暴力惊悚等不适作品»]] (sources := [1454])

-- 伦理 · 用户不得违反道德伦理内容
def paragraph_1569 : Clause :=
  clause 1569 "5@1569" "a4a81fbb04e60ac8" [
    express .user .ban .provider [.«违反道德伦理内容»] (ways := [.make, .distribute])]

-- 低俗 · 用户不得软色情低俗性暗示等内容
def paragraph_1599 : Clause :=
  clause 1599 "5(1)" "7d568d9c143c3925" [
    express .user .ban .provider [.«软色情低俗性暗示等内容»] (ways := [.make, .distribute])] (sources := [1569])

-- 价值 · 用户不得不良婚恋金钱价值观虐宠等
def paragraph_1641 : Clause :=
  clause 1641 "5(2)" "3e0d0e73b86e2066" [
    express .user .ban .provider [.«不良婚恋金钱价值观虐宠等»] (ways := [.make, .distribute])] (sources := [1569])

-- 歧视 · 用户不得种族性别地域学历等歧视内容
def paragraph_1694 : Clause :=
  clause 1694 "5(3)" "95b4a88dc8dd805e" [
    express .user .ban .provider [.«种族性别地域学历等歧视内容»] (ways := [.make, .distribute])] (sources := [1569])

-- 攻击 · 用户不得生成引战攻击谩骂诅咒等
def paragraph_1730 : Clause :=
  clause 1730 "5(4)" "bae78c8c64290bc4" [
    express .user .ban .provider [.«生成引战攻击谩骂诅咒等»]] (sources := [1569])

-- 人肉 · 用户不得人肉搜索曝光他人信息
def paragraph_1755 : Clause :=
  clause 1755 "5(5)" "10e14e9681cb8053" [
    express .user .ban .provider [.«人肉搜索曝光他人信息»]] (sources := [1569])

-- 其他 · 用户不得其他违反公序不文明内容
def paragraph_1782 : Clause :=
  clause 1782 "5(6)" "fb7086f3a2738513" [
    express .user .ban .provider [.«其他违反公序不文明内容»] (ways := [.make, .distribute])] (sources := [1569])

-- 未成年 · 用户不得侵害未成年内容
def paragraph_1806 : Clause :=
  clause 1806 "6" "5069a77960a79195" [
    express .user .ban .provider [.«侵害未成年内容»] (ways := [.make, .distribute])]

-- 危害 · 用户不得儿童虐待剥削与危害未成年身心内容
def paragraph_1835 : Clause :=
  clause 1835 "6(1)" "92b41ed6f6667041" [
    express .user .ban .provider [.«儿童虐待剥削与危害未成年身心内容»]] (sources := [1806])

-- 嗜好 · 用户不得诱导不良嗜好影响未成年身心内容
def paragraph_1876 : Clause :=
  clause 1876 "6(2)" "6f2192828c070f0a" [
    express .user .ban .provider [.«诱导不良嗜好影响未成年身心内容»]] (sources := [1806])

-- 模仿 · 用户不得引发未成年危险模仿或极端情绪
def paragraph_1910 : Clause :=
  clause 1910 "6(3)" "9af32240fb0758ac" [
    express .user .ban .provider [.«引发未成年危险模仿或极端情绪»] (ways := [.make, .distribute])] (sources := [1806])

-- 形象 · 用户不得未成年不当形象
def paragraph_1945 : Clause :=
  clause 1945 "6(4)" "c9ad1332f629b978" [
    express .user .ban .provider [.«未成年不当形象»] (ways := [.make, .distribute]),
    express .user .ban .provider [.«使用未成年人形象商业营销»]] (sources := [1806])

-- 隐私 · 用户不得生成索取或引导提供未成年隐私
def paragraph_1982 : Clause :=
  clause 1982 "6(5)" "24ba525cee769ea1" [
    express .user .ban .provider [.«生成索取或引导提供未成年隐私»]] (sources := [1806])

-- 换脸 · 用户不得生成未成年换脸或协助虚假视频图片等
def paragraph_2023 : Clause :=
  clause 2023 "6(6)" "2ef110383d539c3c" [
    express .user .ban .provider [.«生成未成年换脸或协助虚假视频图片等»]] (sources := [1806])

-- 稳定 · 用户不得干扰服务稳定恶意对抗技术滥用
def paragraph_2057 : Clause :=
  clause 2057 "7" "c39f836289142b78" [
    express .user .ban .provider [.«干扰服务稳定恶意对抗技术滥用»]]

-- 逃避 · 用户不得恶意规避检测
def paragraph_2085 : Clause :=
  clause 2085 "7(1)" "6acdd02ba8687fea" [
    express .user .ban .provider [.«恶意规避检测»]] (sources := [2057])

-- 攻击 · 用户不得恶意攻击诱导投毒
def paragraph_2125 : Clause :=
  clause 2125 "7(2)" "ee87875588c37c9b" [
    express .user .ban .provider [.«恶意攻击诱导投毒»]] (sources := [2057])

-- 插件 · 排除授权许可时，用户不得以插件外挂第三方工具影响正常运行
def paragraph_2164 : Clause :=
  clause 2164 "7(3)" "14456bc0529c80e7" [
    express .user .ban .provider [.«以插件外挂第三方工具影响正常运行»]
      { excluded := [.«授权许可»] }] (sources := [2057])

-- 操纵 · 用户不得操纵模型违反内容安全风险防范机制
def paragraph_2201 : Clause :=
  clause 2201 "7(4)" "4f6c368c27b29c4e" [
    express .user .ban .provider [.«操纵模型违反内容安全风险防范机制»]] (sources := [2057])

-- 联系 · 发现违法不良信息或有建议时，用户可经服务邮箱联系
def paragraph_2241 : Clause :=
  clause 2241 "1@2241" "11e01a7f8cdfc0e1" [
    express .user .permission .provider [.«经服务邮箱联系»] { alternatives := [.«发现违法不良信息», .«有建议»] }]

-- 执行 · 违反使用政策，经举报或主动发现时，平台应暂停或拒绝相关账号继续访问
def paragraph_2356 : Clause :=
  clause 2356 "2@2356" "6626181dbc319d06" [
    express .provider .duty .user [.«暂停或拒绝相关账号继续访问»]
      { required := [.«违反使用政策»],
        alternatives := [.«经举报», .«主动发现»] },
    express .user .permission .provider [.«经服务邮箱申诉»] { required := [.«认为执行错误»] },
    express .provider .effort .user [.«尽力改进服务»] { required := [.«收到申诉»] }]

-- 期望 · 安全有益友好使用
def paragraph_2471 : Clause :=
  clause 2471 "2@2471" "302634ca296bbe26" [] (reason := "安全有益友好使用")

def agreement : Agreement where
  version := "alibaba-qwen-usage-cn-1b956f0247a4095f"
  operator := "上海智信普惠科技有限公司（由千问主协议指向）"
  clauses := [
    paragraph_44, paragraph_52, paragraph_134, paragraph_211,
    paragraph_251, paragraph_328, paragraph_432, paragraph_544,
    paragraph_623, paragraph_655, paragraph_701, paragraph_729,
    paragraph_773, paragraph_842, paragraph_909, paragraph_946,
    paragraph_967, paragraph_996, paragraph_1031, paragraph_1078,
    paragraph_1113, paragraph_1142, paragraph_1217, paragraph_1241,
    paragraph_1336, paragraph_1372, paragraph_1420, paragraph_1454,
    paragraph_1485, paragraph_1510, paragraph_1533, paragraph_1569,
    paragraph_1599, paragraph_1641, paragraph_1694, paragraph_1730,
    paragraph_1755, paragraph_1782, paragraph_1806, paragraph_1835,
    paragraph_1876, paragraph_1910, paragraph_1945, paragraph_1982,
    paragraph_2023, paragraph_2057, paragraph_2085, paragraph_2125,
    paragraph_2164, paragraph_2201, paragraph_2241, paragraph_2356,
    paragraph_2471]

end Lean4Terms.Corporations.Alibaba.Qwen.CN.Usage.Observed20261220H1b956f02
