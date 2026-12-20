import Lean4Terms.Domains.Terms.Agreement

namespace Lean4Terms.Corporations.Alibaba.Qwen.CN.Services.Effective20260327H37907393

open Lean4Terms.Agreements

-- 欢迎 · 指向千问产品与服务
def paragraph_72 : Clause :=
  clause 72 "@72" "940b9d2f8d89adc6" [] (reason := "指向千问产品与服务")

-- 签约 · 用户应阅读遵守与智信普惠订立的协议
def paragraph_86 : Clause :=
  clause 86 "@86" "37405f20b2870ef8" [
    express .user .duty .provider [.«阅读遵守与智信普惠订立的协议»]]

-- 注意 · 用户应审慎阅读充分理解特别是减免责任限权与争议部分
def paragraph_166 : Clause :=
  clause 166 "@166" "b2d52fa8b9b20da6" [
    express .user .duty .provider [.«审慎阅读充分理解特别是减免责任限权与争议部分»],
    express .provider .possibility .user [.«加粗下划线或重要标记提示»]]

-- 接受 · 点击同意等时，用户对应的效果为视作理解同意订立及更新
def paragraph_264 : Clause :=
  clause 264 "@264" "ac7c7fdaa8a66377" [
    express .user .effect .provider [.«视作理解同意订立及更新»] { required := [.«点击同意等»] },
    express .user .permission .provider [.«反馈疑问投诉意见»]]

-- 产品 · 网页客户端插件小程序与新载体等
def paragraph_395 : Clause :=
  clause 395 "1.1" "44dd131d4201692a" [] (reason := "网页客户端插件小程序与新载体等")

-- 服务 · 模型支持按一项或多项输入生成回复
def paragraph_542 : Clause :=
  clause 542 "1.2" "1314e733dda7318d" [] (reason := "模型支持按一项或多项输入生成回复")

-- 桌面 · 使用Windows或Mac客户端时，用户对应的效果为可搜索浏览与侧栏对话总结
def paragraph_670 : Clause :=
  clause 670 "1.2@670" "fabae2757bdef819" [
    express .user .effect .provider [.«可搜索浏览与侧栏对话总结»] { required := [.«使用Windows或Mac客户端»] }]

-- 输入 · 文图音视频等和反复改进的提示
def paragraph_805 : Clause :=
  clause 805 "1.3" "02a1a1d7df15074b" [] (reason := "文图音视频等和反复改进的提示")

-- 输出 · 响应输入形成请求格式与要求的内容
def paragraph_1012 : Clause :=
  clause 1012 "1.4" "083e78410857ca03" [] (reason := "响应输入形成请求格式与要求的内容")

-- 主体 · 千问服务经营者为上海智信普惠
def paragraph_1084 : Clause :=
  clause 1084 "1.5" "4c80aec1d3efbff0" [] (reason := "千问服务经营者为上海智信普惠")

-- 用户 · 浏览下载等即在列
def paragraph_1130 : Clause :=
  clause 1130 "1.6" "6e276b1fb94fa03e" [
    express .user .effect .provider [.«视为同一用户»] { alternatives := [.«使用同一身份认证», .«排查认定多账号设备同一实控»] }]

-- 适用 · 主体人群为成年人
def paragraph_1231 : Clause :=
  clause 1231 "2.1" "f604b95154324c7b" [
    express .user .duty .provider [.«监护陪读与同意陪用»]
      { alternatives := [.«未满十八岁», .«智力精神健康原因不具完全行为能力»] }]

-- 用途 · 个人学习研究欣赏日常与娱乐
def paragraph_1350 : Clause :=
  clause 1350 "2.2" "1a8dcfd2eaa2b71b" [] (reason := "个人学习研究欣赏日常与娱乐")

-- 专业 · 涉及个人的输出，排除人工审核时，用户不得用于对该人有潜在法律或实质影响的决策
def paragraph_1393 : Clause :=
  clause 1393 "2.2.1" "a1652898ab716142" [
    express .user .ban .provider [.«用于对该人有潜在法律或实质影响的决策»]
      { required := [.«涉及个人的输出»],
        excluded := [.«人工审核»] },
    express .user .ban .provider [.«提供需专业人士给出的建议»] { excluded := [.«对应职业资格或服务资质»] }]

-- 健康 · 平台可能健康顾问回复错漏或过时
def paragraph_1527 : Clause :=
  clause 1527 "2.2.2" "4f39e19f59ec0138" [
    express .provider .possibility .user [.«健康顾问回复错漏或过时»],
    express .provider .effect .user [.«仅供一般信息无医疗诊疗处方急救且不替代专业服务»] { required := [.«咨询健康»] },
    express .user .ban .provider [.«作为医疗决策依据»] { required := [.«咨询健康»] },
    express .user .duty .provider [.«咨询合格专业人士并在指导下决策»] { required := [.«需专业医疗服务或意见»] },
    express .user .advice .provider [.«立即急救求诊»] { required := [.«急症或紧急状况»] },
    express .provider .disclaimer .user [.«直接间接附带损害责任»] { required := [.«使用或依赖健康顾问导致损害»] }]

-- 搜索 · 识别联网意图或主动选联网搜索时，平台对应的效果为自动检索第三方公开信息供回复、显示参考来源及相关内容
def paragraph_1911 : Clause :=
  clause 1911 "2.2.3" "b16ac5355e607513" [
    express .provider .effect .user [.«自动检索第三方公开信息供回复», .«显示参考来源及相关内容»]
      { alternatives := [.«识别联网意图», .«主动选联网搜索»] },
    express .provider .effect .user [.«不代表公司赞成来源或回复立场»],
    express .provider .possibility .user [.«回复有误»] { required := [.«已标来源»] }]

-- 特色 · 各功能依实际提供
def paragraph_2189 : Clause :=
  clause 2189 "@2189" "a9e8e49e1becd857" [] (reason := "各功能依实际提供")

-- 形象 · 用户可创建专属形象、上传本地头像
def paragraph_2236 : Clause :=
  clause 2236 "2.3.1" "51481bb1d7658add" [
    express .user .permission .provider [.«创建专属形象», .«上传本地头像»],
    express .user .permission .provider [.«合成专属音色用于播报等»]
      { alternatives := [.«录本人声音», .«上传合法授权音视频»] }]

-- 代办 · 用户可能调用接入服务处理购买支付跟踪履约等
def paragraph_2376 : Clause :=
  clause 2376 "2.3.2" "17a5a91cbaf8e330" [
    express .user .possibility .provider [.«调用接入服务处理购买支付跟踪履约等»]] (needs := ["智能体须知@AQP"])

