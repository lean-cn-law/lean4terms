import Lean4Terms.Domains.Terms.Agreement

namespace Lean4Terms.Corporations.Alibaba.Quark.CN.Algorithm.Observed20261220Hcad583d0

open Lean4Terms.Agreements

-- 欢迎 · 引入夸克智能服务
def paragraph_51 : Clause :=
  clause 51 "@51" "295f62335b09811d" [] (reason := "引入夸克智能服务")

-- 目的 · 用户被建议使用前细读输入隐私及免责说明
def paragraph_72 : Clause :=
  clause 72 "@72" "f2f336dff9eb080b" [
    express .user .advice .provider [.«使用前细读输入隐私及免责说明»]]

-- 机制 · 平台可能依指令自动分析生成参考信息
def paragraph_188 : Clause :=
  clause 188 "@188" "2cc20b3bea8ca3eb" [
    express .provider .possibility .user [.«依指令自动分析生成参考信息»]]

-- 训练 · 平台可能为提供服务收集主动输入指令行为反馈
def paragraph_254 : Clause :=
  clause 254 "@254" "50dfbd3ed9058e60" [
    express .provider .possibility .user [.«为提供服务收集主动输入指令行为反馈»],
    express .provider .effect .user [.«分析计算以理解问题语境提高相关性»] { required := [.«已收集交互资料»] },
    express .provider .possibility .user [.«利用所收数据及对应模型回复训练优化模型»]
      { required := [.«已收集交互资料», .«安全加密», .«严格去标识化», .«无法重新识别特定个人»] },
    express .user .permission .provider [.«依隐私政策第八条联系要求撤回»]
      { required := [.«不愿数据用于训练优化»] }]
    (needs := ["本隐私政策第八条所指待核", "基本功能隐私政策@AKD"])

-- 列举 · 以下只公开部分算法
def paragraph_539 : Clause :=
  clause 539 "2" "042b5fa0ffd3c7c1" [] (reason := "以下只公开部分算法")

-- 名称 · 夸克健康助手生成算法
def paragraph_558 : Clause :=
  clause 558 "2@558" "8250892aa8db2d24" [] (sources := [539]) (reason := "夸克健康助手生成算法")

-- 原理 · 以医疗健康数据预训练并识别意图生成过滤结合知识增强检索
def paragraph_574 : Clause :=
  clause 574 "2@574" "9cfe192282c08f1e" [] (sources := [558]) (reason := "以医疗健康数据预训练并识别意图生成过滤结合知识增强检索")

-- 筛选 · 搜索医疗健康词或助手名称时，平台对应的效果为进入健康助手频道
def paragraph_748 : Clause :=
  clause 748 "2@748" "9585ade748531b32" [
    express .provider .effect .user [.«进入健康助手频道»] { required := [.«搜索医疗健康词或助手名称»] },
    express .provider .effect .user [.«返回兜底安全结果»]
      { required := [.«提交健康问题»],
        excluded := [.«通过输入安全筛选»] },
    express .provider .effect .user [.«返回模型问答结果»]
      { required := [.«提交健康问题», .«通过输入安全筛选»] }] (sources := [558])

-- 目的 · 仅见项目名无内容，不补目的
def paragraph_919 : Clause :=
  clause 919 "2@919" "d823aec325046d57" [] (sources := [558]) (reason := "仅见项目名无内容，不补目的")

-- 场景 · 夸克应用搜索及健康助手频道
def paragraph_927 : Clause :=
  clause 927 "2@927" "e6f9efa547aa5df4" [] (sources := [558]) (reason := "夸克应用搜索及健康助手频道")

-- 名称 · CueMe助手生成算法
def paragraph_952 : Clause :=
  clause 952 "2@952" "32b8504f42b98ea6" [] (sources := [539]) (reason := "CueMe助手生成算法")

-- 原理 · 预训练模型用于百科问答与工作提效并进行多层过滤
def paragraph_969 : Clause :=
  clause 969 "2@969" "9955a4ba7fdc5b65" [] (sources := [952]) (reason := "预训练模型用于百科问答与工作提效并进行多层过滤")

