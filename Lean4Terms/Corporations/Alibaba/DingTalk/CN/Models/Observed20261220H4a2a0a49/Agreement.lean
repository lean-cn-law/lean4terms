import Lean4Terms.Domains.Terms.Agreement

namespace Lean4Terms.Corporations.Alibaba.DingTalk.CN.Models.Observed20261220H4a2a0a49

open Lean4Terms.Agreements

-- 欢迎 · 入口提示
def paragraph_43 : Clause :=
  clause 43 "@43" "c83778a77a75f22b" [] (reason := "入口提示")

-- 接受 · 用户应确认理解同意后使用尤其注意责任提示
def paragraph_61 : Clause :=
  clause 61 "@61" "4a6980eedf547234" [
    express .user .duty .provider [.«确认理解同意后使用尤其注意责任提示»],
    express .provider .duty .user [.«加粗提示责任条款»],
    express .user .effect .provider [.«视为接受且立即生效»] { required := [.«收到本协议», .«开始使用»] },
    express .user .duty .provider [.«立即停止使用»] { required := [.«不同意本协议或任何条款»] }]

-- 年龄 · 未满十八周岁时，未成年人被建议请监护人阅读并获同意后使用或提交信息
def paragraph_323 : Clause :=
  clause 323 "@323" "cd1a9f2509f54cd5" [
    express .minor .advice .provider [.«请监护人阅读并获同意后使用或提交信息»] { required := [.«未满十八周岁»] }]

-- 适用 · 双方对应的效果为限平台数据集管理训练及模型管理等
def paragraph_419 : Clause :=
  clause 419 "1" "57bd76d12cbcb2d2" [
    express .parties .effect .provider [.«限平台数据集管理训练及模型管理等»],
    express .parties .effect .provider [.«不适用第三方服务»] { required := [.«第三方提供服务»] },
    express .user .duty .external [.«遵守第三方协议隐私等»] { required := [.«第三方提供服务»] },
    express .provider .disclaimer .user [.«第三方不当服务或违规责任»]] (needs := ["第三方协议及隐私政策"])

-- 更新 · 法规政策变化或经营策略调整或产品升级等原因时，平台有权随时修订或重立
def paragraph_545 : Clause :=
  clause 545 "2" "732a5273c47b2011" [
    express .provider .power .user [.«随时修订或重立»]
      { alternatives := [.«法规政策变化», .«经营策略调整», .«产品升级等原因»] },
    express .provider .effect .user [.«更新后取代旧文»] { required := [.«已公布更新»] },
    express .user .permission .provider [.«随时查阅最新协议»],
    express .user .effect .provider [.«接受更新条款»] { required := [.«变更后继续使用»] },
    express .user .duty .provider [.«立即停止使用»] { required := [.«不同意变更»] }]

-- 索引 · 双方对应的效果为关键词不影响解释
def paragraph_685 : Clause :=
  clause 685 "3" "cf69813f720eb294" [
    express .parties .effect .provider [.«关键词不影响解释»],
    express .user .advice .provider [.«阅读具体表述»]]

-- 分割 · 部分条款全部或部分无效或部分条款缺乏执行力时，双方对应的效果为其他条款独立有效
def paragraph_763 : Clause :=
  clause 763 "4" "2785507ccceb5bf8" [
    express .parties .effect .provider [.«其他条款独立有效»]
      { alternatives := [.«部分条款全部或部分无效», .«部分条款缺乏执行力»] }]

-- 签约 · 双方对应的效果为签订地杭州余杭
def paragraph_823 : Clause :=
  clause 823 "5" "b42d6301684e207f" [
    express .parties .effect .provider [.«签订地杭州余杭»]]

-- 费用 · 使用收费服务时，用户应遵守收费协议
def paragraph_859 : Clause :=
  clause 859 "1@859" "39a7c53380dd7af2" [
    express .user .duty .provider [.«遵守收费协议»] { required := [.«使用收费服务»] },
    express .user .duty .provider [.«暂停使用并联系平台»] { required := [.«不同意收费规则或变更»] },
    express .provider .possibility .user [.«依研究进展调整免费使用»] { required := [.«免费服务»] },
    express .user .ban .provider [.«追究责任»]
      { alternatives := [.«免费规则调整», .«免费权益失效»] }]
    (needs := ["收费协议"])

-- 价格 · 平台有权决定收费标准
def paragraph_1007 : Clause :=
  clause 1007 "2@1007" "e7d7e9d1ea371f4e" [
    express .provider .power .user [.«决定收费标准»],
    express .parties .priority .provider [.«收费标准以相关页面公布为准»] (takesPriority := ["收费服务页"]),
    express .user .permission .provider [.«自选并付费使用»]] (needs := ["收费服务页"])

-- 账户 · 用户应保持账号密码等完整保密
def paragraph_1085 : Clause :=
  clause 1085 "1@1085" "810905312f8c9e7d" [
    express .user .duty .provider [.«保持账号密码等完整保密»],
    express .user .effect .provider [.«视为本人行为»] { required := [.«账户下行为»] },
    express .user .liability .provider [.«承担全部责任»] { required := [.«账户下行为»] }]

-- 客户内容 · 在支持的服务时，用户可提交代码模型数据集及输入等
def paragraph_1191 : Clause :=
  clause 1191 "2@1191" "e5527e4384f7c01d" [
    express .user .permission .provider [.«提交代码模型数据集及输入等»] { required := [.«在支持的服务»] },
    express .provider .ban .user [.«改变客户内容所有权»],
    express .user .duty .provider [.«保证内容合法取得充分授权享有相应权利», .«保证守法并合公序良俗»]
      { required := [.«提供客户内容»] },
    express .user .liability .provider [.«对客户内容承担全部责任»] { required := [.«提供客户内容»] }]

