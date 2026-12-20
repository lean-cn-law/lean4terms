import Lean4Terms.Domains.Terms.Agreement

namespace Lean4Terms.Corporations.Alibaba.Youku.CN.VIP.Effective20260714H4f4d6cd6

open Lean4Terms.Agreements

-- 更新 · 用语调整说明
def paragraph_82 : Clause :=
  clause 82 "@82" "e67f26e103c02ce3" [] (reason := "用语调整说明")

-- 欢迎 · 会员服务招呼
def paragraph_143 : Clause :=
  clause 143 "@143" "05a2c3873cf9c40d" [] (reason := "会员服务招呼")

-- 阅读 · 用户应仔细阅读理解并遵守会员协议
def paragraph_158 : Clause :=
  clause 158 "@158" "4629fe78b85182e2" [
    express .user .duty .provider [.«仔细阅读理解并遵守会员协议»]]

-- 意思表示 · 双方对应的效果为缔约双方受约束
def paragraph_207 : Clause :=
  clause 207 "@207" "f81d65f213784054" [
    express .parties .effect .provider [.«缔约双方受约束»],
    express .user .duty .provider [.«重点阅读责任权利及争议条款»],
    express .user .duty .provider [.«确认或使用前再读并自愿接受»] { required := [.«认为加粗条款可能损害权益»] }]

-- 同意 · 不同意任一条款时，用户不得继续确认购买或使用
def paragraph_436 : Clause :=
  clause 436 "@436" "49b154a12c3036cd" [
    express .user .ban .provider [.«继续确认购买或使用»] { required := [.«不同意任一条款»] },
    express .parties .effect .provider [.«达成协议并接受全部约定»] { alternatives := [.«确认接受», .«开始使用会员服务»] }]

-- 阅读 · 未成年时，未成年人应法定监护陪同阅读确认
def paragraph_562 : Clause :=
  clause 562 "@562" "ccf34fac8e0c2f49" [
    express .minor .duty .provider [.«法定监护陪同阅读确认»] { required := [.«未成年»] }]

-- 类型 · 会员分为下列两类
def paragraph_601 : Clause :=
  clause 601 "1" "ddc22880cba8a408" [] (reason := "会员分为下列两类")

-- 普通 · 自然人且完成VIP手续且遵守协议且会员有效期内时，用户对应的效果为取得VIP服务
def paragraph_614 : Clause :=
  clause 614 "1(1)" "0fdacce558fbf339" [
    express .user .effect .provider [.«取得VIP服务»]
      { required := [.«自然人», .«完成VIP手续», .«遵守协议», .«会员有效期内»] }] (sources := [601])

-- 终端 · 优酷VIP会员时，用户可在手机电脑平板使用
def paragraph_709 : Clause :=
  clause 709 "1@709" "b1555bc0f2de0785" [
    express .user .permission .provider [.«在手机电脑平板使用»]
      { required := [.«优酷VIP会员»] }] (sources := [614])

-- 高级 · 原文后半在SVIP定义下仍写VIP，称谓存疑
def paragraph_734 : Clause :=
  clause 734 "1(2)" "e0fe3a22c44d0d72" [
    express .user .effect .provider [.«取得SVIP服务»]
      { required := [.«自然人», .«完成SVIP手续», .«遵守协议», .«会员有效期内»] }] (sources := [601])

-- 终端 · 优酷SVIP会员时，用户可在手机电脑平板及合作电视盒子投影与AI主机使用
def paragraph_832 : Clause :=
  clause 832 "1@832" "a51a0144d5c0e437" [
    express .user .permission .provider [.«在手机电脑平板及合作电视盒子投影与AI主机使用»]
      { required := [.«优酷SVIP会员»] }] (sources := [734])

-- 特权 · 平台适用顺序为具体会员权益
def paragraph_888 : Clause :=
  clause 888 "2" "d8a87d97b862ff15" [
    express .provider .priority .user [.«具体会员权益»]
      (takesPriority := ["会员特权详情页"])]
    (needs := ["会员特权详情页", "第三条"])

-- 冲突 · 双方对应的效果为作为主协议及隐私政策不可分同效补充
def paragraph_987 : Clause :=
  clause 987 "3" "45f3e07cf6cf40a8" [
    express .parties .effect .provider [.«作为主协议及隐私政策不可分同效补充»],
    express .parties .priority .provider [.«会员服务»]
      { required := [.«会员协议与主协议或隐私政策冲突»] }
      (takesPriority := ["本会员协议"])]
    (needs := ["本会员协议", "用户服务协议@AYK", "优酷隐私政策"])

-- 规则 · 会员规则发布时，平台应通过提示推送或公告等发布新增规则
def paragraph_1073 : Clause :=
  clause 1073 "4" "84a3f24e7e373ccc" [
    express .provider .duty .user [.«通过提示推送或公告等发布新增规则»] { required := [.«会员规则发布»] },
    express .parties .effect .provider [.«已有及未来规则纳入并生效»]
      { required := [.«正式发布»] }]
    (needs := ["会员守则", "活动规则", "使用规则公告与FAQ"])

-- 开通 · 支付会员费或认可活动等时，用户可成为会员
def paragraph_1243 : Clause :=
  clause 1243 "1@1243" "a2490d928f1dd096" [
    express .user .permission .provider [.«成为会员»] { alternatives := [.«支付会员费», .«认可活动等»] },
    express .user .permission .provider [.«享受对应服务»] { required := [.«完成手续», .«登录会员账号»] }]

-- 查询 · 登录会员中心时，用户可免费查询已开服务及期限
def paragraph_1325 : Clause :=
  clause 1325 "2@1325" "f5805567554b27f2" [
    express .user .permission .provider [.«免费查询已开服务及期限»] { required := [.«登录会员中心»] },
    express .user .permission .provider [.«在订单查消费额和状态»]]

-- 其他项目 · 特别注意事项
def paragraph_1403 : Clause :=
  clause 1403 "3@1403" "18c4f7967a6d49ec" [] (reason := "特别注意事项")

-- 额外付费 · 欲了解会员外付费服务时，用户被建议阅读规则协议关注服务方
def paragraph_1414 : Clause :=
  clause 1414 "3.1" "05cdf42574e8a90e" [
    express .user .advice .provider [.«阅读规则协议关注服务方»] { required := [.«欲了解会员外付费服务»] },
    express .external .effect .provider [.«提供并收费»] { required := [.«开通其他付费服务»] },
    express .user .advice .external [.«联系对应提供方»]
      { required := [.«其他付费服务问题»] }] (sources := [1403])
    (needs := ["具体服务页"])

