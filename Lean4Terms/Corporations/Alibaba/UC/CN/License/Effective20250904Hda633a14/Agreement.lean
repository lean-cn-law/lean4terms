import Lean4Terms.Domains.Terms.Agreement

namespace Lean4Terms.Corporations.Alibaba.UC.CN.License.Effective20250904Hda633a14

open Lean4Terms.Agreements

-- 欢迎 · UC浏览器服务
def paragraph_89 : Clause :=
  clause 89 "@89" "3e1baf20f6eb43f7" [] (reason := "UC浏览器服务")

-- 订约 · 用户应阅读并遵守浏览器协议
def paragraph_106 : Clause :=
  clause 106 "@106" "40c3aa09d37f1166" [
    express .user .duty .provider [.«阅读并遵守浏览器协议»]]

-- 提示 · 用户应审慎理解含免责权利限制和争议条款
def paragraph_203 : Clause :=
  clause 203 "@203" "b2d52fa8b9b20da6" [
    express .user .duty .provider [.«审慎理解含免责权利限制和争议条款»],
    express .provider .possibility .user [.«加粗或标记提示»]]

-- 陪同 · 未满十八岁或因智力精神健康不具完全能力时，用户应监护指导陪同阅读并获同意陪同使用
def paragraph_301 : Clause :=
  clause 301 "@301" "37c35c573b8242fd" [
    express .user .duty .provider [.«监护指导陪同阅读并获同意陪同使用»]
      { alternatives := [.«未满十八岁», .«因智力精神健康不具完全能力»] }]

-- 同意 · 界面或通知中点击同意等时，用户对应的效果为视为读懂并同意签约及更新
def paragraph_390 : Clause :=
  clause 390 "@390" "4ff709790749be55" [
    express .user .effect .provider [.«视为读懂并同意签约及更新»] { required := [.«界面或通知中点击同意等»] },
    express .user .permission .provider [.«联系反馈疑问投诉建议»]]

-- 产品 · 平台对应的效果为包括网站客户端极速版特定终端应用和垂直业务
def paragraph_524 : Clause :=
  clause 524 "1.1" "8e33a10734c50229" [
    express .provider .effect .user [.«包括网站客户端极速版特定终端应用和垂直业务»]]

-- 服务 · 平台对应的效果为含未来形态互联网服务
def paragraph_611 : Clause :=
  clause 611 "1.2" "a233ba41c903cbe6" [
    express .provider .effect .user [.«含未来形态互联网服务»]]

-- 经营者 · 平台对应的效果为广州市动景及关联公司单称或合称
def paragraph_710 : Clause :=
  clause 710 "1.3" "167792870b9a968f" [
    express .provider .effect .user [.«广州市动景及关联公司单称或合称»]]

-- 范围 · 用户对应的效果为包含浏览下载安装注册登录等用户
def paragraph_771 : Clause :=
  clause 771 "1.4" "d71a01b218100653" [
    express .user .effect .provider [.«包含浏览下载安装注册登录等用户»],
    express .user .effect .provider [.«视为同一用户»]
      { alternatives := [.«同一身份认证信息», .«排查认定多号多设备同一控制人»] }]

-- 约束 · 双方对应的效果为共同签约且双方受约束
def paragraph_906 : Clause :=
  clause 906 "2.1" "99c489846ddb7235" [
    express .parties .effect .provider [.«共同签约且双方受约束»]]

-- 主体 · 用户可公示证照查履约主体
def paragraph_947 : Clause :=
  clause 947 "2.2" "8a1b456ca925315e" [
    express .user .permission .provider [.«公示证照查履约主体»],
    express .provider .possibility .user [.«依业务变更主体»],
    express .provider .duty .user [.«由新主体履约保障权益不受影响»] { required := [.«经营主体变更»] },
    express .user .permission .provider [.«依服务和影响行为对象确定相对方»] { required := [.«争议»] }]

-- 构成 · 双方对应的效果为账号隐私儿童活动模块特版和单独规则等纳入同效
def paragraph_1137 : Clause :=
  clause 1137 "2.3" "a7b399f0c3d7750a" [
    express .parties .effect .provider [.«账号隐私儿童活动模块特版和单独规则等纳入同效»],
    express .user .effect .provider [.«视为同意全部协议»]
      { required := [.«使用相关服务»] }]
    (needs := ["UC账号服务协议@AUG", "UC浏览器基本功能隐私政策@AUP", "儿童隐私规则", "UC活动通用总则@AUK", "模块和特版另规"])

-- 变更 · 法规变化或维护网络环境保护消费者或优化服务所需时，平台有权修订
def paragraph_1387 : Clause :=
  clause 1387 "2.4" "63c958e507b4b334" [
    express .provider .power .user [.«修订»] { alternatives := [.«法规变化», .«维护网络环境保护消费者或优化服务所需»] },
    express .provider .duty .user [.«页面公示提示站内信推送或预留方式通知»] { required := [.«修订»] }]

-- 拒绝 · 不同意变更时，用户可生效前联系反馈
def paragraph_1520 : Clause :=
  clause 1520 "2.4@1520" "55434a63f86ccfbb" [
    express .user .permission .provider [.«生效前联系反馈»] { required := [.«不同意变更»] },
    express .provider .power .user [.«酌情调整»] { required := [.«采纳反馈»] },
    express .user .permission .provider [.«自生效日起停用»] { required := [.«仍不同意已生效变更»] },
    express .user .effect .provider [.«变更不生效»] { required := [.«仍不同意已生效变更», .«自生效日起停用»] },
    express .user .effect .provider [.«视为同意变更»] { required := [.«生效后继续使用»] }] (sources := [1387])

-- 许可 · 用户可个人不可转让非排他使用客户端应用
def paragraph_1699 : Clause :=
  clause 1699 "3.1.1" "ac77e298fe03d39a" [
    express .user .permission .provider [.«个人不可转让非排他使用客户端应用»],
    express .provider .effort .user [.«开发新服务且不时更新»]]

-- 升级 · 安全及功能一致需要时，平台有权更新或改变限制功能
def paragraph_1830 : Clause :=
  clause 1830 "3.1.1@1830" "541e0853944efd95" [
    express .provider .power .user [.«更新或改变限制功能»] { required := [.«安全及功能一致需要»] },
    express .provider .noDuty .user [.«特别通知»] { required := [.«安全及功能一致需要»] },
    express .user .permission .provider [.«取得相应授权»]
      { required := [.«新功能服务»],
        excluded := [.«独立协议»] },
    express .parties .effect .provider [.«可适用本协议»]
      { required := [.«新功能服务»],
        excluded := [.«独立协议»] },
    express .provider .possibility .user [.«旧版不可用»] { required := [.«新版发布»] },
    express .provider .disclaimer .user [.«旧版可用保证»] { required := [.«新版发布»] },
    express .user .advice .provider [.«及时核对下载新版»]] (sources := [1699])

-- 限制 · 商业运营目的时，用户不得安装使用运行产品
def paragraph_1997 : Clause :=
  clause 1997 "3.1.2" "206f1dd7d9edfed6" [
    express .user .ban .provider [.«安装使用运行产品»] { required := [.«商业运营目的»] },
    express .user .ban .provider [.«复制修改挂接或衍生处理软件内存及交互数据含非授权接入»]]

-- 保留 · 平台对应的效果为保留未明示授权权利
def paragraph_2169 : Clause :=
  clause 2169 "3.1.3" "e3d078a3535fa85d" [
    express .provider .effect .user [.«保留未明示授权权利»],
    express .user .duty .provider [.«另获书面许可»] { required := [.«行使未明示权利»] },
    express .provider .effect .user [.«不行使不视为放弃»]]

-- 平台 · 获授权系统及终端时，用户可使用许可软件
def paragraph_2262 : Clause :=
  clause 2262 "@2262" "7c82bc489b2fec45" [
    express .user .permission .provider [.«使用许可软件»] { required := [.«获授权系统及终端»] },
    express .user .ban .provider [.«在未授权系统或终端使用»],
    express .provider .disclaimer .user [.«保证正常使用»]
      { alternatives := [.«装其他终端», .«从未授权第三方取软件或相似程序», .«授权环境外安装使用»] },
    express .user .possibility .provider [.«软硬件损害»]
      { alternatives := [.«装其他终端», .«从未授权第三方取软件或相似程序», .«授权环境外安装使用»] }]

-- 冒名 · 匿名冒名等有害信息时，用户被建议审慎判断信息来源
def paragraph_2409 : Clause :=
  clause 2409 "@2409" "6cb6dab767f480e5" [
    express .user .advice .provider [.«审慎判断信息来源»] { required := [.«匿名冒名等有害信息»] },
    express .provider .disclaimer .user [.«匿名冒名等信息法律责任»],
    express .user .duty .provider [.«在官网或授权渠道取得产品»]]

-- 自动化 · 第三方智能体或自动化程序，排除事先明确书面许可时，第三方不得访问调用操作产品服务
def paragraph_2550 : Clause :=
  clause 2550 "@2550" "9958eaa173a1998a" [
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
      { required := [.«漠视并违反前述要求»] }]
    (needs := ["平台协议及规则"])

-- 卸载 · 不再需要软件或需安装新版时，用户可自行卸载
def paragraph_2933 : Clause :=
  clause 2933 "@2933" "8c0527b25c16ee85" [
    express .user .permission .provider [.«自行卸载»] { alternatives := [.«不再需要软件», .«需安装新版»] },
    express .user .advice .provider [.«反馈卸载原因»] { required := [.«愿帮助改进»] }]

