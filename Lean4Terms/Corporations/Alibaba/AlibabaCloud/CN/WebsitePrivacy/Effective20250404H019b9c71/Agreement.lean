import Lean4Terms.Domains.Terms.Agreement

namespace Lean4Terms.Corporations.Alibaba.AlibabaCloud.CN.WebsitePrivacy.Effective20250404H019b9c71

open Lean4Terms.Agreements

-- 引言 · 平台应遵守法规要求采取信息安全措施
def paragraph_64 : Clause :=
  clause 64 "@64" "000780ee86be885c" [
    express .provider .duty .user [.«遵守法规要求采取信息安全措施»]]

-- 同效 · 用户应使用前阅读理解并同意特别注意醒目标识
def paragraph_286 : Clause :=
  clause 286 "@286" "5a2ea1e9986449f3" [
    express .user .duty .provider [.«使用前阅读理解并同意特别注意醒目标识»],
    express .provider .duty .user [.«特定场景另告知收集目的范围及使用方式»],
    express .parties .effect .provider [.«即时告知和更新说明构成政策且同效»],
    express .provider .effort .user [.«通俗解释专业词汇»],
    express .user .permission .provider [.«通过文末方式联系»]]

-- 同意 · 同意本政策时，用户对应的效果为了解功能必要信息并相应授权收集使用
def paragraph_541 : Clause :=
  clause 541 "@541" "62871db372ae25a9" [
    express .user .effect .provider [.«了解功能必要信息并相应授权收集使用»] { required := [.«同意本政策»] }]

-- 导读 · 下列目录有重复及编号偏移，依正文定位
def paragraph_660 : Clause :=
  clause 660 "@660" "89120057848947d5" [] (reason := "下列目录有重复及编号偏移，依正文定位")

-- 目录 · 范围指引
def paragraph_675 : Clause :=
  clause 675 "一" "3980a9b0d6dae9dd" [] (reason := "范围指引")

-- 目录 · 收集使用指引
def paragraph_686 : Clause :=
  clause 686 "二" "8a44b2b8bf073804" [] (reason := "收集使用指引")

-- 目录 · 对外提供与下一行列项重叠
def paragraph_704 : Clause :=
  clause 704 "三" "079487430210fa93" [] (reason := "对外提供与下一行列项重叠")

-- 目录 · 共享转让公开披露指引
def paragraph_721 : Clause :=
  clause 721 "四" "9b1a29a3c16197da" [] (reason := "共享转让公开披露指引")

-- 目录 · 业务数据和公开信息指引
def paragraph_744 : Clause :=
  clause 744 "五" "77ec51ee67eac5e9" [] (reason := "业务数据和公开信息指引")

-- 目录 · 管理权利指引
def paragraph_758 : Clause :=
  clause 758 "六" "6e47fe830ad0bf4a" [] (reason := "管理权利指引")

-- 目录 · 跟踪技术指引
def paragraph_772 : Clause :=
  clause 772 "七" "16da3da97f598cfd" [] (reason := "跟踪技术指引")

-- 目录 · 保护保存指引
def paragraph_794 : Clause :=
  clause 794 "八" "4163e8c8264eb123" [] (reason := "保护保存指引")

-- 目录 · 未成年人指引
def paragraph_812 : Clause :=
  clause 812 "九" "a0976631c9f94647" [] (reason := "未成年人指引")

-- 目录 · 政策更新指引
def paragraph_828 : Clause :=
  clause 828 "十" "5956490d4956757a" [] (reason := "政策更新指引")

-- 目录 · 联系指引
def paragraph_837 : Clause :=
  clause 837 "十一" "ec7311cb70c75ba2" [] (reason := "联系指引")

-- 范围 · 阿里云应用产品服务时，双方对应的效果为网站App小程序及新形态均适用
def paragraph_858 : Clause :=
  clause 858 "1.1" "548dd447d921831e" [
    express .parties .effect .provider [.«网站App小程序及新形态均适用»] { required := [.«阿里云应用产品服务»] },
    express .parties .priority .provider [.«另设隐私文件优先»]
      { required := [.«本公司或关联公司另设隐私文件»] }
      (takesPriority := ["本政策"])]
    (needs := ["本政策"])

-- 第三方 · 第三方独立服务时，双方对应的效果为不适用本政策改按第三方文件
def paragraph_969 : Clause :=
  clause 969 "1.2" "6fcc9dc7514e322b" [
    express .parties .effect .provider [.«不适用本政策改按第三方文件»] { required := [.«第三方独立服务»] },
    express .provider .disclaimer .user [.«第三方不当使用披露所提供资料»]
      { required := [.«第三方独立服务»] }]
    (needs := ["第三方隐私政策"])

-- 下游 · 利用云技术再提供服务时，用户应依法与下游用户另约隐私文件
def paragraph_1103 : Clause :=
  clause 1103 "1.3" "c87f831db5f884ed" [
    express .user .duty .otherUser [.«依法与下游用户另约隐私文件»] { required := [.«利用云技术再提供服务»] }]

-- 来源 · 列举使用中的三条信息来源
def paragraph_1203 : Clause :=
  clause 1203 "@1203" "b3cf78dcd268f4e9" [] (reason := "列举使用中的三条信息来源")

-- 提交 · 使用产品服务时，平台可能接收用户本人或授权主体主动提供资料
def paragraph_1235 : Clause :=
  clause 1235 "二(1)" "c39309c210e9f42f" [
    express .provider .possibility .user [.«接收用户本人或授权主体主动提供资料»]
      { required := [.«使用产品服务»] }] (sources := [1203])

-- 日志 · 使用产品服务时，平台可能主动收集操作记录日志等
def paragraph_1298 : Clause :=
  clause 1298 "二(2)" "edd920deaea82966" [
    express .provider .possibility .user [.«主动收集操作记录日志等»]
      { required := [.«使用产品服务»] }] (sources := [1203])

-- 代办 · 特殊场景时，用户可能委托授权员工或伙伴代传资料
def paragraph_1358 : Clause :=
  clause 1358 "二(3)" "67d2f393d6fc53b5" [
    express .user .possibility .provider [.«委托授权员工或伙伴代传资料»]
      { required := [.«特殊场景»] }] (sources := [1203])

-- 功能 · 区分必需及可选信息
def paragraph_1422 : Clause :=
  clause 1422 "@1422" "44b7cc80a3d23c2b" [] (reason := "区分必需及可选信息")

-- 基本 · 使用基本功能时，用户应授权收用基本功能必要信息
def paragraph_1462 : Clause :=
  clause 1462 "二(1)@1462" "1a30c073717e37d9" [
    express .user .duty .provider [.«授权收用基本功能必要信息»] { required := [.«使用基本功能»] },
    express .user .effect .provider [.«无法正常使用阿里云应用»]
      { required := [.«拒给基本功能必要信息»] }] (sources := [1422])

-- 附加 · 用户可单独选择附加功能信息收用
def paragraph_1530 : Clause :=
  clause 1530 "二(2)@1530" "b3c1b59a69fc4c6b" [
    express .user .permission .provider [.«单独选择附加功能信息收用»],
    express .user .effect .provider [.«附加功能受限或效果受损且基本功能不受影响»]
      { required := [.«拒给附加功能信息»] }] (sources := [1422])

-- 范围 · 双方对应的效果为依具体功能服务判断所需信息类型范围
def paragraph_1634 : Clause :=
  clause 1634 "@1634" "6be357f6db754d91" [
    express .parties .effect .provider [.«依具体功能服务判断所需信息类型范围»]]

-- 注册 · 在阿里云应用创建账号时，用户应提供会员名设置确认密码并提供中国境内手机号
def paragraph_1798 : Clause :=
  clause 1798 "2.1.1" "e0c0d1772f01c7f1" [
    express .user .duty .provider [.«提供会员名设置确认密码并提供中国境内手机号»] { required := [.«在阿里云应用创建账号»] },
    express .provider .effect .user [.«手机号用于验证及接收业务通知»] { required := [.«提交安全手机号»] },
    express .user .effect .provider [.«无法注册仅能浏览搜索»] { required := [.«拒绝提供注册资料»] }]

-- 一键 · 选择一键登录且用户同意时，平台对应的效果为用设备手机号快捷注册登录免密码动态验证码
def paragraph_1996 : Clause :=
  clause 1996 "2.1.2" "42af4fda47e1a7dd" [
    express .provider .effect .user [.«用设备手机号快捷注册登录免密码动态验证码»] { required := [.«选择一键登录», .«用户同意»] },
    express .user .permission .provider [.«选择其他注册登录方式»] { required := [.«不想一键登录»] }]

-- 关联 · 已注册所列第三方账号且另获单独同意时，平台可能从淘宝1688钉钉支付宝微博等取得头像昵称手机及提示资料
def paragraph_2150 : Clause :=
  clause 2150 "2.1.3" "648b96ee3c41ec02" [
    express .provider .possibility .user [.«从淘宝1688钉钉支付宝微博等取得头像昵称手机及提示资料»]
      { required := [.«已注册所列第三方账号», .«另获单独同意»] },
    express .provider .effect .user [.«绑定云账号并仍要求提供安全手机号»] { required := [.«用第三方账号快捷登录»] },
    express .provider .effect .user [.«另行提交号码作为安全手机»] { required := [.«安全手机与第三方绑定手机不同»] },
    express .provider .effect .user [.«同步注册及实名信息»] { required := [.«二〇一八年八月三十一日前经文列淘宝和支付宝账号登录»] },
    express .provider .duty .user [.«合法按约使用同步信息»] { required := [.«取得同步信息»] }] (needs := ["第三方约定"])

