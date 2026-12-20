import Lean4Terms.Domains.Terms.Agreement

namespace Lean4Terms.Corporations.Alibaba.Taobao.CN.SoftwareLicense.Updated20251204H741fdeeb

open Lean4Terms.Agreements

-- 签署地 · 签约地与争议管辖分别判断
def paragraph_44 : Clause :=
  clause 44 "@44" "dff0b631342e4e51" [
    express .parties .effect .provider [.«与淘宝中国软件公司在杭州余杭签约»]]

-- 许可前提 · 平台协议和隐私政策也是提供软件的前提
def paragraph_103 : Clause :=
  clause 103 "@103" "af4031ad1d8d4eac" [
    express .user .duty .provider [.«先读并同意平台协议与隐私政策», .«重点阅读免责法律争议条款»] { required := [.«使用前»] },
    express .provider .duty .user [.«加粗标识重点条款»],
    express .user .permission .provider [.«咨询客服»] { required := [.«有疑问»] },
    express .user .permission .provider [.«下载安装或开始使用»]
      { required := [.«完全同意本许可», .«已读并接受平台协议及隐私政策»] }]
    (needs := ["淘宝平台服务协议@T", "淘宝网隐私权政策"])

-- 规则并入 · 已公布且适用全体与未来依法生效的规则分别判断
def paragraph_297 : Clause :=
  clause 297 "@297" "7b90692f3f33d8c2" [
    express .provider .effect .user [.«服务条款和规则并入且同效»] { required := [.«已公布», .«适用全体使用者»] },
    express .provider .duty .user [.«依法定程序公布后生效»]
      { required := [.«追加条款规则»] }]
    (needs := ["淘宝平台服务协议@T", "淘宝网法律声明", "淘宝平台规则"])

-- 许可对象 · 下载平台提供的自研软件
def paragraph_440 : Clause :=
  clause 440 "1" "29a5faeb40b60b8e" [
    express .user .ban .provider [.«在相应系统手持终端外安装使用许可软件»]]

-- 淘宝服务 · 网站与软件都是服务载体
def paragraph_494 : Clause :=
  clause 494 "2" "2fa6ea7e815f39fc" [
    express .provider .effect .user [.«淘宝服务含网站软件及未来网络形态»]]

-- 终端限制 · 用户不得在未列明系统终端使用
def paragraph_582 : Clause :=
  clause 582 "1@582" "af3268971ceb748e" [
    express .user .ban .provider [.«在未列明系统终端使用»],
    express .provider .possibility .user [.«软硬件功能受损»] { required := [.«安装到不对应终端»] }]

