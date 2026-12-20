import Lean4Terms.Domains.Terms.Agreement

namespace Lean4Terms.Corporations.Alibaba.Xianyu.CN.Community.Effective20260615H2907474a

open Lean4Terms.Agreements

-- 导语 · 欢迎使用社区，签约动作另列
def paragraph_78 : Clause :=
  clause 78 "@78" "998a306245c1ba78" [] (reason := "欢迎使用社区，签约动作另列")

-- 签前审阅 · 同意前时，用户应认真阅读并理解全文及粗体免责争议条款
def paragraph_91 : Clause :=
  clause 91 "@91" "76b2c058a7ee898d" [
    express .user .duty .provider [.«认真阅读并理解全文及粗体免责争议条款»] { required := [.«同意前»] },
    express .user .permission .provider [.«咨询客服»] { required := [.«有疑问»] }]

-- 签约 · 按页面同意且服务开通流程完成时，用户对应的效果为接受全部条款并成为社区用户
def paragraph_199 : Clause :=
  clause 199 "@199" "d5f65203ffd34a56" [
    express .user .effect .provider [.«接受全部条款并成为社区用户»] { required := [.«按页面同意», .«服务开通流程完成»] },
    express .user .duty .provider [.«立即停用闲鱼»] { required := [.«不同意任一条款»] }]

-- 主体 · 软件许可方另行签约
def paragraph_319 : Clause :=
  clause 319 "@319" "f5692c675ee3e60d" [
    express .parties .effect .provider [.«与浙江阿里巴巴闲鱼网络科技公司签约»]]

-- 社区定义 · 平台对应的效果为闲鱼为闲置资源在线交流交易社区
def paragraph_376 : Clause :=
  clause 376 "1.1" "d83a6387d23c5fb3" [
    express .provider .effect .user [.«闲鱼为闲置资源在线交流交易社区»]]

-- 服务外延 · 单独站点与淘宝内嵌两种入口
def paragraph_411 : Clause :=
  clause 411 "1.2" "688be5f6d7c342c3" [
    express .provider .effect .user [.«直接服务含网站客户端小程序和未来形态», .«集成服务含淘宝一键转卖及便捷发布浏览»]]
    (needs := ["淘宝平台服务协议@T"])

-- 社区规则 · 平台对应的效果为规则含前后发布的频道论坛帮助中心规则及说明等
def paragraph_596 : Clause :=
  clause 596 "1.3" "e22dcf5989ce2fda" [
    express .provider .effect .user [.«规则含前后发布的频道论坛帮助中心规则及说明等»]] (needs := ["闲鱼公约"])

-- 淘宝外延 · 平台对应的效果为淘宝平台包括淘宝网天猫飞猪闲鱼网站及客户端
def paragraph_700 : Clause :=
  clause 700 "1.4" "5bb5237919e7287c" [
    express .provider .effect .user [.«淘宝平台包括淘宝网天猫飞猪闲鱼网站及客户端»]]

-- 淘宝规则 · 还含相关协议
def paragraph_816 : Clause :=
  clause 816 "1.5" "4acdaa48974974fb" [
    express .provider .effect .user [.«相关协议及各平台频道论坛帮助中心等发布规则归入淘宝规则»]] (needs := ["淘宝平台规则"])

-- 支付宝 · 平台对应的效果为支付宝公司指支付宝支付科技有限公司
def paragraph_915 : Clause :=
  clause 915 "1.6" "31b157efbddd3403" [
    express .provider .effect .user [.«支付宝公司指支付宝支付科技有限公司»]]

-- 关联关系 · 直接间接或受托等指示事务管理的权利均可构成控制
def paragraph_939 : Clause :=
  clause 939 "1.7" "66c4ec89676d8760" [
    express .provider .effect .user [.«视为关联公司»]
      { alternatives := [.«控制相对主体», .«受相对主体控制», .«共同受控»] }]

-- 支付服务 · 平台对应的效果为代收代付划转和附随软件纳入支付服务
def paragraph_1144 : Clause :=
  clause 1144 "1.8" "897e5653f5029165" [
    express .provider .effect .user [.«代收代付划转和附随软件纳入支付服务»]]

-- 支付机构 · 平台对应的效果为支付机构含提供支付的银行与非银行机构
def paragraph_1192 : Clause :=
  clause 1192 "1.9" "1c8387a236d853ba" [
    express .provider .effect .user [.«支付机构含提供支付的银行与非银行机构»]]

-- 支付账户 · 在支付机构开通时，用户对应的效果为支付账户供接受支付服务
def paragraph_1226 : Clause :=
  clause 1226 "1.10" "aa288af4f493520a" [
    express .user .effect .provider [.«支付账户供接受支付服务»] { required := [.«在支付机构开通»] }]

-- 待结算 · 通知打款不等于资金到达
def paragraph_1260 : Clause :=
  clause 1260 "1.11" "a329c0526ba2bd15" [
    express .user .effect .provider [.«处于待结算状态»]
      { required := [.«已按约通知支付机构打款»],
        excluded := [.«已实际结算或提现到用户支付账户»] }]

-- 规则外延 · 已发布或未来依法公布生效时，平台对应的效果为纳入相关社区条款规则
def paragraph_1357 : Clause :=
  clause 1357 "2.1" "fac4ef5cbf474977" [
    express .provider .effect .user [.«纳入相关社区条款规则»]
      { alternatives := [.«已发布», .«未来依法公布生效»] }]
    (needs := ["法律声明", "闲鱼社区隐私政策", "闲鱼公约"])

-- 修订 · 分列反馈、停用、继续使用和并入效力
def paragraph_1448 : Clause :=
  clause 1448 "2.2" "96874d2b6939014b" [
    express .provider .power .user [.«修改新增协议及调整相关规则»] { alternatives := [.«法规变化», .«维护秩序及用户权益需要»] },
    express .provider .duty .user [.«依法网站或移动端等公示通知»] { required := [.«修改或新增协议»] },
    express .user .permission .provider [.«反馈意见»] { required := [.«变更生效前»] },
    express .provider .power .user [.«酌情调整变更»] { required := [.«已采纳反馈»] },
    express .user .duty .provider [.«停止使用社区服务»] { required := [.«变更已生效», .«仍不同意变更»] },
    express .user .effect .provider [.«变更对本人不生效»] { required := [.«变更已生效», .«仍不同意变更»] },
    express .user .effect .provider [.«视为同意变更»] { required := [.«变更已生效», .«继续使用»] },
    express .provider .effect .user [.«条款规则并入且同效»] { required := [.«依法公布生效»] }]

-- 主体识别 · 用户可随时查公示证照协议确定相对方
def paragraph_1766 : Clause :=
  clause 1766 "2.3" "01d2d7a4ade2eef8" [
    express .user .permission .provider [.«随时查公示证照协议确定相对方»]]

-- 主体调整 · 业务调整或服务调整或新增时，平台可能变更经营者
def paragraph_1830 : Clause :=
  clause 1830 "2.3@1830" "86ca19fc3482a0b2" [
    express .provider .possibility .user [.«变更经营者»] { alternatives := [.«业务调整», .«服务调整或新增»] },
    express .provider .effect .user [.«新经营者履约并保留原权益»] { required := [.«经营者变更»] },
    express .provider .duty .user [.«以网站或客户端公告等通知»] { required := [.«经营者变更»] },
    express .user .effect .provider [.«同意新经营者履约»] { required := [.«经营者变更», .«继续使用»] }]

-- 分工履约 · 平台可能联合关联方或由第三方提供部分服务
def paragraph_1994 : Clause :=
  clause 1994 "2.3@1994" "43de49bf88a55ea3" [
    express .provider .possibility .user [.«联合关联方或由第三方提供部分服务»],
    express .external .effect .user [.«对应经营者履行主约或专项约定»] { required := [.«参与提供相应服务»] },
    express .user .permission .provider [.«按服务和具体行为识别争议相对方»]
      { required := [.«发生争议»] }]
    (needs := ["相关专项协议"])

-- 行为能力 · 开始使用前时，用户应具有相应行为能力
def paragraph_2128 : Clause :=
  clause 2128 "3.1" "a433431c533cc79f" [
    express .user .duty .provider [.«具有相应行为能力»] { required := [.«开始使用前»] },
    express .user .liability .provider [.«承担相应法定后果»] { excluded := [.«具备相应行为能力»] },
    express .guardian .liability .provider [.«承担相应法定后果»] { excluded := [.«具备相应行为能力»] }]

