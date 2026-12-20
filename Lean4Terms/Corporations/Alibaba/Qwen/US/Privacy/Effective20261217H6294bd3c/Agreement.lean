import Lean4Terms.Domains.Terms.Agreement

namespace Lean4Terms.Corporations.Alibaba.Qwen.US.Privacy.Effective20261217H6294bd3c

open Lean4Terms.Agreements

-- 范围 · 平台对应的效果为不适用所访问第三方独立服务
def paragraph_63 : Clause :=
  clause 63 "@63" "cfb842e722feb106" [
    express .provider .effect .user [.«不适用所访问第三方独立服务»],
    express .provider .disclaimer .user [.«第三方独立产品服务责任»],
    express .user .advice .provider [.«查第三方政策»]]

-- 载体 · 应用网站桌面端及指定平台
def paragraph_646 : Clause :=
  clause 646 "@646" "eeb63fd0b334ba57" [] (reason := "应用网站桌面端及指定平台")

-- 主体 · 新加坡Nth为控制者
def paragraph_921 : Clause :=
  clause 921 "@921" "c45441b26e7d3a58" [
    express .user .permission .provider [.«隐私邮箱或帮助中心查询»]]

-- 接受 · 个人数据关联已识别或可识别自然人
def paragraph_1216 : Clause :=
  clause 1216 "@1216" "aba00559d17812f8" [
    express .user .advice .provider [.«安装注册时阅读»],
    express .user .effect .provider [.«同意处理做法»] { alternatives := [.«下载», .«注册», .«使用服务»] },
    express .user .ban .provider [.«使用服务»] { required := [.«不同意»] },
    express .provider .possibility .user [.«定期更新»],
    express .user .effect .provider [.«接受更新»] { required := [.«更新后继续使用»] }]

-- 分类 · 收集范围依互动
def paragraph_1765 : Clause :=
  clause 1765 "@1765" "168e0aa2c83d4bdb" [] (reason := "收集范围依互动")

-- 提供 · 以下为用户提供的个人数据
def paragraph_1937 : Clause :=
  clause 1937 "@1937" "bca514fc143c6a33" [] (reason := "以下为用户提供的个人数据")

-- 内容 · 使用服务时，平台对应的效果为按功能收提示文本文件图像音视频
def paragraph_2004 : Clause :=
  clause 2004 "@2004" "0028a44e82e96cdd" [
    express .provider .effect .user [.«按功能收提示文本文件图像音视频»] { required := [.«使用服务»] },
    express .provider .possibility .user [.«收集录音录像»]
      { required := [.«使用语音音视频功能»] }] (sources := [1937])

-- 敏感 · 排除有意要求必要处理时，用户不得提交上传自己或他人健康证件财务精准定位种族生物识别等敏感数据
def paragraph_2288 : Clause :=
  clause 2288 "@2288" "e02a29b9fe00043c" [
    express .user .ban .provider [.«提交上传自己或他人健康证件财务精准定位种族生物识别等敏感数据»] { excluded := [.«有意要求必要处理»] }]

-- 注册 · 注册或需提供个人数据时，平台可能收姓名邮箱昵称头像等
def paragraph_2578 : Clause :=
  clause 2578 "@2578" "367e30c4842c66c0" [
    express .provider .possibility .user [.«收姓名邮箱昵称头像等»] { alternatives := [.«注册», .«需提供个人数据»] },
    express .provider .effect .user [.«依设置收第三方昵称邮箱或账号标识»] { required := [.«谷歌苹果或GitHub注册登录»] },
    express .user .advice .provider [.«查看平台隐私与数据政策»]] (sources := [1937])

-- 反馈 · 提供反馈时，平台对应的效果为收问题描述图片反馈文件
def paragraph_3253 : Clause :=
  clause 3253 "@3253" "c6fa3fcfb2ef24cd" [
    express .provider .effect .user [.«收问题描述图片反馈文件»] { required := [.«提供反馈»] },
    express .provider .effect .user [.«存相关对话作为反馈组成»]
      { required := [.«点击赞踩评价输出»] }] (sources := [1937])

-- 沟通 · 联系公司时，平台可能收姓名联系方式及消息内容
def paragraph_3670 : Clause :=
  clause 3670 "@3670" "12f40e4da0603897" [
    express .provider .possibility .user [.«收姓名联系方式及消息内容»]
      { required := [.«联系公司»] }] (sources := [1937])

-- 第三方 · 提供第三人个人信息时，用户应保证获第三人同意提供及按政策收用披露
def paragraph_3858 : Clause :=
  clause 3858 "@3858" "e992755d5b6a97ad" [
    express .user .duty .provider [.«保证获第三人同意提供及按政策收用披露»] { required := [.«提供第三人个人信息»] }]

-- 准确 · 用户应确保资料真实完整准确正确
def paragraph_4233 : Clause :=
  clause 4233 "@4233" "4986e8f1c28ed427" [
    express .user .duty .provider [.«确保资料真实完整准确正确»],
    express .provider .possibility .user [.«无法提供请求服务»] { required := [.«资料不符合要求»] }]

-- 自动 · 为提供改进产品使用期间自动收集
def paragraph_4472 : Clause :=
  clause 4472 "@4472" "3fcea4daaa499279" [] (reason := "为提供改进产品使用期间自动收集")

-- 设备 · 使用服务时，平台可能自动收设备型号系统版本语言设置网络地址粗略位置浏览器等
def paragraph_4586 : Clause :=
  clause 4586 "@4586" "754b5e06289c9a69" [
    express .provider .possibility .user [.«自动收设备型号系统版本语言设置网络地址粗略位置浏览器等»]
      { required := [.«使用服务»] }] (sources := [4472])

-- 使用 · 使用服务时，平台可能自动收功能内容行为时区国家设备网络访问时间等
def paragraph_4968 : Clause :=
  clause 4968 "@4968" "b817d201dfd4c32a" [
    express .provider .possibility .user [.«自动收功能内容行为时区国家设备网络访问时间等»]
      { required := [.«使用服务»] }] (sources := [4472])

-- 日志 · 使用服务时，平台可能自动收地址浏览器设置请求时间交互方式
def paragraph_5272 : Clause :=
  clause 5272 "@5272" "a3c2079158082281" [
    express .provider .possibility .user [.«自动收地址浏览器设置请求时间交互方式»]
      { required := [.«使用服务»] }] (sources := [4472])

-- 网站 · 使用服务时，平台可能网站用Cookie等运行改进
def paragraph_5508 : Clause :=
  clause 5508 "@5508" "5a466b79394ce21b" [
    express .provider .possibility .user [.«网站用Cookie等运行改进»]
      { required := [.«使用服务»] }] (sources := [4472])
    (needs := ["第三节"])

-- 外部 · 第三方注册登录时，平台可能取用户名邮箱令牌等
def paragraph_5781 : Clause :=
  clause 5781 "@5781" "9d7a138c7e02434c" [
    express .provider .possibility .user [.«取用户名邮箱令牌等»] { required := [.«第三方注册登录»] }]

-- 推广 · 推广运营时，平台可能从广告分析伙伴其他用户或第三方获取
def paragraph_6067 : Clause :=
  clause 6067 "@6067" "985ade3ea83935f3" [
    express .provider .possibility .user [.«从广告分析伙伴其他用户或第三方获取»] { required := [.«推广运营»] }]

-- 目的 · 以下限运营提供维护改进所需
def paragraph_6280 : Clause :=
  clause 6280 "@6280" "6cb65b6b2c928c36" [] (reason := "以下限运营提供维护改进所需")

-- 运行 · 运营服务必要时，平台可能用于AI功能账户管理验证及生成回应
def paragraph_6432 : Clause :=
  clause 6432 "@6432" "0290fd484a14e9e5" [
    express .provider .possibility .user [.«用于AI功能账户管理验证及生成回应»]
      { required := [.«运营服务必要»] }] (sources := [6280])