-- 资格 · 用户应使用前具相应民事能力、保证非受限对象且未直接间接资助供应
def paragraph_3018 : Clause :=
  clause 3018 "4.1.1" "0f611d09dc8feb06" [
    express .user .duty .provider [.«使用前具相应民事能力», .«保证非受限对象且未直接间接资助供应»],
    express .user .liability .provider [.«依法承担相应后果»] { excluded := [.«具相应民事能力»] },
    express .guardian .liability .provider [.«依法承担相应后果»] { excluded := [.«具相应民事能力»] },
    express .user .duty .provider [.«停止使用»] { alternatives := [.«属受限对象», .«直接间接资助供应受限对象»] },
    express .user .possibility .provider [.«无法注册使用»]
      { alternatives := [.«属受限对象», .«直接间接资助供应受限对象»] }]

-- 游客 · 适用游客版本且游客模式时，平台对应的效果为随机临时无密固定设备账号功能部分或全部
def paragraph_3251 : Clause :=
  clause 3251 "4.1.2" "714a775a3d6f7863" [
    express .provider .effect .user [.«随机临时无密固定设备账号功能部分或全部»] { required := [.«适用游客版本», .«游客模式»] },
    express .user .effect .provider [.«无法跨设备登录»] { required := [.«游客模式»] },
    express .user .possibility .provider [.«丢失付费充值记录和衍生品»]
      { required := [.«游客模式»],
        alternatives := [.«设备刷机», .«深度清理», .«其他特殊情况»] },
    express .user .duty .provider [.«谨慎使用保安全及时注册密码登录»] { required := [.«游客模式»] },
    express .provider .disclaimer .user [.«游客账号丢失损失赔偿»] { required := [.«游客账号丢失»] }]

-- 账号 · 部分服务时，用户可能需要注册或第三方授权取得账号
def paragraph_3465 : Clause :=
  clause 3465 "4.1.3" "44a1ad838d8e8c22" [
    express .user .possibility .provider [.«需要注册或第三方授权取得账号»] { required := [.«部分服务»] },
    express .user .duty .provider [.«阅读并遵守账号协议»]
      { alternatives := [.«申请注册», .«使用账号», .«登录账号»] }]
    (needs := ["UC账号服务协议@AUG"])

-- 浏览 · 平台对应的效果为以中立工具链接外部网页内容
def paragraph_3572 : Clause :=
  clause 3572 "4.2.1" "39724911cb65eb66" [
    express .provider .effect .user [.«以中立工具链接外部网页内容»]]

-- 搜索 · 平台对应的效果为与第三方按关键词等展示收录结果
def paragraph_3697 : Clause :=
  clause 3697 "4.2.2" "ef38d33ffbf10709" [
    express .provider .effect .user [.«与第三方按关键词等展示收录结果»],
    express .provider .effect .user [.«第三方制作且自动触发非认可»]
      { required := [.«搜索链接»],
        excluded := [.«特别声明»] },
    express .provider .disclaimer .user [.«第三方网页安全正确及时性»]
      { required := [.«搜索链接»],
        excluded := [.«特别声明»] }]

-- 存储 · 用户可上传发布传输或存储内容
def paragraph_3929 : Clause :=
  clause 3929 "4.3.1" "b5578311d74af2df" [
    express .user .permission .provider [.«上传发布传输或存储内容»],
    express .user .liability .provider [.«所供内容法律责任»],
    express .provider .liability .user [.«法定责任»] { required := [.«法律明定»] }]

-- 互动 · 用户可关注评论私信赠礼及公开或部分公开发布
def paragraph_4097 : Clause :=
  clause 4097 "4.3.2" "b337922e13e9e0ee" [
    express .user .permission .provider [.«关注评论私信赠礼及公开或部分公开发布»],
    express .user .duty .provider [.«确保信息合法合约»] { required := [.«发布信息»] }]

-- 审查 · 平台有权预筛审阅标记过滤修改拒绝删除内容
def paragraph_4256 : Clause :=
  clause 4256 "@4256" "d5697547dafffa62" [
    express .provider .power .user [.«预筛审阅标记过滤修改拒绝删除内容»],
    express .provider .possibility .user [.«提供过滤提醒扫描和搜索优化工具»]]

-- 风险 · 用户可能因网络他人和恶意程序等影响正常使用
def paragraph_4445 : Clause :=
  clause 4445 "@4445" "20da9d1fd6f842d4" [
    express .user .possibility .provider [.«因网络他人和恶意程序等影响正常使用»],
    express .provider .effort .user [.«确保安全有效准确可靠»],
    express .provider .disclaimer .user [.«安全有效准确可靠保证»] { excluded := [.«法规明定»] },
    express .user .duty .provider [.«加强信息与密码保护并谨慎识别»]]

-- 充值 · 用户可经第三方支付取得虚拟币、兑换指定产品服务
def paragraph_4751 : Clause :=
  clause 4751 "4.5.1" "6445024b7bf7c7cd" [
    express .user .permission .provider [.«经第三方支付取得虚拟币», .«兑换指定产品服务»],
    express .user .ban .provider [.«在对应服务外使用虚拟币», .«将虚拟币兑换人民币»],
    express .user .advice .provider [.«按需购币»],
    express .provider .effect .user [.«不提供人民币回兑»]
      { excluded := [.«法规另定»] }]
    (needs := ["具体虚拟币使用范围", "U币充值协议@AUL"])

-- 付费 · 平台对应的效果为含小说及网盘会员
def paragraph_4931 : Clause :=
  clause 4931 "4.5.2" "5ece761bf7ef544b" [
    express .provider .effect .user [.«含小说及网盘会员»],
    express .user .advice .provider [.«按费用期限权益及需要购买»],
    express .user .permission .provider [.«咨询客服»],
    express .provider .duty .user [.«即时提供付费服务»] { required := [.«完成付费»] },
    express .provider .effect .user [.«不提供退费»]
      { required := [.«完成付费»],
        excluded := [.«法规另定»] }]
    (needs := ["网盘会员使用条款@AUV"])

-- 提现 · 参加营销活动或小游戏时，用户可能获得可提现奖励
def paragraph_5099 : Clause :=
  clause 5099 "4.5.3" "9a81ee3cee232d61" [
    express .user .possibility .provider [.«获得可提现奖励»] { required := [.«参加营销活动或小游戏»] },
    express .user .duty .provider [.«承诺遵守活动和提现规则»]
      { required := [.«奖励提现»] }]
    (needs := ["UC活动通用总则@AUK", "具体活动和提现规则"])

-- 营销 · 用户对应的效果为同意各种渠道及上传内容内投放和接收促销
def paragraph_5206 : Clause :=
  clause 5206 "@5206" "c2aaeda78ceabc9d" [
    express .user .effect .provider [.«同意各种渠道及上传内容内投放和接收促销»],
    express .user .permission .provider [.«短信退订», .«在设置关闭程序化广告推送»] { required := [.«不愿接收»] },
    express .provider .effect .user [.«广告数量不变相关性降低»]
      { required := [.«关闭程序化广告推送»] }]
    (needs := ["UC浏览器基本功能隐私政策@AUP"])

-- 判断 · 平台应依法履行广告推广义务
def paragraph_5456 : Clause :=
  clause 5456 "@5456" "6554377456165e39" [
    express .provider .duty .user [.«依法履行广告推广义务»],
    express .user .duty .provider [.«审慎判断广告真实可靠»],
    express .user .liability .provider [.«自身判断责任»],
    express .user .liability .provider [.«因广告交易或损害损失»] { excluded := [.«法规明定»] }]

-- 对话 · 平台对应的效果为主要面向成年人并依托通义千问等从输入生成回复
def paragraph_5580 : Clause :=
  clause 5580 "4.7.1" "4db6976b4f527c24" [
    express .provider .effect .user [.«主要面向成年人并依托通义千问等从输入生成回复»]]

-- 概要 · AI对话模型与算法概况
def paragraph_5726 : Clause :=
  clause 5726 "4.7.2" "f789e9a7a06e174b" [] (reason := "AI对话模型与算法概况")

-- 了解 · 用户被建议了解模型及算法机理
def paragraph_5752 : Clause :=
  clause 5752 "4.7.2@5752" "a9037e90c56ff330" [
    express .user .advice .provider [.«了解模型及算法机理»]]

-- 名称 · 达摩院交互式多能型合成算法
def paragraph_5787 : Clause :=
  clause 5787 "@5787" "112ee9d0a38b1c05" [] (reason := "达摩院交互式多能型合成算法")

-- 原理 · 预训练理解指令并支持文字代码及多模态任务
def paragraph_5806 : Clause :=
  clause 5806 "@5806" "8f0d8dd9e25df862" [] (reason := "预训练理解指令并支持文字代码及多模态任务")

-- 输入 · 用户可提供文字代码媒体或文档输入
def paragraph_6045 : Clause :=
  clause 6045 "1)" "e76174522d7a5a6d" [
    express .user .permission .provider [.«提供文字代码媒体或文档输入»]]

-- 过滤 · 排除输入安全筛选通过时，平台对应的效果为不生成且返回安全兜底结果
def paragraph_6095 : Clause :=
  clause 6095 "2)" "4343e081a7cfcbe2" [
    express .provider .effect .user [.«不生成且返回安全兜底结果»] { excluded := [.«输入安全筛选通过»] }]

-- 生成 · 输入安全筛选通过时，平台对应的效果为按指令生成相应模态数据
def paragraph_6144 : Clause :=
  clause 6144 "3)" "6d3549a3e8ac19d7" [
    express .provider .effect .user [.«按指令生成相应模态数据»]
      { required := [.«输入安全筛选通过»] }] (sources := [6095])