-- 联合 · 订购联合会员或获赠第三方会员时，平台对应的效果为仅提供优酷会员
def paragraph_1609 : Clause :=
  clause 1609 "3.2" "6e2863cd0068ec8e" [
    express .provider .effect .user [.«仅提供优酷会员»] { alternatives := [.«订购联合会员», .«获赠第三方会员»] },
    express .provider .disclaimer .user [.«第三方会员责任»] { alternatives := [.«订购联合会员», .«获赠第三方会员»] },
    express .external .effect .provider [.«执行解释第三方权益和收费»]
      { alternatives := [.«订购联合会员», .«获赠第三方会员»] }] (sources := [1403])

-- 跳转 · 点击外站视频源时，平台对应的效果为跳转第三方页面
def paragraph_1708 : Clause :=
  clause 1708 "3.3" "62750c04ba2be1f9" [
    express .provider .effect .user [.«跳转第三方页面»] { required := [.«点击外站视频源»] },
    express .external .effect .provider [.«依第三方规则服务负责收费»]
      { required := [.«点击外站视频源»] }] (sources := [1403])
    (needs := ["第三方规则"])

-- 安全 · 用户应正确使用妥善维护账号密码
def paragraph_1857 : Clause :=
  clause 1857 "1.1" "518364d9ebe2fe55" [
    express .user .duty .provider [.«正确使用妥善维护账号密码»],
    express .user .liability .provider [.«泄露遗失被盗等损失»]
      { required := [.«账号受损»],
        excluded := [.«优酷法定过错»] }]

-- 找回 · 发现未授权使用或其他异常无法正常登录时，用户应依官方流程找回
def paragraph_1937 : Clause :=
  clause 1937 "1.2" "4726c01564f4f1c3" [
    express .user .duty .provider [.«依官方流程找回»] { alternatives := [.«发现未授权使用», .«其他异常无法正常登录»] },
    express .provider .possibility .user [.«要求提供信息或证明»] { required := [.«办理找回»] },
    express .user .duty .provider [.«确保提供真实有效材料»] { required := [.«办理找回»] },
    express .user .possibility .provider [.«找回失败»] { required := [.«找回材料无效»] }]

-- 验证 · 平台可定期不定期检查身份验证
def paragraph_2077 : Clause :=
  clause 2077 "1.3" "b89db8e9ee5443b6" [
    express .provider .permission .user [.«定期不定期检查身份验证»],
    express .provider .power .user [.«合理怀疑异常中止服务或进一步处置»]
      { alternatives := [.«不能完成验证», .«无正当理由拒绝验证»] }]

-- 分离 · 用户应仅在优酷或可用终端应用使用
def paragraph_2247 : Clause :=
  clause 2247 "2.1(1)" "0eb29f8384ab937e" [
    express .user .duty .provider [.«仅在优酷或可用终端应用使用»],
    express .provider .effect .user [.«非法分离不属协议服务»],
    express .provider .power .user [.«追责索赔»] { required := [.«非法分离侵权»] }]

-- 非法取得 · 盗窃或利用漏洞取得或从非官方非授权渠道取得或恶意利用破坏活动取得时，平台对应的效果为不受会员协议保护
def paragraph_2366 : Clause :=
  clause 2366 "2.1(2)" "0265ba329cec551a" [
    express .provider .effect .user [.«不受会员协议保护»]
      { alternatives := [.«盗窃或利用漏洞取得», .«从非官方非授权渠道取得», .«恶意利用破坏活动取得»] },
    express .provider .power .user [.«取消或拒供服务»]
      { alternatives := [.«盗窃或利用漏洞取得», .«从非官方非授权渠道取得», .«恶意利用破坏活动取得»] },
    express .anyone .liability .provider [.«侵权损失责任»] { required := [.«侵权取得会员»] }]

-- 销售 · 排除授权代理商或联销联合会员时，平台对应的效果为第三方未经授权
def paragraph_2542 : Clause :=
  clause 2542 "2.1(3)" "d1620803aea5f220" [
    express .provider .effect .user [.«第三方未经授权»] { excluded := [.«授权代理商», .«联销联合会员»] },
    express .anyone .effect .provider [.«属非法销售转让»]
      { required := [.«销售或转让会员»],
        excluded := [.«优酷明示授权»] },
    express .provider .power .user [.«追责»] { required := [.«销售或转让会员»], excluded := [.«优酷明示授权»] }]

-- 渠道 · 用户应通过官方公布或授权方式开通使用及参与活动
def paragraph_2652 : Clause :=
  clause 2652 "2.1(4)" "a724e5a93ebc79a6" [
    express .user .duty .provider [.«通过官方公布或授权方式开通使用及参与活动»],
    express .provider .effect .user [.«不受会员协议保护»] { required := [.«其他渠道非法取得服务福利»] },
    express .provider .power .user [.«立即删除取消清零或中止终止服务»] { required := [.«发现非法获取服务福利»] },
    express .anyone .liability .provider [.«自负全部损失责任»] { required := [.«非法获取服务福利»] }]

-- 活动 · 参加活动时，用户应守规则合法不损主办方
def paragraph_2874 : Clause :=
  clause 2874 "2.1(5)" "ba37ea1fcc0bad5f" [
    express .user .duty .provider [.«守规则合法不损主办方»] { required := [.«参加活动»] },
    express .provider .effect .user [.«不受会员协议保护»] { required := [.«利用漏洞错误或滥用身份获利»] },
    express .provider .power .user [.«采取处理措施»] { required := [.«利用漏洞错误或滥用身份获利»] },
    express .anyone .liability .provider [.«自负全部损失责任»] { required := [.«利用漏洞错误或滥用身份获利»] }]

-- 许可 · 遵约守法合政策公序良俗时，用户可个人非商业限期可撤销非排他且不可转让使用
def paragraph_3012 : Clause :=
  clause 3012 "2.1(6)" "4caa62b328fca41e" [
    express .user .permission .provider [.«个人非商业限期可撤销非排他且不可转让使用»] { required := [.«遵约守法合政策公序良俗»] },
    express .user .ban .provider [.«非个人或商业使用会员服务»]]

-- 借号 · 用户不得向他人提供会员账号
def paragraph_3122 : Clause :=
  clause 3122 "2.1(7)" "ecdfe5ede1e25bf2" [
    express .user .ban .provider [.«向他人提供会员账号»],
    express .user .liability .provider [.«账户损失»] { alternatives := [.«外借致损», .«多端异地等触发风控致损»] },
    express .provider .power .user [.«中止或终止服务»] { required := [.«用户违约»] }]