-- 个性 · 个性服务必要时，平台可能保留记忆等用于个性化回复
def paragraph_6814 : Clause :=
  clause 6814 "@6814" "f97674d71acdb3cf" [
    express .provider .possibility .user [.«保留记忆等用于个性化回复»]
      { required := [.«个性服务必要»] }] (sources := [6280])

-- 沟通 · 沟通支持必要时，平台可能发送通知管理消息及响应请求
def paragraph_7043 : Clause :=
  clause 7043 "@7043" "93318a97a2c362a5" [
    express .provider .possibility .user [.«发送通知管理消息及响应请求»]
      { required := [.«沟通支持必要»] }] (sources := [6280])

-- 安全 · 安全防滥用必要时，平台可能保障稳定调查处理违反法规协议政策
def paragraph_7252 : Clause :=
  clause 7252 "@7252" "30784d2fe756dd87" [
    express .provider .possibility .user [.«保障稳定调查处理违反法规协议政策»]
      { required := [.«安全防滥用必要»] }] (sources := [6280])
    (needs := ["服务协议@AQA", "使用政策@AQL"])

-- 改进 · 产品改进必要时，平台可能分析使用研究开发测试新功能优化体验
def paragraph_7497 : Clause :=
  clause 7497 "@7497" "3260fe31fc9a3c11" [
    express .provider .possibility .user [.«分析使用研究开发测试新功能优化体验»]
      { required := [.«产品改进必要»] }] (sources := [6280])

-- 训练 · 已去标识且无法合理关联个人时，平台可能使用去标识内容与反馈训练改进
def paragraph_7706 : Clause :=
  clause 7706 "@7706" "1f56a6721346d1a9" [
    express .provider .possibility .user [.«使用去标识内容与反馈训练改进»] { required := [.«已去标识», .«无法合理关联个人»] },
    express .provider .ban .user [.«使用仍可合理关联的数据训练»]]

-- 营销 · 法律允许或用户同意时，平台可能发营销推广信息
def paragraph_7992 : Clause :=
  clause 7992 "@7992" "de91d50df2f1a725" [
    express .provider .possibility .user [.«发营销推广信息»] { alternatives := [.«法律允许», .«用户同意»] },
    express .user .permission .provider [.«随时链接或联系退订»]]

-- 保护 · 合规或保护必要时，平台可能为法律监管及己方用户或相关人权益安全财产处理
def paragraph_8298 : Clause :=
  clause 8298 "@8298" "a7453372fc741762" [
    express .provider .possibility .user [.«为法律监管及己方用户或相关人权益安全财产处理»]
      { required := [.«合规或保护必要»] }] (sources := [6280])

-- 纠纷 · 争议处理必要时，平台可能为调查解决索赔诉讼及维护合同法定权义处理
def paragraph_8602 : Clause :=
  clause 8602 "@8602" "2fb364fcbd83cd2d" [
    express .provider .possibility .user [.«为调查解决索赔诉讼及维护合同法定权义处理»]
      { required := [.«争议处理必要»] }] (sources := [6280])

-- 汇总 · 正当经营分析研究时，平台可能汇总或去标识至无法合理识别
def paragraph_8983 : Clause :=
  clause 8983 "@8983" "f6e074973b44d9a6" [
    express .provider .possibility .user [.«汇总或去标识至无法合理识别»] { required := [.«正当经营分析研究»] },
    express .provider .ban .user [.«基于自动处理或画像作法律或类似重大影响决定»]]

-- 表格 · 目的类别依据依适用法列示，以下为企业列明依据
def paragraph_9357 : Clause :=
  clause 9357 "@9357" "ee407d911125a3e2" [] (reason := "目的类别依据依适用法列示，以下为企业列明依据")

-- 表头 · 处理目的
def paragraph_9536 : Clause :=
  clause 9536 "@9536" "aa1182f48992c6c2" [] (reason := "处理目的")

-- 表头 · 所涉类型
def paragraph_9556 : Clause :=
  clause 9556 "@9556" "780eb861eb01cf06" [] (reason := "所涉类型")

-- 表头 · 对应基础
def paragraph_9588 : Clause :=
  clause 9588 "@9588" "28d62186bed07540" [] (reason := "对应基础")

-- 经营 · 含账号登录及响应
def paragraph_9600 : Clause :=
  clause 9600 "@9600" "d8ac55ecb064db01" [] (reason := "含账号登录及响应")

-- 数据 · 提供维护运行服务时，平台对应的效果为账号内容反馈通信日志使用及Cookie
def paragraph_9727 : Clause :=
  clause 9727 "@9727" "a253ea33e0fade17" [
    express .provider .effect .user [.«账号内容反馈通信日志使用及Cookie»]
      { required := [.«提供维护运行服务»] }] (sources := [9600])

-- 依据 · 提供维护运行服务时，平台对应的效果为列履约
def paragraph_9827 : Clause :=
  clause 9827 "@9827" "e035a5072d712533" [
    express .provider .effect .user [.«列履约»] { required := [.«提供维护运行服务»] }] (sources := [9600])

-- 影音 · 语音音视频
def paragraph_9853 : Clause :=
  clause 9853 "@9853" "d38d25c798a01997" [] (reason := "语音音视频")

-- 数据 · 使用语音音视频功能时，平台对应的效果为账号内容日志使用及Cookie
def paragraph_9895 : Clause :=
  clause 9895 "@9895" "f7165790c4fde15a" [
    express .provider .effect .user [.«账号内容日志使用及Cookie»]
      { required := [.«使用语音音视频功能»] }] (sources := [9853])

-- 依据 · 使用语音音视频功能时，平台对应的效果为列履约
def paragraph_9953 : Clause :=
  clause 9953 "@9953" "fcd238fe7e98c3e4" [
    express .provider .effect .user [.«列履约»] { required := [.«使用语音音视频功能»] },
    express .provider .effect .user [.«列明确同意»]
      { required := [.«使用语音音视频功能», .«涉及敏感个人数据»] }] (sources := [9853])

-- 定制 · 含记忆
def paragraph_10051 : Clause :=
  clause 10051 "@10051" "faf860be0a67bc81" [] (reason := "含记忆")

-- 数据 · 个性化服务时，平台对应的效果为账号内容日志使用及Cookie
def paragraph_10116 : Clause :=
  clause 10116 "@10116" "f7165790c4fde15a" [
    express .provider .effect .user [.«账号内容日志使用及Cookie»]
      { required := [.«个性化服务»] }] (sources := [10051])

-- 依据 · 个性化服务时，平台对应的效果为列履约和安全质量正当利益
def paragraph_10174 : Clause :=
  clause 10174 "@10174" "51fb2d2657faaaf0" [
    express .provider .effect .user [.«列履约和安全质量正当利益»]
      { required := [.«个性化服务»] }] (sources := [10051])

-- 沟通 · 非营销沟通
def paragraph_10274 : Clause :=
  clause 10274 "@10274" "b0077f65d41f78cb" [] (reason := "非营销沟通")

-- 数据 · 非营销沟通时，平台对应的效果为账号与通信
def paragraph_10310 : Clause :=
  clause 10310 "@10310" "05b9040f2e083dd2" [
    express .provider .effect .user [.«账号与通信»] { required := [.«非营销沟通»] }] (sources := [10274])

-- 依据 · 非营销沟通时，平台对应的效果为列履约
def paragraph_10350 : Clause :=
  clause 10350 "@10350" "e035a5072d712533" [
    express .provider .effect .user [.«列履约»] { required := [.«非营销沟通»] }] (sources := [10274])

-- 营销 · 营销沟通
def paragraph_10376 : Clause :=
  clause 10376 "@10376" "e78c3c95c87504e8" [] (reason := "营销沟通")

-- 数据 · 营销沟通时，平台对应的效果为账号与通信
def paragraph_10401 : Clause :=
  clause 10401 "@10401" "05b9040f2e083dd2" [
    express .provider .effect .user [.«账号与通信»] { required := [.«营销沟通»] }] (sources := [10376])