-- 输出 · 输入安全筛选通过且输出安全筛选通过时，平台对应的效果为返回结果
def paragraph_6209 : Clause :=
  clause 6209 "4)" "bb323024c927904d" [
    express .provider .effect .user [.«返回结果»]
      { required := [.«输入安全筛选通过», .«输出安全筛选通过»] }] (sources := [6144])

-- 后处理 · 已有输出时，平台可能按需后处理输出
def paragraph_6242 : Clause :=
  clause 6242 "5)" "5b6140f451e8db41" [
    express .provider .possibility .user [.«按需后处理输出»] { required := [.«已有输出»] }] (sources := [6209])

-- 交互 · 继续交互时，平台对应的效果为下一轮回到输入
def paragraph_6318 : Clause :=
  clause 6318 "6)" "f46cadf945f0fbf8" [
    express .provider .effect .user [.«下一轮回到输入»] { required := [.«继续交互»] }] (sources := [6045])

-- 场景 · 创作翻译多媒体合成和文档
def paragraph_6338 : Clause :=
  clause 6338 "6)@6338" "9eab9261f5c17298" [] (reason := "创作翻译多媒体合成和文档")

-- 意图 · 多模态任务和知识获取目标
def paragraph_6385 : Clause :=
  clause 6385 "6)@6385" "c33566722ebfe2d3" [] (reason := "多模态任务和知识获取目标")

-- 备案 · 算法备案索引
def paragraph_6580 : Clause :=
  clause 6580 "6)@6580" "a168c0a4e2e0bb57" [] (needs := ["算法备案公示"]) (reason := "算法备案索引")

-- 模型 · 通义千问大模型
def paragraph_6620 : Clause :=
  clause 6620 "@6620" "f56347ea5b0f4128" [] (reason := "通义千问大模型")

-- 单位 · 阿里巴巴达摩院杭州公司备案
def paragraph_6633 : Clause :=
  clause 6633 "@6633" "4c4498248c3a3fb6" [] (reason := "阿里巴巴达摩院杭州公司备案")

-- 编号 · 模型备案索引
def paragraph_6656 : Clause :=
  clause 6656 "@6656" "901d1fb7805e6413" [] (needs := ["模型备案公示"]) (reason := "模型备案索引")

-- 限制 · 平台尽力改进准确可靠安全可信
def paragraph_6696 : Clause :=
  clause 6696 "4.7.3" "6d2d9eafaa5c3838" [
    express .provider .effort .user [.«改进准确可靠安全可信»],
    express .provider .possibility .user [.«不能完全保证合法真实准确完整»] { required := [.«已尽合理努力»] },
    express .user .ban .provider [.«以涉人输出作可能有法律或实质影响的决定»],
    express .provider .effect .user [.«不可替代专业人士且仅供参考»],
    express .user .liability .provider [.«据输出判断和操作后果»],
    express .user .advice .provider [.«审慎理性对待»]]

-- 用途 · 用户可个人学习研究欣赏日常生活娱乐使用AI
def paragraph_6961 : Clause :=
  clause 6961 "4.7.4" "581a5fc34e2fe23f" [
    express .user .permission .provider [.«个人学习研究欣赏日常生活娱乐使用AI»],
    express .user .ban .provider [.«将AI服务及输出用于商业化»] { excluded := [.«UC公司允许»] }]

-- 检索 · AI对话且识别搜索意图时，平台对应的效果为自动检索公开来源并整合回复、显示参考来源及内容、不表示认可来源与回复
def paragraph_7046 : Clause :=
  clause 7046 "4.7.5" "8f92743666da92ae" [
    express .provider .effect .user [.«自动检索公开来源并整合回复», .«显示参考来源及内容», .«不表示认可来源与回复»]
      { required := [.«AI对话», .«识别搜索意图»] },
    express .provider .possibility .user [.«标来源仍有错误»] { required := [.«AI对话»] }]

-- 禁止 · 用户不得利用AI制作复制发布传播禁止信息或假新闻、利用AI从事危害公共利益等违法活动
def paragraph_7297 : Clause :=
  clause 7297 "4.7.6" "5ba96eeaf7ac3dda" [
    express .user .ban .provider [.«利用AI制作复制发布传播禁止信息或假新闻», .«利用AI从事危害公共利益等违法活动»]]

-- 标识 · 平台自身AI功能生成时，平台应在交互界面显著提示AI生成
def paragraph_7429 : Clause :=
  clause 7429 "4.7.7" "0db43cef1d972223" [
    express .provider .duty .user [.«在交互界面显著提示AI生成»] { required := [.«平台自身AI功能生成»] },
    express .user .duty .provider [.«主动如实声明是否含AI生成信息»] { required := [.«上传内容»] },
    express .provider .effect .user [.«提供必要标识功能»],
    express .provider .power .user [.«标含或疑似含AI»]
      { required := [.«发布内容»],
        alternatives := [.«用户声明», .«技术核验»] },
    express .provider .possibility .user [.«在文件元数据嵌入传播信息»]
      { required := [.«发布内容»],
        alternatives := [.«用户声明», .«技术核验»] },
    express .user .liability .provider [.«生成和上传发布全部法律责任»],
    express .user .liability .provider [.«相应法律责任»]
      { required := [.«造成损失»],
        alternatives := [.«未如实声明», .«恶意篡改或删除AI标识»] }]

-- 非承诺 · AI生成输出时，平台对应的效果为不构成真实意思或有约束力要约承诺
def paragraph_7852 : Clause :=
  clause 7852 "@7852" "5c9c6556d24b60e3" [
    express .provider .effect .user [.«不构成真实意思或有约束力要约承诺»] { required := [.«AI生成输出»] },
    express .provider .possibility .user [.«输出虚构或错误»] { required := [.«AI生成输出»] },
    express .provider .effect .user [.«不履行非真实承诺»] { required := [.«AI自动非真实承诺»] },
    express .provider .disclaimer .user [.«依赖非官方信息问题»] { required := [.«依赖AI非真实承诺»] }]

-- 输出 · AI生成输出且存在相关权益时，用户对应的效果为与公司之间输出权益归用户
def paragraph_8097 : Clause :=
  clause 8097 "4.7.9" "6c7276a655b70aa3" [
    express .user .effect .provider [.«与公司之间输出权益归用户»] { required := [.«AI生成输出», .«存在相关权益»] }]

-- 衍生 · 属服务衍生物，排除另有公告时，用户对应的效果为对含积分赠券下载等服务衍生物无所有权
def paragraph_8165 : Clause :=
  clause 8165 "4.8.1" "b73bfa6e7d3fb79f" [
    express .user .effect .provider [.«对含积分赠券下载等服务衍生物无所有权»]
      { required := [.«属服务衍生物»],
        excluded := [.«另有公告»] },
    express .user .permission .provider [.«依规则使用衍生物»] { required := [.«属服务衍生物»] },
    express .provider .liability .user [.«法定责任»] { required := [.«法律明定»] },
    express .user .ban .provider [.«利用服务及衍生物非法牟利或侵权», .«以非法手段盗用账号积分等»],
    express .provider .effect .user [.«不跨模块活动和特版累积»]
      { excluded := [.«特别说明»] }]
    (needs := ["活动规则@AUK", "浏览器规则"])

-- 另规 · 平台可能公示单项条款
def paragraph_8532 : Clause :=
  clause 8532 "4.8.2" "5ff4f01c7e302069" [
    express .provider .possibility .user [.«公示单项条款»],
    express .user .duty .provider [.«关注遵守适用条款»]
      { required := [.«使用相关模块»] }]
    (needs := ["UC网盘服务协议@AUW", "UC小说等独立规则"])

-- 适配 · 平台可能系统和版本不同服务有别
def paragraph_8632 : Clause :=
  clause 8632 "4.8.3" "bcaf755b528fe7d9" [
    express .provider .possibility .user [.«系统和版本不同服务有别»],
    express .user .duty .provider [.«选择匹配终端版本»],
    express .provider .priority .user [.«服务效果»] (takesPriority := ["实际版本所供"])] (needs := ["实际版本所供"])

-- 外部 · 平台可能由第三方系统支持并提供结果
def paragraph_8801 : Clause :=
  clause 8801 "@8801" "6be2aa6ff920743f" [
    express .provider .possibility .user [.«由第三方系统支持并提供结果»]]

-- 风险 · 平台声明免于承担外部服务安全准确有效保证、外部争议和损害责任
def paragraph_8877 : Clause :=
  clause 8877 "@8877" "10aaefa44f31bbdb" [
    express .provider .disclaimer .user [.«外部服务安全准确有效保证», .«外部争议和损害责任»],
    express .user .duty .provider [.«自行判断第三方软件»],
    express .user .liability .provider [.«使用第三方资源风险»]]

-- 责任 · 使用第三方产品服务时，用户应同时遵守第三方用户协议
def paragraph_9021 : Clause :=
  clause 9021 "@9021" "f012e314f4242445" [
    express .user .duty .provider [.«同时遵守第三方用户协议»] { required := [.«使用第三方产品服务»] },
    express .provider .liability .user [.«法律约定范围内各自责任»] { required := [.«第三方争议»] },
    express .external .liability .provider [.«法律约定范围内各自责任»]
      { required := [.«第三方争议»] }]
    (needs := ["第三方用户协议"])

-- 基础 · 平台应依法履行基础保障
def paragraph_9119 : Clause :=
  clause 9119 "@9119" "20d15882c1c94a45" [
    express .provider .duty .user [.«依法履行基础保障»]]

