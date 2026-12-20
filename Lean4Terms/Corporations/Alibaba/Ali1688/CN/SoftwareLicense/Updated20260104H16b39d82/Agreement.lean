import Lean4Terms.Domains.Terms.Agreement

namespace Lean4Terms.Corporations.Alibaba.Ali1688.CN.SoftwareLicense.Updated20260104H16b39d82

open Lean4Terms.Agreements

-- 签署人 · 双方对应的效果为与阿里巴巴中国网络技术公司签约
def paragraph_53 : Clause :=
  clause 53 "@53" "7e25da76b43b40ed" [
    express .parties .effect .provider [.«与阿里巴巴中国网络技术公司签约»]]

-- 许可前提 · 使用前时，用户应先读并同意平台协议与隐私政策、重点阅读免责法律争议条款
def paragraph_110 : Clause :=
  clause 110 "@110" "8e0b196589c26dc1" [
    express .user .duty .provider [.«先读并同意平台协议与隐私政策», .«重点阅读免责法律争议条款»] { required := [.«使用前»] },
    express .provider .duty .user [.«加粗标识重点条款»]] (needs := ["阿里巴巴服务条款@ABA", "1688隐私政策"])

-- 启用 · 有疑问时，用户可咨询客服
def paragraph_252 : Clause :=
  clause 252 "@252" "ae31c1237739e9a2" [
    express .user .permission .provider [.«咨询客服»] { required := [.«有疑问»] },
    express .user .permission .provider [.«下载安装或开始使用»]
      { required := [.«完全同意本许可», .«已读并接受平台协议及隐私政策»] }] (sources := [110])

-- 规则并入 · 列明1688及另两域名范围
def paragraph_301 : Clause :=
  clause 301 "@301" "03f7ee2bd92c9cf8" [
    express .provider .effect .user [.«服务条款和规则并入且同效»] { required := [.«已公布», .«适用全体使用者»] },
    express .provider .duty .user [.«依法定程序公布后生效»]
      { required := [.«追加条款规则»] }]
    (needs := ["阿里巴巴服务条款@ABA", "1688法律声明", "1688规则"])

-- 许可对象 · 下载平台提供的自研软件
def paragraph_493 : Clause :=
  clause 493 "1" "29a5faeb40b60b8e" [
    express .user .ban .provider [.«在相应系统手持终端外安装使用许可软件»]]

-- 服务载体 · 平台对应的效果为服务包含网站软件等现有和新网络形式
def paragraph_547 : Clause :=
  clause 547 "2" "129f635a70884c27" [
    express .provider .effect .user [.«服务包含网站软件等现有和新网络形式»]]

-- 终端限制 · 用户不得在未列明系统平台及终端使用
def paragraph_624 : Clause :=
  clause 624 "1@624" "a6faea697cd4283b" [
    express .user .ban .provider [.«在未列明系统平台及终端使用»],
    express .provider .possibility .user [.«软硬件功能受损»] { required := [.«安装到不对应终端»] }]

-- 商用限制 · 本款商业运营禁令未列另获许可的例外
def paragraph_706 : Clause :=
  clause 706 "2@706" "81c78e66a8a27851" [
    express .user .ban .provider [.«超出非商业范围»] { required := [.«商业目的»] },
    express .user .ban .provider [.«商业运营安装», .«商业运营使用», .«商业运营运行»] { required := [.«商业运营目的»] }]

-- 新功能 · 平台对应的效果为变更升级修改或转移软件功能并开发新功能服务
def paragraph_752 : Clause :=
  clause 752 "3" "a5f2c39bcb0fce6d" [
    express .provider .effect .user [.«变更升级修改或转移软件功能并开发新功能服务»],
    express .user .permission .provider [.«取得相应授权并适用本协议»]
      { required := [.«新增功能或服务»],
        excluded := [.«有独立协议»] }]
    (needs := ["独立功能协议"])

-- 使用规范 · 用户应规范使用许可软件
def paragraph_857 : Clause :=
  clause 857 "1@857" "9ca0a2692f32e439" [
    express .user .duty .provider [.«规范使用许可软件»]]