-- 运行 · 进入CueMe时，用户可对话输入问题及工作需求
def paragraph_1138 : Clause :=
  clause 1138 "2@1138" "54a6de0c5838e2a5" [
    express .user .permission .provider [.«对话输入问题及工作需求»] { required := [.«进入CueMe»] },
    express .provider .effect .user [.«返回兜底安全结果»]
      { required := [.«提交CueMe问题»],
        excluded := [.«通过输入安全筛选»] },
    express .provider .effect .user [.«正常输出模型问答»]
      { required := [.«提交CueMe问题», .«通过输入安全筛选», .«结果符合安全标准»] }] (sources := [952])

-- 目的 · 融合图像识别检索增强与生成以提高信息详实度准确性
def paragraph_1319 : Clause :=
  clause 1319 "2@1319" "63b9ce558bb3d397" [] (sources := [952]) (reason := "融合图像识别检索增强与生成以提高信息详实度准确性")

-- 场景 · 应用底部导航入口
def paragraph_1393 : Clause :=
  clause 1393 "2@1393" "fe641aadef3d5a53" [] (sources := [952]) (reason := "应用底部导航入口")

-- 模型 · 以下为部分模型
def paragraph_1418 : Clause :=
  clause 1418 "@1418" "73f38d2757330000" [] (reason := "以下为部分模型")

-- 名称 · 夸克曼大模型
def paragraph_1438 : Clause :=
  clause 1438 "1" "6bc0dd4645548130" [] (sources := [1418]) (reason := "夸克曼大模型")

-- 编号 · 所列模型备案编号为Guangdong-quarkman-20231116
def paragraph_1452 : Clause :=
  clause 1452 "2@1452" "49d8375871eef04e" [] (sources := [1438]) (reason := "所列模型备案编号为Guangdong-quarkman-20231116")

-- 应用 · 主要为端内对话查询与智能创作
def paragraph_1489 : Clause :=
  clause 1489 "3" "925e9371f960fd47" [] (sources := [1438]) (reason := "主要为端内对话查询与智能创作")

-- 反馈 · 认为回复可改进纠正时，用户可通过踩功能反馈
def paragraph_1544 : Clause :=
  clause 1544 "@1544" "3cbd4cba5a5b813c" [
    express .user .permission .provider [.«通过踩功能反馈»] { required := [.«认为回复可改进纠正»] }]

-- 联系 · 个人信息权利主张要求疑问或撤销个人信息供模型优化时，用户可经公示隐私邮箱联系
def paragraph_1599 : Clause :=
  clause 1599 "@1599" "4a236d543237e179" [
    express .user .permission .provider [.«经公示隐私邮箱联系»]
      { alternatives := [.«个人信息权利主张要求疑问», .«撤销个人信息供模型优化»] },
    express .user .duty .provider [.«注明与夸克有关并说明具体事实»] { required := [.«经隐私邮箱联系»] },
    express .provider .duty .user [.«及时响应并十五天内回复»] { required := [.«收到个人信息权利请求»] },
    express .provider .effect .user [.«不回复»] { required := [.«与政策或个人信息权利无关»] }]

-- 归属 · 法律允许且存在知识产权时，用户对应的效果为输入及生成内容知识产权归用户或依法享权人
def paragraph_1790 : Clause :=
  clause 1790 "@1790" "a01cfb755119106f" [
    express .user .effect .provider [.«输入及生成内容知识产权归用户或依法享权人»] { required := [.«法律允许», .«存在知识产权»] },
    express .provider .effect .user [.«不主张输出所有权»] { excluded := [.«法律等另有规定»] }]

-- 保留 · 含平台或他人权益时，双方对应的效果为输入输出所含既有权益归属不变
def paragraph_1951 : Clause :=
  clause 1951 "@1951" "ca9c4f5df83080a0" [
    express .parties .effect .provider [.«输入输出所含既有权益归属不变»] { required := [.«含平台或他人权益»] }]

-- 认知 · 继续使用时，用户应充分知悉同意所列局限和免责
def paragraph_2057 : Clause :=
  clause 2057 "@2057" "18b471f254c3e263" [
    express .user .duty .provider [.«充分知悉同意所列局限和免责»] { required := [.«继续使用»] }]

