import Lean4Terms.Domains.Terms.Agreement

namespace Lean4Terms.Corporations.Alibaba.Qwen.CN.Agent.Observed20261220Ha66c3430

open Lean4Terms.Agreements

-- 版本 · 数字为版本标记，未推为发布日期
def paragraph_49 : Clause :=
  clause 49 "@49" "25e7a61aa35c3346" [] (reason := "数字为版本标记，未推为发布日期")

-- 定位 · 个人助手的服务目标
def paragraph_60 : Clause :=
  clause 60 "@60" "a40281f365cfe51f" [] (reason := "个人助手的服务目标")

-- 阅读 · 用户被建议使用前阅读说明
def paragraph_83 : Clause :=
  clause 83 "@83" "d2189b04fa600bbe" [
    express .user .advice .provider [.«使用前阅读说明»]]

-- 预期 · 以下界定智能体
def paragraph_188 : Clause :=
  clause 188 "@188" "de57d498ad2a698b" [] (reason := "以下界定智能体")

-- 概念 · 通过多步骤规划实现用户目标的大模型系统
def paragraph_218 : Clause :=
  clause 218 "@218" "0887af9dcd4499b2" [] (reason := "通过多步骤规划实现用户目标的大模型系统")

-- 分解 · 平台对应的效果为自主分解任务排序
def paragraph_287 : Clause :=
  clause 287 "1" "7da9c7c94c1e832e" [
    express .provider .effect .user [.«自主分解任务排序»]]

-- 调用 · 平台对应的效果为调接口浏览器技能等外部工具
def paragraph_327 : Clause :=
  clause 327 "2" "7f17ad45e51f6b0f" [
    express .provider .effect .user [.«调接口浏览器技能等外部工具»]]

-- 自主 · 平台对应的效果为预设授权内自主执行
def paragraph_403 : Clause :=
  clause 403 "3" "f555ddc93cf859be" [
    express .provider .effect .user [.«预设授权内自主执行»],
    express .provider .possibility .user [.«逐次确认至多步自主等不同程度»]]

-- 交互 · 平台可能改外部状态含提交订单支付与文件读写
def paragraph_464 : Clause :=
  clause 464 "4" "ebdbe3abbb8cf431" [
    express .provider .possibility .user [.«改外部状态含提交订单支付与文件读写»]]

-- 反馈 · 平台对应的效果为评估结果调整计划
def paragraph_514 : Clause :=
  clause 514 "5" "375ade5ae0654ff5" [
    express .provider .effect .user [.«评估结果调整计划»],
    express .provider .possibility .user [.«重试改法或上报异常»]]

-- 总结 · 有限交互中自主规划协调
def paragraph_565 : Clause :=
  clause 565 "5@565" "f86da7e6775706ec" [] (reason := "有限交互中自主规划协调")

-- 千问 · 启用并下达目标时，平台对应的效果为自主多步规划并按需调用工具或第三方
def paragraph_623 : Clause :=
  clause 623 "5@623" "34ae39e7ec3bc074" [
    express .provider .effect .user [.«自主多步规划并按需调用工具或第三方»] { required := [.«启用并下达目标»] },
    express .user .advice .provider [.«适度参与»]]

-- 告知 · 使用者应知以下事项
def paragraph_881 : Clause :=
  clause 881 "@881" "4b2fb35b9257a39b" [] (reason := "使用者应知以下事项")

-- 对象 · 交互对方是AI系统
def paragraph_904 : Clause :=
  clause 904 "1@904" "27f299d11b464371" [] (sources := [881]) (reason := "交互对方是AI系统")

-- 生成 · 多轮或单次输出随输入背景参数等因素变化
def paragraph_925 : Clause :=
  clause 925 "2@925" "78d480befd835226" [] (sources := [881]) (reason := "多轮或单次输出随输入背景参数等因素变化")

-- 能力 · 平台对应的效果为推理自动生成反馈
def paragraph_1039 : Clause :=
  clause 1039 "3@1039" "f1003eee02262930" [
    express .provider .effect .user [.«推理自动生成反馈»],
    express .provider .possibility .user [.«信息不准或不当», .«不执行或结果不符预期»]] (sources := [881])

-- 局限 · 平台对应的效果为信息仅供参考
def paragraph_1475 : Clause :=
  clause 1475 "4@1475" "a243613a5509e06b" [
    express .provider .effect .user [.«信息仅供参考»],
    express .provider .possibility .user [.«输出不准不全失实»],
    express .user .duty .provider [.«官方或权威渠道人工核实»] { required := [.«重要决策»] }] (sources := [881])