-- 竞争 · 排除钉钉另行书面同意时，用户不得用服务及成果开发与平台及平台内模型竞争的产品服务
def paragraph_1407 : Clause :=
  clause 1407 "3@1407" "7e61c45118e18e8c" [
    express .user .ban .provider [.«用服务及成果开发与平台及平台内模型竞争的产品服务»] { excluded := [.«钉钉另行书面同意»] }]

-- 数据集 · 上传数据集时，用户承担的责任为对上传数据集合法合规负责
def paragraph_1457 : Clause :=
  clause 1457 "4@1457" "513a1f493c228ceb" [
    express .user .liability .provider [.«对上传数据集合法合规负责»] { required := [.«上传数据集»] }]

-- 传播 · 使用数据集功能时，用户应在使用前确认不含禁传或违反公序良俗信息
def paragraph_1497 : Clause :=
  clause 1497 "4(1)" "e2fd90ab406b79a5" [
    express .user .duty .provider [.«在使用前确认不含禁传或违反公序良俗信息»]
      { required := [.«使用数据集功能»] }] (sources := [1457])

-- 权利 · 使用数据集功能时，用户应使用前确认不侵第三方权利
def paragraph_1533 : Clause :=
  clause 1533 "4(2)" "b961467ffbb5addf" [
    express .user .duty .provider [.«使用前确认不侵第三方权利»]
      { required := [.«使用数据集功能»] }] (sources := [1457])

-- 个人 · 使用数据集功能且创建内容含个人信息时，用户应使用前确认已获个人授权或已匿名化
def paragraph_1574 : Clause :=
  clause 1574 "4(3)" "914884e661f7cf46" [
    express .user .duty .provider [.«使用前确认已获个人授权或已匿名化»]
      { required := [.«使用数据集功能», .«创建内容含个人信息»] }] (sources := [1457])

-- 开源 · 使用数据集功能且使用开源数据集或衍生品时，用户应使用前确认遵循相关开源协议
def paragraph_1610 : Clause :=
  clause 1610 "4(4)" "2afae55873fbb1e7" [
    express .user .duty .provider [.«使用前确认遵循相关开源协议»]
      { required := [.«使用数据集功能», .«使用开源数据集或衍生品»] }] (sources := [1457])
    (needs := ["开源协议"])

-- 权利人 · 下列七项均涵盖直接间接针对或利用服务，后两个重复编号据位置区分
def paragraph_1642 : Clause :=
  clause 1642 "5@1642" "981f204decf2669f" [] (reason := "下列七项均涵盖直接间接针对或利用服务，后两个重复编号据位置区分")

-- 系统 · 针对或利用服务，排除相关权利人允许时，用户不得直接或间接侵入系统
def paragraph_1709 : Clause :=
  clause 1709 "5(1)" "199c448cde1ccd0f" [
    express .user .ban .provider [.«直接或间接侵入系统»]
      { required := [.«针对或利用服务»],
        excluded := [.«相关权利人允许»] }] (sources := [1642])

-- 数据 · 针对或利用服务，排除相关权利人允许时，用户不得直接或间接技术获取系统存储处理传输数据
def paragraph_1723 : Clause :=
  clause 1723 "5(2)" "6de6a2cb716f92da" [
    express .user .ban .provider [.«直接或间接技术获取系统存储处理传输数据»]
      { required := [.«针对或利用服务»],
        excluded := [.«相关权利人允许»] }] (sources := [1642])

-- 控制 · 针对或利用服务，排除相关权利人允许时，用户不得直接或间接控制系统
def paragraph_1757 : Clause :=
  clause 1757 "5(3)" "19c49972b7515ca9" [
    express .user .ban .provider [.«直接或间接控制系统»]
      { required := [.«针对或利用服务»],
        excluded := [.«相关权利人允许»] }] (sources := [1642])

-- 功能 · 针对或利用服务，排除相关权利人允许时，用户不得直接或间接删改增加干扰系统功能
def paragraph_1774 : Clause :=
  clause 1774 "5(4)" "b371d7a48d118fdf" [
    express .user .ban .provider [.«直接或间接删改增加干扰系统功能»]
      { required := [.«针对或利用服务»],
        excluded := [.«相关权利人允许»] }] (sources := [1642])

-- 应用 · 针对或利用服务，排除相关权利人允许时，用户不得直接或间接删改增加系统数据和应用
def paragraph_1802 : Clause :=
  clause 1802 "5(3)@1802" "4eac780bb247b26d" [
    express .user .ban .provider [.«直接或间接删改增加系统数据和应用»]
      { required := [.«针对或利用服务»],
        excluded := [.«相关权利人允许»] }] (sources := [1642])

-- 破坏 · 针对或利用服务，排除相关权利人允许时，用户不得直接或间接故意制作传播破坏性程序
def paragraph_1843 : Clause :=
  clause 1843 "5(4)@1843" "dfe8e93b43f63e09" [
    express .user .ban .provider [.«直接或间接故意制作传播破坏性程序»]
      { required := [.«针对或利用服务»],
        excluded := [.«相关权利人允许»] }] (sources := [1642])

-- 安全 · 针对或利用服务，排除相关权利人允许时，用户不得直接或间接危害网络安全或负面影响网络运转
def paragraph_1867 : Clause :=
  clause 1867 "5(5)" "68e9930133461eae" [
    express .user .ban .provider [.«直接或间接危害网络安全或负面影响网络运转»]
      { required := [.«针对或利用服务»],
        excluded := [.«相关权利人允许»] }] (sources := [1642])

