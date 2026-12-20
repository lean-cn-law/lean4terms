import Lean4Terms.Domains.Terms.Agreement

namespace Lean4Terms.Corporations.Alibaba.UC.US.Privacy.Updated20261029H389ed5a6

open Lean4Terms.Agreements

-- 范围 · 平台对应的效果为涵盖UCBrowser及Turbo和Mini等关联服务
def paragraph_112 : Clause :=
  clause 112 "@112" "339ad80acd71d726" [
    express .provider .effect .user [.«涵盖UCBrowser及Turbo和Mini等关联服务»]]

-- 收集 · 引出信息类型及来源
def paragraph_657 : Clause :=
  clause 657 "@657" "3dfa130aef2427f3" [] (reason := "引出信息类型及来源")

-- 登录 · 创建账号或以谷歌登录时，用户对应的效果为授权收账号凭据邮箱头像等资料
def paragraph_752 : Clause :=
  clause 752 "@752" "c28c9917bc3bbf76" [
    express .user .effect .provider [.«授权收账号凭据邮箱头像等资料»] { alternatives := [.«创建账号», .«以谷歌登录»] },
    express .user .permission .provider [.«自选创建账号或无需登录使用浏览器服务»]]

-- 沟通 · 提供反馈或与客服聊天或邮件联系或参加调查或社媒联系时，平台可能按功能收集提示词音频联系方式等
def paragraph_1121 : Clause :=
  clause 1121 "@1121" "a11d55d81a670ac3" [
    express .provider .possibility .user [.«按功能收集提示词音频联系方式等»]
      { alternatives := [.«提供反馈», .«与客服聊天», .«邮件联系», .«参加调查», .«社媒联系»] }]

-- 笔记 · 自选使用AI笔记时，平台对应的效果为收集录制上传音频和生成文本用于转写摘要等
def paragraph_1434 : Clause :=
  clause 1434 "@1434" "cc8720e0814d1d6f" [
    express .provider .effect .user [.«收集录制上传音频和生成文本用于转写摘要等»] { required := [.«自选使用AI笔记»] },
    express .provider .ban .user [.«为该功能收集此类资料»] { excluded := [.«自选使用AI笔记»] }]

-- 付款 · 经服务订阅时，平台可能收集支付方式订阅项目金额历史等
def paragraph_1749 : Clause :=
  clause 1749 "@1749" "dc8364e1850b715f" [
    express .provider .possibility .user [.«收集支付方式订阅项目金额历史等»] { required := [.«经服务订阅»] }]

-- 其他 · 用户主动提供时，平台对应的效果为收集主动分享资料、可见论坛帖评论等提交内容
def paragraph_1980 : Clause :=
  clause 1980 "@1980" "ca91a15486f8a8b1" [
    express .provider .effect .user [.«收集主动分享资料», .«可见论坛帖评论等提交内容»] { required := [.«用户主动提供»] }]

-- 自动 · 使用服务时，平台可能自动收集所示信息
def paragraph_2290 : Clause :=
  clause 2290 "@2290" "e984b3b9d792ac20" [
    express .provider .possibility .user [.«自动收集所示信息»] { required := [.«使用服务»] }]

-- 设备 · 使用服务时，平台可能收设备硬件系统标识语言时间诊断等
def paragraph_2389 : Clause :=
  clause 2389 "@2389" "3d50ebcbda99a6dd" [
    express .provider .possibility .user [.«收设备硬件系统标识语言时间诊断等»]
      { required := [.«使用服务»] }] (sources := [2290])

-- 使用 · 使用服务时，平台可能收浏览搜索交互性能崩溃诊断等
def paragraph_2695 : Clause :=
  clause 2695 "@2695" "89e2d4f9f2b75806" [
    express .provider .possibility .user [.«收浏览搜索交互性能崩溃诊断等»]
      { required := [.«使用服务»] }] (sources := [2290])