-- 实名 · 使用具体技术服务时，用户可能需提供真实身份信息
def paragraph_2551 : Clause :=
  clause 2551 "2.2.1" "04f7823bc296b08a" [
    express .user .possibility .provider [.«需提供真实身份信息»] { required := [.«使用具体技术服务»] },
    express .user .duty .provider [.«按身份选适当实名方式»] { required := [.«进行实名认证»] }]

-- 支付宝 · 选支付宝实名时，用户应先登录并绑定授权提交姓名证件等实名资料
def paragraph_2656 : Clause :=
  clause 2656 "2.2.1(1)" "7051f05d8e55b15b" [
    express .user .duty .provider [.«先登录并绑定授权提交姓名证件等实名资料»]
      { required := [.«选支付宝实名»] }] (sources := [2551])

-- 对公 · 选对公实名时，组织应提交企业名称信用代码执照图片银行账户等
def paragraph_2796 : Clause :=
  clause 2796 "2.2.1(2)" "178c61212cc49f50" [
    express .organization .duty .provider [.«提交企业名称信用代码执照图片银行账户等»] { required := [.«选对公实名»] },
    express .provider .duty .user [.«仅用所交信息作实名打款账号»] { required := [.«选对公实名»] }] (sources := [2551])

-- 核脸 · 分开检验禁止留存原料与只禁止留作未授权用途
def paragraph_2907 : Clause :=
  clause 2907 "2.2.1(3)" "bd2dea286347a51c" [
    express .user .duty .provider [.«按提示提供脸部特征证件双面照授权权威机构核验»] { required := [.«选人脸实名»] },
    express .provider .duty .user [.«仅用于核身并记录存储结果»] { required := [.«选人脸实名»] },
    express .provider .ban .user [.«存储实名敏感原料»]
      { required := [.«选人脸实名»] } (reading := .noRawStorage),
    express .provider .ban .user [.«存储实名敏感原料»]
      { required := [.«选人脸实名», .«用于其他未明确授权目的»] } (reading := .noOtherPurpose)] (sources := [2551])

-- 必要 · 双方对应的效果为证件及按方式所需支付宝银行或生物识别资料为实名所必需
def paragraph_3065 : Clause :=
  clause 3065 "2.2.1@3065" "2fb0949e0664862b" [
    express .parties .effect .provider [.«证件及按方式所需支付宝银行或生物识别资料为实名所必需»]]

-- 风险 · 敏感资料泄露或非法使用时，用户可能人格人身财产风险
def paragraph_3143 : Clause :=
  clause 3143 "2.2.1@3143" "3ab00bfb9f963394" [
    express .user .possibility .provider [.«人格人身财产风险»] { required := [.«敏感资料泄露或非法使用»] },
    express .user .advice .provider [.«审慎选择验证方式»],
    express .user .effect .provider [.«无法实名及获相应技术服务»] { required := [.«拒绝提供所需身份资料»] }]

-- 支付 · 完成订单支付时，用户应提供商品服务金额时间编号状态支付资料及反洗钱必要信息
def paragraph_3267 : Clause :=
  clause 3267 "2.2.2" "0ff3006e050147ce" [
    express .user .duty .provider [.«提供商品服务金额时间编号状态支付资料及反洗钱必要信息»] { required := [.«完成订单支付»] },
    express .provider .effect .user [.«为交易安全查询及客服等收集支付信息»] { required := [.«完成订单支付»] },
    express .user .effect .provider [.«无法获相应技术服务»] { required := [.«拒给交易必要信息»] }]

-- 发票 · 完成注册且已购买技术服务时，用户可请求要求开具寄送发票
def paragraph_3451 : Clause :=
  clause 3451 "2.2.3" "5f88e1c1a7ffae55" [
    express .user .claim .provider [.«要求开具寄送发票»] { required := [.«完成注册», .«已购买技术服务»] },
    express .user .duty .provider [.«提供姓名地址邮编手机»] { required := [.«选纸质发票»] },
    express .user .duty .provider [.«提供电子邮箱»] { required := [.«选电子发票»] },
    express .user .effect .provider [.«无法协助开具或寄送»] { required := [.«拒给开票必要信息»] }]

-- 助理 · 向云AI助理提问或要求云AI助理运维时，平台对应的效果为按账号权限提供咨询或辅助运维并依赖对话及业务数据
def paragraph_3607 : Clause :=
  clause 3607 "2.2.4" "757e9d9727be9b07" [
    express .provider .effect .user [.«按账号权限提供咨询或辅助运维并依赖对话及业务数据»]
      { alternatives := [.«向云AI助理提问», .«要求云AI助理运维»] },
    express .provider .effect .user [.«记录留存输入及业务相关数据优化助理»]
      { required := [.«使用云AI助理», .«输入已去标识化», .«保证无法识别到个人»] },
    express .provider .ban .user [.«额外收集可识别特定个人的字段»] { required := [.«使用云AI助理»] }]

-- 风险 · 官网或App服务期间时，平台可能用账号设备网络日志及合法分享信息进行风控核身安全处置
def paragraph_3939 : Clause :=
  clause 3939 "@3939" "2c074840f5bdfb6d" [
    express .provider .possibility .user [.«用账号设备网络日志及合法分享信息进行风控核身安全处置»]
      { required := [.«官网或App服务期间»] },
    express .user .effect .provider [.«无法提供本服务»] { required := [.«拒收所述安全必要信息»] }]

-- 设备 · 按安装使用授予具体权限时，平台对应的效果为接收记录硬件应用识别码网络传感器剪切板等设备资料
def paragraph_4233 : Clause :=
  clause 4233 "2.3.1" "3f3ad8038d31aae1" [
    express .provider .effect .user [.«接收记录硬件应用识别码网络传感器剪切板等设备资料»]
      { required := [.«按安装使用授予具体权限»] }] (sources := [3939])

-- 日志 · 使用客户端服务时，平台对应的效果为自动收存搜索IP运营商语言访问等网络日志
def paragraph_4463 : Clause :=
  clause 4463 "2.3.2" "899450eea4f9f5cc" [
    express .provider .effect .user [.«自动收存搜索IP运营商语言访问等网络日志»]
      { required := [.«使用客户端服务»] }] (sources := [3939])

-- 统计 · 平台可能据统计设计开发推广新产品服务、向公众或第三方分享统计信息
def paragraph_4578 : Clause :=
  clause 4578 "2.4" "46cc8957de6e3576" [
    express .provider .possibility .user [.«据统计设计开发推广新产品服务», .«向公众或第三方分享统计信息»],
    express .provider .effect .user [.«统计服务使用情况»],
    express .provider .ban .user [.«含任何身份识别信息»] { required := [.«分享统计信息»] }]

-- 补充 · 完成应用账号注册时，用户可在基本资料中补充信息
def paragraph_4718 : Clause :=
  clause 4718 "@4718" "4100c4e4a372f679" [
    express .user .permission .provider [.«在基本资料中补充信息»] { required := [.«完成应用账号注册»] }]

-- 背景 · 完成应用账号注册时，用户可填写身份类型单位行业业务等
def paragraph_4757 : Clause :=
  clause 4757 "2.5(1)" "5cedd04a2322c0f7" [
    express .user .permission .provider [.«填写身份类型单位行业业务等»] { required := [.«完成应用账号注册»] },
    express .provider .effect .user [.«单位名以实名信息为准»]
      { required := [.«已完成实名认证»] }] (sources := [4718])

-- 联络 · 完成应用账号注册时，用户可填写联系方式
def paragraph_4841 : Clause :=
  clause 4841 "2.5(2)" "7271b1e263745896" [
    express .user .permission .provider [.«填写联系方式»] { required := [.«完成应用账号注册»] },
    express .provider .effect .user [.«了解需求针对推广»] { required := [.«提供背景资料»] },
    express .provider .possibility .user [.«推广邮寄通知或沟通»] { required := [.«提供联系资料»] },
    express .user .possibility .provider [.«无法获得增值服务»] { required := [.«拒给补充资料»] },
    express .user .effect .provider [.«基本功能不受影响»] { required := [.«拒给补充资料»] }] (sources := [4718])

-- 客服 · 请求服务中心帮助时，用户应提交问题描述
def paragraph_5050 : Clause :=
  clause 5050 "@5050" "6336498ef9051351" [
    express .user .duty .provider [.«提交问题描述»] { required := [.«请求服务中心帮助»] },
    express .provider .effect .user [.«收集分析咨询报障排障过程以响应改进»] { required := [.«请求服务中心帮助»] },
    express .user .possibility .provider [.«无法得到相应支持»] { required := [.«拒给支持资料»] },
    express .user .effect .provider [.«App基本功能及其他产品不受影响»] { required := [.«拒给支持资料»] }]

