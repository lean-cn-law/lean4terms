import Lean4Terms.Domains.Terms.Agreement

namespace Lean4Terms.Corporations.Alibaba.Accio.CN.Privacy.Effective20261224H806f34d3

open Lean4Terms.Agreements

-- 注意 · 下列地域条件先于正文说明
def paragraph_81 : Clause :=
  clause 81 "@81" "955b70a45d55df9c" [] (reason := "下列地域条件先于正文说明")

-- 范围 · 注册地中国大陆时，双方对应的效果为适用境内注册产品服务含网站应用桌面等
def paragraph_86 : Clause :=
  clause 86 "@86" "371575207fb5d9a6" [
    express .parties .effect .provider [.«适用境内注册产品服务含网站应用桌面等»] { required := [.«注册地中国大陆»] },
    express .parties .effect .provider [.«本政策不适用»]
      { required := [.«注册地大陆以外»] }]
    (needs := ["海外隐私政策@ADXP"])

-- 说明 · 平台应依法参照行业实践提供安全保障
def paragraph_340 : Clause :=
  clause 340 "@340" "ba3f07aceec9ffb0" [
    express .provider .duty .user [.«依法参照行业实践提供安全保障»],
    express .user .advice .provider [.«与使用条款合读»]] (needs := ["境内使用条款@ADXZ"])

-- 说明 · 用户被建议使用前细读理解尤其加粗标注并同意
def paragraph_585 : Clause :=
  clause 585 "@585" "a9eae29d980be725" [
    express .user .advice .provider [.«使用前细读理解尤其加粗标注并同意»],
    express .provider .effort .user [.«尽量简明解释»],
    express .user .permission .provider [.«经政策所列方式联系»]]

-- 同意 · 同意隐私政策时，用户对应的效果为知悉必要信息并授权收用
def paragraph_728 : Clause :=
  clause 728 "@728" "2ec04be9a93fed12" [
    express .user .effect .provider [.«知悉必要信息并授权收用»] { required := [.«同意隐私政策»] },
    express .parties .effect .provider [.«非单独同意扩展功能和非必要处理»] { required := [.«同意隐私政策»] },
    express .provider .duty .user [.«依实际使用单独征求同意»]
      { alternatives := [.«开启额外功能», .«处理非必要信息», .«处理敏感信息»] }]

-- 目录 · 以下列出政策内容
def paragraph_932 : Clause :=
  clause 932 "@932" "83307b34cd41e2fc" [] (reason := "以下列出政策内容")

-- 范围 · 注册地中国大陆时，双方对应的效果为覆盖网站应用桌面及未来形态产品服务
def paragraph_1058 : Clause :=
  clause 1058 "@1058" "17bb50d8552e9752" [
    express .parties .effect .provider [.«覆盖网站应用桌面及未来形态产品服务»] { required := [.«注册地中国大陆»] },
    express .parties .effect .provider [.«单独服务另适用相应政策»] { required := [.«另有独立政策»] }]

-- 排除 · 注册地大陆以外时，双方对应的效果为本政策不适用
def paragraph_1287 : Clause :=
  clause 1287 "@1287" "5b9df52772a546e5" [
    express .parties .effect .provider [.«本政策不适用»]
      { required := [.«注册地大陆以外»] }]
    (needs := ["海外隐私政策@ADXP"])

-- 他方 · 双方对应的效果为第三方服务或向其提供信息另适用其规则
def paragraph_1363 : Clause :=
  clause 1363 "@1363" "643a55d47ae98e88" [
    express .parties .effect .provider [.«第三方服务或向其提供信息另适用其规则»]]

-- 分类 · 收用信息区分基本与扩展两类
def paragraph_1461 : Clause :=
  clause 1461 "@1461" "5c11800c9636e54c" [] (reason := "收用信息区分基本与扩展两类")

-- 必要 · 使用基本功能时，用户应授权收用必要信息
def paragraph_1505 : Clause :=
  clause 1505 "1" "d4f0d4483873e7c2" [
    express .user .duty .provider [.«授权收用必要信息»] { required := [.«使用基本功能»] },
    express .user .effect .provider [.«无法正常使用产品»] { required := [.«拒绝提供必要信息»] }] (sources := [1461])

-- 可选 · 用户可单独选择是否同意扩展收用
def paragraph_1579 : Clause :=
  clause 1579 "2" "c768781f1d04af29" [
    express .user .permission .provider [.«单独选择是否同意扩展收用»],
    express .user .effect .provider [.«无法正常使用或实现扩展但基本功能不受影响»]
      { required := [.«拒绝扩展信息»] }] (sources := [1461])

-- 差异 · 双方对应的效果为基本扩展及信息类型范围以具体功能为准
def paragraph_1692 : Clause :=
  clause 1692 "2@1692" "e8f1f25f504e98c9" [
    express .parties .effect .provider [.«基本扩展及信息类型范围以具体功能为准»]]

-- 场景 · 以下分别列示基本业务功能所需信息
def paragraph_1816 : Clause :=
  clause 1816 "2@1816" "95c344cd3452f3d8" [] (reason := "以下分别列示基本业务功能所需信息")

-- 注册 · 用户应使用前以手机或邮箱及验证码注册登录
def paragraph_1852 : Clause :=
  clause 1852 "@1852" "c61bf2ebc0e9706b" [
    express .user .duty .provider [.«使用前以手机或邮箱及验证码注册登录»],
    express .provider .effect .user [.«手机邮箱还用于产品功能调查任务与服务通知»]]

-- 外部 · 第三方账号注册或登录且另行授权同意时，平台对应的效果为从第三方按设置获取用户名头像匿名账户标识等
def paragraph_1999 : Clause :=
  clause 1999 "@1999" "4c9aca3c9f74c9c1" [
    express .provider .effect .user [.«从第三方按设置获取用户名头像匿名账户标识等»]
      { required := [.«第三方账号注册或登录», .«另行授权同意»] },
    express .provider .possibility .user [.«要求补充直接注册所需资料»] { required := [.«第三方信息缺失»] }]

-- 修改 · 完成注册时，用户可经网站应用桌面个人资料填改头像本地名
def paragraph_2161 : Clause :=
  clause 2161 "@2161" "9a305498435bdd17" [
    express .user .permission .provider [.«经网站应用桌面个人资料填改头像本地名»] { required := [.«完成注册»] },
    express .parties .effect .provider [.«不提供不影响功能»] { excluded := [.«提供头像本地名»] }]

-- 智能体 · 创建配置运行智能体时，用户应提供头像名称简介角色及训练文件
def paragraph_2332 : Clause :=
  clause 2332 "@2332" "eafc72a8e530d762" [
    express .user .duty .provider [.«提供头像名称简介角色及训练文件»] { required := [.«创建配置运行智能体»] },
    express .user .permission .provider [.«发布前自定访问权限»],
    express .user .advice .provider [.«谨慎上传个人及敏感信息»],
    express .user .duty .provider [.«确保获得他人充分授权»] { required := [.«上传内容含他人个人信息»] }]