-- 贸易限制 · 用户应保证未受限制且未支持受限对象
def paragraph_2239 : Clause :=
  clause 2239 "3.1@2239" "8dc53db3dd3f895b" [
    express .user .duty .provider [.«保证未受限制且未支持受限对象»],
    express .user .duty .provider [.«停止使用社区服务»] { alternatives := [.«受贸易制裁等限制», .«为受限对象提供支持»] },
    express .provider .possibility .user [.«不能正常注册或使用»]
      { alternatives := [.«受贸易制裁等限制», .«为受限对象提供支持»] }]

-- 游客边界 · 已注册且已登录时，用户可使用完整社区服务
def paragraph_2361 : Clause :=
  clause 2361 "3.2" "4ebe4423a1c564be" [
    express .user .permission .provider [.«使用完整社区服务»] { required := [.«已注册», .«已登录»] },
    express .user .permission .provider [.«浏览搜索等基础服务»] { excluded := [.«已登录»] },
    express .user .ban .provider [.«使用完整社区服务»] { excluded := [.«已登录»] },
    express .user .ban .provider [.«使用完整社区服务»] { excluded := [.«已注册»] }]

-- 注册方式 · 已读并同意相关协议且完成全部注册程序，按提示填写必要资料或授权获取必要资料时，用户可取得账户并成为用户
def paragraph_2427 : Clause :=
  clause 2427 "3.2@2427" "23f5d6f813ad5533" [
    express .user .permission .provider [.«取得账户并成为用户»]
      { required := [.«已读并同意相关协议», .«完成全部注册程序»],
        alternatives := [.«按提示填写必要资料», .«授权获取必要资料»] }]

-- 本人账户 · 用户不得让他人使用本人账号
def paragraph_2507 : Clause :=
  clause 2507 "3.3" "01495a0029d976d8" [
    express .user .ban .provider [.«让他人使用本人账号»],
    express .user .effect .provider [.«第三方使用或取信息授权无效»]
      { required := [.«直接或间接授权»],
        excluded := [.«平台同意»] },
    express .provider .power .user [.«暂停拒绝或终止相应服务»]
      { required := [.«依约依规则判断»],
        alternatives := [.«可能危及自身或他人账户财产», .«可能危及社区信息安全»] }]
    (needs := ["闲鱼社区规则"])

-- 信息管理 · 使用社区服务时，用户应依提示准确完整提供资料并保持真实有效及时更新
def paragraph_2671 : Clause :=
  clause 2671 "3.4" "16876d021b05eaaf" [
    express .user .duty .provider [.«依提示准确完整提供资料并保持真实有效及时更新»] { required := [.«使用社区服务»] }]

-- 实名核实 · 平台应依法实行实名制
def paragraph_2780 : Clause :=
  clause 2780 "3.4@2780" "f5b0a15987a4adf4" [
    express .provider .duty .user [.«依法实行实名制»],
    express .provider .duty .user [.«依法不时核实信息»] { required := [.«法律明确要求核实该用户»] },
    express .user .duty .provider [.«配合提供最新真实完整有效信息»] { required := [.«依法核实信息»] }]

-- 转让条件 · 符合社区规则，法律明文允许或司法裁定或闲鱼同意时，用户可转让账户
def paragraph_2875 : Clause :=
  clause 2875 "3.5" "88f389c22e983587" [
    express .user .permission .provider [.«转让账户»]
      { required := [.«符合社区规则»],
        alternatives := [.«法律明文允许», .«司法裁定», .«闲鱼同意»] },
    express .user .ban .provider [.«转让账户»] { excluded := [.«符合社区规则»] },
    express .user .ban .provider [.«转让账户»] { excluded := [.«法律明文允许», .«司法裁定», .«闲鱼同意»] },
    express .user .effect .provider [.«权利义务随账户转移»] { required := [.«已完成转让»] },
    express .provider .power .user [.«追究违约责任»] { required := [.«违规转让»] },
    express .user .liability .provider [.«承担违规转让责任与后果»]
      { required := [.«违规转让»] }]
    (needs := ["闲鱼社区规则"])

-- 名称头像 · 用户应保证身份信息不侵权
def paragraph_3023 : Clause :=
  clause 3023 "3.6" "7414dcdcf637b78e" [
    express .user .duty .provider [.«保证身份信息不侵权»],
    express .user .ban .provider [.«使用误导混淆或违法违规的身份信息»],
    express .provider .power .user [.«删除屏蔽修改身份信息», .«停止服务»]
      { required := [.«违反身份信息规范»] }]
    (needs := ["闲鱼社区规则"])

-- 公开身份信息 · 目的与如实披露条件共同限制使用
def paragraph_3218 : Clause :=
  clause 3218 "3.6@3218" "0b55ee4cb01cef74" [
    express .provider .permission .user [.«在社区及合作站点使用公开身份信息»]
      { required := [.«如实披露非保密数据»],
        alternatives := [.«为介绍社区业务», .«为提升用户账户影响力»] },
    express .provider .duty .user [.«事先取得同意授权»] { required := [.«超出上述使用范围»] }] (sources := [3023])

-- 账户责任 · 账户下有行为，排除闲鱼存在过错时，用户承担的责任为负责账号下所有行为结果
def paragraph_3328 : Clause :=
  clause 3328 "3.7" "600a978bac2c5d7a" [
    express .user .liability .provider [.«负责账号下所有行为结果»]
      { required := [.«账户下有行为»],
        excluded := [.«闲鱼存在过错»] }]

-- 安全保管 · 泄露或受骗的免责也保留平台过错例外
def paragraph_3418 : Clause :=
  clause 3418 "3.7@3418" "a010648a2000a0c8" [
    express .user .duty .provider [.«自设并保管账户»],
    express .provider .ban .user [.«主动索要密码»],
    express .user .advice .provider [.«妥善保管账户»],
    express .provider .disclaimer .user [.«主动泄露或受攻击诈骗所致损失»]
      { excluded := [.«闲鱼存在过错»],
        alternatives := [.«用户主动泄露致损», .«遭他人攻击诈骗等致损»] },
    express .user .duty .external [.«通过司法行政等途径向侵权者追偿»] { required := [.«遭侵害致损»] }]

-- 经营性主体 · 经营性主体只是其中一部分，不能从挂牌反推身份
def paragraph_3558 : Clause :=
  clause 3558 "@3558" "c0f574f53041ddbd" [
    express .user .permission .provider [.«提供闲置物品商品或服务»] { required := [.«被准入的特色经营性主体»] },
    express .provider .duty .user [.«依法标识经营性主体»] { required := [.«被准入的特色经营性主体»] }]

-- 可用服务 · 用户可浏览收藏购买评价、争议处理及交流
def paragraph_3698 : Clause :=
  clause 3698 "@3698" "1952ab6ad747ffec" [
    express .user .permission .provider [.«浏览收藏购买评价», .«争议处理及交流»],
    express .provider .possibility .user [.«不同服务形态具体功能有别»]]

-- 检索功能 · 浏览期间时，平台对应的效果为提供分类搜索筛选收藏关注
def paragraph_3828 : Clause :=
  clause 3828 "@3828" "f17db9308a0d8943" [
    express .provider .effect .user [.«提供分类搜索筛选收藏关注»] { required := [.«浏览期间»] },
    express .user .permission .provider [.«搜索浏览访问收藏物品», .«关注感兴趣用户»]]

-- 发布与运营 · 分开一般闲置、一键转卖、经认证的特定类别经营
def paragraph_3957 : Clause :=
  clause 3957 "4.2.1" "e1d3ca3dfa150648" [
    express .user .permission .provider [.«直接发布闲置信息»],
    express .user .permission .provider [.«一键转卖发布并转让»] { required := [.«淘宝购买后闲置»] },
    express .user .permission .provider [.«发布非闲置二手交易商品服务信息», .«开展相关运营»]
      { required := [.«已开放特色服务类别», .«完成必要认证»] }]