-- 违法行为 · 用户不得实施网络危害欺诈盗用等违法活动、传播存储侵权或损害公序公益等信息
def paragraph_886 : Clause :=
  clause 886 "1)" "c894a7172462a85f" [
    express .user .ban .provider [.«实施网络危害欺诈盗用等违法活动», .«传播存储侵权或损害公序公益等信息»]] (sources := [857])

-- 擅自利用 · 排除获授权时，用户不得租借再许可复制修改链接转载汇编发布镜像软件或组件、借软件开发衍生兼容互联等产品
def paragraph_981 : Clause :=
  clause 981 "2)" "1e10c9e667fc3984" [
    express .user .ban .provider [.«租借再许可复制修改链接转载汇编发布镜像软件或组件», .«借软件开发衍生兼容互联等产品»]
      { excluded := [.«获授权»] }] (sources := [857])

-- 第三方工具 · 排除许可方或关联方开发授权认可时，用户不得通过第三方兼容软件系统登录使用
def paragraph_1078 : Clause :=
  clause 1078 "3)" "2b11f9323e6db57a" [
    express .user .ban .provider [.«通过第三方兼容软件系统登录使用»] { excluded := [.«许可方或关联方开发授权认可»] },
    express .user .ban .provider [.«使用插件外挂或自动化工具»]
      { excluded := [.«许可方或关联方开发授权认证»] }] (sources := [857])

-- 技术措施 · 用户不得删除版权标记、改删规避应用中许可方知识产权保护措施
def paragraph_1166 : Clause :=
  clause 1166 "4)" "adc033579c21bc91" [
    express .user .ban .provider [.«删除版权标记», .«改删规避应用中许可方知识产权保护措施»]] (sources := [857])

-- 数据操作 · 包含非授权工具接入等方式
def paragraph_1226 : Clause :=
  clause 1226 "5)" "69f0c7c76952de2e" [
    express .user .ban .provider [.«获取复制修改软件及终端释放数据与交互数据», .«据此创作衍生作品»]] (sources := [857])

-- 功能变更 · 用户不得改造指令数据包等变动功能效果、网络公开传播或运营此类软件
def paragraph_1337 : Clause :=
  clause 1337 "6)" "db0f6fc1db43819c" [
    express .user .ban .provider [.«改造指令数据包等变动功能效果», .«网络公开传播或运营此类软件»]] (sources := [857])

-- 其他违规 · 方式违法或目的违法或方式与协议不符时，用户不得使用许可软件
def paragraph_1416 : Clause :=
  clause 1416 "7)" "58ea57c84488c7c2" [
    express .user .ban .provider [.«使用许可软件»]
      { alternatives := [.«方式违法», .«目的违法», .«方式与协议不符»] }] (sources := [857])

-- 违规处置 · 下列分别规定使用限制、信息处置和赔偿
def paragraph_1463 : Clause :=
  clause 1463 "2@1463" "a2a027d94edb316f" [] (reason := "下列分别规定使用限制、信息处置和赔偿")

-- 违规判断 · 平台对应的效果为认定是否涉嫌违反使用规范
def paragraph_1473 : Clause :=
  clause 1473 "1)@1473" "b70aa582f7c24708" [
    express .provider .effect .user [.«认定是否涉嫌违反使用规范»],
    express .provider .power .user [.«依认定中止或终止使用许可», .«依约采取其他限制»]
      { required := [.«认定涉嫌违反使用规范»] }] (sources := [857, 1463])

-- 信息删除 · 使用软件发布信息，信息涉嫌违法或信息涉嫌侵权或信息违反协议时，平台应直接删除信息
def paragraph_1534 : Clause :=
  clause 1534 "2)@1534" "1f56505bcad40a34" [
    express .provider .duty .user [.«直接删除信息»]
      { required := [.«使用软件发布信息»],
        alternatives := [.«信息涉嫌违法», .«信息涉嫌侵权», .«信息违反协议»] }] (sources := [1463])

-- 第三方损害 · 违反使用规范致第三方受损时，用户承担的责任为独立承担法律责任
def paragraph_1586 : Clause :=
  clause 1586 "3)@1586" "64dc33135da26e23" [
    express .user .liability .external [.«独立承担法律责任»] { required := [.«违反使用规范致第三方受损»] },
    express .user .duty .provider [.«保障许可方免受损失与增加费用»]
      { required := [.«违反使用规范致第三方受损»] }] (sources := [1463])

