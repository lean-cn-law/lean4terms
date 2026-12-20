import Lean4Terms.Domains.Terms.Agreement

namespace Lean4Terms.Corporations.Alibaba.Quark.CN.UserAgreement.Effective20261016H5943c755

open Lean4Terms.Agreements

-- 欢迎 · 使用夸克
def paragraph_75 : Clause :=
  clause 75 "@75" "3af9396d5fdd1e41" [] (reason := "使用夸克")

-- 审阅 · 用户应使用前认真阅读理解尤免责限制和争议法律
def paragraph_91 : Clause :=
  clause 91 "@91" "4047c49881c1192e" [
    express .user .duty .provider [.«使用前认真阅读理解尤免责限制和争议法律»],
    express .minor .duty .provider [.«监护人陪同阅读»] { required := [.«未满十八岁»] },
    express .provider .duty .user [.«加粗下划线等提示重大权益条款»],
    express .user .permission .provider [.«联系咨询建议»]]

-- 接受 · 下载或安装或使用或注册或登录或使用相关服务时，用户对应的效果为视为已读懂并接受全部条款成为用户
def paragraph_280 : Clause :=
  clause 280 "@280" "47ee19d0bb1628f8" [
    express .user .effect .provider [.«视为已读懂并接受全部条款成为用户»]
      { alternatives := [.«下载», .«安装», .«使用», .«注册», .«登录», .«使用相关服务»] },
    express .parties .effect .provider [.«覆盖全部服务»],
    express .provider .possibility .user [.«不定期更新»]
      { alternatives := [.«法规变化», .«维护交易秩序», .«保护消费者», .«业务变化»] },
    express .provider .duty .user [.«至少提前七日公告或其他合理通知»] { required := [.«实质影响用户权义的变更»] },
    express .user .duty .provider [.«立即停用»] { required := [.«不同意任何条款»] },
    express .user .effect .provider [.«视为接受最新约束»] { required := [.«继续使用或操作»] }]

-- 形态 · 网站应用小程序H5和未来产品形态
def paragraph_557 : Clause :=
  clause 557 "1.1" "8ccdbe1d4f2ef1eb" [] (reason := "网站应用小程序H5和未来产品形态")

-- 主体 · 广州市动悦信息技术有限公司
def paragraph_642 : Clause :=
  clause 642 "1.2" "4a9828ec9dd46921" [] (reason := "广州市动悦信息技术有限公司")

-- 关联 · 相关主体对应的效果为按集团最新上市年报披露含优视科技中国及广州动景等
def paragraph_684 : Clause :=
  clause 684 "1.3" "5c2aa2bf43415b43" [
    express .group .effect .provider [.«按集团最新上市年报披露含优视科技中国及广州动景等»]] (needs := ["阿里巴巴集团最新上市年报"])

-- 代理 · 无需实时干预的自主或半自主代表搜索点击等，约束使用部署和协助第三人
def paragraph_791 : Clause :=
  clause 791 "1.4" "9b3bc4c697b02f90" [
    express .user .ban .provider [.«模拟人类访问操作调用夸克»]
      { required := [.«AI代理或非人工技术»] } (ways := [.direct, .deploy, .assist])]

-- 交互 · AI代理或非人工技术且模拟人类操作时，用户不得自动执行搜索点击翻页播放收藏等
def paragraph_1023 : Clause :=
  clause 1023 "1.4(1)" "4b2a8c7743663d23" [
    express .user .ban .provider [.«自动执行搜索点击翻页播放收藏等»]
      { required := [.«AI代理或非人工技术», .«模拟人类操作»] } (ways := [.direct, .deploy, .assist])] (sources := [791])

-- 批量 · AI代理或非人工技术且模拟人类操作时，用户不得批量请求平台内容数据
def paragraph_1052 : Clause :=
  clause 1052 "1.4(2)" "d6a1b5be236e3653" [
    express .user .ban .provider [.«批量请求平台内容数据»]
      { required := [.«AI代理或非人工技术», .«模拟人类操作»] } (ways := [.direct, .deploy, .assist])] (sources := [791])

-- 嵌入 · AI代理或非人工技术且模拟人类操作时，用户不得嵌入第三方AI系统充当响应或知识来源
def paragraph_1073 : Clause :=
  clause 1073 "1.4(3)" "97a174b86901106b" [
    express .user .ban .provider [.«嵌入第三方AI系统充当响应或知识来源»]
      { required := [.«AI代理或非人工技术», .«模拟人类操作»] } (ways := [.direct, .deploy, .assist])] (sources := [791])

-- 数据 · AI代理或非人工技术且模拟人类操作时，用户不得接口界面规模采集清洗或训练
def paragraph_1102 : Clause :=
  clause 1102 "1.4(4)" "f524a4398a9df288" [
    express .user .ban .provider [.«接口界面规模采集清洗或训练»]
      { required := [.«AI代理或非人工技术», .«模拟人类操作»] } (ways := [.direct, .deploy, .assist])] (sources := [791])

-- 生成 · 分项受上文约束与独立禁止两读，后者与后文使用规范联查
def paragraph_1135 : Clause :=
  clause 1135 "1.4(5)" "d515ec028828cb34" [
    express .user .ban .provider [.«以夸克AI工具生成内容»]
      { required := [.«AI代理或非人工技术», .«模拟人类操作»] } (ways := [.direct, .deploy, .assist]) (reading := .asAgent),
    express .user .ban .provider [.«以夸克AI工具生成内容»] (ways := [.direct, .deploy, .assist]) (reading := .independentExample)] (sources := [791])

-- 生效 · 双方对应的效果为确认接受与使用孰先生效
def paragraph_1161 : Clause :=
  clause 1161 "2.1" "ebf1b06c6c84e326" [
    express .parties .effect .provider [.«确认接受与使用孰先生效»]]

-- 组成 · 双方对应的效果为隐私儿童网盘会员学习及新增规则并入
def paragraph_1215 : Clause :=
  clause 1215 "2.2" "cb02930d7b84ed69" [
    express .parties .effect .provider [.«隐私儿童网盘会员学习及新增规则并入»],
    express .user .effect .provider [.«视为同意遵守相应规则»]
      { required := [.«使用相应服务»] }]
    (needs := ["基本功能隐私政策@AKD", "儿童规则", "网盘会员协议", "夸克学习服务协议@AKL", "新增协议及规则"])