-- 网络 · 使用服务时，平台可能收IP运营商网络状态等
def paragraph_2915 : Clause :=
  clause 2915 "@2915" "0f664443c967c786" [
    express .provider .possibility .user [.«收IP运营商网络状态等»]
      { required := [.«使用服务»] }] (sources := [2290])

-- 位置 · 访问位置类网站且已授权定位时，平台可能收集位置信息
def paragraph_3023 : Clause :=
  clause 3023 "@3023" "d38ebd6ad05433b3" [
    express .provider .possibility .user [.«收集位置信息»]
      { required := [.«访问位置类网站», .«已授权定位»] }] (sources := [2290])

-- 无痕 · 使用UC浏览网站时，平台可能用Cookie等采集访问搜索浏览识别设备便利登录
def paragraph_3170 : Clause :=
  clause 3170 "@3170" "0c7cc012147a5e93" [
    express .provider .possibility .user [.«用Cookie等采集访问搜索浏览识别设备便利登录»]
      { required := [.«使用UC浏览网站»] },
    express .user .permission .provider [.«随时删Cookie等或切换无痕»],
    express .provider .effect .user [.«设备不记搜索史和访问网站»] { required := [.«使用无痕模式»] },
    express .external .possibility .provider [.«运营商仍可见IP及浏览史»]
      { required := [.«使用无痕模式»] }] (sources := [2290])

-- 三方 · 平台可能从合作方等取得并合并资料
def paragraph_4307 : Clause :=
  clause 4307 "@4307" "8f4fbefdf680f16f" [
    express .provider .possibility .user [.«从合作方等取得并合并资料»],
    express .provider .possibility .user [.«按授权页获取邮箱头像等»] { required := [.«以谷歌登录»] }]

-- 组件 · 平台可能接入第三方SDK等
def paragraph_4734 : Clause :=
  clause 4734 "@4734" "57fe5d3e3edf12e3" [
    express .provider .possibility .user [.«接入第三方SDK等»],
    express .external .possibility .provider [.«收集处理用户信息»] { required := [.«第三方组件»] },
    express .parties .effect .provider [.«政策不适用第三方组件»],
    express .provider .disclaimer .user [.«第三方组件信息行为»],
    express .user .advice .provider [.«查第三方政策»]]

-- 谷歌 · 谷歌服务组件政策链接
def paragraph_5219 : Clause :=
  clause 5219 "@5219" "65cd2aca1e1f63af" [] (sources := [4734]) (needs := ["GooglePlayServiceSDK"]) (reason := "谷歌服务组件政策链接")

-- 脸书 · 脸书组件政策链接
def paragraph_5247 : Clause :=
  clause 5247 "@5247" "f935d93a0af81f42" [] (sources := [4734]) (needs := ["FacebookSDK"]) (reason := "脸书组件政策链接")

-- 归因 · 原文Appflyer组件政策链接
def paragraph_5264 : Clause :=
  clause 5264 "@5264" "6982994a466e88cc" [] (sources := [4734]) (needs := ["AppflyerSDK"]) (reason := "原文Appflyer组件政策链接")

-- 网页 · 用户访问相关网站时，第三方可能由网站直发位置文件等权限请求
def paragraph_5334 : Clause :=
  clause 5334 "@5334" "e038bf628550697a" [
    express .external .possibility .provider [.«由网站直发位置文件等权限请求»] { required := [.«用户访问相关网站»] },
    express .provider .effect .user [.«不接收网站直接请求的信息»] { required := [.«网站直发权限请求»] }]

-- 选择 · 用户可自行决定网站授权和管理权限
def paragraph_5846 : Clause :=
  clause 5846 "@5846" "b6f5c035d8dfe7f3" [
    express .user .permission .provider [.«自行决定网站授权和管理权限»],
    express .user .possibility .provider [.«无法使用相关功能»] { required := [.«拒绝网站授权»] }]

-- 用途 · 引入服务和后续处理目的
def paragraph_6401 : Clause :=
  clause 6401 "@6401" "907b69f09b6fcd57" [] (reason := "引入服务和后续处理目的")