-- 执行 · 在选定授权工作区管理文件或运行本地任务时，平台对应的效果为收集选定文件及执行任务相关信息
def paragraph_2482 : Clause :=
  clause 2482 "@2482" "76794cc0f589b7f9" [
    express .provider .effect .user [.«收集选定文件及执行任务相关信息»] { required := [.«在选定授权工作区管理文件或运行本地任务»] },
    express .provider .duty .user [.«按权限策略请求确认»] { required := [.«智能体涉及敏感操作»] },
    express .provider .ban .user [.«执行敏感操作»]
      { required := [.«智能体涉及敏感操作»],
        excluded := [.«用户确认敏感操作»] }]

-- 对话 · 使用问答生成时，平台对应的效果为收集输入历史预设指令反馈以理解生成执行和保持连续性
def paragraph_2620 : Clause :=
  clause 2620 "@2620" "7133d9a412af875e" [
    express .provider .effect .user [.«收集输入历史预设指令反馈以理解生成执行和保持连续性»] { required := [.«使用问答生成»] }]

-- 生成 · 使用生成功能时，平台对应的效果为收集上传所供文本文件音视频图片等生成内容、客户端展示生成记录
def paragraph_2689 : Clause :=
  clause 2689 "@2689" "0bb444854d88fafb" [
    express .provider .effect .user [.«收集上传所供文本文件音视频图片等生成内容», .«客户端展示生成记录»]
      { required := [.«使用生成功能»] },
    express .user .advice .provider [.«谨慎上传个人及敏感信息»],
    express .user .duty .provider [.«确保获得他人充分授权»] { required := [.«上传内容含他人个人信息»] },
    express .user .permission .provider [.«手动删除生成记录»],
    express .provider .duty .user [.«同步删除对应内容»]
      { required := [.«选择删除生成记录»],
        excluded := [.«法律另有规定»] }]

-- 优化 · 已去标识化且确保不能复识特定个人时，平台可能随机少量抽取输入上下文分析评测优化
def paragraph_2894 : Clause :=
  clause 2894 "@2894" "08ad173479bafdce" [
    express .provider .possibility .user [.«随机少量抽取输入上下文分析评测优化»]
      { required := [.«已去标识化», .«确保不能复识特定个人»] },
    express .user .permission .provider [.«联系平台反对输入用于模型优化»]]

-- 语音 · 主动语音输入时，平台对应的效果为请求麦克风收语音与识别信息
def paragraph_3063 : Clause :=
  clause 3063 "@3063" "94b0bf6cf0fec34f" [
    express .provider .effect .user [.«请求麦克风收语音与识别信息»] { required := [.«主动语音输入»] }]

-- 浏览 · 使用浏览功能时，平台对应的效果为处理访问时间点击设备及服务日志供浏览缓存下载等
def paragraph_3130 : Clause :=
  clause 3130 "@3130" "87c425739ebbb8b3" [
    express .provider .effect .user [.«处理访问时间点击设备及服务日志供浏览缓存下载等»] { required := [.«使用浏览功能»] },
    express .provider .possibility .user [.«为安全适配优化处理上述信息»] { required := [.«合法正当必要»] }]

-- 连接 · 主动授权连接第三方时，平台对应的效果为收集外部账号授权范围状态指令回传数据结果用于授权内操作
def paragraph_3301 : Clause :=
  clause 3301 "@3301" "29c34aefceb1c5de" [
    express .provider .effect .user [.«收集外部账号授权范围状态指令回传数据结果用于授权内操作»] { required := [.«主动授权连接第三方»] }]

-- 团队 · 团队群聊协同时，平台对应的效果为收集团队账户会话及智能体共享信息
def paragraph_3416 : Clause :=
  clause 3416 "@3416" "29862660663627ca" [
    express .provider .effect .user [.«收集团队账户会话及智能体共享信息»] { required := [.«团队群聊协同»] }]

-- 订阅 · 订阅时，平台对应的效果为收账户订阅结算信息展示管理权益点数票据确认支付
def paragraph_3494 : Clause :=
  clause 3494 "@3494" "e73b9351771477cb" [
    express .provider .effect .user [.«收账户订阅结算信息展示管理权益点数票据确认支付»] { required := [.«订阅»] }]

-- 客服 · 联系平台或申请售中售后或争议处理时，用户应提供必要个人信息验证身份
def paragraph_3571 : Clause :=
  clause 3571 "@3571" "5cd7e0ff73012adf" [
    express .user .duty .provider [.«提供必要个人信息验证身份»] { alternatives := [.«联系平台», .«申请售中售后或争议处理»] }]

-- 记录 · 为客服处理联络记录时，平台可能保存沟通通话联系账户订阅及所供证据
def paragraph_3659 : Clause :=
  clause 3659 "@3659" "f1c849a5e3a9fdeb" [
    express .provider .possibility .user [.«保存沟通通话联系账户订阅及所供证据»] { required := [.«为客服处理联络记录»] }]

-- 诊断 · 处理反馈或排查故障或改进服务或依规则处理退款时，平台对应的效果为收集反馈及故障诊断资料
def paragraph_3775 : Clause :=
  clause 3775 "@3775" "26425cb18ac948ad" [
    express .provider .effect .user [.«收集反馈及故障诊断资料»]
      { alternatives := [.«处理反馈», .«排查故障», .«改进服务», .«依规则处理退款»] }]

-- 其他 · 提供改进服务合理需要时，平台可能使用联系账户订阅客服及问卷信息
def paragraph_3846 : Clause :=
  clause 3846 "@3846" "8907ec305056f076" [
    express .provider .possibility .user [.«使用联系账户订阅客服及问卷信息»] { required := [.«提供改进服务合理需要»] }]

-- 智服 · 平台对应的效果为使用深度学习问答语音服务且据记录改进
def paragraph_3939 : Clause :=
  clause 3939 "@3939" "465f3cb58c81361c" [
    express .provider .effect .user [.«使用深度学习问答语音服务且据记录改进»],
    express .provider .effect .user [.«用沟通记录训练智能客服»] { required := [.«已去标识化», .«无法识别用户»] },
    express .provider .duty .user [.«显著提示»] { required := [.«使用智能客服»] }]

-- 通知 · 平台可能经联系信息发送服务安全调研通知、短信电话推送商业信息
def paragraph_4102 : Clause :=
  clause 4102 "@4102" "084434a005cb2d9f" [
    express .provider .possibility .user [.«经联系信息发送服务安全调研通知», .«短信电话推送商业信息»],
    express .user .permission .provider [.«通过短信电邮或客服退订关闭»] { required := [.«不愿接收商业信息»] }]

-- 桌面 · 平台对应的效果为应用电脑弹窗通知自动消失
def paragraph_4305 : Clause :=
  clause 4305 "@4305" "6b04da6dc199ffb6" [
    express .provider .effect .user [.«应用电脑弹窗通知自动消失»],
    express .provider .possibility .user [.«推送商业及任务桌面通知»],
    express .user .permission .provider [.«从系统桌面通知设置调整»]]

-- 活动 · 参与营销活动时，平台可能收用昵称头像联系订阅浏览等级用于报名抽奖兑奖
def paragraph_4474 : Clause :=
  clause 4474 "@4474" "27bdb4d057dc48ef" [
    express .provider .possibility .user [.«收用昵称头像联系订阅浏览等级用于报名抽奖兑奖»] { required := [.«参与营销活动»] },
    express .provider .duty .user [.«另行告知范围并征得同意»] { required := [.«参与营销活动»] }]