-- 社区 · 用户可选择开发者社区服务
def paragraph_5241 : Clause :=
  clause 5241 "@5241" "467bf9dc72fb598d" [
    express .user .permission .provider [.«选择开发者社区服务»],
    express .user .duty .provider [.«体验前完成实名»] { required := [.«使用开发者社区»] }]

-- 资料 · 使用开发者社区时，用户可调整社区头像昵称简介或使用默认信息
def paragraph_5394 : Clause :=
  clause 5394 "2.7.1" "f98f9a7358dfd5cb" [
    express .user .permission .provider [.«调整社区头像昵称简介或使用默认信息»]
      { required := [.«使用开发者社区»] }] (sources := [5241])

-- 互动 · 使用开发者社区时，用户可发表技术观点及互动
def paragraph_5463 : Clause :=
  clause 5463 "2.7.2" "98edc344cf5eb8a8" [
    express .user .permission .provider [.«发表技术观点及互动»] { required := [.«使用开发者社区»] },
    express .provider .effect .user [.«收集上传发布形成信息»] { required := [.«社区发表或互动»] },
    express .provider .power .user [.«展示昵称头像和发布内容»]
      { required := [.«社区发表或互动»] }] (sources := [5241])

-- 比赛 · 参与社区活动比赛或领取社区奖励时，平台可能收集必要信息
def paragraph_5570 : Clause :=
  clause 5570 "2.7.3" "36170b1366c740ff" [
    express .provider .possibility .user [.«收集必要信息»] { alternatives := [.«参与社区活动比赛», .«领取社区奖励»] },
    express .provider .duty .user [.«单独告知目的并取得授权»]
      { required := [.«收集社区活动比赛奖励信息»] }] (sources := [5241])

-- 公开 · 用户被建议谨慎对待提供上传发布内容
def paragraph_5651 : Clause :=
  clause 5651 "2.7.3@5651" "302ac7bcdd0f7fd1" [
    express .user .advice .provider [.«谨慎对待提供上传发布内容»],
    express .user .possibility .provider [.«泄露敏感资料»] { required := [.«主动提供上传或发布内容»] },
    express .external .possibility .provider [.«他人收集使用公开个资»] { required := [.«公开发布或回应含个人信息»] },
    express .user .permission .provider [.«联系平台»] { required := [.«发现他人不当收集使用»] }]

-- 权限 · 使用阿里云App时，平台可能通过系统权限收用附加功能相关信息
def paragraph_5870 : Clause :=
  clause 5870 "@5870" "cff84358f17231c8" [
    express .provider .possibility .user [.«通过系统权限收用附加功能相关信息»] { required := [.«使用阿里云App»] },
    express .user .effect .provider [.«App基本功能不受影响»] { required := [.«拒开相关权限»] },
    express .user .possibility .provider [.«无法获得额外体验»] { required := [.«拒开相关权限»] }]

-- 说明 · 用户可查看应用权限申请与使用情况说明
def paragraph_6011 : Clause :=
  clause 6011 "@6011" "b814eeb46d99a6ec" [
    express .user .permission .provider [.«查看应用权限申请与使用情况说明»]] (needs := ["应用权限申请与使用情况说明"])

-- 关闭 · 用户可设备或客户端逐项查看随时开关权限
def paragraph_6034 : Clause :=
  clause 6034 "@6034" "30d2a1daa2311e38" [
    express .user .permission .provider [.«设备或客户端逐项查看随时开关权限»],
    express .user .effect .provider [.«授权相应服务收用相关信息»] { required := [.«开启权限»] },
    express .user .effect .provider [.«撤回授权不影响此前收用»] { required := [.«关闭对应权限»] },
    express .provider .ban .user [.«继续基于对应权限收用»] { required := [.«关闭对应权限»] },
    express .provider .effect .user [.«无法提供对应服务»] { required := [.«关闭对应权限»] }]

-- 调研 · 平台可能通过所留信息联系调研或服务沟通
def paragraph_6262 : Clause :=
  clause 6262 "2.9.1" "3fd5345bced40a95" [
    express .provider .possibility .user [.«通过所留信息联系调研或服务沟通»],
    express .user .permission .provider [.«电话拒绝或邮件退订或拒填问卷»] { required := [.«不想参与沟通调研»] },
    express .user .permission .provider [.«短信回复或按指引退订商业电子信息»] { required := [.«不想接收商业电子信息»] }]

-- 画像 · 使用阿里云网站时，平台可能跨服务合并建模画像推送信息广告
def paragraph_6442 : Clause :=
  clause 6442 "2.9.2" "47a85a6ab010ab00" [
    express .provider .possibility .user [.«跨服务合并建模画像推送信息广告»] { required := [.«使用阿里云网站»] },
    express .provider .duty .user [.«提供非个性化展示»] { required := [.«使用阿里云网站»] }]

-- 广告 · 平台可能短信或电话发送商业等信息
def paragraph_6627 : Clause :=
  clause 6627 "2.9.3" "4b7c9510686562ac" [
    express .provider .possibility .user [.«短信或电话发送商业等信息»],
    express .provider .possibility .user [.«合理频次弹窗推送»] { required := [.«使用阿里云网站»] },
    express .provider .effect .user [.«目前App不提供定向推送»],
    express .user .permission .provider [.«短信邮件或客服退订关闭»] { required := [.«不愿接收商业等信息»] },
    express .user .permission .provider [.«跳过或关闭弹窗»] { required := [.«希望关闭弹窗»] }]

-- 插件 · 开启云资源监控插件时，用户可桌面管理监测云资源
def paragraph_6867 : Clause :=
  clause 6867 "2.9.4" "66c7804769494535" [
    express .user .permission .provider [.«桌面管理监测云资源»] { required := [.«开启云资源监控插件»] },
    express .provider .ban .user [.«额外收集可识别特定个人的字段»] { required := [.«开启云资源监控插件»] },
    express .provider .effect .user [.«在刷新必要合理限度自启动»] { required := [.«开启云资源监控插件»] }]

-- 来源 · 法律允许且用户授权时，平台可能从关联公司伙伴接收个人等信息优化服务
def paragraph_7005 : Clause :=
  clause 7005 "2.10" "784d05afa067473c" [
    express .provider .possibility .user [.«从关联公司伙伴接收个人等信息优化服务»] { required := [.«法律允许», .«用户授权»] },
    express .provider .effect .user [.«收集他方共享的本人信息»] { required := [.«第三方使用服务提供相关信息»] }]

-- 例外 · 下列仅据适用法免除收集使用授权同意要求
def paragraph_7159 : Clause :=
  clause 7159 "2.11" "9189d100762195d0" [] (reason := "下列仅据适用法免除收集使用授权同意要求")

-- 公益 · 适用法允许，涉及国家安全利益或涉及社会公共利益时，平台无须收用个资取得授权同意
def paragraph_7212 : Clause :=
  clause 7212 "2.11.1" "b41b088d182d25d3" [
    express .provider .noDuty .user [.«收用个资取得授权同意»]
      { required := [.«适用法允许»],
        alternatives := [.«涉及国家安全利益», .«涉及社会公共利益»] }] (sources := [7159])

-- 责任 · 适用法允许，履行法定职责义务必需或响应政府指示必需时，平台无须收用个资取得授权同意
def paragraph_7239 : Clause :=
  clause 7239 "2.11.2" "4a308b7bb4757b5d" [
    express .provider .noDuty .user [.«收用个资取得授权同意»]
      { required := [.«适用法允许»],
        alternatives := [.«履行法定职责义务必需», .«响应政府指示必需»] }] (sources := [7159])

-- 合同 · 适用法允许且签订履行本人为一方的协议或书面文件必需时，平台无须收用个资取得授权同意
def paragraph_7279 : Clause :=
  clause 7279 "2.11.3" "81996a6949085314" [
    express .provider .noDuty .user [.«收用个资取得授权同意»]
      { required := [.«适用法允许», .«签订履行本人为一方的协议或书面文件必需»] }] (sources := [7159])

-- 紧急 · 适用法允许，应对突发公共卫生事件或紧急保护生命健康财产必需时，平台无须收用个资取得授权同意
def paragraph_7314 : Clause :=
  clause 7314 "2.11.4" "14d1ad352b46219b" [
    express .provider .noDuty .user [.«收用个资取得授权同意»]
      { required := [.«适用法允许»],
        alternatives := [.«应对突发公共卫生事件», .«紧急保护生命健康财产必需»] }] (sources := [7159])

-- 自公 · 适用法允许且合理范围处理且本人自行向社会公开时，平台无须收用个资取得授权同意
def paragraph_7363 : Clause :=
  clause 7363 "2.11.5" "8900fb53b7465953" [
    express .provider .noDuty .user [.«收用个资取得授权同意»]
      { required := [.«适用法允许», .«合理范围处理», .«本人自行向社会公开»] }] (sources := [7159])

-- 公源 · 适用法允许且合理范围处理且从合法公开信息收集时，平台无须收用个资取得授权同意
def paragraph_7397 : Clause :=
  clause 7397 "2.11.6" "44133e07a252b585" [
    express .provider .noDuty .user [.«收用个资取得授权同意»]
      { required := [.«适用法允许», .«合理范围处理», .«从合法公开信息收集»] }] (sources := [7159])