-- 运营 · 平台可能提供分析维护浏览搜索账号聊天云盘VPN等服务、变动具体服务
def paragraph_6459 : Clause :=
  clause 6459 "5.a)" "3e52cc25a5603b90" [
    express .provider .possibility .user [.«提供分析维护浏览搜索账号聊天云盘VPN等服务», .«变动具体服务»]] (sources := [6401])

-- 笔记 · 自选使用AI笔记时，平台可能处理录音生成转录摘要等所请求结果
def paragraph_6660 : Clause :=
  clause 6660 "5.b)" "808dfef78b3a12ac" [
    express .provider .possibility .user [.«处理录音生成转录摘要等所请求结果»] { required := [.«自选使用AI笔记»] },
    express .provider .effect .user [.«使用新加坡阿里云处理»]
      { required := [.«自选使用AI笔记»] }] (sources := [6401])

-- 研究 · 平台可能用于改进服务和研发
def paragraph_6944 : Clause :=
  clause 6944 "5.c)" "4dbd8f12037bd5bf" [
    express .provider .possibility .user [.«用于改进服务和研发»]] (sources := [6401])

-- 安全 · 平台可能防恶意网站及欺诈
def paragraph_7030 : Clause :=
  clause 7030 "5.d)" "e5d6bba9f7709899" [
    express .provider .possibility .user [.«防恶意网站及欺诈»]] (sources := [6401])

-- 测量 · 平台可能测评改进服务功能
def paragraph_7089 : Clause :=
  clause 7089 "5.e)" "7036b2e8dcea27ba" [
    express .provider .possibility .user [.«测评改进服务功能»]] (sources := [6401])

-- 客服 · 平台可能提供客户及技术支持
def paragraph_7144 : Clause :=
  clause 7144 "5.f)" "71c4e0dc7694fae3" [
    express .provider .possibility .user [.«提供客户及技术支持»]] (sources := [6401])

-- 统计 · 平台可能统计报告监测性能与技术问题
def paragraph_7199 : Clause :=
  clause 7199 "5.g)" "ec0fea840112abfe" [
    express .provider .possibility .user [.«统计报告监测性能与技术问题»]] (sources := [6401])

-- 发布 · 平台可能发布非个人汇总资料
def paragraph_7325 : Clause :=
  clause 7325 "5.h)" "718651df7636879e" [
    express .provider .possibility .user [.«发布非个人汇总资料»]] (sources := [6401])

-- 通知 · 平台可能发送服务公告
def paragraph_7397 : Clause :=
  clause 7397 "5.i)" "625ec7503ae62504" [
    express .provider .possibility .user [.«发送服务公告»]] (sources := [6401])

-- 显示 · 平台可能适配内容展示
def paragraph_7473 : Clause :=
  clause 7473 "5.j)" "eb7922127b0d3659" [
    express .provider .possibility .user [.«适配内容展示»]] (sources := [6401])

-- 营销 · 用户同意或另有合法依据时，平台可能提供相关营销调查广告
def paragraph_7601 : Clause :=
  clause 7601 "5.k)" "8267ad18f639e8db" [
    express .provider .possibility .user [.«提供相关营销调查广告»]
      { alternatives := [.«用户同意», .«另有合法依据»] }] (sources := [6401])

-- 程序 · 平台可能用于法律义务程序和确立行使维护合法权利
def paragraph_7839 : Clause :=
  clause 7839 "5.l)" "71c9d6e2fdc9dede" [
    express .provider .possibility .user [.«用于法律义务程序和确立行使维护合法权利»]] (sources := [6401])

-- 保护 · 平台可能遵法保护各方权益隐私财产安全
def paragraph_7997 : Clause :=
  clause 7997 "5.m)" "9bf235c06a74c786" [
    express .provider .possibility .user [.«遵法保护各方权益隐私财产安全»]] (sources := [6401])