-- 分身 · 用户可创建数字分身生成情景视频
def paragraph_2537 : Clause :=
  clause 2537 "2.3.3" "e2504ecde90b5514" [
    express .user .permission .provider [.«创建数字分身生成情景视频»]] (needs := ["小剧场须知@AQG"])

-- 局限 · 平台可能输出含未指定或漏指定信息及错误不当内容
def paragraph_2624 : Clause :=
  clause 2624 "@2624" "12d15a01f3cff38d" [
    express .provider .possibility .user [.«输出含未指定或漏指定信息及错误不当内容»],
    express .provider .effect .user [.«不代表公司观点»],
    express .provider .disclaimer .user [.«真实性准确性可靠性保证»],
    express .user .advice .provider [.«甄别核实重要信息»]]

-- 算法 · 指向模型与算法备案说明
def paragraph_2819 : Clause :=
  clause 2819 "2.5" "933c81e3a16f3cc6" [] (needs := ["模型公示@AQM"]) (reason := "指向模型与算法备案说明")

-- 约束 · 双方对应的效果为协议约束双方
def paragraph_2871 : Clause :=
  clause 2871 "3.1" "2b2a837a20bc3a8b" [
    express .parties .effect .provider [.«协议约束双方»]]

-- 调整 · 用户可随时查履约主体
def paragraph_2910 : Clause :=
  clause 2910 "3.2" "34ed70e325e9595f" [
    express .user .permission .provider [.«随时查履约主体»],
    express .provider .possibility .user [.«因业务调整变更经营者»],
    express .external .duty .provider [.«继续履约与服务»] { required := [.«变为新主体»] },
    express .user .effect .provider [.«原协议权益不受影响»] { required := [.«主体变更»] }]

-- 组成 · 双方对应的效果为隐私使用政策模块条款及单独规则组成协议并同效
def paragraph_3019 : Clause :=
  clause 3019 "3.3" "069a94da110cf18c" [
    express .parties .effect .provider [.«隐私使用政策模块条款及单独规则组成协议并同效»],
    express .user .effect .provider [.«视为同意全部协议»]
      { required := [.«使用千问或相关服务»] }]
    (needs := ["千问隐私@AQT", "使用政策@AQS", "模块及单独规则"])

-- 变更 · 法律法规变化或维护网络环境或消费者保护或经营或服务优化时，平台有权修改条款
def paragraph_3226 : Clause :=
  clause 3226 "3.4" "1799e330e804faf8" [
    express .provider .power .user [.«修改条款»]
      { alternatives := [.«法律法规变化», .«维护网络环境», .«消费者保护», .«经营或服务优化»] },
    express .provider .duty .user [.«经公示提示站内信推送或留存联系方式通知»] { required := [.«条款变更»] }]

-- 异议 · 变更生效前且反对变更时，用户可反馈反对意见
def paragraph_3351 : Clause :=
  clause 3351 "3.4@3351" "66e2738f268602bc" [
    express .user .permission .provider [.«反馈反对意见»] { required := [.«变更生效前», .«反对变更»] },
    express .provider .duty .user [.«酌情调整»] { required := [.«采纳反馈»] },
    express .user .permission .provider [.«自生效日起停用»] { required := [.«反对已生效变更»] },
    express .user .effect .provider [.«变更不生效力»] { required := [.«反对已生效变更», .«自生效日起停用»] },
    express .user .effect .provider [.«视为同意变更»] { required := [.«生效后继续使用»] }] (sources := [3226])

-- 许可 · 用户可依个人不可转让非排他许可用软件
def paragraph_3520 : Clause :=
  clause 3520 "4.1.1" "2e7b3ae3eb4338bb" [
    express .user .permission .provider [.«依个人不可转让非排他许可用软件»],
    express .provider .effort .user [.«开发新服务»],
    express .provider .effect .user [.«不时提供软件更新»]]

-- 保留 · 平台对应的效果为未明授权仍保留、不行使不等于放弃
def paragraph_3647 : Clause :=
  clause 3647 "4.1.2" "0b0654f3892263d2" [
    express .provider .effect .user [.«未明授权仍保留», .«不行使不等于放弃»],
    express .user .duty .provider [.«另取公司书面许可»] { required := [.«行使未明授权利»] }]

-- 卸载 · 不再需要或需安装新版时，用户可卸载
def paragraph_3739 : Clause :=
  clause 3739 "@3739" "c376478778457f68" [
    express .user .permission .provider [.«卸载»] { alternatives := [.«不再需要», .«需安装新版»] },
    express .user .advice .provider [.«说明卸载原因»] { required := [.«愿助改进»] }]

-- 登录 · 使用前时，用户应手机号注册登录或展示的第三方账号关联登录
def paragraph_3812 : Clause :=
  clause 3812 "5.1" "c36f2c0f89e08380" [
    express .user .duty .provider [.«手机号注册登录或展示的第三方账号关联登录»] { required := [.«使用前»] },
    express .provider .power .user [.«变更注册及绑定方式»] { alternatives := [.«用户需求», .«产品需要»] },
    express .user .duty .provider [.«保证关联账户已实名»] { required := [.«第三方账号关联登录»] }]

-- 归属 · 平台对应的效果为账号归公司
def paragraph_3960 : Clause :=
  clause 3960 "5.2" "0bd0913e29f4fa3f" [
    express .provider .effect .user [.«账号归公司»],
    express .user .effect .provider [.«仅取得使用权»] { required := [.«初始申请人», .«完成注册»] },
    express .user .ban .provider [.«赠借租转卖或许可他人使用»] { required := [.«初始申请人»] },
    express .user .ban .provider [.«任何方式使用他人账号»] { excluded := [.«初始申请人»] }]

-- 资料 · 用户不得账号信息违规或含违法不良、恶意批量频繁注册等
def paragraph_4111 : Clause :=
  clause 4111 "5.3" "a81b9ca6a7f870f0" [
    express .user .ban .provider [.«账号信息违规或含违法不良», .«恶意批量频繁注册等»],
    express .user .ban .provider [.«冒他人名义注册或设资料»] { excluded := [.«他人许可»] }]

-- 保管 · 用户应妥善保管账号资料
def paragraph_4292 : Clause :=
  clause 4292 "5.4" "f2cec98546845f9b" [
    express .user .duty .provider [.«妥善保管账号资料»],
    express .user .liability .provider [.«账号下行为法律责任»],
    express .user .ban .provider [.«向他人透露账号资料»],
    express .user .duty .provider [.«立即通知»] { required := [.«怀疑他人使用账号»] }]