-- 新增 · 排除另有明示时，双方对应的效果为新功能产品服务适用本协议
def paragraph_1328 : Clause :=
  clause 1328 "2.3" "e629706d339d711b" [
    express .parties .effect .provider [.«新功能产品服务适用本协议»] { excluded := [.«另有明示»] }]

-- 版本 · 平台可能开发各端版本
def paragraph_1378 : Clause :=
  clause 1378 "3.1" "6b81d75e7cfea1fa" [
    express .provider .possibility .user [.«开发各端版本»],
    express .user .duty .provider [.«按需选合适版本安装»],
    express .provider .disclaimer .user [.«正常使用保证和损失责任»] { required := [.«非授权第三方获取软件或同名程序»] }]

-- 三类 · 平台对应的效果为提供基础增值和第三方服务
def paragraph_1530 : Clause :=
  clause 1530 "3.2" "a16a4ccd5f63188f" [
    express .provider .effect .user [.«提供基础增值和第三方服务»]]

-- 基础 · 平台对应的效果为包含登录搜索发布存储客服安全等、按输入自动生成搜索结果
def paragraph_1556 : Clause :=
  clause 1556 "3.2(1)" "084830ba7776f7c8" [
    express .provider .effect .user [.«包含登录搜索发布存储客服安全等», .«按输入自动生成搜索结果»],
    express .provider .effect .user [.«自动检索第三方链接»] { required := [.«大模型搜索识别联网意图»] },
    express .provider .disclaimer .user [.«第三方结果内容承诺及责任»]] (sources := [1530])

-- 增值 · 涵盖小说网盘文档小游戏扫描王健康助手及CueMe喵拍作文学习助手暂名Live等AI和运营教育服务
def paragraph_1796 : Clause :=
  clause 1796 "3.2(2)" "619be4720ad2b7a9" [] (sources := [1530]) (reason := "涵盖小说网盘文档小游戏扫描王健康助手及CueMe喵拍作文学习助手暂名Live等AI和运营教育服务")

-- 三方 · SDK支付智能小程序等服务另列
def paragraph_1925 : Clause :=
  clause 1925 "3.2(3)" "a6d764f9a48e13b5" [] (sources := [1530]) (reason := "SDK支付智能小程序等服务另列")

-- 更新 · 平台可能更新或改变限制功能
def paragraph_2001 : Clause :=
  clause 2001 "3.3" "e8845166b9a8e5e5" [
    express .provider .possibility .user [.«更新或改变限制功能»],
    express .user .permission .provider [.«手动设置许可更新并选择是否接受»],
    express .provider .disclaimer .user [.«最新服务保证»] { required := [.«选择不更新»] },
    express .user .liability .provider [.«因未更新带来的损失»]]

-- 设备 · 使用各项功能时，用户应联网并负担流量费
def paragraph_2150 : Clause :=
  clause 2150 "3.4" "db9f7649fd5b4117" [
    express .user .duty .provider [.«联网并负担流量费»] { required := [.«使用各项功能»] }]

-- 收费 · 平台对应的效果为提供免费和收费服务
def paragraph_2193 : Clause :=
  clause 2193 "3.5" "cac2543f4ea8ddb4" [
    express .provider .effect .user [.«提供免费和收费服务»],
    express .provider .duty .user [.«明示取得同意»] { required := [.«提供收费服务»] },
    express .provider .priority .user [.«付费权益»] (takesPriority := ["相应收费产品规则"]),
    express .user .effect .provider [.«视为同意收费规则»]
      { required := [.«付费接受服务»] }]
    (needs := ["相应收费产品规则"])

-- 变价 · 平台有权单方修改收费服务标准方式费用和条款
def paragraph_2278 : Clause :=
  clause 2278 "3.5@2278" "3070ac32812bc4fe" [
    express .provider .power .user [.«单方修改收费服务标准方式费用和条款»],
    express .group .power .user [.«单方修改收费服务标准方式费用和条款»] { required := [.«属关联公司»] },
    express .provider .possibility .user [.«部分服务改收费»],
    express .user .effect .provider [.«不能继续使用相关服务»] { required := [.«已开始收费», .«拒绝支付»] },
    express .provider .effort .user [.«网页公告或其他有效通知»] { required := [.«收费相关变更»] }]

-- 许可 · 用户可个人不可转让不可撤销非排他使用软件
def paragraph_2432 : Clause :=
  clause 2432 "3.6" "6c7293d0fddfa22d" [
    express .user .permission .provider [.«个人不可转让不可撤销非排他使用软件»],
    express .user .effect .provider [.«本授权不涵盖商业销售复制分发等可能损权行为»],
    express .provider .effect .user [.«保留未明示授予权利»]]

-- 保密 · 平台对应的效果为履约使用取得的夸克相关信息属公司专有保密信息
def paragraph_2537 : Clause :=
  clause 2537 "3.7" "195e67a37d52f27d" [
    express .provider .effect .user [.«履约使用取得的夸克相关信息属公司专有保密信息»],
    express .user .duty .provider [.«严格保密且中止终止后持续»],
    express .user .ban .provider [.«用于使用服务以外目的或许可他人如此使用», .«向第三方披露夸克保密信息»]]

-- 用途 · 排除双方另有约定时，用户不得超出非商业个人研究学习使用夸克及AI生成内容
def paragraph_2718 : Clause :=
  clause 2718 "3.8" "a27fc6bf470a4274" [
    express .user .ban .provider [.«超出非商业个人研究学习使用夸克及AI生成内容»] { excluded := [.«双方另有约定»] }]

-- 登录 · 用户可手机或第三方账号登录
def paragraph_2771 : Clause :=
  clause 2771 "4.1" "ed4c0f839bc96108" [
    express .user .permission .provider [.«手机或第三方账号登录»],
    express .user .duty .provider [.«同时遵守第三方实名规定»] { required := [.«第三方账号登录»] },
    express .user .duty .provider [.«先提供手机号验身»] { required := [.«使用依法需实名的特定服务»] }]

-- 界面 · 使用依法要求注册登录服务时，用户应注册登录
def paragraph_2925 : Clause :=
  clause 2925 "4.1@2925" "26e8dff9e409ac4a" [
    express .user .duty .provider [.«注册登录»] { required := [.«使用依法要求注册登录服务»] },
    express .provider .duty .user [.«界面提示需注册登录»] { required := [.«服务依法要求注册登录»] },
    express .provider .effect .user [.«不能继续供给该服务»]
      { required := [.«服务依法要求注册登录»],
        alternatives := [.«拒绝注册», .«拒绝登录»] }]