-- 联办 · 联合举办活动且已取得同意时，平台对应的效果为共享必要信息或绑定或多端同步账号进度
def paragraph_4583 : Clause :=
  clause 4583 "@4583" "7221f003bf563f38" [
    express .provider .effect .user [.«共享必要信息或绑定或多端同步账号进度»] { required := [.«联合举办活动», .«已取得同意»] }]

-- 研发 · 平台可能使用活动账户联系订阅积分信息作研发改进统计分析加工
def paragraph_4715 : Clause :=
  clause 4715 "@4715" "73b2c1629d93adac" [
    express .provider .possibility .user [.«使用活动账户联系订阅积分信息作研发改进统计分析加工»],
    express .provider .possibility .user [.«用于其他目的»] { required := [.«同意其他用途»] }]

-- 安全 · 平台对应的效果为收设备标识及服务日志供风险识别防范
def paragraph_4809 : Clause :=
  clause 4809 "@4809" "93bf84e893a53565" [
    express .provider .effect .user [.«收设备标识及服务日志供风险识别防范»],
    express .provider .possibility .user [.«整合账户订阅设备日志及伙伴经授权或依法共享信息»],
    express .provider .duty .user [.«依法记录审计分析处置»] { required := [.«安全必要»] }]

-- 运维 · 平台可能收账户和服务使用信息供体验统计稳定和错误定位
def paragraph_5100 : Clause :=
  clause 5100 "@5100" "36417b2a2d2c5323" [
    express .provider .possibility .user [.«收账户和服务使用信息供体验统计稳定和错误定位»]]

-- 更新 · 平台可能为客户端版本适配收设备信息
def paragraph_5187 : Clause :=
  clause 5187 "@5187" "63588e1dee7b9eed" [
    express .provider .possibility .user [.«为客户端版本适配收设备信息»]]

-- 权限 · 附加服务时，平台可能经系统权限收用个人信息
def paragraph_5260 : Clause :=
  clause 5260 "@5260" "7cb51b311220eb83" [
    express .provider .possibility .user [.«经系统权限收用个人信息»] { required := [.«附加服务»] },
    express .parties .effect .provider [.«基本功能不受影响»] { required := [.«拒绝开启相关权限»] },
    express .user .possibility .provider [.«扩展不可用或效果受影响»] { required := [.«拒绝开启相关权限»] }]

-- 入口 · 用户可应用授权管理查看随时开关
def paragraph_5407 : Clause :=
  clause 5407 "@5407" "7716fc55926d66a3" [
    express .user .permission .provider [.«应用授权管理查看随时开关»]]

-- 关闭 · 开启权限时，用户对应的效果为授权对应收用
def paragraph_5471 : Clause :=
  clause 5471 "@5471" "c17b2b01ebb2d99e" [
    express .user .effect .provider [.«授权对应收用»] { required := [.«开启权限»] },
    express .user .effect .provider [.«取消对应授权»] { required := [.«关闭权限»] },
    express .provider .ban .user [.«继续基于该权限收用»] { required := [.«关闭权限»] },
    express .parties .effect .provider [.«对应服务无法继续且既往收用不受影响»] { required := [.«关闭权限»] }]

-- 说明 · 用户可查阅权限申请使用说明
def paragraph_5610 : Clause :=
  clause 5610 "@5610" "b814eeb46d99a6ec" [
    express .user .permission .provider [.«查阅权限申请使用说明»]] (needs := ["应用权限说明"])

-- 技术 · 平台可能用Cookie与标识收存访问信息保障安全效率排错免重填
def paragraph_5650 : Clause :=
  clause 5650 "@5650" "4538356987bf71d8" [
    express .provider .possibility .user [.«用Cookie与标识收存访问信息保障安全效率排错免重填»],
    express .provider .ban .user [.«用于未列目的»]]

-- 营销 · 平台可能用Cookie推荐及优化广告选择
def paragraph_5890 : Clause :=
  clause 5890 "@5890" "2cd215caf5914270" [
    express .provider .possibility .user [.«用Cookie推荐及优化广告选择»],
    express .user .permission .provider [.«清理或调整拒绝Cookie»],
    express .user .possibility .provider [.«依赖功能不可用»] { required := [.«调整Cookie»] }]

-- 追踪 · 平台对应的效果为用信标像素获悉开启
def paragraph_6037 : Clause :=
  clause 6037 "@6037" "8456cecd5c39490a" [
    express .provider .effect .user [.«用信标像素获悉开启»],
    express .provider .effect .user [.«追踪邮件链接点击改善服务»] { required := [.«点击邮件链接»] },
    express .user .permission .provider [.«随时退订邮件»]]

-- 他人 · 提供他人信息时，用户应事先获得合法授权
def paragraph_6270 : Clause :=
  clause 6270 "1@6270" "20593a214a60e61a" [
    express .user .duty .provider [.«事先获得合法授权»] { required := [.«提供他人信息»] }]

-- 变更 · 未列明的其他用途或变更原目的时，平台应事先获得同意
def paragraph_6328 : Clause :=
  clause 6328 "2@6328" "a9dc57cadd15fecb" [
    express .provider .duty .user [.«事先获得同意»] { alternatives := [.«未列明的其他用途», .«变更原目的»] }]

-- 例外 · 下列收用不要求同意
def paragraph_6385 : Clause :=
  clause 6385 "3" "911623deea7017e0" [] (reason := "下列收用不要求同意")

-- 合同 · 个人合同订立履行必要或合法劳动制度集体合同人力管理必要时，平台无须征得同意
def paragraph_6422 : Clause :=
  clause 6422 "3(1)" "9f915cce64b08ffd" [
    express .provider .noDuty .user [.«征得同意»]
      { alternatives := [.«个人合同订立履行必要», .«合法劳动制度集体合同人力管理必要»] }] (sources := [6385])

-- 法定 · 履行法定职责义务必要时，平台无须征得同意
def paragraph_6485 : Clause :=
  clause 6485 "3(2)" "583b15355e5cff2d" [
    express .provider .noDuty .user [.«征得同意»] { required := [.«履行法定职责义务必要»] }] (sources := [6385])

-- 紧急 · 突发公共卫生必要或紧急保护生命健康财产必要时，平台无须征得同意
def paragraph_6506 : Clause :=
  clause 6506 "3(3)" "e2e61f635dbdf298" [
    express .provider .noDuty .user [.«征得同意»]
      { alternatives := [.«突发公共卫生必要», .«紧急保护生命健康财产必要»] }] (sources := [6385])

-- 公开 · 合理范围依法处理自行或合法公开信息时，平台无须征得同意
def paragraph_6549 : Clause :=
  clause 6549 "3(4)" "d6529ac0cb5fb583" [
    express .provider .noDuty .user [.«征得同意»]
      { required := [.«合理范围依法处理自行或合法公开信息»] }] (sources := [6385])
    (needs := ["个人信息保护法"])

-- 其他 · 法律行政法规其他情形时，平台无须征得同意
def paragraph_6597 : Clause :=
  clause 6597 "3(5)" "71a08b7c5af51521" [
    express .provider .noDuty .user [.«征得同意»] { required := [.«法律行政法规其他情形»] }] (sources := [6385])

-- 共享 · 排除法定情形共享或明确同意共享时，平台不得向服务提供者以外共享个人信息
def paragraph_6645 : Clause :=
  clause 6645 "@6645" "200e8a9793f95dcd" [
    express .provider .ban .user [.«向服务提供者以外共享个人信息»] { excluded := [.«法定情形共享», .«明确同意共享»] }]

