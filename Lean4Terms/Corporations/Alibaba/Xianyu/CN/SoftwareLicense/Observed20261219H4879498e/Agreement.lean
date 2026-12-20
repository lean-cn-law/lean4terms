import Lean4Terms.Domains.Terms.Agreement

namespace Lean4Terms.Corporations.Alibaba.Xianyu.CN.SoftwareLicense.Observed20261219H4879498e

open Lean4Terms.Agreements

-- 签署地 · 签约地与争议管辖分别判断
def paragraph_56 : Clause :=
  clause 56 "@56" "4fe01256e6df08c5" [
    express .parties .effect .provider [.«与杭州闲鱼信息技术公司在杭州余杭签约»]]

-- 许可前提 · 社区协议和隐私政策也是提供软件的前提
def paragraph_115 : Clause :=
  clause 115 "@115" "c5cdc83048ca57f2" [
    express .user .duty .provider [.«先读并同意社区协议与隐私政策», .«重点阅读免责法律争议条款»] { required := [.«使用前»] },
    express .provider .duty .user [.«加粗标识重点条款»],
    express .user .permission .provider [.«咨询客服»] { required := [.«有疑问»] },
    express .user .permission .provider [.«下载安装或开始使用»]
      { required := [.«完全同意本许可», .«已读并接受社区协议及隐私政策»] }]
    (needs := ["闲鱼社区协议@AXY", "闲鱼社区隐私权政策"])

-- 规则并入 · 已公布且适用全体使用者时，平台对应的效果为服务条款和规则并入且同效
def paragraph_310 : Clause :=
  clause 310 "@310" "568c88342c376c72" [
    express .provider .effect .user [.«服务条款和规则并入且同效»] { required := [.«已公布», .«适用全体使用者»] },
    express .provider .duty .user [.«依法定程序公布后生效»]
      { required := [.«追加条款规则»] }]
    (needs := ["适用全体使用者的服务条款和规则"])

-- 许可对象 · 平台对应的效果为自研软件下载或调用用于社区相关服务
def paragraph_420 : Clause :=
  clause 420 "1" "2bf0a2b1f20d8bf3" [
    express .provider .effect .user [.«自研软件下载或调用用于社区相关服务»],
    express .user .ban .provider [.«在相应系统手持终端外安装使用许可软件»]]

-- 互联网服务 · 平台对应的效果为浙江阿里巴巴闲鱼网络科技公司以网站提供信息和交易载体
def paragraph_523 : Clause :=
  clause 523 "2" "6f0e2dfc46f05517" [
    express .provider .effect .user [.«浙江阿里巴巴闲鱼网络科技公司以网站提供信息和交易载体»]] (needs := ["闲鱼社区协议@AXY"])

-- 联动服务 · 两类服务共同进退，仍有不同提供方
def paragraph_613 : Clause :=
  clause 613 "3" "f5d9ca5a98dc1b6b" [
    express .provider .effect .user [.«软件与互联网信息服务同时提供同时终止»],
    express .user .ban .provider [.«单独订购或使用任一服务»]] (sources := [420, 523])

-- 卖家身份 · 发布物品商品或服务并交易时，用户对应的效果为属协议卖家
def paragraph_726 : Clause :=
  clause 726 "4" "d4c0e246dc938bd7" [
    express .user .effect .provider [.«属协议卖家»] { required := [.«发布物品商品或服务并交易»] }]

-- 代收代付 · 平台对应的效果为支付宝中国向卖家提供软件和代收代付服务
def paragraph_779 : Clause :=
  clause 779 "5" "73d9b8c940e81585" [
    express .provider .effect .user [.«支付宝中国向卖家提供软件和代收代付服务»]] (sources := [726])

-- 支付机构 · 平台对应的效果为支付机构指向卖家提供支付等服务的第三方
def paragraph_860 : Clause :=
  clause 860 "6" "62104dd9eadaaf79" [
    express .provider .effect .user [.«支付机构指向卖家提供支付等服务的第三方»]] (sources := [726])

-- 功能范围 · 平台有权向全体或部分用户提供所列服务
def paragraph_939 : Clause :=
  clause 939 "@939" "e2196a1a995c537c" [
    express .provider .power .user [.«向全体或部分用户提供所列服务»],
    express .provider .possibility .user [.«增改软件服务»] { required := [.«业务或产品调整»] },
    express .provider .possibility .user [.«暂缓供应»] { required := [.«维护等原因»] }]