-- 法定 · 法律法规规定的其他免同意情形时，平台无须收用个资取得授权同意
def paragraph_7456 : Clause :=
  clause 7456 "2.11.7" "3d76f41e05462e9c" [
    express .provider .noDuty .user [.«收用个资取得授权同意»]
      { required := [.«法律法规规定的其他免同意情形»] }] (sources := [7159])

-- 新增 · 新功能服务未列明且收集用户信息时，平台应另说明收集内容范围目的以征同意
def paragraph_7477 : Clause :=
  clause 7477 "2.12" "d2b5a4d2692d5df6" [
    express .provider .duty .user [.«另说明收集内容范围目的以征同意»] { required := [.«新功能服务未列明», .«收集用户信息»] }]

-- 合作 · 服务商提供模块或功能时，平台可能与伙伴共享部分个资改进体验
def paragraph_7619 : Clause :=
  clause 7619 "@7619" "859f67ec31644c47" [
    express .provider .possibility .user [.«与伙伴共享部分个资改进体验»] { required := [.«服务商提供模块或功能»] }]

-- 最少 · 与服务伙伴合作时，平台应满足合法基础正当目的及最小范围
def paragraph_7712 : Clause :=
  clause 7712 "三(1)" "4a8403b2aed38655" [
    express .provider .duty .user [.«满足合法基础正当目的及最小范围»]
      { required := [.«与服务伙伴合作»] }] (sources := [7619])

-- 决定 · 与服务伙伴合作时，平台应充分尊重用户知情决定权
def paragraph_7764 : Clause :=
  clause 7764 "三(2)" "4076e807b5cc66f9" [
    express .provider .duty .user [.«充分尊重用户知情决定权»] { required := [.«与服务伙伴合作»] }] (sources := [7619])

-- 安全 · 与服务伙伴合作时，平台应采取必要安全措施评估目的与能力并要求遵约
def paragraph_7814 : Clause :=
  clause 7814 "三(3)" "217b343f3f5e051d" [
    express .provider .duty .user [.«采取必要安全措施评估目的与能力并要求遵约»]
      { required := [.«与服务伙伴合作»] }] (sources := [7619])
    (needs := ["合作协议"])

-- 委托 · 声明目的合法正当必要特定明确且代供服务或履职时，平台可能委托授权伙伴处理
def paragraph_7913 : Clause :=
  clause 7913 "@7913" "64daac40998a0e67" [
    express .provider .possibility .user [.«委托授权伙伴处理»]
      { required := [.«声明目的合法正当必要特定明确», .«代供服务或履职»] },
    express .provider .duty .user [.«限制伙伴接触范围并约束不得超范围使用»] { required := [.«委托处理»] },
    express .external .ban .provider [.«超出职责需要接触资料»] { required := [.«接受委托»] },
    express .external .duty .user [.«另征同意»] { required := [.«伙伴使用超出委托范围»] }]

-- 广告 · 广告分析授权合作时，平台对应的效果为按行业安全技术委托处理投放覆盖及效果信息
def paragraph_8111 : Clause :=
  clause 8111 "3.1.1" "583e61373087d94a" [
    express .provider .effect .user [.«按行业安全技术委托处理投放覆盖及效果信息»] { required := [.«广告分析授权合作»] },
    express .provider .ban .user [.«委托处理个人身份信息»] { required := [.«广告分析授权合作»] }] (sources := [7913])

-- 供应 · 伙伴支持业务时，平台对应的效果为委托咨询分析营销技术等支持方处理
def paragraph_8205 : Clause :=
  clause 8205 "3.1.2" "cf5e242393d331e2" [
    express .provider .effect .user [.«委托咨询分析营销技术等支持方处理»]
      { required := [.«伙伴支持业务»] }] (sources := [7913])

-- 支付 · 完成订单支付时，平台对应的效果为向授权支付方提供账号订单付款账户及必要资料
def paragraph_8291 : Clause :=
  clause 8291 "3.1.3" "0f916e0b1cd0c099" [
    express .provider .effect .user [.«向授权支付方提供账号订单付款账户及必要资料»]
      { required := [.«完成订单支付»] }] (sources := [7913])

-- 共享 · 排除获明确同意或履行法定义务必要共享或本人合同订立履行必要共享时，平台不得向其他组织和个人共享用户信息
def paragraph_8380 : Clause :=
  clause 8380 "@8380" "70f804e2a9da1a01" [
    express .provider .ban .user [.«向其他组织和个人共享用户信息»]
      { excluded := [.«获明确同意», .«履行法定义务必要共享», .«本人合同订立履行必要共享»] }]

-- 明示 · 获明确同意时，平台对应的效果为向其他方共享信息
def paragraph_8414 : Clause :=
  clause 8414 "3.2.1" "e69c9e33d6b0d10e" [
    express .provider .effect .user [.«向其他方共享信息»] { required := [.«获明确同意»] }] (sources := [8380])

-- 依法 · 履行法定义务必要共享，法规规定或诉讼仲裁需要或行政司法依法要求时，平台可能向其他方共享信息
def paragraph_8463 : Clause :=
  clause 8463 "3.2.2" "887ae59467af76af" [
    express .provider .possibility .user [.«向其他方共享信息»]
      { required := [.«履行法定义务必要共享»],
        alternatives := [.«法规规定», .«诉讼仲裁需要», .«行政司法依法要求»] }] (sources := [8380])

-- 订约 · 本人合同订立履行必要共享时，平台对应的效果为共享原则例外
def paragraph_8540 : Clause :=
  clause 8540 "3.2.3" "e4f1247e433eae64" [
    express .provider .effect .user [.«共享原则例外»] { required := [.«本人合同订立履行必要共享»] },
    express .provider .power .user [.«决定向交易方提供账号联系银行等必要信息»]
      { required := [.«云市场交易», .«交易方已全部或部分履行», .«提出合理披露请求», .«订约履约必要»] }] (sources := [8380])

-- 嵌入 · 阿里云App时，平台对应的效果为嵌入授权伙伴SDK等
def paragraph_8714 : Clause :=
  clause 8714 "3.3.1" "ed05a1022dcf1f38" [
    express .provider .effect .user [.«嵌入授权伙伴SDK等»] { required := [.«阿里云App»] },
    express .external .possibility .user [.«采集设备系统存储识别码网络日志等»]
      { required := [.«嵌入伙伴SDK等»] }]
    (needs := ["第三方SDK收集使用信息说明"])

-- 保障 · 伙伴应用获取相关信息时，平台应严格检测伙伴接口及SDK并约定数据保护措施要求依约处理
def paragraph_8922 : Clause :=
  clause 8922 "3.3.2" "a0de511102fb47e6" [
    express .provider .duty .user [.«严格检测伙伴接口及SDK并约定数据保护措施要求依约处理»] { required := [.«伙伴应用获取相关信息»] }]

-- 小程序 · App使用小程序时，平台对应的效果为为对接等向开发者或技术方获取设备操作日志等必要资料
def paragraph_9038 : Clause :=
  clause 9038 "3.3.3" "77a9ebb47e22de62" [
    express .provider .effect .user [.«为对接等向开发者或技术方获取设备操作日志等必要资料»] { required := [.«App使用小程序»] },
    express .parties .effect .provider [.«适用开发者及技术方隐私文件»] { required := [.«通过平台使用小程序»] },
    express .user .advice .provider [.«接受前理解协议»]
      { required := [.«通过平台使用小程序»] }]
    (needs := ["小程序开发者及技术方政策"])

-- 协议 · 共享用户信息时，平台应签署严格保密和信息保护约定并要求按说明政策及安全措施处理
def paragraph_9221 : Clause :=
  clause 9221 "3.3.4" "32b4ec1da5be6feb" [
    express .provider .duty .user [.«签署严格保密和信息保护约定并要求按说明政策及安全措施处理»] { required := [.«共享用户信息»] }]

-- 变动 · 合并收购清算涉及转让时，平台应要求新持有方继续受政策约束
def paragraph_9320 : Clause :=
  clause 9320 "@9320" "83ff4844b9d0b558" [
    express .provider .duty .user [.«要求新持有方继续受政策约束»] { required := [.«合并收购清算涉及转让»] },
    express .provider .duty .user [.«要求重新征得授权同意»]
      { required := [.«合并收购清算涉及转让»],
        excluded := [.«新持有方继续受本政策约束»] },
    express .provider .duty .user [.«依法删除数据»] { required := [.«破产», .«无承接方»] }]

-- 披露 · 引文另指4.2公开信息，不据此把所有业务数据视为公开
def paragraph_9500 : Clause :=
  clause 9500 "@9500" "17ae1041630f3c8c" [
    express .provider .ban .user [.«公开披露用户信息»]
      { excluded := [.«充分同意», .«用户主动选择», .«有依据保护用户或公众人身财产安全»] }]

-- 同意 · 充分同意或用户主动选择时，平台可能公开披露用户信息
def paragraph_9537 : Clause :=
  clause 9537 "3.5.1" "91863f472e54a861" [
    express .provider .possibility .user [.«公开披露用户信息»]
      { alternatives := [.«充分同意», .«用户主动选择»] }] (sources := [9500])