-- 撤回 · 基于同意处理时，用户可随时联系撤回同意
def paragraph_8111 : Clause :=
  clause 8111 "5.n)" "9c2aa76f99b63946" [
    express .user .permission .provider [.«随时联系撤回同意»] { required := [.«基于同意处理»] },
    express .user .effect .provider [.«不影响此前获授权处理的合法性»]
      { required := [.«已撤回授权»] }] (sources := [6401])

-- 共享 · 排除下列共享场景或用户另行同意时，平台不得与他人共享用户信息
def paragraph_8406 : Clause :=
  clause 8406 "@8406" "8b3863b72d858a49" [
    express .provider .ban .user [.«与他人共享用户信息»] { excluded := [.«下列共享场景», .«用户另行同意»] }]

-- 广告 · 平台可能分享设备和网络信息给广告平台
def paragraph_8534 : Clause :=
  clause 8534 "@8534" "008b95767d0f4e7a" [
    express .provider .possibility .user [.«分享设备和网络信息给广告平台»],
    express .user .advice .provider [.«查第三方广告商隐私政策»]]

-- 谷歌 · 谷歌广告隐私链接
def paragraph_8901 : Clause :=
  clause 8901 "@8901" "9be7e1b6ceb49ec5" [] (sources := [8534]) (needs := ["GooglePrivacy"]) (reason := "谷歌广告隐私链接")

-- 脸书 · 脸书广告隐私链接
def paragraph_8941 : Clause :=
  clause 8941 "@8941" "15523548a24cef04" [] (sources := [8534]) (needs := ["FacebookPrivacy"]) (reason := "脸书广告隐私链接")

-- 广告 · Intowow广告隐私链接
def paragraph_8990 : Clause :=
  clause 8990 "@8990" "d7668bf065c3d867" [] (sources := [8534]) (needs := ["IntowowPrivacy"]) (reason := "Intowow广告隐私链接")

-- 受托 · 对方代为提供服务时，平台可能与受托服务商共享姓名联系等资料
def paragraph_9047 : Clause :=
  clause 9047 "@9047" "2446013da45ef3db" [
    express .provider .possibility .user [.«与受托服务商共享姓名联系等资料»] { required := [.«对方代为提供服务»] }]

-- 搜索 · 受托搜索服务时，平台可能与受托服务商共享姓名联系等资料
def paragraph_9256 : Clause :=
  clause 9256 "@9256" "f0f0102e01ec0067" [
    express .provider .possibility .user [.«与受托服务商共享姓名联系等资料»]
      { required := [.«受托搜索服务»] }] (sources := [9047])

-- 支持 · 受托技术运营支持时，平台可能与受托服务商共享姓名联系等资料
def paragraph_9284 : Clause :=
  clause 9284 "@9284" "d30e72697489b968" [
    express .provider .possibility .user [.«与受托服务商共享姓名联系等资料»]
      { required := [.«受托技术运营支持»] }] (sources := [9047])

-- 主机 · 受托云托管时，平台可能与受托服务商共享姓名联系等资料
def paragraph_9330 : Clause :=
  clause 9330 "@9330" "1b02a480164c0d15" [
    express .provider .possibility .user [.«与受托服务商共享姓名联系等资料»]
      { required := [.«受托云托管»] }] (sources := [9047])

-- 语音 · 受托语音识别时，平台可能与受托服务商共享姓名联系等资料
def paragraph_9362 : Clause :=
  clause 9362 "@9362" "45dfbdc1055ea04a" [
    express .provider .possibility .user [.«与受托服务商共享姓名联系等资料»]
      { required := [.«受托语音识别»] }] (sources := [9047])

-- 功能 · 受托分析数据或支持网站功能时，平台可能与受托服务商共享姓名联系等资料
def paragraph_9411 : Clause :=
  clause 9411 "@9411" "1ea31f5c15fe4f5d" [
    express .provider .possibility .user [.«与受托服务商共享姓名联系等资料»]
      { required := [.«受托分析数据或支持网站功能»] }] (sources := [9047])