-- 交易工具 · 卖家可用的功能不自行排除用途限制
def paragraph_1021 : Clause :=
  clause 1021 "1@1021" "d17de1bea6184f48" [
    express .provider .effect .user [.«基础功能含搜索浏览订单支付», .«卖家功能含发布编辑管理信息履约方式及粉丝»]] (sources := [939])

-- 保证金工具 · 属开放保证金功能用户时，平台对应的效果为提供专户管理流转记账缴查询对账等服务
def paragraph_1163 : Clause :=
  clause 1163 "2@1163" "212db00bda45baa4" [
    express .provider .effect .user [.«提供专户管理流转记账缴查询对账等服务»]
      { required := [.«属开放保证金功能用户»] }] (sources := [939])

-- 扩展工具 · 平台可能另供其他软件服务、调整既有服务
def paragraph_1261 : Clause :=
  clause 1261 "3@1261" "d2165da72ac8bba2" [
    express .provider .possibility .user [.«另供其他软件服务», .«调整既有服务»]] (sources := [939])

-- 终端限制 · 用户不得在未列明系统终端使用
def paragraph_1351 : Clause :=
  clause 1351 "1@1351" "af3268971ceb748e" [
    express .user .ban .provider [.«在未列明系统终端使用»],
    express .provider .possibility .user [.«软硬件功能受损»] { required := [.«安装到不对应终端»] }]

-- 商用限制 · 另获许可仅排除具体运营禁令，或在许可覆盖的运营用途内也改变一般用途限制，分别计算
def paragraph_1435 : Clause :=
  clause 1435 "2@1435" "f8bb59d343ac1290" [
    express .user .permission .provider [.«个人消费合理自用软件»]
      { required := [.«个人消费合理自用»],
        excluded := [.«商业目的»] },
    express .user .ban .provider [.«超出非商业合理自用范围»]
      { required := [.«商业目的»] } (reading := .permitOnlySpecificUse),
    express .user .ban .provider [.«超出非商业合理自用范围»]
      { excluded := [.«个人消费合理自用»] } (reading := .permitOnlySpecificUse),
    express .user .ban .provider [.«超出非商业合理自用范围»]
      { required := [.«商业目的»],
        excluded := [.«另获许可»] } (reading := .permitAlsoExtendsScope),
    express .user .ban .provider [.«超出非商业合理自用范围»]
      { required := [.«商业目的»],
        excluded := [.«商业运营目的»] } (reading := .permitAlsoExtendsScope),
    express .user .ban .provider [.«超出非商业合理自用范围»]
      { excluded := [.«个人消费合理自用», .«另获许可»] } (reading := .permitAlsoExtendsScope),
    express .user .ban .provider [.«超出非商业合理自用范围»]
      { excluded := [.«个人消费合理自用», .«商业运营目的»] } (reading := .permitAlsoExtendsScope),
    express .user .ban .provider [.«商业运营安装», .«商业运营使用», .«商业运营运行»]
      { required := [.«商业运营目的»],
        excluded := [.«另获许可»] }]

-- 功能调整 · 增删功能后按实际版本取权
def paragraph_1492 : Clause :=
  clause 1492 "3@1492" "6343f6523a9531c8" [
    express .provider .effect .user [.«可能更新修改服务功能界面含增删功能»],
    express .user .permission .provider [.«依变更实况取得相应授权并适用协议»] { required := [.«已变更软件»] }]

-- 使用规范 · 用户应规范使用许可软件
def paragraph_1627 : Clause :=
  clause 1627 "1@1627" "9ca0a2692f32e439" [
    express .user .duty .provider [.«规范使用许可软件»]]

-- 违法行为 · 用户不得实施网络危害欺诈盗用等违法活动、传播存储侵权或损害公序公益等信息
def paragraph_1656 : Clause :=
  clause 1656 "1)" "c894a7172462a85f" [
    express .user .ban .provider [.«实施网络危害欺诈盗用等违法活动», .«传播存储侵权或损害公序公益等信息»]] (sources := [1627])