-- 回收 · 注册或创建后长期未登录时，平台有权回收账号
def paragraph_4382 : Clause :=
  clause 4382 "5.5" "4a383b2d261d016c" [
    express .provider .power .user [.«回收账号»] { required := [.«注册或创建后长期未登录»] },
    express .user .liability .provider [.«回收导致的损失»] { required := [.«因长期不登录回收»] }]

-- 注销 · 用户可在线客服等途径注销
def paragraph_4447 : Clause :=
  clause 4447 "5.6" "4bdd3c6416d14262" [
    express .user .permission .provider [.«在线客服等途径注销»]]

-- 外部 · 平台可能含第三方服务和第三方输出
def paragraph_4541 : Clause :=
  clause 4541 "@4541" "c4f0b5288e485820" [
    express .provider .possibility .user [.«含第三方服务和第三方输出»],
    express .external .effect .provider [.«按第三方自身条款»],
    express .provider .disclaimer .user [.«第三方服务及输出责任»]]

-- 保障 · 平台应依法履行基础保障
def paragraph_4678 : Clause :=
  clause 4678 "@4678" "1b515bc2db1a8af3" [
    express .provider .duty .user [.«依法履行基础保障»]] (needs := ["法定保障"])

-- 不可抗 · 不可抗力所致时，平台声明免于承担中断删除储存失败等履约障碍违约责任
def paragraph_4764 : Clause :=
  clause 4764 "6.2(1)" "74bd4a708f33d123" [
    express .provider .disclaimer .user [.«中断删除储存失败等履约障碍违约责任»]
      { required := [.«不可抗力所致»] }] (sources := [4678])

-- 外因 · 公共服务因素所致或第三人因素所致时，平台声明免于承担中断删除储存失败等履约障碍违约责任
def paragraph_4802 : Clause :=
  clause 4802 "6.2(2)" "619d88288a7a180f" [
    express .provider .disclaimer .user [.«中断删除储存失败等履约障碍违约责任»]
      { alternatives := [.«公共服务因素所致», .«第三人因素所致»] }] (sources := [4678])

-- 维护 · 已尽善意管理，设备系统维护所致或设备系统故障所致或网络信息数据安全等因素所致时，平台声明免于承担中断删除储存失败等履约障碍违约责任
def paragraph_4854 : Clause :=
  clause 4854 "6.2(3)" "94a72edbd567655a" [
    express .provider .disclaimer .user [.«中断删除储存失败等履约障碍违约责任»]
      { required := [.«已尽善意管理»],
        alternatives := [.«设备系统维护所致», .«设备系统故障所致», .«网络信息数据安全等因素所致»] }] (sources := [4678])

-- 风险 · 平台声明免于承担内容准确真实可用安全完整与正当责任
def paragraph_4917 : Clause :=
  clause 4917 "@4917" "d5dfd3b94045892b" [
    express .provider .disclaimer .user [.«内容准确真实可用安全完整与正当责任»],
    express .user .possibility .provider [.«接触错误或不适内容»]]

-- 内容 · 平台对应的效果为不背书推荐表态
def paragraph_5035 : Clause :=
  clause 5035 "@5035" "271e063eb1479461" [
    express .provider .effect .user [.«不背书推荐表态»],
    express .provider .disclaimer .user [.«法定外内容错误瑕疵损害责任»],
    express .user .liability .provider [.«自担使用内容风险»],
    express .provider .liability .user [.«相应责任»] { required := [.«法律有明确规定»] }]

-- 地域 · 平台对应的效果为境内设施控制提供
def paragraph_5169 : Clause :=
  clause 5169 "@5169" "f347e495ab04f313" [
    express .provider .effect .user [.«境内设施控制提供»],
    express .provider .disclaimer .user [.«境外适当可行性保证»],
    express .user .duty .provider [.«自行确保守当地法»] { required := [.«境外使用»] },
    express .provider .liability .user [.«相应责任»] { required := [.«法律有明确规定»] }]

-- 现状 · 平台声明免于承担任何明示默示担保或条件
def paragraph_5292 : Clause :=
  clause 5292 "@5292" "94aabac69d46dfcc" [
    express .provider .disclaimer .user [.«任何明示默示担保或条件»]]

-- 承诺 · 自动生成输出时，平台对应的效果为自动输出不代表公司真实意图、不构成对用户或第三方有约束力的要约或承诺
def paragraph_5358 : Clause :=
  clause 5358 "@5358" "1723f19a5fe662d4" [
    express .provider .effect .user [.«自动输出不代表公司真实意图», .«不构成对用户或第三方有约束力的要约或承诺»]
      { required := [.«自动生成输出»] },
    express .provider .effect .user [.«不兑现»] { required := [.«自动生成非真实承诺»] },
    express .provider .disclaimer .user [.«依赖问题责任»] { required := [.«依赖非官方自动承诺»] }]

-- 完整 · 排除公司书面许可时，用户或第三人不得反向工程、改损原状、干预或试图干预接入、改源页面或妨碍展示
def paragraph_5619 : Clause :=
  clause 5619 "7.1.1" "3cedd667b596577f" [
    express .userOrThird .ban .provider [.«反向工程», .«改损原状», .«干预或试图干预接入», .«改源页面或妨碍展示»]
      { excluded := [.«公司书面许可»] }]

-- 模拟 · 下列禁止及于用户与第三方且保留书面许可例外
def paragraph_5788 : Clause :=
  clause 5788 "7.1.2" "6cd9086f3a24ea1a" [] (reason := "下列禁止及于用户与第三方且保留书面许可例外")

-- 仿制 · 排除公司书面许可时，用户或第三人不得框架镜像等仿外观功能
def paragraph_5836 : Clause :=
  clause 5836 "7.1.2(1)" "70fce20da72fb882" [
    express .userOrThird .ban .provider [.«框架镜像等仿外观功能»]
      { excluded := [.«公司书面许可»] }] (sources := [5788])

-- 盗用 · 排除公司书面许可时，用户或第三人不得直接或间接盗取信息、删改权利管理电子信息
def paragraph_5875 : Clause :=
  clause 5875 "7.1.2(2)" "b2e6bcfb87ec57ca" [
    express .userOrThird .ban .provider [.«直接或间接盗取信息», .«删改权利管理电子信息»]
      { excluded := [.«公司书面许可»] }] (sources := [5788])

-- 自动 · 排除公司书面许可时，用户或第三人不得自动工具接入收集或处理
def paragraph_6001 : Clause :=
  clause 6001 "7.1.2(3)" "bfd5408177117633" [
    express .userOrThird .ban .provider [.«自动工具接入收集或处理»]
      { excluded := [.«公司书面许可»] }] (sources := [5788])