-- 法定 · 法律诉讼争议解决必要或行政司法机关依法要求时，平台可能依法共享
def paragraph_6691 : Clause :=
  clause 6691 "1@6691" "b16917a11e2c05e3" [
    express .provider .possibility .user [.«依法共享»]
      { alternatives := [.«法律诉讼争议解决必要», .«行政司法机关依法要求»] }] (sources := [6645])

-- 同意 · 以下共享在明确同意情形中列出
def paragraph_6755 : Clause :=
  clause 6755 "2@6755" "ed92087c1b18ee06" [] (sources := [6645]) (reason := "以下共享在明确同意情形中列出")

-- 关联 · 明确同意共享，关联账户共同服务或识别异常或保护各方人身财产时，平台可能与关联方及其指定提供者共享必要信息
def paragraph_6772 : Clause :=
  clause 6772 "2(1)" "30480eb5f45821f6" [
    express .provider .possibility .user [.«与关联方及其指定提供者共享必要信息»]
      { required := [.«明确同意共享»],
        alternatives := [.«关联账户共同服务», .«识别异常», .«保护各方人身财产»] },
    express .provider .ban .user [.«超必要或政策目的共享»],
    express .provider .duty .user [.«再征授权同意»]
      { alternatives := [.«共享敏感信息», .«关联公司变更处理目的»] }] (sources := [6755])

-- 其他 · 单独同意共享时，平台对应的效果为向其他方共享
def paragraph_6957 : Clause :=
  clause 6957 "2(2)" "67e36689f440ad54" [
    express .provider .effect .user [.«向其他方共享»] { required := [.«单独同意共享»] },
    express .provider .effect .user [.«在授权内传账号指令内容等必要信息并收结果»]
      { required := [.«单独同意共享», .«接入第三方服务»] }] (sources := [6755])

-- 聚合 · 平台可能向第三方提供不可识别的聚合匿名非个人数据
def paragraph_7072 : Clause :=
  clause 7072 "3@7072" "2a3911846225d2b2" [
    express .provider .possibility .user [.«向第三方提供不可识别的聚合匿名非个人数据»]]

-- 清单 · 用户可查看数据共享说明
def paragraph_7125 : Clause :=
  clause 7125 "3@7125" "2c2f4e35fb2e55ee" [
    express .user .permission .provider [.«查看数据共享说明»]] (needs := ["数据共享说明"])

-- 提醒 · 自愿分享本人或他人个人或敏感信息时，用户被建议谨慎决定
def paragraph_7152 : Clause :=
  clause 7152 "3@7152" "8ecffa6970fc4a5f" [
    express .user .advice .provider [.«谨慎决定»]
      { required := [.«自愿分享本人或他人个人或敏感信息»] }] (sources := [6645])

-- 委托 · 政策声明合法正当必要特定明确目的时，平台可能委托关联技术广告分析等伙伴处理以代履职
def paragraph_7226 : Clause :=
  clause 7226 "@7226" "d6fe1547da9f36dd" [
    express .provider .possibility .user [.«委托关联技术广告分析等伙伴处理以代履职»]
      { required := [.«政策声明合法正当必要特定明确目的»] },
    express .provider .effect .user [.«委托云服务商处理»] { required := [.«多端共享»] },
    express .provider .duty .user [.«协议限制不得超委托范围使用»] { required := [.«委托处理»] },
    express .external .ban .user [.«超职责必要范围接触»] { required := [.«委托处理»] },
    express .external .duty .user [.«单独征求同意»] { required := [.«拟超委托用途»] }]

-- 伙伴 · 平台对应的效果为嵌入伙伴程序保障运行实现功能
def paragraph_7507 : Clause :=
  clause 7507 "@7507" "408b6cb77174253b" [
    express .provider .effect .user [.«嵌入伙伴程序保障运行实现功能»],
    express .provider .duty .user [.«严格检测接口工具包约定保护措施及按政策处理»] { excluded := [.«伙伴单独取得同意»] }]

-- 清单 · 用户可查看SDK详情
def paragraph_7694 : Clause :=
  clause 7694 "@7694" "fe64a6f69542e6ce" [
    express .user .permission .provider [.«查看SDK详情»]] (needs := ["接入SDK清单"])

-- 转移 · 合并分立解散破产需转移时，平台应告知接收方名称联系
def paragraph_7720 : Clause :=
  clause 7720 "@7720" "d6751f5bcdd06116" [
    express .provider .duty .user [.«告知接收方名称联系»] { required := [.«合并分立解散破产需转移»] },
    express .external .duty .user [.«继续履行政策法定义务»] { required := [.«接收转移»] },
    express .external .duty .user [.«重新取得同意»] { required := [.«接收后更改目的或方式»] }]

-- 公开 · 排除主动选择及另行同意或强制披露要求或认定违法或认定严重违约或保护用户公众人身财产时，平台不得无关第三方披露或公开
def paragraph_7830 : Clause :=
  clause 7830 "@7830" "cf0691766d7e29f9" [
    express .provider .ban .user [.«无关第三方披露或公开»]
      { excluded := [.«主动选择及另行同意», .«强制披露要求», .«认定违法», .«认定严重违约», .«保护用户公众人身财产»] }]

-- 主动 · 主动选择及另行同意时，平台可能公开披露
def paragraph_7893 : Clause :=
  clause 7893 "1@7893" "e1ed0baa6f57890b" [
    express .provider .possibility .user [.«公开披露»]
      { required := [.«主动选择及另行同意»] }] (sources := [7830])

-- 强制 · 法规或强制执法司法要求必须提供时，平台可能按要求类型方式公开
def paragraph_7932 : Clause :=
  clause 7932 "2@7932" "4c762c1ea10de1df" [
    express .provider .possibility .user [.«按要求类型方式公开»]
      { required := [.«法规或强制执法司法要求必须提供»] }] (sources := [7830])

-- 安全 · 认定违法或认定严重违约或保护用户公众人身财产时，平台可能披露信息含违规及措施
def paragraph_8006 : Clause :=
  clause 8006 "3@8006" "07feeae66a71b466" [
    express .provider .possibility .user [.«披露信息含违规及措施»]
      { alternatives := [.«认定违法», .«认定严重违约», .«保护用户公众人身财产»] }] (sources := [7830])

-- 权利 · 符合法律要求时，平台应响应信息管理请求
def paragraph_8121 : Clause :=
  clause 8121 "@8121" "6fb448475d733323" [
    express .provider .duty .user [.«响应信息管理请求»] { required := [.«符合法律要求»] }]

-- 查阅 · 用户可查阅更正补充信息
def paragraph_8179 : Clause :=
  clause 8179 "@8179" "7c0c72f94745719e" [
    express .user .permission .provider [.«查阅更正补充信息»]]

-- 网页 · 已同意收集时，用户可网站个人资料页查改补
def paragraph_8202 : Clause :=
  clause 8202 "1@8202" "e66dee6add8b2ec4" [
    express .user .permission .provider [.«网站个人资料页查改补»]
      { required := [.«已同意收集»] }] (sources := [8179])

-- 应用 · 已同意收集时，用户可应用个人资料页查改补
def paragraph_8259 : Clause :=
  clause 8259 "2@8259" "c55daecf97b208f3" [
    express .user .permission .provider [.«应用个人资料页查改补»]
      { required := [.«已同意收集»] }] (sources := [8179])