-- 不可抗力 · 不可抗力致未满足要求时，平台声明免于承担中断删除存储失败瑕疵延后等违约责任
def paragraph_9209 : Clause :=
  clause 9209 "5.2(1)" "74bd4a708f33d123" [
    express .provider .disclaimer .user [.«中断删除存储失败瑕疵延后等违约责任»]
      { required := [.«不可抗力致未满足要求»] }] (sources := [9119])

-- 外因 · 公共服务或第三人原因致未满足要求时，平台声明免于承担中断删除存储失败瑕疵延后等违约责任
def paragraph_9247 : Clause :=
  clause 9247 "5.2(2)" "619d88288a7a180f" [
    express .provider .disclaimer .user [.«中断删除存储失败瑕疵延后等违约责任»]
      { required := [.«公共服务或第三人原因致未满足要求»] }] (sources := [9119])

-- 维护 · 已尽善意管理且设备系统维护故障或安全因素致未满足要求时，平台声明免于承担中断删除存储失败瑕疵延后等违约责任
def paragraph_9299 : Clause :=
  clause 9299 "5.2(3)" "75b30b79a3e84481" [
    express .provider .disclaimer .user [.«中断删除存储失败瑕疵延后等违约责任»]
      { required := [.«已尽善意管理», .«设备系统维护故障或安全因素致未满足要求»] }] (sources := [9119])

-- 内容 · 平台声明免于承担信息准确真实可用安全完整正当性责任
def paragraph_9364 : Clause :=
  clause 9364 "@9364" "7b18c28a34eff617" [
    express .provider .disclaimer .user [.«信息准确真实可用安全完整正当性责任»],
    express .user .possibility .provider [.«接触不正确不适内容»]]

-- 背书 · 平台对应的效果为无背书推荐观点
def paragraph_9478 : Clause :=
  clause 9478 "@9478" "7d350f8e28be2241" [
    express .provider .effect .user [.«无背书推荐观点»],
    express .provider .disclaimer .user [.«内容错误及所致损失法外责任»],
    express .user .liability .provider [.«使用内容信息风险»],
    express .user .advice .provider [.«谨慎判断涉财产密码推广信息»],
    express .provider .disclaimer .user [.«轻信所致各类损失责任»] { excluded := [.«法律明定»] },
    express .provider .liability .user [.«法定责任»] { required := [.«法律明定»] }]

-- 检修 · 平台可能定期或不定期维护检修
def paragraph_9736 : Clause :=
  clause 9736 "@9736" "e3a40cdaf97cb6a5" [
    express .provider .possibility .user [.«定期或不定期维护检修»],
    express .provider .disclaimer .user [.«短期不能使用责任»] { required := [.«维护等致短期不能正常使用»] },
    express .provider .effort .user [.«事前通知»] { required := [.«维护等影响付费服务»] }]

-- 处理 · 平台有权处理违规违法内容
def paragraph_9838 : Clause :=
  clause 9838 "@9838" "7356ef1c7ef90865" [
    express .provider .power .user [.«处理违规违法内容»],
    express .provider .noDuty .user [.«处理违规违法内容»],
    express .provider .disclaimer .user [.«及时发现处理保证»]]

-- 免责 · 平台声明免于承担包括适销性用途适用性在内明示暗示担保条件
def paragraph_9915 : Clause :=
  clause 9915 "@9915" "f386f7563dce1a44" [
    express .provider .disclaimer .user [.«包括适销性用途适用性在内明示暗示担保条件»]]

-- 调整 · 整体运营需要或其他经营决策时，平台有权修改中断中止终止服务
def paragraph_9985 : Clause :=
  clause 9985 "@9985" "c96389623519fdb6" [
    express .provider .power .user [.«修改中断中止终止服务»] { alternatives := [.«整体运营需要», .«其他经营决策»] },
    express .provider .disclaimer .user [.«运营决策调整责任和赔偿»]
      { required := [.«依经营决策调整服务»],
        excluded := [.«法律另定»] },
    express .provider .duty .user [.«合理提醒»]
      { required := [.«付费功能或服务»],
        alternatives := [.«修改服务», .«终止服务»] },
    express .user .effect .provider [.«使用权在合法期限后立即终止»] { required := [.«已取消免费服务»] }]

-- 账号 · 排除UC公司过错时，用户承担的责任为账号含游客号全部行为结果
def paragraph_10167 : Clause :=
  clause 10167 "@10167" "17778c1940e16da6" [
    express .user .liability .provider [.«账号含游客号全部行为结果»] { excluded := [.«UC公司过错»] },
    express .user .advice .provider [.«立即通知并授权同步给相关经营主体»]
      { alternatives := [.«未经授权登录», .«其他可能遭窃遗失»] },
    express .provider .effect .user [.«处理需合理时间»],
    express .provider .possibility .user [.«采取行动仍不能阻止后果»],
    express .provider .disclaimer .user [.«采取行动未能防损责任»]
      { required := [.«应请求采取行动»],
        excluded := [.«UC公司法定过错»] }]

-- 完整 · 排除公司书面许可时，用户或第三人不得反向工程改变原状或干预接入、改动源页或妨碍展示
def paragraph_10432 : Clause :=
  clause 10432 "6.2.1" "87a1580e15564661" [
    express .userOrThird .ban .provider [.«反向工程改变原状或干预接入», .«改动源页或妨碍展示»]
      { excluded := [.«公司书面许可»] }]

-- 数据 · 模拟和信息数据限制均含书面许可条件
def paragraph_10642 : Clause :=
  clause 10642 "6.2.2" "1c0f2b3d259af7b3" [] (reason := "模拟和信息数据限制均含书面许可条件")

-- 模仿 · 排除公司书面许可时，用户或第三人不得模仿外观功能
def paragraph_10690 : Clause :=
  clause 10690 "6.2.2(1)" "8b783f835282cd99" [
    express .userOrThird .ban .provider [.«模仿外观功能»]
      { excluded := [.«公司书面许可»] }] (sources := [10642])

-- 权管 · 排除公司书面许可时，用户或第三人不得直接间接盗取内容、删改权利管理信息
def paragraph_10729 : Clause :=
  clause 10729 "6.2.2(2)" "cd2043742ab78886" [
    express .userOrThird .ban .provider [.«直接间接盗取内容», .«删改权利管理信息»]
      { excluded := [.«公司书面许可»] }] (sources := [10642])

-- 自动化 · 排除公司书面许可时，用户或第三人不得自动化接入服务或收集处理内容
def paragraph_10858 : Clause :=
  clause 10858 "6.2.2(3)" "3361e0f299c51013" [
    express .userOrThird .ban .provider [.«自动化接入服务或收集处理内容»]
      { excluded := [.«公司书面许可»] }] (sources := [10642])

-- 干扰 · 排除公司书面许可时，用户或第三人不得以识别方法不利影响流量阅读
def paragraph_10935 : Clause :=
  clause 10935 "6.2.2(4)" "7b819cb80c47390f" [
    express .userOrThird .ban .provider [.«以识别方法不利影响流量阅读»]
      { excluded := [.«公司书面许可»] } (ways := [.direct, .assist])] (sources := [10642])

-- 行为 · 排除公司书面许可时，用户或第三人不得抓取统计分析用户及运营行为、向第三人公示提供泄露数据
def paragraph_11013 : Clause :=
  clause 11013 "6.2.2(5)" "b2cf97500d036fc1" [
    express .userOrThird .ban .provider [.«抓取统计分析用户及运营行为», .«向第三人公示提供泄露数据»]
      { excluded := [.«公司书面许可»] }] (sources := [10642])

-- 安全 · 排除公司书面许可时，用户或第三人不得未获许可用数据访问系统或改变存储信息、擅测安全或规避安全功能、故意传播恶意程序或干扰服务
def paragraph_11077 : Clause :=
  clause 11077 "6.2.3" "72139724052a4979" [
    express .userOrThird .ban .provider [.«未获许可用数据访问系统或改变存储信息», .«擅测安全或规避安全功能», .«故意传播恶意程序或干扰服务»]
      { excluded := [.«公司书面许可»] }]

-- 目的 · 超出目的使用限制均含书面许可条件
def paragraph_11325 : Clause :=
  clause 11325 "6.2.4" "c75243d312f5f993" [] (reason := "超出目的使用限制均含书面许可条件")

-- 转用 · 排除公司书面许可时，用户或第三人不得出售出租出借散布转移转授权服务软件链接或获利
def paragraph_11378 : Clause :=
  clause 11378 "6.2.4(1)" "0c2b66b39301f9b0" [
    express .userOrThird .ban .provider [.«出售出租出借散布转移转授权服务软件链接或获利»]
      { excluded := [.«公司书面许可»] }] (sources := [11325])

-- 商业 · 排除公司书面许可时，用户或第三人不得商业使用或为第三方利益使用
def paragraph_11452 : Clause :=
  clause 11452 "6.2.4(2)" "8b130e157f966770" [
    express .userOrThird .ban .provider [.«商业使用或为第三方利益使用»]
      { excluded := [.«公司书面许可»] }] (sources := [11325])

-- 违法 · 排除公司书面许可时，用户或第三人不得参与非法或可能非法活动交易
def paragraph_11484 : Clause :=
  clause 11484 "6.2.4(3)" "1c6f7c39cd737213" [
    express .userOrThird .ban .provider [.«参与非法或可能非法活动交易»] { excluded := [.«公司书面许可»] },
    express .provider .power .user [.«认定适用规则和行为并据此处理»]] (sources := [11325])

-- 赌博 · 排除公司书面许可时，用户或第三人不得赌博提供赌博数据或诱赌
def paragraph_11562 : Clause :=
  clause 11562 "6.2.4(4)" "15f12dae20e956d2" [
    express .userOrThird .ban .provider [.«赌博提供赌博数据或诱赌»]
      { excluded := [.«公司书面许可»] }] (sources := [11325])