-- 参考 · 平台声明免于承担模型输出真实准确可靠保证
def paragraph_2139 : Clause :=
  clause 2139 "6.1" "30d234fae2d54e51" [
    express .provider .disclaimer .user [.«模型输出真实准确可靠保证»],
    express .provider .effect .user [.«输出仅为有限数据参考非医疗建议或互联网新闻»],
    express .user .duty .provider [.«评估准确性并在行动前认真考虑咨询专业人士»],
    express .user .advice .provider [.«及时就医遵医嘱»] { required := [.«身体不适»] }] (sources := [2057])

-- 过滤 · 平台尽力采取合理措施过滤不当有害内容
def paragraph_2410 : Clause :=
  clause 2410 "6.2" "8e4a7779dd1686ff" [
    express .provider .effort .user [.«采取合理措施过滤不当有害内容»],
    express .user .advice .provider [.«及时反馈»] { required := [.«遇模型失误»] },
    express .provider .duty .user [.«及时处理虚假危险偏见信息»] { required := [.«收到相关反馈»] }] (sources := [2057])

-- 例外 · 用户承担的责任为使用服务的行为责任
def paragraph_2540 : Clause :=
  clause 2540 "6.3" "cc393a74fe1a188d" [
    express .user .liability .provider [.«使用服务的行为责任»],
    express .user .effect .provider [.«所列行为禁令有例外»]
      { alternatives := [.«法律允许», .«夸克事先书面许可»] }] (sources := [2057])

-- 竞争 · 使用夸克智能，排除法律允许或夸克事先书面许可时，用户不得开发服务与公司或关联方可能竞争的应用产品服务模型
def paragraph_2593 : Clause :=
  clause 2593 "1)" "791620edaec7cdd1" [
    express .user .ban .provider [.«开发服务与公司或关联方可能竞争的应用产品服务模型»]
      { required := [.«使用夸克智能»],
        excluded := [.«法律允许», .«夸克事先书面许可»] }] (sources := [2540])

-- 身份 · 使用夸克智能，排除已授权或法律允许或夸克事先书面许可时，用户不得冒充他人或获取服务访问权
def paragraph_2632 : Clause :=
  clause 2632 "2)" "5b5d84c24d792c02" [
    express .user .ban .provider [.«冒充他人或获取服务访问权»]
      { required := [.«使用夸克智能»],
        excluded := [.«已授权», .«法律允许», .«夸克事先书面许可»] }] (sources := [2540])

-- 误导 · 使用夸克智能，排除法律允许或夸克事先书面许可时，用户不得欺诈误导含冒充人工生成剽窃及其他违法违规活动
def paragraph_2655 : Clause :=
  clause 2655 "3)" "f2e71978eb96e12e" [
    express .user .ban .provider [.«欺诈误导含冒充人工生成剽窃及其他违法违规活动»]
      { required := [.«使用夸克智能»],
        excluded := [.«法律允许», .«夸克事先书面许可»] }] (sources := [2540])

-- 隐私 · 使用夸克智能，排除法律允许或夸克事先书面许可时，用户不得可能侵害第三方隐私的使用含非法收集披露记录
def paragraph_2738 : Clause :=
  clause 2738 "4)" "841c8ff313e9822c" [
    express .user .ban .provider [.«可能侵害第三方隐私的使用含非法收集披露记录»]
      { required := [.«使用夸克智能»],
        excluded := [.«法律允许», .«夸克事先书面许可»] }] (sources := [2540])

-- 标识 · 排除法律允许或夸克事先书面许可时，用户不得以新技术应用制作发布传播虚假信息
def paragraph_2850 : Clause :=
  clause 2850 "5)" "1ebc0bec53d2dc28" [
    express .user .ban .provider [.«以新技术应用制作发布传播虚假信息»] { excluded := [.«法律允许», .«夸克事先书面许可»] },
    express .user .duty .provider [.«显著标识或提示»]
      { required := [.«新技术生成信息»] } (ways := [.publish, .distribute]),
    express .user .ban .provider [.«删除或误导性修改服务所加标识»]
      { excluded := [.«法律允许», .«夸克事先书面许可»] }] (sources := [2540])