-- 替代 · 平台可能同指令异时路径或结果不同
def paragraph_1669 : Clause :=
  clause 1669 "5@1669" "8a084232c7fb6322" [
    express .provider .possibility .user [.«同指令异时路径或结果不同»],
    express .provider .possibility .user [.«尝试未明示授权的替代路径»] { required := [.«遇到障碍»] },
    express .user .advice .provider [.«明示禁止或收紧授权»]
      { required := [.«不希望尝试替代路径»] }] (sources := [881])

-- 外部 · 第三方接口不可用限速变价库存变动或错误时，平台可能预订下单等失败或与展示有差异
def paragraph_1801 : Clause :=
  clause 1801 "6" "508b9234dfe544d3" [
    express .provider .possibility .user [.«预订下单等失败或与展示有差异»]
      { required := [.«第三方接口不可用限速变价库存变动或错误»] }] (sources := [881])

-- 定位 · 平台对应的效果为辅助决策与执行、响应即时或定时指令自主调工具及第三方
def paragraph_1906 : Clause :=
  clause 1906 "1@1906" "7796a1a005085a40" [
    express .provider .effect .user [.«辅助决策与执行», .«响应即时或定时指令自主调工具及第三方»],
    express .provider .possibility .user [.«推送主动建议»] { required := [.«启用相应功能»] }]

-- 指令 · 通过对话设置接受推荐等给定目标后所需的授权分列
def paragraph_2384 : Clause :=
  clause 2384 "2@2384" "98c6fe929d3afea6" [] (reason := "通过对话设置接受推荐等给定目标后所需的授权分列")

-- 识别 · 下达具体目标时，用户应明确授权识别分析指令上下文
def paragraph_2533 : Clause :=
  clause 2533 "2.a" "e6f6d5bf3ea4a8ee" [
    express .user .duty .provider [.«明确授权识别分析指令上下文»]
      { required := [.«下达具体目标»] }] (sources := [2384])

-- 数据 · 下达具体目标时，用户应明确授权范围内访问数据并规划执行
def paragraph_2574 : Clause :=
  clause 2574 "2.b" "0ff64d7838151e20" [
    express .user .duty .provider [.«明确授权范围内访问数据并规划执行»]
      { required := [.«下达具体目标»] }] (sources := [2384])

-- 工具 · 下达具体目标时，用户应明确授权代理调用工具及第三方并展示或加工返回数据
def paragraph_2646 : Clause :=
  clause 2646 "2.c" "64a8fe57dd89f3e5" [
    express .user .duty .provider [.«明确授权代理调用工具及第三方并展示或加工返回数据»]
      { required := [.«下达具体目标»] }] (sources := [2384])

-- 预单 · 下达具体目标且特定订单场景时，用户应明确授权填单生成预单及调用支付宝组件协助付款
def paragraph_2741 : Clause :=
  clause 2741 "2.d" "531ff148b0d7a3f9" [
    express .user .duty .provider [.«明确授权填单生成预单及调用支付宝组件协助付款»]
      { required := [.«下达具体目标», .«特定订单场景»] }] (sources := [2384])

-- 定时 · 下达具体目标且已设定任务时，用户应明确授权按预设条件自动周期执行
def paragraph_2797 : Clause :=
  clause 2797 "2.e" "67c92c03f0888663" [
    express .user .duty .provider [.«明确授权按预设条件自动周期执行»]
      { required := [.«下达具体目标», .«已设定任务»] }] (sources := [2384])

-- 推荐 · 下达具体目标且已启用推荐，排除已关闭推荐时，用户应明确授权推送服务内容操作建议
def paragraph_2826 : Clause :=
  clause 2826 "2.f" "6d795b15bbc14d62" [
    express .user .duty .provider [.«明确授权推送服务内容操作建议»]
      { required := [.«下达具体目标», .«已启用推荐»],
        excluded := [.«已关闭推荐»] }] (sources := [2384])

-- 延伸 · 智能体基于指令实施上述处理时，用户对应的效果为视为本人意志行为延伸
def paragraph_2862 : Clause :=
  clause 2862 "2@2862" "d4195592f7949f5e" [
    express .user .effect .provider [.«视为本人意志行为延伸»] { required := [.«智能体基于指令实施上述处理»] },
    express .user .liability .provider [.«由此登录浏览文件订单支付外发等法律后果»]
      { required := [.«智能体基于指令实施上述处理»] }] (sources := [2384])

-- 核实 · 平台对应的效果为信息仅供参考、不承诺保证最终交易结果或外部事实
def paragraph_2959 : Clause :=
  clause 2959 "3@2959" "412b502b49d31c14" [
    express .provider .effect .user [.«信息仅供参考», .«不承诺保证最终交易结果或外部事实»],
    express .provider .possibility .user [.«展示与实际有差异»],
    express .user .duty .provider [.«再核页面或源头最新信息»]
      { alternatives := [.«最终确认交易前», .«支付前», .«对外行动前»] }]