-- 保护 · 保护用户或公众人身财产安全，依据适用法律或依据平台协议规则时，平台可能公开披露用户信息
def paragraph_9579 : Clause :=
  clause 9579 "3.5.2" "5976757bcb5d05dd" [
    express .provider .possibility .user [.«公开披露用户信息»]
      { required := [.«保护用户或公众人身财产安全»],
        alternatives := [.«依据适用法律», .«依据平台协议规则»] },
    express .provider .possibility .user [.«披露店铺主体及处罚情况»]
      { required := [.«云市场服务商销售假货或盗版», .«有依据保护用户或公众人身财产安全»] }] (sources := [9500])
    (needs := ["平台相关协议规则"])

-- 例外 · 下列对外提供免事先授权同意，与收用情形分列
def paragraph_9725 : Clause :=
  clause 9725 "@9725" "e2423467c025be8d" [] (reason := "下列对外提供免事先授权同意，与收用情形分列")

-- 安全 · 国家安全相关或国防安全相关时，平台无须对外提供前获授权同意
def paragraph_9753 : Clause :=
  clause 9753 "3.6.1" "b0aaf4a3d51564c2" [
    express .provider .noDuty .user [.«对外提供前获授权同意»]
      { alternatives := [.«国家安全相关», .«国防安全相关»] }] (sources := [9725])

-- 公益 · 公共安全相关或公共卫生相关或重大公共利益相关时，平台无须对外提供前获授权同意
def paragraph_9775 : Clause :=
  clause 9775 "3.6.2" "23af15c944caf4bd" [
    express .provider .noDuty .user [.«对外提供前获授权同意»]
      { alternatives := [.«公共安全相关», .«公共卫生相关», .«重大公共利益相关»] }] (sources := [9725])

-- 刑事 · 刑事侦诉审判执行等相关时，平台无须对外提供前获授权同意
def paragraph_9804 : Clause :=
  clause 9804 "3.6.3" "2f2c37038ee1c0eb" [
    express .provider .noDuty .user [.«对外提供前获授权同意»]
      { required := [.«刑事侦诉审判执行等相关»] }] (sources := [9725])

-- 权益 · 维护本人或他人生命财产等重大合法权益且很难取得本人同意时，平台无须对外提供前获授权同意
def paragraph_9833 : Clause :=
  clause 9833 "3.6.4" "5d0a141b692fede0" [
    express .provider .noDuty .user [.«对外提供前获授权同意»]
      { required := [.«维护本人或他人生命财产等重大合法权益», .«很难取得本人同意»] }] (sources := [9725])

-- 自公 · 本人自行向社会公开时，平台无须对外提供前获授权同意
def paragraph_9876 : Clause :=
  clause 9876 "3.6.5" "09f95729f2c48b01" [
    express .provider .noDuty .user [.«对外提供前获授权同意»]
      { required := [.«本人自行向社会公开»] }] (sources := [9725])

-- 公源 · 从合法公开信息收集时，平台无须对外提供前获授权同意
def paragraph_9900 : Clause :=
  clause 9900 "3.6.6" "8621dd6f5b56b855" [
    express .provider .noDuty .user [.«对外提供前获授权同意»]
      { required := [.«从合法公开信息收集»] }] (sources := [9725])

-- 法定 · 履行法定职责义务必需或响应政府指示必需时，平台无须对外提供前获授权同意
def paragraph_9946 : Clause :=
  clause 9946 "3.6.7" "ecf4f4c72be90b70" [
    express .provider .noDuty .user [.«对外提供前获授权同意»]
      { alternatives := [.«履行法定职责义务必需», .«响应政府指示必需»] }] (sources := [9725])

-- 分类 · 业务数据及公开信息与用户信息分别处理
def paragraph_9999 : Clause :=
  clause 9999 "@9999" "2089304e178b927f" [] (reason := "业务数据及公开信息与用户信息分别处理")

-- 控制 · 经云服务生成加工存储上传下载分发等处理时，用户对应的效果为用户完全控制业务数据
def paragraph_10048 : Clause :=
  clause 10048 "4.1.1" "62627af0bd397a0a" [
    express .user .effect .provider [.«用户完全控制业务数据»] { required := [.«经云服务生成加工存储上传下载分发等处理»] },
    express .provider .duty .user [.«严格依指示处理业务数据»] { required := [.«处理业务数据»] },
    express .provider .ban .user [.«未授权使用披露业务数据»]
      { required := [.«处理业务数据»],
        excluded := [.«协商一致», .«执行明确法规要求»] }] (sources := [9999])

-- 来源 · 用户承担的责任为业务数据来源内容责任
def paragraph_10204 : Clause :=
  clause 10204 "4.1.2" "987fc2ef6fee956f" [
    express .user .liability .provider [.«业务数据来源内容责任»],
    express .user .advice .provider [.«审慎判断来源内容合法性»],
    express .user .liability .provider [.«违规内容全部后果责任»]
      { required := [.«业务数据内容违反法律法规部门规章或政策»] }] (sources := [9999])

-- 存放 · 存储业务数据时，平台应按协商一致在选定数据中心存放业务数据
def paragraph_10299 : Clause :=
  clause 10299 "4.1.3" "6ebf84d94e2f9d01" [
    express .provider .duty .user [.«按协商一致在选定数据中心存放业务数据»] { required := [.«存储业务数据»] },
    express .provider .duty .user [.«依法保护所存数据»] { required := [.«数据存于云数据中心»] }] (sources := [9999])

-- 公开 · 用户公开分享的信息时，任何人对应的效果为无论是否用云均可查看访问
def paragraph_10389 : Clause :=
  clause 10389 "4.2.1" "1b748f3c8c5139d2" [
    express .anyone .effect .provider [.«无论是否用云均可查看访问»]
      { required := [.«用户公开分享的信息»] }] (sources := [9999])

-- 必公 · 使用云服务时，用户可能存在必须公开的信息
def paragraph_10462 : Clause :=
  clause 10462 "4.2.2" "c4f4fb84ca2128d3" [
    express .user .possibility .provider [.«存在必须公开的信息»] { required := [.«使用云服务»] },
    express .user .effect .provider [.«需公开信用评价»] { required := [.«云市场交易»] },
    express .user .duty .provider [.«依法依规则公开经营者相关信息»]
      { required := [.«云市场卖家»] }]
    (needs := ["云市场规则"])

-- 交易 · 云市场交易时，用户对应的效果为不可避免向交易对方或潜在对方披露个人信息
def paragraph_10590 : Clause :=
  clause 10590 "4.2.3" "1f5c548f93940b74" [
    express .user .effect .provider [.«不可避免向交易对方或潜在对方披露个人信息»] { required := [.«云市场交易»] },
    express .user .advice .provider [.«妥善保护仅必要时提供个人信息»],
    express .user .permission .provider [.«自主选择接收联系交流分享内容的第三方»] { required := [.«通过服务交流交易分享»] },
    express .user .duty .provider [.«立即联络客服»] { required := [.«发现个人信息泄露»] }]

-- 资料 · 登录阿里云网站时，用户可网站账号中心查询变更删除基本及联系信息
def paragraph_10858 : Clause :=
  clause 10858 "5.1.1" "72a1e80927925dbb" [
    express .user .permission .provider [.«网站账号中心查询变更删除基本及联系信息»] { required := [.«登录阿里云网站»] }]

-- 资料 · 登录阿里云App时，用户可App账号与安全查询变更删除基本及联系信息
def paragraph_10937 : Clause :=
  clause 10937 "5.1.2" "f3fd310f01927922" [
    express .user .permission .provider [.«App账号与安全查询变更删除基本及联系信息»] { required := [.«登录阿里云App»] }]

-- 实名 · 需要变更云账号实名认证信息时，用户应通过工单电话等联系并按文档操作
def paragraph_11016 : Clause :=
  clause 11016 "5.1.3" "c99af036f76ec0ac" [
    express .user .duty .provider [.«通过工单电话等联系并按文档操作»] { required := [.«需要变更云账号实名认证信息»] },
    express .user .duty .provider [.«到原账号注册网站变更»]
      { required := [.«需要变更经淘宝或支付宝提交的实名信息»] }]
    (needs := ["操作文档"])

-- 复制 · 列出本人信息查询及复制入口
def paragraph_11129 : Clause :=
  clause 11129 "@11129" "52fd8ba5e4739237" [] (reason := "列出本人信息查询及复制入口")

-- 自助 · 用户可经第五章第一条路径查询后复制个资
def paragraph_11146 : Clause :=
  clause 11146 "5.2.1" "84b04e5dab3f87d4" [
    express .user .permission .provider [.«经第五章第一条路径查询后复制个资»]] (sources := [11129])

-- 协助 · 用户可服务中心客服或热线联系查询后复制平台内个资
def paragraph_11183 : Clause :=
  clause 11183 "5.2.2" "cbd1eff987af29f6" [
    express .user .permission .provider [.«服务中心客服或热线联系查询后复制平台内个资»]] (sources := [11129])

-- 删除 · 用户可经第五章第一条路径删除部分信息、申请注销账户以删除全部信息
def paragraph_11259 : Clause :=
  clause 11259 "5.3.1" "f027e13fe338dd85" [
    express .user .permission .provider [.«经第五章第一条路径删除部分信息», .«申请注销账户以删除全部信息»]]
    (needs := ["账号注销协议@ACLC"])