-- 桌面 · 已同意收集时，用户可桌面个人资料页查改补
def paragraph_8321 : Clause :=
  clause 8321 "3@8321" "af1830eb557ad5dd" [
    express .user .permission .provider [.«桌面个人资料页查改补»]
      { required := [.«已同意收集»] }] (sources := [8179])

-- 联系 · 不能经上列路径访问时，用户可随时经保护邮箱联系
def paragraph_8379 : Clause :=
  clause 8379 "3@8379" "8037c967fd1b7025" [
    express .user .permission .provider [.«随时经保护邮箱联系»] { required := [.«不能经上列路径访问»] },
    express .provider .duty .user [.«十五天内完成身份核验和处理响应»] { required := [.«不能经上列路径访问», .«经保护邮箱联系»] }]

-- 其他 · 使用中产生其他个人信息时，平台应依本节第七项提供
def paragraph_8471 : Clause :=
  clause 8471 "3@8471" "85d5753d800ef641" [
    express .provider .duty .user [.«依本节第七项提供»] { required := [.«使用中产生其他个人信息»] }]

-- 复制 · 用户可经保护邮箱申请复制所收本人信息
def paragraph_8537 : Clause :=
  clause 8537 "@8537" "0cee40593cf0099e" [
    express .user .permission .provider [.«经保护邮箱申请复制所收本人信息»]]

-- 删除 · 用户可网站应用桌面个人资料删除部分信息
def paragraph_8609 : Clause :=
  clause 8609 "1@8609" "47f3d90536c7b69c" [
    express .user .permission .provider [.«网站应用桌面个人资料删除部分信息»]]

-- 记录 · 用户可网站应用桌面任务历史删除对话创作记录等
def paragraph_8661 : Clause :=
  clause 8661 "2@8661" "6eb9e0eed0a59485" [
    express .user .permission .provider [.«网站应用桌面任务历史删除对话创作记录等»]]

-- 请求 · 以下分别可向客服或保护邮箱请求删除
def paragraph_8714 : Clause :=
  clause 8714 "2@8714" "6cf878803b61a8fc" [] (reason := "以下分别可向客服或保护邮箱请求删除")

-- 违法 · 平台处理违法时，用户可向客服或保护邮箱请求删除信息
def paragraph_8779 : Clause :=
  clause 8779 "2(1)@8779" "a2fe132028ce12ab" [
    express .user .permission .provider [.«向客服或保护邮箱请求删除信息»]
      { required := [.«平台处理违法»] }] (sources := [8714])

-- 同意 · 收集使用，排除明确同意收用时，用户可向客服或保护邮箱请求删除信息
def paragraph_8803 : Clause :=
  clause 8803 "2(2)@8803" "1fca490e233f74b9" [
    express .user .permission .provider [.«向客服或保护邮箱请求删除信息»]
      { required := [.«收集使用»],
        excluded := [.«明确同意收用»] }] (sources := [8714])

-- 违约 · 处理严重违约时，用户可向客服或保护邮箱请求删除信息
def paragraph_8834 : Clause :=
  clause 8834 "2(3)" "8cb83d2b4d6b89cc" [
    express .user .permission .provider [.«向客服或保护邮箱请求删除信息»]
      { required := [.«处理严重违约»] }] (sources := [8714])

-- 目的 · 目的实现或目的无法实现或不再必要时，用户可向客服或保护邮箱请求删除信息
def paragraph_8862 : Clause :=
  clause 8862 "2(4)" "46407c7dafef34bd" [
    express .user .permission .provider [.«向客服或保护邮箱请求删除信息»]
      { alternatives := [.«目的实现», .«目的无法实现», .«不再必要»] }] (sources := [8714])

-- 期限 · 停止提供产品服务或保存期限届满时，用户可向客服或保护邮箱请求删除信息
def paragraph_8897 : Clause :=
  clause 8897 "2(5)" "987d73af9d8b2fa3" [
    express .user .permission .provider [.«向客服或保护邮箱请求删除信息»]
      { alternatives := [.«停止提供产品服务», .«保存期限届满»] }] (sources := [8714])

-- 核实 · 请求删除时，用户可能需书面或其他身份证明
def paragraph_8927 : Clause :=
  clause 8927 "2@8927" "c139727d9a055b6d" [
    express .user .possibility .provider [.«需书面或其他身份证明»] { required := [.«请求删除»] },
    express .provider .power .user [.«先核实身份后处理»] { required := [.«请求删除»] }]

-- 通知 · 决定响应删除请求，排除法律另有规定或接收方独立获授权时，平台尽力同时通知接收方并要求及时删除
def paragraph_8986 : Clause :=
  clause 8986 "2@8986" "fa3022300518fb06" [
    express .provider .effort .user [.«同时通知接收方并要求及时删除»]
      { required := [.«决定响应删除请求»],
        excluded := [.«法律另有规定», .«接收方独立获授权»] }]

-- 备份 · 已删除相关信息时，平台可能受法律与技术限制不能立即清备份
def paragraph_9064 : Clause :=
  clause 9064 "2@9064" "a078fc044c8b36aa" [
    express .provider .possibility .user [.«受法律与技术限制不能立即清备份»] { required := [.«已删除相关信息»] },
    express .provider .ban .user [.«存储必要安全措施以外处理»] { required := [.«已删除相关信息», .«备份待清除或匿名»] }]

-- 撤回 · 用户可变更撤回收集处理授权
def paragraph_9170 : Clause :=
  clause 9170 "@9170" "38479fa01ca7c312" [
    express .user .permission .provider [.«变更撤回收集处理授权»]]

-- 设置 · 用户可应用授权管理处理授权
def paragraph_9205 : Clause :=
  clause 9205 "@9205" "ac83e1ae901a0b31" [
    express .user .permission .provider [.«应用授权管理处理授权»]] (sources := [9170])

-- 撤销 · 无法直接设置时，用户可经保护邮箱修改
def paragraph_9244 : Clause :=
  clause 9244 "@9244" "241dcb39aecee149" [
    express .user .permission .provider [.«经保护邮箱修改»] { required := [.«无法直接设置»] },
    express .provider .ban .user [.«相应处理»] { required := [.«授权已撤回»] },
    express .parties .effect .provider [.«先前经授权处理不受影响»] { required := [.«授权已撤回»] }]

-- 注销 · 下述渠道申请注销
def paragraph_9377 : Clause :=
  clause 9377 "@9377" "2f4ce7dbcd267d51" [] (reason := "下述渠道申请注销")

-- 应用 · 用户可应用账号设置删除账号
def paragraph_9396 : Clause :=
  clause 9396 "@9396" "e6e573acdff3b58a" [
    express .user .permission .provider [.«应用账号设置删除账号»]] (sources := [9377])

-- 联系 · 无法经应用注销时，用户可客服或保护邮箱请求注销
def paragraph_9440 : Clause :=
  clause 9440 "@9440" "ce2f2d68bec94695" [
    express .user .permission .provider [.«客服或保护邮箱请求注销»]
      { required := [.«无法经应用注销»] }] (sources := [9377])

-- 后果 · 用户已注销账户时，平台应停止服务、依法删除或匿名化个人信息
def paragraph_9519 : Clause :=
  clause 9519 "@9519" "84b05e4e6a175af7" [
    express .provider .duty .user [.«停止服务», .«依法删除或匿名化个人信息»] { required := [.«用户已注销账户»] }]