-- 平台 · 下列三项由平台许可，涵盖直接间接行为
def paragraph_1904 : Clause :=
  clause 1904 "6" "6483f22087f03450" [] (reason := "下列三项由平台许可，涵盖直接间接行为")

-- 保护 · 排除钉钉允许时，用户不得直接或间接绕过安全内容保护或数据度量等
def paragraph_1950 : Clause :=
  clause 1950 "6(1)" "fed577be43742fe8" [
    express .user .ban .provider [.«直接或间接绕过安全内容保护或数据度量等»]
      { excluded := [.«钉钉允许»] }] (sources := [1904])

-- 源码 · 排除钉钉允许时，用户不得直接或间接反编译逆向等尝试获取源码后端信息
def paragraph_1987 : Clause :=
  clause 1987 "6(2)" "4cb3fea24108077e" [
    express .user .ban .provider [.«直接或间接反编译逆向等尝试获取源码后端信息»]
      { excluded := [.«钉钉允许»] }] (sources := [1904])

-- 干扰 · 排除钉钉允许时，用户不得直接或间接干扰或尝试干扰服务
def paragraph_2027 : Clause :=
  clause 2027 "6(3)" "b5aa82e448b3b6b4" [
    express .user .ban .provider [.«直接或间接干扰或尝试干扰服务»] { excluded := [.«钉钉允许»] }] (sources := [1904])

-- 深合 · 涉及深度合成的模型与功能适用以下规范
def paragraph_2051 : Clause :=
  clause 2051 "7" "da8f4f9f0a0ac8f5" [] (reason := "涉及深度合成的模型与功能适用以下规范")

-- 范围 · 双方对应的效果为制作信息含上传复制生成存储发布传播的全部内容
def paragraph_2104 : Clause :=
  clause 2104 "7(1)" "80cbe8b01f7b29a0" [
    express .parties .effect .provider [.«制作信息含上传复制生成存储发布传播的全部内容»]] (sources := [2051])

-- 输入 · 用户应全部行为守法合乎公序良俗
def paragraph_2185 : Clause :=
  clause 2185 "7(2)" "99963498eb421d92" [
    express .user .duty .provider [.«全部行为守法合乎公序良俗»],
    express .user .ban .provider [.«输入违规不良内容或诱导违规侵权干扰等输出»],
    express .provider .power .user [.«依法技术或人工审核客户端输入及合成», .«屏蔽处理违规内容»]] (sources := [2051])
    (needs := ["钉钉违规信息处置规范"])

-- 授权 · 用户应确保自有或获授权且依指令处理生成不侵权
def paragraph_2397 : Clause :=
  clause 2397 "7(3)" "7414de10b2cf49c3" [
    express .user .duty .provider [.«确保自有或获授权且依指令处理生成不侵权»],
    express .user .duty .provider [.«积极举证应诉等解除困境»] { required := [.«内容侵权致平台或合作方收到投诉举报索赔或诉讼»] },
    express .user .liability .group [.«全部赔偿直接间接损失»]
      { required := [.«相关侵权致平台或合作方名誉或财产损失»] }] (sources := [2051])

-- 标识 · 用户不得利用服务编造传播虚假信息
def paragraph_2673 : Clause :=
  clause 2673 "7(4)" "7560fc54dbd66c2a" [
    express .user .ban .provider [.«利用服务编造传播虚假信息»],
    express .user .duty .provider [.«依法显著标识»] { required := [.«发布或传播本服务生成非真实信息»] },
    express .provider .duty .authority [.«依法留记录并报告网信及主管部门»]
      { required := [.«非法利用平台编造传播虚假信息»] }] (sources := [2051])

-- 资质 · 用户不得用于医疗法律等要求主体资格的服务
def paragraph_2781 : Clause :=
  clause 2781 "7(5)" "fd26567ff8490d80" [
    express .user .ban .provider [.«用于医疗法律等要求主体资格的服务»]] (sources := [2051])

-- 试用 · 双方对应的效果为试用输出仅参考不替代专业回答非新闻不代表立场
def paragraph_2827 : Clause :=
  clause 2827 "7(6)" "deeef5712773f2f3" [
    express .parties .effect .provider [.«试用输出仅参考不替代专业回答非新闻不代表立场»]] (sources := [2051])

-- 展示 · 用户承担的责任为对上传内容负责
def paragraph_2947 : Clause :=
  clause 2947 "8" "08319954187ebb41" [
    express .user .liability .provider [.«对上传内容负责»],
    express .provider .disclaimer .user [.«创建上传内容公开展示或使用责任»] { required := [.«法律允许范围»] },
    express .provider .power .user [.«删除内容»]
      { alternatives := [.«平台认为违反法律协议政策», .«主管机关认为违反法律协议政策»] }]

-- 开发 · 自行开发应用或对外提供服务时，用户应作为技术支持或服务提供者严格守法
def paragraph_3075 : Clause :=
  clause 3075 "9" "4e2e7ec52461e520" [
    express .user .duty .provider [.«作为技术支持或服务提供者严格守法»] { alternatives := [.«自行开发应用», .«对外提供服务»] },
    express .provider .disclaimer .user [.«相关模型引发法律责任风险»]
      { alternatives := [.«自行开发应用», .«对外提供服务»] },
    express .user .duty .provider [.«自行履行算法备案安全评估等所需合规程序»] { required := [.«调模型接口开发产品应用»] },
    express .user .liability .provider [.«自负违规后果»] { required := [.«违反前述规定»] },
    express .user .duty .provider [.«赔偿所致损失»] { required := [.«用户行为致钉钉损失»] }]