-- 信息 · 用户应遵法合德含云盘内容
def paragraph_11604 : Clause :=
  clause 11604 "@11604" "22e59764f5292943" [
    express .user .duty .provider [.«遵法合德含云盘内容»],
    express .user .ban .provider [.«损害公共国家及他人权益»],
    express .provider .power .user [.«立即处置»] { required := [.«信息违规»] }]

-- 违法 · 制作复制发布限制与上段传播承诺并读
def paragraph_11766 : Clause :=
  clause 11766 "6.3.1" "0b8a477f08e74468" [] (sources := [11604]) (reason := "制作复制发布限制与上段传播承诺并读")

-- 原则 · 用户不得反宪法原则信息
def paragraph_11801 : Clause :=
  clause 11801 "6.3.1(1)" "d747dd110cef76e3" [
    express .user .ban .provider [.«反宪法原则信息»] (ways := [.make, .copy, .publish, .distribute])] (sources := [11604, 11766])

-- 国安 · 用户不得危害国安泄密颠覆破坏统一信息
def paragraph_11819 : Clause :=
  clause 11819 "6.3.1(2)" "92d5c5d87e3c3e9d" [
    express .user .ban .provider [.«危害国安泄密颠覆破坏统一信息»] (ways := [.make, .copy, .publish, .distribute])] (sources := [11604, 11766])

-- 国家 · 用户不得损害国家荣誉利益信息
def paragraph_11852 : Clause :=
  clause 11852 "6.3.1(3)" "13762073f8388271" [
    express .user .ban .provider [.«损害国家荣誉利益信息»] (ways := [.make, .copy, .publish, .distribute])] (sources := [11604, 11766])

-- 英烈 · 用户不得歪曲英烈事迹或侵害英烈权益信息
def paragraph_11867 : Clause :=
  clause 11867 "6.3.1(4)" "f23666ea154a55d2" [
    express .user .ban .provider [.«歪曲英烈事迹或侵害英烈权益信息»] (ways := [.make, .copy, .publish, .distribute])] (sources := [11604, 11766])

-- 恐怖 · 用户不得宣扬煽动恐怖极端信息
def paragraph_11924 : Clause :=
  clause 11924 "6.3.1(5)" "e6d466d6ddb5e511" [
    express .user .ban .provider [.«宣扬煽动恐怖极端信息»] (ways := [.make, .copy, .publish, .distribute])] (sources := [11604, 11766])

-- 民族 · 用户不得民族仇恨歧视破坏团结信息
def paragraph_11958 : Clause :=
  clause 11958 "6.3.1(6)" "a9743cdea32f539c" [
    express .user .ban .provider [.«民族仇恨歧视破坏团结信息»] (ways := [.make, .copy, .publish, .distribute])] (sources := [11604, 11766])

-- 宗教 · 用户不得破坏宗教政策或传教培训讲道转链组织活动募捐等、邪教迷信信息
def paragraph_11982 : Clause :=
  clause 11982 "6.3.1(7)" "c09fc8edb189457d" [
    express .user .ban .provider [.«破坏宗教政策或传教培训讲道转链组织活动募捐等», .«邪教迷信信息»] (ways := [.make, .copy, .publish, .distribute])] (sources := [11604, 11766])

-- 谣言 · 用户不得谣言扰乱经济社会秩序信息
def paragraph_12097 : Clause :=
  clause 12097 "6.3.1(8)" "646b4b8fc602824a" [
    express .user .ban .provider [.«谣言扰乱经济社会秩序信息»] (ways := [.make, .copy, .publish, .distribute])] (sources := [11604, 11766])

-- 暴力 · 用户不得淫秽色情赌博暴力凶杀恐怖教唆犯罪信息
def paragraph_12119 : Clause :=
  clause 12119 "6.3.1(9)" "f148a0bbece884da" [
    express .user .ban .provider [.«淫秽色情赌博暴力凶杀恐怖教唆犯罪信息»] (ways := [.make, .copy, .publish, .distribute])] (sources := [11604, 11766])

-- 人格 · 用户不得侮辱诽谤侵害名誉隐私等信息
def paragraph_12150 : Clause :=
  clause 12150 "6.3.1(10)" "107d4b6263659bca" [
    express .user .ban .provider [.«侮辱诽谤侵害名誉隐私等信息»] (ways := [.make, .copy, .publish, .distribute])] (sources := [11604, 11766])

-- 其他 · 用户不得其他法律行政法规禁止内容
def paragraph_12182 : Clause :=
  clause 12182 "6.3.1(11)" "40ef558d6f7b395b" [
    express .user .ban .provider [.«其他法律行政法规禁止内容»] (ways := [.make, .copy, .publish, .distribute])] (sources := [11604, 11766])

-- 不良 · 制作复制发布限制与前文传播承诺并读
def paragraph_12202 : Clause :=
  clause 12202 "6.3.2" "b997ea6592ac4da5" [] (sources := [11604]) (reason := "制作复制发布限制与前文传播承诺并读")

-- 标题 · 用户不得标题夸张且与内容严重不符
def paragraph_12237 : Clause :=
  clause 12237 "6.3.2(1)" "198ea6634cdc2827" [
    express .user .ban .provider [.«标题夸张且与内容严重不符»] (ways := [.make, .copy, .publish, .distribute])] (sources := [11604, 12202])

-- 炒作 · 用户不得炒作绯闻丑闻劣迹
def paragraph_12259 : Clause :=
  clause 12259 "6.3.2(2)" "fd0cf6f9dcbe092c" [
    express .user .ban .provider [.«炒作绯闻丑闻劣迹»] (ways := [.make, .copy, .publish, .distribute])] (sources := [11604, 12202])

-- 灾难 · 用户不得不当评述灾难
def paragraph_12276 : Clause :=
  clause 12276 "6.3.2(3)" "989d42917844c663" [
    express .user .ban .provider [.«不当评述灾难»] (ways := [.make, .copy, .publish, .distribute])] (sources := [11604, 12202])

-- 暗示 · 用户不得性暗示挑逗等内容
def paragraph_12298 : Clause :=
  clause 12298 "6.3.2(4)" "48555c5707e345c8" [
    express .user .ban .provider [.«性暗示挑逗等内容»] (ways := [.make, .copy, .publish, .distribute])] (sources := [11604, 12202])

-- 惊悚 · 用户不得血腥惊悚残忍等致不适
def paragraph_12322 : Clause :=
  clause 12322 "6.3.2(5)" "910fcf6a14182df4" [
    express .user .ban .provider [.«血腥惊悚残忍等致不适»] (ways := [.make, .copy, .publish, .distribute])] (sources := [11604, 12202])

-- 歧视 · 用户不得煽动人群地域歧视
def paragraph_12345 : Clause :=
  clause 12345 "6.3.2(6)" "4cb3c3a236c90e29" [
    express .user .ban .provider [.«煽动人群地域歧视»] (ways := [.make, .copy, .publish, .distribute])] (sources := [11604, 12202])

-- 低俗 · 用户不得宣扬低俗庸俗媚俗
def paragraph_12363 : Clause :=
  clause 12363 "6.3.2(7)" "6d44571686f9050b" [
    express .user .ban .provider [.«宣扬低俗庸俗媚俗»] (ways := [.make, .copy, .publish, .distribute])] (sources := [11604, 12202])

-- 未成年 · 用户不得诱发未成年人模仿危险违德行为或不良嗜好
def paragraph_12381 : Clause :=
  clause 12381 "6.3.2(8)" "f23f48af36da92cc" [
    express .user .ban .provider [.«诱发未成年人模仿危险违德行为或不良嗜好»] (ways := [.make, .copy, .publish, .distribute])] (sources := [11604, 12202])

-- 其他 · 用户不得其他危害网络生态内容
def paragraph_12423 : Clause :=
  clause 12423 "6.3.2(9)" "83d1cb3a97ebfa6f" [
    express .user .ban .provider [.«其他危害网络生态内容»] (ways := [.make, .copy, .publish, .distribute])] (sources := [11604, 12202])

-- 平台 · 制作复制发布限制与前文传播承诺并读
def paragraph_12444 : Clause :=
  clause 12444 "6.3.3" "cd0e498d721518f3" [] (sources := [11604]) (reason := "制作复制发布限制与前文传播承诺并读")

-- 假冒 · 用户不得操控内容冒充平台传输
def paragraph_12483 : Clause :=
  clause 12483 "6.3.3(1)" "8bb136f2d2571e6a" [
    express .user .ban .provider [.«操控内容冒充平台传输»] (ways := [.make, .copy, .publish, .distribute])] (sources := [11604, 12444])

-- 权限 · 用户不得无权传输内容
def paragraph_12521 : Clause :=
  clause 12521 "6.3.3(2)" "ea3ff8df6dd06c75" [
    express .user .ban .provider [.«无权传输内容»] (ways := [.make, .copy, .publish, .distribute])] (sources := [11604, 12444])

-- 推销 · 用户不得未受邀或未经授权垃圾邮件广告宣传或商业通讯
def paragraph_12569 : Clause :=
  clause 12569 "6.3.3(3)" "198b31d48248a09f" [
    express .user .ban .provider [.«未受邀或未经授权垃圾邮件广告宣传或商业通讯»] (ways := [.make, .copy, .publish, .distribute])] (sources := [11604, 12444])