-- 所有权 · 合法取得时，用户可使用会员服务及虚拟商品
def paragraph_3341 : Clause :=
  clause 3341 "@3341" "dbea286058b06bbe" [
    express .user .permission .provider [.«使用会员服务及虚拟商品»] { required := [.«合法取得»] },
    express .provider .effect .user [.«服务商品及衍生物所有权和知识产权归平台»]
      { excluded := [.«合法渠道取得实体所有权», .«另有公告»] }]

-- 设备 · 平台适用顺序为各会员可用终端
def paragraph_3459 : Clause :=
  clause 3459 "2.3(1)" "b414411fa7679a9e" [
    express .provider .priority .user [.«各会员可用终端»]
      (takesPriority := ["该类型会员权益介绍页"])]
    (needs := ["该类型会员权益介绍页"])

-- 终端数 · 优酷VIP会员时，用户应同时登录至多三台、手机平板网页电脑客户端车载各一台及电视三台为上限、同时享受权益至多两台
def paragraph_3597 : Clause :=
  clause 3597 "2.3(2)" "81cae5d10fd33a7b" [
    express .user .duty .provider [.«同时登录至多三台», .«手机平板网页电脑客户端车载各一台及电视三台为上限», .«同时享受权益至多两台»]
      { required := [.«优酷VIP会员»] }] (sources := [3459])

-- 终端数 · 优酷SVIP会员时，用户应同时登录至多八台、所列各端至多三台、同时享受权益至多三台
def paragraph_3734 : Clause :=
  clause 3734 "2.3(3)" "2fbf19f51804d323" [
    express .user .duty .provider [.«同时登录至多八台», .«所列各端至多三台», .«同时享受权益至多三台»]
      { required := [.«优酷SVIP会员»] }] (sources := [3459])

-- 超限 · 超出使用限制时，用户应立即关其他设备播放、及时改密码重登
def paragraph_3879 : Clause :=
  clause 3879 "2.3(4)" "8e1002318f1d94b5" [
    express .user .duty .provider [.«立即关其他设备播放», .«及时改密码重登»] { required := [.«超出使用限制»] },
    express .user .permission .provider [.«查管登录设备»]] (sources := [3597, 3734])

-- 登出 · 用户可在设置退出
def paragraph_3964 : Clause :=
  clause 3964 "@3964" "b6441036148f4fc2" [
    express .user .permission .provider [.«在设置退出»],
    express .user .permission .provider [.«查此前资料», .«继续看本地缓存下载»] { required := [.«重登»] },
    express .user .possibility .provider [.«无法再看»] { required := [.«版权已到期»] }]

-- 游客 · 苹果游客购买时，用户对应的效果为绑定购买设备仅可本机使用
def paragraph_4084 : Clause :=
  clause 4084 "2.5(1)" "d6d07882999c16ca" [
    express .user .effect .provider [.«绑定购买设备仅可本机使用»] { required := [.«苹果游客购买»] },
    express .user .possibility .provider [.«部分权益无法享受»] { required := [.«苹果游客购买»] },
    express .user .effect .provider [.«不能继续用绑定权益»]
      { required := [.«苹果游客购买»],
        alternatives := [.«设备丢失损坏», .«系统升级还原清空等»] },
    express .user .liability .provider [.«相应损失»] { required := [.«游客绑定设备变化致损»] }]

-- 绑定 · 苹果游客购买时，用户被建议按指引绑定注册账号以跨设备使用
def paragraph_4275 : Clause :=
  clause 4275 "2.5(2)" "828f27eccb66007e" [
    express .user .advice .provider [.«按指引绑定注册账号以跨设备使用»]
      { required := [.«苹果游客购买»] }] (sources := [4084])

-- 注销 · 排除平台依法依约注销时，用户可在线客服或公示方式注销
def paragraph_4352 : Clause :=
  clause 4352 "@4352" "b17953849e306158" [
    express .user .permission .provider [.«在线客服或公示方式注销»] { excluded := [.«平台依法依约注销»] },
    express .user .effect .provider [.«不能继续使用会员»] { required := [.«会员账号注销»] },
    express .provider .duty .user [.«删除或匿名化本号使用的优酷及关联公司产品数据»] { required := [.«会员账号注销»] },
    express .user .effect .provider [.«无法访问使用找回且无权要求找回»]
      { required := [.«会员账号注销»],
        excluded := [.«法规另定»] }]
    (needs := ["优酷账号注销协议@AYHX"])

-- 普通 · 优酷VIP会员时，用户可享受内容观影身份福利等
def paragraph_4607 : Clause :=
  clause 4607 "1@4607" "4cdb95bfa4830ab4" [
    express .user .permission .provider [.«享受内容观影身份福利等»] { required := [.«优酷VIP会员»] },
    express .provider .priority .user [.«具体VIP权益»] (takesPriority := ["VIP特权页或实际提供"]),
    express .user .effect .provider [.«名称差异不影响实享»]
      { required := [.«权益名称不符»] }]
    (needs := ["VIP特权页或实际提供"])

-- 高级 · 优酷SVIP会员时，用户可在VIP基础上享剧场券八台在线各端三台等
def paragraph_4767 : Clause :=
  clause 4767 "2@4767" "eab56041e5e7f770" [
    express .user .permission .provider [.«在VIP基础上享剧场券八台在线各端三台等»] { required := [.«优酷SVIP会员»] },
    express .provider .priority .user [.«具体SVIP权益»] (takesPriority := ["SVIP权益页或实际提供"]),
    express .user .effect .provider [.«名称差异不影响实享»]
      { required := [.«权益名称不符»] }]
    (needs := ["SVIP权益页或实际提供"])

-- 等级 · 用户可能不同类别权益有别
def paragraph_4927 : Clause :=
  clause 4927 "3@4927" "823c8b87a9e5d599" [
    express .user .possibility .provider [.«不同类别权益有别»],
    express .provider .priority .user [.«具体会员权益»]
      (takesPriority := ["页面或实际提供"])]
    (needs := ["页面或实际提供"])

-- 内容 · 法规变更或版权变动或经营策略或用户需求等时，平台可能调整进度停更下线或免费时点范围等
def paragraph_5004 : Clause :=
  clause 5004 "4@5004" "1c33953b4dd5e2ab" [
    express .provider .possibility .user [.«调整进度停更下线或免费时点范围等»]
      { alternatives := [.«法规变更», .«版权变动», .«经营策略或用户需求等»] },
    express .user .possibility .provider [.«缓存下载仍无法观看»] { required := [.«内容下线»] },
    express .user .effect .provider [.«无法观看»] { required := [.«地域受限视频», .«超出指定大陆范围»] }]

-- 额外 · 平台可能赠送提供限时功能服务福利
def paragraph_5229 : Clause :=
  clause 5229 "5" "100d53418373fade" [
    express .provider .possibility .user [.«赠送提供限时功能服务福利»],
    express .provider .power .user [.«决定额外权益内容方式期限范围及上下架调整»]]