-- 监管 · 平台有权监督独立判断使用
def paragraph_3405 : Clause :=
  clause 3405 "10" "3ddd37947209426b" [
    express .provider .power .user [.«监督独立判断使用»],
    express .provider .power .user [.«通知改正或直接采取屏蔽移除停服等认为必要的措施»] { required := [.«审核通知举报等发现违约»] },
    express .user .liability .provider [.«独担责任并使钉钉免损»] { required := [.«违法或违约致第三方索赔要求或损失»] },
    express .user .duty .provider [.«全额赔偿»] { required := [.«前述行为使平台受损»] }]

-- 保护 · 平台应采取适当合理措施保护客户内容
def paragraph_3660 : Clause :=
  clause 3660 "1@3660" "b7e1f4cf4fa1be1d" [
    express .provider .duty .user [.«采取适当合理措施保护客户内容»],
    express .provider .ban .user [.«向第三方披露客户内容»] { excluded := [.«遵守法规所需», .«执行政府有约束力命令所需»] }]

-- 委托 · 主动提供训练数据时，用户可委托为优化推理结果自动转化加工
def paragraph_3756 : Clause :=
  clause 3756 "2@3756" "d5dc25fb81c9a521" [
    express .user .permission .provider [.«委托为优化推理结果自动转化加工»] { required := [.«主动提供训练数据»] },
    express .provider .duty .user [.«存至用户指定服务器»] { required := [.«训练数据经前述处理»] },
    express .provider .ban .user [.«留存相关训练数据», .«将相关训练数据用于其他目的»] { required := [.«训练数据经前述处理»] }]

-- 工单 · 已单独授权且数据或模型在授权范围，排查故障或提升服务体验时，平台可查看下载编辑授权模型或数据
def paragraph_3857 : Clause :=
  clause 3857 "3@3857" "89e530a36b3e10ef" [
    express .provider .permission .user [.«查看下载编辑授权模型或数据»]
      { required := [.«已单独授权», .«数据或模型在授权范围»],
        alternatives := [.«排查故障», .«提升服务体验»] },
    express .provider .ban .user [.«为其他目的使用模型或数据»]]

-- 许可 · 遵守本协议使用限制时，用户可获可撤销非排他不可转让无分许可的使用许可
def paragraph_3940 : Clause :=
  clause 3940 "1@3940" "83e3e14bd2adc521" [
    express .user .permission .provider [.«获可撤销非排他不可转让无分许可的使用许可»] { required := [.«遵守本协议使用限制»] },
    express .provider .power .user [.«撤销许可»]]

-- 软件 · 排除钉钉书面许可时，用户不得转售转租镜像或以其他方式提供第三方
def paragraph_3995 : Clause :=
  clause 3995 "2@3995" "cf2eeb9e85157315" [
    express .user .ban .provider [.«转售转租镜像或以其他方式提供第三方»] { excluded := [.«钉钉书面许可»] },
    express .user .ban .provider [.«经非开发授权第三方工具登录使用», .«制作发布传播该类工具»]]

-- 标识 · 排除钉钉书面同意时，用户不得使用钉钉及关联公司商号标识等、误导他人认为另有关联
def paragraph_4131 : Clause :=
  clause 4131 "3@4131" "64cf13d5ed1a200c" [
    express .user .ban .provider [.«使用钉钉及关联公司商号标识等», .«误导他人认为另有关联»] { excluded := [.«钉钉书面同意»] }]

-- 输出 · 自己输入生成且法律允许范围时，用户对应的效果为享有生成内容所有权和相关权益
def paragraph_4243 : Clause :=
  clause 4243 "4@4243" "2446d4e33dd7cf60" [
    express .user .effect .provider [.«享有生成内容所有权和相关权益»] { required := [.«自己输入生成», .«法律允许范围»] },
    express .user .liability .provider [.«对生成内容使用负责»],
    express .user .possibility .provider [.«输出与他人相同或实质相似»],
    express .user .effect .provider [.«不拥有他人生成内容»] { required := [.«他人请求为他人生成»] }]

-- 案例 · 平台可宣传推广合作案例
def paragraph_4403 : Clause :=
  clause 4403 "5@4403" "a6a9908fb8d0e70e" [
    express .provider .permission .user [.«宣传推广合作案例»],
    express .provider .permission .user [.«使用企业名称商号商标及品牌形象等不受协议期限限制»] { required := [.«展示典型案例»] }]

-- 风险 · 违反上述约定时，用户承担的责任为全担风险责任
def paragraph_4500 : Clause :=
  clause 4500 "6@4500" "bc58632aae97992e" [
    express .user .liability .provider [.«全担风险责任»] { required := [.«违反上述约定»] },
    express .provider .disclaimer .user [.«对上述行为直接间接导致损害的赔偿及对其他人法律责任»],
    express .provider .claim .user [.«要求承担法律责任»] { required := [.«用户侵权»] }]

-- 版权 · 用户应自行维护生成版权独立判断使用、自行处理生成内容相关知识产权问题
def paragraph_4615 : Clause :=
  clause 4615 "1@4615" "0f1234145aa1d853" [
    express .user .duty .provider [.«自行维护生成版权独立判断使用», .«自行处理生成内容相关知识产权问题»],
    express .provider .disclaimer .user [.«生成内容知识产权所致损失»],
    express .provider .power .user [.«追偿»] { required := [.«因此致钉钉损失»] },
    express .user .ban .provider [.«删除掩藏修改替换专有声明或其他链接»]]