-- 外挂 · 排除公司书面许可时，用户或第三人不得非官方未授权软件等登录使用或自动操作
def paragraph_6072 : Clause :=
  clause 6072 "7.1.2(4)" "dd8f1380a2d03fbd" [
    express .userOrThird .ban .provider [.«非官方未授权软件等登录使用或自动操作»]
      { excluded := [.«公司书面许可»] }] (sources := [5788])

-- 干扰 · 排除公司书面许可时，用户或第三人不得控制访问读取干扰软件组件数据、规避破坏安全技术措施
def paragraph_6124 : Clause :=
  clause 6124 "7.1.2(5)" "e9492e88f6be2be2" [
    express .userOrThird .ban .provider [.«控制访问读取干扰软件组件数据», .«规避破坏安全技术措施»]
      { excluded := [.«公司书面许可»] } (ways := [.direct, .authorize])] (sources := [5788])

-- 劫持 · 排除公司书面许可时，用户或第三人不得以识别方法引流转移劫持等
def paragraph_6197 : Clause :=
  clause 6197 "7.1.2(6)" "b541651560bc5f39" [
    express .userOrThird .ban .provider [.«以识别方法引流转移劫持等»]
      { excluded := [.«公司书面许可»] } (ways := [.direct, .assist])] (sources := [5788])

-- 数据 · 排除公司书面许可时，用户或第三人不得抓取统计分析用户及运营行为、公示提供泄露行为数据
def paragraph_6272 : Clause :=
  clause 6272 "7.1.2(7)" "1d650c58c6c3ded1" [
    express .userOrThird .ban .provider [.«抓取统计分析用户及运营行为», .«公示提供泄露行为数据»]
      { excluded := [.«公司书面许可»] }] (sources := [5788])

-- 竞争 · 排除公司书面许可时，用户或第三人不得利用服务与生成内容研发竞争产品和模型
def paragraph_6333 : Clause :=
  clause 6333 "7.1.2(8)" "52d20627b98490c1" [
    express .userOrThird .ban .provider [.«利用服务与生成内容研发竞争产品和模型»]
      { excluded := [.«公司书面许可»] }] (sources := [5788])

-- 安全 · 排除公司书面许可时，用户或第三人不得未许可使用数据或进服务器账号、未许可探查扫描测试弱点或破坏网络安全、探测入侵可能或规避含尝试安全功能、故传恶意程序病毒或干扰服务
def paragraph_6398 : Clause :=
  clause 6398 "7.1.3" "0c92e9abfa2c1a06" [
    express .userOrThird .ban .provider [.«未许可使用数据或进服务器账号», .«未许可探查扫描测试弱点或破坏网络安全», .«探测入侵可能或规避含尝试安全功能», .«故传恶意程序病毒或干扰服务»]
      { excluded := [.«公司书面许可»] }]

-- 守法 · 用户应遵守中国法律法规及公序良俗
def paragraph_6616 : Clause :=
  clause 6616 "@6616" "622ef1afd8a4c0d4" [
    express .user .duty .provider [.«遵守中国法律法规及公序良俗»],
    express .user .ban .provider [.«损害国家公共及他人合法权益»],
    express .provider .power .user [.«立即处理»] { required := [.«违反守法公序或权益要求»] }]

-- 宪法 · 用户不得反对宪法基本原则
def paragraph_6763 : Clause :=
  clause 6763 "7.2(1)" "1b2a6ce5c30141c4" [
    express .user .ban .provider [.«反对宪法基本原则»] (ways := [.make, .copy, .publish])] (sources := [6616])

-- 国家 · 用户不得危害国家安全泄密颠覆分裂
def paragraph_6781 : Clause :=
  clause 6781 "7.2(2)" "82b8d5fcb725c75d" [
    express .user .ban .provider [.«危害国家安全泄密颠覆分裂»] (ways := [.make, .copy, .publish])] (sources := [6616])

-- 荣誉 · 用户不得损害国家荣誉利益
def paragraph_6814 : Clause :=
  clause 6814 "7.2(3)" "521198a1d3e86aae" [
    express .user .ban .provider [.«损害国家荣誉利益»] (ways := [.make, .copy, .publish])] (sources := [6616])

-- 英烈 · 用户不得歪曲丑化否定英烈或侵犯姓名肖像名誉荣誉
def paragraph_6829 : Clause :=
  clause 6829 "7.2(4)" "3642e9319d00876d" [
    express .user .ban .provider [.«歪曲丑化否定英烈或侵犯姓名肖像名誉荣誉»] (ways := [.make, .copy, .publish])] (sources := [6616])

-- 恐怖 · 用户不得宣扬煽动恐怖极端活动
def paragraph_6886 : Clause :=
  clause 6886 "7.2(5)" "771180e53520e6f2" [
    express .user .ban .provider [.«宣扬煽动恐怖极端活动»] (ways := [.make, .copy, .publish])] (sources := [6616])

-- 民族 · 用户不得煽动民族仇恨歧视破坏团结
def paragraph_6920 : Clause :=
  clause 6920 "7.2(6)" "8a865b8297d0e4f9" [
    express .user .ban .provider [.«煽动民族仇恨歧视破坏团结»] (ways := [.make, .copy, .publish])] (sources := [6616])

-- 宗教 · 用户不得破坏宗教政策宣扬邪教迷信
def paragraph_6944 : Clause :=
  clause 6944 "7.2(7)" "c65db3a8e137f72c" [
    express .user .ban .provider [.«破坏宗教政策宣扬邪教迷信»] (ways := [.make, .copy, .publish])] (sources := [6616])

-- 谣言 · 用户不得造谣扰乱经济社会秩序
def paragraph_6968 : Clause :=
  clause 6968 "7.2(8)" "ecadbe4bf59cceec" [
    express .user .ban .provider [.«造谣扰乱经济社会秩序»] (ways := [.make, .copy, .publish])] (sources := [6616])

-- 色情 · 用户不得淫秽色情赌博暴力凶杀恐怖教唆犯罪
def paragraph_6990 : Clause :=
  clause 6990 "7.2(9)" "3e830c1b30b845d5" [
    express .user .ban .provider [.«淫秽色情赌博暴力凶杀恐怖教唆犯罪»] (ways := [.make, .copy, .publish])] (sources := [6616])

-- 侵权 · 用户不得侮辱诽谤侵害名誉隐私等
def paragraph_7021 : Clause :=
  clause 7021 "7.2(10)" "8a5353bfb8767cd0" [
    express .user .ban .provider [.«侮辱诽谤侵害名誉隐私等»] (ways := [.make, .copy, .publish])] (sources := [6616])