-- 兼容 · 版本设备系统不同或第三方原因时，用户可能服务差异
def paragraph_5345 : Clause :=
  clause 5345 "6" "b95e4bde97e2ceeb" [
    express .user .possibility .provider [.«服务差异»] { alternatives := [.«版本设备系统不同», .«第三方原因»] },
    express .user .advice .provider [.«尝试升级更换设备或联系客服»] { required := [.«出现差异»] },
    express .provider .effect .user [.«部分权益有环境要求»],
    express .user .advice .provider [.«及时升级或更换设备»]]

-- 广告 · 特权分项说明
def paragraph_5590 : Clause :=
  clause 5590 "7" "477bbb8955cdc184" [] (reason := "特权分项说明")

-- 广告 · 平台对应的效果为自动减免部分前贴片时长
def paragraph_5599 : Clause :=
  clause 5599 "7@5599" "e5cdf21a7c7a769c" [
    express .provider .effect .user [.«自动减免部分前贴片时长»]] (sources := [5590])

-- 定义 · 平台对应的效果为前贴片限启动时推送不可跳过硬广
def paragraph_5644 : Clause :=
  clause 5644 "7(1)" "3b87df9de10e4b9f" [
    express .provider .effect .user [.«前贴片限启动时推送不可跳过硬广»]] (sources := [5599])

-- 其他 · 平台对应的效果为排除中插弹窗等后续广告
def paragraph_5673 : Clause :=
  clause 5673 "7(2)" "8d209dc8159ac193" [
    express .provider .effect .user [.«排除中插弹窗等后续广告»],
    express .user .permission .provider [.«关闭拖拽跳过部分广告»]] (sources := [5599])

-- 片源 · 版权等特殊要求时，平台可能其他广告仍出现且部分无法消除
def paragraph_5749 : Clause :=
  clause 5749 "7(3)" "16697a9507ad6c46" [
    express .provider .possibility .user [.«其他广告仍出现且部分无法消除»] { required := [.«版权等特殊要求»] },
    express .provider .effort .user [.«尽量降低观影影响»] { required := [.«片源另含广告»] }] (sources := [5599])

-- 期限 · 平台适用顺序为服务期限
def paragraph_5843 : Clause :=
  clause 5843 "1@5843" "3809faa787c82e40" [
    express .provider .priority .user [.«服务期限»] (takesPriority := ["所选并付费期限"]),
    express .user .permission .provider [.«查服务期限»],
    express .provider .effect .user [.«不延长会员期限»] { alternatives := [.«未使用», .«暂停或倒回视频»] },
    express .provider .duty .user [.«期满停止会员服务»] { required := [.«会员期满»] },
    express .user .power .provider [.«单方停止自动续费»] { required := [.«自动续费», .«当前周期届满前»] },
    express .provider .power .user [.«单方停止自动续费»] { required := [.«自动续费», .«运营策略需要»] },
    express .provider .effect .user [.«周期届满终止服务»] { required := [.«已停续费»] }] (needs := ["所选并付费期限"])

-- 标准 · 两类会员标准时长
def paragraph_6057 : Clause :=
  clause 6057 "2@6057" "352cc1ddfeefb53e" [] (reason := "两类会员标准时长")

-- 月度 · 月度会员时，平台对应的效果为开通起三十一天
def paragraph_6076 : Clause :=
  clause 6076 "2@6076" "f1ef0877cf62f6e1" [
    express .provider .effect .user [.«开通起三十一天»] { required := [.«月度会员»] }] (sources := [6057])

-- 季度 · 季度会员时，平台对应的效果为开通起九十三天
def paragraph_6097 : Clause :=
  clause 6097 "2@6097" "6623e74577ecc65b" [
    express .provider .effect .user [.«开通起九十三天»] { required := [.«季度会员»] }] (sources := [6057])

-- 年度 · 年度会员时，平台对应的效果为开通起三百六十五天
def paragraph_6118 : Clause :=
  clause 6118 "2@6118" "db39529eba68e74e" [
    express .provider .effect .user [.«开通起三百六十五天»] { required := [.«年度会员»] }] (sources := [6057])

-- 连续 · 连续包月时，平台对应的效果为开通起三十一天
def paragraph_6139 : Clause :=
  clause 6139 "2@6139" "5fbcedaec23a1715" [
    express .provider .effect .user [.«开通起三十一天»] { required := [.«连续包月»] },
    express .provider .effect .user [.«自动延长三十一天»] { required := [.«连续包月», .«到期续费»] },
    express .user .power .provider [.«随时取消续订»] { required := [.«连续包月»] },
    express .user .effect .provider [.«取消不影响当期权益»]
      { required := [.«连续包月», .«取消续订»] }] (sources := [6057])

-- 举例 · 二〇二三年三月一日十时三十分三十一秒开通月度时，平台对应的效果为四月一日同刻终止
def paragraph_6205 : Clause :=
  clause 6205 "2@6205" "87ccded8b1e32103" [
    express .provider .effect .user [.«四月一日同刻终止»]
      { required := [.«二〇二三年三月一日十时三十分三十一秒开通月度»] }] (sources := [6076])

-- 叠加 · 充值有效期顺序
def paragraph_6268 : Clause :=
  clause 6268 "3@6268" "e9330be49aa454d2" [] (reason := "充值有效期顺序")

-- 消耗 · 同有两种优酷会员时，平台适用顺序为会员时长消耗
def paragraph_6289 : Clause :=
  clause 6289 "3@6289" "d89c6003c69b51df" [
    express .provider .priority .user [.«会员时长消耗»]
      { required := [.«同有两种优酷会员»] }
      (takesPriority := ["先SVIP后VIP"])] (sources := [6268])
    (needs := ["先SVIP后VIP"])

-- 维护 · 平台应不定期维修调整升级
def paragraph_6346 : Clause :=
  clause 6346 "4@6346" "50b07df065f89dcf" [
    express .provider .duty .user [.«不定期维修调整升级»],
    express .provider .duty .user [.«排障处理侵权»] { required := [.«遇不可抗力事件»] },
    express .provider .effort .user [.«尽量降低影响»] { alternatives := [.«维护升级», .«不可抗力事件»] }]

-- 费用 · 付费渠道时，用户应使用前按标准付费
def paragraph_6474 : Clause :=
  clause 6474 "1@6474" "5f9b4493a559ca2d" [
    express .user .duty .provider [.«使用前按标准付费»] { required := [.«付费渠道»] },
    express .user .possibility .provider [.«经赠送看广告等享用服务»] { required := [.«合法且认可其他方式»] }]