-- 依据 · 营销沟通且适用法要求时，平台对应的效果为列同意
def paragraph_10441 : Clause :=
  clause 10441 "@10441" "a3defb675feaa743" [
    express .provider .effect .user [.«列同意»]
      { required := [.«营销沟通», .«适用法要求»] }] (sources := [10376])

-- 安全 · 保障与防滥用
def paragraph_10484 : Clause :=
  clause 10484 "@10484" "1a3fe32c75edc8fb" [] (reason := "保障与防滥用")

-- 数据 · 安全防滥用时，平台对应的效果为账号内容日志使用及Cookie
def paragraph_10514 : Clause :=
  clause 10514 "@10514" "f7165790c4fde15a" [
    express .provider .effect .user [.«账号内容日志使用及Cookie»]
      { required := [.«安全防滥用»] }] (sources := [10484])

-- 依据 · 安全防滥用时，平台对应的效果为列安全完整质量运行正当利益及守法义务
def paragraph_10572 : Clause :=
  clause 10572 "@10572" "440b7fd5542e7e20" [
    express .provider .effect .user [.«列安全完整质量运行正当利益及守法义务»]
      { required := [.«安全防滥用»] }] (sources := [10484])

-- 改进 · 产品和技术创新
def paragraph_10710 : Clause :=
  clause 10710 "@10710" "984412062afbcc94" [] (reason := "产品和技术创新")

-- 数据 · 产品技术改进时，平台对应的效果为账号内容反馈通信日志使用及Cookie
def paragraph_10759 : Clause :=
  clause 10759 "@10759" "a253ea33e0fade17" [
    express .provider .effect .user [.«账号内容反馈通信日志使用及Cookie»]
      { required := [.«产品技术改进»] }] (sources := [10710])

-- 依据 · 产品技术改进时，平台对应的效果为列安全质量开发维护改进正当利益
def paragraph_10859 : Clause :=
  clause 10859 "@10859" "50534d12b295a42f" [
    express .provider .effect .user [.«列安全质量开发维护改进正当利益»]
      { required := [.«产品技术改进»] }] (sources := [10710])

-- 训练 · 模型训练改进
def paragraph_10989 : Clause :=
  clause 10989 "@10989" "7f139624f8f5f115" [] (reason := "模型训练改进")

-- 数据 · 模型训练改进时，平台对应的效果为列去标识内容与反馈
def paragraph_11020 : Clause :=
  clause 11020 "@11020" "51301fa3b09b28aa" [
    express .provider .effect .user [.«列去标识内容与反馈»] { required := [.«模型训练改进»] }] (sources := [10989])

-- 依据 · 模型训练改进时，平台对应的效果为列准确可靠有用服务与开发先进模型正当利益
def paragraph_11062 : Clause :=
  clause 11062 "@11062" "34790416be633226" [
    express .provider .effect .user [.«列准确可靠有用服务与开发先进模型正当利益»]
      { required := [.«模型训练改进»] }] (sources := [10989])

-- 支持 · 客服排障
def paragraph_11189 : Clause :=
  clause 11189 "@11189" "e9dc4448d4bf9c5a" [] (reason := "客服排障")

-- 数据 · 客服排障时，平台对应的效果为账号内容反馈通信日志使用及Cookie
def paragraph_11226 : Clause :=
  clause 11226 "@11226" "a253ea33e0fade17" [
    express .provider .effect .user [.«账号内容反馈通信日志使用及Cookie»]
      { required := [.«客服排障»] }] (sources := [11189])

-- 依据 · 客服排障时，平台对应的效果为列履约及应询支持正当利益和响应权利请求法定义务
def paragraph_11326 : Clause :=
  clause 11326 "@11326" "c027421595852091" [
    express .provider .effect .user [.«列履约及应询支持正当利益和响应权利请求法定义务»]
      { required := [.«客服排障»] }] (sources := [11189])

-- 合规 · 合规护权
def paragraph_11519 : Clause :=
  clause 11519 "@11519" "9a2fb4952da5c94d" [] (reason := "合规护权")

-- 数据 · 合规护权时，平台对应的效果为账号内容反馈通信日志使用及Cookie
def paragraph_11579 : Clause :=
  clause 11579 "@11579" "a253ea33e0fade17" [
    express .provider .effect .user [.«账号内容反馈通信日志使用及Cookie»]
      { required := [.«合规护权»] }] (sources := [11519])

-- 依据 · 合规护权时，平台对应的效果为列稳定安全护权正当利益及守法义务
def paragraph_11679 : Clause :=
  clause 11679 "@11679" "387e4d25bc593e74" [
    express .provider .effect .user [.«列稳定安全护权正当利益及守法义务»]
      { required := [.«合规护权»] }] (sources := [11519])

-- 争议 · 解决争议
def paragraph_11889 : Clause :=
  clause 11889 "@11889" "a511939435dd3bf2" [] (reason := "解决争议")

-- 数据 · 争议解决时，平台对应的效果为账号内容反馈通信日志使用及Cookie等争议必要信息
def paragraph_11908 : Clause :=
  clause 11908 "@11908" "1ebeb36de6568c4c" [
    express .provider .effect .user [.«账号内容反馈通信日志使用及Cookie等争议必要信息»]
      { required := [.«争议解决»] }] (sources := [11889])

-- 依据 · 争议解决时，平台对应的效果为列履约及维权正当利益
def paragraph_12057 : Clause :=
  clause 12057 "@12057" "037cb92cfbab4cbc" [
    express .provider .effect .user [.«列履约及维权正当利益»] { required := [.«争议解决»] }] (sources := [11889])

-- 利益 · 依法允许时保护正当利益的其他收用披露
def paragraph_12175 : Clause :=
  clause 12175 "@12175" "12973f3b5e8183e9" [] (reason := "依法允许时保护正当利益的其他收用披露")

-- 管理 · 法律允许且业务管理运营及内部合规时，平台可能收用披露数据
def paragraph_12361 : Clause :=
  clause 12361 "(a)" "dae70a9dfb18c9d9" [
    express .provider .possibility .user [.«收用披露数据»]
      { required := [.«法律允许», .«业务管理运营及内部合规»] }] (sources := [12175])

-- 交易 · 法律允许且并购资产出售等交易时，平台可能收用披露数据
def paragraph_12480 : Clause :=
  clause 12480 "(b)" "0710f33ed5d91c83" [
    express .provider .possibility .user [.«收用披露数据»]
      { required := [.«法律允许», .«并购资产出售等交易»] }] (sources := [12175])

-- 相关 · 法律允许且与上述相关或合理必要时，平台可能收用披露数据
def paragraph_12615 : Clause :=
  clause 12615 "(c)" "09cbaec13015ea72" [
    express .provider .possibility .user [.«收用披露数据»]
      { required := [.«法律允许», .«与上述相关或合理必要»] }] (sources := [12175])

-- 同意 · 适用法允许，为指定目的自愿且合理预期提供或与本方或指定组织订履合同合理必要时，用户对应的效果为视为同意收用披露
def paragraph_12704 : Clause :=
  clause 12704 "@12704" "2a334d12554d1558" [
    express .user .effect .provider [.«视为同意收用披露»]
      { required := [.«适用法允许»],
        alternatives := [.«为指定目的自愿且合理预期提供», .«与本方或指定组织订履合同合理必要»] }]

-- 其他 · 平台可能专门通知其他收用披露目的
def paragraph_13205 : Clause :=
  clause 13205 "@13205" "6d55cfe2a11743a0" [
    express .provider .possibility .user [.«专门通知其他收用披露目的»],
    express .provider .effect .user [.«按通知目的收用披露»] { required := [.«已另告知»] }]

-- 网站 · 使用Cookie等时，平台可能收访问使用信息运行改善服务
def paragraph_13537 : Clause :=
  clause 13537 "@13537" "ff5c04feacb5d72a" [
    express .provider .possibility .user [.«收访问使用信息运行改善服务»]
      { required := [.«使用Cookie等»] }]
    (needs := ["Cookie说明@AQC"])