-- 客服 · 受托客服与信息处理时，平台可能与受托服务商共享姓名联系等资料
def paragraph_9501 : Clause :=
  clause 9501 "@9501" "d8ecad7c6dabe3fd" [
    express .provider .possibility .user [.«与受托服务商共享姓名联系等资料»]
      { required := [.«受托客服与信息处理»] }] (sources := [9047])

-- 限制 · 服务商获资料时，第三方不得为向平台提供服务以外目的分享使用
def paragraph_9584 : Clause :=
  clause 9584 "@9584" "6279f81ca43c546a" [
    express .external .ban .provider [.«为向平台提供服务以外目的分享使用»] { required := [.«服务商获资料»] }]

-- 关联 · 平台可能向控制被控制或共控方披露个人信息
def paragraph_9773 : Clause :=
  clause 9773 "@9773" "ccb13fbbe3982dbb" [
    express .provider .possibility .user [.«向控制被控制或共控方披露个人信息»],
    express .external .possibility .provider [.«依政策相容方式处理»] { required := [.«关联方取得披露信息»] }]

-- 笔记 · 自选使用AI笔记时，平台对应的效果为委托新加坡阿里云在新加坡处理录音内容
def paragraph_10058 : Clause :=
  clause 10058 "@10058" "02a79f72bfb8b8fd" [
    express .provider .effect .user [.«委托新加坡阿里云在新加坡处理录音内容»] { required := [.«自选使用AI笔记»] },
    express .external .duty .provider [.«仅代表平台按指令处理»] { required := [.«受托处理AI笔记»] },
    express .provider .ban .user [.«使用笔记信息训练AI模型»] { required := [.«自选使用AI笔记»] },
    express .external .ban .provider [.«使用笔记信息训练AI模型»] { required := [.«受托处理AI笔记»] }]

-- 交易 · 战略交易或重组或破产或接管或更换服务方时，平台可能相关程序中分享个人信息
def paragraph_10511 : Clause :=
  clause 10511 "@10511" "2b72526b5d8a3e60" [
    express .provider .possibility .user [.«相关程序中分享个人信息»]
      { alternatives := [.«战略交易», .«重组», .«破产», .«接管», .«更换服务方»] }]

-- 法定 · 法律要求时，平台可能向政府司法机关或他方提供含使用信息的个人信息
def paragraph_10759 : Clause :=
  clause 10759 "@10759" "8d2ae79c255b3b66" [
    express .provider .possibility .user [.«向政府司法机关或他方提供含使用信息的个人信息»] { required := [.«法律要求»] }]

-- 机关 · 法律要求，传票或法院令或执法或政府协作请求时，平台可能向政府司法机关或他方提供含使用信息的个人信息
def paragraph_10944 : Clause :=
  clause 10944 "e).(i)" "940975aca7b69f79" [
    express .provider .possibility .user [.«向政府司法机关或他方提供含使用信息的个人信息»]
      { required := [.«法律要求»],
        alternatives := [.«传票或法院令», .«执法或政府协作请求»] }] (sources := [10759])

-- 权利 · 法律要求且确立或行使权利时，平台可能向政府司法机关或他方提供含使用信息的个人信息
def paragraph_11065 : Clause :=
  clause 11065 "e).(ii)" "58213818e1af5761" [
    express .provider .possibility .user [.«向政府司法机关或他方提供含使用信息的个人信息»]
      { required := [.«法律要求», .«确立或行使权利»] }] (sources := [10759])

-- 抗辩 · 法律要求，抗辩主张或法律其他要求时，平台可能向政府司法机关或他方提供含使用信息的个人信息
def paragraph_11113 : Clause :=
  clause 11113 "e).(iii)" "cb915cf607b9dcf9" [
    express .provider .possibility .user [.«向政府司法机关或他方提供含使用信息的个人信息»]
      { required := [.«法律要求»],
        alternatives := [.«抗辩主张», .«法律其他要求»] }] (sources := [10759])