-- 支付 · 用户可通过支持渠道支付
def paragraph_6567 : Clause :=
  clause 6567 "2@6567" "96c9d4f5da1e2987" [
    express .user .permission .provider [.«通过支持渠道支付»],
    express .user .possibility .provider [.«代收商业风险»] { alternatives := [.«使用苹果账户», .«使用绑定通信账户»] },
    express .user .liability .provider [.«自担代收产生全部损失»] { required := [.«代收风险致损»] }]

-- 调价 · 整体规划或版权采购价格变化等时，平台可能调整收费标准方式
def paragraph_6745 : Clause :=
  clause 6745 "3@6745" "9ddb51d5980dfaa1" [
    express .provider .possibility .user [.«调整收费标准方式»] { alternatives := [.«整体规划», .«版权采购价格变化等»] },
    express .provider .duty .user [.«调整前页面或合理方式通知»] { required := [.«调整收费»] },
    express .provider .priority .user [.«购买续费价格»]
      { required := [.«价格调整»],
        excluded := [.«双方另有约定»] }
      (takesPriority := ["公示现行价"])]
    (needs := ["公示现行价"])

-- 性质 · 已付款时，用户对应的效果为付款即取得对应服务、非预付存款定金储值卡
def paragraph_6927 : Clause :=
  clause 6927 "4.1" "6b36084b7ab67418" [
    express .user .effect .provider [.«付款即取得对应服务», .«非预付存款定金储值卡»] { required := [.«已付款»] }]

-- 退费 · 已开通会员时，平台对应的效果为原则不支持无理由退款
def paragraph_7024 : Clause :=
  clause 7024 "4.2" "5b282567944e3c20" [
    express .provider .effect .user [.«原则不支持无理由退款»] { required := [.«已开通会员»] },
    express .user .power .provider [.«解除协议»] { required := [.«满足任一退费事由»] },
    express .user .permission .provider [.«申请退款»] { required := [.«满足任一退费事由»] }]

-- 重大瑕疵 · 经优酷核实由此核心服务完全不能使用且合同目的不能实现，持续重大缺陷或平台重大违约时，用户有权解除协议
def paragraph_7094 : Clause :=
  clause 7094 "4.2(1)" "8ca20242fa7cb059" [
    express .user .power .provider [.«解除协议»]
      { required := [.«经优酷核实由此核心服务完全不能使用», .«合同目的不能实现»],
        alternatives := [.«持续重大缺陷», .«平台重大违约»] },
    express .user .permission .provider [.«申请退款»]
      { required := [.«经优酷核实由此核心服务完全不能使用», .«合同目的不能实现»],
        alternatives := [.«持续重大缺陷», .«平台重大违约»] }] (sources := [7024])

-- 违规 · 会员服务违反强制规定时，用户有权解除协议
def paragraph_7164 : Clause :=
  clause 7164 "4.2(2)" "1d65787f4dfcf880" [
    express .user .power .provider [.«解除协议»] { required := [.«会员服务违反强制规定»] },
    express .user .permission .provider [.«申请退款»]
      { required := [.«会员服务违反强制规定»] }] (sources := [7024])

-- 不可抗力 · 法定不可抗力致合同目的不能实现时，用户有权解除协议
def paragraph_7192 : Clause :=
  clause 7192 "4.2(3)" "94615f22afe94901" [
    express .user .power .provider [.«解除协议»] { required := [.«法定不可抗力致合同目的不能实现»] },
    express .user .permission .provider [.«申请退款»]
      { required := [.«法定不可抗力致合同目的不能实现»] }] (sources := [7024])

-- 协商 · 事先协商且平台酌情同意解除时，用户有权解除协议
def paragraph_7224 : Clause :=
  clause 7224 "4.2(4)" "43ce0808d056138c" [
    express .user .power .provider [.«解除协议»] { required := [.«事先协商», .«平台酌情同意解除»] },
    express .user .permission .provider [.«申请退款»]
      { required := [.«事先协商», .«平台酌情同意解除»] }] (sources := [7024])

-- 法定 · 其他法定解除权时，用户有权解除协议
def paragraph_7252 : Clause :=
  clause 7252 "4.2(5)" "684ce2368ad7a961" [
    express .user .power .provider [.«解除协议»] { required := [.«其他法定解除权»] },
    express .user .permission .provider [.«申请退款»] { required := [.«其他法定解除权»] }] (sources := [7024])

-- 核算 · 满足任一退费事由且已申请退款时，平台应核实后按使用情况等独立核算并安排退款
def paragraph_7275 : Clause :=
  clause 7275 "4.2@7275" "8b5417a035f9d098" [
    express .provider .duty .user [.«核实后按使用情况等独立核算并安排退款»] { required := [.«满足任一退费事由», .«已申请退款»] },
    express .provider .duty .user [.«原则原路退还付款人»]
      { required := [.«满足任一退费事由», .«已申请退款»],
        excluded := [.«双方另有约定»] }] (sources := [7094, 7164, 7192, 7224, 7252])

-- 下单 · 购买会员或续费时，用户应购买前阅读本条核对账号服务价格及期限
def paragraph_7358 : Clause :=
  clause 7358 "4.3" "e37e9da435f87766" [
    express .user .duty .provider [.«购买前阅读本条核对账号服务价格及期限»] { required := [.«购买会员或续费»] }]

-- 单项 · 额外付费提示
def paragraph_7435 : Clause :=
  clause 7435 "5@7435" "6ee154a8458ef75c" [] (reason := "额外付费提示")

-- 额外 · 已开通会员时，用户对应的效果为可享所列会员权益
def paragraph_7449 : Clause :=
  clause 7449 "5.1" "aa1137422b3d3fb9" [
    express .user .effect .provider [.«可享所列会员权益»] { required := [.«已开通会员»] },
    express .provider .effect .user [.«部分视频须另付费后观看»]
      { required := [.«版权特殊要求等»] }] (sources := [7435])
    (needs := ["本条第一款第一项"])

-- 电影 · 有可用观影券且该影片可用券时，用户可以观影券代替另付
def paragraph_7554 : Clause :=
  clause 7554 "5.1(1)" "f0af303ebc761e69" [
    express .user .permission .provider [.«以观影券代替另付»] { required := [.«有可用观影券», .«该影片可用券»] },
    express .user .permission .provider [.«在会员中心查券及期限»],
    express .user .duty .provider [.«另购券或付费点播»]
      { required := [.«选择需券或单片付费电影»],
        excluded := [.«有可用观影券»] },
    express .user .possibility .provider [.«会员折扣»] { required := [.«单点付费电影»] }] (sources := [7449])

-- 其他 · 用户可另付费后观看其他付费节目及内嵌服务
def paragraph_7719 : Clause :=
  clause 7719 "5.1(2)" "25af4f48b336302b" [
    express .user .permission .provider [.«另付费后观看其他付费节目及内嵌服务»]] (sources := [7449])