-- 个人 · 排除本人明确同意时，用户不得分享发布可识别个人资料
def paragraph_12610 : Clause :=
  clause 12610 "6.3.3(4)" "ec3d02af0b0e3118" [
    express .user .ban .provider [.«分享发布可识别个人资料»] { excluded := [.«本人明确同意»] },
    express .user .ban .provider [.«偷拍偷录侵权»] { excluded := [.«他人允许»] }] (sources := [11604, 12444])

-- 广告 · 用户不得商业广告招揽过度营销垃圾信息
def paragraph_12668 : Clause :=
  clause 12668 "6.3.3(5)" "2f06f6adab9f2e33" [
    express .user .ban .provider [.«商业广告招揽过度营销垃圾信息»] (ways := [.make, .copy, .publish, .distribute])] (sources := [11604, 12444])

-- 无义 · 用户不得无意义信息或字符绕审
def paragraph_12702 : Clause :=
  clause 12702 "6.3.3(6)" "6bd08909582d0e60" [
    express .user .ban .provider [.«无意义信息或字符绕审»] (ways := [.make, .copy, .publish, .distribute])] (sources := [11604, 12444])

-- 保护 · 用户不得侵未成年人权益或损其身心
def paragraph_12736 : Clause :=
  clause 12736 "6.3.3(7)" "66f9628816c1904b" [
    express .user .ban .provider [.«侵未成年人权益或损其身心»] (ways := [.make, .copy, .publish, .distribute])] (sources := [11604, 12444])

-- 危险 · 用户不得恐怖血腥高危自残及诱导危险违法内容
def paragraph_12764 : Clause :=
  clause 12764 "6.3.3(8)" "7a9f39243265bfbd" [
    express .user .ban .provider [.«恐怖血腥高危自残及诱导危险违法内容»] (ways := [.make, .copy, .publish, .distribute])] (sources := [11604, 12444])

-- 其他 · 用户不得其他违法违策违德扰运营侵权信息
def paragraph_12897 : Clause :=
  clause 12897 "6.3.3(9)" "5eca59a097c3d544" [
    express .user .ban .provider [.«其他违法违策违德扰运营侵权信息»] (ways := [.make, .copy, .publish, .distribute])] (sources := [11604, 12444])

-- 投诉 · 用户可依公示制度投诉举报违法有害信息等
def paragraph_12952 : Clause :=
  clause 12952 "6.3.4" "add14b0a31fbec10" [
    express .user .permission .provider [.«依公示制度投诉举报违法有害信息等»],
    express .provider .duty .user [.«及时受理和处理»] { required := [.«收到投诉举报»] },
    express .user .permission .provider [.«参照指引通知»] { required := [.«发现侵权»] },
    express .user .duty .provider [.«提供权利证据»] { required := [.«侵权投诉»] },
    express .provider .duty .user [.«依法及时处理»]
      { required := [.«收到侵权投诉»] }]
    (needs := ["UC侵权投诉指引@AUI"])

-- 参与 · 用户应参与前阅读理解具体活动规则
def paragraph_13172 : Clause :=
  clause 13172 "@13172" "3d3190e7ddcdfa2d" [
    express .user .duty .provider [.«参与前阅读理解具体活动规则»],
    express .user .effect .provider [.«视为读懂自愿受约束并同意总则»] { required := [.«参与活动»] },
    express .user .duty .provider [.«停止参与»]
      { alternatives := [.«不理解规则», .«不同意规则»] }]
    (needs := ["UC活动通用总则@AUK", "具体活动规则"])

-- 风控 · 不正当参与活动时，平台对应的效果为自动甄别剔除、不认可所获利益
def paragraph_13339 : Clause :=
  clause 13339 "@13339" "b49027b1769034df" [
    express .provider .effect .user [.«自动甄别剔除», .«不认可所获利益»] { required := [.«不正当参与活动»] },
    express .provider .power .user [.«独立分析认定违规»],
    express .provider .power .user [.«取消参与评奖获奖资格», .«追回已发奖励»] { required := [.«不正当参与活动»] }]

-- 涉诈 · 发现账号可能涉诈风险时，平台有权依法重验及依风险限改限功暂停关闭禁重注等
def paragraph_13526 : Clause :=
  clause 13526 "6.5(1)" "cb469601d0ccc279" [
    express .provider .power .user [.«依法重验及依风险限改限功暂停关闭禁重注等»] { required := [.«发现账号可能涉诈风险»] }]

-- 移送 · 发现涉诈违法犯罪线索或发现涉诈风险信息时，平台有权依风险移送有权部门
def paragraph_13649 : Clause :=
  clause 13649 "6.5(2)" "a6955b306c53197b" [
    express .provider .power .authority [.«依风险移送有权部门»]
      { alternatives := [.«发现涉诈违法犯罪线索», .«发现涉诈风险信息»] }]

-- 保护 · 平台应依政策收集存储使用披露保护信息
def paragraph_13744 : Clause :=
  clause 13744 "@13744" "bf6e68012982629c" [
    express .provider .duty .user [.«依政策收集存储使用披露保护信息»]] (needs := ["UC浏览器基本功能隐私政策@AUP"])

-- 未成年 · 未成年人应监护下合理使用避免沉迷
def paragraph_13819 : Clause :=
  clause 13819 "8.1" "07a18bead3c967d4" [
    express .minor .duty .provider [.«监护下合理使用避免沉迷»]]

-- 文明 · 未成年人应遵守青少年网络文明公约
def paragraph_13893 : Clause :=
  clause 13893 "8.2" "b2ee7c55707067d7" [
    express .minor .duty .provider [.«遵守青少年网络文明公约»]] (needs := ["全国青少年网络文明公约"])

-- 学习 · 未成年人应网上学习
def paragraph_13920 : Clause :=
  clause 13920 "8.2@13920" "132088674ae59f41" [
    express .minor .duty .provider [.«网上学习»],
    express .minor .ban .provider [.«浏览不良信息»]] (sources := [13893])

-- 诚实 · 未成年人应诚实友好交流
def paragraph_13937 : Clause :=
  clause 13937 "8.2@13937" "5d12dac9248f2606" [
    express .minor .duty .provider [.«诚实友好交流»],
    express .minor .ban .provider [.«侮辱欺诈他人»]] (sources := [13893])

-- 自护 · 未成年人应增强自护
def paragraph_13954 : Clause :=
  clause 13954 "8.2@13954" "948403847b3a1a66" [
    express .minor .duty .provider [.«增强自护»],
    express .minor .ban .provider [.«随意约会网友»]] (sources := [13893])

-- 安全 · 未成年人应维护网络安全
def paragraph_13971 : Clause :=
  clause 13971 "8.2@13971" "32d007aa52682040" [
    express .minor .duty .provider [.«维护网络安全»],
    express .minor .ban .provider [.«破坏网络秩序»]] (sources := [13893])

-- 健康 · 未成年人应重视身心健康
def paragraph_13988 : Clause :=
  clause 13988 "8.2@13988" "328ed05ed9e8567a" [
    express .minor .duty .provider [.«重视身心健康»],
    express .minor .ban .provider [.«沉溺虚拟时空»]] (sources := [13893])

-- 素材 · 用户被建议慎发涉未成年内容
def paragraph_14005 : Clause :=
  clause 14005 "8.3" "caea20ac1ad1e737" [
    express .user .advice .provider [.«慎发涉未成年内容»],
    express .user .effect .provider [.«视为同意展示及按协议使用处理»] { required := [.«发布含未成年人素材»] }]

-- 支付 · 未成年人可能充值打赏
def paragraph_14113 : Clause :=
  clause 14113 "8.4" "cbdb0358897b9b79" [
    express .minor .possibility .provider [.«充值打赏»],
    express .guardian .duty .provider [.«保管支付账户防未经同意充值打赏»],
    express .provider .effort .user [.«共同避免未获同意支付»]]

-- 权利 · 平台对应的效果为享有提供内容和所依托软件知识产权
def paragraph_14230 : Clause :=
  clause 14230 "9.1" "1237edc0120e9d16" [
    express .provider .effect .user [.«享有提供内容和所依托软件知识产权»],
    express .anyone .ban .provider [.«擅用转让含监视复制镜像上传下载»] { excluded := [.«UC公司许可»] }]

-- 来源 · 发布或上传内容时，用户应保证原创或合法授权含转授权
def paragraph_14451 : Clause :=
  clause 14451 "9.2" "9b104128a5723116" [
    express .user .duty .provider [.«保证原创或合法授权含转授权»] { required := [.«发布或上传内容»] },
    express .user .effect .provider [.«知识产权归本人或原始著作权人»] { required := [.«发布或上传内容»] }]

-- 使用 · 发布或上传内容时，平台可在浏览器服务内合理使用含肖像表演音乐声音等权利元素
def paragraph_14548 : Clause :=
  clause 14548 "9.3" "266d8ae419250425" [
    express .provider .permission .user [.«在浏览器服务内合理使用含肖像表演音乐声音等权利元素»] { required := [.«发布或上传内容»] }]

-- 维权 · 已获权内容被侵权时，平台可自行或委托第三方代维权
def paragraph_14672 : Clause :=
  clause 14672 "9.4" "de6381f260b09396" [
    express .provider .permission .user [.«自行或委托第三方代维权»] { required := [.«已获权内容被侵权»] },
    express .provider .power .user [.«独立决定并实施维权»] { required := [.«已获权内容被侵权»] },
    express .user .duty .provider [.«配合出具书面证明文件»] { required := [.«平台要求代维权材料»] }]

-- 数据 · 平台对应的效果为依法享有开发运营所生数据全部权利
def paragraph_14817 : Clause :=
  clause 14817 "9.5" "1a559203d99e9253" [
    express .provider .effect .user [.«依法享有开发运营所生数据全部权利»]]