-- 核验 · 用户应保管账号密码
def paragraph_2995 : Clause :=
  clause 2995 "4.2" "46cf902f2eb93065" [
    express .user .duty .provider [.«保管账号密码»],
    express .user .liability .provider [.«账号下全部行为法律责任»],
    express .provider .duty .user [.«依法不时核验»] { required := [.«法律明确要求核验»] },
    express .user .duty .provider [.«配合提供最新真实完整有效资料»] { required := [.«法律明确要求核验»] }]

-- 失联 · 最后资料联系未果或未及时提供真实完整准确资料或资料明显不实或机关核实资料无效时，用户承担的责任为给各方造成的损失及不利后果
def paragraph_3116 : Clause :=
  clause 3116 "4.2@3116" "bac2b62e1e004097" [
    express .user .liability .provider [.«给各方造成的损失及不利后果»]
      { alternatives := [.«最后资料联系未果», .«未及时提供真实完整准确资料», .«资料明显不实», .«机关核实资料无效»] },
    express .provider .power .user [.«询问要求整改或重新认证直至中止终止服务»]
      { alternatives := [.«最后资料联系未果», .«未及时提供真实完整准确资料», .«资料明显不实», .«机关核实资料无效»] },
    express .provider .disclaimer .user [.«相应责任»]
      { required := [.«因资料问题采取措施»],
        excluded := [.«法律明确规定»] }]

-- 注册 · 平台对应的效果为账号所有权归公司
def paragraph_3289 : Clause :=
  clause 3289 "4.3" "b0c1ba95d439135a" [
    express .provider .effect .user [.«账号所有权归公司»],
    express .user .effect .provider [.«取得账号成为用户»]
      { required := [.«按指引填资料», .«已读同意协议», .«完成全部注册程序»] }]

-- 关联 · 平台对应的效果为账号关联全部登录使用服务的会员状态和资产
def paragraph_3364 : Clause :=
  clause 3364 "4.3@3364" "758ef1cabb76c199" [
    express .provider .effect .user [.«账号关联全部登录使用服务的会员状态和资产»]]

-- 资料 · 已注册时，用户应注册信息内容形式合法
def paragraph_3410 : Clause :=
  clause 3410 "4.3@3410" "1bf254ea685f70e3" [
    express .user .duty .provider [.«注册信息内容形式合法»] { required := [.«已注册»] },
    express .provider .power .user [.«不通知限改暂停注销或收回等»]
      { alternatives := [.«发现虚假骗注», .«发现注册信息违法不良»] },
    express .user .liability .provider [.«资料清空等损失»] { required := [.«因违规注册被处置»] }]

-- 找回 · 用户应妥善保管账号
def paragraph_3543 : Clause :=
  clause 3543 "4.4" "97148ae7362f3518" [
    express .user .duty .provider [.«妥善保管账号»],
    express .provider .power .user [.«拒绝找回并视情况冻结封号»] { alternatives := [.«转让买卖出借致纠纷», .«无法判断归属»] }]

-- 编辑 · 一般情况时，用户可按产品规则浏览修改自交信息
def paragraph_3624 : Clause :=
  clause 3624 "4.5" "3d26eb28ba033703" [
    express .user .permission .provider [.«按产品规则浏览修改自交信息»] { required := [.«一般情况»] },
    express .user .possibility .provider [.«不能修改初始及验证资料»] { required := [.«安全身份识别需要»] }]

-- 闲置 · 未用账号或未以其他方式登录，按任一未发生和两种途径均未发生两读，对理财产品的协助不排除清理
def paragraph_3709 : Clause :=
  clause 3709 "4.6" "876a593bc704d784" [
    express .provider .power .user [.«注销闲置账号»]
      { alternatives := [.«连续六月未用夸克账号», .«连续六月未以认可其他方式登录»] } (reading := .anyIdle),
    express .provider .power .user [.«注销闲置账号»]
      { required := [.«连续六月未用夸克账号», .«连续六月未以认可其他方式登录»] } (reading := .neitherActive),
    express .user .effect .provider [.«不能凭原登录名登录使用»] { required := [.«闲置账号已注销»] },
    express .provider .duty .user [.«合理范围协助处理»] { alternatives := [.«关联理财产品», .«待处理交易», .«账号有余额»] },
    express .user .duty .provider [.«按提示处理»] { alternatives := [.«关联理财产品», .«待处理交易», .«账号有余额»] },
    express .user .duty .provider [.«主动登录按指引解绑»] { required := [.«停用关联手机号»] }]

-- 处置 · 行为违法违约或法律法规或有权机关要求时，平台有权注销账号
def paragraph_3922 : Clause :=
  clause 3922 "4.7(1)" "792bfae5f66b00d8" [
    express .provider .power .user [.«注销账号»] { alternatives := [.«行为违法违约», .«法律法规或有权机关要求»] }]

-- 主动 · 主动申请注销时，用户应阅读注销页面及隐私政策与注销协议
def paragraph_3990 : Clause :=
  clause 3990 "4.7(2)" "5e3a3b346896dfcd" [
    express .user .duty .provider [.«阅读注销页面及隐私政策与注销协议»] { required := [.«主动申请注销»] },
    express .user .permission .provider [.«联系客服»]
      { required := [.«注销遇到问题»] }]
    (needs := ["夸克隐私政策", "夸克账号注销协议"])

-- 设备 · 前五次自由，第六次计入七日限制时分别考虑第五次是否也计入回看
def paragraph_4090 : Clause :=
  clause 4090 "4.8" "61bbc36829ebbba5" [
    express .user .permission .provider [.«删除设备»] { required := [.«换机删除», .«属于前五次»] },
    express .user .permission .provider [.«删除设备»]
      { required := [.«换机删除», .«第六次及以后»],
        excluded := [.«七日窗口已有受限删除»] } (reading := .fromSixth),
    express .user .ban .provider [.«删除设备»]
      { required := [.«换机删除», .«第六次及以后», .«七日窗口已有受限删除»] } (reading := .fromSixth),
    express .user .permission .provider [.«删除设备»]
      { required := [.«换机删除», .«第六次及以后»],
        excluded := [.«七日窗口已有任意删除»] } (reading := .rollingWeek),
    express .user .ban .provider [.«删除设备»]
      { required := [.«换机删除», .«第六次及以后», .«七日窗口已有任意删除»] } (reading := .rollingWeek)]