-- 增值 · 用户可会员或非会员加购礼包加更券等
def paragraph_7850 : Clause :=
  clause 7850 "5.1(3)" "f85e254fcd6f072a" [
    express .user .permission .provider [.«会员或非会员加购礼包加更券等»]] (sources := [7449])

-- 差异 · 平台可能依类型等级差别定价优惠
def paragraph_7923 : Clause :=
  clause 7923 "5.1@7923" "0cf18cca822ba1e4" [
    express .provider .possibility .user [.«依类型等级差别定价优惠»]] (sources := [7449])

-- 非会员 · 平台有权向非会员提供付费或任务解锁
def paragraph_7957 : Clause :=
  clause 7957 "5.1@7957" "7819c364bcd7de40" [
    express .provider .power .user [.«向非会员提供付费或任务解锁»],
    express .user .permission .provider [.«观看指定会员标记节目»]
      { required := [.«非会员», .«满足公布条件»] }] (sources := [7449])

-- 说明 · 需另收费时，平台应明显标注并页面说明
def paragraph_8119 : Clause :=
  clause 8119 "5.2" "6ee50dc93d9a261f" [
    express .provider .duty .user [.«明显标注并页面说明»] { required := [.«需另收费»] },
    express .user .duty .provider [.«阅读说明核实套餐价格再选购»] { required := [.«加购前»] }]

-- 单项时效 · 限期加购时，平台适用顺序为单项有效期
def paragraph_8236 : Clause :=
  clause 8236 "5.3" "c01a0b4854c1a8aa" [
    express .provider .priority .user [.«单项有效期»]
      { required := [.«限期加购»] }
      (takesPriority := ["购买页"]),
    express .provider .duty .user [.«明显标注期限»] { required := [.«限期加购»] },
    express .user .effect .provider [.«有效期从付款成功起算», .«视为接受时限»] { required := [.«限期加购», .«支付成功»] },
    express .user .permission .provider [.«查剩余有效期»] { required := [.«限期加购», .«支付成功»] },
    express .user .advice .provider [.«及时使用»] { required := [.«限期加购»] },
    express .provider .effect .user [.«期满不论用完与否不退款»] { required := [.«限期加购», .«单项期满»] },
    express .provider .power .user [.«将部分视频转为免费»] { required := [.«一定期限已过»] }] (needs := ["购买页"])

-- 行为 · 用户应遵守法律与公共秩序社会公德
def paragraph_8448 : Clause :=
  clause 8448 "1@8448" "116c901a4c1097fb" [
    express .user .duty .provider [.«遵守法律与公共秩序社会公德»],
    express .user .ban .provider [.«危害网安国安与国家利益», .«煽动颠覆分裂宣传恐怖极端民族仇恨歧视», .«传播暴力淫秽虚假信息扰乱秩序或侵权»],
    express .provider .power .user [.«随时无须预告终止服务»] { required := [.«合理认为存在所列行为», .«维护网安秩序等所需»] }]

-- 技术 · 平台可能权益福利因终端不同而异
def paragraph_8809 : Clause :=
  clause 8809 "2@8809" "92c9f8cc03668182" [
    express .provider .possibility .user [.«权益福利因终端不同而异»]] (needs := ["页面或终端支持说明"])

-- 调整 · 法规政策变化或版权要求或运营需要等时，平台有权全部部分调整权益套餐服务或续费标准等
def paragraph_8891 : Clause :=
  clause 8891 "3@8891" "707df13fda8b7167" [
    express .provider .power .user [.«全部部分调整权益套餐服务或续费标准等»]
      { alternatives := [.«法规政策变化», .«版权要求», .«运营需要等»] },
    express .provider .duty .user [.«页面或其他合理方式发布»] { required := [.«调整权益»] },
    express .provider .effect .user [.«发布后生效»] { required := [.«已发布权益调整»] },
    express .provider .effort .user [.«确保不损既有利益»] { required := [.«调整权益»] },
    express .user .advice .provider [.«阅读调整有异议联系客服»] { required := [.«调整权益»] }]

-- 跳转 · 点击外站视频源时，平台对应的效果为跳转且不构成会员权益
def paragraph_9163 : Clause :=
  clause 9163 "4@9163" "1fe69ed2dd007049" [
    express .provider .effect .user [.«跳转且不构成会员权益»] { required := [.«点击外站视频源»] },
    express .external .effect .provider [.«外站负责服务收费»] { required := [.«点击外站视频源»] }]

-- 续费 · 已购会员且已开自动续费时，平台可委托渠道届满前二十四小时及期后扣下期费
def paragraph_9297 : Clause :=
  clause 9297 "1@9297" "5d389eadedc3181c" [
    express .provider .permission .user [.«委托渠道届满前二十四小时及期后扣下期费»]
      { required := [.«已购会员», .«已开自动续费»] },
    express .provider .priority .user [.«自主渠道扣费周期»]
      { required := [.«渠道自行定期»] }
      (takesPriority := ["实际扣费时间"]),
    express .provider .effect .user [.«自动扣费服务实现»]
      { required := [.«已开自动续费», .«已绑账户», .«足额扣款成功»] }]
    (needs := ["实际扣费时间"])

-- 周期 · 用户可选择计费周期
def paragraph_9542 : Clause :=
  clause 9542 "2@9542" "aaae27153332c112" [
    express .user .permission .provider [.«选择计费周期»],
    express .provider .priority .user [.«计费周期»] (takesPriority := ["展示页面"])] (needs := ["展示页面"])

-- 提醒 · 拟发起续费时，平台应发起前五日短信或站内等提醒
def paragraph_9582 : Clause :=
  clause 9582 "3@9582" "eb82efd361be0933" [
    express .provider .duty .user [.«发起前五日短信或站内等提醒»] { required := [.«拟发起续费»] },
    express .user .permission .provider [.«自行选择取消续费»],
    express .user .effect .provider [.«视为同意不定期扣款尝试»] { required := [.«选择不取消»] },
    express .provider .duty .user [.«开通下一周期自动扣费服务»] { required := [.«扣款成功»] }]

-- 关闭 · 用户有权自主退订自动续费
def paragraph_9701 : Clause :=
  clause 9701 "@9701" "0a339c6f0dad7173" [
    express .user .power .provider [.«自主退订自动续费»]]

-- 苹果 · 苹果ID开通时，用户可在苹果订阅设置取消
def paragraph_9737 : Clause :=
  clause 9737 "4.1(1)" "215ba8abcf82c38f" [
    express .user .permission .provider [.«在苹果订阅设置取消»]
      { required := [.«苹果ID开通»] }] (sources := [9701])
    (needs := ["苹果解约步骤"])