-- 输入 · 用户承担的责任为输入内容责任
def paragraph_2974 : Clause :=
  clause 2974 "6)" "ea1d79d386ed1a8b" [
    express .user .liability .provider [.«输入内容责任»],
    express .user .duty .provider [.«确保输入获合法授权且不侵权»],
    express .user .ban .provider [.«输入涉嫌违法不良内容»]
      { excluded := [.«法律允许», .«夸克事先书面许可»] }] (sources := [2540])

-- 训练 · 排除法律允许或夸克事先书面许可时，用户不得用夸克AI生成内容训练优化模型
def paragraph_3049 : Clause :=
  clause 3049 "7)" "ad649efe34c79e2b" [
    express .user .ban .provider [.«用夸克AI生成内容训练优化模型»]
      { excluded := [.«法律允许», .«夸克事先书面许可»] }] (sources := [2540])

-- 限责 · 平台对应的效果为按现状提供服务
def paragraph_3082 : Clause :=
  clause 3082 "6.4" "876f456411191cf2" [
    express .provider .effect .user [.«按现状提供服务»],
    express .provider .effort .user [.«尽最大努力确保连贯安全»],
    express .provider .disclaimer .user [.«无瑕疵保证及预见防范全部风险», .«包括利润商誉数据在内的各种损害责任»],
    express .group .disclaimer .user [.«关联方或许可方对各种损害责任»],
    express .provider .effect .user [.«全部责任不超过使用期间实付费用如有»]
      { excluded := [.«法规明确另定»] } (reading := .zeroCap),
    express .provider .effect .user [.«全部责任不超过使用期间实付费用如有»]
      { required := [.«实付为正»],
        excluded := [.«法规明确另定»] } (reading := .payingOnly)]

-- 救济 · 大模型使用中发现侵权时，用户可投诉或举报
def paragraph_3365 : Clause :=
  clause 3365 "@3365" "cc9088edd2916315" [
    express .user .permission .provider [.«投诉或举报»] { required := [.«大模型使用中发现侵权»] },
    express .provider .duty .user [.«及时处置反馈»] { required := [.«收到模型侵权投诉举报»] }]

-- 端内 · 大模型使用中发现侵权时，用户可经我的设置客服咨询反馈
def paragraph_3415 : Clause :=
  clause 3415 "1)@3415" "612a1039618d1753" [
    express .user .permission .provider [.«经我的设置客服咨询反馈»]
      { required := [.«大模型使用中发现侵权»] }] (sources := [3365])

-- 电话 · 大模型使用中发现侵权时，用户可经客服热线反馈
def paragraph_3458 : Clause :=
  clause 3458 "2)@3458" "baaa58ad3fb778b3" [
    express .user .permission .provider [.«经客服热线反馈»]
      { required := [.«大模型使用中发现侵权»] }] (sources := [3365])

-- 邮寄 · 大模型使用中发现侵权时，用户可寄送合规纸质通知及证明至指定北京夸克法务部
def paragraph_3495 : Clause :=
  clause 3495 "3)@3495" "06be3cb4202175f9" [
    express .user .permission .provider [.«寄送合规纸质通知及证明至指定北京夸克法务部»]
      { required := [.«大模型使用中发现侵权»] }] (sources := [3365])

def agreement : Agreement where
  version := "alibaba-quark-algorithm-cn-cad583d0ab2b5e83"
  operator := "夸克智能服务提供者（本说明未另列公司全称）"
  clauses := [
    paragraph_51, paragraph_72, paragraph_188, paragraph_254,
    paragraph_539, paragraph_558, paragraph_574, paragraph_748,
    paragraph_919, paragraph_927, paragraph_952, paragraph_969,
    paragraph_1138, paragraph_1319, paragraph_1393, paragraph_1418,
    paragraph_1438, paragraph_1452, paragraph_1489, paragraph_1544,
    paragraph_1599, paragraph_1790, paragraph_1951, paragraph_2057,
    paragraph_2139, paragraph_2410, paragraph_2540, paragraph_2593,
    paragraph_2632, paragraph_2655, paragraph_2738, paragraph_2850,
    paragraph_2974, paragraph_3049, paragraph_3082, paragraph_3365,
    paragraph_3415, paragraph_3458, paragraph_3495]

end Lean4Terms.Corporations.Alibaba.Quark.CN.Algorithm.Observed20261220Hcad583d0