-- 擅自利用 · 排除获授权时，用户不得租借再许可复制修改链接转载汇编发布镜像软件或组件、借软件开发衍生兼容互联等产品
def paragraph_1751 : Clause :=
  clause 1751 "2)" "1e10c9e667fc3984" [
    express .user .ban .provider [.«租借再许可复制修改链接转载汇编发布镜像软件或组件», .«借软件开发衍生兼容互联等产品»]
      { excluded := [.«获授权»] }] (sources := [1627])

-- 第三方工具 · 排除许可方或关联方开发授权认可时，用户不得通过第三方兼容软件系统登录使用
def paragraph_1848 : Clause :=
  clause 1848 "3)" "2bf4601f522d3015" [
    express .user .ban .provider [.«通过第三方兼容软件系统登录使用»] { excluded := [.«许可方或关联方开发授权认可»] },
    express .user .ban .provider [.«使用插件外挂»] { excluded := [.«许可方或关联方开发授权认证»] }] (sources := [1627])

-- 技术措施 · 用户不得删除版权标记、改删规避知识产权保护措施
def paragraph_1929 : Clause :=
  clause 1929 "4)" "018fcc7095700d27" [
    express .user .ban .provider [.«删除版权标记», .«改删规避知识产权保护措施»]] (sources := [1627])

-- 数据操作 · 包含非授权工具接入等方式
def paragraph_1983 : Clause :=
  clause 1983 "5)" "69f0c7c76952de2e" [
    express .user .ban .provider [.«获取复制修改软件及终端释放数据与交互数据», .«据此创作衍生作品»]] (sources := [1627])

-- 功能变更 · 用户不得改造指令数据包等变动功能效果、网络公开传播或运营此类软件
def paragraph_2094 : Clause :=
  clause 2094 "6)" "db0f6fc1db43819c" [
    express .user .ban .provider [.«改造指令数据包等变动功能效果», .«网络公开传播或运营此类软件»]] (sources := [1627])

-- 其他违规 · 方式违法或目的违法或方式与协议不符时，用户不得使用许可软件
def paragraph_2173 : Clause :=
  clause 2173 "7)" "1f82f3b8379ad72d" [
    express .user .ban .provider [.«使用许可软件»]
      { alternatives := [.«方式违法», .«目的违法», .«方式与协议不符»] }] (sources := [1627])

-- 涉嫌违反 · 可以并用多项措施，尚未确认违约
def paragraph_2218 : Clause :=
  clause 2218 "2@2218" "da911a6d190bde92" [
    express .provider .possibility .user [.«采取一项或多项措施»]
      { required := [.«涉嫌违反使用规范»] }] (sources := [1627])

-- 服务限制 · 涉嫌违反使用规范时，平台有权中止或终止软件许可及相关服务
def paragraph_2260 : Clause :=
  clause 2260 "1)@2260" "b79890442076c3ad" [
    express .provider .power .user [.«中止或终止软件许可及相关服务»]
      { required := [.«涉嫌违反使用规范»] }] (sources := [2218])

-- 信息处置 · 涉嫌违反使用规范，信息涉嫌违法违规或信息涉嫌违反政策或信息涉嫌侵权或信息涉嫌违反协议时，平台有权删除相关信息
def paragraph_2282 : Clause :=
  clause 2282 "2)@2282" "fbb1cd04bd4fb29e" [
    express .provider .power .user [.«删除相关信息»]
      { required := [.«涉嫌违反使用规范»],
        alternatives := [.«信息涉嫌违法违规», .«信息涉嫌违反政策», .«信息涉嫌侵权», .«信息涉嫌违反协议»] }] (sources := [2218])

-- 其他限制 · 涉嫌违反使用规范且约定或规则有依据时，平台有权采取其他限制措施
def paragraph_2342 : Clause :=
  clause 2342 "3)@2342" "f22d2626eed27f2b" [
    express .provider .power .user [.«采取其他限制措施»]
      { required := [.«涉嫌违反使用规范», .«约定或规则有依据»] }] (sources := [2218])
    (needs := ["相关限制规则"])

-- 用户行为 · 用户承担的责任为独立承担个人行为法律责任
def paragraph_2369 : Clause :=
  clause 2369 "3@2369" "d06900c01e9597dc" [
    express .user .liability .provider [.«独立承担个人行为法律责任»],
    express .provider .disclaimer .user [.«用户个人行为损失与费用»]]