-- 规则优先 · 仅在闲鱼社区服务冲突时优先
def paragraph_4174 : Clause :=
  clause 4174 "4.2.1@4174" "65c8096e7fa0a643" [
    express .user .effect .provider [.«同意淘宝平台协议»] { alternatives := [.«首次登录淘宝», .«首次使用淘宝平台服务»] },
    express .user .duty .provider [.«遵守淘宝规则及本协议»] { required := [.«使用相应服务»] },
    express .provider .priority .user [.«闲鱼相关约定优先»]
      { required := [.«涉及闲鱼社区服务», .«淘宝规则与本协议不一致»] }
      (takesPriority := ["淘宝平台规则", "淘宝平台服务协议@T"]),
    express .provider .permission .user [.«根据闲鱼信息匹配绑定淘宝关联账号»] { required := [.«为便捷发布转卖等服务»] },
    express .user .permission .provider [.«浏览调用淘宝历史订单信息用于便捷发布等»]] (sources := [3957])
    (needs := ["淘宝平台规则", "淘宝平台服务协议@T"])

-- 发布义务 · 发布信息时，用户应保证发布信息有合法权利、确保信息行为合法合标合约、管理发布信息
def paragraph_4430 : Clause :=
  clause 4430 "4.2.1@4430" "f56adb8f90820d84" [
    express .user .duty .provider [.«保证发布信息有合法权利», .«确保信息行为合法合标合约», .«管理发布信息»]
      { required := [.«发布信息»] },
    express .user .duty .provider [.«立即删除违规信息»] { required := [.«信息违反法规及约定»] },
    express .provider .power .user [.«依法依约处置信息和账户»] { required := [.«未履行发布义务»] }]

-- 发布禁令 · 发布信息时，用户应确保发布信息不含所列内容
def paragraph_4575 : Clause :=
  clause 4575 "4.2.2" "5d934c49f165281f" [
    express .user .duty .provider [.«确保发布信息不含所列内容»] { required := [.«发布信息»] }]

-- 禁令兜底 · 用户不得发布法律法规禁止内容
def paragraph_4608 : Clause :=
  clause 4608 "4.2.2.(一)" "542ce7bd62a20a20" [
    express .user .ban .provider [.«发布法律法规禁止内容»]] (sources := [4575])

-- 不良内容 · 用户不得发布政治宣传迷信色情赌博暴力恐怖或教唆犯罪内容
def paragraph_4629 : Clause :=
  clause 4629 "4.2.2.(二)" "a054fae54337d4f3" [
    express .user .ban .provider [.«发布政治宣传迷信色情赌博暴力恐怖或教唆犯罪内容»]] (sources := [4575])

-- 虚假内容 · 用户不得发布欺诈虚假不准确或误导内容
def paragraph_4667 : Clause :=
  clause 4667 "4.2.2.(三)" "8d33790709890e91" [
    express .user .ban .provider [.«发布欺诈虚假不准确或误导内容»]] (sources := [4575])

-- 专有权利 · 用户不得发布侵害知识产权或涉及他人商业秘密及专有权内容
def paragraph_4690 : Clause :=
  clause 4690 "4.2.2.(四)" "74cac0d66b37c964" [
    express .user .ban .provider [.«发布侵害知识产权或涉及他人商业秘密及专有权内容»]] (sources := [4575])

-- 人格权益 · 用户不得发布侮辱诽谤恐吓侵犯隐私等内容
def paragraph_4723 : Clause :=
  clause 4723 "4.2.2.(五)" "0dcb8a6f3a211170" [
    express .user .ban .provider [.«发布侮辱诽谤恐吓侵犯隐私等内容»]] (sources := [4575])

-- 恶意代码 · 用户不得发布可能破坏系统或擅取资料的恶意程序代码
def paragraph_4755 : Clause :=
  clause 4755 "4.2.2.(六)" "570ee2700ae6660b" [
    express .user .ban .provider [.«发布可能破坏系统或擅取资料的恶意程序代码»]] (sources := [4575])

-- 其他不适 · 用户不得发布损害公益公德或依约不适合发布的内容
def paragraph_4833 : Clause :=
  clause 4833 "4.2.2.(七)" "e573edcfd43a885e" [
    express .user .ban .provider [.«发布损害公益公德或依约不适合发布的内容»]] (sources := [4575])
    (needs := ["相关协议与规则"])

-- 跨境销售 · 未明示限大陆时不干预，买方仍需遵守所在地法规
def paragraph_4882 : Clause :=
  clause 4882 "4.2.3" "9bacaffb5b4092f7" [
    express .provider .possibility .user [.«全球用户可能浏览并购买»],
    express .provider .duty .user [.«不干预可能的跨境销售»] { excluded := [.«明确指示仅面向大陆销售»] },
    express .user .duty .provider [.«注意相关法税规则保证销售合法资格且不侵权»]
      { required := [.«卖方»],
        excluded := [.«明确指示仅面向大陆销售»] },
    express .user .duty .provider [.«确保购买行为及标的符合所在地法律»] { required := [.«买方»] },
    express .user .ban .provider [.«违法逃避监管或侵权购买»] { required := [.«买方»] },
    express .user .duty .provider [.«事先咨询政府或专业人士»] { required := [.«发布或购买有疑问»] }]

-- 购买 · 购买时时，用户应核实品牌价格数量成色瑕疵及收件资料
def paragraph_5217 : Clause :=
  clause 5217 "@5217" "04e6bab1fa1d838a" [
    express .user .duty .provider [.«核实品牌价格数量成色瑕疵及收件资料»] { required := [.«购买时»] },
    express .user .ban .provider [.«恶意购买维权等扰乱秩序»],
    express .provider .power .user [.«主动关闭相关订单»] { required := [.«发现扰乱交易秩序»] }]

-- 支付渠道 · 微信小程序例外只针对绑定账号付款
def paragraph_5382 : Clause :=
  clause 5382 "@5382" "2e4b842781bf8ca5" [
    express .provider .possibility .user [.«各渠道支付方式有别», .«下单等完整功能需绑定支付宝»],
    express .user .permission .provider [.«使用所绑支付宝账号付款»]
      { required := [.«按指示完成绑定»],
        excluded := [.«微信小程序»] }]

-- 卖家收款 · 卖方且出售前时，用户应确认理解并同意支付协议及说明函
def paragraph_5571 : Clause :=
  clause 5571 "@5571" "c592a327a5d1740d" [
    express .user .duty .provider [.«确认理解并同意支付协议及说明函»] { required := [.«卖方», .«出售前»] },
    express .external .effect .user [.«支付机构提供相应服务»]] (needs := ["支付机构协议", "闲鱼社区支付服务说明函"])

-- 交付选择 · 平台可能各渠道品类可选不同交付方式、可按卖方需要选择第三方物流
def paragraph_5698 : Clause :=
  clause 5698 "@5698" "aed316106d5cfcb5" [
    express .provider .possibility .user [.«各渠道品类可选不同交付方式», .«可按卖方需要选择第三方物流»]]

-- 运费与物流 · 交易达成前时，双方应约定交付运费等并读懂同意交易规则
def paragraph_5796 : Clause :=
  clause 5796 "@5796" "9831a6d9bb60b870" [
    express .parties .duty .provider [.«约定交付运费等并读懂同意交易规则»] { required := [.«交易达成前»] },
    express .user .duty .external [.«理解并同意签署必要协议»]
      { required := [.«卖方», .«选择第三方物流»] }]
    (needs := ["闲鱼社区交易争议处理规范", "第三方物流协议"])

-- 公开评价 · 交易完成后时，用户可评价交易对方商品服务
def paragraph_5926 : Clause :=
  clause 5926 "@5926" "2ee1d34f4f6a2b62" [
    express .user .permission .provider [.«评价交易对方商品服务»] { required := [.«交易完成后»] },
    express .provider .effect .user [.«评价信息公开»] { required := [.«发表评价»] }]

-- 评价处置 · 作出评价时，用户应依法律规则合法客观真实相关评价
def paragraph_6032 : Clause :=
  clause 6032 "@6032" "6d4d7e005c1bb241" [
    express .user .duty .provider [.«依法律规则合法客观真实相关评价»] { required := [.«作出评价»] },
    express .user .ban .provider [.«在评价中含低俗广告等禁止信息»],
    express .provider .power .user [.«依法依规则处置评价及账户»]
      { required := [.«评价行为违反本条»] }]
    (needs := ["闲鱼社区规则"])