-- 标识 · 用户不得私用商标品牌域名等
def paragraph_14900 : Clause :=
  clause 14900 "9.6" "51e9f64307f3b8c2" [
    express .user .ban .provider [.«私用商标品牌域名等»],
    express .user .ban .provider [.«展示使用处理标识»] { excluded := [.«UC公司事先书面同意»] },
    express .user .liability .provider [.«全部法律责任»] { required := [.«违规使用标识致损»] }]

-- 专有 · 平台对应的效果为对专有原创及独家授权内容享完全知识产权
def paragraph_15101 : Clause :=
  clause 15101 "9.7" "5794c243cc7f8c8f" [
    express .provider .effect .user [.«对专有原创及独家授权内容享完全知识产权»],
    express .anyone .ban .provider [.«转载传播供观看等侵权行为»] { excluded := [.«UC公司许可»] },
    express .anyone .liability .provider [.«全部法律责任»] { required := [.«侵害UC知识产权»] }]

-- 认定 · 任一事由触发
def paragraph_15226 : Clause :=
  clause 15226 "@15226" "0214cfee5ea77f8e" [] (reason := "任一事由触发")

-- 法律 · 服务中违法时，用户对应的效果为视为违约
def paragraph_15243 : Clause :=
  clause 15243 "10.1(1)" "349bbf8158801d29" [
    express .user .effect .provider [.«视为违约»] { required := [.«服务中违法»] }] (sources := [15226])

-- 协议 · 违反本协议或违反补充协议时，用户对应的效果为视为违约
def paragraph_15269 : Clause :=
  clause 15269 "10.1(2)" "acc94d64cee2c621" [
    express .user .effect .provider [.«视为违约»]
      { alternatives := [.«违反本协议», .«违反补充协议»] }] (sources := [15226])

-- 举证 · 平台有权依规则设违约认定程序标准、依据个人信息行为数据或互动关系认定
def paragraph_15290 : Clause :=
  clause 15290 "@15290" "1afa88b2a2e72385" [
    express .provider .power .user [.«依规则设违约认定程序标准», .«依据个人信息行为数据或互动关系认定»],
    express .user .permission .provider [.«充分举证和合理解释»] { required := [.«数据异常»] },
    express .user .effect .provider [.«认定为违约»]
      { required := [.«数据异常»],
        excluded := [.«充分举证»] } (reading := .eitherResponseMissing),
    express .user .effect .provider [.«认定为违约»]
      { required := [.«数据异常»],
        excluded := [.«合理解释»] } (reading := .eitherResponseMissing),
    express .user .effect .provider [.«认定为违约»]
      { required := [.«数据异常»],
        excluded := [.«充分举证», .«合理解释»] } (reading := .bothResponsesMissing)]
    (needs := ["UC浏览器规则"])

-- 信息 · 所发信息违约时，平台有权立即删屏或暂停查封注销账号
def paragraph_15440 : Clause :=
  clause 15440 "10.2.1" "89b110e6f0702413" [
    express .provider .power .user [.«立即删屏或暂停查封注销账号»] { required := [.«所发信息违约»] },
    express .provider .liability .user [.«法定责任»] { required := [.«法律明定»] }] (needs := ["相关规则"])

-- 行为 · 行为违约，在平台内或平台外影响平台及用户时，平台有权限制活动中止部分或全部服务、扣划违约金
def paragraph_15554 : Clause :=
  clause 15554 "10.2.2" "59aa8cfd83741686" [
    express .provider .power .user [.«限制活动中止部分或全部服务», .«扣划违约金»]
      { required := [.«行为违约»],
        alternatives := [.«在平台内», .«平台外影响平台及用户»] },
    express .provider .power .user [.«查封账号并终止服务»] { required := [.«根本违约»] }] (needs := ["相关规则"])

-- 报告 · 平台行为违法时，平台有权依法报告提交记录等
def paragraph_15697 : Clause :=
  clause 15697 "10.2.3" "26e53f799baeacea" [
    express .provider .power .authority [.«依法报告提交记录等»] { required := [.«平台行为违法»] }]

-- 跨号 · 同一用户名下至少一号违约时，平台有权中止终止部分或全部账号服务、取消部分或全部账号
def paragraph_15776 : Clause :=
  clause 15776 "10.2.4" "24d6a0589cbe78bb" [
    express .provider .power .user [.«中止终止部分或全部账号服务», .«取消部分或全部账号»]
      { required := [.«同一用户名下至少一号违约»] }] (sources := [771])

-- 损失 · 用户行为致平台损失时，用户应赔偿全部直接间接损失含律师费
def paragraph_15876 : Clause :=
  clause 15876 "@15876" "88739fdfcfc6667b" [
    express .user .duty .provider [.«赔偿全部直接间接损失含律师费»] { required := [.«用户行为致平台损失»] }]

-- 追偿 · 用户行为使平台遭第三人主张权利且已对第三方承担金钱给付等义务时，平台有权追偿全部损失
def paragraph_15954 : Clause :=
  clause 15954 "@15954" "f49241e2ee0c598b" [
    express .provider .power .user [.«追偿全部损失»]
      { required := [.«用户行为使平台遭第三人主张权利», .«已对第三方承担金钱给付等义务»] }]

-- 联系 · 用户应注册接受服务时供真实有效联系方式、保持可联系
def paragraph_16023 : Clause :=
  clause 16023 "@16023" "5749ad25c8ad0784" [
    express .user .duty .provider [.«注册接受服务时供真实有效联系方式», .«保持可联系»],
    express .user .duty .provider [.«及时更新»] { required := [.«联系方式变更»] }]

-- 账号 · 用户对应的效果为注册或绑定淘宝支付宝等生成的登录账号为有效联系方式
def paragraph_16126 : Clause :=
  clause 16126 "@16126" "0f37f93b91840a9e" [
    express .user .effect .provider [.«注册或绑定淘宝支付宝等生成的登录账号为有效联系方式»]]

-- 多路 · 平台应以上述一种或多种方式通知
def paragraph_16192 : Clause :=
  clause 16192 "@16192" "759b4064257a8f83" [
    express .provider .duty .user [.«以上述一种或多种方式通知»],
    express .user .duty .provider [.«及时关注»]] (sources := [16023, 16126])

-- 送达 · 电子书面通知发送成功时，平台对应的效果为电子书面通知视为送达
def paragraph_16274 : Clause :=
  clause 16274 "@16274" "e340229471f574ee" [
    express .provider .effect .user [.«电子书面通知视为送达»] { required := [.«电子书面通知发送成功»] },
    express .provider .effect .user [.«按邮戳时间视为送达»]
      { required := [.«纸质书面按所供地址邮递»] }] (sources := [16192])

-- 文书 · 用户应保证联系方式准确有效实时更新
def paragraph_16423 : Clause :=
  clause 16423 "@16423" "d637e361aaaae1c6" [
    express .user .duty .provider [.«保证联系方式准确有效实时更新»],
    express .user .liability .provider [.«文书不能或迟延送达后果»] { required := [.«联系不确或更新迟致文书不能或迟延送达»] }]

-- 终止 · 权利的三个替代条件
def paragraph_16536 : Clause :=
  clause 16536 "12.1.1" "d3bb3ba925bd2c17" [] (reason := "权利的三个替代条件")

-- 自助 · 满足公示注销条件且通过网站注销账号时，用户有权终止协议
def paragraph_16569 : Clause :=
  clause 16569 "12.1.1(1)" "c7a556fc0bcf4b6e" [
    express .user .power .provider [.«终止协议»]
      { required := [.«满足公示注销条件», .«通过网站注销账号»] }] (sources := [16536])
    (needs := ["公示注销条件"])

-- 拒绝 · 变更生效前且停止使用且明示拒绝变更时，用户有权终止协议
def paragraph_16607 : Clause :=
  clause 16607 "12.1.1(2)" "06a0a6dd4f5016dd" [
    express .user .power .provider [.«终止协议»]
      { required := [.«变更生效前», .«停止使用», .«明示拒绝变更»] }] (sources := [16536])

-- 明示 · 明示不愿继续使用且符合平台终止条件时，用户有权终止协议
def paragraph_16636 : Clause :=
  clause 16636 "12.1.1(3)" "2f58f44752a01e29" [
    express .user .power .provider [.«终止协议»]
      { required := [.«明示不愿继续使用», .«符合平台终止条件»] }] (sources := [16536])
    (needs := ["终止条件"])

-- 平台 · 依第十一条通知终止的各项条件
def paragraph_16671 : Clause :=
  clause 16671 "12.1.2" "a7237063e0183107" [] (sources := [16192, 16274]) (reason := "依第十一条通知终止的各项条件")

-- 违约 · 用户违约且依违约条款终止时，平台有权通知终止协议
def paragraph_16720 : Clause :=
  clause 16720 "12.1.2(1)" "57a5222c1ea2529a" [
    express .provider .power .user [.«通知终止协议»]
      { required := [.«用户违约», .«依违约条款终止»] }] (sources := [16671])

-- 封查 · 因转号盗号违禁欺诈或不正当牟利等依规查封时，平台有权通知终止协议
def paragraph_16748 : Clause :=
  clause 16748 "12.1.2(2)" "15312ef11451b3d4" [
    express .provider .power .user [.«通知终止协议»]
      { required := [.«因转号盗号违禁欺诈或不正当牟利等依规查封»] }] (sources := [16671])
    (needs := ["UC浏览器规则"])