-- 增值收费 · 服务存在和收费均不确定，开始收费前须通知
def paragraph_2410 : Clause :=
  clause 2410 "4@2410" "1b8f5eea36222735" [
    express .provider .possibility .user [.«提供增值服务并可能收费»] { required := [.«市场与技术发展»] },
    express .provider .duty .user [.«事先适当通知标准»] { required := [.«拟开始收费»] },
    express .user .permission .provider [.«拒绝收费增值项目»] { required := [.«属收费增值项目»] }]

-- 第三方功能 · 平台可能包含第三方功能服务
def paragraph_2509 : Clause :=
  clause 2509 "@2509" "e986668d95f378ed" [
    express .provider .possibility .user [.«包含第三方功能服务»],
    express .provider .effect .user [.«已取得第三方授权»] { required := [.«包含第三方服务»] }]

-- 实际提供方 · 许可方不能就独立第三方服务在本协议内授权或保证
def paragraph_2607 : Clause :=
  clause 2607 "1)@2607" "ae182e97294d688e" [
    express .provider .effect .user [.«第三方协议由用户与第三方达成», .«本协议未授权保证支持第三方服务»]
      { required := [.«使用第三方服务»] },
    express .user .permission .external [.«直接与第三方联系协商»]
      { alternatives := [.«第三方服务有问题需求», .«发生第三方服务争议»] }]
    (needs := ["第三方服务约定"])

-- 功能进退 · 改善体验或强化安全时，平台可能增减第三方服务
def paragraph_2777 : Clause :=
  clause 2777 "2)@2777" "00d0b0afec8db7c1" [
    express .provider .possibility .user [.«增减第三方服务»] { alternatives := [.«改善体验», .«强化安全»] },
    express .provider .effect .user [.«新服务同适用本条»] { required := [.«新增第三方服务»] }]

-- 第三方信息 · 停用后停止传递，未说明删除既有副本
def paragraph_2848 : Clause :=
  clause 2848 "3)@2848" "59b6c258675fe521" [
    express .provider .duty .user [.«最小限度提供相关信息»]
      { required := [.«有具体授权», .«符合隐私政策», .«为服务所必需»],
        excluded := [.«停止第三方服务»] },
    express .user .permission .provider [.«停止第三方服务»] { required := [.«不愿第三方获取信息»] },
    express .provider .duty .user [.«停止向第三方传递信息»]
      { required := [.«停止第三方服务»] }]
    (needs := ["第三方授权", "闲鱼社区隐私权政策"])

-- 卖家付费 · 两类收费须另查范围标准
def paragraph_3003 : Clause :=
  clause 3003 "1)@3003" "f7a47f4a384f1595" [
    express .provider .effect .user [.«实时划扣基础软件服务费及软件服务费»]
      { required := [.«卖家用户», .«使用关联互联网信息服务的软件服务», .«在收费范围»] }] (sources := [726, 1021])
    (needs := ["闲鱼卖方软件服务费收费规则"])

-- 保证金收费 · 保证金管理系统服务，排除另有收费协议时，平台对应的效果为暂不收费
def paragraph_3096 : Clause :=
  clause 3096 "2)@3096" "60969889535e645c" [
    express .provider .effect .user [.«暂不收费»]
      { required := [.«保证金管理系统服务»],
        excluded := [.«另有收费协议»] },
    express .provider .effect .user [.«保证金不计利息»]
      { required := [.«履约担保期间»] }] (sources := [1163])
    (needs := ["另签收费协议"])

-- 其他服务收费 · 其他软件服务且有另行协议时，平台对应的效果为费用依另签协议
def paragraph_3168 : Clause :=
  clause 3168 "3)@3168" "34f4c5f519ad9f48" [
    express .provider .effect .user [.«费用依另签协议»]
      { required := [.«其他软件服务», .«有另行协议»] }] (sources := [1261])
    (needs := ["其他服务协议"])

-- 开票条件 · 已产生费用且完成支付时，用户可在应用内确认开票信息
def paragraph_3209 : Clause :=
  clause 3209 "@3209" "e4452c1eb2a4d75e" [
    express .user .permission .provider [.«在应用内确认开票信息»] { required := [.«已产生费用», .«完成支付»] },
    express .provider .duty .user [.«开具对应金额类型的增值税发票»] { required := [.«收到开票确认信息»] },
    express .provider .effect .user [.«金额时间间隔以页面为准»]] (needs := ["闲鱼开票页面"])