-- 联系 · 用户可随时依第八部分行使下列权利
def paragraph_9583 : Clause :=
  clause 9583 "@9583" "f68ac8bf48a48046" [
    express .user .permission .provider [.«随时依第八部分行使下列权利»]]

-- 访问 · 用户可访问纠正更新信息
def paragraph_9629 : Clause :=
  clause 9629 "1@9629" "8bed0ead52d4063e" [
    express .user .permission .provider [.«访问纠正更新信息»]] (sources := [9583])

-- 拒绝 · 用户可拒绝基于合法权益的处理、拒绝直接营销
def paragraph_9651 : Clause :=
  clause 9651 "2@9651" "4f7292ef58acd1bb" [
    express .user .permission .provider [.«拒绝基于合法权益的处理», .«拒绝直接营销»]] (sources := [9583])

-- 转移 · 符合特定情形时，用户可请求限制处理或转移至指定处理者
def paragraph_9697 : Clause :=
  clause 9697 "3@9697" "6a796711f43f6eef" [
    express .user .claim .provider [.«限制处理或转移至指定处理者»] { required := [.«符合特定情形»] },
    express .provider .duty .user [.«提供转移途径»] { required := [.«符合网信部门条件»] }] (sources := [9583])

-- 营销 · 用户可随时停收营销、通过邮件退订链接退出
def paragraph_9781 : Clause :=
  clause 9781 "4" "1ec3584962ea6061" [
    express .user .permission .provider [.«随时停收营销», .«通过邮件退订链接退出»],
    express .user .advice .provider [.«其他营销经第八部分联系停收»]] (sources := [9583])

-- 撤回 · 此前同意收集处理时，用户可随时撤回同意
def paragraph_9908 : Clause :=
  clause 9908 "5" "e0b39579433c19f6" [
    express .user .permission .provider [.«随时撤回同意»] { required := [.«此前同意收集处理»] },
    express .parties .effect .provider [.«不影响此前处理及基于其他合法依据处理»]
      { required := [.«已撤回同意»] }] (sources := [9583])

-- 逝者 · 平台对应的效果为依法制定逝者信息制度
def paragraph_10022 : Clause :=
  clause 10022 "@10022" "c1c7396b26e66cb3" [
    express .provider .effect .user [.«依法制定逝者信息制度»],
    express .external .permission .provider [.«查阅复制更正删除逝者信息等»]
      { required := [.«用户已故», .«近亲属为自身合法正当利益»],
        excluded := [.«逝者另有安排»] }]
    (needs := ["个人信息保护法"])

-- 材料 · 近亲属申请行权时，第三方应依流程提交双方身份证明死亡关系证明权利类型目的
def paragraph_10158 : Clause :=
  clause 10158 "@10158" "5eeaec20aefbcde2" [
    express .external .duty .provider [.«依流程提交双方身份证明死亡关系证明权利类型目的»]
      { required := [.«近亲属申请行权»] }] (sources := [10022])

-- 响应 · 属本人监护近亲属或其他有权主体且个人信息权利申请时，任何人可经保护邮箱联系
def paragraph_10293 : Clause :=
  clause 10293 "@10293" "9bd924c1bf2e3745" [
    express .anyone .permission .provider [.«经保护邮箱联系»]
      { required := [.«属本人监护近亲属或其他有权主体», .«个人信息权利申请»] },
    express .provider .duty .user [.«十五天内完成身份核验和处理响应»] { required := [.«经保护邮箱联系», .«个人信息权利申请»] }]

-- 核验 · 收到权利请求时，平台有权先验证身份含账户核验书面请求再处理
def paragraph_10425 : Clause :=
  clause 10425 "@10425" "65610ee63564c6d9" [
    express .provider .power .user [.«先验证身份含账户核验书面请求再处理»] { required := [.«收到权利请求»] }]

-- 费用 · 请求合理时，平台对应的效果为原则免费
def paragraph_10506 : Clause :=
  clause 10506 "@10506" "a1778cf32c76aadb" [
    express .provider .effect .user [.«原则免费»] { required := [.«请求合理»] },
    express .provider .power .user [.«酌情收费»] { required := [.«重复多次且超合理限度»] },
    express .provider .power .user [.«拒绝请求»]
      { alternatives := [.«信息与身份无直接关联», .«无合理理由重复», .«技术负担过重», .«危及他人合法权益», .«请求不切实际»] }]

-- 留存 · 排除法定强制留存时，平台不得超目的必要期限留存
def paragraph_10667 : Clause :=
  clause 10667 "@10667" "5a329988e8016349" [
    express .provider .ban .user [.«超目的必要期限留存»] { excluded := [.«法定强制留存»] }]

-- 记录 · 确定存期时，平台对应的效果为参考付费处理与维护查询投诉记录
def paragraph_10732 : Clause :=
  clause 10732 "1@10732" "b3c73cb12c51788c" [
    express .provider .effect .user [.«参考付费处理与维护查询投诉记录»]
      { required := [.«确定存期»] }] (sources := [10667])

-- 质量 · 确定存期时，平台对应的效果为参考服务安全质量
def paragraph_10783 : Clause :=
  clause 10783 "2@10783" "6370028cb3a49df8" [
    express .provider .effect .user [.«参考服务安全质量»] { required := [.«确定存期»] }] (sources := [10667])

-- 意愿 · 确定存期时，平台对应的效果为参考是否同意较长留存
def paragraph_10803 : Clause :=
  clause 10803 "3@10803" "5f2f246cfd36f8ad" [
    express .provider .effect .user [.«参考是否同意较长留存»] { required := [.«确定存期»] }] (sources := [10667])

-- 时效 · 确定存期时，平台对应的效果为参考诉讼时效需求
def paragraph_10819 : Clause :=
  clause 10819 "4@10819" "6a47ce11369881c1" [
    express .provider .effect .user [.«参考诉讼时效需求»] { required := [.«确定存期»] }] (sources := [10667])

-- 特别 · 确定存期时，平台对应的效果为参考特别约定与法规
def paragraph_10834 : Clause :=
  clause 10834 "5@10834" "2a73d599dd8138ca" [
    express .provider .effect .user [.«参考特别约定与法规»] { required := [.«确定存期»] }] (sources := [10667])

-- 期满 · 超出保留期时，平台应依法删除或匿名化个人信息
def paragraph_10862 : Clause :=
  clause 10862 "5@10862" "51e04f4d5a98e34b" [
    express .provider .duty .user [.«依法删除或匿名化个人信息»] { required := [.«超出保留期»] }]

-- 地点 · 境内运营收集产生时，平台应境内存储
def paragraph_10910 : Clause :=
  clause 10910 "@10910" "d9ec49a31ced86f9" [
    express .provider .duty .user [.«境内存储»] { required := [.«境内运营收集产生»] },
    express .provider .duty .user [.«单独同意履行义务采取措施确保接收方合规»] { required := [.«需向境外提供»] }]

-- 技术 · 平台对应的效果为声明采取行业合理措施加密安全浏览与访问控制且重要系统等保三级以上
def paragraph_11030 : Clause :=
  clause 11030 "@11030" "412cdf0ecf7b5d13" [
    express .provider .effect .user [.«声明采取行业合理措施加密安全浏览与访问控制且重要系统等保三级以上»],
    express .provider .effort .user [.«确保仅授权者访问»]]