-- 输入 · 使用AI功能时，平台对应的效果为发送输入给阿里云新加坡
def paragraph_13853 : Clause :=
  clause 13853 "@13853" "e91ee4762f70c47a" [
    express .provider .effect .user [.«发送输入给阿里云新加坡»] { required := [.«使用AI功能»] },
    express .external .effect .provider [.«作为受托人在新加坡按指示处理输入»] { required := [.«使用AI功能»] }]

-- 控制 · 平台应最少必要传输并加密、访问日志加密等控制且限必要人员
def paragraph_14322 : Clause :=
  clause 14322 "@14322" "141ae4c7393ed887" [
    express .provider .duty .user [.«最少必要传输并加密», .«访问日志加密等控制且限必要人员»]]

-- 敏感 · 平台对应的效果为不提供敏感处理功能
def paragraph_14740 : Clause :=
  clause 14740 "@14740" "2b75401426208441" [
    express .provider .effect .user [.«不提供敏感处理功能»],
    express .user .advice .provider [.«避免输入敏感数据»] { excluded := [.«必要»] },
    express .provider .effect .user [.«按输入含提示处理»] { required := [.«已提交敏感数据»] }]

-- 审核 · 已去标识且无法合理关联个人时，平台可能用去标识内容反馈训练改进
def paragraph_15052 : Clause :=
  clause 15052 "@15052" "87c004274b4a01f0" [
    express .provider .possibility .user [.«用去标识内容反馈训练改进»] { required := [.«已去标识», .«无法合理关联个人»] },
    express .provider .ban .user [.«原始输入直接训练»],
    express .provider .ban .user [.«人工审查输入»]
      { excluded := [.«安全必要», .«防欺诈滥用必要», .«调试必要», .«合规必要»] }]
    (needs := ["第二节模型训练"])

-- 共享 · 下述情形分享披露
def paragraph_15465 : Clause :=
  clause 15465 "@15465" "f3aa76894e06538b" [] (reason := "下述情形分享披露")

-- 供应 · 提供相关服务所需时，平台对应的效果为向技术服务方共享对应数据
def paragraph_15609 : Clause :=
  clause 15609 "@15609" "4525672df7dc9ddf" [
    express .provider .effect .user [.«向技术服务方共享对应数据»] { required := [.«提供相关服务所需»] },
    express .provider .duty .user [.«限制处理目的方式与安全义务»] { required := [.«委托服务»] }]

-- 托管 · 云基础设施托管时，平台对应的效果为用阿里云新加坡存处理用户输入账户等
def paragraph_16398 : Clause :=
  clause 16398 "@16398" "478be0a9daeb21d4" [
    express .provider .effect .user [.«用阿里云新加坡存处理用户输入账户等»]
      { required := [.«云基础设施托管»] }] (sources := [15609])

-- 推理 · 发起AI请求时，平台对应的效果为将输入传阿里云新加坡推理返回
def paragraph_16644 : Clause :=
  clause 16644 "@16644" "dea1cc917eb806de" [
    express .provider .effect .user [.«将输入传阿里云新加坡推理返回»] { required := [.«发起AI请求»] },
    express .external .duty .provider [.«及时删除相关输入», .«不单独存储»]
      { required := [.«生成完成», .«模型接口推理»] }] (sources := [15609])

-- 分析 · 平台可能委托处理日志诊断事件标识以分析排障
def paragraph_17164 : Clause :=
  clause 17164 "@17164" "e5428eba58467302" [
    express .provider .possibility .user [.«委托处理日志诊断事件标识以分析排障»]] (sources := [15609])

-- 登录 · 谷歌苹果或GitHub注册登录时，第三方对应的效果为按各自政策设置处理登录注册并给必要验证信息
def paragraph_17476 : Clause :=
  clause 17476 "@17476" "2632c0726cfe6826" [
    express .external .effect .provider [.«按各自政策设置处理登录注册并给必要验证信息»]
      { required := [.«谷歌苹果或GitHub注册登录»] }] (sources := [15609])

-- 广告 · 符合法律要求时，平台可能向推广分析伙伴共享部分自动采集设备数据作推广衡量
def paragraph_17825 : Clause :=
  clause 17825 "@17825" "670b4efd632a30e9" [
    express .provider .possibility .user [.«向推广分析伙伴共享部分自动采集设备数据作推广衡量»]
      { required := [.«符合法律要求»] }] (sources := [15609])

-- 关联 · 服务运营支持必要时，平台可能与关联方共享处理安全研发分析支持审核等
def paragraph_18197 : Clause :=
  clause 18197 "@18197" "52f966cd64aba6bc" [
    express .provider .possibility .user [.«与关联方共享处理安全研发分析支持审核等»] { required := [.«服务运营支持必要»] },
    express .group .possibility .user [.«依本政策处理用户数据»]]

-- 需要 · 由企业判断必要时适用后列目的
def paragraph_18603 : Clause :=
  clause 18603 "@18603" "4e89203e133abd3f" [] (reason := "由企业判断必要时适用后列目的")

-- 法律 · 认定必要时，平台可能为遵守法律或强制程序披露
def paragraph_18694 : Clause :=
  clause 18694 "@18694" "cfe26439c56b584b" [
    express .provider .possibility .user [.«为遵守法律或强制程序披露»]
      { required := [.«认定必要»] }] (sources := [18603])

-- 保护 · 认定必要时，平台可能为公司用户公众安全权利财产披露
def paragraph_18822 : Clause :=
  clause 18822 "@18822" "ce89090b1ded35e7" [
    express .provider .possibility .user [.«为公司用户公众安全权利财产披露»]
      { required := [.«认定必要»] }] (sources := [18603])

-- 调查 · 认定必要时，平台可能为调查防范欺诈滥用安全违约披露
def paragraph_18903 : Clause :=
  clause 18903 "@18903" "6f14aa4141d7981f" [
    express .provider .possibility .user [.«为调查防范欺诈滥用安全违约披露»]
      { required := [.«认定必要»] }] (sources := [18603])

-- 指定 · 用户同意时，平台可能向用户指定人披露
def paragraph_19058 : Clause :=
  clause 19058 "@19058" "aba635de48d9fc84" [
    express .provider .possibility .user [.«向用户指定人披露»] { required := [.«用户同意»] }]

-- 变动 · 公司交易时，平台可能数据随主体并购融资破产等交易转移
def paragraph_19192 : Clause :=
  clause 19192 "@19192" "11d7520f0bd4371f" [
    express .provider .possibility .user [.«数据随主体并购融资破产等交易转移»] { required := [.«公司交易»] },
    express .provider .duty .user [.«届时通知并要求接收方限原目的和不低于原标准保护»] { required := [.«数据随交易转移»] }]

-- 跨境 · 视位置及所用功能涉及跨境时，平台可能转至所在地以外处理
def paragraph_19706 : Clause :=
  clause 19706 "@19706" "bbb5bd70b21d43db" [
    express .provider .possibility .user [.«转至所在地以外处理»] { required := [.«视位置及所用功能涉及跨境»] },
    express .provider .effect .user [.«新加坡收集处理存储»]]

-- 保障 · 跨国传输需要时，平台应实施适当保障并遵守数据保护法
def paragraph_19976 : Clause :=
  clause 19976 "@19976" "037fa364dcfb33ac" [
    express .provider .duty .user [.«实施适当保障并遵守数据保护法»] { required := [.«跨国传输需要»] }]

-- 欧洲 · 传出欧盟欧洲经济区瑞士英国时，平台应确保充分保护水平
def paragraph_20250 : Clause :=
  clause 20250 "@20250" "ae1328dc5d84f003" [
    express .provider .duty .user [.«确保充分保护水平»] { required := [.«传出欧盟欧洲经济区瑞士英国»] }]

-- 决定 · 传出欧盟欧洲经济区瑞士英国且目的国具充分性决定时，平台对应的效果为依充分性决定转移
def paragraph_20483 : Clause :=
  clause 20483 "(a)@20483" "3be224ac01544064" [
    express .provider .effect .user [.«依充分性决定转移»]
      { required := [.«传出欧盟欧洲经济区瑞士英国», .«目的国具充分性决定»] }] (sources := [20250])
    (needs := ["欧委会决定"])