-- 规避费用 · 三种转移手段受同一目的约束
def paragraph_3329 : Clause :=
  clause 3329 "@3329" "15ad5bda6b01e120" [
    express .user .ban .provider [.«转移可在线达成的交易», .«转移交易品类», .«交易后绕开支付机构收款»]
      { required := [.«为规避或减少费用»] },
    express .provider .power .user [.«终止协议», .«追缴费用»] { required := [.«违反防逃费承诺»] }]

-- 数据处理 · 以符合法规的脱敏为前提
def paragraph_3486 : Clause :=
  clause 3486 "@3486" "9e690f20cb178afd" [
    express .provider .effect .user [.«数据归服务提供者并属其商业秘密»] { required := [.«使用闲鱼服务产生数据», .«依法脱敏处理»] },
    express .provider .permission .user [.«使用相应数据»] { required := [.«使用闲鱼服务产生数据», .«依法脱敏处理»] },
    express .group .permission .user [.«使用相应数据»]
      { required := [.«为闲鱼相关服务提供者», .«使用闲鱼服务产生数据», .«依法脱敏处理»] }]

-- 技术保障 · 最大努力与特定事由免责并存
def paragraph_3608 : Clause :=
  clause 3608 "1@3608" "cb985fb98e1d9395" [
    express .provider .effort .user [.«尽最大努力确保技术信息安全有效准确可靠»],
    express .provider .disclaimer .user [.«履行障碍等引起的直接间接损失»] { required := [.«因所列事由履行障碍瑕疵延后或变更致损»] }]

-- 不可抗力 · 履行障碍瑕疵延后或变更致损且不可抗力所致时，平台声明免于承担直接间接损失
def paragraph_3730 : Clause :=
  clause 3730 "1)@3730" "27eefe1d3cda8f70" [
    express .provider .disclaimer .user [.«直接间接损失»]
      { required := [.«履行障碍瑕疵延后或变更致损», .«不可抗力所致»] }] (sources := [3608])

-- 公共服务 · 履行障碍瑕疵延后或变更致损且电信调整故障等公共服务所致时，平台声明免于承担直接间接损失
def paragraph_3767 : Clause :=
  clause 3767 "2)@3767" "8f30a0fa2484b36c" [
    express .provider .disclaimer .user [.«直接间接损失»]
      { required := [.«履行障碍瑕疵延后或变更致损», .«电信调整故障等公共服务所致»] }] (sources := [3608])

-- 用户端因素 · 履行障碍瑕疵延后或变更致损，用户设备软件系统线路故障所致或非约定使用所致时，平台声明免于承担直接间接损失
def paragraph_3797 : Clause :=
  clause 3797 "3)@3797" "797cf5975ae0dbd0" [
    express .provider .disclaimer .user [.«直接间接损失»]
      { required := [.«履行障碍瑕疵延后或变更致损»],
        alternatives := [.«用户设备软件系统线路故障所致», .«非约定使用所致»] }] (sources := [3608])

-- 故障与维护 · 履行障碍瑕疵延后或变更致损且已尽善意管理，设备系统紧急故障维护所致或网络信息数据安全等所致时，平台声明免于承担直接间接损失
def paragraph_3850 : Clause :=
  clause 3850 "4)@3850" "d94f4067e3f405c1" [
    express .provider .disclaimer .user [.«直接间接损失»]
      { required := [.«履行障碍瑕疵延后或变更致损», .«已尽善意管理»],
        alternatives := [.«设备系统紧急故障维护所致», .«网络信息数据安全等所致»] }] (sources := [3608])

-- 赔偿上限 · 非给付承诺，不以购物总金额替代许可或服务费
def paragraph_3891 : Clause :=
  clause 3891 "2@3891" "ba7502e32ec3c51c" [
    express .provider .effect .user [.«最高赔偿不超过本协议相关实收许可或服务费总额»]
      { required := [.«许可方原因»],
        alternatives := [.«软件异常中断», .«相关服务不可用»] }]

-- 软件权属 · 平台对应的效果为许可方享有软件文档相关授权商业秘密及知识产权
def paragraph_3995 : Clause :=
  clause 3995 "1@3995" "79d09463b6c6c36d" [
    express .provider .effect .user [.«许可方享有软件文档相关授权商业秘密及知识产权»]]