-- 组织 · 平台对应的效果为声明建生命周期安全体系及专职部门员工培训考试
def paragraph_11264 : Clause :=
  clause 11264 "@11264" "22470334a0895035" [
    express .provider .effect .user [.«声明建生命周期安全体系及专职部门员工培训考试»]]

-- 事件 · 防护设施破坏致违规访问披露篡毁且损害合法权益时，平台应及时启动预案采取合理必要措施
def paragraph_11402 : Clause :=
  clause 11402 "@11402" "9c29096308ccda9e" [
    express .provider .duty .user [.«及时启动预案采取合理必要措施»]
      { required := [.«防护设施破坏致违规访问披露篡毁», .«损害合法权益»] },
    express .provider .duty .user [.«依法合理渠道告知情况影响处置建议和补救», .«按监管要求上报»]
      { required := [.«发生个人信息安全事件»] },
    express .provider .duty .user [.«合理有效公告»] { required := [.«难以逐一告知», .«发生个人信息安全事件»] }]

-- 风险 · 网上交易时，用户对应的效果为向潜在交易对手等披露个人信息
def paragraph_11674 : Clause :=
  clause 11674 "@11674" "ca829bf9f58bf64e" [
    express .user .effect .provider [.«向潜在交易对手等披露个人信息»] { required := [.«网上交易»] },
    express .user .advice .provider [.«保护信息仅必要提供谨慎第三方交易»]]

-- 泄露 · 担心信息泄露时，用户被建议立即联系客服或保护邮箱
def paragraph_11833 : Clause :=
  clause 11833 "@11833" "1b2a8e1c5e2966ef" [
    express .user .advice .provider [.«立即联系客服或保护邮箱»] { required := [.«担心信息泄露»] }]

-- 更新 · 平台有权按新服务流程调整更新政策
def paragraph_11935 : Clause :=
  clause 11935 "@11935" "2daf03edb1d702da" [
    express .provider .power .user [.«按新服务流程调整更新政策»],
    express .provider .ban .user [.«限制现有权利»] { excluded := [.«明确同意»] }]

-- 显著 · 重大变更时，平台应公示或弹窗等更显著通知
def paragraph_12038 : Clause :=
  clause 12038 "@12038" "9212e07cc2780061" [
    express .provider .duty .user [.«公示或弹窗等更显著通知»] { required := [.«重大变更»] }]

-- 重大 · 所列非穷尽
def paragraph_12094 : Clause :=
  clause 12094 "@12094" "184ee70294e63202" [] (reason := "所列非穷尽")

-- 模式 · 业务模式目的种类方式重大变化时，双方对应的效果为属重大变更
def paragraph_12112 : Clause :=
  clause 12112 "1@12112" "48e58a27676d918b" [
    express .parties .effect .provider [.«属重大变更»]
      { required := [.«业务模式目的种类方式重大变化»] }] (sources := [12094])

-- 主体 · 业务或并购更换主体且改变原目的方式时，双方对应的效果为属重大变更
def paragraph_12160 : Clause :=
  clause 12160 "2@12160" "33d1b32e23eedf70" [
    express .parties .effect .provider [.«属重大变更»]
      { required := [.«业务或并购更换主体且改变原目的方式»] }] (sources := [12094])

-- 对象 · 共享或披露主要对象变化时，双方对应的效果为属重大变更
def paragraph_12206 : Clause :=
  clause 12206 "3@12206" "dd052ed4ae2f31a6" [
    express .parties .effect .provider [.«属重大变更»]
      { required := [.«共享或披露主要对象变化»] }] (sources := [12094])

-- 权利 · 权利行使重大变化时，双方对应的效果为属重大变更
def paragraph_12230 : Clause :=
  clause 12230 "4@12230" "43ae61ca91521569" [
    express .parties .effect .provider [.«属重大变更»]
      { required := [.«权利行使重大变化»] }] (sources := [12094])

-- 联系 · 负责人联系方式及投诉渠道变化时，双方对应的效果为属重大变更
def paragraph_12254 : Clause :=
  clause 12254 "5@12254" "4fc06f45d90ad7ae" [
    express .parties .effect .provider [.«属重大变更»]
      { required := [.«负责人联系方式及投诉渠道变化»] }] (sources := [12094])

-- 影响 · 评估表明重大权益影响时，双方对应的效果为属重大变更
def paragraph_12284 : Clause :=
  clause 12284 "6" "464d079b69db2aa9" [
    express .parties .effect .provider [.«属重大变更»]
      { required := [.«评估表明重大权益影响»] }] (sources := [12094])

-- 存档 · 平台应专页留存旧版本供查阅
def paragraph_12317 : Clause :=
  clause 12317 "6@12317" "4954c4adc4c10b94" [
    express .provider .duty .user [.«专页留存旧版本供查阅»]]

-- 年龄 · 平台对应的效果为不面向未满十八无意出售
def paragraph_12359 : Clause :=
  clause 12359 "@12359" "741494582acf8590" [
    express .provider .effect .user [.«不面向未满十八无意出售»],
    express .guardian .duty .provider [.«联系保护邮箱删除»] { required := [.«未成年人未经监护同意提供信息»] }]

-- 回复 · 用户可经以下方式联系
def paragraph_12498 : Clause :=
  clause 12498 "@12498" "423b1da86123eb54" [
    express .user .permission .provider [.«经以下方式联系»],
    express .provider .duty .user [.«十五天内完成身份核验和处理响应»] { required := [.«经第八部分渠道联系», .«属政策或权利相关»] }]

-- 客服 · 政策疑问意见建议时，用户可经网站桌面帮助中心或应用设置联系客服
def paragraph_12536 : Clause :=
  clause 12536 "1@12536" "01b47e70328c475d" [
    express .user .permission .provider [.«经网站桌面帮助中心或应用设置联系客服»]
      { required := [.«政策疑问意见建议»] }] (sources := [12498])

-- 邮箱 · 平台对应的效果为保护部门办公地杭州余杭
def paragraph_12615 : Clause :=
  clause 12615 "2@12615" "1db8f891aea9b848" [
    express .provider .effect .user [.«保护部门办公地杭州余杭»],
    express .user .permission .provider [.«经保护邮箱联系»],
    express .user .advice .provider [.«注明产品及事实»],
    express .provider .possibility .user [.«不予回复»]
      { excluded := [.«属政策或权利相关»] }] (sources := [12498])

-- 争议 · 双方对应的效果为政策解释争议适用中国法
def paragraph_12773 : Clause :=
  clause 12773 "1@12773" "0cf5a3430a656647" [
    express .parties .effect .provider [.«政策解释争议适用中国法»],
    express .parties .duty .provider [.«友好协商»] { required := [.«政策争议»] },
    express .user .permission .provider [.«向被告住所地有管辖权法院起诉»] { required := [.«政策争议», .«协商不成»] }]

-- 分割 · 有管辖权法院认定无效时，双方对应的效果为移除无效条款其余有效继续执行
def paragraph_12902 : Clause :=
  clause 12902 "2@12902" "08d84d94cefd25e7" [
    express .parties .effect .provider [.«移除无效条款其余有效继续执行»] { required := [.«有管辖权法院认定无效»] }]