-- 共享 · 需调用合作方且用户明确授权共享时，平台对应的效果为按页面提示为绑定互通及功能授权共享必要信息
def paragraph_3234 : Clause :=
  clause 3234 "4@3234" "4ad2680ade3f0f8d" [
    express .provider .effect .user [.«按页面提示为绑定互通及功能授权共享必要信息»]
      { required := [.«需调用合作方», .«用户明确授权共享»] },
    express .provider .ban .user [.«擅自共享敏感个人数据»] { excluded := [.«用户许可»] }] (needs := ["产品页面提示"])

-- 本人 · 用户对应的效果为账户及服务限本人使用
def paragraph_3459 : Clause :=
  clause 3459 "4@3459" "bc55ddba259edcab" [
    express .user .effect .provider [.«账户及服务限本人使用»],
    express .user .duty .provider [.«保证绑定及支付账号本人合法持有»],
    express .user .ban .provider [.«泄露或出借账号设备或敏感凭据»]]

-- 权益 · 授权绑定第三方账号且使用对应平台服务时，用户可继续享有第三方账号原有相应权益
def paragraph_3623 : Clause :=
  clause 3623 "4@3623" "861683db8356bae2" [
    express .user .permission .provider [.«继续享有第三方账号原有相应权益»]
      { required := [.«授权绑定第三方账号», .«使用对应平台服务»] },
    express .external .effect .provider [.«权益范围使用调整按第三方规则»]] (needs := ["第三方平台规则"])

-- 确认 · 高影响一般路径与免密范围分开，免密是否一并免审、概括授权是否足以追认分读
def paragraph_3723 : Clause :=
  clause 3723 "5@3723" "c6f99ad41a1ced36" [
    express .provider .duty .user [.«仅执行到待确认»]
      { required := [.«高影响动作»],
        excluded := [.«属已开通免密授权范围内支付»] },
    express .user .duty .provider [.«亲审详情»]
      { required := [.«高影响动作»],
        excluded := [.«属已开通免密授权范围内支付»] } (reading := .allStepsOfPayment),
    express .user .duty .provider [.«亲审详情»]
      { required := [.«高影响动作»] } (reading := .paymentStepOnly),
    express .user .duty .provider [.«点击确认或支付»]
      { required := [.«高影响动作»],
        excluded := [.«属已开通免密授权范围内支付»] },
    express .provider .duty .user [.«经支付宝组件传指令直接支付»] { required := [.«属已开通免密授权范围内支付»] },
    express .user .effect .provider [.«视为完全认可追认结果»]
      { alternatives := [.«用户确认», .«用户授权», .«用户支付», .«免密扣款»] } (reading := .scopeAuthorization),
    express .user .effect .provider [.«视为完全认可追认结果»]
      { alternatives := [.«用户确认», .«针对执行结果授权», .«用户支付», .«免密扣款»] } (reading := .resultAuthorization)]

-- 中断 · 用户可随时界面或语音中断当前动作
def paragraph_4015 : Clause :=
  clause 4015 "6@4015" "304e3deb9eaee897" [
    express .user .permission .provider [.«随时界面或语音中断当前动作»],
    express .provider .effort .user [.«合理努力数秒内生效»] { required := [.«请求中断»] },
    express .provider .possibility .user [.«第三方仍最终完成»]
      { required := [.«请求中断», .«请求已发出», .«第三方已接收», .«第三方继续处理»] }]

-- 消费 · 平台对应的效果为只作为技术助手而非交易平台或商品服务提供者
def paragraph_4146 : Clause :=
  clause 4146 "7" "0463e4d7ac89754b" [
    express .provider .effect .user [.«只作为技术助手而非交易平台或商品服务提供者»],
    express .user .advice .provider [.«直接与商家或合作平台协商»] { required := [.«第三方消费纠纷»] },
    express .provider .disclaimer .user [.«第三方履约担保»],
    express .provider .duty .user [.«能力范围内必要协助»] { required := [.«第三方消费纠纷»] },
    express .provider .possibility .user [.«调取执行日志等协助说明»] { required := [.«第三方消费纠纷»] }]

-- 设置 · 用户可设置定时或周期任务、随时查看修改关闭定时任务
def paragraph_4351 : Clause :=
  clause 4351 "1@4351" "6ac410b29a63f9d3" [
    express .user .permission .provider [.«设置定时或周期任务», .«随时查看修改关闭定时任务»],
    express .provider .effect .user [.«自动执行»]
      { required := [.«已设定任务»],
        alternatives := [.«指定时间到», .«触发条件满足»] }]