-- 标识保护 · 平台对应的效果为软件品牌标识归许可方或关联方
def paragraph_4046 : Clause :=
  clause 4046 "2@4046" "e3661d7363676c6c" [
    express .provider .effect .user [.«软件品牌标识归许可方或关联方»],
    express .user .ban .provider [.«复制模仿使用发布标识», .«修改删除标识身份信息», .«自行实施利用转让相应知识产权»]]

-- 修改程序 · 法规变化或维护秩序及用户权益需要时，平台有权修改许可协议
def paragraph_4177 : Clause :=
  clause 4177 "1@4177" "ac04ac48243d4469" [
    express .provider .power .user [.«修改许可协议»] { alternatives := [.«法规变化», .«维护秩序及用户权益需要»] },
    express .provider .duty .user [.«法定或约定程序并以约定方式通知»] { required := [.«已变更协议»] }]

-- 变更异议 · 区分继续使用后可作推断与自动生效
def paragraph_4325 : Clause :=
  clause 4325 "2@4325" "21ab25c9322c69d3" [
    express .user .permission .provider [.«反馈意见»] { required := [.«不同意变更», .«变更生效前»] },
    express .provider .power .user [.«酌情调整变更»] { required := [.«已采纳反馈»] },
    express .user .duty .provider [.«自生效日起停用软件服务»] { required := [.«变更已生效», .«仍不同意变更»] },
    express .user .effect .provider [.«变更对本人不生效»] { required := [.«变更已生效», .«仍不同意变更»] },
    express .provider .power .user [.«推认同意变更»] { required := [.«变更已生效», .«继续使用»] }]

-- 许可终止 · 使用许可软件及服务时，用户应依授权规范使用尊重知识产权并依约履行
def paragraph_4495 : Clause :=
  clause 4495 "1@4495" "d8a175af03e099a3" [
    express .user .duty .provider [.«依授权规范使用尊重知识产权并依约履行»] { required := [.«使用许可软件及服务»] },
    express .provider .power .user [.«视违约中止终止或解除本协议»] { required := [.«违反本协议»] }]

-- 配套服务 · 需违反关联约定并因此被停服
def paragraph_4604 : Clause :=
  clause 4604 "2@4604" "43e9eefa6e29b85e" [
    express .provider .possibility .user [.«软件及服务无法正常使用»]
      { required := [.«违反关联方约定», .«关联方因此终止服务»] },
    express .provider .power .user [.«视违约中止终止或解除本协议»]
      { required := [.«违反关联方约定», .«关联方因此终止服务»] }]
    (needs := ["关联公司相关约定"])

-- 承诺联动 · 关联公司确认违诺还须发出按约处理通知
def paragraph_4727 : Clause :=
  clause 4727 "3@4727" "00990265ae1dc1c2" [
    express .provider .power .user [.«依承诺或协议限制许可及其他权益», .«中止或终止软件服务»]
      { required := [.«向许可方或关联方承诺», .«相关公司确认违诺», .«已通知许可方按约处理», .«保护交易秩序及用户权益»] }]
    (needs := ["所作承诺及相关协议"])

-- 终止存续 · 权利义务以终止前产生为界
def paragraph_4877 : Clause :=
  clause 4877 "4@4877" "bb96a4ac911df99a" [
    express .parties .effect .provider [.«终止前权义不受影响»] { required := [.«协议终止»] },
    express .user .liability .provider [.«赔偿损失费用含合理律师费调查取证费»]
      { required := [.«用户原因致许可方受第三方索赔行政处罚等»] },
    express .provider .claim .user [.«要求公开声明消除影响»] { required := [.«个人行为损害许可方商誉»] }]

-- 准据法 · 双方对应的效果为适用中国大陆法律
def paragraph_5037 : Clause :=
  clause 5037 "1@5037" "4d7b477b336e03a6" [
    express .parties .effect .provider [.«适用中国大陆法律»],
    express .parties .effect .provider [.«参照商业或行业惯例»] { excluded := [.«法律有相关规定»] }]