-- 标题 · 双方对应的效果为仅供阅读不影响解释
def paragraph_12980 : Clause :=
  clause 12980 "3@12980" "2645d0a50d5f6ceb" [
    express .parties .effect .provider [.«仅供阅读不影响解释»]]

-- 平台 · 双方对应的效果为Accio定义为提供产品的平台
def paragraph_13024 : Clause :=
  clause 13024 "@13024" "ecc4e4fa036c7fff" [
    express .parties .effect .provider [.«Accio定义为提供产品的平台»]]

-- 产品 · 双方对应的效果为含网站应用桌面及未来形态
def paragraph_13046 : Clause :=
  clause 13046 "@13046" "d9c94499b65a977a" [
    express .parties .effect .provider [.«含网站应用桌面及未来形态»]]

-- 主体 · 双方对应的效果为提供者为杭州地网与杭州阿里巴巴海外信息技术
def paragraph_13096 : Clause :=
  clause 13096 "@13096" "55f9ec2b9e861387" [
    express .parties .effect .provider [.«提供者为杭州地网与杭州阿里巴巴海外信息技术»]]

-- 关联 · 双方对应的效果为直接间接联系且控制共同控制或重大影响构成关联公司
def paragraph_13140 : Clause :=
  clause 13140 "@13140" "fbdb62c06958b9b9" [
    express .parties .effect .provider [.«直接间接联系且控制共同控制或重大影响构成关联公司»]]

-- 地域 · 双方对应的效果为中国境内限关税制度适用区域排除港澳台
def paragraph_13202 : Clause :=
  clause 13202 "@13202" "938cf964453bbe8c" [
    express .parties .effect .provider [.«中国境内限关税制度适用区域排除港澳台»]]

-- 个人 · 双方对应的效果为可识别自然人记录不含匿名信息
def paragraph_13277 : Clause :=
  clause 13277 "@13277" "a320eff9a647cc7a" [
    express .parties .effect .provider [.«可识别自然人记录不含匿名信息»]]

-- 敏感 · 双方对应的效果为易损尊严人财安全含生物宗教身份医疗金融轨迹及未满十四信息
def paragraph_13329 : Clause :=
  clause 13329 "@13329" "4f368cc3c5295d47" [
    express .parties .effect .provider [.«易损尊严人财安全含生物宗教身份医疗金融轨迹及未满十四信息»]]

-- 用户 · 双方对应的效果为含境内用户员工代表顾问等个人
def paragraph_13435 : Clause :=
  clause 13435 "@13435" "279a59a6ff091f1d" [
    express .parties .effect .provider [.«含境内用户员工代表顾问等个人»],
    express .user .duty .provider [.«确保取得员工代表顾问等的数据处理授权»] { required := [.«境内用户»] }]

-- 设备 · 平台对应的效果为按所赋权限收设备标识应用参数传感器网络信息等以实际为准
def paragraph_13523 : Clause :=
  clause 13523 "@13523" "7c56bfe119a5e012" [
    express .provider .effect .user [.«按所赋权限收设备标识应用参数传感器网络信息等以实际为准»]]

-- 日志 · 双方对应的效果为含浏览点击搜索崩溃性能及地址浏览器运营商语言时间
def paragraph_13754 : Clause :=
  clause 13754 "@13754" "9f9a8a6d0b5e1f88" [
    express .parties .effect .provider [.«含浏览点击搜索崩溃性能及地址浏览器运营商语言时间»]]

-- 去标识 · 双方对应的效果为不借额外信息无法识别
def paragraph_13827 : Clause :=
  clause 13827 "@13827" "3629a484b066cbab" [
    express .parties .effect .provider [.«不借额外信息无法识别»]]

-- 匿名 · 双方对应的效果为无法识别且不能复原
def paragraph_13869 : Clause :=
  clause 13869 "@13869" "73d2f94a367d2b8c" [
    express .parties .effect .provider [.«无法识别且不能复原»]]

def agreement : Agreement where
  version := "alibaba-accio-privacy-cn-806f34d32af272f1"
  operator := "杭州地网互联网产业有限公司和杭州阿里巴巴海外信息技术有限公司（采集时尚未生效版本）"
  clauses := [
    paragraph_81, paragraph_86, paragraph_340, paragraph_585,
    paragraph_728, paragraph_932, paragraph_1058, paragraph_1287,
    paragraph_1363, paragraph_1461, paragraph_1505, paragraph_1579,
    paragraph_1692, paragraph_1816, paragraph_1852, paragraph_1999,
    paragraph_2161, paragraph_2332, paragraph_2482, paragraph_2620,
    paragraph_2689, paragraph_2894, paragraph_3063, paragraph_3130,
    paragraph_3301, paragraph_3416, paragraph_3494, paragraph_3571,
    paragraph_3659, paragraph_3775, paragraph_3846, paragraph_3939,
    paragraph_4102, paragraph_4305, paragraph_4474, paragraph_4583,
    paragraph_4715, paragraph_4809, paragraph_5100, paragraph_5187,
    paragraph_5260, paragraph_5407, paragraph_5471, paragraph_5610,
    paragraph_5650, paragraph_5890, paragraph_6037, paragraph_6270,
    paragraph_6328, paragraph_6385, paragraph_6422, paragraph_6485,
    paragraph_6506, paragraph_6549, paragraph_6597, paragraph_6645,
    paragraph_6691, paragraph_6755, paragraph_6772, paragraph_6957,
    paragraph_7072, paragraph_7125, paragraph_7152, paragraph_7226,
    paragraph_7507, paragraph_7694, paragraph_7720, paragraph_7830,
    paragraph_7893, paragraph_7932, paragraph_8006, paragraph_8121,
    paragraph_8179, paragraph_8202, paragraph_8259, paragraph_8321,
    paragraph_8379, paragraph_8471, paragraph_8537, paragraph_8609,
    paragraph_8661, paragraph_8714, paragraph_8779, paragraph_8803,
    paragraph_8834, paragraph_8862, paragraph_8897, paragraph_8927,
    paragraph_8986, paragraph_9064, paragraph_9170, paragraph_9205,
    paragraph_9244, paragraph_9377, paragraph_9396, paragraph_9440,
    paragraph_9519, paragraph_9583, paragraph_9629, paragraph_9651,
    paragraph_9697, paragraph_9781, paragraph_9908, paragraph_10022,
    paragraph_10158, paragraph_10293, paragraph_10425, paragraph_10506,
    paragraph_10667, paragraph_10732, paragraph_10783, paragraph_10803,
    paragraph_10819, paragraph_10834, paragraph_10862, paragraph_10910,
    paragraph_11030, paragraph_11264, paragraph_11402, paragraph_11674,
    paragraph_11833, paragraph_11935, paragraph_12038, paragraph_12094,
    paragraph_12112, paragraph_12160, paragraph_12206, paragraph_12230,
    paragraph_12254, paragraph_12284, paragraph_12317, paragraph_12359,
    paragraph_12498, paragraph_12536, paragraph_12615, paragraph_12773,
    paragraph_12902, paragraph_12980, paragraph_13024, paragraph_13046,
    paragraph_13096, paragraph_13140, paragraph_13202, paragraph_13277,
    paragraph_13329, paragraph_13435, paragraph_13523, paragraph_13754,
    paragraph_13827, paragraph_13869]

end Lean4Terms.Corporations.Alibaba.Accio.CN.Privacy.Effective20261224H806f34d3