-- 争议解决 · 与他人发生平台交易争议时，用户可选择所列争议途径
def paragraph_6198 : Clause :=
  clause 6198 "@6198" "a6600195bb67f9b6" [
    express .user .permission .provider [.«选择所列争议途径»] { required := [.«与他人发生平台交易争议»] },
    express .otherUser .permission .user [.«选择所列争议途径»] { required := [.«与他人发生平台交易争议»] }]

-- 协商 · 与他人发生平台交易争议时，双方可自主协商
def paragraph_6254 : Clause :=
  clause 6254 "4.4.(一)" "f43b9fd8b9acb3bf" [
    express .parties .permission .external [.«自主协商»]
      { required := [.«与他人发生平台交易争议»] }] (sources := [6198])

-- 社区调处 · 与他人发生平台交易争议时，双方可申请社区调处
def paragraph_6269 : Clause :=
  clause 6269 "4.4.(二)" "d124f2e8d41e1cc9" [
    express .parties .permission .provider [.«申请社区调处»]
      { required := [.«与他人发生平台交易争议»] }] (sources := [6198])

-- 外部调解 · 与他人发生平台交易争议时，双方可请求依法成立的组织调解
def paragraph_6289 : Clause :=
  clause 6289 "4.4.(三)" "8d84298113b7cbee" [
    express .parties .permission .external [.«请求依法成立的组织调解»]
      { required := [.«与他人发生平台交易争议»] }] (sources := [6198])

-- 投诉 · 与他人发生平台交易争议时，双方可行政投诉
def paragraph_6309 : Clause :=
  clause 6309 "4.4.(四)" "8c76c9954872637e" [
    express .parties .permission .authority [.«行政投诉»]
      { required := [.«与他人发生平台交易争议»] }] (sources := [6198])

-- 仲裁 · 与他人发生平台交易争议且双方达成仲裁协议时，双方可提请仲裁
def paragraph_6323 : Clause :=
  clause 6323 "4.4.(五)" "56237004938788e2" [
    express .parties .permission .external [.«提请仲裁»]
      { required := [.«与他人发生平台交易争议», .«双方达成仲裁协议»] }] (sources := [6198])

-- 诉讼 · 与他人发生平台交易争议时，双方可向人民法院起诉
def paragraph_6355 : Clause :=
  clause 6355 "4.4.(六)" "f5bab95c6a3edffd" [
    express .parties .permission .authority [.«向人民法院起诉»]
      { required := [.«与他人发生平台交易争议»] }] (sources := [6198])

-- 调处判定 · 允许继续寻求外部救济，未取得终局决定前仍须先履行
def paragraph_6369 : Clause :=
  clause 6369 "@6369" "ab5a776414cf2180" [
    express .user .effect .provider [.«认可并愿履行依事实规则机制作出的决定»] { required := [.«依规则使用调处»] },
    express .provider .power .user [.«作为第三方调整订单或判定款项支付»] { required := [.«依规则使用调处», .«调处方依事实和规则»] },
    express .provider .possibility .user [.«引入人工智能参与判定»] { required := [.«依规则使用调处»] },
    express .user .permission .provider [.«另选所列外部途径»] { required := [.«对调处决定不满»] },
    express .user .duty .provider [.«先履行调处决定»]
      { required := [.«已作调处决定», .«对调处决定不满»],
        excluded := [.«外部途径已获终局决定»] }]
    (needs := ["闲鱼社区规则及调处机制"])

-- 互动信息 · 用户可公开发布信息与其他用户互动
def paragraph_6602 : Clause :=
  clause 6602 "@6602" "9647f88c37414755" [
    express .user .permission .provider [.«公开发布信息与其他用户互动»],
    express .user .duty .provider [.«确保发布合法合约»] { required := [.«发布信息»] }]

-- 智能功能 · 引出闲鱼AI服务
def paragraph_6697 : Clause :=
  clause 6697 "4.6" "59eb04bb51244a7d" [] (reason := "引出闲鱼AI服务")

-- 提供方式 · 平台对应的效果为闲鱼社区是智能功能载体
def paragraph_6714 : Clause :=
  clause 6714 "4.6@6714" "b44e7e1d5fa29332" [
    express .provider .effect .user [.«闲鱼社区是智能功能载体»]]

-- 智能定义 · 以下区分服务、输入和输出
def paragraph_6792 : Clause :=
  clause 6792 "4.6.1" "0178a112c78f13ed" [] (reason := "以下区分服务、输入和输出")

-- 服务清单 · 平台对应的效果为以实际功能为准含发布托管客服审核、依托依法备案的算法
def paragraph_6808 : Clause :=
  clause 6808 "4.6.1@6808" "3e5bb7bf28fc9f0b" [
    express .provider .effect .user [.«以实际功能为准含发布托管客服审核», .«依托依法备案的算法»]] (needs := ["算法备案信息"])

-- 输入范围 · 按指示上传或提交单一或组合信息时，用户对应的效果为构成输入
def paragraph_6917 : Clause :=
  clause 6917 "4.6.1@6917" "b875130328123db4" [
    express .user .effect .provider [.«构成输入»] { required := [.«按指示上传或提交单一或组合信息»] }]

-- 输出范围 · 模型根据输入生成结果时，平台对应的效果为构成输出
def paragraph_6993 : Clause :=
  clause 6993 "4.6.1@6993" "5ab869d68d512f6c" [
    express .provider .effect .user [.«构成输出»] { required := [.«模型根据输入生成结果»] }]

-- 约定场景 · 平台对应的效果为智能服务场景包括发布浏览推荐与撮合评价调处审查判违规等
def paragraph_7035 : Clause :=
  clause 7035 "@7035" "e63ed8010ddd8b5e" [
    express .provider .effect .user [.«智能服务场景包括发布浏览推荐与撮合评价调处审查判违规等»]]

-- 商业与场景限制 · 禁令同时覆盖服务与输出，事先书面许可是排除项
def paragraph_7132 : Clause :=
  clause 7132 "@7132" "4b546a54abf891c7" [
    express .user .ban .provider [.«商业化使用闲鱼智能服务», .«商业化使用闲鱼智能输出»]
      { required := [.«商业化用途»],
        excluded := [.«闲鱼事先书面许可»] },
    express .user .ban .provider [.«超场景使用闲鱼智能服务», .«超场景使用闲鱼智能输出»]
      { required := [.«约定场景外用途»],
        excluded := [.«闲鱼事先书面许可»] }] (sources := [7035])

-- 输入传播限制 · 信息属于发布禁令清单时，用户不得通过智能服务上传传送发布传播
def paragraph_7190 : Clause :=
  clause 7190 "@7190" "7547aa515731fced" [
    express .user .ban .provider [.«通过智能服务上传传送发布传播»]
      { required := [.«信息属于发布禁令清单»] }] (sources := [4575, 4608, 4629, 4667, 4690, 4723, 4755, 4833])

-- 风险提示 · 引出智能输出的性质和责任范围
def paragraph_7239 : Clause :=
  clause 7239 "4.6.4" "92a0bc5219385369" [] (reason := "引出智能输出的性质和责任范围")

-- 输出依赖 · 平台声明免于承担输出真实准确可用安全完整正当保证
def paragraph_7254 : Clause :=
  clause 7254 "4.6.4@7254" "5c65a63a832e4740" [
    express .provider .disclaimer .user [.«输出真实准确可用安全完整正当保证»],
    express .provider .effect .user [.«输出仅供参考非平台认同或专业建议»],
    express .user .liability .provider [.«承担据输出判断决定或行动的后果»] { required := [.«依赖智能输出»] },
    express .user .advice .provider [.«审慎甄别»]]

-- 自动承诺 · 仅限算法自动生成的非真实意思表示
def paragraph_7506 : Clause :=
  clause 7506 "4.6.4@7506" "f936f9ed729e4dfe" [
    express .provider .possibility .user [.«智能输出虚构错误或遗漏»],
    express .provider .effect .user [.«不代表平台真实意思且不构成有约束力要约承诺»] { required := [.«无人干预自动生成»] },
    express .provider .effect .user [.«不履行自动非真实承诺»] { required := [.«自动生成非真实承诺»] },
    express .provider .disclaimer .user [.«依赖非官方信息的风险后果»] { required := [.«依赖此类自动生成信息»] }]