-- 侵权 · 认为知识产权被侵害时，用户应向指定邮箱发送侵权通知和证据
def paragraph_4775 : Clause :=
  clause 4775 "2@4775" "dca008503cb223a4" [
    express .user .duty .provider [.«向指定邮箱发送侵权通知和证据»] { required := [.«认为知识产权被侵害»] },
    express .provider .duty .user [.«删除或禁用相关内容»] { required := [.«确定侵权陈述属实»] },
    express .provider .possibility .user [.«终止重复侵权者账户»] { required := [.«重复侵权»] }]

-- 三方 · 第三方对应的效果为第三方独立运营并全责
def paragraph_4892 : Clause :=
  clause 4892 "1@4892" "7121d612fb8e19bb" [
    express .external .effect .user [.«第三方独立运营并全责»],
    express .provider .effect .user [.«不参与第三方服务运营活动»],
    express .user .duty .provider [.«与第三方协商或其他合法解决»] { required := [.«发生第三方服务纠纷»] },
    express .userOrThird .liability .provider [.«独担相关责任损失»] { required := [.«发生第三方服务纠纷»] }]

-- 技术 · 使用第三方技术或软件时，平台应按法规或约定展示许可文件
def paragraph_5048 : Clause :=
  clause 5048 "2@5048" "5d28bcb5f69e3d37" [
    express .provider .duty .user [.«按法规或约定展示许可文件»] { required := [.«使用第三方技术或软件»] },
    express .parties .effect .provider [.«已展示许可文件属协议组成等效力»],
    express .user .duty .provider [.«遵守展示的文件要求»],
    express .group .possibility .provider [.«诉讼罚款制裁并要求平台协助»] { required := [.«未遵守展示的要求»] },
    express .user .liability .provider [.«自行承担法律责任»]
      { required := [.«未遵守展示的要求»] }]
    (needs := ["第三方协议及展示文件"])

-- 纠纷 · 使用第三方产品或服务时，用户应遵守第三方单独协议
def paragraph_5309 : Clause :=
  clause 5309 "3@5309" "bb6d1e180e7d6bda" [
    express .user .duty .external [.«遵守第三方单独协议»] { required := [.«使用第三方产品或服务»] },
    express .provider .disclaimer .user [.«第三方产品服务或软件技术纠纷责任»],
    express .external .duty .user [.«解决所涉纠纷»] { required := [.«第三方软件技术引发纠纷»] },
    express .provider .effect .user [.«不提供第三方软件技术客服»],
    express .user .advice .provider [.«向第三方索取支持»] { required := [.«需技术支持»] }] (needs := ["第三方单独协议"])

-- 微调 · 加入新数据训练微调开发时，用户承担的责任为自担责任
def paragraph_5511 : Clause :=
  clause 5511 "4@5511" "e3f97a9e192655f4" [
    express .user .liability .provider [.«自担责任»] { required := [.«加入新数据训练微调开发»] }]

-- 出口 · 用户应遵守中国美国及国际出口规定
def paragraph_5575 : Clause :=
  clause 5575 "@5575" "03671b5f6e942ff9" [
    express .user .duty .provider [.«遵守中国美国及国际出口规定»],
    express .user .ban .provider [.«转售出口转移平台或基于其开发产品到受控国家及人士»],
    express .user .ban .provider [.«直接间接出口平台及相关技术»] { excluded := [.«政府必要批准»] },
    express .user .ban .provider [.«直接间接出口平台及相关技术»] { excluded := [.«团队事先同意»] }]

-- 监护 · 未满十八周岁时，未成年人应获监护人同意监督并认真阅读同意协议后使用
def paragraph_5749 : Clause :=
  clause 5749 "1@5749" "2a2c2167c041b779" [
    express .minor .duty .provider [.«获监护人同意监督并认真阅读同意协议后使用»] { required := [.«未满十八周岁»] }]

-- 填写 · 填个人信息时，未成年人被建议增强保护并谨慎填写
def paragraph_5804 : Clause :=
  clause 5804 "2@5804" "f8ebffda5db30234" [
    express .minor .advice .provider [.«增强保护并谨慎填写»] { required := [.«填个人信息»] },
    express .minor .duty .provider [.«在监护人指导下填写»] { required := [.«填个人信息»] }]

-- 责任 · 未成年人违法违约时，未成年人承担的责任为依法承担全部责任
def paragraph_5847 : Clause :=
  clause 5847 "3@5847" "a10fb3b3023e55a1" [
    express .minor .liability .provider [.«依法承担全部责任»] { required := [.«未成年人违法违约»] },
    express .guardian .liability .provider [.«依法承担全部责任»] { required := [.«未成年人违法违约»] }]

-- 素材 · 用户被建议谨慎上传发布未成年人素材
def paragraph_5915 : Clause :=
  clause 5915 "4@5915" "58567aaf6f4e854e" [
    express .user .advice .provider [.«谨慎上传发布未成年人素材»],
    express .user .effect .provider [.«视为已获权利人同意并允许平台依约处理»] { required := [.«上传和发布未成年人素材»] }]

-- 防护 · 监护人应依法监督指导安全合理使用并防有害信息及沉迷
def paragraph_6014 : Clause :=
  clause 6014 "(1)" "45a77ec7a64e0691" [
    express .guardian .duty .minor [.«依法监督指导安全合理使用并防有害信息及沉迷»]]

-- 注册 · 被监护人使用平台时，监护人应指导监督注册使用
def paragraph_6084 : Clause :=
  clause 6084 "(2)" "e39ae1c308cfea50" [
    express .guardian .duty .minor [.«指导监督注册使用»] { required := [.«被监护人使用平台»] },
    express .provider .power .user [.«认为已取得监护人同意»] { required := [.«被监护人申请注册钉钉账号»] }]