-- 合同 · 传出欧盟欧洲经济区瑞士英国，排除目的国具充分性决定时，平台对应的效果为依标准合同或英瑞等效安排向部分关联及第三方传输
def paragraph_20896 : Clause :=
  clause 20896 "(b)@20896" "0603b81d2e7bf250" [
    express .provider .effect .user [.«依标准合同或英瑞等效安排向部分关联及第三方传输»]
      { required := [.«传出欧盟欧洲经济区瑞士英国»],
        excluded := [.«目的国具充分性决定»] }] (sources := [20250])
    (needs := ["标准合同"])

-- 副本 · 传出欧盟欧洲经济区瑞士英国时，用户可依十二节索取决定或标准条款副本
def paragraph_21402 : Clause :=
  clause 21402 "(c)@21402" "9d0125be53cb194a" [
    express .user .permission .provider [.«依十二节索取决定或标准条款副本»] { required := [.«传出欧盟欧洲经济区瑞士英国»] },
    express .provider .possibility .user [.«删节商业敏感信息»]
      { required := [.«索取标准合同»] }] (sources := [20250])
    (needs := ["第十二节"])

-- 保存 · 平台应仅保留至服务和政策目的必要期间、考量量性质敏感风险目的替代与法规
def paragraph_21724 : Clause :=
  clause 21724 "@21724" "7c591c994a866d60" [
    express .provider .duty .user [.«仅保留至服务和政策目的必要期间», .«考量量性质敏感风险目的替代与法规»]]

-- 销号 · 已删除账号时，平台可能销号后依数据目的法规继续保存
def paragraph_22168 : Clause :=
  clause 22168 "@22168" "755fb876a079f39b" [
    express .provider .possibility .user [.«销号后依数据目的法规继续保存»] { required := [.«已删除账号»] },
    express .provider .effect .user [.«仍保留»]
      { required := [.«已删除账号»],
        alternatives := [.«法定义务», .«投诉诉讼监管事项»] }]

-- 维权 · 法律允许，履行法定义务必要或争议解决必要或执行协议必要时，平台可能保留使用数据
def paragraph_22654 : Clause :=
  clause 22654 "@22654" "72a1cf8602385be4" [
    express .provider .possibility .user [.«保留使用数据»]
      { required := [.«法律允许»],
        alternatives := [.«履行法定义务必要», .«争议解决必要», .«执行协议必要»] }]

-- 清理 · 平台应分类设期限或标准
def paragraph_22820 : Clause :=
  clause 22820 "@22820" "52c931c22c7951dd" [
    express .provider .duty .user [.«分类设期限或标准»],
    express .provider .duty .user [.«删除或去标识»]
      { required := [.«政策目的不再需要»],
        excluded := [.«法规要求或允许继续保留»] },
    express .provider .duty .user [.«安全删除或匿名化至不能关联»] { excluded := [.«正当需要», .«法律理由»] }]

-- 保护 · 平台应商业合理组织技术物理防护含传输存储加密防恶意恢复及访问管理
def paragraph_23377 : Clause :=
  clause 23377 "@23377" "668cbe07d09dd0ad" [
    express .provider .duty .user [.«商业合理组织技术物理防护含传输存储加密防恶意恢复及访问管理»]]

-- 风险 · 平台声明免于承担传输及账号设备个人数据绝对安全保证
def paragraph_23922 : Clause :=
  clause 23922 "@23922" "8aa16eaa7ec198ac" [
    express .provider .disclaimer .user [.«传输及账号设备个人数据绝对安全保证»],
    express .user .liability .provider [.«自担传输风险»],
    express .user .duty .provider [.«妥存保密密码»] { required := [.«建号并设密码»] }]

-- 年龄 · 平台对应的效果为提供年龄选择并面向十八以上
def paragraph_24608 : Clause :=
  clause 24608 "@24608" "ee4ee4fa437f0ffd" [
    express .provider .effect .user [.«提供年龄选择并面向十八以上»],
    express .provider .ban .user [.«明知收集或保留未满十八数据»],
    express .guardian .advice .provider [.«监督指导勿未授权提交»]]

-- 儿童 · 发现无家长同意收集未满十三数据时，平台应及时删除
def paragraph_24990 : Clause :=
  clause 24990 "@24990" "c2cad38f8461a36c" [
    express .provider .duty .user [.«及时删除»] { required := [.«发现无家长同意收集未满十三数据»] },
    express .guardian .permission .provider [.«经邮箱联系»] { required := [.«认为收集未满十三孩子信息»] },
    express .provider .duty .user [.«调查»] { required := [.«收到相关通知»] },
    express .provider .duty .user [.«删除数据»] { required := [.«收到相关通知», .«适宜删除»] }]

-- 地域 · 随地区可能拥有的权利，不预设本地法内容
def paragraph_25357 : Clause :=
  clause 25357 "@25357" "bbc905952341da28" [] (reason := "随地区可能拥有的权利，不预设本地法内容")

-- 访问 · 当地有访问权时，用户可请求请求副本及处理信息
def paragraph_25463 : Clause :=
  clause 25463 "@25463" "7a684c995ca8b185" [
    express .user .claim .provider [.«请求副本及处理信息»] { required := [.«当地有访问权»] }] (sources := [25357])

-- 删除 · 当地有删除权，排除法律例外时，用户可请求请求删除数据
def paragraph_25625 : Clause :=
  clause 25625 "@25625" "17730b6783e5d58b" [
    express .user .claim .provider [.«请求删除数据»] { required := [.«当地有删除权»], excluded := [.«法律例外»] },
    express .user .permission .provider [.«设置页自行删除账号»]] (sources := [25357])

-- 更正 · 当地有更正权时，用户可请求要求纠正不准信息
def paragraph_25819 : Clause :=
  clause 25819 "@25819" "1e8610679fbb6507" [
    express .user .claim .provider [.«要求纠正不准信息»] { required := [.«当地有更正权»] }] (sources := [25357])

-- 携带 · 法律要求且技术可行时，用户可能可要求结构化通用机读格式
def paragraph_25911 : Clause :=
  clause 25911 "@25911" "2a779c72608b7ff2" [
    express .user .possibility .provider [.«可要求结构化通用机读格式»]
      { required := [.«法律要求», .«技术可行»] }] (sources := [25357])

-- 限制 · 当地有限制权时，用户可请求请求限制处理
def paragraph_26115 : Clause :=
  clause 26115 "@26115" "5e68dad8cd93e41c" [
    express .user .claim .provider [.«请求限制处理»] { required := [.«当地有限制权»] }] (sources := [25357])

-- 反对 · 当地有反对权时，用户可反对特定处理方式
def paragraph_26213 : Clause :=
  clause 26213 "@26213" "68d46e4af1060f7a" [
    express .user .permission .provider [.«反对特定处理方式»]
      { required := [.«当地有反对权»] }] (sources := [25357])

-- 撤回 · 处理基于同意时，用户可随时撤回同意
def paragraph_26309 : Clause :=
  clause 26309 "@26309" "47c0d4c3dbdaf252" [
    express .user .permission .provider [.«随时撤回同意»] { required := [.«处理基于同意»] },
    express .provider .effect .user [.«不影响此前同意处理合法性»]
      { required := [.«已撤回同意»] }] (sources := [25357])

-- 敏感 · 法律要求时，用户可请求请求限制敏感数据使用披露
def paragraph_26543 : Clause :=
  clause 26543 "@26543" "2bcb8dc59785723c" [
    express .user .claim .provider [.«请求限制敏感数据使用披露»] { required := [.«法律要求»] },
    express .provider .effect .user [.«现无敏感处理功能»]] (sources := [25357])

-- 申诉 · 拒绝处理请求时，用户可依法申诉
def paragraph_26822 : Clause :=
  clause 26822 "@26822" "2920c85ba081800d" [
    express .user .permission .provider [.«依法申诉»] { required := [.«拒绝处理请求»] },
    express .user .permission .authority [.«向当地数据保护机构投诉»]] (sources := [25357])