-- 请求 · 下列经服务中心客服或热线申请删除
def paragraph_11316 : Clause :=
  clause 11316 "5.3.2" "bde8bf74b0b2e5fe" [] (reason := "下列经服务中心客服或热线申请删除")

-- 违法 · 处理违法违规时，用户可联系客服或热线请求删除
def paragraph_11387 : Clause :=
  clause 11387 "5.3.2(1)" "a2fe132028ce12ab" [
    express .user .permission .provider [.«联系客服或热线请求删除»]
      { required := [.«处理违法违规»] }] (sources := [11316])

-- 同意 · 已收集使用用户信息，排除获明确同意时，用户可联系客服或热线请求删除
def paragraph_11411 : Clause :=
  clause 11411 "5.3.2(2)" "1fca490e233f74b9" [
    express .user .permission .provider [.«联系客服或热线请求删除»]
      { required := [.«已收集使用用户信息»],
        excluded := [.«获明确同意»] }] (sources := [11316])

-- 违约 · 处理严重违约时，用户可联系客服或热线请求删除
def paragraph_11442 : Clause :=
  clause 11442 "5.3.2(3)" "b96085ba49fe5784" [
    express .user .permission .provider [.«联系客服或热线请求删除»]
      { required := [.«处理严重违约»] }] (sources := [11316])

-- 备份 · 本人或平台协助删除后且适用法和技术限制时，平台可能不能立即从备份系统删除
def paragraph_11470 : Clause :=
  clause 11470 "5.3.3" "451a76c1c63dba0e" [
    express .provider .possibility .user [.«不能立即从备份系统删除»]
      { required := [.«本人或平台协助删除后», .«适用法和技术限制»] },
    express .provider .duty .user [.«安全存储并限制进一步处理»]
      { required := [.«本人或平台协助删除后», .«备份尚在»],
        excluded := [.«可以清除备份», .«可实现匿名化»] }]

-- 授权 · 登录阿里云网站时，用户可网站账号中心改变或收回授权范围
def paragraph_11590 : Clause :=
  clause 11590 "5.4.1" "900c6f26199cc58b" [
    express .user .permission .provider [.«网站账号中心改变或收回授权范围»] { required := [.«登录阿里云网站»] }]

-- 授权 · 登录阿里云App时，用户可App系统权限管理改变或收回授权范围
def paragraph_11652 : Clause :=
  clause 11652 "5.4.2" "d71a2da98b521341" [
    express .user .permission .provider [.«App系统权限管理改变或收回授权范围»] { required := [.«登录阿里云App»] }]

-- 修改 · 无法直接设置授权时，用户可服务中心客服或热线修改授权
def paragraph_11720 : Clause :=
  clause 11720 "5.4.3" "4d5926b87cf4319f" [
    express .user .permission .provider [.«服务中心客服或热线修改授权»] { required := [.«无法直接设置授权»] },
    express .provider .possibility .user [.«无法响应授权修改请求»]
      { alternatives := [.«基本功能必要信息», .«履行法定义务必要信息», .«其他部分类型»] }]

-- 撤回 · 已撤回同意时，平台不得继续处理相应个资
def paragraph_11869 : Clause :=
  clause 11869 "5.4.4" "f469dba08c52428d" [
    express .provider .ban .user [.«继续处理相应个资»] { required := [.«已撤回同意»] },
    express .user .effect .provider [.«既往获授权处理不受影响»] { required := [.«已撤回同意»] }]

-- 注销 · 登录阿里云网站时，用户可网站安全设置申请注销
def paragraph_11947 : Clause :=
  clause 11947 "5.5.1" "5227a5cf59a7ab78" [
    express .user .permission .provider [.«网站安全设置申请注销»]
      { required := [.«登录阿里云网站»] }]
    (needs := ["账号注销协议@ACLC"])

-- 注销 · 登录阿里云App时，用户可App账号与安全申请注销
def paragraph_12006 : Clause :=
  clause 12006 "5.5.2" "5a07914c6849fc11" [
    express .user .permission .provider [.«App账号与安全申请注销»]
      { required := [.«登录阿里云App»] }]
    (needs := ["账号注销协议@ACLC"])

-- 后果 · 主动注销完成，排除法律法规另规或行业监管规则另规时，平台应停供并删除或匿名化个人信息
def paragraph_12058 : Clause :=
  clause 12058 "5.5.3" "56d0ae94c3acbb0b" [
    express .provider .duty .user [.«停供并删除或匿名化个人信息»]
      { required := [.«主动注销完成»],
        excluded := [.«法律法规另规», .«行业监管规则另规»] }]

-- 验证 · 行使信息权利时，用户可能需要书面请求或其他身份证明
def paragraph_12147 : Clause :=
  clause 12147 "5.6.1" "f95abecd9c3d7937" [
    express .user .possibility .provider [.«需要书面请求或其他身份证明»] { required := [.«行使信息权利»] },
    express .provider .possibility .user [.«先核身再处理»] { required := [.«行使信息权利»] }]

-- 收费 · 分别检验多次重复与超出合理限度须并存或任选，拒绝另看条件
def paragraph_12213 : Clause :=
  clause 12213 "5.6.2" "3f59556679410f10" [
    express .provider .effect .user [.«合理请求原则免费»] { required := [.«合理请求»] },
    express .provider .power .user [.«酌情收费»]
      { required := [.«多次重复», .«超出合理限度»] } (reading := .repeatedExcess),
    express .provider .power .user [.«酌情收费»]
      { alternatives := [.«多次重复», .«超出合理限度»] } (reading := .repeatedOrExcess),
    express .provider .possibility .user [.«拒绝请求»]
      { alternatives := [.«信息与身份无直接关联», .«无合理理由重复申请», .«过多技术手段», .«他人合法权益风险», .«不切实际»] }]

-- 近亲 · 近亲属且符合法律要求且平台已核实身份，排除本人另有安排时，第三方可行使查阅更正删除复制等权利
def paragraph_12363 : Clause :=
  clause 12363 "5.7" "adc0d7be84c10c51" [
    express .external .permission .provider [.«行使查阅更正删除复制等权利»]
      { required := [.«近亲属», .«符合法律要求», .«平台已核实身份»],
        excluded := [.«本人另有安排»] }]

-- 不应答 · 下列事项授权不响应，未规定一定驳回
def paragraph_12454 : Clause :=
  clause 12454 "@12454" "d748fb4612d64fff" [] (reason := "下列事项授权不响应，未规定一定驳回")

-- 义务 · 与履行法定义务有关时，平台有权不响应行权请求
def paragraph_12477 : Clause :=
  clause 12477 "5.8.1" "4b33f5d4fbc2625e" [
    express .provider .power .user [.«不响应行权请求»] { required := [.«与履行法定义务有关»] }] (sources := [12454])

-- 国家 · 国家安全直接相关或国防安全直接相关时，平台有权不响应行权请求
def paragraph_12503 : Clause :=
  clause 12503 "5.8.2" "4b091e17f3b85f1d" [
    express .provider .power .user [.«不响应行权请求»]
      { alternatives := [.«国家安全直接相关», .«国防安全直接相关»] }] (sources := [12454])

-- 公益 · 公共安全直接相关或公共卫生直接相关或重大公共利益直接相关时，平台有权不响应行权请求
def paragraph_12527 : Clause :=
  clause 12527 "5.8.3" "6aafc9c5ef9bf084" [
    express .provider .power .user [.«不响应行权请求»]
      { alternatives := [.«公共安全直接相关», .«公共卫生直接相关», .«重大公共利益直接相关»] }] (sources := [12454])

-- 刑事 · 刑事侦诉审判执行等直接相关时，平台有权不响应行权请求
def paragraph_12558 : Clause :=
  clause 12558 "5.8.4" "d02e79196f49895e" [
    express .provider .power .user [.«不响应行权请求»]
      { required := [.«刑事侦诉审判执行等直接相关»] }] (sources := [12454])

-- 滥用 · 有充分证据，本人或其他主体主观恶意或本人或其他主体滥用权利时，平台有权不响应行权请求
def paragraph_12589 : Clause :=
  clause 12589 "5.8.5" "72c904a892c46712" [
    express .provider .power .user [.«不响应行权请求»]
      { required := [.«有充分证据»],
        alternatives := [.«本人或其他主体主观恶意», .«本人或其他主体滥用权利»] }] (sources := [12454])

-- 紧急 · 维护本人或其他主体生命财产等重大合法权益且很难取得本人授权同意时，平台有权不响应行权请求
def paragraph_12629 : Clause :=
  clause 12629 "5.8.6" "51637405546f77b2" [
    express .provider .power .user [.«不响应行权请求»]
      { required := [.«维护本人或其他主体生命财产等重大合法权益», .«很难取得本人授权同意»] }] (sources := [12454])

-- 损害 · 响应将严重损害本人他人或组织合法权益时，平台有权不响应行权请求
def paragraph_12678 : Clause :=
  clause 12678 "5.8.7" "8dce4ba3c034dfeb" [
    express .provider .power .user [.«不响应行权请求»]
      { required := [.«响应将严重损害本人他人或组织合法权益»] }] (sources := [12454])