-- 兜底 · 用户不得法律行政法规禁止的其他内容
def paragraph_7053 : Clause :=
  clause 7053 "7.2(11)" "e8e1611567815af9" [
    express .user .ban .provider [.«法律行政法规禁止的其他内容»] (ways := [.make, .copy, .publish])] (sources := [6616])

-- 规范 · 用户应遵守使用政策
def paragraph_7073 : Clause :=
  clause 7073 "7.3" "75819d252e2271ee" [
    express .user .duty .provider [.«遵守使用政策»]] (needs := ["使用政策@AQS"])

-- 标识 · 平台应给AI生成内容添加相应标识
def paragraph_7146 : Clause :=
  clause 7146 "@7146" "e6387027ad798cca" [
    express .provider .duty .user [.«给AI生成内容添加相应标识»]] (needs := ["标识办法", "标识方法国标"])

-- 默认 · 分别检查例外修饰整句或仅显式，另查元数据与获准后隐标
def paragraph_7324 : Clause :=
  clause 7324 "@7324" "39357da3454cabdf" [
    express .provider .duty .user [.«添加显式标识»] { excluded := [.«已申请移除显式标识»] },
    express .provider .duty .user [.«添加隐式标识»] (reading := .visibleOnly),
    express .provider .duty .user [.«添加隐式标识»]
      { excluded := [.«已申请移除显式标识»] } (reading := .bothMarks)]

-- 明示 · 用户能感知的内容或界面提示
def paragraph_7376 : Clause :=
  clause 7376 "@7376" "d2c893c77dbd91d0" [] (reason := "用户能感知的内容或界面提示")

-- 水印 · 生成图片或视频且默认显式标识适用时，平台应右下加千问AI生成清晰文字水印、字高至少最短边百分之五
def paragraph_7444 : Clause :=
  clause 7444 "8.1.1(1)" "46576d69fcfdead1" [
    express .provider .duty .user [.«右下加千问AI生成清晰文字水印», .«字高至少最短边百分之五»]
      { required := [.«生成图片或视频», .«默认显式标识适用»] }] (sources := [7376])

-- 对话 · 交互对话时，平台应在会话界面明确显示AI生成提示
def paragraph_7530 : Clause :=
  clause 7530 "8.1.1(2)" "9d65f17a084e8c83" [
    express .provider .duty .user [.«在会话界面明确显示AI生成提示»]
      { required := [.«交互对话»] }] (sources := [7376])

-- 隐式 · 生成图片视频等时，平台应文件元数据嵌入溯源隐标
def paragraph_7584 : Clause :=
  clause 7584 "@7584" "2829117b83ddc702" [
    express .provider .duty .user [.«文件元数据嵌入溯源隐标»] { required := [.«生成图片视频等»] }]

-- 保护 · 用户不得移除遮挡篡改隐藏或试图规避默认显隐标识
def paragraph_7741 : Clause :=
  clause 7741 "@7741" "663b69e6b9a084f6" [
    express .user .ban .provider [.«移除遮挡篡改隐藏或试图规避默认显隐标识»],
    express .user .possibility .provider [.«承担相应法律责任»] { required := [.«破坏标识»] }]

-- 申请 · 特定合法场景需要时，用户可提交无显式标识申请
def paragraph_7835 : Clause :=
  clause 7835 "@7835" "718c961ee2e2a3c6" [
    express .user .permission .provider [.«提交无显式标识申请»] { required := [.«特定合法场景需要»] },
    express .user .duty .provider [.«同意并遵守特殊约定»] { required := [.«已申请移除显式标识»] }]

-- 责任 · 已申请并获取无显式标识内容时，用户对应的效果为成为后续使用传播责任主体
def paragraph_7935 : Clause :=
  clause 7935 "@7935" "8062a76456bb776c" [
    express .user .effect .provider [.«成为后续使用传播责任主体»] { required := [.«已申请并获取无显式标识内容»] }]

-- 使用 · 已申请并获取无显式标识内容时，用户承担的责任为使用全部法律责任
def paragraph_7980 : Clause :=
  clause 7980 "8.3.1(1)" "fdf8ae042f45a11f" [
    express .user .liability .provider [.«使用全部法律责任»]
      { required := [.«已申请并获取无显式标识内容»] }] (sources := [7935])

-- 补标 · 已申请并获取无显式标识内容，法律法规要求标识或行业规范要求标识或平台或场景要求标识时，用户应自加合规标识使最终用户知晓
def paragraph_8006 : Clause :=
  clause 8006 "8.3.1(2)" "345363545873b688" [
    express .user .duty .provider [.«自加合规标识使最终用户知晓»]
      { required := [.«已申请并获取无显式标识内容»],
        alternatives := [.«法律法规要求标识», .«行业规范要求标识», .«平台或场景要求标识»] }] (sources := [7935])

-- 不当 · 用户不得无显式标识内容用于误导欺骗侵权等不当用途
def paragraph_8107 : Clause :=
  clause 8107 "@8107" "4887ee926701c228" [
    express .user .ban .provider [.«无显式标识内容用于误导欺骗侵权等不当用途»]]

-- 赔偿 · 无显内容使用传播或未自行标识引发，第三方向公司投诉诉讼索赔或公司受行政司法处罚调查时，用户承担的责任为独担全部法律责任、赔偿公司全部损失
def paragraph_8197 : Clause :=
  clause 8197 "@8197" "091d836bd2165a08" [
    express .user .liability .provider [.«独担全部法律责任», .«赔偿公司全部损失»]
      { required := [.«无显内容使用传播或未自行标识引发»],
        alternatives := [.«第三方向公司投诉诉讼索赔», .«公司受行政司法处罚调查»] }]

-- 日志 · 已申请移除显式标识时，平台应依法记录用户信息及操作日志、至少保存六个月
def paragraph_8318 : Clause :=
  clause 8318 "@8318" "0893de478823f7a5" [
    express .provider .duty .user [.«依法记录用户信息及操作日志», .«至少保存六个月»]
      { required := [.«已申请移除显式标识»] }]
    (needs := ["标识办法第九条"])

-- 隐标 · 已获无显式标识内容时，平台对应的效果为文件仍含溯源隐标
def paragraph_8408 : Clause :=
  clause 8408 "@8408" "a2667092b0496e59" [
    express .provider .effect .user [.«文件仍含溯源隐标»] { required := [.«已获无显式标识内容»] }]