-- 请求 · 字面指向更新节，实际联系节另列
def paragraph_27057 : Clause :=
  clause 27057 "@27057" "a90d7784a0ba7751" [
    express .user .permission .provider [.«据第十一节行权»] (reading := .contactAsPrinted),
    express .user .permission .provider [.«据第十二节联系行权»] (reading := .complaintByAnalogy),
    express .provider .duty .user [.«法定期内回应»] { required := [.«权利请求»] },
    express .provider .effect .user [.«原则免费»] { required := [.«权利请求»] },
    express .provider .possibility .user [.«拒绝处理»] { alternatives := [.«明显无依据», .«请求过度»] },
    express .provider .possibility .user [.«收合理费用»]
      { required := [.«法律允许»],
        alternatives := [.«明显无依据», .«请求过度»] },
    express .provider .possibility .user [.«先核身份要求补邮箱或证件»] { required := [.«权利请求»] },
    express .user .permission .provider [.«授权代表行权»],
    express .user .duty .provider [.«出具授权证明»] { required := [.«授权代表行权»] },
    express .provider .duty .user [.«仍核本人身份»]
      { required := [.«授权代表行权»] }]
    (needs := ["第十一节政策更新", "第十二节联系方式"])

-- 影响 · 已撤回同意时，平台可能无法续供或管理履行协议、协议终止或用户违约
def paragraph_27821 : Clause :=
  clause 27821 "@27821" "40d31edc4ce6ae6f" [
    express .provider .possibility .user [.«无法续供或管理履行协议», .«协议终止或用户违约»] { required := [.«已撤回同意»] },
    express .provider .effect .user [.«保留法律权利救济»] { required := [.«已撤回同意»] }]

-- 更新 · 平台可能随功能更新政策
def paragraph_28387 : Clause :=
  clause 28387 "@28387" "cff4febcbcae5b20" [
    express .provider .possibility .user [.«随功能更新政策»],
    express .provider .duty .user [.«按重要性权利影响和适用法通知»] { required := [.«政策更新»] },
    express .provider .possibility .user [.«应用邮件或服务内通知»] { required := [.«政策更新»] },
    express .user .advice .provider [.«定期查阅更新»]]

-- 日期 · 非实质变更时，平台可能公示通知
def paragraph_28824 : Clause :=
  clause 28824 "@28824" "8cecbf41b4792b5c" [
    express .provider .possibility .user [.«公示通知»] { required := [.«非实质变更»] },
    express .provider .effect .user [.«发布或指定日生效»] { required := [.«政策更新»] },
    express .user .permission .provider [.«据页首日期核对»],
    express .user .effect .provider [.«受修订版约束»] { required := [.«法律允许范围»] }]

-- 途径 · 用户可疑问或行权联系隐私团队
def paragraph_29280 : Clause :=
  clause 29280 "@29280" "ee590ce0a8a686fe" [
    express .user .permission .provider [.«疑问或行权联系隐私团队»]]

-- 邮箱 · 用户可经隐私邮箱联系
def paragraph_29439 : Clause :=
  clause 29439 "@29439" "9b60766d3bdaf0d0" [
    express .user .permission .provider [.«经隐私邮箱联系»]] (sources := [29280])

-- 地址 · 用户可经新加坡通信地址联系
def paragraph_29463 : Clause :=
  clause 29463 "@29463" "572431c8100b1b7c" [
    express .user .permission .provider [.«经新加坡通信地址联系»]] (sources := [29280])

-- 第三人 · 数据由第三人提供时，用户被建议就代为查询反馈访问更正直接联系第三人
def paragraph_29537 : Clause :=
  clause 29537 "@29537" "5e31b82ff65e4921" [
    express .user .advice .provider [.«就代为查询反馈访问更正直接联系第三人»] { required := [.«数据由第三人提供»] }]

-- 谷歌 · 连接谷歌服务时，双方对应的效果为接口数据适用额外处理条款和限制
def paragraph_29808 : Clause :=
  clause 29808 "@29808" "bd92e48311c852b0" [
    express .parties .effect .provider [.«接口数据适用额外处理条款和限制»]
      { required := [.«连接谷歌服务»] }]
    (needs := ["谷歌数据使用须知@AQB"])

-- 巴西 · 用户位于巴西时，双方对应的效果为按所列巴西法适用补充
def paragraph_30098 : Clause :=
  clause 30098 "@30098" "86ea77e7dfa89d91" [
    express .parties .effect .provider [.«按所列巴西法适用补充»] { required := [.«用户位于巴西»] }]

-- 权利 · 以下为巴西专列
def paragraph_30291 : Clause :=
  clause 30291 "@30291" "15a6a8d077cfbcb0" [] (sources := [30098]) (reason := "以下为巴西专列")

-- 确认 · 用户位于巴西时，用户可请求要求确认是否处理
def paragraph_30379 : Clause :=
  clause 30379 "@30379" "8114b5a46417778a" [
    express .user .claim .provider [.«要求确认是否处理»] { required := [.«用户位于巴西»] }] (sources := [30291])

-- 访问 · 用户位于巴西时，用户可请求请求数据副本
def paragraph_30486 : Clause :=
  clause 30486 "@30486" "9dfc6d9541c5c415" [
    express .user .claim .provider [.«请求数据副本»] { required := [.«用户位于巴西»] }] (sources := [30291])

-- 更正 · 用户位于巴西时，用户可请求请求纠正不完整不准过时数据
def paragraph_30549 : Clause :=
  clause 30549 "@30549" "7845902d78388d24" [
    express .user .claim .provider [.«请求纠正不完整不准过时数据»]
      { required := [.«用户位于巴西»] }] (sources := [30291])

-- 删除 · 用户位于巴西，不必要或过度数据或违反巴西数据法时，用户可请求请求匿名化屏蔽删除
def paragraph_30645 : Clause :=
  clause 30645 "@30645" "a3900d7d3f4ccb87" [
    express .user .claim .provider [.«请求匿名化屏蔽删除»]
      { required := [.«用户位于巴西»],
        alternatives := [.«不必要», .«过度数据», .«违反巴西数据法»] }] (sources := [30291])

-- 携带 · 用户位于巴西且技术可行且满足监管要求时，用户可转移其他服务方
def paragraph_30813 : Clause :=
  clause 30813 "@30813" "b65e1886c4d1fc13" [
    express .user .permission .provider [.«转移其他服务方»]
      { required := [.«用户位于巴西», .«技术可行», .«满足监管要求»] }] (sources := [30291])

-- 反对 · 用户位于巴西且不符法律要求，排除处理基于同意时，用户可反对处理
def paragraph_30961 : Clause :=
  clause 30961 "@30961" "a295d4a28ae0e38b" [
    express .user .permission .provider [.«反对处理»]
      { required := [.«用户位于巴西», .«不符法律要求»],
        excluded := [.«处理基于同意»] }] (sources := [30291])

-- 共享 · 用户位于巴西时，用户可请求了解共享机构
def paragraph_31139 : Clause :=
  clause 31139 "@31139" "928a6773410b9cb5" [
    express .user .claim .provider [.«了解共享机构»] { required := [.«用户位于巴西»] }] (sources := [30291])

-- 撤回 · 用户位于巴西时，用户可请求了解拒绝同意影响
def paragraph_31250 : Clause :=
  clause 31250 "@31250" "4a718158ff869237" [
    express .user .claim .provider [.«了解拒绝同意影响»] { required := [.«用户位于巴西»] },
    express .user .permission .provider [.«随时撤回同意»]
      { required := [.«用户位于巴西»] }] (sources := [30291])

-- 跨境 · 用户位于巴西时，用户可请求了解跨境保护措施
def paragraph_31383 : Clause :=
  clause 31383 "@31383" "723f1b1381b0726b" [
    express .user .claim .provider [.«了解跨境保护措施»] { required := [.«用户位于巴西»] }] (sources := [30291])