-- 隐私 · 平台应合理保护个人隐私
def paragraph_4203 : Clause :=
  clause 4203 "5.1" "7171d907c4e46fc2" [
    express .provider .duty .user [.«合理保护个人隐私»],
    express .provider .ban .user [.«向第三方提供个人隐私»]
      { excluded := [.«用户同意», .«法规另定»] }]
    (needs := ["基本功能隐私政策@AKD"])

-- 敏感 · 用户应核对是否含他人人格个人信息知识产权商业秘密等敏感内容
def paragraph_4304 : Clause :=
  clause 4304 "5.2" "2d42861dc7ae9abc" [
    express .user .duty .provider [.«核对是否含他人人格个人信息知识产权商业秘密等敏感内容»] (ways := [.upload, .input, .publish]),
    express .user .duty .provider [.«获权利人授权且授权平台为服务处理»]
      { required := [.«包含他人敏感内容»] } (ways := [.upload, .input, .publish])]

-- 禁止 · 覆盖发布传播和从事所列行为
def paragraph_4433 : Clause :=
  clause 4433 "@4433" "4e9c0ec8537e3a6f" [] (reason := "覆盖发布传播和从事所列行为")

-- 原则 · 用户不得反宪法原则信息
def paragraph_4462 : Clause :=
  clause 4462 "6.1(1)" "e669c04afcd20959" [
    express .user .ban .provider [.«反宪法原则信息»] (ways := [.publish, .distribute, .direct])] (sources := [4433])

-- 安全 · 用户不得危害国安泄密颠覆破坏统一信息
def paragraph_4480 : Clause :=
  clause 4480 "6.1(2)" "9117cc5329f43cd1" [
    express .user .ban .provider [.«危害国安泄密颠覆破坏统一信息»] (ways := [.publish, .distribute, .direct])] (sources := [4433])

-- 荣誉 · 用户不得损害国家荣誉和利益
def paragraph_4513 : Clause :=
  clause 4513 "6.1(3)" "93175e18ad486cec" [
    express .user .ban .provider [.«损害国家荣誉和利益»] (ways := [.publish, .distribute, .direct])] (sources := [4433])

-- 民族 · 用户不得煽动民族仇恨歧视破坏团结
def paragraph_4528 : Clause :=
  clause 4528 "6.1(4)" "b063559dcf9e4027" [
    express .user .ban .provider [.«煽动民族仇恨歧视破坏团结»] (ways := [.publish, .distribute, .direct])] (sources := [4433])

-- 宗教 · 用户不得破坏宗教政策宣扬邪教和封建迷信
def paragraph_4552 : Clause :=
  clause 4552 "6.1(5)" "519d21c415a4c03f" [
    express .user .ban .provider [.«破坏宗教政策宣扬邪教和封建迷信»] (ways := [.publish, .distribute, .direct])] (sources := [4433])

-- 谣言 · 用户不得散布谣言扰乱社会秩序稳定
def paragraph_4576 : Clause :=
  clause 4576 "6.1(6)" "1646449820cefdba" [
    express .user .ban .provider [.«散布谣言扰乱社会秩序稳定»] (ways := [.publish, .distribute, .direct])] (sources := [4433])

-- 暴力 · 用户不得散布淫秽色情赌博暴力凶杀恐怖教唆犯罪
def paragraph_4600 : Clause :=
  clause 4600 "6.1(7)" "b10ae5fa2117d31e" [
    express .user .ban .provider [.«散布淫秽色情赌博暴力凶杀恐怖教唆犯罪»] (ways := [.publish, .distribute, .direct])] (sources := [4433])

-- 侵权 · 用户不得侮辱诽谤侵害名誉隐私等权益
def paragraph_4631 : Clause :=
  clause 4631 "6.1(8)" "74d2e2d451e61720" [
    express .user .ban .provider [.«侮辱诽谤侵害名誉隐私等权益»] (ways := [.publish, .distribute, .direct])] (sources := [4433])

-- 知产 · 用户不得侵犯公司或第三人知识产权商业秘密等
def paragraph_4662 : Clause :=
  clause 4662 "6.1(9)" "e0459aeb577e7cab" [
    express .user .ban .provider [.«侵犯公司或第三人知识产权商业秘密等»] (ways := [.publish, .distribute, .direct])] (sources := [4433])

-- 英烈 · 用户不得歪曲否定英烈事迹精神或侵害英烈姓名肖像名誉荣誉
def paragraph_4694 : Clause :=
  clause 4694 "6.1(10)" "7dc28b94b73c75df" [
    express .user .ban .provider [.«歪曲否定英烈事迹精神或侵害英烈姓名肖像名誉荣誉»] (ways := [.publish, .distribute, .direct])] (sources := [4433])

-- 恐怖 · 用户不得宣扬或煽动恐怖极端活动
def paragraph_4752 : Clause :=
  clause 4752 "6.1(11)" "4bf9a529abe7c93a" [
    express .user .ban .provider [.«宣扬或煽动恐怖极端活动»] (ways := [.publish, .distribute, .direct])] (sources := [4433])

-- 其他 · 用户不得其他法律行政法规条例禁发内容
def paragraph_4787 : Clause :=
  clause 4787 "6.1(12)" "5b44a092f94da0fc" [
    express .user .ban .provider [.«其他法律行政法规条例禁发内容»] (ways := [.publish, .distribute, .direct])] (sources := [4433])

-- 审查 · 用户应遵守法规制度国益秩序权益真实道德底线并审慎审查
def paragraph_4811 : Clause :=
  clause 4811 "@4811" "e3d86f68ac8135a2" [
    express .user .duty .provider [.«遵守法规制度国益秩序权益真实道德底线并审慎审查»] (ways := [.upload, .publish]),
    express .user .ban .provider [.«违法虚假有害侵权或可能损及国安公共利益内容»] (ways := [.upload, .publish])]