-- 执行 · 平台认为适当，调查预防不法欺诈等或保护各方权利财产安全或遵法或配合执法或执行站点协议政策时，平台可能披露个人信息
def paragraph_11184 : Clause :=
  clause 11184 "@11184" "ee215e965ecb3a9d" [
    express .provider .possibility .user [.«披露个人信息»]
      { required := [.«平台认为适当»],
        alternatives := [.«调查预防不法欺诈等», .«保护各方权利财产安全», .«遵法或配合执法», .«执行站点协议政策»] }]

-- 汇总 · 去个人识别的汇总信息时，平台可能公开或向伙伴分享
def paragraph_11633 : Clause :=
  clause 11633 "@11633" "3554834ca8df4614" [
    express .provider .possibility .user [.«公开或向伙伴分享»] { required := [.«去个人识别的汇总信息»] }]

-- 留存 · 平台不得超服务或争议安全合规等正当目的所需保存
def paragraph_11900 : Clause :=
  clause 11900 "@11900" "205591db38a550c4" [
    express .provider .ban .user [.«超服务或争议安全合规等正当目的所需保存»]]

-- 需求 · 确定保留期时，平台可能考量服务必要性
def paragraph_12152 : Clause :=
  clause 12152 "@12152" "b42392cd74a4a603" [
    express .provider .possibility .user [.«考量服务必要性»]
      { required := [.«确定保留期»] }] (sources := [11900])

-- 敏感 · 确定保留期时，平台可能考量敏感性
def paragraph_12224 : Clause :=
  clause 12224 "@12224" "c95e14ea2e40a13a" [
    express .provider .possibility .user [.«考量敏感性»] { required := [.«确定保留期»] }] (sources := [11900])

-- 危害 · 确定保留期时，平台可能考量未授权使用披露风险
def paragraph_12260 : Clause :=
  clause 12260 "@12260" "e31124bf74bc16cf" [
    express .provider .possibility .user [.«考量未授权使用披露风险»]
      { required := [.«确定保留期»] }] (sources := [11900])

-- 法律 · 确定保留期时，平台可能考量法律要求
def paragraph_12321 : Clause :=
  clause 12321 "@12321" "0c258000fa58f492" [
    express .provider .possibility .user [.«考量法律要求»]
      { required := [.«确定保留期»] }] (sources := [11900])

-- 跨境 · 平台可能转往居住国以外并存储或由工作人员和服务商处理
def paragraph_12370 : Clause :=
  clause 12370 "@12370" "24f3a791462125b0" [
    express .provider .possibility .user [.«转往居住国以外并存储或由工作人员和服务商处理»],
    express .user .effect .provider [.«同意数据转往居住国以外»] { required := [.«使用服务»] }]

-- 保护 · 平台尽力用行业标准合理保护
def paragraph_12737 : Clause :=
  clause 12737 "@12737" "411f941d2ea8e989" [
    express .provider .effort .user [.«用行业标准合理保护»],
    express .provider .disclaimer .user [.«绝对安全保证»]]

-- 笔记 · 自选使用AI笔记时，平台应要求受托方限所请服务且保密安全处理
def paragraph_13109 : Clause :=
  clause 13109 "@13109" "351023c7a029002e" [
    express .provider .duty .user [.«要求受托方限所请服务且保密安全处理»] { required := [.«自选使用AI笔记»] },
    express .external .ban .provider [.«使用笔记信息训练AI模型»] { required := [.«受托处理AI笔记»] }]

-- 查改 · 已创建账号时，用户可查改账号资料
def paragraph_13444 : Clause :=
  clause 13444 "@13444" "2c6054f9bdfbe095" [
    express .user .permission .provider [.«查改账号资料»] { required := [.«已创建账号»] },
    express .provider .possibility .user [.«先验证身份»] { required := [.«更改或更新资料»] },
    express .provider .possibility .user [.«依法仍需存储信息»] { required := [.«已终止使用»] }]