-- 举报 · 发现违规行为或发现违法有害信息或发现侵害自身权益内容时，用户可投诉举报
def paragraph_8459 : Clause :=
  clause 8459 "@8459" "391362bd66cabbcc" [
    express .user .permission .provider [.«投诉举报»]
      { alternatives := [.«发现违规行为», .«发现违法有害信息», .«发现侵害自身权益内容»] },
    express .provider .duty .user [.«及时依法受理和处理»] { required := [.«收投诉举报»] }]

-- 入口 · 用户可通过产品界面反馈
def paragraph_8631 : Clause :=
  clause 8631 "九(1)" "a94e3212475aabf5" [
    express .user .permission .provider [.«通过产品界面反馈»]] (sources := [8459])

-- 手机 · 用户可设置客服中心我要举报入口举报
def paragraph_8654 : Clause :=
  clause 8654 "@8654" "6697a5c0d4c0d4d2" [
    express .user .permission .provider [.«设置客服中心我要举报入口举报»]] (sources := [8631])

-- 网页 · 用户可头像我要反馈入口举报
def paragraph_8684 : Clause :=
  clause 8684 "@8684" "8081c203e687dd7f" [
    express .user .permission .provider [.«头像我要反馈入口举报»]] (sources := [8631])

-- 单条 · 生成内容异议时，用户可长按结果或菜单选类举报
def paragraph_8705 : Clause :=
  clause 8705 "@8705" "4c3ab2f8023406aa" [
    express .user .permission .provider [.«长按结果或菜单选类举报»]
      { required := [.«生成内容异议»] }] (sources := [8631])

-- 其他 · 另列邮件通道
def paragraph_8771 : Clause :=
  clause 8771 "九(2)" "3ba319896d2c0a3c" [] (sources := [8459]) (reason := "另列邮件通道")

-- 邮件 · 用户可经法务邮箱投诉举报
def paragraph_8793 : Clause :=
  clause 8793 "@8793" "c083dfd88bc216cd" [
    express .user .permission .provider [.«经法务邮箱投诉举报»]] (sources := [8771])

-- 隐私 · 平台应参照千问产品隐私政策收存用披露保护
def paragraph_8842 : Clause :=
  clause 8842 "@8842" "66eb90d5cafae513" [
    express .provider .duty .user [.«参照千问产品隐私政策收存用披露保护»]] (needs := ["千问隐私@AQT"])

-- 未成年 · 未成年人应在监护下合理正确使用避免沉迷
def paragraph_8911 : Clause :=
  clause 8911 "11.1" "09cc80568f8109c1" [
    express .minor .duty .provider [.«在监护下合理正确使用避免沉迷»]]

-- 公约 · 未成年人应遵守青少年网络文明公约
def paragraph_8983 : Clause :=
  clause 8983 "11.2" "4eb2561ed6fd13c9" [
    express .minor .duty .provider [.«遵守青少年网络文明公约»]] (needs := ["青少年网络文明公约"])

-- 学习 · 未成年人应善用网络学习
def paragraph_9012 : Clause :=
  clause 9012 "11.2@9012" "132088674ae59f41" [
    express .minor .duty .provider [.«善用网络学习»],
    express .minor .ban .provider [.«浏览不良信息»]] (sources := [8983])

-- 交流 · 未成年人应诚实友好
def paragraph_9029 : Clause :=
  clause 9029 "11.2@9029" "5d12dac9248f2606" [
    express .minor .duty .provider [.«诚实友好»],
    express .minor .ban .provider [.«侮辱欺诈»]] (sources := [8983])

-- 自护 · 未成年人应增强自护
def paragraph_9046 : Clause :=
  clause 9046 "11.2@9046" "948403847b3a1a66" [
    express .minor .duty .provider [.«增强自护»],
    express .minor .ban .provider [.«随意约会网友»]] (sources := [8983])

-- 安全 · 未成年人应维护网络安全
def paragraph_9063 : Clause :=
  clause 9063 "11.2@9063" "32d007aa52682040" [
    express .minor .duty .provider [.«维护网络安全»],
    express .minor .ban .provider [.«破坏网络秩序»]] (sources := [8983])

-- 健康 · 未成年人应有益身心
def paragraph_9080 : Clause :=
  clause 9080 "11.2@9080" "328ed05ed9e8567a" [
    express .minor .duty .provider [.«有益身心»],
    express .minor .ban .provider [.«沉溺虚拟时空»]] (sources := [8983])

-- 素材 · 用户被建议慎发未成年人素材
def paragraph_9097 : Clause :=
  clause 9097 "11.3" "301f88d889988b93" [
    express .user .advice .provider [.«慎发未成年人素材»]]

-- 财产 · 平台对应的效果为公司提供内容及软件知识产权归公司
def paragraph_9152 : Clause :=
  clause 9152 "12.1" "f514da315aeb52d7" [
    express .provider .effect .user [.«公司提供内容及软件知识产权归公司»],
    express .anyone .ban .provider [.«擅用转让含自动监视复制展示等»] { excluded := [.«公司许可»] }]

-- 授权 · 用户可提交输入接收输出
def paragraph_9358 : Clause :=
  clause 9358 "12.2" "68c70bbfeaf1e2fe" [
    express .user .permission .provider [.«提交输入接收输出»],
    express .user .duty .provider [.«保证输入原创或合法授权含转授权并不侵害合法权益»]]

-- 归属 · 用户对应的效果为输入权益归用户或原权利人
def paragraph_9517 : Clause :=
  clause 9517 "12.3" "01b0ec76fa5e808b" [
    express .user .effect .provider [.«输入权益归用户或原权利人»],
    express .user .effect .provider [.«双方间归用户»] { required := [.«输出存在相应权益»] },
    express .provider .permission .user [.«为提供维护开发改进服务使用内容», .«为合规履约执行规则安全使用内容»]
      { required := [.«安全加密处理», .«严格去标识», .«无法重新识别特定个人»] }]

-- 品牌 · 用户不得私用品牌特征
def paragraph_9707 : Clause :=
  clause 9707 "12.4" "21b733175f4c0bfc" [
    express .user .ban .provider [.«私用品牌特征»],
    express .user .ban .provider [.«单独结合展示使用或处理品牌»] { excluded := [.«公司事先书面同意»] }]

-- 违约 · 下列任一情形触发
def paragraph_9856 : Clause :=
  clause 9856 "@9856" "0214cfee5ea77f8e" [] (reason := "下列任一情形触发")

-- 违法 · 使用服务违法时，用户对应的效果为视为违约
def paragraph_9873 : Clause :=
  clause 9873 "13.1(1)" "a0c72fd4b39d5df0" [
    express .user .effect .provider [.«视为违约»] { required := [.«使用服务违法»] }] (sources := [9856])