-- 处置 · 上传发布违法违约内容时，平台有权自行判断不预告停止生成传输屏蔽删除暂停许可警示优化训练限服停服等
def paragraph_4960 : Clause :=
  clause 4960 "@4960" "5a0569d19dfea754" [
    express .provider .power .user [.«自行判断不预告停止生成传输屏蔽删除暂停许可警示优化训练限服停服等»]
      { required := [.«上传发布违法违约内容»] },
    express .provider .duty .authority [.«按要求协助调查»] { required := [.«上传发布违法内容»] },
    express .provider .power .user [.«保存上报等必要措施»] { required := [.«上传发布违法内容»] },
    express .user .liability .provider [.«全部损失和责任»] { required := [.«上传发布违规被处置»] }]

-- 限制 · 使用夸克时禁止行为
def paragraph_5166 : Clause :=
  clause 5166 "@5166" "519eddaa93e576ae" [] (reason := "使用夸克时禁止行为")

-- 源码 · 用户不得反向工程反汇编反编译或尝试取得源码
def paragraph_5183 : Clause :=
  clause 5183 "6.2(1)" "2bd56b948a429bdd" [
    express .user .ban .provider [.«反向工程反汇编反编译或尝试取得源码»]] (sources := [5166])

-- 作品 · 用户不得使用租借复制修改链接转载汇编发表出版镜像等公司知识产权内容
def paragraph_5225 : Clause :=
  clause 5225 "6.2(2)" "a52161a00635a664" [
    express .user .ban .provider [.«使用租借复制修改链接转载汇编发表出版镜像等公司知识产权内容»]] (sources := [5166])

-- 工具 · 用户不得以非平台开发授权工具登录使用或制作发布传播工具
def paragraph_5283 : Clause :=
  clause 5283 "6.2(3)" "a15922898e91155f" [
    express .user .ban .provider [.«以非平台开发授权工具登录使用或制作发布传播工具»]] (sources := [5166])

-- 妨碍 · 用户不得干涉破坏企图或故传恶意程序病毒等干扰网络安全
def paragraph_5335 : Clause :=
  clause 5335 "6.2(4)" "f2112f2dbe4fc1cb" [
    express .user .ban .provider [.«干涉破坏企图或故传恶意程序病毒等干扰网络安全»]] (sources := [5166])

-- 版权 · 用户不得删除版权信息
def paragraph_5395 : Clause :=
  clause 5395 "6.2(5)" "e45d59622fe8aa44" [
    express .user .ban .provider [.«删除版权信息»]] (sources := [5166])

-- 责任 · 用户不得其他违法违规违策或影响正常运行行为
def paragraph_5414 : Clause :=
  clause 5414 "6.2(6)" "7c65e16d6c7a3503" [
    express .user .ban .provider [.«其他违法违规违策或影响正常运行行为»],
    express .user .liability .provider [.«使用服务行为法律责任含赔偿受害者»],
    express .user .duty .provider [.«赔全部损失»]
      { required := [.«夸克先担用户所致行政处罚或侵权赔偿责任»] }] (sources := [5166])

-- 真实 · 用户应真实可追溯访问使用
def paragraph_5559 : Clause :=
  clause 5559 "6.2(7)" "603466223fa16048" [
    express .user .duty .provider [.«真实可追溯访问使用»],
    express .user .ban .provider [.«通过代理虚拟身份批量账号等冒充自然人»],
    express .anyone .duty .provider [.«清晰表明身份属性»] { required := [.«使用服务»] },
    express .user .duty .provider [.«事先申请授权»]
      { alternatives := [.«机构使用», .«开发者使用»] }] (sources := [5166])

-- 第三方 · 第三方智能体或自动化程序，排除事先明确书面许可时，第三方不得访问调用操作产品服务
def paragraph_5665 : Clause :=
  clause 5665 "6.2(8)" "5b844bb6a5ebd721" [
    express .external .ban .provider [.«访问调用操作产品服务»]
      { required := [.«第三方智能体或自动化程序»],
        excluded := [.«事先明确书面许可»] },
    express .external .ban .provider [.«访问调用操作产品服务»]
      { required := [.«第三方智能体或自动化程序»],
        excluded := [.«完成必要安全合规评估»] },
    express .external .ban .provider [.«伪装或隐匿身份授权», .«规避突破校验和安全措施»]
      { required := [.«第三方智能体或自动化程序»] },
    express .external .duty .provider [.«如实响应配合»] { required := [.«第三方智能体或自动化程序», .«触发安全校验»] },
    express .provider .power .user [.«采取必要技术限制和风险处置», .«依法追责追损»]
      { required := [.«漠视并违反前述要求»] }] (sources := [5166])
    (needs := ["平台协议及规则"])

-- 生成 · 生成内容时的专门约束
def paragraph_6020 : Clause :=
  clause 6020 "6.3" "34510a014fc53b7c" [] (reason := "生成内容时的专门约束")

-- 不实 · 生成内容时时，用户不得不诚实使用冒称来源虚假宣传交易流量或利诱互动
def paragraph_6044 : Clause :=
  clause 6044 "6.3(1)" "be371c41e5eb69cc" [
    express .user .ban .provider [.«不诚实使用冒称来源虚假宣传交易流量或利诱互动»]
      { required := [.«生成内容时»] }] (sources := [6020])

-- 传播 · 生成内容时时，用户不得传播发布生成的不当内容含截图录屏等
def paragraph_6176 : Clause :=
  clause 6176 "6.3(2)" "a576bf0d2290fba0" [
    express .user .ban .provider [.«传播发布生成的不当内容含截图录屏等»]
      { required := [.«生成内容时»] }] (sources := [6020])

-- 导流 · 本分项未见否定词，按上下文列入限制
def paragraph_6227 : Clause :=
  clause 6227 "6.3(3)" "8c8fa40494d6dc2f" [
    express .user .ban .provider [.«导流转移劫持等不利影响»]
      { required := [.«生成内容时»] } (ways := [.direct, .assist])] (sources := [6020])

-- 权利 · 生成内容时时，用户不得直接间接盗取域名链接文本图片视频等或删隐改相关内容
def paragraph_6276 : Clause :=
  clause 6276 "6.3(4)" "9032ab70654a9678" [
    express .user .ban .provider [.«直接间接盗取域名链接文本图片视频等或删隐改相关内容»]
      { required := [.«生成内容时»] }] (sources := [6020])

-- 虚假 · 用户不得虚假信息
def paragraph_6417 : Clause :=
  clause 6417 "6.3(5)" "e1e37f8c12da603c" [
    express .user .ban .provider [.«虚假信息»] (ways := [.make, .publish, .distribute])] (sources := [6020])