-- 停用 · 平台可能技术上无法判断是否停用或已删移动应用
def paragraph_13768 : Clause :=
  clause 13768 "@13768" "586766e2c4971e60" [
    express .provider .possibility .user [.«技术上无法判断是否停用或已删移动应用»],
    express .provider .power .user [.«移除账号与提交资料»]
      { required := [.«长期未使用服务»],
        alternatives := [.«技术上无法判断是否停用», .«移动应用技术上无法判断是否卸载»] }]

-- 儿童 · 排除父母同意或适用法另允许时，平台不得明知收集儿童信息
def paragraph_14191 : Clause :=
  clause 14191 "@14191" "3d84f44a6f0edbec" [
    express .provider .ban .user [.«明知收集儿童信息»] { excluded := [.«父母同意», .«适用法另允许»] },
    express .provider .duty .user [.«立即采取合规措施»] { required := [.«发现误收儿童信息»] },
    express .provider .possibility .user [.«删除儿童信息»] { required := [.«发现误收儿童信息»] }]

-- 排除 · 双方对应的效果为政策适用全部UCWeb服务排除其他提供者服务及广告商处理
def paragraph_14564 : Clause :=
  clause 14564 "@14564" "b20eaa44b7270eaa" [
    express .parties .effect .provider [.«政策适用全部UCWeb服务排除其他提供者服务及广告商处理»],
    express .user .advice .provider [.«查相关第三方政策»]]

-- 修改 · 平台有权可通知或不通知修改政策
def paragraph_15295 : Clause :=
  clause 15295 "@15295" "ebaa43c36ac5415e" [
    express .provider .power .user [.«可通知或不通知修改政策»],
    express .provider .duty .user [.«在站点张贴更新版»] { required := [.«修改政策»] },
    express .user .duty .provider [.«定期查阅政策»] { required := [.«使用服务»] },
    express .user .ban .provider [.«使用服务»]
      { alternatives := [.«不同意服务条款», .«不同意隐私政策»] }]
    (needs := ["服务条款@AUU"])

-- 联系 · 用户可按所列邮箱联系
def paragraph_15739 : Clause :=
  clause 15739 "@15739" "323cfe3fdedab3f3" [
    express .user .permission .provider [.«按所列邮箱联系»],
    express .user .permission .provider [.«向有关隐私监管机关投诉»] { alternatives := [.«不满意回复», .«认为处理不合规»] }]

def agreement : Agreement where
  version := "alibaba-uc-privacy-us-389ed5a67a8a8d73"
  operator := "UCWeb Singapore Pte. Ltd."
  clauses := [
    paragraph_112, paragraph_657, paragraph_752, paragraph_1121,
    paragraph_1434, paragraph_1749, paragraph_1980, paragraph_2290,
    paragraph_2389, paragraph_2695, paragraph_2915, paragraph_3023,
    paragraph_3170, paragraph_4307, paragraph_4734, paragraph_5219,
    paragraph_5247, paragraph_5264, paragraph_5334, paragraph_5846,
    paragraph_6401, paragraph_6459, paragraph_6660, paragraph_6944,
    paragraph_7030, paragraph_7089, paragraph_7144, paragraph_7199,
    paragraph_7325, paragraph_7397, paragraph_7473, paragraph_7601,
    paragraph_7839, paragraph_7997, paragraph_8111, paragraph_8406,
    paragraph_8534, paragraph_8901, paragraph_8941, paragraph_8990,
    paragraph_9047, paragraph_9256, paragraph_9284, paragraph_9330,
    paragraph_9362, paragraph_9411, paragraph_9501, paragraph_9584,
    paragraph_9773, paragraph_10058, paragraph_10511, paragraph_10759,
    paragraph_10944, paragraph_11065, paragraph_11113, paragraph_11184,
    paragraph_11633, paragraph_11900, paragraph_12152, paragraph_12224,
    paragraph_12260, paragraph_12321, paragraph_12370, paragraph_12737,
    paragraph_13109, paragraph_13444, paragraph_13768, paragraph_14191,
    paragraph_14564, paragraph_15295, paragraph_15739]

end Lean4Terms.Corporations.Alibaba.UC.US.Privacy.Updated20261029H389ed5a6