-- 违约 · 违反本协议或违反千问产品规则时，用户对应的效果为视为违约
def paragraph_9896 : Clause :=
  clause 9896 "13.1(2)" "ee539edf9f8ade5e" [
    express .user .effect .provider [.«视为违约»]
      { alternatives := [.«违反本协议», .«违反千问产品规则»] }] (sources := [9856])

-- 证明 · 平台有权规则约定认定程序标准、据个人信息行为数据或互动认定违约
def paragraph_9916 : Clause :=
  clause 9916 "@9916" "18fe9fd54c777c3e" [
    express .provider .power .user [.«规则约定认定程序标准», .«据个人信息行为数据或互动认定违约»],
    express .user .permission .provider [.«充分举证», .«合理解释»] { required := [.«数据异常»] }]

-- 信息 · 发布内容或信息违约时，平台有权立即删除屏蔽或暂停查封注销
def paragraph_10049 : Clause :=
  clause 10049 "13.2.1" "25eb095ee896f306" [
    express .provider .power .user [.«立即删除屏蔽或暂停查封注销»] { required := [.«发布内容或信息违约»] },
    express .provider .liability .user [.«相应责任»] { required := [.«法律有明确规定»] }]

-- 行为 · 行为违约，千问内行为或站外但影响千问及用户时，平台有权限制活动或中止部分全部服务
def paragraph_10155 : Clause :=
  clause 10155 "13.2.2" "ea979c3d2cc98416" [
    express .provider .power .user [.«限制活动或中止部分全部服务»]
      { required := [.«行为违约»],
        alternatives := [.«千问内行为», .«站外但影响千问及用户»] },
    express .provider .power .user [.«查封并终止服务»] { required := [.«根本违约»] }]

-- 报告 · 千问上行为违法时，平台有权报告并提交使用记录等
def paragraph_10283 : Clause :=
  clause 10283 "13.2.3" "db6d15582a4b5532" [
    express .provider .power .authority [.«报告并提交使用记录等»] { required := [.«千问上行为违法»] }]

-- 关联 · 同一用户且名下至少一账号违反本协议时，平台有权中止或终止部分或全部账号服务、取消部分或全部账号
def paragraph_10356 : Clause :=
  clause 10356 "13.2.4" "fed3af0bc3df728e" [
    express .provider .power .user [.«中止或终止部分或全部账号服务», .«取消部分或全部账号»]
      { required := [.«同一用户», .«名下至少一账号违反本协议»] }]

-- 损失 · 自身行为使公司受损时，用户应赔偿直接与商誉对外赔偿和解律师诉讼等损失
def paragraph_10456 : Clause :=
  clause 10456 "@10456" "13ef6b6182536d2f" [
    express .user .duty .provider [.«赔偿直接与商誉对外赔偿和解律师诉讼等损失»] { required := [.«自身行为使公司受损»] }]

-- 追偿 · 用户行为致第三方向公司主张且公司已承担给付等义务时，平台有权向用户追偿
def paragraph_10528 : Clause :=
  clause 10528 "@10528" "c8d6a82b352067e0" [
    express .provider .power .user [.«向用户追偿»] { required := [.«用户行为致第三方向公司主张», .«公司已承担给付等义务»] }]

-- 联系 · 用户应提供真实有效联系方式、保持可联系
def paragraph_10593 : Clause :=
  clause 10593 "@10593" "5c44e87cccad6bd0" [
    express .user .duty .provider [.«提供真实有效联系方式», .«保持可联系»],
    express .user .duty .provider [.«及时更新»] { required := [.«联系方式变更»] }]

-- 站内 · 用户对应的效果为千问账号亦为有效联系渠道
def paragraph_10679 : Clause :=
  clause 10679 "@10679" "0f7c78cd797e463a" [
    express .user .effect .provider [.«千问账号亦为有效联系渠道»]]

-- 关注 · 平台应用一项或多项有效联系方式送达通知
def paragraph_10741 : Clause :=
  clause 10741 "@10741" "11e2dcb42a2bf54f" [
    express .provider .duty .user [.«用一项或多项有效联系方式送达通知»],
    express .user .duty .provider [.«及时关注»]]

-- 送达 · 电子书面通知且发送成功时，平台对应的效果为视为送达
def paragraph_10823 : Clause :=
  clause 10823 "@10823" "fb3fe70d45e92afe" [
    express .provider .effect .user [.«视为送达»] { required := [.«电子书面通知», .«发送成功»] },
    express .provider .effect .user [.«邮戳时间视为送达»] { required := [.«纸质通知按所给地址邮递»] }]

-- 失联 · 用户应保证联系方式有效准确实时更新
def paragraph_10971 : Clause :=
  clause 10971 "@10971" "d637e361aaaae1c6" [
    express .user .duty .provider [.«保证联系方式有效准确实时更新»],
    express .user .liability .provider [.«文书无法或迟延送达可能后果»]
      { required := [.«文书无法或迟延送达»],
        alternatives := [.«因联系方式不准确», .«因未及时通知变更»] }]

-- 用户 · 下列任一路径可终止
def paragraph_11084 : Clause :=
  clause 11084 "15.1.1" "92de06e81795a298" [] (reason := "下列任一路径可终止")

-- 注销 · 满足注销等条件且主动注销时，用户有权终止本协议
def paragraph_11117 : Clause :=
  clause 11117 "15.1.1(1)" "a1ce1205052555d9" [
    express .user .power .provider [.«终止本协议»]
      { required := [.«满足注销等条件», .«主动注销»] }] (sources := [11084])

-- 拒绝 · 生效前停止使用且生效前明示不接受时，用户有权终止本协议
def paragraph_11146 : Clause :=
  clause 11146 "15.1.1(2)" "06a0a6dd4f5016dd" [
    express .user .power .provider [.«终止本协议»]
      { required := [.«生效前停止使用», .«生效前明示不接受»] }] (sources := [11084])

-- 主动 · 明示不愿继续使用且符合千问终止条件时，用户有权终止本协议
def paragraph_11175 : Clause :=
  clause 11175 "15.1.1(3)" "a45c34b3844e5ba1" [
    express .user .power .provider [.«终止本协议»]
      { required := [.«明示不愿继续使用», .«符合千问终止条件»] }] (sources := [11084])

-- 公司 · 终止通知采用第十四条方式
def paragraph_11204 : Clause :=
  clause 11204 "15.1.2" "b21a93149e560cb4" [] (needs := ["第十四条"]) (reason := "终止通知采用第十四条方式")