-- 不可预测 · 平台可能输出增删输入内容或不当失实
def paragraph_7722 : Clause :=
  clause 7722 "4.6.4@7722" "ddd6c74aec5fb9b2" [
    express .provider .possibility .user [.«输出增删输入内容或不当失实»],
    express .provider .effect .user [.«该信息不代表平台观点»],
    express .user .advice .provider [.«审慎甄别»]]

-- 服务现状 · 平台对应的效果为智能服务按现状提供
def paragraph_7873 : Clause :=
  clause 7873 "4.6.4@7873" "2dd2aa8bcbdb0485" [
    express .provider .effect .user [.«智能服务按现状提供»],
    express .provider .disclaimer .user [.«持续无错纠正全部缺陷和满足全部需求等保证»],
    express .provider .effort .user [.«基于现有技术尽最大努力保障安全运行»],
    express .provider .disclaimer .user [.«利润商誉使用数据等损失»] { required := [.«由病毒网络维护不可抗力或意外等致损»] }]

-- 单独约定 · 平台可能配置单独功能协议说明
def paragraph_8242 : Clause :=
  clause 8242 "4.6.4@8242" "938e51fafd4a9427" [
    express .provider .possibility .user [.«配置单独功能协议说明»],
    express .user .duty .provider [.«阅读遵守相应功能协议或说明»]
      { required := [.«使用具体功能», .«存在对应功能协议或说明»] }]
    (needs := ["智能功能专项协议或说明"])

-- 内容标识 · 分列平台添加与用户保留
def paragraph_8321 : Clause :=
  clause 8321 "4.6.5" "8b1cc9638c097447" [] (reason := "分列平台添加与用户保留")

-- 标识责任 · 显式与隐式的触发不同
def paragraph_8344 : Clause :=
  clause 8344 "4.6.5@8344" "069c5f077764dd98" [
    express .provider .duty .user [.«依法添加显著标识»] { required := [.«提供生成合成内容»] },
    express .provider .duty .user [.«依法添加隐式标识»]
      { required := [.«提供生成合成内容»],
        alternatives := [.«提供下载», .«提供导出», .«提供复制等功能»] },
    express .user .duty .provider [.«保留生成合成标识»]
      { required := [.«使用所提供生成合成内容»],
        excluded := [.«另有特别约定»] },
    express .user .ban .provider [.«恶意删除篡改伪造隐匿标识»]
      { required := [.«使用所提供生成合成内容»],
        excluded := [.«另有特别约定»] }]
    (needs := ["标识特别约定"])

-- 贸易限制 · 平台取得商品服务软件或技术时，用户应遵守适用进出口管制贸易限制和制裁规定
def paragraph_8592 : Clause :=
  clause 8592 "@8592" "591e6e36b9f27d7f" [
    express .user .duty .provider [.«遵守适用进出口管制贸易限制和制裁规定»] { required := [.«平台取得商品服务软件或技术»] },
    express .provider .power .user [.«主动关闭相关订单», .«处置账户»] { required := [.«发现违反贸易承诺»] }]

-- 收费告知 · 排除明示收费业务时，平台对应的效果为目前服务免费
def paragraph_8737 : Clause :=
  clause 8737 "@8737" "aa1cd1dac749acf7" [
    express .provider .effect .user [.«目前服务免费»] { excluded := [.«明示收费业务»] },
    express .provider .duty .user [.«依法按约提前通知», .«保障充分选择»] { required := [.«未来收取合理费用»] }]

-- 法定保障 · 平台应履行法定基础保障
def paragraph_8863 : Clause :=
  clause 8863 "@8863" "d85a92b6738b363f" [
    express .provider .duty .user [.«履行法定基础保障»],
    express .provider .disclaimer .user [.«相应履约违约责任»]
      { required := [.«出现履行障碍瑕疵延期或变更»],
        alternatives := [.«不可抗力所致», .«公共服务或第三方所致», .«善意管理下系统维护故障或数据安全等所致»] }]

-- 不可抗力 · 出现履行障碍瑕疵延期或变更且天灾罢工战争命令等不可抗力所致时，平台声明免于承担相应履约违约责任
def paragraph_8943 : Clause :=
  clause 8943 "4.9.(一)" "8ad70d5d66c54f1b" [
    express .provider .disclaimer .user [.«相应履约违约责任»]
      { required := [.«出现履行障碍瑕疵延期或变更», .«天灾罢工战争命令等不可抗力所致»] }] (sources := [8863])

-- 外部因素 · 出现履行障碍瑕疵延期或变更，公共供应网络等故障所致或第三人所致时，平台声明免于承担相应履约违约责任
def paragraph_8980 : Clause :=
  clause 8980 "4.9.(二)" "bd944ca30e4617cc" [
    express .provider .disclaimer .user [.«相应履约违约责任»]
      { required := [.«出现履行障碍瑕疵延期或变更»],
        alternatives := [.«公共供应网络等故障所致», .«第三人所致»] }] (sources := [8863])

-- 善意管理 · 出现履行障碍瑕疵延期或变更且已尽善意管理，常规紧急维护所致或系统设备故障所致或网络信息数据安全等所致时，平台声明免于承担相应履约违约责任
def paragraph_9011 : Clause :=
  clause 9011 "4.9.(三)" "ffc43f711723e343" [
    express .provider .disclaimer .user [.«相应履约违约责任»]
      { required := [.«出现履行障碍瑕疵延期或变更», .«已尽善意管理»],
        alternatives := [.«常规紧急维护所致», .«系统设备故障所致», .«网络信息数据安全等所致»] }] (sources := [8863])

-- 信息审查 · 平台可能用户或模型信息有瑕疵风险
def paragraph_9066 : Clause :=
  clause 9066 "@9066" "ba1764155cde079b" [
    express .provider .possibility .user [.«用户或模型信息有瑕疵风险»],
    express .provider .effort .user [.«依法建立监控机制尽量保障权益体验»],
    express .provider .effect .user [.«无法逐项审查物品信息与质量安全等»],
    express .user .duty .provider [.«对信息商品服务谨慎判断»]]

-- 线下风险 · 用户应在闲鱼详尽客观约定并遵守交易细节
def paragraph_9277 : Clause :=
  clause 9277 "@9277" "c195d1fcd1bf6a1c" [
    express .user .duty .provider [.«在闲鱼详尽客观约定并遵守交易细节»],
    express .user .liability .provider [.«自担交易纠纷风险»]
      { excluded := [.«法律另有明确规定»],
        alternatives := [.«约定不详致纠纷», .«线下见面产生纠纷风险»] }]

-- 调处免责 · 平台声明免于承担调处结果符合期待的保证
def paragraph_9460 : Clause :=
  clause 9460 "@9460" "f25e747480b69c76" [
    express .provider .disclaimer .user [.«调处结果符合期待的保证»],
    express .external .disclaimer .user [.«调处决定责任»]
      { required := [.«作出调处决定»],
        excluded := [.«调处方故意», .«调处方重大过失»] },
    express .provider .disclaimer .user [.«调处决定责任»]
      { required := [.«平台作为调处方作出决定»],
        excluded := [.«调处方故意», .«调处方重大过失»] }]

-- 责任主体 · 不参与用户间交易，法定纠纷处理义务仍保留
def paragraph_9583 : Clause :=
  clause 9583 "@9583" "0f1a8449299c869a" [
    express .provider .disclaimer .user [.«用户身份履约能力及信息等担保»],
    express .provider .effect .user [.«签约未使平台成为交易方»],
    express .provider .noDuty .user [.«参与交易纠纷处理»] { excluded := [.«法律另有明确规定»] },
    express .user .liability .provider [.«独立承担相应法律责任»]
      { required := [.«个人行为引起投诉争议赔偿等»],
        excluded := [.«法律另有规定»] }]

-- 个人信息 · 使用社区服务时，平台可依公布政策收集存储使用披露保护个人信息
def paragraph_9807 : Clause :=
  clause 9807 "@9807" "d49a5411acf12406" [
    express .provider .permission .user [.«依公布政策收集存储使用披露保护个人信息»] { required := [.«使用社区服务»] },
    express .user .advice .provider [.«完整阅读隐私政策»]] (needs := ["闲鱼社区隐私政策"])