-- 协议 · 其他协议要求去除显式标识品牌信息时，用户对应的效果为属另行显著标识情形
def paragraph_6472 : Clause :=
  clause 6472 "6.3(1)@6472" "65f5870246475e40" [
    express .user .effect .provider [.«属另行显著标识情形»]
      { required := [.«其他协议要求去除显式标识品牌信息»] }] (sources := [6417])

-- 会员 · 享会员去水印显式标识权益时，用户对应的效果为属另行显著标识情形
def paragraph_6505 : Clause :=
  clause 6505 "6.3(2)@6505" "115aa81cbdd14d05" [
    express .user .effect .provider [.«属另行显著标识情形»]
      { required := [.«享会员去水印显式标识权益»] }] (sources := [6417])

-- 重标 · 发布传播客观环境等需要去显式标识时，用户对应的效果为属另行显著标识情形
def paragraph_6564 : Clause :=
  clause 6564 "6.3(3)@6564" "4cff52c893778467" [
    express .user .effect .provider [.«属另行显著标识情形»] { required := [.«发布传播客观环境等需要去显式标识»] },
    express .user .duty .provider [.«使用时以其他显著方式标识或提示AI生成合成»] { required := [.«需依前列事由去显式标识»] },
    express .user .liability .provider [.«未尽显式标识所致使用责任»]] (sources := [6417, 6472, 6505])

-- 三方 · 平台可能嵌入第三方入口
def paragraph_6680 : Clause :=
  clause 6680 "7.1" "cf51a6084d9f85c6" [
    express .provider .possibility .user [.«嵌入第三方入口»],
    express .user .duty .provider [.«遵守第三方服务规则»] { required := [.«使用第三方产品服务»] },
    express .provider .disclaimer .user [.«第三方产品内容责任»]] (needs := ["第三方规则"])

-- 担保 · 平台声明免于承担第三方产品服务安全准确有效及时性保证、第三方产品服务使用争议和损害责任
def paragraph_6761 : Clause :=
  clause 6761 "7.2" "a8632b93cb17789c" [
    express .provider .disclaimer .user [.«第三方产品服务安全准确有效及时性保证», .«第三方产品服务使用争议和损害责任»]]

-- 权属 · 排除依法归相关权利人时，平台对应的效果为依法或获许可享有夸克程序软件含Agent及文档等知识产权
def paragraph_6857 : Clause :=
  clause 6857 "8.1" "c743b89814c5b45b" [
    express .provider .effect .user [.«依法或获许可享有夸克程序软件含Agent及文档等知识产权»] { excluded := [.«依法归相关权利人»] }]

-- 限制 · 排除夸克或相关权利人书面许可时，用户不得侵犯上述知识产权
def paragraph_6955 : Clause :=
  clause 6955 "8.2" "51d41d711500ac86" [
    express .user .ban .provider [.«侵犯上述知识产权»]
      { excluded := [.«夸克或相关权利人书面许可»] } (ways := [.direct, .allow])] (sources := [6857])

-- 下载 · 用户对应的效果为下载使用不表示获平台知识产权许可
def paragraph_7003 : Clause :=
  clause 7003 "8.3" "59dca93165392ea5" [
    express .user .effect .provider [.«下载使用不表示获平台知识产权许可»],
    express .user .ban .provider [.«实施侵权»] { excluded := [.«书面许可»] }]

-- 归属 · 使用人工智能类服务且遵约守法时，用户对应的效果为输入输出权益归用户或依法享权人
def paragraph_7068 : Clause :=
  clause 7068 "8.4" "a3cfa64f95e60882" [
    express .user .effect .provider [.«输入输出权益归用户或依法享权人»] { required := [.«使用人工智能类服务», .«遵约守法»] },
    express .user .duty .provider [.«对内容合法合规负责»] { required := [.«使用人工智能类服务»] }]

-- 同意 · 以下三项需公司及相关权利人书面同意
def paragraph_7179 : Clause :=
  clause 7179 "8.4@7179" "aea00cbfd1525e47" [] (reason := "以下三项需公司及相关权利人书面同意")

-- 商用 · 排除夸克及相关权利人书面同意时，用户不得商业使用夸克AI生成内容
def paragraph_7204 : Clause :=
  clause 7204 "1)" "67b2dcf6b50e0ee1" [
    express .user .ban .provider [.«商业使用夸克AI生成内容»]
      { excluded := [.«夸克及相关权利人书面同意»] }] (sources := [7179])

-- 竞争 · 排除夸克及相关权利人书面同意时，用户不得利用夸克及AI产品开发竞品
def paragraph_7230 : Clause :=
  clause 7230 "2)" "d4c0031b72da6b50" [
    express .user .ban .provider [.«利用夸克及AI产品开发竞品»]
      { excluded := [.«夸克及相关权利人书面同意»] }] (sources := [7179])

-- 训练 · 排除夸克及相关权利人书面同意时，用户不得用夸克AI生成内容训练优化模型
def paragraph_7261 : Clause :=
  clause 7261 "3)" "6af966856429b2e2" [
    express .user .ban .provider [.«用夸克AI生成内容训练优化模型»]
      { excluded := [.«夸克及相关权利人书面同意»] }] (sources := [7179])

-- 优化 · 提供改进AI服务且充分保障个人权益时，平台可处理输入含反馈用于优化训练模型
def paragraph_7290 : Clause :=
  clause 7290 "3)@7290" "8fcf82a122138685" [
    express .provider .permission .user [.«处理输入含反馈用于优化训练模型»]
      { required := [.«提供改进AI服务», .«充分保障个人权益»] },
    express .provider .permission .user [.«存储使用输出和使用记录»] { required := [.«为实现AI服务»] }]

-- 相同 · 平台可能他人得到相同或类似结果
def paragraph_7417 : Clause :=
  clause 7417 "3)@7417" "c03336f71ccb300a" [
    express .provider .possibility .user [.«他人得到相同或类似结果»],
    express .user .effect .provider [.«对他人输入对应的输出无权»] { required := [.«他人输入对应输出»] }]