-- 秘密 · 涉及商业秘密时，平台有权不响应行权请求
def paragraph_12730 : Clause :=
  clause 12730 "5.8.8" "2f5c2f505df73f0e" [
    express .provider .power .user [.«不响应行权请求»] { required := [.«涉及商业秘密»] }] (sources := [12454])

-- 跟踪 · 平台对应的效果为为运行及访问在移动设备存Cookie且仅可读自有Cookie
def paragraph_12768 : Clause :=
  clause 12768 "6.1" "7b78c3c7534bcfd2" [
    express .provider .effect .user [.«为运行及访问在移动设备存Cookie且仅可读自有Cookie»]]

-- 管理 · 用户可管理或清除Cookie
def paragraph_12876 : Clause :=
  clause 12876 "6.2" "6107e898161d53b9" [
    express .user .permission .provider [.«管理或清除Cookie»],
    express .user .effect .provider [.«每次访问需更改设置»] { required := [.«阻止Cookie»] }]

-- 像素 · 平台对应的效果为App使用信标像素标签等并可通过邮件像素获知打开情况
def paragraph_13015 : Clause :=
  clause 13015 "6.3" "6e24e4fc6aeaeb21" [
    express .provider .effect .user [.«App使用信标像素标签等并可通过邮件像素获知打开情况»],
    express .user .permission .provider [.«随时退出邮件名单»] { required := [.«不愿受追踪»] }]

-- 指引 · 用户可查看单列Cookies政策
def paragraph_13153 : Clause :=
  clause 13153 "6.4" "2ccc714b420d2bb0" [
    express .user .permission .provider [.«查看单列Cookies政策»]] (needs := ["阿里云Cookies政策"])

-- 防护 · 平台尽力以合理物理电子管理措施保障信息安全
def paragraph_13238 : Clause :=
  clause 13238 "7.1" "1640e1deefed6c70" [
    express .provider .effort .user [.«以合理物理电子管理措施保障信息安全»],
    express .provider .duty .user [.«加密保护及访问控制并培训»],
    express .user .permission .provider [.«通过信任中心了解实践»]]

-- 保存 · 平台尽力避免收集无关信息
def paragraph_13476 : Clause :=
  clause 13476 "7.2" "ddde2322d5f84760" [
    express .provider .effort .user [.«避免收集无关信息»],
    express .provider .ban .user [.«超目的必要期限保留»] { excluded := [.«法律允许»] },
    express .provider .duty .user [.«删除或匿名化个人信息»] { required := [.«超出保存期限»] }]

-- 风险 · 平台声明免于承担百分百信息安全保证
def paragraph_13583 : Clause :=
  clause 13583 "7.3" "a73c3a044be004fc" [
    express .provider .disclaimer .user [.«百分百信息安全保证»],
    express .user .advice .provider [.«复杂密码定期换密及不泄露等保护措施»]]

-- 事件 · 用户信息安全事件时，平台应依法及时告知情况影响处置建议补救
def paragraph_13758 : Clause :=
  clause 13758 "7.4" "c851c3efe9a670c5" [
    express .provider .duty .user [.«依法及时告知情况影响处置建议补救»] { required := [.«用户信息安全事件»] },
    express .provider .duty .user [.«合理有效公告»] { required := [.«用户信息安全事件», .«难以逐一通知»] },
    express .provider .duty .authority [.«上报处置情况»] { required := [.«用户信息安全事件», .«监管要求»] }]

-- 停运 · 产品服务停止运营时，平台应合理保护及时停收逐一通知或公告并删除或匿名化
def paragraph_13960 : Clause :=
  clause 13960 "7.5" "a69e8e053698e686" [
    express .provider .duty .user [.«合理保护及时停收逐一通知或公告并删除或匿名化»] { required := [.«产品服务停止运营»] }]

-- 跨境 · 境内产生或收集用户信息时，平台对应的效果为原则境内存储
def paragraph_14068 : Clause :=
  clause 14068 "7.6" "0974a8dd22062420" [
    express .provider .effect .user [.«原则境内存储»] { required := [.«境内产生或收集用户信息»] },
    express .provider .possibility .user [.«传输必要用户信息至境外»] { required := [.«提供特定云服务», .«遵守法规要求»] },
    express .provider .duty .user [.«明确告知境外接收方联系信息目的方式信息种类及行权程序», .«去标识加密评估等并依法履行评估认证或合同备案等»]
      { required := [.«跨境传输用户信息»] },
    express .provider .duty .user [.«取得单独同意»] { required := [.«跨境传输用户信息», .«单独同意要求适用»] }]

-- 出境 · 为业务采购境外云资源时，用户可能业务数据出境
def paragraph_14375 : Clause :=
  clause 14375 "7.7" "84c04ef09a315169" [
    express .user .possibility .provider [.«业务数据出境»] { required := [.«为业务采购境外云资源»] },
    express .provider .duty .user [.«充分保护业务数据安全»] { required := [.«依用户指示业务数据出境»] },
    express .user .duty .provider [.«承担相应合规义务»] { required := [.«依用户指示业务数据出境», .«完全控制业务数据»] },
    express .user .permission .provider [.«通过文末联系方式咨询»]]

-- 年龄 · 平台对应的效果为主要面向成人
def paragraph_14553 : Clause :=
  clause 14553 "8.1" "3a8cc013a3188a40" [
    express .provider .effect .user [.«主要面向成人»],
    express .minor .duty .provider [.«请监护人仔细阅读并经其同意使用及提供信息»] { required := [.«未成年»] }]

-- 认证 · 实名环节识别未满十四岁时，平台对应的效果为无法提供认证服务
def paragraph_14680 : Clause :=
  clause 14680 "8.2" "8eb29f7d3654b6e0" [
    express .provider .effect .user [.«无法提供认证服务»] { required := [.«实名环节识别未满十四岁»] }]

-- 监护 · 平台对应的效果为注册环节难以主动识别未成年人
def paragraph_14735 : Clause :=
  clause 14735 "8.3" "2c5c76ab5fddcafd" [
    express .provider .effect .user [.«注册环节难以主动识别未成年人»],
    express .guardian .permission .provider [.«通过公示方式联系»] { required := [.«发现未经授权获取未成年人信息»] },
    express .provider .duty .user [.«及时核查»] { required := [.«收到监护人通知»] },
    express .provider .duty .guardian [.«及时删除或匿名化»]
      { alternatives := [.«查实监护人所报情形», .«主动发现未授权获取未成年人信息»] }]

-- 变动 · 平台可能不时修订本政策
def paragraph_14928 : Clause :=
  clause 14928 "9.1" "78689af04a57e382" [
    express .provider .possibility .user [.«不时修订本政策»]]

-- 发布 · 排除获明确同意时，平台不得限制本政策下权利
def paragraph_14951 : Clause :=
  clause 14951 "9.2" "eee6c47d138d34aa" [
    express .provider .ban .user [.«限制本政策下权利»] { excluded := [.«获明确同意»] },
    express .provider .duty .user [.«专页发布任何修订»] { required := [.«政策修订»] }]

-- 重大 · 重大修订时，平台应更显著通知
def paragraph_15008 : Clause :=
  clause 15008 "9.3" "b185ad0f3b9345ba" [
    express .provider .duty .user [.«更显著通知»] { required := [.«重大修订»] }]

-- 范围 · 重大情形为非穷尽列举
def paragraph_15085 : Clause :=
  clause 15085 "9.4" "e2b8d8dd16b65e7f" [] (reason := "重大情形为非穷尽列举")

-- 模式 · 服务模式重大变化时，平台对应的效果为属重大修订
def paragraph_15108 : Clause :=
  clause 15108 "9.4.1" "cc4bbb4b7c643325" [
    express .provider .effect .user [.«属重大修订»] { required := [.«服务模式重大变化»] }] (sources := [15085])

-- 控制 · 控制权组织架构等重大变化时，平台对应的效果为属重大修订
def paragraph_15162 : Clause :=
  clause 15162 "9.4.2" "35001822dfbfb769" [
    express .provider .effect .user [.«属重大修订»]
      { required := [.«控制权组织架构等重大变化»] }] (sources := [15085])

-- 接收 · 共享转让公开主要对象变化时，平台对应的效果为属重大修订
def paragraph_15212 : Clause :=
  clause 15212 "9.4.3" "e7bd467a60d17e8b" [
    express .provider .effect .user [.«属重大修订»]
      { required := [.«共享转让公开主要对象变化»] }] (sources := [15085])

-- 权利 · 处理参与权利或行使方式重大变化时，平台对应的效果为属重大修订
def paragraph_15244 : Clause :=
  clause 15244 "9.4.4" "e7f527af2ab06930" [
    express .provider .effect .user [.«属重大修订»]
      { required := [.«处理参与权利或行使方式重大变化»] }] (sources := [15085])

-- 责任 · 安全责任部门联系或投诉渠道变化时，平台对应的效果为属重大修订
def paragraph_15279 : Clause :=
  clause 15279 "9.4.5" "59888446a703c756" [
    express .provider .effect .user [.«属重大修订»]
      { required := [.«安全责任部门联系或投诉渠道变化»] }] (sources := [15085])