-- 非个人信息 · 下文区分展示和使用授权
def paragraph_9956 : Clause :=
  clause 9956 "5.2" "593240b601f56f9e" [] (reason := "下文区分展示和使用授权")

-- 第三方展示 · 已发布且物品商品或服务符合条件且为增加交易机会时，平台可能与外部渠道合作展示
def paragraph_9971 : Clause :=
  clause 9971 "5.2@9971" "eb9c0df7535608d6" [
    express .provider .possibility .user [.«与外部渠道合作展示»]
      { required := [.«已发布», .«物品商品或服务符合条件», .«为增加交易机会»] }]

-- 授权与保留 · 另行说明紧随权利不转移句，后句另以法律允许为限
def paragraph_10087 : Clause :=
  clause 10087 "5.2@10087" "78ccff618192ee13" [
    express .user .effect .provider [.«信息权利不因上传发布转移»]
      { required := [.«非个人信息», .«提供发布或服务中形成»],
        excluded := [.«另有说明»] },
    express .provider .permission .user [.«免费非独占不限地域使用非个人信息», .«存储复制修订编辑发布展示翻译分发», .«制作衍生并纳入其他作品», .«再许可第三方», .«以自身名义取证诉讼»]
      { required := [.«非个人信息», .«提供发布或服务中形成», .«法律允许»] },
    express .group .permission .user [.«免费非独占不限地域使用非个人信息», .«存储复制修订编辑发布展示翻译分发», .«制作衍生并纳入其他作品», .«再许可第三方», .«以自身名义取证诉讼»]
      { required := [.«属相应关联公司», .«非个人信息», .«提供发布或服务中形成», .«法律允许»] }]

-- 触发方式 · 服务使用中违法或违反本协议时，用户对应的效果为视为违约
def paragraph_10349 : Clause :=
  clause 10349 "@10349" "0214cfee5ea77f8e" [
    express .user .effect .provider [.«视为违约»] { alternatives := [.«服务使用中违法», .«违反本协议»] }]

-- 违法 · 服务使用中违法时，用户对应的效果为视为违约
def paragraph_10366 : Clause :=
  clause 10366 "6.1.(一)" "b7497412f10a73f6" [
    express .user .effect .provider [.«视为违约»] { required := [.«服务使用中违法»] }] (sources := [10349])

-- 违反约定 · 违反本协议时，用户对应的效果为视为违约
def paragraph_10391 : Clause :=
  clause 10391 "6.1.(二)" "df950f63764370fa" [
    express .user .effect .provider [.«视为违约»] { required := [.«违反本协议»] }] (sources := [10349])

-- 数据异常 · “否则”分别按任一项欠缺或两项均欠缺读，群体比对规则仍须另查
def paragraph_10404 : Clause :=
  clause 10404 "@10404" "dcfa2e734d0f622d" [
    express .provider .power .user [.«依规则约定认定程序标准», .«比对用户与群体数据认定违约»],
    express .user .duty .provider [.«充分举证», .«合理解释»] { required := [.«用户数据异常»] },
    express .user .effect .provider [.«被认定违约»]
      { required := [.«用户数据异常»],
        excluded := [.«充分举证»] } (reading := .eitherResponseMissing),
    express .user .effect .provider [.«被认定违约»]
      { required := [.«用户数据异常»],
        excluded := [.«合理解释»] } (reading := .eitherResponseMissing),
    express .user .effect .provider [.«被认定违约»]
      { required := [.«用户数据异常»],
        excluded := [.«充分举证», .«合理解释»] } (reading := .bothResponsesMissing)]
    (needs := ["闲鱼社区规则"])

-- 信息处置 · 社区发布信息构成违约时，平台有权依规则立即删除或屏蔽相关信息
def paragraph_10543 : Clause :=
  clause 10543 "@10543" "4b74034bd978d3fa" [
    express .provider .power .user [.«依规则立即删除或屏蔽相关信息»]
      { required := [.«社区发布信息构成违约»] }]
    (needs := ["信息处置规则"])

-- 行为限制 · 行为构成违约，平台内实施或站外影响平台及用户时，平台有权扣分、中止部分或全部服务
def paragraph_10594 : Clause :=
  clause 10594 "@10594" "7b875f60a23b3b64" [
    express .provider .power .user [.«扣分», .«中止部分或全部服务»]
      { required := [.«行为构成违约»],
        alternatives := [.«平台内实施», .«站外影响平台及用户»] },
    express .provider .power .user [.«查封账户», .«终止提供服务»] { required := [.«构成根本违约»] },
    express .provider .effect .user [.«无法再登录相应服务»]
      { required := [.«查封并终止服务»] }]
    (needs := ["行为处置规则"])

-- 风险传递 · 信息移交后由支付宝自行决定，区别于附件授权
def paragraph_10740 : Clause :=
  clause 10740 "@10740" "e480f56ebe342421" [
    express .provider .duty .external [.«依法按风险程度传递相应信息»]
      { required := [.«发生违约»],
        alternatives := [.«欺诈», .«售假», .«盗用账号等特定情形»] },
    express .provider .duty .external [.«依法按风险程度传递相应信息»]
      { alternatives := [.«危及他人交易安全风险», .«危及他人账户安全风险»] },
    express .external .power .user [.«自行决定取消收款止付等措施»] { required := [.«支付宝收到相应风险信息»] }]

-- 结果公示 · 已采取违约措施或行政或司法机关生效文书确认违法时，平台有权公示账户名行为及处理结果等
def paragraph_10875 : Clause :=
  clause 10875 "@10875" "3ba8e4f9cac3c9d0" [
    express .provider .power .user [.«公示账户名行为及处理结果等»]
      { alternatives := [.«已采取违约措施», .«行政或司法机关生效文书确认违法»] }]

-- 损失与划扣 · 区分第三人损失、怠于履行、公益目的及垫款裁量
def paragraph_10966 : Clause :=
  clause 10966 "6.3" "d3d4003d154025b8" [
    express .user .liability .provider [.«赔偿全部直接商誉和间接损失»]
      { alternatives := [.«自身行为使平台关联公司或支付宝受损», .«因用户行为遭第三人主张并负给付等义务»] },
    express .provider .power .user [.«指示支付宝划扣相应款项»]
      { alternatives := [.«用户行为致第三方损失», .«怠于履行调处决定», .«为保护社会公共利益»] } (reading := .independentGrounds),
    express .provider .power .user [.«指示支付宝划扣相应款项»]
      { required := [.«为保护社会公共利益»],
        alternatives := [.«用户行为致第三方损失», .«怠于履行调处决定»] } (reading := .publicInterestRequired),
    express .group .power .user [.«指示支付宝划扣相应款项»]
      { required := [.«属相应关联公司»],
        alternatives := [.«用户行为致第三方损失», .«怠于履行调处决定», .«为保护社会公共利益»] } (reading := .independentGrounds),
    express .group .power .user [.«指示支付宝划扣相应款项»]
      { required := [.«属相应关联公司», .«为保护社会公共利益»],
        alternatives := [.«用户行为致第三方损失», .«怠于履行调处决定»] } (reading := .publicInterestRequired),
    express .provider .power .user [.«自行决定是否垫付»] { required := [.«符合本项支付条件», .«支付宝余额不足»] },
    express .user .duty .provider [.«返还垫款并赔偿平台全部损失»] { required := [.«平台已垫付»] }]

-- 抵减追偿 · 应支付所述赔偿时，平台有权指示支付宝划扣赔偿款
def paragraph_11274 : Clause :=
  clause 11274 "6.3@11274" "14d034cae69d2612" [
    express .provider .power .user [.«指示支付宝划扣赔偿款»] { required := [.«应支付所述赔偿»] },
    express .provider .power .user [.«抵减本方或关联方其他协议权益», .«继续追偿»]
      { required := [.«应支付所述赔偿», .«支付宝款项不足»] },
    express .group .power .user [.«抵减其他协议权益», .«继续追偿»]
      { required := [.«属相应关联公司», .«应支付所述赔偿», .«支付宝款项不足»] }]
    (needs := ["其他协议"])