-- 赔偿 · 违法或违反本协议，致许可方损失或致第三方索赔或致行政处罚时，用户承担的责任为赔偿损失费用含合理律师费调查取证费
def paragraph_1654 : Clause :=
  clause 1654 "4)@1654" "53b94f47080202bd" [
    express .user .liability .provider [.«赔偿损失费用含合理律师费调查取证费»]
      { required := [.«违法或违反本协议»],
        alternatives := [.«致许可方损失», .«致第三方索赔», .«致行政处罚»] }] (sources := [1463])

-- 增值收费 · 服务存在和收费均不确定，开始收费前须通知
def paragraph_1753 : Clause :=
  clause 1753 "3@1753" "1c4230f3e385b530" [
    express .provider .possibility .user [.«提供增值服务并可能收费»] { required := [.«市场与技术发展»] },
    express .provider .duty .user [.«事先适当通知标准»] { required := [.«拟开始收费»] },
    express .user .permission .provider [.«拒绝收费增值项目»] { required := [.«属收费增值项目»] }]

-- 第三方功能 · 平台可能包含第三方功能服务
def paragraph_1852 : Clause :=
  clause 1852 "1@1852" "c6da8f97dcda1bc3" [
    express .provider .possibility .user [.«包含第三方功能服务»],
    express .provider .effect .user [.«已取得第三方授权»] { required := [.«包含第三方服务»] }]

-- 实际提供方 · 许可方不能就独立第三方服务在本协议内授权或保证
def paragraph_1933 : Clause :=
  clause 1933 "2@1933" "b8a4a827142e2f83" [
    express .provider .effect .user [.«第三方协议由用户与第三方达成», .«本协议未授权保证支持第三方服务»]
      { required := [.«使用第三方服务»] },
    express .user .permission .external [.«直接与第三方联系协商»]
      { alternatives := [.«第三方服务有问题需求», .«发生第三方服务争议»] }]
    (needs := ["第三方服务约定"])

-- 功能进退 · 改善体验或强化安全时，平台可能增减第三方服务
def paragraph_2103 : Clause :=
  clause 2103 "3@2103" "10a1dd7543bfc606" [
    express .provider .possibility .user [.«增减第三方服务»] { alternatives := [.«改善体验», .«强化安全»] },
    express .provider .effect .user [.«新服务同适用本条»] { required := [.«新增第三方服务»] }]

-- 第三方信息 · 停用后停止传递，未说明删除既有副本
def paragraph_2175 : Clause :=
  clause 2175 "4" "eceff67e94364f13" [
    express .provider .duty .user [.«最小限度提供相关信息»]
      { required := [.«有具体授权», .«符合隐私政策», .«为服务所必需»],
        excluded := [.«停止第三方服务»] },
    express .user .permission .provider [.«停止第三方服务»] { required := [.«不愿第三方获取信息»] },
    express .provider .duty .user [.«停止向第三方传递信息»]
      { required := [.«停止第三方服务»] }]
    (needs := ["第三方授权", "1688隐私政策"])

-- 第三方停供 · 需第三方确认违约停供并要求处理
def paragraph_2311 : Clause :=
  clause 2311 "5" "71f23412b32f5c3e" [
    express .provider .possibility .user [.«中止终止许可或其他限制»]
      { required := [.«第三方确认违约», .«第三方停供», .«第三方要求处理»] }]
    (needs := ["第三方服务约定"])

-- 隐私披露 · 平台对应的效果为隐私政策披露收集使用共享存储保护事项
def paragraph_2437 : Clause :=
  clause 2437 "@2437" "1418796c0928b4fb" [
    express .provider .effect .user [.«隐私政策披露收集使用共享存储保护事项»],
    express .user .advice .provider [.«完整阅读隐私政策»]] (needs := ["1688隐私政策"])

-- 发布保证 · 发布信息时，用户应保证发布信息有合法权利
def paragraph_2552 : Clause :=
  clause 2552 "1@2552" "b9f8c2f4e2ec5af1" [
    express .user .duty .provider [.«保证发布信息有合法权利»] { required := [.«发布信息»] },
    express .provider .power .user [.«依法依约删除或屏蔽»]
      { required := [.«发布信息»],
        excluded := [.«拥有相应合法权利»] }]