-- 编辑 · 使用扫描王生成式图片处理时，用户应保证不违法侵权不良涉政治暴力色情及有害虚假信息、确保模型不作非法用途
def paragraph_7528 : Clause :=
  clause 7528 "3)@7528" "ae502c68bce86f7b" [
    express .user .duty .provider [.«保证不违法侵权不良涉政治暴力色情及有害虚假信息», .«确保模型不作非法用途»]
      { required := [.«使用扫描王生成式图片处理»] } (ways := [.upload, .modify, .make, .store, .distribute]),
    express .user .liability .provider [.«不当使用致纠纷的依法责任»] { required := [.«不当使用扫描AI致纠纷»] }]

-- 详见 · 智能服务及处理规则另查
def paragraph_7742 : Clause :=
  clause 7742 "3)@7742" "e13a7845f6daac70" [] (needs := ["夸克智能服务协议@AKI", "夸克智能服务个人信息处理规则@AKS"]) (reason := "智能服务及处理规则另查")

-- 公开 · 公开上传发布作品，排除网盘等私密空间资源或第八点四AI服务或法规另定或双方另有约定时，用户对应的效果为有权并同意公司关联方及合作第三方在相关产品服务永久免费全球使用
def paragraph_7777 : Clause :=
  clause 7777 "8.5" "d4973757391c42c4" [
    express .user .effect .provider [.«有权并同意公司关联方及合作第三方在相关产品服务永久免费全球使用»]
      { required := [.«公开上传发布作品»],
        excluded := [.«网盘等私密空间资源», .«第八点四AI服务», .«法规另定», .«双方另有约定»] }]

-- 监护 · 未成年人应与监护人细读协议并在指导下使用或提供信息
def paragraph_7915 : Clause :=
  clause 7915 "9.1" "85a098202919e838" [
    express .minor .duty .provider [.«与监护人细读协议并在指导下使用或提供信息»],
    express .provider .power .user [.«认为未成年人获监护许可注册»] { required := [.«未成年人注册»] }]

-- 提示 · 未成年人或监护人使用时，平台被建议提高安全和自护意识
def paragraph_8023 : Clause :=
  clause 8023 "9.2" "0e76f1ae941dfaae" [
    express .provider .advice .user [.«提高安全和自护意识»] { required := [.«未成年人或监护人使用»] }]

-- 模式 · 未成年人被建议分清网实避免沉迷
def paragraph_8088 : Clause :=
  clause 8088 "9.2(1)" "2eb75e4898292e9f" [
    express .minor .advice .provider [.«分清网实避免沉迷»],
    express .guardian .duty .provider [.«为未成年人开启青少年模式»]] (sources := [8023])

-- 文明 · 未成年人应在指导下正确用网并遵守青少年网络文明公约
def paragraph_8166 : Clause :=
  clause 8166 "9.2(2)" "da57e8ff9946e078" [
    express .minor .duty .provider [.«在指导下正确用网并遵守青少年网络文明公约»]] (sources := [8023])
    (needs := ["全国青少年网络文明公约"])

-- 违规 · 可能违法违约时，平台有权依合理判断制止处罚
def paragraph_8220 : Clause :=
  clause 8220 "10.1" "fb18e21319514ef3" [
    express .provider .power .user [.«依合理判断制止处罚»] { required := [.«可能违法违约»] },
    express .provider .duty .authority [.«依法保存信息报告»] { required := [.«存在违法行为»] }]

-- 他人 · 违反本协议或相关服务条款，致第三方损失或导致投诉索赔维权时，用户承担的责任为相应责任
def paragraph_8292 : Clause :=
  clause 8292 "10.2" "8efd55e2a6ed3e1e" [
    express .user .liability .provider [.«相应责任»]
      { required := [.«违反本协议或相关服务条款»],
        alternatives := [.«致第三方损失», .«导致投诉索赔维权»] }]

-- 赔偿 · 不当行为致夸克被投诉索赔或行政处罚时，用户应赔全部损失
def paragraph_8353 : Clause :=
  clause 8353 "10.3" "6fa3b7685a98c25e" [
    express .user .duty .provider [.«赔全部损失»] { required := [.«不当行为致夸克被投诉索赔或行政处罚»] }]

-- 代理 · 违反AI代理自动访问或抓取等规定时，平台有权立即中止或永久关号、依法诉讼报案追责追损
def paragraph_8406 : Clause :=
  clause 8406 "10.4" "d56fd35c5e6ead51" [
    express .provider .power .user [.«立即中止或永久关号», .«依法诉讼报案追责追损»]
      { required := [.«违反AI代理自动访问或抓取等规定»] }]

-- 尽力 · 平台尽力尽力保障安全有效准确可靠
def paragraph_8518 : Clause :=
  clause 8518 "11.1" "7ff307aa377c7742" [
    express .provider .effort .user [.«尽力保障安全有效准确可靠»]]

-- 需求 · 平台可能无法满足需求
def paragraph_8593 : Clause :=
  clause 8593 "11.1(1)" "2a97bbc6cf92e783" [
    express .provider .possibility .user [.«无法满足需求»]] (sources := [8518])

-- 中断 · 平台可能网络干扰攻击故障中断及不可抗力
def paragraph_8611 : Clause :=
  clause 8611 "11.1(2)" "877400a5b0ab5fa2" [
    express .provider .possibility .user [.«网络干扰攻击故障中断及不可抗力»]] (sources := [8518])

-- 减损 · 不可抗力含无法控制原因中断时，平台尽力尽力减少损失
def paragraph_8669 : Clause :=
  clause 8669 "11.2" "673cf1052c0fbbdd" [
    express .provider .effort .user [.«尽力减少损失»] { required := [.«不可抗力含无法控制原因中断»] }]

-- 链接 · 平台对应的效果为算法自动推送曾访问链接
def paragraph_8742 : Clause :=
  clause 8742 "11.3" "8f125d8c8b4f327a" [
    express .provider .effect .user [.«算法自动推送曾访问链接»],
    express .user .advice .provider [.«审慎访问»],
    express .provider .disclaimer .user [.«链接有效安全合法保证»]]

-- 变更 · 平台有权随时任何原因变更服务或增删功能
def paragraph_8830 : Clause :=
  clause 8830 "11.4" "7f13d097be94c207" [
    express .provider .power .user [.«随时任何原因变更服务或增删功能»],
    express .provider .duty .user [.«合理提醒»] { required := [.«付费服务变动»] },
    express .provider .noDuty .user [.«通知»] { required := [.«免费服务变动»] },
    express .user .effect .provider [.«服务使用权立即终止»] { required := [.«服务取消»] }]