-- 举报 · 发现危害未成年人健康信息或网络欺凌时，用户被建议通过第十一章举报
def paragraph_6159 : Clause :=
  clause 6159 "5@6159" "e5c4875a68fe9e32" [
    express .user .advice .provider [.«通过第十一章举报»] { required := [.«发现危害未成年人健康信息或网络欺凌»] },
    express .provider .duty .user [.«尽快处理反馈»] { required := [.«收到未成年风险举报»] }] (needs := ["第十一章"])

-- 中止 · 因下列事由被中止或终止时，用户承担的责任为完全自担损失
def paragraph_6272 : Clause :=
  clause 6272 "1@6272" "d8dd3f75d8b9b183" [
    express .user .liability .provider [.«完全自担损失»] { required := [.«因下列事由被中止或终止»] }]

-- 法规 · 违反法规政策或有效规范时，平台有权视情中止或终止平台
def paragraph_6325 : Clause :=
  clause 6325 "1(1)" "efffe8404106f734" [
    express .provider .power .user [.«视情中止或终止平台»]
      { required := [.«违反法规政策或有效规范»] }] (sources := [6272])

-- 约定 · 违反本协议时，平台有权视情中止或终止平台
def paragraph_6352 : Clause :=
  clause 6352 "1(2)" "d087bb255c3c2695" [
    express .provider .power .user [.«视情中止或终止平台»] { required := [.«违反本协议»] }] (sources := [6272])

-- 体验 · 影响其他用户体验时，平台有权视情中止或终止平台
def paragraph_6364 : Clause :=
  clause 6364 "1(3)" "40f8dc8ebaf025f6" [
    express .provider .power .user [.«视情中止或终止平台»] { required := [.«影响其他用户体验»] }] (sources := [6272])

-- 隐患 · 存在安全隐患时，平台有权视情中止或终止平台
def paragraph_6377 : Clause :=
  clause 6377 "1(4)" "59b7aaab29bf6dd7" [
    express .provider .power .user [.«视情中止或终止平台»] { required := [.«存在安全隐患»] }] (sources := [6272])

-- 运营 · 违背运营原则或不合其他管理要求时，平台有权视情中止或终止平台
def paragraph_6388 : Clause :=
  clause 6388 "1(5)" "0d4c449a4b0342f2" [
    express .provider .power .user [.«视情中止或终止平台»]
      { alternatives := [.«违背运营原则», .«不合其他管理要求»] }] (sources := [6272])

-- 保证 · 科技限制和生成技术特点下的不保证事项
def paragraph_6415 : Clause :=
  clause 6415 "2@6415" "98676af25081bca5" [] (reason := "科技限制和生成技术特点下的不保证事项")

-- 适用 · 平台无须保证数据模型符合需求目的
def paragraph_6459 : Clause :=
  clause 6459 "2(1)" "27571ecae412b4ad" [
    express .provider .noDuty .user [.«保证数据模型符合需求目的»]] (sources := [6415])

-- 期望 · 平台无须保证取得的产品服务等符合期望
def paragraph_6486 : Clause :=
  clause 6486 "2(2)" "43a7ad3e48c48a9b" [
    express .provider .noDuty .user [.«保证取得的产品服务等符合期望»]] (sources := [6415])

-- 依赖 · 平台无须保证稳定正常运行时间与可靠性
def paragraph_6518 : Clause :=
  clause 6518 "2(3)" "da60551f7a3d39c3" [
    express .provider .noDuty .user [.«保证稳定正常运行时间与可靠性»],
    express .user .advice .provider [.«不依赖服务及信息»],
    express .provider .disclaimer .user [.«依赖导致用户及下游损害»]] (sources := [6415])

-- 内容 · 平台无须保证生成内容合规准确完整
def paragraph_6600 : Clause :=
  clause 6600 "2(4)" "f950bb3bc42ebdfd" [
    express .provider .noDuty .user [.«保证生成内容合规准确完整»],
    express .provider .effect .user [.«生成不代表平台立场»],
    express .provider .possibility .user [.«信息有误或有负面影响»],
    express .user .advice .provider [.«按第十一章反映»] { required := [.«遇到错误负面信息»] },
    express .provider .duty .user [.«尽快处理»]
      { required := [.«收到错误负面信息反馈»] }] (sources := [6415])
    (needs := ["第十一章"])

-- 变动 · 网络技术变动风险见分项
def paragraph_6737 : Clause :=
  clause 6737 "3@6737" "1c6bccc9b3b2f4c1" [] (reason := "网络技术变动风险见分项")

-- 取消 · 平台有权任何理由随时变更中断终止部分全部网络功能
def paragraph_6769 : Clause :=
  clause 6769 "3(1)" "0332361aa83e5e84" [
    express .provider .power .user [.«任何理由随时变更中断终止部分全部网络功能»],
    express .provider .noDuty .user [.«通知变更中断或终止»] { required := [.«涉及免费功能»] },
    express .user .effect .provider [.«服务使用权立即终止»] { required := [.«功能取消»] },
    express .user .possibility .provider [.«存储信息无法恢复»] { required := [.«功能取消»] },
    express .provider .disclaimer .user [.«对用户及第三方责任»]
      { required := [.«功能取消»] }] (sources := [6737])