-- 向外关联 · 因严重违约闲鱼已终止本协议且保护平台秩序和消费者权益时，平台有权中止或终止其他协议合作
def paragraph_11387 : Clause :=
  clause 11387 "@11387" "42d4715381571081" [
    express .provider .power .user [.«中止或终止其他协议合作»]
      { required := [.«因严重违约闲鱼已终止本协议», .«保护平台秩序和消费者权益»] },
    express .group .power .user [.«中止或终止其他协议合作»]
      { required := [.«属相应关联公司», .«因严重违约闲鱼已终止本协议», .«保护平台秩序和消费者权益»] },
    express .provider .duty .user [.«按约通知»] { required := [.«已采取关联处理»] }] (needs := ["其他合作协议"])

-- 向内关联 · 相关协议明确关联约定且收到指令且维护平台秩序时，平台有权中止或终止本协议
def paragraph_11491 : Clause :=
  clause 11491 "@11491" "ea2d91bb074a4a0c" [
    express .provider .power .user [.«中止或终止本协议»]
      { required := [.«相关协议明确关联约定», .«收到指令», .«维护平台秩序»] },
    express .provider .duty .user [.«按约通知»]
      { required := [.«依外部指令进行关联处理»] }]
    (needs := ["与闲鱼及关联公司支付宝等所签协议"])

-- 联系资料 · 成为用户并接受服务时，用户应提供真实有效联系方式
def paragraph_11615 : Clause :=
  clause 11615 "@11615" "86658985826db67d" [
    express .user .duty .provider [.«提供真实有效联系方式»] { required := [.«成为用户并接受服务»] },
    express .user .duty .provider [.«及时更新联系方式»] { required := [.«联系方式变化»] },
    express .user .duty .provider [.«保持可联系»]]

-- 账号联系 · 平台对应的效果为接收站内即时信息的登录账号也是有效联系方式
def paragraph_11714 : Clause :=
  clause 11714 "@11714" "767ee7a991836780" [
    express .provider .effect .user [.«接收站内即时信息的登录账号也是有效联系方式»]]

-- 通知 · 发出通知时，平台应向一个或多个所列联系方式送达
def paragraph_11758 : Clause :=
  clause 11758 "@11758" "38e5dcd052719dd4" [
    express .provider .duty .user [.«向一个或多个所列联系方式送达»] { required := [.«发出通知»] },
    express .user .duty .provider [.«及时关注通知»]]

-- 营销退订 · 用户可经绑定手机邮箱取得商业信息
def paragraph_11827 : Clause :=
  clause 11827 "@11827" "3bba9f128700c020" [
    express .user .permission .provider [.«经绑定手机邮箱取得商业信息»],
    express .user .permission .provider [.«使用退订功能»] { required := [.«不愿接收商业信息»] }]

-- 通知送达 · 依约电子书面通知且发送成功时，平台对应的效果为视为平台通知送达
def paragraph_11916 : Clause :=
  clause 11916 "@11916" "6de2977dabd635f2" [
    express .provider .effect .user [.«视为平台通知送达»] { required := [.«依约电子书面通知», .«发送成功»] },
    express .provider .effect .user [.«视为平台通知送达»]
      { required := [.«按提供地址交邮», .«交邮后满五个自然日»] }] (sources := [11714])

-- 司法送达 · 仅表述合同约定
def paragraph_12058 : Clause :=
  clause 12058 "@12058" "0dba62664bffd331" [
    express .authority .permission .user [.«按登记更新联系方式电子送达或邮寄»] { required := [.«平台交易纠纷»] },
    express .user .effect .provider [.«指定注册更新联系方式和旺旺号及法定或提供的有效地址»] { required := [.«平台交易纠纷»] },
    express .authority .effect .user [.«按约发出视为送达»] { required := [.«平台交易纠纷», .«向指定联系方式发出法律文书»] }]

-- 多路送达 · 平台交易纠纷时，有权机关可采用一种或多种约定方式
def paragraph_12262 : Clause :=
  clause 12262 "@12262" "27f2af4b22b38514" [
    express .authority .permission .user [.«采用一种或多种约定方式»] { required := [.«平台交易纠纷»] },
    express .authority .effect .user [.«多路取最早送达时间»]
      { required := [.«平台交易纠纷», .«已采用多路送达»] }] (sources := [12058])

-- 适用阶段 · 平台交易纠纷时，用户对应的效果为送达约定适用于各司法阶段
def paragraph_12332 : Clause :=
  clause 12332 "@12332" "03ecf75995adcdc7" [
    express .user .effect .provider [.«送达约定适用于各司法阶段»]
      { required := [.«平台交易纠纷»] }] (sources := [12058])

-- 及时更新 · 用户应保证法律文书联系方式准确有效实时更新
def paragraph_12389 : Clause :=
  clause 12389 "@12389" "6091b308871c31c3" [
    express .user .duty .provider [.«保证法律文书联系方式准确有效实时更新»],
    express .user .liability .provider [.«承担法律文书迟延或无法送达的相应后果»]
      { required := [.«未能及时或有效送达»],
        alternatives := [.«因联系方式不确切», .«因未及时告知变更»] }] (sources := [12058])

-- 用户终止 · 列出用户选择的三种渠道
def paragraph_12504 : Clause :=
  clause 12504 "@12504" "34b7dc9bfc9fb2aa" [] (reason := "列出用户选择的三种渠道")

-- 注销 · 满足公示注销条件且通过应用设置注销账户时，用户有权终止协议
def paragraph_12531 : Clause :=
  clause 12531 "8.1.(一)" "acd0bfa081dbe48f" [
    express .user .power .provider [.«终止协议»]
      { required := [.«满足公示注销条件», .«通过应用设置注销账户»] }] (sources := [12504])
    (needs := ["闲鱼社区公示注销条件"])

-- 生效前退出 · 变更生效前且停止使用且明示拒绝变更时，用户有权终止协议
def paragraph_12582 : Clause :=
  clause 12582 "8.1.(二)" "5c25137500f93e10" [
    express .user .power .provider [.«终止协议»]
      { required := [.«变更生效前», .«停止使用», .«明示拒绝变更»] }] (sources := [12504])

-- 明示退出 · 明示不愿继续使用且符合服务终止条件时，用户有权终止协议
def paragraph_12611 : Clause :=
  clause 12611 "8.1.(三)" "602797b286def245" [
    express .user .power .provider [.«终止协议»]
      { required := [.«明示不愿继续使用», .«符合服务终止条件»] }] (sources := [12504])
    (needs := ["服务终止条件"])

-- 平台终止 · 列出平台可通知终止的情形
def paragraph_12642 : Clause :=
  clause 12642 "@12642" "9573677d72a707ca" [] (reason := "列出平台可通知终止的情形")

-- 依约终止 · 用户违约且依违约条款终止时，平台有权通知终止协议
def paragraph_12681 : Clause :=
  clause 12681 "8.1.(一)@12681" "6e84d4bc5c7a48da" [
    express .provider .power .user [.«通知终止协议»]
      { required := [.«用户违约», .«依违约条款终止»] }] (sources := [12642])

-- 配合处置 · 在闲鱼平台且导致闲鱼有义务配合处置，欺诈或发布或销售假冒伪劣侵权商品或侵害他人合法权益或其他严重违法违约时，平台有权通知终止协议
def paragraph_12709 : Clause :=
  clause 12709 "8.1.(二)@12709" "f933824c0c6389b6" [
    express .provider .power .user [.«通知终止协议»]
      { required := [.«在闲鱼平台», .«导致闲鱼有义务配合处置»],
        alternatives := [.«欺诈», .«发布或销售假冒伪劣侵权商品», .«侵害他人合法权益», .«其他严重违法违约»] }] (sources := [12642])

-- 其他事由 · 其他应当终止服务的情况时，平台有权通知终止协议
def paragraph_12770 : Clause :=
  clause 12770 "8.1.(三)@12770" "ff813882b928f87e" [
    express .provider .power .user [.«通知终止协议»]
      { required := [.«其他应当终止服务的情况»] }] (sources := [12642])

-- 信息披露 · 协议终止，排除法律另有明确规定时，平台无须向用户或其指定方披露账户信息
def paragraph_12799 : Clause :=
  clause 12799 "@12799" "3bc538982a59003a" [
    express .provider .noDuty .user [.«向用户或其指定方披露账户信息»]
      { required := [.«协议终止»],
        excluded := [.«法律另有明确规定»] }]