-- 非苹果 · 非苹果端且客户端版本至少六点三时，用户可登录购买号经会员中心解约
def paragraph_9907 : Clause :=
  clause 9907 "4.1(2)" "d1696e6e812c9b4e" [
    express .user .permission .provider [.«登录购买号经会员中心解约»]
      { required := [.«非苹果端», .«客户端版本至少六点三»] }] (sources := [9701])

-- 电脑 · 电脑端时，用户可登录会员网页我的账户关闭
def paragraph_9979 : Clause :=
  clause 9979 "4.2@9979" "1f42fcd5c985d4c4" [
    express .user .permission .provider [.«登录会员网页我的账户关闭»]
      { required := [.«电脑端»] }] (sources := [9701])

-- 支付宝 · 支付宝订购时，用户可经支付宝自动扣款设置解约
def paragraph_10048 : Clause :=
  clause 10048 "4.3@10048" "8a3d08bdf8c93a80" [
    express .user .permission .provider [.«经支付宝自动扣款设置解约»]
      { required := [.«支付宝订购»] }] (sources := [9701])

-- 隐私 · 使用服务时，平台可按隐私政策采存用披露及保护
def paragraph_10124 : Clause :=
  clause 10124 "1@10124" "ca0292499ecb9881" [
    express .provider .permission .user [.«按隐私政策采存用披露及保护»] { required := [.«使用服务»] },
    express .user .advice .provider [.«完整阅读隐私政策»]] (needs := ["优酷隐私政策"])

-- 阅读 · 未满十八岁时，未成年人应监护指导下阅读使用
def paragraph_10303 : Clause :=
  clause 10303 "2@10303" "01ff4f0b6ca5077c" [
    express .minor .duty .provider [.«监护指导下阅读使用»] { required := [.«未满十八岁»] }]

-- 监护 · 监护人应指导安全上网
def paragraph_10367 : Clause :=
  clause 10367 "3@10367" "228e89c8b889b349" [
    express .guardian .duty .provider [.«指导安全上网»],
    express .guardian .duty .provider [.«监护人名义申请消费并引导监督»] { required := [.«同意未成年使用»] },
    express .minor .effect .provider [.«视为监护认可»] { required := [.«未成年行权履义»] }]

-- 提醒 · 未成年时，未成年人被建议善用网络区分现实防沉迷
def paragraph_10494 : Clause :=
  clause 10494 "4@10494" "52088e587dba1a0c" [
    express .minor .advice .provider [.«善用网络区分现实防沉迷»] { required := [.«未成年»] }]

-- 通知 · 平台可公告站内推送公众号邮件短信信函等通知
def paragraph_10570 : Clause :=
  clause 10570 "@10570" "8edd58ef7e32f3be" [
    express .provider .permission .user [.«公告站内推送公众号邮件短信信函等通知»],
    express .provider .effect .user [.«发送日视为送达»] { required := [.«会员通知发出»] },
    express .user .duty .provider [.«确保联系方式有效且及时更新»],
    express .user .liability .provider [.«相应损失及法律后果»] { required := [.«错误或未更新导致迟收»] }]

-- 中止终止 · 事由列举
def paragraph_10769 : Clause :=
  clause 10769 "1@10769" "79d47ea87ce7c9da" [] (reason := "事由列举")

-- 自主 · 到期未续或用户主动中止终止时，用户对应的效果为主动中止终止
def paragraph_10789 : Clause :=
  clause 10789 "1.1@10789" "fc943e1f6274d302" [
    express .user .effect .provider [.«主动中止终止»]
      { alternatives := [.«到期未续», .«用户主动中止终止»] }] (sources := [10769])

-- 违约 · 用户违约违规时，平台有权中止终止服务
def paragraph_10820 : Clause :=
  clause 10820 "1.2@10820" "52498935790e2a04" [
    express .provider .power .user [.«中止终止服务»] { required := [.«用户违约违规»] }] (sources := [10769])

-- 政府与外力 · 监管要求或不可抗力事件时，平台有权中止终止服务
def paragraph_10850 : Clause :=
  clause 10850 "1.3@10850" "0bd9e291dfbe7cda" [
    express .provider .power .user [.«中止终止服务»]
      { alternatives := [.«监管要求», .«不可抗力事件»] }] (sources := [10769])

-- 其他 · 其他依法应中止终止时，平台应中止终止服务
def paragraph_10891 : Clause :=
  clause 10891 "1.4" "0a9160820ce73ddc" [
    express .provider .duty .user [.«中止终止服务»] { required := [.«其他依法应中止终止»] }] (sources := [10769])

-- 提醒 · 中止或终止会员服务后时，平台有权发送特别提醒
def paragraph_10914 : Clause :=
  clause 10914 "2@10914" "a9072cef5e9d48c6" [
    express .provider .power .user [.«发送特别提醒»] { required := [.«中止或终止会员服务后»] },
    express .provider .noDuty .user [.«确保收到特别提示通知»] { required := [.«中止或终止会员服务后»] },
    express .user .permission .provider [.«咨询客服»] { alternatives := [.«无法登录», .«无法享受服务»] }]

-- 善后 · 中止终止共用后果
def paragraph_10974 : Clause :=
  clause 10974 "3@10974" "9f8f578c154ab9d6" [] (reason := "中止终止共用后果")

-- 责任 · 中止或终止会员服务后，排除法定责任时，平台声明免于承担对用户及第三人责任
def paragraph_10988 : Clause :=
  clause 10988 "3.1@10988" "2927b8d16deace5a" [
    express .provider .disclaimer .user [.«对用户及第三人责任»]
      { required := [.«中止或终止会员服务后»],
        excluded := [.«法定责任»] }] (sources := [10974])

-- 费用 · 中止或终止会员服务后，排除法律另定或本会员协议另定时，平台对应的效果为不退已收费用
def paragraph_11029 : Clause :=
  clause 11029 "3.2@11029" "a7b868f4114ed3fb" [
    express .provider .effect .user [.«不退已收费用»]
      { required := [.«中止或终止会员服务后»],
        excluded := [.«法律另定», .«本会员协议另定»] }] (sources := [10974])

-- 数据 · 中止或终止会员服务后时，平台应合理期内保留相关视频数据信息
def paragraph_11060 : Clause :=
  clause 11060 "3.3@11060" "346b314e4deb575c" [
    express .provider .duty .user [.«合理期内保留相关视频数据信息»] { required := [.«中止或终止会员服务后»] },
    express .provider .effect .user [.«其他权益依网站规定变更减少»]
      { required := [.«中止或终止会员服务后»] }] (sources := [10974])
    (needs := ["网站规定"])