-- 复核 · 用户位于巴西且纯自动决定影响利益时，用户可请求请求复核
def paragraph_31568 : Clause :=
  clause 31568 "@31568" "3fc69ce677572e10" [
    express .user .claim .provider [.«请求复核»] { required := [.«用户位于巴西», .«纯自动决定影响利益»] },
    express .provider .effect .user [.«当前不提供自动决策服务»]
      { required := [.«用户位于巴西»] }] (sources := [30291])

-- 投诉 · 用户位于巴西时，用户可依联系节行权
def paragraph_31849 : Clause :=
  clause 31849 "@31849" "36097b33e5db0108" [
    express .user .permission .provider [.«依联系节行权»] { required := [.«用户位于巴西»] },
    express .user .permission .authority [.«向巴西数据机构投诉»]
      { required := [.«用户位于巴西»] }] (sources := [30291])

-- 核身 · 用户位于巴西且权利请求时，平台可能要求特定资料文件核验
def paragraph_32056 : Clause :=
  clause 32056 "@32056" "4ea94fec61a5e8d4" [
    express .provider .possibility .user [.«要求特定资料文件核验»] { required := [.«用户位于巴西», .«权利请求»] },
    express .provider .duty .user [.«核验资料仅用于核身按安全规程处理»]
      { required := [.«用户位于巴西», .«提供核验资料»] }] (sources := [30098])

-- 例外 · 用户位于巴西，泄露商业秘密或侵犯知识产权或妨碍法定义务时，平台可能无法满足请求
def paragraph_32434 : Clause :=
  clause 32434 "@32434" "d660d4152713e7db" [
    express .provider .possibility .user [.«无法满足请求»]
      { required := [.«用户位于巴西»],
        alternatives := [.«泄露商业秘密», .«侵犯知识产权», .«妨碍法定义务»] },
    express .provider .possibility .user [.«留存必要数据»] { required := [.«用户位于巴西», .«争议维权必要»] },
    express .provider .duty .user [.«解释法律或事实依据»]
      { required := [.«用户位于巴西», .«拒绝请求»] }] (sources := [30098])

-- 出境 · 用户位于巴西时，平台对应的效果为为基础设施跨境传给内部外部接收者
def paragraph_32848 : Clause :=
  clause 32848 "@32848" "2a9b49c1b42a1a6d" [
    express .provider .effect .user [.«为基础设施跨境传给内部外部接收者»]
      { required := [.«用户位于巴西»] }] (sources := [30098])

-- 存储 · 用户位于巴西时，平台可能存新加坡等服务器
def paragraph_33022 : Clause :=
  clause 33022 "@33022" "6d34787ad4702734" [
    express .provider .possibility .user [.«存新加坡等服务器»]
      { required := [.«用户位于巴西»] }] (sources := [32848])

-- 第三方 · 用户位于巴西且法规要求时，平台可能向服务方或司法政府机构共享
def paragraph_33131 : Clause :=
  clause 33131 "@33131" "11ae88d44a19c769" [
    express .provider .possibility .user [.«向服务方或司法政府机构共享»]
      { required := [.«用户位于巴西», .«法规要求»] }] (sources := [32848])

-- 措施 · 表述为不论身处何处的防护，位于巴西补充
def paragraph_33314 : Clause :=
  clause 33314 "@33314" "9322ba19b46f3a5f" [] (sources := [32848]) (reason := "表述为不论身处何处的防护，位于巴西补充")

-- 技术 · 平台对应的效果为传输存储加密处理日志角色权限控制
def paragraph_33419 : Clause :=
  clause 33419 "@33419" "7d384c00e7fa1e52" [
    express .provider .effect .user [.«传输存储加密处理日志角色权限控制»]] (sources := [33314])

-- 组织 · 平台对应的效果为内部保护政策员工培训定期或不定期审计
def paragraph_33592 : Clause :=
  clause 33592 "@33592" "59c5edc1f53dbec2" [
    express .provider .effect .user [.«内部保护政策员工培训定期或不定期审计»]] (sources := [33314])

-- 印尼 · 用户位于印尼时，双方对应的效果为按所列印尼法适用补充
def paragraph_33819 : Clause :=
  clause 33819 "@33819" "f47926112dfd0f15" [
    express .parties .effect .provider [.«按所列印尼法适用补充»] { required := [.«用户位于印尼»] }]

-- 年龄 · 用户位于印尼时，用户应使用前确认已满十八
def paragraph_34032 : Clause :=
  clause 34032 "@34032" "8f23c90620b7a585" [
    express .user .duty .provider [.«使用前确认已满十八»] { required := [.«用户位于印尼»] },
    express .minor .duty .provider [.«事前取得家长监护同意»]
      { required := [.«用户位于印尼», .«未满十八岁»],
        excluded := [.«依法独立»] }] (sources := [33819])

-- 监督 · 用户位于印尼且未满十八岁，排除依法独立时，监护人应监督服务使用
def paragraph_34320 : Clause :=
  clause 34320 "(i)" "4665e9ad0b7a4654" [
    express .guardian .duty .minor [.«监督服务使用»]
      { required := [.«用户位于印尼», .«未满十八岁»],
        excluded := [.«依法独立»] }] (sources := [34032])

-- 合规 · 用户位于印尼且未满十八岁，排除依法独立时，监护人应确保遵守政策
def paragraph_34362 : Clause :=
  clause 34362 "(ii)" "5597f529b87e3e68" [
    express .guardian .duty .minor [.«确保遵守政策»]
      { required := [.«用户位于印尼», .«未满十八岁»],
        excluded := [.«依法独立»] }] (sources := [34032])

-- 保护 · 用户位于印尼且未满十八岁，排除依法独立时，监护人应确保不违反儿童保护法
def paragraph_34414 : Clause :=
  clause 34414 "(iii)" "4c71fd80c9aae887" [
    express .guardian .duty .minor [.«确保不违反儿童保护法»]
      { required := [.«用户位于印尼», .«未满十八岁»],
        excluded := [.«依法独立»] },
    express .minor .duty .provider [.«立即停用»]
      { required := [.«用户位于印尼», .«未满十八岁»],
        excluded := [.«依法独立»],
        alternatives := [.«无家长同意», .«监护人不愿管理»] }] (sources := [34032])

-- 权利 · 印尼另列请求
def paragraph_34667 : Clause :=
  clause 34667 "@34667" "e81c99d5eb727f23" [] (sources := [33819]) (reason := "印尼另列请求")

-- 查询 · 用户位于印尼时，用户可请求查历史个人数据
def paragraph_34698 : Clause :=
  clause 34698 "(i)@34698" "2d259cd5dfc234d1" [
    express .user .claim .provider [.«查历史个人数据»] { required := [.«用户位于印尼»] }] (sources := [34667])

-- 删除 · 用户位于印尼时，用户可请求请求从系统删除
def paragraph_34747 : Clause :=
  clause 34747 "(ii)@34747" "88e05d1e46696f76" [
    express .user .claim .provider [.«请求从系统删除»] { required := [.«用户位于印尼»] },
    express .user .possibility .provider [.«部分功能受限»]
      { required := [.«用户位于印尼»],
        alternatives := [.«删除数据», .«已撤回同意»] },
    express .user .advice .provider [.«经联系节行权»] { required := [.«用户位于印尼»] }] (sources := [34667])

-- 事件 · 用户位于印尼且安全事件影响个人数据时，平台应及时通知并提供细节
def paragraph_34997 : Clause :=
  clause 34997 "@34997" "a7e7db31dea8e3af" [
    express .provider .duty .user [.«及时通知并提供细节»]
      { required := [.«用户位于印尼», .«安全事件影响个人数据»] }] (sources := [33819])

-- 保留 · 用户位于印尼时，平台应仅在服务必要期间保留
def paragraph_35182 : Clause :=
  clause 35182 "@35182" "9766018be168ab4a" [
    express .provider .duty .user [.«仅在服务必要期间保留»] { required := [.«用户位于印尼»] },
    express .provider .possibility .user [.«为监管保留部分数据五年»] { required := [.«用户位于印尼», .«监管义务»] },
    express .provider .possibility .user [.«保存更久»]
      { required := [.«用户位于印尼», .«法律要求更长»] }] (sources := [33819])