-- 商用限制 · 另获许可仅排除具体运营禁令，或在许可覆盖的运营用途内也改变一般用途限制，分别计算
def paragraph_666 : Clause :=
  clause 666 "2@666" "f8bb59d343ac1290" [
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
def paragraph_723 : Clause :=
  clause 723 "3" "6343f6523a9531c8" [
    express .provider .effect .user [.«可能更新修改服务功能界面含增删功能»],
    express .user .permission .provider [.«依变更实况取得相应授权并适用协议»] { required := [.«已变更软件»] }]

-- 使用规范 · 用户应规范使用许可软件
def paragraph_859 : Clause :=
  clause 859 "1@859" "9ca0a2692f32e439" [
    express .user .duty .provider [.«规范使用许可软件»]]

-- 违法行为 · 用户不得实施网络危害欺诈盗用等违法活动、传播存储侵权或损害公序公益等信息
def paragraph_888 : Clause :=
  clause 888 "1)" "c894a7172462a85f" [
    express .user .ban .provider [.«实施网络危害欺诈盗用等违法活动», .«传播存储侵权或损害公序公益等信息»]] (sources := [859])

-- 擅自利用 · 排除获授权时，用户不得租借再许可复制修改链接转载汇编发布镜像软件或组件、借软件开发衍生兼容互联等产品
def paragraph_983 : Clause :=
  clause 983 "2)" "1e10c9e667fc3984" [
    express .user .ban .provider [.«租借再许可复制修改链接转载汇编发布镜像软件或组件», .«借软件开发衍生兼容互联等产品»]
      { excluded := [.«获授权»] }] (sources := [859])

-- 第三方工具 · 排除许可方或关联方开发授权认可时，用户不得通过第三方兼容软件系统登录使用
def paragraph_1080 : Clause :=
  clause 1080 "3)" "2b11f9323e6db57a" [
    express .user .ban .provider [.«通过第三方兼容软件系统登录使用»] { excluded := [.«许可方或关联方开发授权认可»] },
    express .user .ban .provider [.«使用插件外挂或自动化工具»]
      { excluded := [.«许可方或关联方开发授权认证»] }] (sources := [859])

-- 技术措施 · 用户不得删除版权标记、改删规避知识产权保护措施
def paragraph_1168 : Clause :=
  clause 1168 "4)" "018fcc7095700d27" [
    express .user .ban .provider [.«删除版权标记», .«改删规避知识产权保护措施»]] (sources := [859])

-- 数据操作 · 包含非授权工具接入等方式
def paragraph_1222 : Clause :=
  clause 1222 "5)" "69f0c7c76952de2e" [
    express .user .ban .provider [.«获取复制修改软件及终端释放数据与交互数据», .«据此创作衍生作品»]] (sources := [859])

-- 功能变更 · 用户不得改造指令数据包等变动功能效果、网络公开传播或运营此类软件
def paragraph_1333 : Clause :=
  clause 1333 "6)" "db0f6fc1db43819c" [
    express .user .ban .provider [.«改造指令数据包等变动功能效果», .«网络公开传播或运营此类软件»]] (sources := [859])

-- 其他违规 · 方式违法或目的违法或方式与协议不符时，用户不得使用许可软件
def paragraph_1412 : Clause :=
  clause 1412 "7)" "1f82f3b8379ad72d" [
    express .user .ban .provider [.«使用许可软件»]
      { alternatives := [.«方式违法», .«目的违法», .«方式与协议不符»] }] (sources := [859])

-- 涉嫌违反 · 可以并用多项措施，尚未确认违约
def paragraph_1457 : Clause :=
  clause 1457 "2@1457" "da911a6d190bde92" [
    express .provider .possibility .user [.«采取一项或多项措施»]
      { required := [.«涉嫌违反使用规范»] }] (sources := [859])

-- 服务限制 · 涉嫌违反使用规范时，平台有权中止或终止软件许可及相关服务
def paragraph_1499 : Clause :=
  clause 1499 "1)@1499" "538f39eab2b8829f" [
    express .provider .power .user [.«中止或终止软件许可及相关服务»]
      { required := [.«涉嫌违反使用规范»] }] (sources := [1457])

-- 信息处置 · 涉嫌违反使用规范，信息涉嫌违法违规或信息涉嫌违反政策或信息涉嫌侵权或信息涉嫌违反协议时，平台有权删除相关信息
def paragraph_1521 : Clause :=
  clause 1521 "2)@1521" "e8c7fc4fd2fd59f1" [
    express .provider .power .user [.«删除相关信息»]
      { required := [.«涉嫌违反使用规范»],
        alternatives := [.«信息涉嫌违法违规», .«信息涉嫌违反政策», .«信息涉嫌侵权», .«信息涉嫌违反协议»] }] (sources := [1457])

-- 其他限制 · 涉嫌违反使用规范且约定或规则有依据时，平台有权采取其他限制措施
def paragraph_1585 : Clause :=
  clause 1585 "3)@1585" "f22d2626eed27f2b" [
    express .provider .power .user [.«采取其他限制措施»]
      { required := [.«涉嫌违反使用规范», .«约定或规则有依据»] }] (sources := [1457])
    (needs := ["相关限制规则"])

-- 用户行为 · 用户承担的责任为独立承担个人行为法律责任
def paragraph_1612 : Clause :=
  clause 1612 "3@1612" "d06900c01e9597dc" [
    express .user .liability .provider [.«独立承担个人行为法律责任»],
    express .provider .disclaimer .user [.«用户个人行为损失与费用»]]

-- 增值收费 · 服务存在和收费均不确定，开始收费前须通知
def paragraph_1653 : Clause :=
  clause 1653 "4" "1b8f5eea36222735" [
    express .provider .possibility .user [.«提供增值服务并可能收费»] { required := [.«市场与技术发展»] },
    express .provider .duty .user [.«事先适当通知标准»] { required := [.«拟开始收费»] },
    express .user .permission .provider [.«拒绝收费增值项目»] { required := [.«属收费增值项目»] }]

-- 第三方功能 · 平台可能包含第三方功能服务
def paragraph_1752 : Clause :=
  clause 1752 "@1752" "e986668d95f378ed" [
    express .provider .possibility .user [.«包含第三方功能服务»],
    express .provider .effect .user [.«已取得第三方授权»] { required := [.«包含第三方服务»] }]

-- 实际提供方 · 许可方不能就独立第三方服务在本协议内授权或保证
def paragraph_1850 : Clause :=
  clause 1850 "1)@1850" "30acb230faf9dba6" [
    express .provider .effect .user [.«第三方协议由用户与第三方达成», .«本协议未授权保证支持第三方服务»]
      { required := [.«使用第三方服务»] },
    express .user .permission .external [.«直接与第三方联系协商»]
      { alternatives := [.«第三方服务有问题需求», .«发生第三方服务争议»] }]
    (needs := ["第三方服务约定"])

-- 功能进退 · 改善体验或强化安全时，平台可能增减第三方服务
def paragraph_2019 : Clause :=
  clause 2019 "2)@2019" "00d0b0afec8db7c1" [
    express .provider .possibility .user [.«增减第三方服务»] { alternatives := [.«改善体验», .«强化安全»] },
    express .provider .effect .user [.«新服务同适用本条»] { required := [.«新增第三方服务»] }]

-- 第三方信息 · 停用后停止传递，未说明删除既有副本
def paragraph_2090 : Clause :=
  clause 2090 "3)@2090" "8bd8a301d6bc0422" [
    express .provider .duty .user [.«最小限度提供相关信息»]
      { required := [.«有具体授权», .«符合隐私政策», .«为服务所必需»],
        excluded := [.«停止第三方服务»] },
    express .user .permission .provider [.«停止第三方服务»] { required := [.«不愿第三方获取信息»] },
    express .provider .duty .user [.«停止向第三方传递信息»]
      { required := [.«停止第三方服务»] }]
    (needs := ["第三方授权", "淘宝网隐私权政策"])

-- 隐私披露 · 平台对应的效果为隐私政策披露收集使用共享存储保护事项
def paragraph_2240 : Clause :=
  clause 2240 "@2240" "f0831267f8916073" [
    express .provider .effect .user [.«隐私政策披露收集使用共享存储保护事项»],
    express .user .advice .provider [.«完整阅读隐私政策»]] (needs := ["淘宝网隐私权政策"])

-- 发布保证 · 发布信息时，用户应保证发布信息有合法权利
def paragraph_2361 : Clause :=
  clause 2361 "1@2361" "b9f8c2f4e2ec5af1" [
    express .user .duty .provider [.«保证发布信息有合法权利»] { required := [.«发布信息»] },
    express .provider .power .user [.«依法依约删除或屏蔽»]
      { required := [.«发布信息»],
        excluded := [.«拥有相应合法权利»] }]

-- 非个人信息许可 · 法定保护期限内，未从列举行为推得再许可
def paragraph_2420 : Clause :=
  clause 2420 "2@2420" "a44e78c0465c37f1" [
    express .provider .permission .user [.«免费使用非个人信息», .«存储复制修订编辑发布展示翻译分发», .«制作衍生并纳入其他作品»]
      { required := [.«非个人信息», .«提供发布或软件服务中形成», .«法定保护期内»] }]

-- 技术保障 · 最大努力与特定事由免责并存
def paragraph_2589 : Clause :=
  clause 2589 "1@2589" "adfbe60e23e8309c" [
    express .provider .effort .user [.«尽最大努力确保技术信息安全有效准确可靠»],
    express .provider .disclaimer .user [.«履行障碍等引起的直接间接损失»] { required := [.«因所列事由履行障碍瑕疵延后或变更致损»] }]

-- 不可抗力 · 履行障碍瑕疵延后或变更致损且不可抗力所致时，平台声明免于承担直接间接损失
def paragraph_2708 : Clause :=
  clause 2708 "1)@2708" "e7a1632a75780266" [
    express .provider .disclaimer .user [.«直接间接损失»]
      { required := [.«履行障碍瑕疵延后或变更致损», .«不可抗力所致»] }] (sources := [2589])

-- 公共服务 · 履行障碍瑕疵延后或变更致损且电信调整故障等公共服务所致时，平台声明免于承担直接间接损失
def paragraph_2750 : Clause :=
  clause 2750 "2)@2750" "8f30a0fa2484b36c" [
    express .provider .disclaimer .user [.«直接间接损失»]
      { required := [.«履行障碍瑕疵延后或变更致损», .«电信调整故障等公共服务所致»] }] (sources := [2589])

-- 用户端因素 · 履行障碍瑕疵延后或变更致损，用户设备软件系统线路故障所致或非约定使用所致时，平台声明免于承担直接间接损失
def paragraph_2780 : Clause :=
  clause 2780 "3)@2780" "797cf5975ae0dbd0" [
    express .provider .disclaimer .user [.«直接间接损失»]
      { required := [.«履行障碍瑕疵延后或变更致损»],
        alternatives := [.«用户设备软件系统线路故障所致», .«非约定使用所致»] }] (sources := [2589])

-- 故障与维护 · 履行障碍瑕疵延后或变更致损且已尽善意管理，设备系统紧急故障维护所致或网络信息数据安全等所致时，平台声明免于承担直接间接损失
def paragraph_2833 : Clause :=
  clause 2833 "4)@2833" "d94f4067e3f405c1" [
    express .provider .disclaimer .user [.«直接间接损失»]
      { required := [.«履行障碍瑕疵延后或变更致损», .«已尽善意管理»],
        alternatives := [.«设备系统紧急故障维护所致», .«网络信息数据安全等所致»] }] (sources := [2589])

-- 赔偿上限 · 非给付承诺，不以购物总金额替代许可或服务费
def paragraph_2874 : Clause :=
  clause 2874 "2@2874" "ba7502e32ec3c51c" [
    express .provider .effect .user [.«最高赔偿不超过本协议相关实收许可或服务费总额»]
      { required := [.«许可方原因»],
        alternatives := [.«软件异常中断», .«相关服务不可用»] }]

-- 软件权属 · 平台对应的效果为许可方享有软件文档相关授权商业秘密及知识产权
def paragraph_2979 : Clause :=
  clause 2979 "1@2979" "79d09463b6c6c36d" [
    express .provider .effect .user [.«许可方享有软件文档相关授权商业秘密及知识产权»]]

-- 标识保护 · 平台对应的效果为软件品牌标识归许可方或关联方
def paragraph_3030 : Clause :=
  clause 3030 "2@3030" "fdeabe2f1d72734d" [
    express .provider .effect .user [.«软件品牌标识归许可方或关联方»],
    express .user .ban .provider [.«复制模仿使用发布标识», .«修改删除标识身份信息», .«自行实施利用转让相应知识产权»]]

-- 修改程序 · 法规变化或维护秩序及消费者权益需要时，平台有权修改许可协议
def paragraph_3162 : Clause :=
  clause 3162 "1@3162" "8f5d783a5d55a29d" [
    express .provider .power .user [.«修改许可协议»] { alternatives := [.«法规变化», .«维护秩序及消费者权益需要»] },
    express .provider .duty .user [.«法定或约定程序并以约定方式通知»] { required := [.«已变更协议»] }]

-- 变更异议 · 区分继续使用后可作推断与自动生效
def paragraph_3311 : Clause :=
  clause 3311 "2@3311" "23f5da2c42234e96" [
    express .user .permission .provider [.«反馈意见»] { required := [.«不同意变更», .«变更生效前»] },
    express .provider .power .user [.«酌情调整变更»] { required := [.«已采纳反馈»] },
    express .user .duty .provider [.«自生效日起停用软件服务»] { required := [.«变更已生效», .«仍不同意变更»] },
    express .user .effect .provider [.«变更对本人不生效»] { required := [.«变更已生效», .«仍不同意变更»] },
    express .provider .power .user [.«推认同意变更»] { required := [.«变更已生效», .«继续使用»] }]

-- 许可终止 · 使用许可软件及服务时，用户应依授权规范使用尊重知识产权并依约履行
def paragraph_3481 : Clause :=
  clause 3481 "1@3481" "d8a175af03e099a3" [
    express .user .duty .provider [.«依授权规范使用尊重知识产权并依约履行»] { required := [.«使用许可软件及服务»] },
    express .provider .power .user [.«视违约中止终止或解除本协议»] { required := [.«违反本协议»] }]

-- 配套服务 · 需违反关联约定并因此被停服
def paragraph_3590 : Clause :=
  clause 3590 "2@3590" "50f5d5a89497899f" [
    express .provider .possibility .user [.«软件及服务无法正常使用»]
      { required := [.«违反关联方约定», .«关联方因此终止服务»] },
    express .provider .power .user [.«视违约中止终止或解除本协议»]
      { required := [.«违反关联方约定», .«关联方因此终止服务»] }]
    (needs := ["关联公司相关约定"])

-- 承诺联动 · 关联公司确认违诺还须发出按约处理通知
def paragraph_3717 : Clause :=
  clause 3717 "3@3717" "2a9fa2a81226d596" [
    express .provider .power .user [.«依承诺或协议限制许可及其他权益», .«中止或终止软件服务»]
      { required := [.«向许可方或关联方承诺», .«相关公司确认违诺», .«已通知许可方按约处理», .«保护交易秩序及消费者权益»] }]
    (needs := ["所作承诺及相关协议"])

-- 终止存续 · 权利义务以终止前产生为界
def paragraph_3868 : Clause :=
  clause 3868 "4@3868" "bb96a4ac911df99a" [
    express .parties .effect .provider [.«终止前权义不受影响»] { required := [.«协议终止»] },
    express .user .liability .provider [.«赔偿损失费用含合理律师费调查取证费»]
      { required := [.«用户原因致许可方受第三方索赔行政处罚等»] },
    express .provider .claim .user [.«要求公开声明消除影响»] { required := [.«个人行为损害许可方商誉»] }]

-- 准据法 · 双方对应的效果为适用中国大陆法律
def paragraph_4029 : Clause :=
  clause 4029 "1@4029" "e4ccc6d85975732a" [
    express .parties .effect .provider [.«适用中国大陆法律»],
    express .parties .effect .provider [.«参照商业或行业惯例»] { excluded := [.«法律有相关规定»] }]

-- 争议管辖 · 软件服务相关争议时，双方对应的效果为协商解决
def paragraph_4101 : Clause :=
  clause 4101 "2@4101" "b421f2f8267261ba" [
    express .parties .effect .provider [.«协商解决»] { required := [.«软件服务相关争议»] },
    express .parties .permission .authority [.«向被告所在地有管辖权法院起诉»]
      { required := [.«软件服务相关争议», .«协商不成»] }]

-- 条款独立 · 条款废止或条款无效或条款不可执行时，双方对应的效果为其余条款及其部分仍有效
def paragraph_4172 : Clause :=
  clause 4172 "3@4172" "8071e186ef5644a3" [
    express .parties .effect .provider [.«其余条款及其部分仍有效»]
      { alternatives := [.«条款废止», .«条款无效», .«条款不可执行»] },
    express .parties .duty .provider [.«继续善意履行»] { alternatives := [.«条款废止», .«条款无效», .«条款不可执行»] }]

-- 提供者调整 · 业务调整时，平台可能变更软件服务主体
def paragraph_4242 : Clause :=
  clause 4242 "1@4242" "5f98a9443080991d" [
    express .provider .possibility .user [.«变更软件服务主体»] { required := [.«业务调整»] },
    express .provider .effect .user [.«新经营者履约并保留原权益»] { required := [.«经营者变更»] },
    express .user .permission .provider [.«按服务和具体行为识别争议相对方»] { required := [.«发生争议»] }]

-- 标题 · 平台对应的效果为标题不影响解释
def paragraph_4362 : Clause :=
  clause 4362 "2@4362" "a4e6caaaccf22d24" [
    express .provider .effect .user [.«标题不影响解释»]]

def agreement : Agreement where
  version := "alibaba-taobao-softwarelicense-cn-741fdeeb53087aa1"
  operator := "淘宝（中国）软件有限公司"
  clauses := [
    paragraph_44, paragraph_103, paragraph_297, paragraph_440,
    paragraph_494, paragraph_582, paragraph_666, paragraph_723,
    paragraph_859, paragraph_888, paragraph_983, paragraph_1080,
    paragraph_1168, paragraph_1222, paragraph_1333, paragraph_1412,
    paragraph_1457, paragraph_1499, paragraph_1521, paragraph_1585,
    paragraph_1612, paragraph_1653, paragraph_1752, paragraph_1850,
    paragraph_2019, paragraph_2090, paragraph_2240, paragraph_2361,
    paragraph_2420, paragraph_2589, paragraph_2708, paragraph_2750,
    paragraph_2780, paragraph_2833, paragraph_2874, paragraph_2979,
    paragraph_3030, paragraph_3162, paragraph_3311, paragraph_3481,
    paragraph_3590, paragraph_3717, paragraph_3868, paragraph_4029,
    paragraph_4101, paragraph_4172, paragraph_4242, paragraph_4362]

end Lean4Terms.Corporations.Alibaba.Taobao.CN.SoftwareLicense.Updated20251204H741fdeeb