-- 维护 · 平台声明免于承担维护配置升级短时中断责任
def paragraph_6890 : Clause :=
  clause 6890 "3(2)" "abe52aa23c259ff0" [
    express .provider .disclaimer .user [.«维护配置升级短时中断责任»],
    express .provider .effort .user [.«事先通告»] { required := [.«配置维护升级需短时间中断»] }] (sources := [6737])

-- 损失 · 以下免责覆盖利润商誉资料等有形与无形损失
def paragraph_6956 : Clause :=
  clause 6956 "4@6956" "d01ddc98cfa039dc" [] (reason := "以下免责覆盖利润商誉资料等有形与无形损失")

-- 服务 · 使用服务致损或无法使用服务致损时，平台声明免于承担直接间接赔偿或补偿
def paragraph_7013 : Clause :=
  clause 7013 "4(1)@7013" "469cf5860fd0a99b" [
    express .provider .disclaimer .user [.«直接间接赔偿或补偿»]
      { alternatives := [.«使用服务致损», .«无法使用服务致损»] }] (sources := [6956])

-- 产品 · 使用经服务取得产品资料或服务致损时，平台声明免于承担直接间接赔偿或补偿
def paragraph_7028 : Clause :=
  clause 7028 "4(2)@7028" "e1d5e46f21a395ae" [
    express .provider .disclaimer .user [.«直接间接赔偿或补偿»]
      { required := [.«使用经服务取得产品资料或服务致损»] }] (sources := [6956])

-- 盗用 · 第三方未授权使用或修改致损时，平台声明免于承担直接间接赔偿或补偿
def paragraph_7053 : Clause :=
  clause 7053 "4(3)@7053" "40b67e04d043995e" [
    express .provider .disclaimer .user [.«直接间接赔偿或补偿»]
      { required := [.«第三方未授权使用或修改致损»] }] (sources := [6956])

-- 试用 · 试用模型服务时，用户可测试模型训练效果
def paragraph_7078 : Clause :=
  clause 7078 "5@7078" "22283ae74a6e9285" [
    express .user .permission .provider [.«测试模型训练效果»] { required := [.«试用模型服务»] },
    express .user .ban .provider [.«测试训练效果以外使用输出»] { required := [.«试用模型服务»] },
    express .provider .noDuty .user [.«保证试用生成内容准确完整功能符合»],
    express .provider .effect .user [.«生成不代表平台立场», .«依法人工或技术审核输入及生成»],
    express .provider .possibility .user [.«审核后仍有瑕疵或引发不快»],
    express .user .permission .provider [.«按载明方式举报»] { required := [.«试用发现瑕疵»] }]

-- 风险 · 下列为平台控制外由用户依法自担的风险
def paragraph_7287 : Clause :=
  clause 7287 "6@7287" "43d02fb80183af2c" [] (reason := "下列为平台控制外由用户依法自担的风险")

-- 意外 · 不可抗力或意外导致丢失泄漏等时，用户承担的责任为自行承担风险
def paragraph_7329 : Clause :=
  clause 7329 "6(1)@7329" "4974b81a742847ae" [
    express .user .liability .provider [.«自行承担风险»]
      { required := [.«不可抗力或意外导致丢失泄漏等»] }] (sources := [7287])

-- 终端 · 型号不符或信号带宽等致损时，用户承担的责任为自行承担风险
def paragraph_7361 : Clause :=
  clause 7361 "6(2)@7361" "d402ab69df9c925a" [
    express .user .liability .provider [.«自行承担风险»]
      { required := [.«型号不符或信号带宽等致损»] }] (sources := [7287])

-- 传播 · 信息被盗用或信息传播后引发风险时，用户承担的责任为自行承担风险
def paragraph_7410 : Clause :=
  clause 7410 "6(3)@7410" "990d5a11aa962f4c" [
    express .user .liability .provider [.«自行承担风险»]
      { alternatives := [.«信息被盗用», .«信息传播后引发风险»] }] (sources := [7287])

-- 其他 · 平台无法控制的其他风险时，用户承担的责任为自行承担风险
def paragraph_7438 : Clause :=
  clause 7438 "6(4)" "041651f834925a44" [
    express .user .liability .provider [.«自行承担风险»]
      { required := [.«平台无法控制的其他风险»] }] (sources := [7287])

-- 赔偿 · 用户违法或违约，平台受损或平台受索赔或平台受处罚时，用户应全赔平台其他用户或第三人实际损失含合理律师费
def paragraph_7462 : Clause :=
  clause 7462 "7@7462" "26043d6e296d46d5" [
    express .user .duty .group [.«全赔平台其他用户或第三人实际损失含合理律师费»]
      { required := [.«用户违法或违约»],
        alternatives := [.«平台受损», .«平台受索赔», .«平台受处罚»] }]

-- 弃权 · 平台对应的效果为未行使权利救济不构成放弃、就过失违约弃权不及其他或以后同类行为
def paragraph_7562 : Clause :=
  clause 7562 "8@7562" "d754d29d175ada9d" [
    express .provider .effect .user [.«未行使权利救济不构成放弃», .«就过失违约弃权不及其他或以后同类行为»]]

-- 反映 · 收到下列反映时，平台应及时受理处理并反馈结果
def paragraph_7710 : Clause :=
  clause 7710 "1@7710" "6c57f14010ef41b7" [
    express .provider .duty .anyone [.«及时受理处理并反馈结果»] { required := [.«收到下列反映»] }]

-- 内容 · 内容涉嫌违法违反政策或违约时，任何人可向平台反映
def paragraph_7755 : Clause :=
  clause 7755 "1(1)@7755" "6b3aed968650209e" [
    express .anyone .permission .provider [.«向平台反映»]
      { required := [.«内容涉嫌违法违反政策或违约»] }] (sources := [7710])