-- 菲律宾 · 用户位于菲律宾时，双方对应的效果为按菲律宾法适用补充
def paragraph_35389 : Clause :=
  clause 35389 "@35389" "cbbb9196eaddd9bf" [
    express .parties .effect .provider [.«按菲律宾法适用补充»] { required := [.«用户位于菲律宾»] }]

-- 权利 · 菲律宾另列
def paragraph_35575 : Clause :=
  clause 35575 "@35575" "7f26483208c94d6f" [] (sources := [35389]) (reason := "菲律宾另列")

-- 知情 · 用户位于菲律宾时，用户可请求了解处理方式
def paragraph_35637 : Clause :=
  clause 35637 "@35637" "1f9c7e93b4cabd22" [
    express .user .claim .provider [.«了解处理方式»] { required := [.«用户位于菲律宾»] }] (sources := [35575])

-- 反对 · 用户位于菲律宾时，用户可请求要求不按特定方式处理
def paragraph_35721 : Clause :=
  clause 35721 "@35721" "13b4f2e46be6a47d" [
    express .user .claim .provider [.«要求不按特定方式处理»]
      { required := [.«用户位于菲律宾»] }] (sources := [35575])

-- 携带 · 用户位于菲律宾且技术可行时，用户可请求请求副本或迁移
def paragraph_35815 : Clause :=
  clause 35815 "@35815" "6b69f1d72135c5b8" [
    express .user .claim .provider [.«请求副本或迁移»]
      { required := [.«用户位于菲律宾», .«技术可行»] }] (sources := [35575])

-- 更删 · 用户位于菲律宾时，用户可请求请求更新不准信息或删除屏蔽
def paragraph_35974 : Clause :=
  clause 35974 "@35974" "b733e6328a52ac8e" [
    express .user .claim .provider [.«请求更新不准信息或删除屏蔽»]
      { required := [.«用户位于菲律宾»] }] (sources := [35575])

-- 救济 · 用户位于菲律宾且认为处理侵权时，用户可向菲律宾隐私机构投诉
def paragraph_36126 : Clause :=
  clause 36126 "@36126" "6d80a93d3def6249" [
    express .user .permission .authority [.«向菲律宾隐私机构投诉»] { required := [.«用户位于菲律宾», .«认为处理侵权»] },
    express .user .permission .provider [.«提赔偿请求»]
      { required := [.«用户位于菲律宾», .«认为处理侵权»] }] (sources := [35575])

-- 核验 · 用户位于菲律宾且权利请求时，平台应处理前要求核身或账号资料
def paragraph_36401 : Clause :=
  clause 36401 "@36401" "a37ea88a4cdd171e" [
    express .provider .duty .user [.«处理前要求核身或账号资料»]
      { required := [.«用户位于菲律宾», .«权利请求»] }] (sources := [35389])

-- 新加坡 · 用户位于新加坡时，双方对应的效果为按新加坡法适用补充
def paragraph_36597 : Clause :=
  clause 36597 "@36597" "bfb08cf171f816e8" [
    express .parties .effect .provider [.«按新加坡法适用补充»] { required := [.«用户位于新加坡»] }]

-- 撤回 · 用户位于新加坡时，用户可依法撤回同意
def paragraph_36778 : Clause :=
  clause 36778 "@36778" "96100f354bbb4d36" [
    express .user .permission .provider [.«依法撤回同意»] { required := [.«用户位于新加坡»] },
    express .provider .possibility .user [.«无法续供或协议终止»]
      { required := [.«用户位于新加坡», .«已撤回同意»] }] (sources := [36597])

-- 委托 · 用户位于新加坡且委托处理第三人数据时，用户应确保有权提供并已获第三人同意依政策处理
def paragraph_37180 : Clause :=
  clause 37180 "@37180" "08f7e5345a1979f5" [
    express .user .duty .provider [.«确保有权提供并已获第三人同意依政策处理»]
      { required := [.«用户位于新加坡», .«委托处理第三人数据»] }] (sources := [36597])

def agreement : Agreement where
  version := "alibaba-qwen-privacy-us-6294bd3ce1c30595"
  operator := "NTH POWER GLOBAL TECH SINGAPORE PTE. LTD."
  clauses := [
    paragraph_63, paragraph_646, paragraph_921, paragraph_1216,
    paragraph_1765, paragraph_1937, paragraph_2004, paragraph_2288,
    paragraph_2578, paragraph_3253, paragraph_3670, paragraph_3858,
    paragraph_4233, paragraph_4472, paragraph_4586, paragraph_4968,
    paragraph_5272, paragraph_5508, paragraph_5781, paragraph_6067,
    paragraph_6280, paragraph_6432, paragraph_6814, paragraph_7043,
    paragraph_7252, paragraph_7497, paragraph_7706, paragraph_7992,
    paragraph_8298, paragraph_8602, paragraph_8983, paragraph_9357,
    paragraph_9536, paragraph_9556, paragraph_9588, paragraph_9600,
    paragraph_9727, paragraph_9827, paragraph_9853, paragraph_9895,
    paragraph_9953, paragraph_10051, paragraph_10116, paragraph_10174,
    paragraph_10274, paragraph_10310, paragraph_10350, paragraph_10376,
    paragraph_10401, paragraph_10441, paragraph_10484, paragraph_10514,
    paragraph_10572, paragraph_10710, paragraph_10759, paragraph_10859,
    paragraph_10989, paragraph_11020, paragraph_11062, paragraph_11189,
    paragraph_11226, paragraph_11326, paragraph_11519, paragraph_11579,
    paragraph_11679, paragraph_11889, paragraph_11908, paragraph_12057,
    paragraph_12175, paragraph_12361, paragraph_12480, paragraph_12615,
    paragraph_12704, paragraph_13205, paragraph_13537, paragraph_13853,
    paragraph_14322, paragraph_14740, paragraph_15052, paragraph_15465,
    paragraph_15609, paragraph_16398, paragraph_16644, paragraph_17164,
    paragraph_17476, paragraph_17825, paragraph_18197, paragraph_18603,
    paragraph_18694, paragraph_18822, paragraph_18903, paragraph_19058,
    paragraph_19192, paragraph_19706, paragraph_19976, paragraph_20250,
    paragraph_20483, paragraph_20896, paragraph_21402, paragraph_21724,
    paragraph_22168, paragraph_22654, paragraph_22820, paragraph_23377,
    paragraph_23922, paragraph_24608, paragraph_24990, paragraph_25357,
    paragraph_25463, paragraph_25625, paragraph_25819, paragraph_25911,
    paragraph_26115, paragraph_26213, paragraph_26309, paragraph_26543,
    paragraph_26822, paragraph_27057, paragraph_27821, paragraph_28387,
    paragraph_28824, paragraph_29280, paragraph_29439, paragraph_29463,
    paragraph_29537, paragraph_29808, paragraph_30098, paragraph_30291,
    paragraph_30379, paragraph_30486, paragraph_30549, paragraph_30645,
    paragraph_30813, paragraph_30961, paragraph_31139, paragraph_31250,
    paragraph_31383, paragraph_31568, paragraph_31849, paragraph_32056,
    paragraph_32434, paragraph_32848, paragraph_33022, paragraph_33131,
    paragraph_33314, paragraph_33419, paragraph_33592, paragraph_33819,
    paragraph_34032, paragraph_34320, paragraph_34362, paragraph_34414,
    paragraph_34667, paragraph_34698, paragraph_34747, paragraph_34997,
    paragraph_35182, paragraph_35389, paragraph_35575, paragraph_35637,
    paragraph_35721, paragraph_35815, paragraph_35974, paragraph_36126,
    paragraph_36401, paragraph_36597, paragraph_36778, paragraph_37180]

end Lean4Terms.Corporations.Alibaba.Qwen.US.Privacy.Effective20261217H6294bd3c