-- 争议管辖 · 软件服务相关争议时，双方对应的效果为协商解决
def paragraph_5112 : Clause :=
  clause 5112 "2@5112" "b2f04c2572c3ab83" [
    express .parties .effect .provider [.«协商解决»] { required := [.«软件服务相关争议»] },
    express .parties .permission .authority [.«向杭州市余杭区人民法院起诉»]
      { required := [.«软件服务相关争议», .«协商不成»] }]

-- 条款独立 · 条款废止或条款无效或条款不可执行时，双方对应的效果为其余条款及其部分仍有效
def paragraph_5179 : Clause :=
  clause 5179 "3@5179" "98b37043e2607fa0" [
    express .parties .effect .provider [.«其余条款及其部分仍有效»]
      { alternatives := [.«条款废止», .«条款无效», .«条款不可执行»] },
    express .parties .duty .provider [.«继续善意履行»] { alternatives := [.«条款废止», .«条款无效», .«条款不可执行»] }]

-- 提供者调整 · 业务调整时，平台可能变更软件服务主体
def paragraph_5250 : Clause :=
  clause 5250 "1@5250" "5f98a9443080991d" [
    express .provider .possibility .user [.«变更软件服务主体»] { required := [.«业务调整»] },
    express .provider .effect .user [.«新经营者履约并保留原权益»] { required := [.«经营者变更»] },
    express .user .permission .provider [.«按服务和具体行为识别争议相对方»] { required := [.«发生争议»] }]

-- 附件效力 · 平台对应的效果为附件一并入且同效
def paragraph_5370 : Clause :=
  clause 5370 "2@5370" "80eb15da65ed4e24" [
    express .provider .effect .user [.«附件一并入且同效»]]

-- 标题 · 平台对应的效果为标题不影响解释
def paragraph_5409 : Clause :=
  clause 5409 "3@5409" "521ef314a14e0dbe" [
    express .provider .effect .user [.«标题不影响解释»]]

-- 授权对象 · 列出支付宝支付科技有限公司并注明原名称，对应前文定义
def paragraph_5470 : Clause :=
  clause 5470 "@5470" "f58d64ef3fca1335" [] (sources := [779, 5370]) (reason := "列出支付宝支付科技有限公司并注明原名称，对应前文定义")

-- 卖家授权 · 限有效期内按闲鱼指示处理余额和待结算款
def paragraph_5504 : Clause :=
  clause 5504 "@5504" "d05102d676de1928" [
    express .external .permission .user [.«止付支付宝余额及待结算款», .«支付支付宝余额及待结算款»]
      { required := [.«卖家用户», .«本协议有效期内», .«依约收到杭州闲鱼指示»] }] (sources := [726, 5370, 5470])

def agreement : Agreement where
  version := "alibaba-xianyu-softwarelicense-cn-4879498e2b7ac17c"
  operator := "杭州闲鱼信息技术有限公司，互联网信息服务另由浙江阿里巴巴闲鱼网络科技有限公司提供"
  clauses := [
    paragraph_56, paragraph_115, paragraph_310, paragraph_420,
    paragraph_523, paragraph_613, paragraph_726, paragraph_779,
    paragraph_860, paragraph_939, paragraph_1021, paragraph_1163,
    paragraph_1261, paragraph_1351, paragraph_1435, paragraph_1492,
    paragraph_1627, paragraph_1656, paragraph_1751, paragraph_1848,
    paragraph_1929, paragraph_1983, paragraph_2094, paragraph_2173,
    paragraph_2218, paragraph_2260, paragraph_2282, paragraph_2342,
    paragraph_2369, paragraph_2410, paragraph_2509, paragraph_2607,
    paragraph_2777, paragraph_2848, paragraph_3003, paragraph_3096,
    paragraph_3168, paragraph_3209, paragraph_3329, paragraph_3486,
    paragraph_3608, paragraph_3730, paragraph_3767, paragraph_3797,
    paragraph_3850, paragraph_3891, paragraph_3995, paragraph_4046,
    paragraph_4177, paragraph_4325, paragraph_4495, paragraph_4604,
    paragraph_4727, paragraph_4877, paragraph_5037, paragraph_5112,
    paragraph_5179, paragraph_5250, paragraph_5370, paragraph_5409,
    paragraph_5470, paragraph_5504]

end Lean4Terms.Corporations.Alibaba.Xianyu.CN.SoftwareLicense.Observed20261219H4879498e