-- 法定范围 · 后列存续权限均以法律允许为前提
def paragraph_12852 : Clause :=
  clause 12852 "@12852" "5898595fb81d528e" [] (reason := "后列存续权限均以法律允许为前提")

-- 信息留存 · 协议终止且信息留存平台且法律允许时，平台可继续保存第五条信息
def paragraph_12886 : Clause :=
  clause 12886 "8.2.(一)" "fb28e23f093554ec" [
    express .provider .permission .user [.«继续保存第五条信息»]
      { required := [.«协议终止», .«信息留存平台», .«法律允许»] }] (sources := [12852])

-- 过往追责 · 协议终止且存在过往违约且法律允许时，平台有权继续追究违约责任
def paragraph_12917 : Clause :=
  clause 12917 "8.2.(二)" "cc33d6a97e4e23e5" [
    express .provider .power .user [.«继续追究违约责任»]
      { required := [.«协议终止», .«存在过往违约», .«法律允许»] }] (sources := [12852])

-- 交易延续 · 协议终止且存续期间订单时，平台有权通知交易相对方、依相对方意愿决定是否关闭订单
def paragraph_12950 : Clause :=
  clause 12950 "@12950" "9b5a00aa7aa91c83" [
    express .provider .power .user [.«通知交易相对方», .«依相对方意愿决定是否关闭订单»]
      { required := [.«协议终止», .«存续期间订单»] },
    express .user .duty .otherUser [.«继续履行协议及订单»]
      { required := [.«协议终止», .«存续期间订单», .«相对方要求继续履行»] },
    express .user .liability .provider [.«承担由此损失或额外费用»]
      { required := [.«协议终止», .«存续期间订单», .«相对方要求继续履行»] }]

-- 适用法 · 双方对应的效果为适用中国大陆法律
def paragraph_13090 : Clause :=
  clause 13090 "@13090" "ac17b762ed72f44b" [
    express .parties .effect .provider [.«适用中国大陆法律»],
    express .parties .effect .provider [.«参照商业或行业惯例»] { excluded := [.«法律有相关规定»] }]

-- 管辖 · 与平台服务有关争议时，双方对应的效果为双方协商
def paragraph_13170 : Clause :=
  clause 13170 "@13170" "5d7bbf926358d67f" [
    express .parties .effect .provider [.«双方协商»] { required := [.«与平台服务有关争议»] },
    express .parties .permission .authority [.«向被告所在地有管辖权法院起诉»]
      { required := [.«与平台服务有关争议», .«协商不成»] }]

-- 可分性 · 条款废止或条款无效或条款不可执行时，双方对应的效果为条款可分且其余效力执行力保留
def paragraph_13249 : Clause :=
  clause 13249 "@13249" "594f44b81838c9f1" [
    express .parties .effect .provider [.«条款可分且其余效力执行力保留»]
      { alternatives := [.«条款废止», .«条款无效», .«条款不可执行»] }]

-- 境外用户 · 以实际认定为准，地域须另验支持，明列美国未开放
def paragraph_13308 : Clause :=
  clause 13308 "@13308" "77b9348f39ade15d" [
    express .provider .priority .user [.«境外版取代大陆版»]
      { required := [.«已认定境外用户»] }
      (takesPriority := ["境外版闲鱼用户服务协议"]),
    express .provider .effect .user [.«由境外主体独立提供服务»] { required := [.«已认定境外用户», .«地区实际开放»] },
    express .provider .possibility .user [.«无法正常使用»]
      { required := [.«境外用户»],
        excluded := [.«同意境外版»] },
    express .provider .power .user [.«按所列线索识别为境外用户»]
      { excluded := [.«实名境内», .«绑定境内手机号且未认证境外身份»],
        alternatives := [.«实名境外», .«境外手机号注册», .«境外以邮箱或第三方号注册», .«其他合理推断»] },
    express .provider .effect .user [.«不面向该地提供相关服务»]
      { alternatives := [.«美国», .«其他未实际开放地区»] }]
    (needs := ["境外版闲鱼用户服务协议", "闲鱼支持地区页面"])

-- 索引 · 平台对应的效果为关键词不限制解释
def paragraph_13668 : Clause :=
  clause 13668 "@13668" "91c244ec1597198d" [
    express .provider .effect .user [.«关键词不限制解释»]]

-- 附件受托者 · 支付宝支付科技公司等支付机构均列入
def paragraph_13739 : Clause :=
  clause 13739 "@13739" "88a1b2aba91ea308" [] (sources := [1192]) (reason := "支付宝支付科技公司等支付机构均列入")

-- 余额与在途款 · 与软件许可项下卖家授权的签约人不同
def paragraph_13758 : Clause :=
  clause 13758 "@13758" "3f58c9e82b53a2df" [
    express .external .permission .user [.«止付支付账户余额及待结算款», .«支付账户余额及待结算款»]
      { required := [.«本协议有效期内», .«依约收到浙江闲鱼指示»] }] (sources := [1260, 13739])

def agreement : Agreement where
  version := "alibaba-xianyu-community-cn-2907474acefd8118"
  operator := "浙江阿里巴巴闲鱼网络科技有限公司"
  clauses := [
    paragraph_78, paragraph_91, paragraph_199, paragraph_319,
    paragraph_376, paragraph_411, paragraph_596, paragraph_700,
    paragraph_816, paragraph_915, paragraph_939, paragraph_1144,
    paragraph_1192, paragraph_1226, paragraph_1260, paragraph_1357,
    paragraph_1448, paragraph_1766, paragraph_1830, paragraph_1994,
    paragraph_2128, paragraph_2239, paragraph_2361, paragraph_2427,
    paragraph_2507, paragraph_2671, paragraph_2780, paragraph_2875,
    paragraph_3023, paragraph_3218, paragraph_3328, paragraph_3418,
    paragraph_3558, paragraph_3698, paragraph_3828, paragraph_3957,
    paragraph_4174, paragraph_4430, paragraph_4575, paragraph_4608,
    paragraph_4629, paragraph_4667, paragraph_4690, paragraph_4723,
    paragraph_4755, paragraph_4833, paragraph_4882, paragraph_5217,
    paragraph_5382, paragraph_5571, paragraph_5698, paragraph_5796,
    paragraph_5926, paragraph_6032, paragraph_6198, paragraph_6254,
    paragraph_6269, paragraph_6289, paragraph_6309, paragraph_6323,
    paragraph_6355, paragraph_6369, paragraph_6602, paragraph_6697,
    paragraph_6714, paragraph_6792, paragraph_6808, paragraph_6917,
    paragraph_6993, paragraph_7035, paragraph_7132, paragraph_7190,
    paragraph_7239, paragraph_7254, paragraph_7506, paragraph_7722,
    paragraph_7873, paragraph_8242, paragraph_8321, paragraph_8344,
    paragraph_8592, paragraph_8737, paragraph_8863, paragraph_8943,
    paragraph_8980, paragraph_9011, paragraph_9066, paragraph_9277,
    paragraph_9460, paragraph_9583, paragraph_9807, paragraph_9956,
    paragraph_9971, paragraph_10087, paragraph_10349, paragraph_10366,
    paragraph_10391, paragraph_10404, paragraph_10543, paragraph_10594,
    paragraph_10740, paragraph_10875, paragraph_10966, paragraph_11274,
    paragraph_11387, paragraph_11491, paragraph_11615, paragraph_11714,
    paragraph_11758, paragraph_11827, paragraph_11916, paragraph_12058,
    paragraph_12262, paragraph_12332, paragraph_12389, paragraph_12504,
    paragraph_12531, paragraph_12582, paragraph_12611, paragraph_12642,
    paragraph_12681, paragraph_12709, paragraph_12770, paragraph_12799,
    paragraph_12852, paragraph_12886, paragraph_12917, paragraph_12950,
    paragraph_13090, paragraph_13170, paragraph_13249, paragraph_13308,
    paragraph_13668, paragraph_13739, paragraph_13758]

end Lean4Terms.Corporations.Alibaba.Xianyu.CN.Community.Effective20260615H2907474a