-- 准时 · 平台声明免于承担毫秒或秒级绝对准时保证
def paragraph_4464 : Clause :=
  clause 4464 "2@4464" "f0ee270cdd853782" [
    express .provider .disclaimer .user [.«毫秒或秒级绝对准时保证»],
    express .user .advice .provider [.«配合独立提醒不单独依赖»] { required := [.«高时效事项»] }]

-- 重复 · 定时任务涉及不可逆动作，排除已对该任务明确豁免确认时，平台可能每次执行前弹出确认
def paragraph_4615 : Clause :=
  clause 4615 "3@4615" "21588dd36840225f" [
    express .provider .possibility .user [.«每次执行前弹出确认»]
      { required := [.«定时任务涉及不可逆动作»],
        excluded := [.«已对该任务明确豁免确认»] }]

-- 专业 · 平台可能提供问答资讯报告提醒
def paragraph_4726 : Clause :=
  clause 4726 "@4726" "49158b7cb11e0202" [
    express .provider .possibility .user [.«提供问答资讯报告提醒»],
    express .provider .effect .user [.«仅供参考并不替代专业人士判断诊断处方决策»]]

-- 医疗 · 健康相关输出时，平台对应的效果为不构成医疗建议或处方
def paragraph_4815 : Clause :=
  clause 4815 "1@4815" "22e43a2d265596ba" [
    express .provider .effect .user [.«不构成医疗建议或处方»] { required := [.«健康相关输出»] },
    express .user .advice .provider [.«遵循医师药师兽医指导»] { required := [.«有不适或疑问»] }] (sources := [4726])

-- 金融 · 金融相关输出时，平台对应的效果为不构成投资建议或投顾意见
def paragraph_4884 : Clause :=
  clause 4884 "2@4884" "fe30d200e9f2354a" [
    express .provider .effect .user [.«不构成投资建议或投顾意见»] { required := [.«金融相关输出»] },
    express .user .advice .provider [.«结合公告监管披露咨询持牌投顾»]
      { required := [.«投资决策»] }] (sources := [4726])

-- 法税 · 法税相关输出时，平台对应的效果为不构成法律税务意见
def paragraph_4964 : Clause :=
  clause 4964 "3@4964" "f76f37e804d5b0d9" [
    express .provider .effect .user [.«不构成法律税务意见»] { required := [.«法税相关输出»] },
    express .user .advice .provider [.«咨询执业律师或注册税务师»]
      { required := [.«具体法税事项»] }] (sources := [4726])

-- 依据 · 用户不得作为专业决策唯一依据
def paragraph_5017 : Clause :=
  clause 5017 "3@5017" "5978b5a2d4e5b227" [
    express .user .ban .provider [.«作为专业决策唯一依据»]]

-- 反馈 · 用户可就行为等反馈投诉
def paragraph_5066 : Clause :=
  clause 5066 "@5066" "fb0ca196a639b9d4" [
    express .user .permission .provider [.«就行为等反馈投诉»]]

-- 手机 · 用户可头像客服中心在线服务反馈
def paragraph_5140 : Clause :=
  clause 5140 "@5140" "767e07137bcb79d9" [
    express .user .permission .provider [.«头像客服中心在线服务反馈»]] (sources := [5066])

-- 邮箱 · 用户可经服务邮箱反馈
def paragraph_5172 : Clause :=
  clause 5172 "@5172" "9a59f95e916d7c4d" [
    express .user .permission .provider [.«经服务邮箱反馈»]] (sources := [5066])

-- 署名 · 千问团队
def paragraph_5204 : Clause :=
  clause 5204 "@5204" "448a5f0b7905b01f" [] (reason := "千问团队")

def agreement : Agreement where
  version := "alibaba-qwen-agent-cn-a66c34304a01e774"
  operator := "上海智信普惠科技有限公司（由千问主协议指向）"
  clauses := [
    paragraph_49, paragraph_60, paragraph_83, paragraph_188,
    paragraph_218, paragraph_287, paragraph_327, paragraph_403,
    paragraph_464, paragraph_514, paragraph_565, paragraph_623,
    paragraph_881, paragraph_904, paragraph_925, paragraph_1039,
    paragraph_1475, paragraph_1669, paragraph_1801, paragraph_1906,
    paragraph_2384, paragraph_2533, paragraph_2574, paragraph_2646,
    paragraph_2741, paragraph_2797, paragraph_2826, paragraph_2862,
    paragraph_2959, paragraph_3234, paragraph_3459, paragraph_3623,
    paragraph_3723, paragraph_4015, paragraph_4146, paragraph_4351,
    paragraph_4464, paragraph_4615, paragraph_4726, paragraph_4815,
    paragraph_4884, paragraph_4964, paragraph_5017, paragraph_5066,
    paragraph_5140, paragraph_5172, paragraph_5204]

end Lean4Terms.Corporations.Alibaba.Qwen.CN.Agent.Observed20261220Ha66c3430