-- 交易 · 中止或终止会员服务后且有在途交易时，平台有权合理判断继续或终止交易、决定退费或扣作违约金
def paragraph_11113 : Clause :=
  clause 11113 "3.4" "c566685c5768a363" [
    express .provider .power .user [.«合理判断继续或终止交易», .«决定退费或扣作违约金»]
      { required := [.«中止或终止会员服务后», .«有在途交易»] }] (sources := [10974])

-- 变更 · 拟变更协议规则等时，平台应依约通知
def paragraph_11180 : Clause :=
  clause 11180 "4@11180" "fd79b37358308f1a" [
    express .provider .duty .user [.«依约通知»] { required := [.«拟变更协议规则等»] },
    express .user .duty .provider [.«阅读选择是否继续»] { required := [.«拟变更协议规则等»] },
    express .user .permission .provider [.«接受服务表示接受调整»] { required := [.«同意变更»] },
    express .user .advice .provider [.«立即停用»] { required := [.«不同意变更»] },
    express .user .effect .provider [.«视为阅读理解同意»] { required := [.«变更后继续使用»] },
    express .parties .effect .provider [.«自文首修订日起生效»] { required := [.«会员协议更新»] },
    express .user .permission .provider [.«咨询客服»] { required := [.«对调整有疑问»] }]

-- 法律 · 双方对应的效果为适用中国法、部分与法律抵触无效不影响其他条款
def paragraph_11463 : Clause :=
  clause 11463 "1@11463" "3b22b3cb25932580" [
    express .parties .effect .provider [.«适用中国法», .«部分与法律抵触无效不影响其他条款»]]

-- 管辖 · 相关争议时，双方尽力友好协商
def paragraph_11540 : Clause :=
  clause 11540 "2@11540" "ad9f36772198d2a4" [
    express .parties .effort .provider [.«友好协商»] { required := [.«相关争议»] },
    express .parties .permission .provider [.«向被告所在地人民法院起诉»] { required := [.«相关争议», .«协商不成»] }]

-- 反馈 · 平台对应的效果为提供多种咨询投诉渠道
def paragraph_11606 : Clause :=
  clause 11606 "@11606" "b768552cf47112ae" [
    express .provider .effect .user [.«提供多种咨询投诉渠道»]]

-- 在线 · 用户可在线客服或在线反馈
def paragraph_11673 : Clause :=
  clause 11673 "九(1)" "7b1579b5a3968b91" [
    express .user .permission .provider [.«在线客服或在线反馈»]] (sources := [11606])

-- 电话 · 用户可拨打免费或会员业务电话
def paragraph_11698 : Clause :=
  clause 11698 "九(2)" "a81b19ca7fedec96" [
    express .user .permission .provider [.«拨打免费或会员业务电话»]] (sources := [11606])

-- 回应 · 收到反馈时，平台应尽快答复
def paragraph_11760 : Clause :=
  clause 11760 "@11760" "a3715e2845cfbf39" [
    express .provider .duty .user [.«尽快答复»] { required := [.«收到反馈»] }] (sources := [11606])

-- 效力 · 条款废止或条款无效或条款不可执行时，双方对应的效果为单条可分不影响余条
def paragraph_11784 : Clause :=
  clause 11784 "1@11784" "df47214941ee04ad" [
    express .parties .effect .provider [.«单条可分不影响余条»]
      { alternatives := [.«条款废止», .«条款无效», .«条款不可执行»] }]

-- 标题 · 双方对应的效果为标题不影响解释
def paragraph_11839 : Clause :=
  clause 11839 "2@11839" "f3d956d09d7a9b59" [
    express .parties .effect .provider [.«标题不影响解释»]]

-- 落款 · 优酷信息技术（北京）有限公司署名
def paragraph_11877 : Clause :=
  clause 11877 "2@11877" "6d2d6cd82e4d9f86" [] (reason := "优酷信息技术（北京）有限公司署名")

def agreement : Agreement where
  version := "alibaba-youku-vip-cn-4f4d6cd6c858141b"
  operator := "优酷信息技术（北京）有限公司"
  clauses := [
    paragraph_82, paragraph_143, paragraph_158, paragraph_207,
    paragraph_436, paragraph_562, paragraph_601, paragraph_614,
    paragraph_709, paragraph_734, paragraph_832, paragraph_888,
    paragraph_987, paragraph_1073, paragraph_1243, paragraph_1325,
    paragraph_1403, paragraph_1414, paragraph_1609, paragraph_1708,
    paragraph_1857, paragraph_1937, paragraph_2077, paragraph_2247,
    paragraph_2366, paragraph_2542, paragraph_2652, paragraph_2874,
    paragraph_3012, paragraph_3122, paragraph_3341, paragraph_3459,
    paragraph_3597, paragraph_3734, paragraph_3879, paragraph_3964,
    paragraph_4084, paragraph_4275, paragraph_4352, paragraph_4607,
    paragraph_4767, paragraph_4927, paragraph_5004, paragraph_5229,
    paragraph_5345, paragraph_5590, paragraph_5599, paragraph_5644,
    paragraph_5673, paragraph_5749, paragraph_5843, paragraph_6057,
    paragraph_6076, paragraph_6097, paragraph_6118, paragraph_6139,
    paragraph_6205, paragraph_6268, paragraph_6289, paragraph_6346,
    paragraph_6474, paragraph_6567, paragraph_6745, paragraph_6927,
    paragraph_7024, paragraph_7094, paragraph_7164, paragraph_7192,
    paragraph_7224, paragraph_7252, paragraph_7275, paragraph_7358,
    paragraph_7435, paragraph_7449, paragraph_7554, paragraph_7719,
    paragraph_7850, paragraph_7923, paragraph_7957, paragraph_8119,
    paragraph_8236, paragraph_8448, paragraph_8809, paragraph_8891,
    paragraph_9163, paragraph_9297, paragraph_9542, paragraph_9582,
    paragraph_9701, paragraph_9737, paragraph_9907, paragraph_9979,
    paragraph_10048, paragraph_10124, paragraph_10303, paragraph_10367,
    paragraph_10494, paragraph_10570, paragraph_10769, paragraph_10789,
    paragraph_10820, paragraph_10850, paragraph_10891, paragraph_10914,
    paragraph_10974, paragraph_10988, paragraph_11029, paragraph_11060,
    paragraph_11113, paragraph_11180, paragraph_11463, paragraph_11540,
    paragraph_11606, paragraph_11673, paragraph_11698, paragraph_11760,
    paragraph_11784, paragraph_11839, paragraph_11877]

end Lean4Terms.Corporations.Alibaba.Youku.CN.VIP.Effective20260714H4f4d6cd6