-- 违约 · 违反本协议且依违约条款终止时，平台有权依十四条通知终止
def paragraph_11253 : Clause :=
  clause 11253 "15.1.2(1)" "57a5222c1ea2529a" [
    express .provider .power .user [.«依十四条通知终止»]
      { required := [.«违反本协议», .«依违约条款终止»] }] (sources := [11204])

-- 查封 · 依规则查封，转让本人账号或盗用他人账号或发布违禁内容或不当牟利等时，平台有权依十四条通知终止
def paragraph_11281 : Clause :=
  clause 11281 "15.1.2(2)" "5745f8f0e54713bc" [
    express .provider .power .user [.«依十四条通知终止»]
      { required := [.«依规则查封»],
        alternatives := [.«转让本人账号», .«盗用他人账号», .«发布违禁内容», .«不当牟利等»] }] (sources := [11204])

-- 多次 · 依规则查封且其他多次严重违规时，平台有权依十四条通知终止
def paragraph_11342 : Clause :=
  clause 11342 "15.1.2(3)" "0f42c6868480180a" [
    express .provider .power .user [.«依十四条通知终止»]
      { required := [.«依规则查封», .«其他多次严重违规»] }] (sources := [11204])

-- 严重 · 千问上侵害他人权益或千问上其他严重违法违约时，平台有权依十四条通知终止
def paragraph_11396 : Clause :=
  clause 11396 "15.1.2(4)" "583f567ddaea17db" [
    express .provider .power .user [.«依十四条通知终止»]
      { alternatives := [.«千问上侵害他人权益», .«千问上其他严重违法违约»] }] (sources := [11204])

-- 法定 · 法律法规要求终止服务时，平台有权依十四条通知终止
def paragraph_11426 : Clause :=
  clause 11426 "15.1.2(5)" "e31ba943a3f7d0af" [
    express .provider .power .user [.«依十四条通知终止»]
      { required := [.«法律法规要求终止服务»] }] (sources := [11204])

-- 停运 · 个别违规停服排除在停运外
def paragraph_11452 : Clause :=
  clause 11452 "15.1.3" "d91ef63ccaf09173" [
    express .provider .power .user [.«选择停运»] { required := [.«基于业务发展与法规政策变化»] },
    express .provider .duty .user [.«依法妥善处理保障权益», .«依十四条提前通知»]
      { required := [.«需要停运»],
        excluded := [.«针对个别违规的停服»] }]
    (needs := ["第十四条"])

-- 适法 · 双方对应的效果为中国法适用
def paragraph_11617 : Clause :=
  clause 11617 "16.1" "3d447b2e4ec21575" [
    express .parties .effect .provider [.«中国法适用»],
    express .parties .effect .provider [.«参照商业或行业惯例»] { required := [.«法无相关规定»] }]

-- 争议 · 使用引发与公司有关争议时，双方应协商
def paragraph_11694 : Clause :=
  clause 11694 "16.2" "34765488eb125f45" [
    express .parties .duty .provider [.«协商»] { required := [.«使用引发与公司有关争议»] },
    express .parties .permission .provider [.«向公司住所地有管辖权法院起诉»]
      { required := [.«使用引发与公司有关争议», .«协商不成»] }]

-- 可分 · 条款废止或条款无效或条款不可执行时，双方对应的效果为不影响其余效力与可执行性
def paragraph_11777 : Clause :=
  clause 11777 "16.3" "f25589bc737bb0a1" [
    express .parties .effect .provider [.«不影响其余效力与可执行性»]
      { alternatives := [.«条款废止», .«条款无效», .«条款不可执行»] }]

def agreement : Agreement where
  version := "alibaba-qwen-services-cn-3790739374996e2b"
  operator := "上海智信普惠科技有限公司"
  clauses := [
    paragraph_72, paragraph_86, paragraph_166, paragraph_264,
    paragraph_395, paragraph_542, paragraph_670, paragraph_805,
    paragraph_1012, paragraph_1084, paragraph_1130, paragraph_1231,
    paragraph_1350, paragraph_1393, paragraph_1527, paragraph_1911,
    paragraph_2189, paragraph_2236, paragraph_2376, paragraph_2537,
    paragraph_2624, paragraph_2819, paragraph_2871, paragraph_2910,
    paragraph_3019, paragraph_3226, paragraph_3351, paragraph_3520,
    paragraph_3647, paragraph_3739, paragraph_3812, paragraph_3960,
    paragraph_4111, paragraph_4292, paragraph_4382, paragraph_4447,
    paragraph_4541, paragraph_4678, paragraph_4764, paragraph_4802,
    paragraph_4854, paragraph_4917, paragraph_5035, paragraph_5169,
    paragraph_5292, paragraph_5358, paragraph_5619, paragraph_5788,
    paragraph_5836, paragraph_5875, paragraph_6001, paragraph_6072,
    paragraph_6124, paragraph_6197, paragraph_6272, paragraph_6333,
    paragraph_6398, paragraph_6616, paragraph_6763, paragraph_6781,
    paragraph_6814, paragraph_6829, paragraph_6886, paragraph_6920,
    paragraph_6944, paragraph_6968, paragraph_6990, paragraph_7021,
    paragraph_7053, paragraph_7073, paragraph_7146, paragraph_7324,
    paragraph_7376, paragraph_7444, paragraph_7530, paragraph_7584,
    paragraph_7741, paragraph_7835, paragraph_7935, paragraph_7980,
    paragraph_8006, paragraph_8107, paragraph_8197, paragraph_8318,
    paragraph_8408, paragraph_8459, paragraph_8631, paragraph_8654,
    paragraph_8684, paragraph_8705, paragraph_8771, paragraph_8793,
    paragraph_8842, paragraph_8911, paragraph_8983, paragraph_9012,
    paragraph_9029, paragraph_9046, paragraph_9063, paragraph_9080,
    paragraph_9097, paragraph_9152, paragraph_9358, paragraph_9517,
    paragraph_9707, paragraph_9856, paragraph_9873, paragraph_9896,
    paragraph_9916, paragraph_10049, paragraph_10155, paragraph_10283,
    paragraph_10356, paragraph_10456, paragraph_10528, paragraph_10593,
    paragraph_10679, paragraph_10741, paragraph_10823, paragraph_10971,
    paragraph_11084, paragraph_11117, paragraph_11146, paragraph_11175,
    paragraph_11204, paragraph_11253, paragraph_11281, paragraph_11342,
    paragraph_11396, paragraph_11426, paragraph_11452, paragraph_11617,
    paragraph_11694, paragraph_11777]

end Lean4Terms.Corporations.Alibaba.Qwen.CN.Services.Effective20260327H37907393