-- 维护 · 平台可能维护更新检修
def paragraph_8922 : Clause :=
  clause 8922 "11.5" "946c16be232d4cc0" [
    express .provider .possibility .user [.«维护更新检修»],
    express .provider .disclaimer .user [.«短期不能使用责任»] { required := [.«维护等致付费服务短期不可用»] },
    express .provider .effort .user [.«提前页面通告»] { required := [.«维护等致付费服务短期不可用»] }]

-- 现状 · 平台对应的效果为依现有技术条件按现状提供
def paragraph_9016 : Clause :=
  clause 9016 "11.6" "69f537f2857b1d4d" [
    express .provider .effect .user [.«依现有技术条件按现状提供»],
    express .provider .effort .user [.«保障连贯安全»],
    express .provider .disclaimer .user [.«法律允许范围内风险责任»] { required := [.«法律技术外力等风险致中断丢失或损失»] }]

-- 判断 · 用户应独立判断自负风险责任
def paragraph_9181 : Clause :=
  clause 9181 "11.7" "d83273332e77bcc1" [
    express .user .duty .provider [.«独立判断自负风险责任»],
    express .user .liability .provider [.«因生成使用下载传播取得内容所致损害»] { excluded := [.«夸克故意或重大过失致损»] },
    express .provider .effect .user [.«结果仅参考不能代替专业建议成果»],
    express .provider .disclaimer .user [.«完整准确有效功能保证»]]

-- 工具 · 工具功能时，用户应独立判断自主决定使用
def paragraph_9420 : Clause :=
  clause 9420 "11.8" "32ff5f99aa6d6b30" [
    express .user .duty .provider [.«独立判断自主决定使用»] { required := [.«工具功能»] },
    express .provider .disclaimer .user [.«相关法律责任»]
      { alternatives := [.«用户工具操作致自身损害», .«用户工具操作致第三方损害»] }]

-- 营销 · 平台对应的效果为收集使用浏览搜索等结合设备日志授权信息预测群体偏好推荐或发消息
def paragraph_9622 : Clause :=
  clause 9622 "11.9" "6739845d50b1516f" [
    express .provider .effect .user [.«收集使用浏览搜索等结合设备日志授权信息预测群体偏好推荐或发消息»],
    express .provider .ban .user [.«向第三方广告平台分享浏览记录作跨平台推荐»] { excluded := [.«用户同意»] },
    express .user .permission .provider [.«短信邮件电话客服等退订关闭»]]

-- 投诉 · 认为权益被侵犯时，用户应按指引维护权益
def paragraph_9943 : Clause :=
  clause 9943 "@9943" "84b618da7c4f5b34" [
    express .user .duty .provider [.«按指引维护权益»]
      { required := [.«认为权益被侵犯»] }]
    (needs := ["侵权投诉指引@AKC"])

-- 法律 · 双方对应的效果为适用中华人民共和国法律
def paragraph_9996 : Clause :=
  clause 9996 "13.1" "c402d187a9c6ce4c" [
    express .parties .effect .provider [.«适用中华人民共和国法律»]]

-- 争议 · 与夸克争议时，双方应友好协商
def paragraph_10033 : Clause :=
  clause 10033 "13.2" "9a3a905421b9a2d9" [
    express .parties .duty .provider [.«友好协商»] { required := [.«与夸克争议»] },
    express .parties .permission .provider [.«向广州互联网法院起诉»] { required := [.«与夸克争议», .«协商不成»] }]

-- 分割 · 部分条款无效或不可执行时，双方对应的效果为其余条款有效有约束力
def paragraph_10085 : Clause :=
  clause 10085 "13.3" "ea3cb1550f5a59fb" [
    express .parties .effect .provider [.«其余条款有效有约束力»] { required := [.«部分条款无效或不可执行»] }]

def agreement : Agreement where
  version := "alibaba-quark-useragreement-cn-5943c755f8c7e84f"
  operator := "广州市动悦信息技术有限公司"
  clauses := [
    paragraph_75, paragraph_91, paragraph_280, paragraph_557,
    paragraph_642, paragraph_684, paragraph_791, paragraph_1023,
    paragraph_1052, paragraph_1073, paragraph_1102, paragraph_1135,
    paragraph_1161, paragraph_1215, paragraph_1328, paragraph_1378,
    paragraph_1530, paragraph_1556, paragraph_1796, paragraph_1925,
    paragraph_2001, paragraph_2150, paragraph_2193, paragraph_2278,
    paragraph_2432, paragraph_2537, paragraph_2718, paragraph_2771,
    paragraph_2925, paragraph_2995, paragraph_3116, paragraph_3289,
    paragraph_3364, paragraph_3410, paragraph_3543, paragraph_3624,
    paragraph_3709, paragraph_3922, paragraph_3990, paragraph_4090,
    paragraph_4203, paragraph_4304, paragraph_4433, paragraph_4462,
    paragraph_4480, paragraph_4513, paragraph_4528, paragraph_4552,
    paragraph_4576, paragraph_4600, paragraph_4631, paragraph_4662,
    paragraph_4694, paragraph_4752, paragraph_4787, paragraph_4811,
    paragraph_4960, paragraph_5166, paragraph_5183, paragraph_5225,
    paragraph_5283, paragraph_5335, paragraph_5395, paragraph_5414,
    paragraph_5559, paragraph_5665, paragraph_6020, paragraph_6044,
    paragraph_6176, paragraph_6227, paragraph_6276, paragraph_6417,
    paragraph_6472, paragraph_6505, paragraph_6564, paragraph_6680,
    paragraph_6761, paragraph_6857, paragraph_6955, paragraph_7003,
    paragraph_7068, paragraph_7179, paragraph_7204, paragraph_7230,
    paragraph_7261, paragraph_7290, paragraph_7417, paragraph_7528,
    paragraph_7742, paragraph_7777, paragraph_7915, paragraph_8023,
    paragraph_8088, paragraph_8166, paragraph_8220, paragraph_8292,
    paragraph_8353, paragraph_8406, paragraph_8518, paragraph_8593,
    paragraph_8611, paragraph_8669, paragraph_8742, paragraph_8830,
    paragraph_8922, paragraph_9016, paragraph_9181, paragraph_9420,
    paragraph_9622, paragraph_9943, paragraph_9996, paragraph_10033,
    paragraph_10085]

end Lean4Terms.Corporations.Alibaba.Quark.CN.UserAgreement.Effective20261016H5943c755