-- 非个人信息许可 · 法定保护期限内，未从列举行为推得再许可
def paragraph_2611 : Clause :=
  clause 2611 "2@2611" "ac249151a9ae39f8" [
    express .provider .permission .user [.«免费使用非个人信息», .«存储复制修订编辑发布展示翻译分发», .«制作衍生并纳入其他作品»]
      { required := [.«非个人信息», .«提供发布或软件服务中形成», .«法定保护期内»] }]

-- 技术保障 · 最大努力与特定事由免责并存
def paragraph_2782 : Clause :=
  clause 2782 "1@2782" "08711d0ffe685619" [
    express .provider .effort .user [.«尽最大努力确保技术信息安全有效准确可靠»],
    express .provider .disclaimer .user [.«履行障碍等引起的直接间接损失»] { required := [.«因所列事由履行障碍瑕疵延后或变更致损»] }]

-- 不可抗力 · 履行障碍瑕疵延后或变更致损且不可抗力所致时，平台声明免于承担直接间接损失
def paragraph_2903 : Clause :=
  clause 2903 "1)@2903" "e7a1632a75780266" [
    express .provider .disclaimer .user [.«直接间接损失»]
      { required := [.«履行障碍瑕疵延后或变更致损», .«不可抗力所致»] }] (sources := [2782])

-- 公共服务 · 履行障碍瑕疵延后或变更致损且电信调整故障等公共服务所致时，平台声明免于承担直接间接损失
def paragraph_2945 : Clause :=
  clause 2945 "2)@2945" "8f30a0fa2484b36c" [
    express .provider .disclaimer .user [.«直接间接损失»]
      { required := [.«履行障碍瑕疵延后或变更致损», .«电信调整故障等公共服务所致»] }] (sources := [2782])

-- 用户端因素 · 履行障碍瑕疵延后或变更致损，用户设备软件系统线路故障所致或非约定使用所致时，平台声明免于承担直接间接损失
def paragraph_2975 : Clause :=
  clause 2975 "3)@2975" "797cf5975ae0dbd0" [
    express .provider .disclaimer .user [.«直接间接损失»]
      { required := [.«履行障碍瑕疵延后或变更致损»],
        alternatives := [.«用户设备软件系统线路故障所致», .«非约定使用所致»] }] (sources := [2782])

-- 故障与维护 · 履行障碍瑕疵延后或变更致损且已尽善意管理，设备系统紧急故障维护所致或网络信息数据安全等所致时，平台声明免于承担直接间接损失
def paragraph_3028 : Clause :=
  clause 3028 "4)@3028" "d94f4067e3f405c1" [
    express .provider .disclaimer .user [.«直接间接损失»]
      { required := [.«履行障碍瑕疵延后或变更致损», .«已尽善意管理»],
        alternatives := [.«设备系统紧急故障维护所致», .«网络信息数据安全等所致»] }] (sources := [2782])

-- 赔偿上限 · 非给付承诺，不以购物总金额替代许可或服务费
def paragraph_3069 : Clause :=
  clause 3069 "2@3069" "ba7502e32ec3c51c" [
    express .provider .effect .user [.«最高赔偿不超过本协议相关实收许可或服务费总额»]
      { required := [.«许可方原因»],
        alternatives := [.«软件异常中断», .«相关服务不可用»] }]

-- 软件著作权 · 平台对应的效果为许可方享有软件文档著作权商业秘密及相关知识产权
def paragraph_3174 : Clause :=
  clause 3174 "1@3174" "a26012aa11f8018a" [
    express .provider .effect .user [.«许可方享有软件文档著作权商业秘密及相关知识产权»]]

-- 标识 · 平台对应的效果为软件品牌标识归许可方及关联方
def paragraph_3224 : Clause :=
  clause 3224 "2@3224" "0917e60d03159068" [
    express .provider .effect .user [.«软件品牌标识归许可方及关联方»],
    express .user .ban .provider [.«复制模仿使用发布标识», .«修改删除标识身份信息»]]