-- 多次 · 其他多次违规且情节严重且因此依规则查封时，平台有权通知终止协议
def paragraph_16819 : Clause :=
  clause 16819 "12.1.2(3)" "acc3289e64c510a2" [
    express .provider .power .user [.«通知终止协议»]
      { required := [.«其他多次违规», .«情节严重», .«因此依规则查封»] }] (sources := [16671])
    (needs := ["UC浏览器规则"])

-- 清理 · 依主协议或账号协议实际注销等清理时，平台有权通知终止协议
def paragraph_16875 : Clause :=
  clause 16875 "12.1.2(4)" "d075bc6fff2b3f4f" [
    express .provider .power .user [.«通知终止协议»]
      { required := [.«依主协议或账号协议实际注销等清理»] }] (sources := [16671])
    (needs := ["UC账号服务协议@AUG"])

-- 侵权 · 在平台侵害他人合法权益或其他严重违法违约时，平台有权通知终止协议
def paragraph_16911 : Clause :=
  clause 16911 "12.1.2(5)" "7d7685ba2abf1cc6" [
    express .provider .power .user [.«通知终止协议»]
      { alternatives := [.«在平台侵害他人合法权益», .«其他严重违法违约»] }] (sources := [16671])

-- 法律 · 依法应当终止服务时，平台有权通知终止协议
def paragraph_16944 : Clause :=
  clause 16944 "12.1.2(6)" "4c86b1256fd2957f" [
    express .provider .power .user [.«通知终止协议»] { required := [.«依法应当终止服务»] }] (sources := [16671])

-- 停运 · 平台有权依法选择停止整体或部分功能服务
def paragraph_16973 : Clause :=
  clause 16973 "12.1.3" "7d3664a3e6512133" [
    express .provider .power .user [.«依法选择停止整体或部分功能服务»],
    express .provider .effect .user [.«不属于停运»] { required := [.«因违规个别终止或中止»] }]

-- 公告 · 需要停运，排除因违规个别终止或中止时，平台应依法处理保障权益并提前六十日公告
def paragraph_17072 : Clause :=
  clause 17072 "12.1.3(1)" "79f34c95a7f4978e" [
    express .provider .duty .user [.«依法处理保障权益并提前六十日公告»]
      { required := [.«需要停运»],
        excluded := [.«因违规个别终止或中止»] }] (sources := [16973])

-- 补偿 · 实际停运且依法或另协方案补偿时，用户不得再要求法外赔偿补偿
def paragraph_17124 : Clause :=
  clause 17124 "12.1.3(2)" "743cf05a08c60e70" [
    express .user .ban .provider [.«再要求法外赔偿补偿»]
      { required := [.«实际停运», .«依法或另协方案补偿»] }] (sources := [16973])

-- 永久 · 标明永久长期等消费服务时，平台对应的效果为使用期限最迟截至停服日
def paragraph_17194 : Clause :=
  clause 17194 "12.1.3(3)" "7ea72720f94f9b23" [
    express .provider .effect .user [.«使用期限最迟截至停服日»]
      { required := [.«标明永久长期等消费服务»] }] (sources := [16973])

-- 资料 · 协议终止，排除法律明定时，平台无须披露账号信息给用户或指定第三方
def paragraph_17299 : Clause :=
  clause 17299 "12.2.1" "f60bbd53bcbfcf67" [
    express .provider .noDuty .user [.«披露账号信息给用户或指定第三方»]
      { required := [.«协议终止»],
        excluded := [.«法律明定»] }]

-- 追责 · 协议终止时，平台可依法删除清空或匿名化个人信息、依法保存其他内容信息
def paragraph_17362 : Clause :=
  clause 17362 "12.2.2" "1a668e1436bfba38" [
    express .provider .permission .user [.«依法删除清空或匿名化个人信息», .«依法保存其他内容信息»]
      { required := [.«协议终止»] },
    express .provider .power .user [.«追究既往违约责任»] { required := [.«协议终止»] }]

-- 交易 · 原文在12.2下标12.3.3，退扣取决于终止事由
def paragraph_17483 : Clause :=
  clause 17483 "12.3.3" "0835486235024bb7" [
    express .provider .power .user [.«关闭交易订单», .«决定退回未耗费用或扣相关费用为违约金»]
      { required := [.«协议终止», .«存续期间产生订单»] }]
    (needs := ["相应订单规则"])

-- 法律 · 双方对应的效果为适用中华人民共和国法律
def paragraph_17603 : Clause :=
  clause 17603 "13.1" "bd5a907df480c5b6" [
    express .parties .effect .provider [.«适用中华人民共和国法律»],
    express .parties .priority .provider [.«无相关法律时参照»]
      { excluded := [.«有相关法律»] }
      (takesPriority := ["商业或行业惯例"])]
    (needs := ["商业或行业惯例"])

-- 争议 · 使用相关争议时，双方应协商
def paragraph_17680 : Clause :=
  clause 17680 "13.2" "3aca0bef792f9b3f" [
    express .parties .duty .provider [.«协商»] { required := [.«使用相关争议»] },
    express .parties .permission .provider [.«向广州互联网法院起诉»] { required := [.«使用相关争议», .«协商不成»] }]

-- 分割 · 部分条款废止无效或不可执行时，双方对应的效果为其余条款有效可执行
def paragraph_17753 : Clause :=
  clause 17753 "13.3" "5edb67630397d6ff" [
    express .parties .effect .provider [.«其余条款有效可执行»] { required := [.«部分条款废止无效或不可执行»] }]

-- 联系 · 用户可通过所列支持邮箱联系
def paragraph_17816 : Clause :=
  clause 17816 "13.4" "f0b5a7732fc2cb0a" [
    express .user .permission .provider [.«通过所列支持邮箱联系»]]

def agreement : Agreement where
  version := "alibaba-uc-license-cn-da633a14f395d319"
  operator := "广州市动景计算机科技有限公司及其关联公司"
  clauses := [
    paragraph_89, paragraph_106, paragraph_203, paragraph_301,
    paragraph_390, paragraph_524, paragraph_611, paragraph_710,
    paragraph_771, paragraph_906, paragraph_947, paragraph_1137,
    paragraph_1387, paragraph_1520, paragraph_1699, paragraph_1830,
    paragraph_1997, paragraph_2169, paragraph_2262, paragraph_2409,
    paragraph_2550, paragraph_2933, paragraph_3018, paragraph_3251,
    paragraph_3465, paragraph_3572, paragraph_3697, paragraph_3929,
    paragraph_4097, paragraph_4256, paragraph_4445, paragraph_4751,
    paragraph_4931, paragraph_5099, paragraph_5206, paragraph_5456,
    paragraph_5580, paragraph_5726, paragraph_5752, paragraph_5787,
    paragraph_5806, paragraph_6045, paragraph_6095, paragraph_6144,
    paragraph_6209, paragraph_6242, paragraph_6318, paragraph_6338,
    paragraph_6385, paragraph_6580, paragraph_6620, paragraph_6633,
    paragraph_6656, paragraph_6696, paragraph_6961, paragraph_7046,
    paragraph_7297, paragraph_7429, paragraph_7852, paragraph_8097,
    paragraph_8165, paragraph_8532, paragraph_8632, paragraph_8801,
    paragraph_8877, paragraph_9021, paragraph_9119, paragraph_9209,
    paragraph_9247, paragraph_9299, paragraph_9364, paragraph_9478,
    paragraph_9736, paragraph_9838, paragraph_9915, paragraph_9985,
    paragraph_10167, paragraph_10432, paragraph_10642, paragraph_10690,
    paragraph_10729, paragraph_10858, paragraph_10935, paragraph_11013,
    paragraph_11077, paragraph_11325, paragraph_11378, paragraph_11452,
    paragraph_11484, paragraph_11562, paragraph_11604, paragraph_11766,
    paragraph_11801, paragraph_11819, paragraph_11852, paragraph_11867,
    paragraph_11924, paragraph_11958, paragraph_11982, paragraph_12097,
    paragraph_12119, paragraph_12150, paragraph_12182, paragraph_12202,
    paragraph_12237, paragraph_12259, paragraph_12276, paragraph_12298,
    paragraph_12322, paragraph_12345, paragraph_12363, paragraph_12381,
    paragraph_12423, paragraph_12444, paragraph_12483, paragraph_12521,
    paragraph_12569, paragraph_12610, paragraph_12668, paragraph_12702,
    paragraph_12736, paragraph_12764, paragraph_12897, paragraph_12952,
    paragraph_13172, paragraph_13339, paragraph_13526, paragraph_13649,
    paragraph_13744, paragraph_13819, paragraph_13893, paragraph_13920,
    paragraph_13937, paragraph_13954, paragraph_13971, paragraph_13988,
    paragraph_14005, paragraph_14113, paragraph_14230, paragraph_14451,
    paragraph_14548, paragraph_14672, paragraph_14817, paragraph_14900,
    paragraph_15101, paragraph_15226, paragraph_15243, paragraph_15269,
    paragraph_15290, paragraph_15440, paragraph_15554, paragraph_15697,
    paragraph_15776, paragraph_15876, paragraph_15954, paragraph_16023,
    paragraph_16126, paragraph_16192, paragraph_16274, paragraph_16423,
    paragraph_16536, paragraph_16569, paragraph_16607, paragraph_16636,
    paragraph_16671, paragraph_16720, paragraph_16748, paragraph_16819,
    paragraph_16875, paragraph_16911, paragraph_16944, paragraph_16973,
    paragraph_17072, paragraph_17124, paragraph_17194, paragraph_17299,
    paragraph_17362, paragraph_17483, paragraph_17603, paragraph_17680,
    paragraph_17753, paragraph_17816]

end Lean4Terms.Corporations.Alibaba.UC.CN.License.Effective20250904Hda633a14