-- 风险 · 安全影响评估报告表明高风险时，平台对应的效果为属重大修订
def paragraph_15320 : Clause :=
  clause 15320 "9.4.6" "79f487ac2c487232" [
    express .provider .effect .user [.«属重大修订»]
      { required := [.«安全影响评估报告表明高风险»] }] (sources := [15085])

-- 存档 · 平台应历史版本在专页存档供查阅
def paragraph_15349 : Clause :=
  clause 15349 "9.4.6@15349" "e94efff6d459b278" [
    express .provider .duty .user [.«历史版本在专页存档供查阅»]]

-- 联系 · 政策内容实践操作疑问意见时，用户可服务中心或热线联系
def paragraph_15388 : Clause :=
  clause 15388 "@15388" "063c77eb329aa1a4" [
    express .user .permission .provider [.«服务中心或热线联系»] { required := [.«政策内容实践操作疑问意见»] },
    express .user .permission .provider [.«个人信息保护负责人邮箱联系»] { required := [.«个人信息保护相关问题»] },
    express .provider .duty .user [.«十五天内回复»] { required := [.«收到相关请求»] },
    express .user .permission .authority [.«向中国互联网举报中心投诉»] { required := [.«不满解决方式»] }]

-- 主体 · 排除另有约定时，双方对应的效果为阿里云计算有限公司经营网站客户端
def paragraph_15594 : Clause :=
  clause 15594 "@15594" "bc840d1537b442fe" [
    express .parties .effect .provider [.«阿里云计算有限公司经营网站客户端»] { excluded := [.«另有约定»] }]

-- 官网 · 双方对应的效果为官网定义排除国际站及所属页面
def paragraph_15695 : Clause :=
  clause 15695 "@15695" "b1577fff0564c677" [
    express .parties .effect .provider [.«官网定义排除国际站及所属页面»]]

-- 应用 · 阿里云开发的同名移动客户端
def paragraph_15764 : Clause :=
  clause 15764 "@15764" "466f794076e0505c" [] (reason := "阿里云开发的同名移动客户端")

-- 关联 · 双方对应的效果为以集团最新上市年报披露关联公司为准
def paragraph_15792 : Clause :=
  clause 15792 "@15792" "08cad6c97de9cc48" [
    express .parties .effect .provider [.«以集团最新上市年报披露关联公司为准»]] (needs := ["阿里巴巴集团最新年报"])

-- 会员 · 双方对应的效果为注册使用及供服务的会员资料可能含个人或敏感信息
def paragraph_15862 : Clause :=
  clause 15862 "@15862" "2cf98bf026cf77c0" [
    express .parties .effect .provider [.«注册使用及供服务的会员资料可能含个人或敏感信息»]]

-- 数据 · 双方对应的效果为上传下载分发等经云服务处理的数据归业务数据范畴
def paragraph_16006 : Clause :=
  clause 16006 "@16006" "eb21cff65876f965" [
    express .parties .effect .provider [.«上传下载分发等经云服务处理的数据归业务数据范畴»]]

-- 设备 · 双方对应的效果为硬件应用识别码网络传感器剪贴板等以实际采集为准
def paragraph_16057 : Clause :=
  clause 16057 "@16057" "dfbca60a21f6c512" [
    express .parties .effect .provider [.«硬件应用识别码网络传感器剪贴板等以实际采集为准»]]

-- 个资 · 排除已匿名化时，双方对应的效果为已识别或可识别自然人相关记录属个人信息
def paragraph_16252 : Clause :=
  clause 16252 "@16252" "5782f73551bde8f0" [
    express .parties .effect .provider [.«已识别或可识别自然人相关记录属个人信息»] { excluded := [.«已匿名化»] }]

-- 敏感 · 双方对应的效果为泄露或非法使用易损尊严人身财产的个资含生物识别金融账号及儿童信息等归敏感
def paragraph_16305 : Clause :=
  clause 16305 "@16305" "32c917a63b6e84ba" [
    express .parties .effect .provider [.«泄露或非法使用易损尊严人身财产的个资含生物识别金融账号及儿童信息等归敏感»]]

-- 儿童 · 双方对应的效果为未满十四岁属儿童
def paragraph_16418 : Clause :=
  clause 16418 "@16418" "7b959f786b5a8b76" [
    express .parties .effect .provider [.«未满十四岁属儿童»]]

-- 去标识 · 已去标识化时，双方对应的效果为不借助额外信息无法识别个人
def paragraph_16435 : Clause :=
  clause 16435 "@16435" "8f19dcfddcc98b50" [
    express .parties .effect .provider [.«不借助额外信息无法识别个人»] { required := [.«已去标识化»] }]

-- 匿名 · 已匿名化时，双方对应的效果为不可识别且不能复原
def paragraph_16478 : Clause :=
  clause 16478 "@16478" "4fcfb4e13509efbc" [
    express .parties .effect .provider [.«不可识别且不能复原»] { required := [.«已匿名化»] }]

-- 投诉 · 中国互联网举报中心入口
def paragraph_16510 : Clause :=
  clause 16510 "@16510" "5c34486fe4b09f6c" [] (reason := "中国互联网举报中心入口")

def agreement : Agreement where
  version := "alibaba-alibabacloud-websiteprivacy-cn-019b9c713326f103"
  operator := "阿里云计算有限公司（阿里云应用。另设隐私文件的产品优先适用专门文件）"
  clauses := [
    paragraph_64, paragraph_286, paragraph_541, paragraph_660,
    paragraph_675, paragraph_686, paragraph_704, paragraph_721,
    paragraph_744, paragraph_758, paragraph_772, paragraph_794,
    paragraph_812, paragraph_828, paragraph_837, paragraph_858,
    paragraph_969, paragraph_1103, paragraph_1203, paragraph_1235,
    paragraph_1298, paragraph_1358, paragraph_1422, paragraph_1462,
    paragraph_1530, paragraph_1634, paragraph_1798, paragraph_1996,
    paragraph_2150, paragraph_2551, paragraph_2656, paragraph_2796,
    paragraph_2907, paragraph_3065, paragraph_3143, paragraph_3267,
    paragraph_3451, paragraph_3607, paragraph_3939, paragraph_4233,
    paragraph_4463, paragraph_4578, paragraph_4718, paragraph_4757,
    paragraph_4841, paragraph_5050, paragraph_5241, paragraph_5394,
    paragraph_5463, paragraph_5570, paragraph_5651, paragraph_5870,
    paragraph_6011, paragraph_6034, paragraph_6262, paragraph_6442,
    paragraph_6627, paragraph_6867, paragraph_7005, paragraph_7159,
    paragraph_7212, paragraph_7239, paragraph_7279, paragraph_7314,
    paragraph_7363, paragraph_7397, paragraph_7456, paragraph_7477,
    paragraph_7619, paragraph_7712, paragraph_7764, paragraph_7814,
    paragraph_7913, paragraph_8111, paragraph_8205, paragraph_8291,
    paragraph_8380, paragraph_8414, paragraph_8463, paragraph_8540,
    paragraph_8714, paragraph_8922, paragraph_9038, paragraph_9221,
    paragraph_9320, paragraph_9500, paragraph_9537, paragraph_9579,
    paragraph_9725, paragraph_9753, paragraph_9775, paragraph_9804,
    paragraph_9833, paragraph_9876, paragraph_9900, paragraph_9946,
    paragraph_9999, paragraph_10048, paragraph_10204, paragraph_10299,
    paragraph_10389, paragraph_10462, paragraph_10590, paragraph_10858,
    paragraph_10937, paragraph_11016, paragraph_11129, paragraph_11146,
    paragraph_11183, paragraph_11259, paragraph_11316, paragraph_11387,
    paragraph_11411, paragraph_11442, paragraph_11470, paragraph_11590,
    paragraph_11652, paragraph_11720, paragraph_11869, paragraph_11947,
    paragraph_12006, paragraph_12058, paragraph_12147, paragraph_12213,
    paragraph_12363, paragraph_12454, paragraph_12477, paragraph_12503,
    paragraph_12527, paragraph_12558, paragraph_12589, paragraph_12629,
    paragraph_12678, paragraph_12730, paragraph_12768, paragraph_12876,
    paragraph_13015, paragraph_13153, paragraph_13238, paragraph_13476,
    paragraph_13583, paragraph_13758, paragraph_13960, paragraph_14068,
    paragraph_14375, paragraph_14553, paragraph_14680, paragraph_14735,
    paragraph_14928, paragraph_14951, paragraph_15008, paragraph_15085,
    paragraph_15108, paragraph_15162, paragraph_15212, paragraph_15244,
    paragraph_15279, paragraph_15320, paragraph_15349, paragraph_15388,
    paragraph_15594, paragraph_15695, paragraph_15764, paragraph_15792,
    paragraph_15862, paragraph_16006, paragraph_16057, paragraph_16252,
    paragraph_16305, paragraph_16418, paragraph_16435, paragraph_16478,
    paragraph_16510]

end Lean4Terms.Corporations.Alibaba.AlibabaCloud.CN.WebsitePrivacy.Effective20250404H019b9c71