-- 用户 · 用户涉嫌违法违反政策或违约时，任何人可向平台反映
def paragraph_7786 : Clause :=
  clause 7786 "1(2)@7786" "3f23bc06e6e08b5c" [
    express .anyone .permission .provider [.«向平台反映»]
      { required := [.«用户涉嫌违法违反政策或违约»] }] (sources := [7710])

-- 其他 · 认为有必要反映其他问题时，任何人可向平台反映
def paragraph_7896 : Clause :=
  clause 7896 "1(3)@7896" "71a5bdf1ec41e1d8" [
    express .anyone .permission .provider [.«向平台反映»]
      { required := [.«认为有必要反映其他问题»] }] (sources := [7710])

-- 邮箱 · 指定联系邮箱见本行，与知识产权通知渠道相同
def paragraph_7926 : Clause :=
  clause 7926 "2(1)@7926" "d1ce088dce0086a5" [] (reason := "指定联系邮箱见本行，与知识产权通知渠道相同")

-- 地址 · 杭州余杭办公地址
def paragraph_7961 : Clause :=
  clause 7961 "2(2)@7961" "26d09d034d74fc89" [] (reason := "杭州余杭办公地址")

-- 无关 · 与协议或平台业务无关时，平台可能不回复
def paragraph_8006 : Clause :=
  clause 8006 "@8006" "92386e14bbf29c28" [
    express .provider .possibility .user [.«不回复»] { required := [.«与协议或平台业务无关»] }]

-- 处置 · 收到他人举报或投诉且确认违反本协议时，平台有权随时无通知删除、按情节警告限功停服封禁关户并公告
def paragraph_8035 : Clause :=
  clause 8035 "3@8035" "fee2effbd8e11b42" [
    express .provider .power .user [.«随时无通知删除», .«按情节警告限功停服封禁关户并公告»]
      { required := [.«收到他人举报或投诉», .«确认违反本协议»] }]

-- 上报 · 用户行为违反国家法律法规时，平台应依法保存并报告
def paragraph_8131 : Clause :=
  clause 8131 "4@8131" "33e16c752103bfa1" [
    express .provider .duty .authority [.«依法保存并报告»] { required := [.«用户行为违反国家法律法规»] },
    express .user .liability .provider [.«独担一切法律责任»] { required := [.«用户行为违反国家法律法规»] },
    express .user .possibility .provider [.«承担刑事责任»] { required := [.«违法情节严重»] }]

-- 适用 · 双方对应的效果为适用中国法由中国法院管辖
def paragraph_8218 : Clause :=
  clause 8218 "1@8218" "e1223610207d336c" [
    express .parties .effect .provider [.«适用中国法由中国法院管辖»]]

-- 起诉 · 协议内容或履行争议时，双方尽力友好协商
def paragraph_8257 : Clause :=
  clause 8257 "2@8257" "32ce54381aa0b74f" [
    express .parties .effort .provider [.«友好协商»] { required := [.«协议内容或履行争议»] },
    express .parties .permission .provider [.«向杭州余杭法院起诉»]
      { required := [.«协商不成»] }] (sources := [823])

def agreement : Agreement where
  version := "alibaba-dingtalk-models-cn-4a2a0a494b9f37fc"
  operator := "钉钉科技有限公司及钉钉（中国）信息技术有限公司"
  clauses := [
    paragraph_43, paragraph_61, paragraph_323, paragraph_419,
    paragraph_545, paragraph_685, paragraph_763, paragraph_823,
    paragraph_859, paragraph_1007, paragraph_1085, paragraph_1191,
    paragraph_1407, paragraph_1457, paragraph_1497, paragraph_1533,
    paragraph_1574, paragraph_1610, paragraph_1642, paragraph_1709,
    paragraph_1723, paragraph_1757, paragraph_1774, paragraph_1802,
    paragraph_1843, paragraph_1867, paragraph_1904, paragraph_1950,
    paragraph_1987, paragraph_2027, paragraph_2051, paragraph_2104,
    paragraph_2185, paragraph_2397, paragraph_2673, paragraph_2781,
    paragraph_2827, paragraph_2947, paragraph_3075, paragraph_3405,
    paragraph_3660, paragraph_3756, paragraph_3857, paragraph_3940,
    paragraph_3995, paragraph_4131, paragraph_4243, paragraph_4403,
    paragraph_4500, paragraph_4615, paragraph_4775, paragraph_4892,
    paragraph_5048, paragraph_5309, paragraph_5511, paragraph_5575,
    paragraph_5749, paragraph_5804, paragraph_5847, paragraph_5915,
    paragraph_6014, paragraph_6084, paragraph_6159, paragraph_6272,
    paragraph_6325, paragraph_6352, paragraph_6364, paragraph_6377,
    paragraph_6388, paragraph_6415, paragraph_6459, paragraph_6486,
    paragraph_6518, paragraph_6600, paragraph_6737, paragraph_6769,
    paragraph_6890, paragraph_6956, paragraph_7013, paragraph_7028,
    paragraph_7053, paragraph_7078, paragraph_7287, paragraph_7329,
    paragraph_7361, paragraph_7410, paragraph_7438, paragraph_7462,
    paragraph_7562, paragraph_7710, paragraph_7755, paragraph_7786,
    paragraph_7896, paragraph_7926, paragraph_7961, paragraph_8006,
    paragraph_8035, paragraph_8131, paragraph_8218, paragraph_8257]

end Lean4Terms.Corporations.Alibaba.DingTalk.CN.Models.Observed20261220H4a2a0a49