-- 知识产权 · 两类主体事先书面同意，涵盖非营利目的
def paragraph_3328 : Clause :=
  clause 3328 "3@3328" "baa2df9b723bf587" [
    express .user .ban .provider [.«实施利用转让相应知识产权»]
      { excluded := [.«许可方及关联方事先书面同意»] } (ways := [.direct, .allow])] (sources := [3174, 3224])

-- 修改程序 · 法规变化或维护秩序及用户权益需要时，平台有权修改许可协议
def paragraph_3409 : Clause :=
  clause 3409 "1@3409" "ac04ac48243d4469" [
    express .provider .power .user [.«修改许可协议»] { alternatives := [.«法规变化», .«维护秩序及用户权益需要»] },
    express .provider .duty .user [.«法定或约定程序并以约定方式通知»] { required := [.«已变更协议»] }]

-- 变更异议 · 区分继续使用后可作推断与自动生效
def paragraph_3557 : Clause :=
  clause 3557 "2@3557" "23f5da2c42234e96" [
    express .user .permission .provider [.«反馈意见»] { required := [.«不同意变更», .«变更生效前»] },
    express .provider .power .user [.«酌情调整变更»] { required := [.«已采纳反馈»] },
    express .user .duty .provider [.«自生效日起停用软件服务»] { required := [.«变更已生效», .«仍不同意变更»] },
    express .user .effect .provider [.«变更对本人不生效»] { required := [.«变更已生效», .«仍不同意变更»] },
    express .provider .power .user [.«推认同意变更»] { required := [.«变更已生效», .«继续使用»] }]

-- 严重违约 · 使用许可层面的明确后果
def paragraph_3726 : Clause :=
  clause 3726 "1@3726" "1940e2d7597f6e75" [
    express .user .duty .provider [.«依授权规范使用尊重知识产权并依约履行»] { required := [.«获取许可»] },
    express .provider .effect .user [.«终止使用许可»] { required := [.«严重违反本协议»] }]

-- 站点停服 · 本方或关联站点均可能触发，仍由许可方选择
def paragraph_3817 : Clause :=
  clause 3817 "2@3817" "764347a0f1ea1af2" [
    express .provider .possibility .user [.«软件无法正常使用»]
      { required := [.«违反本方或关联方约定», .«任一相应网站因此终止服务»] },
    express .provider .power .user [.«终止使用许可»]
      { required := [.«违反本方或关联方约定», .«任一相应网站因此终止服务»] }]
    (needs := ["关联公司相关约定"])

-- 承诺处理 · 向许可方或关联方承诺且相关公司确认违诺且已通知许可方按约处理且维护平台秩序及保护用户权益时，平台有权依约限制许可及可控权益、中止或终止使用许可
def paragraph_3921 : Clause :=
  clause 3921 "3@3921" "ecac6bb9ba8aa2b4" [
    express .provider .power .user [.«依约限制许可及可控权益», .«中止或终止使用许可»]
      { required := [.«向许可方或关联方承诺», .«相关公司确认违诺», .«已通知许可方按约处理», .«维护平台秩序及保护用户权益»] }]
    (needs := ["承诺或相关协议"])

-- 通知关联方 · 限于要求采取措施，未推出关联公司实际停服
def paragraph_4065 : Clause :=
  clause 4065 "4@4065" "baba971f9645c865" [
    express .provider .power .user [.«通知关联公司要求限制权益及依法公示», .«要求关联公司中止终止部分或全部服务»]
      { alternatives := [.«违反本协议», .«违反与许可方其他协议»] }]
    (needs := ["与许可方其他协议"])

-- 下载渠道 · 用户应遵守下载平台系统平台和终端厂商限制
def paragraph_4168 : Clause :=
  clause 4168 "5@4168" "38b8c11e4916beb4" [
    express .user .duty .provider [.«遵守下载平台系统平台和终端厂商限制»],
    express .provider .possibility .user [.«按要求终止使用许可»]
      { required := [.«相应第三方确认违反约定», .«第三方要求处理»] }]
    (needs := ["下载及终端平台约定"])

-- 销毁副本 · 使用许可已终止才触发
def paragraph_4268 : Clause :=
  clause 4268 "6" "5ef8d8e28607a606" [
    express .user .duty .provider [.«停止使用许可软件», .«销毁软件全部副本»] { required := [.«使用许可已终止»] }]

-- 终止存续 · 权利义务以终止前产生为界
def paragraph_4311 : Clause :=
  clause 4311 "7" "c6e2df0d61e57096" [
    express .parties .effect .provider [.«终止前权义不受影响»] { required := [.«协议终止»] },
    express .user .liability .provider [.«赔偿损失费用含合理律师费调查取证费»]
      { required := [.«用户原因致许可方受第三方索赔行政处罚等»] },
    express .provider .claim .user [.«要求公开声明消除影响»] { required := [.«个人行为损害许可方商誉»] }]

-- 准据法 · 双方对应的效果为适用中国法律
def paragraph_4472 : Clause :=
  clause 4472 "1@4472" "3d450441404d1707" [
    express .parties .effect .provider [.«适用中国法律»],
    express .parties .effect .provider [.«参照通用国际商业或行业惯例»] { excluded := [.«法律有相关规定»] }]

-- 签订地 · 可协商或直接提交签约地法院
def paragraph_4540 : Clause :=
  clause 4540 "2@4540" "8b88351cd99aeb06" [
    express .parties .effect .provider [.«杭州滨江服务器所在地签约»],
    express .user .permission .provider [.«友好协商», .«提交杭州滨江法院»] { required := [.«本协议相关争议»] }]

-- 条款独立 · 条款废止或条款无效或条款不可执行时，双方对应的效果为其余条款及其部分仍有效
def paragraph_4624 : Clause :=
  clause 4624 "3@4624" "fcffad7966e4c4df" [
    express .parties .effect .provider [.«其余条款及其部分仍有效»]
      { alternatives := [.«条款废止», .«条款无效», .«条款不可执行»] },
    express .parties .duty .provider [.«继续善意履行»] { alternatives := [.«条款废止», .«条款无效», .«条款不可执行»] }]

-- 提供者调整 · 业务调整时，平台可能变更软件服务主体
def paragraph_4696 : Clause :=
  clause 4696 "1@4696" "422f63285ec25e10" [
    express .provider .possibility .user [.«变更软件服务主体»] { required := [.«业务调整»] },
    express .provider .effect .user [.«新经营者履约并保留原权益»] { required := [.«经营者变更»] },
    express .user .permission .provider [.«按服务和具体行为识别争议相对方»] { required := [.«发生争议»] },
    express .provider .duty .user [.«页面公告等方式通知»] { required := [.«经营者变更»] }]

-- 标题 · 平台对应的效果为标题不影响解释
def paragraph_4842 : Clause :=
  clause 4842 "2@4842" "a4e6caaaccf22d24" [
    express .provider .effect .user [.«标题不影响解释»]]

def agreement : Agreement where
  version := "alibaba-ali1688-softwarelicense-cn-16b39d82017bb8b9"
  operator := "阿里巴巴（中国）网络技术有限公司"
  clauses := [
    paragraph_53, paragraph_110, paragraph_252, paragraph_301,
    paragraph_493, paragraph_547, paragraph_624, paragraph_706,
    paragraph_752, paragraph_857, paragraph_886, paragraph_981,
    paragraph_1078, paragraph_1166, paragraph_1226, paragraph_1337,
    paragraph_1416, paragraph_1463, paragraph_1473, paragraph_1534,
    paragraph_1586, paragraph_1654, paragraph_1753, paragraph_1852,
    paragraph_1933, paragraph_2103, paragraph_2175, paragraph_2311,
    paragraph_2437, paragraph_2552, paragraph_2611, paragraph_2782,
    paragraph_2903, paragraph_2945, paragraph_2975, paragraph_3028,
    paragraph_3069, paragraph_3174, paragraph_3224, paragraph_3328,
    paragraph_3409, paragraph_3557, paragraph_3726, paragraph_3817,
    paragraph_3921, paragraph_4065, paragraph_4168, paragraph_4268,
    paragraph_4311, paragraph_4472, paragraph_4540, paragraph_4624,
    paragraph_4696, paragraph_4842]

end Lean4Terms.Corporations.Alibaba.Ali1688.CN.SoftwareLicense.Updated20260104H16b39d82
