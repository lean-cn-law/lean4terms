import Lean4Terms.Domains.Terms.Agreement

namespace Lean4Terms.Corporations.Alibaba.Cainiao.US.Privacy.Effective20230403H6a2f7b0d

open Lean4Terms.Agreements

-- 日期 · 明示生效日
def paragraph_684 : Clause :=
  clause 684 "@684" "efce96ee4b28db88" [] (reason := "明示生效日")

-- 主体 · 平台对应的效果为涵盖平台服务或互动中的最终用户潜在与现有客户供应方及人员
def paragraph_714 : Clause :=
  clause 714 "@714" "f9631d4d4672a50e" [
    express .provider .effect .user [.«涵盖平台服务或互动中的最终用户潜在与现有客户供应方及人员»],
    express .provider .effect .user [.«可服务客户的终端消费者或直接与大陆外居民订约»]] (needs := ["实际接受的物流服务合同"])

-- 使用 · 使用门户或服务，排除从大陆使用或从另列地区使用时，双方对应的效果为使用地落入国际政策范围
def paragraph_1747 : Clause :=
  clause 1747 "@1747" "95c37c01ced28338" [
    express .parties .effect .provider [.«使用地落入国际政策范围»]
      { required := [.«使用门户或服务»],
        excluded := [.«从大陆使用», .«从另列地区使用»] }]

-- 大陆 · 从大陆使用时，双方对应的效果为不在所列一般使用地范围
def paragraph_1869 : Clause :=
  clause 1869 "(1)" "61fe8bb129f35d41" [
    express .parties .effect .provider [.«不在所列一般使用地范围»]
      { required := [.«从大陆使用»] }] (sources := [1747])

-- 地区 · 从另列地区使用时，双方对应的效果为不在所列一般使用地范围
def paragraph_1892 : Clause :=
  clause 1892 "(2)" "6a0cd86ef96f83b5" [
    express .parties .effect .provider [.«不在所列一般使用地范围»]
      { required := [.«从另列地区使用»] }] (sources := [1747])

-- 分流 · 来自大陆时，用户被建议另查大陆隐私政策
def paragraph_1938 : Clause :=
  clause 1938 "(2)@1938" "1dce54faabaa3880" [
    express .user .advice .provider [.«另查大陆隐私政策»] { required := [.«来自大陆»] },
    express .user .advice .provider [.«另查所属地区隐私政策»]
      { required := [.«来自所列俄阿塞拜疆等地区»] }]
    (needs := ["大陆政策", "所列地区政策"])

-- 直签 · 国际淘宝天猫等客户平台消费者且直接与杭州菜鸟签物流合同时，双方对应的效果为国际政策适用
def paragraph_2265 : Clause :=
  clause 2265 "(2)@2265" "84d1261ca868aeb3" [
    express .parties .effect .provider [.«国际政策适用»]
      { required := [.«国际淘宝天猫等客户平台消费者», .«直接与杭州菜鸟签物流合同»] }]
    (needs := ["国际平台物流合同"])

-- 居住 · 排除居住大陆或居住所列其他地区时，双方对应的效果为居住地落入国际政策范围
def paragraph_2501 : Clause :=
  clause 2501 "(2)@2501" "434a85132f669fdd" [
    express .parties .effect .provider [.«居住地落入国际政策范围»] { excluded := [.«居住大陆», .«居住所列其他地区»] },
    express .parties .effect .provider [.«相应地域附录并入适用»] { alternatives := [.«欧洲经济区或英国居民», .«加州居民»] }]

-- 注册 · 注册企业号时，平台可能收集法人代表姓名国籍证件号及联系人姓名电话邮箱
def paragraph_2937 : Clause :=
  clause 2937 "@2937" "98fd6a67edec5e1e" [
    express .provider .possibility .user [.«收集法人代表姓名国籍证件号及联系人姓名电话邮箱»] { required := [.«注册企业号»] },
    express .provider .possibility .user [.«收集账号密码姓名电话地址邮箱生日等本人或雇主提交数据»] { required := [.«注册个人号»] }]

-- 关联 · 用户可无须另建菜鸟专号用速卖通等阿里号登录使用
def paragraph_3395 : Clause :=
  clause 3395 "@3395" "108e09215dae0610" [
    express .user .permission .provider [.«无须另建菜鸟专号用速卖通等阿里号登录使用»],
    express .provider .permission .user [.«取账号店铺公司信息及寄收件人含地址交易支付物流资料»]
      { required := [.«使用速卖通等阿里账号»] }]

-- 使用 · 直接或间接使用时，平台可能收集接收购买支付物流及用户提交数据
def paragraph_3977 : Clause :=
  clause 3977 "@3977" "6d68825cec8a30d4" [
    express .provider .possibility .user [.«收集接收购买支付物流及用户提交数据»] { required := [.«直接或间接使用»] },
    express .provider .possibility .user [.«请求驾驶人姓名电话车牌作核验配送»] { required := [.«特定地区运输人员»] }]

-- 清关 · 为清关时，平台可能直接收集最终用户必要身份信息
def paragraph_4531 : Clause :=
  clause 4531 "@4531" "a9fd96d43211c1e0" [
    express .provider .possibility .user [.«直接收集最终用户必要身份信息»] { required := [.«为清关»] }]

-- 自动 · 访问门户或使用服务时，平台可能自动收记地址浏览器语言设备标识系统访问时间服务使用软硬件等
def paragraph_4653 : Clause :=
  clause 4653 "@4653" "15a7f7470e0a2bed" [
    express .provider .possibility .user [.«自动收记地址浏览器语言设备标识系统访问时间服务使用软硬件等»]
      { alternatives := [.«访问门户», .«使用服务»] }]

-- 其他 · 为提供或改善服务时，平台可能收集客服问卷等合理所需信息
def paragraph_5090 : Clause :=
  clause 5090 "@5090" "1a92a86d53bc09fd" [
    express .provider .possibility .user [.«收集客服问卷等合理所需信息»] { required := [.«为提供或改善服务»] }]

-- 敏感 · 排除已告知相关信息时，平台不得处理族裔政见信仰工会基因生物识别等敏感信息
def paragraph_5427 : Clause :=
  clause 5427 "@5427" "95373eb71787c63f" [
    express .provider .ban .user [.«处理族裔政见信仰工会基因生物识别等敏感信息»] { excluded := [.«已告知相关信息»] },
    express .provider .ban .user [.«处理族裔政见信仰工会基因生物识别等敏感信息»] { excluded := [.«确有必要»] },
    express .provider .ban .user [.«处理族裔政见信仰工会基因生物识别等敏感信息»] { excluded := [.«有效合法基础»] }]

-- 他人 · 提供他人个人数据时，用户应提示政策或另告知共享
def paragraph_5868 : Clause :=
  clause 5868 "@5868" "8c20b1d7428908f9" [
    express .user .duty .external [.«提示政策或另告知共享»] { required := [.«提供他人个人数据»] },
    express .user .duty .provider [.«事先取得同意或完成其他合法基础所需手续», .«保证有权提供并授权按列明目的处理»]
      { required := [.«提供他人个人数据»] }]

-- 目的 · 下列为收集的个人数据用途
def paragraph_6525 : Clause :=
  clause 6525 "@6525" "2fc1735143304e19" [] (reason := "下列为收集的个人数据用途")

-- 账号 · 平台对应的效果为用于创建菜鸟账号
def paragraph_6607 : Clause :=
  clause 6607 "@6607" "858c6bc93695e7ba" [
    express .provider .effect .user [.«用于创建菜鸟账号»]] (sources := [6525])

-- 提供 · 平台对应的效果为用于提供门户和服务
def paragraph_6649 : Clause :=
  clause 6649 "@6649" "dfc961c1d62910ac" [
    express .provider .effect .user [.«用于提供门户和服务»]] (sources := [6525])

-- 法律 · 平台对应的效果为用于法定义务或清关
def paragraph_6694 : Clause :=
  clause 6694 "@6694" "50858936af9c7ed6" [
    express .provider .effect .user [.«用于法定义务或清关»]] (sources := [6525])

-- 验证 · 平台对应的效果为用于核查身份和供应商客户注册资格
def paragraph_6773 : Clause :=
  clause 6773 "@6773" "0ae9c392acdc8c43" [
    express .provider .effect .user [.«用于核查身份和供应商客户注册资格»]] (sources := [6525])

-- 安全 · 平台对应的效果为用于账号交易风险和防诈等
def paragraph_6854 : Clause :=
  clause 6854 "@6854" "b3292d6f70417266" [
    express .provider .effect .user [.«用于账号交易风险和防诈等»]] (sources := [6525])

-- 答复 · 平台对应的效果为用于答复咨询和请求
def paragraph_7001 : Clause :=
  clause 7001 "@7001" "93d2ce02279195fb" [
    express .provider .effect .user [.«用于答复咨询和请求»]] (sources := [6525])

-- 营销 · 平台对应的效果为用于推送营销联络及基于画像的营销
def paragraph_7039 : Clause :=
  clause 7039 "@7039" "b80fa0390277bfce" [
    express .provider .effect .user [.«用于推送营销联络及基于画像的营销»]] (sources := [6525])

-- 分析 · 平台对应的效果为用于调查画像数据分析优化体验
def paragraph_7245 : Clause :=
  clause 7245 "@7245" "cd0fac3b2d7d0f98" [
    express .provider .effect .user [.«用于调查画像数据分析优化体验»]] (sources := [6525])

-- 他用 · 与已披露目的相容且数据保护法允许时，平台可能其他目的使用
def paragraph_7375 : Clause :=
  clause 7375 "@7375" "02eda4c894da112a" [
    express .provider .possibility .user [.«其他目的使用»] { required := [.«与已披露目的相容», .«数据保护法允许»] },
    express .provider .duty .user [.«另行告知»] { required := [.«实际进行其他目的使用»] }] (sources := [6525])

-- 标识 · 使用服务时，平台可能用本地存储等识别身份免重复输入和判断安全
def paragraph_7699 : Clause :=
  clause 7699 "@7699" "ba70bd1e6d9382ef" [
    express .provider .possibility .user [.«用本地存储等识别身份免重复输入和判断安全»] { required := [.«使用服务»] },
    express .provider .effect .user [.«可读写用户设置或设备等信息以保障功能»]]

-- 开关 · 平台对应的效果为部分服务依赖Cookie
def paragraph_8438 : Clause :=
  clause 8438 "@8438" "e37c5c71ed8e04a2" [
    express .provider .effect .user [.«部分服务依赖Cookie»],
    express .user .permission .provider [.«接受或拒绝部分Cookie»] { required := [.«浏览器或附加服务支持»] },
    express .provider .possibility .user [.«影响安全访问使用»] { required := [.«调整或拒绝Cookie»] }]

-- 说明 · 指向单独技术政策
def paragraph_8776 : Clause :=
  clause 8776 "@8776" "14f4e91ba3476dc6" [] (needs := ["Cookie政策"]) (reason := "指向单独技术政策")

-- 关联 · 属政策所列目的时，平台可能向关联公司共享含客户或供应商联系人信息
def paragraph_8886 : Clause :=
  clause 8886 "@8886" "8218cf1043406c1e" [
    express .provider .possibility .user [.«向关联公司共享含客户或供应商联系人信息»] { required := [.«属政策所列目的»] }]

-- 伙伴 · 协助提供托管云履约客服支付审计等时，平台可能按政策及适用法律向服务商或合作伙伴披露
def paragraph_9215 : Clause :=
  clause 9215 "@9215" "715912642937dd70" [
    express .provider .possibility .user [.«按政策及适用法律向服务商或合作伙伴披露»]
      { required := [.«协助提供托管云履约客服支付审计等»] }]

-- 转移 · 拟重组并购转让合资破产等或实际重组并购转让合资破产等时，平台可能向第三方及代理审计等披露
def paragraph_9640 : Clause :=
  clause 9640 "@9640" "4315d513089d2463" [
    express .provider .possibility .user [.«向第三方及代理审计等披露»]
      { alternatives := [.«拟重组并购转让合资破产等», .«实际重组并购转让合资破产等»] }]

-- 其他 · 依平台认为必要或适当考虑下列情形
def paragraph_10039 : Clause :=
  clause 10039 "@10039" "7b0248ca08d20e15" [] (reason := "依平台认为必要或适当考虑下列情形")

-- 公权 · 平台认为必要或适当时，平台可能为遵法回应机关或配合执法等使用披露包括跨国
def paragraph_10133 : Clause :=
  clause 10133 "D.(a)" "a5b0081d7819f707" [
    express .provider .possibility .user [.«为遵法回应机关或配合执法等使用披露包括跨国»]
      { required := [.«平台认为必要或适当»] }] (sources := [10039])

-- 执行 · 平台认为必要或适当时，平台可能为执行条款使用披露
def paragraph_10416 : Clause :=
  clause 10416 "D.(b)" "b90ac379a2990417" [
    express .provider .possibility .user [.«为执行条款使用披露»]
      { required := [.«平台认为必要或适当»] }] (sources := [10039])

-- 保护 · 平台认为必要或适当时，平台可能为平台关联方用户他人权利隐私安全财产使用披露
def paragraph_10461 : Clause :=
  clause 10461 "D.(c)" "f1cc317e5aee30fc" [
    express .provider .possibility .user [.«为平台关联方用户他人权利隐私安全财产使用披露»]
      { required := [.«平台认为必要或适当»] }] (sources := [10039])

-- 保留 · 平台应在必要期限存储个人数据
def paragraph_10596 : Clause :=
  clause 10596 "@10596" "3af603859fa749bc" [
    express .provider .duty .user [.«在必要期限存储个人数据»]]

-- 目的 · 平台对应的效果为期限考察政策收集或处理目的
def paragraph_10668 : Clause :=
  clause 10668 "E.(i)" "30eb96c96dca1e32" [
    express .provider .effect .user [.«期限考察政策收集或处理目的»]] (sources := [10596])

-- 期限 · 平台应政策目的和法定义务取较长必要期限保存
def paragraph_10782 : Clause :=
  clause 10782 "E.(ii)" "e63f81b89a508b19" [
    express .provider .duty .user [.«政策目的和法定义务取较长必要期限保存»],
    express .provider .duty .user [.«删除或匿名化»]
      { excluded := [.«删除匿名均暂不可行»],
        alternatives := [.«已无处理必要», .«法定保存期满»] },
    express .provider .duty .user [.«安全存储隔离进一步处理直至能删除»]
      { required := [.«删除匿名均暂不可行»],
        alternatives := [.«已无处理必要», .«法定保存期满»] }] (sources := [10596, 10668])

-- 权利 · 适用法律赋予相应权利时，用户可请求访问更新更正删除或限制处理、撤回同意或退出营销
def paragraph_11349 : Clause :=
  clause 11349 "@11349" "93a9db840dd0ff68" [
    express .user .permission .provider [.«请求访问更新更正删除或限制处理», .«撤回同意或退出营销»]
      { required := [.«适用法律赋予相应权利»] },
    express .user .permission .provider [.«随时反对处理»]
      { required := [.«适用法律赋予相应权利», .«有与自身情况相关正当理由»] }]

-- 答复 · 用户可通过联系章节行权
def paragraph_12107 : Clause :=
  clause 12107 "@12107" "8f01dd70268b176b" [
    express .user .permission .provider [.«通过联系章节行权»],
    express .provider .duty .user [.«依法答复»]
      { required := [.«收到权利请求»],
        excluded := [.«存在法定不能答复理由»] },
    express .provider .possibility .user [.«要求额外信息核验身份»] { required := [.«收到权利请求»] },
    express .provider .possibility .user [.«无法响应»]
      { required := [.«存在法定不能答复理由»] }]
    (needs := ["联系章节和适用法律"])

-- 安全 · 平台尽力商业合理措施保障准确正当使用并防滥用毁损丢失
def paragraph_12654 : Clause :=
  clause 12654 "@12654" "488e4377ab7396ca" [
    express .provider .effort .user [.«商业合理措施保障准确正当使用并防滥用毁损丢失»],
    express .provider .effect .user [.«陈述传输保护数据库控制备份及管理认证»]]

-- 保管 · 用户被建议妥管个人信息尤其账号密码且不披露、发现泄露立即联系
def paragraph_13495 : Clause :=
  clause 13495 "@13495" "6432d5178bd71dcd" [
    express .user .advice .provider [.«妥管个人信息尤其账号密码且不披露», .«发现泄露立即联系»]]

-- 跨境 · 平台对应的效果为全球服务器存储
def paragraph_13921 : Clause :=
  clause 13921 "@13921" "a6495ef27274173c" [
    express .provider .effect .user [.«全球服务器存储»],
    express .provider .possibility .user [.«依列明目的向境外关联方服务商伙伴转移»],
    express .provider .duty .user [.«采取必要保护措施»] { required := [.«跨国转移», .«法律要求跨境保护»] }]

-- 年龄 · 平台对应的效果为不面向未满十八岁且多数场景不收年龄难判断
def paragraph_14550 : Clause :=
  clause 14550 "@14550" "3f0ee8e842e2ecff" [
    express .provider .effect .user [.«不面向未满十八岁且多数场景不收年龄难判断»],
    express .minor .duty .provider [.«事前取得父母或法定监护人书面同意»] { required := [.«未满十八岁»] },
    express .guardian .advice .provider [.«有疑问联系菜鸟»]]

-- 变更 · 平台可能据法律技术商业发展不时更新
def paragraph_15151 : Clause :=
  clause 15151 "@15151" "0e00cc5658be5290" [
    express .provider .possibility .user [.«据法律技术商业发展不时更新»],
    express .provider .duty .user [.«门户或服务中公告»] { required := [.«政策更新»] }]

-- 联系 · 有请求疑问或关切时，用户可通过下列方式联系
def paragraph_15425 : Clause :=
  clause 15425 "@15425" "63d5e2df7c27a384" [
    express .user .permission .provider [.«通过下列方式联系»] { required := [.«有请求疑问或关切»] }]

-- 公司 · 联系杭州菜鸟供应链管理有限公司
def paragraph_15576 : Clause :=
  clause 15576 "@15576" "b1d89d6bc73ea881" [] (sources := [15425]) (reason := "联系杭州菜鸟供应链管理有限公司")

-- 地址 · 杭州办公地址
def paragraph_15640 : Clause :=
  clause 15640 "@15640" "e784ab5c05233532" [] (sources := [15425]) (reason := "杭州办公地址")

-- 邮箱 · 国际合规联系邮箱
def paragraph_15712 : Clause :=
  clause 15712 "@15712" "afa263ec3b4b7276" [] (sources := [15425]) (reason := "国际合规联系邮箱")

-- 欧洲 · 从欧洲经济区或英国使用时，双方对应的效果为欧洲附录仅补充从欧洲经济区或英国使用的场景
def paragraph_15846 : Clause :=
  clause 15846 "@15846" "261903bd1ba2497d" [
    express .parties .effect .provider [.«欧洲附录仅补充从欧洲经济区或英国使用的场景»] { required := [.«从欧洲经济区或英国使用»] }]

-- 控制 · 位于欧洲经济区或英国且从欧洲经济区或英国使用时，平台对应的效果为杭州公司为控制者
def paragraph_16001 : Clause :=
  clause 16001 "@16001" "dd322303b1cd059b" [
    express .provider .effect .user [.«杭州公司为控制者»]
      { required := [.«位于欧洲经济区或英国», .«从欧洲经济区或英国使用»] }] (sources := [15846])

-- 基础 · 从欧洲经济区或英国使用时，平台对应的效果为结合数据和场景按合同必要法律要求未被权利压倒的利益或同意处理
def paragraph_16224 : Clause :=
  clause 16224 "@16224" "ce318641ec35082b" [
    express .provider .effect .user [.«结合数据和场景按合同必要法律要求未被权利压倒的利益或同意处理»]
      { required := [.«从欧洲经济区或英国使用»] }] (sources := [15846])

-- 利益 · 从欧洲经济区或英国使用且依赖正当利益时，平台对应的效果为正当利益通常含运营联络改进营销安全防诈
def paragraph_17038 : Clause :=
  clause 17038 "@17038" "ecda9eba6fb1102e" [
    express .provider .effect .user [.«正当利益通常含运营联络改进营销安全防诈»]
      { required := [.«从欧洲经济区或英国使用», .«依赖正当利益»] },
    express .provider .duty .user [.«适时说明其他利益»]
      { required := [.«从欧洲经济区或英国使用», .«适宜说明其他利益»] }] (sources := [15846])

-- 告知 · 从欧洲经济区或英国使用，遵法要求提供数据或缔约要求提供数据时，平台应说明目的是否必须及未提供可能后果
def paragraph_17751 : Clause :=
  clause 17751 "@17751" "833098fffb26089a" [
    express .provider .duty .user [.«说明目的是否必须及未提供可能后果»]
      { required := [.«从欧洲经济区或英国使用»],
        alternatives := [.«遵法要求提供数据», .«缔约要求提供数据»] },
    express .user .possibility .provider [.«需提供数据方可使用全部功能»]
      { required := [.«从欧洲经济区或英国使用»] }] (sources := [15846])

-- 保留 · 从欧洲经济区或英国使用时，平台对应的效果为保留至持续合法商业需要结束或依法要求允许期限
def paragraph_18293 : Clause :=
  clause 18293 "@18293" "ef4b5a57eae8f5d7" [
    express .provider .effect .user [.«保留至持续合法商业需要结束或依法要求允许期限»] { required := [.«从欧洲经济区或英国使用»] },
    express .provider .duty .user [.«删除或匿名化»]
      { required := [.«从欧洲经济区或英国使用», .«无持续合法商业需要»],
        excluded := [.«删除匿名均暂不可行»] },
    express .provider .duty .user [.«安全存储隔离进一步处理直至能删除»]
      { required := [.«从欧洲经济区或英国使用», .«无持续合法商业需要», .«删除匿名均暂不可行»] }] (sources := [15846])

-- 咨询 · 从欧洲经济区或英国使用时，用户可向所列渠道咨询法律基础
def paragraph_18877 : Clause :=
  clause 18877 "@18877" "69668a28795ee875" [
    express .user .permission .provider [.«向所列渠道咨询法律基础»]
      { required := [.«从欧洲经济区或英国使用»] }] (sources := [15846])

-- 传输 · 从欧洲经济区或英国使用时，平台可能向区外含保护水平不同地区传输
def paragraph_19136 : Clause :=
  clause 19136 "@19136" "169c29a9ba37bad7" [
    express .provider .possibility .user [.«向区外含保护水平不同地区传输»] { required := [.«从欧洲经济区或英国使用»] },
    express .provider .duty .user [.«确保接收方保密并采取适当保护含标准条款等»]
      { required := [.«从欧洲经济区或英国使用», .«向区外传输»] }] (sources := [15846])

-- 居民 · 从欧洲经济区或英国使用且欧洲经济区或英国居民时，用户可随时联系行使下列权利
def paragraph_19670 : Clause :=
  clause 19670 "@19670" "8757d088a5ceab6d" [
    express .user .permission .provider [.«随时联系行使下列权利»]
      { required := [.«从欧洲经济区或英国使用», .«欧洲经济区或英国居民»] }] (sources := [15846])

-- 查改 · 从欧洲经济区或英国使用且欧洲经济区或英国居民时，用户可请求访问更正更新或申请删除
def paragraph_19875 : Clause :=
  clause 19875 "@19875" "93c9aa5b19be31fe" [
    express .user .claim .provider [.«访问更正更新或申请删除»]
      { required := [.«从欧洲经济区或英国使用», .«欧洲经济区或英国居民»] }] (sources := [19670])

-- 反对 · 从欧洲经济区或英国使用且欧洲经济区或英国居民时，用户可请求反对基于利益的处理及直接营销
def paragraph_19956 : Clause :=
  clause 19956 "@19956" "1d43c6198f8a3ebf" [
    express .user .claim .provider [.«反对基于利益的处理及直接营销»]
      { required := [.«从欧洲经济区或英国使用», .«欧洲经济区或英国居民»] }] (sources := [19670])

-- 限制 · 从欧洲经济区或英国使用且欧洲经济区或英国居民且满足特殊情形时，用户可请求限制处理或可携带
def paragraph_20115 : Clause :=
  clause 20115 "@20115" "beea38c9b0892540" [
    express .user .claim .provider [.«限制处理或可携带»]
      { required := [.«从欧洲经济区或英国使用», .«欧洲经济区或英国居民», .«满足特殊情形»] }] (sources := [19670])

-- 营销 · 从欧洲经济区或英国使用且欧洲经济区或英国居民时，用户可随时退出邮件或联系退出其他营销
def paragraph_20248 : Clause :=
  clause 20248 "@20248" "37fa88657fdb56a4" [
    express .user .permission .provider [.«随时退出邮件或联系退出其他营销»]
      { required := [.«从欧洲经济区或英国使用», .«欧洲经济区或英国居民»] }] (sources := [19670])

-- 撤回 · 从欧洲经济区或英国使用且欧洲经济区或英国居民且按同意收集处理时，用户可随时撤回同意
def paragraph_20616 : Clause :=
  clause 20616 "@20616" "7b99c0204115fdcb" [
    express .user .permission .provider [.«随时撤回同意»]
      { required := [.«从欧洲经济区或英国使用», .«欧洲经济区或英国居民», .«按同意收集处理»] },
    express .user .effect .provider [.«不影响此前处理和其他合法基础处理»]
      { required := [.«从欧洲经济区或英国使用», .«欧洲经济区或英国居民», .«撤回同意»] }] (sources := [19670])

-- 投诉 · 从欧洲经济区或英国使用且欧洲经济区或英国居民时，用户可向数据保护机关投诉
def paragraph_20986 : Clause :=
  clause 20986 "@20986" "f2bb38833a8ff931" [
    express .user .permission .authority [.«向数据保护机关投诉»]
      { required := [.«从欧洲经济区或英国使用», .«欧洲经济区或英国居民»] }] (sources := [19670])

-- 响应 · 从欧洲经济区或英国使用且收到权利请求时，平台应依适用法律响应全部权利请求
def paragraph_21168 : Clause :=
  clause 21168 "@21168" "7c5c7311452bf2ec" [
    express .provider .duty .user [.«依适用法律响应全部权利请求»]
      { required := [.«从欧洲经济区或英国使用», .«收到权利请求»] }] (sources := [15846])

-- 更新 · 从欧洲经济区或英国使用且知悉信息变化错误时，用户应通知变化错误供更新
def paragraph_21324 : Clause :=
  clause 21324 "@21324" "73a67b0a3181e316" [
    express .user .duty .provider [.«通知变化错误供更新»]
      { required := [.«从欧洲经济区或英国使用», .«知悉信息变化错误»] }] (sources := [15846])

-- 邮箱 · 位于欧洲经济区或英国且从欧洲经济区或英国使用时，用户可通过所列国际邮箱联系
def paragraph_21486 : Clause :=
  clause 21486 "@21486" "ed6ad64a8636be6f" [
    express .user .permission .provider [.«通过所列国际邮箱联系»]
      { required := [.«位于欧洲经济区或英国», .«从欧洲经济区或英国使用»] },
    express .user .duty .provider [.«邮件注明菜鸟国际指定英文标识»]
      { required := [.«从欧洲经济区或英国使用», .«向指定邮箱致函»] }] (sources := [15846])

-- 加州 · 加州居民且数据依据CCPA处理时，双方对应的效果为加州补充披露适用
def paragraph_21882 : Clause :=
  clause 21882 "@21882" "1cd4a8e5b2066efa" [
    express .parties .effect .provider [.«加州补充披露适用»] { required := [.«加州居民», .«数据依据CCPA处理»] },
    express .parties .effect .provider [.«补充披露不及该信息»] { excluded := [.«数据依据CCPA处理»] }]

-- 个人信息 · 加州居民且数据依据CCPA处理时，双方对应的效果为含可合理关联特定消费者或家庭的信息
def paragraph_22253 : Clause :=
  clause 22253 "@22253" "55b1286912f513d1" [
    express .parties .effect .provider [.«含可合理关联特定消费者或家庭的信息»]
      { required := [.«加州居民», .«数据依据CCPA处理»] }] (sources := [21882])

-- 历史 · 加州居民且数据依据CCPA处理时，平台对应的效果为前十二月收用或披露所列类别可能含推断
def paragraph_22534 : Clause :=
  clause 22534 "@22534" "55494f5711a73a57" [
    express .provider .effect .user [.«前十二月收用或披露所列类别可能含推断»]
      { required := [.«加州居民», .«数据依据CCPA处理»] }] (sources := [21882])

-- 销售 · 加州居民且数据依据CCPA处理时，平台对应的效果为称按政策共享不视为销售
def paragraph_22988 : Clause :=
  clause 22988 "@22988" "9eba398438b22ade" [
    express .provider .effect .user [.«称按政策共享不视为销售»]
      { required := [.«加州居民», .«数据依据CCPA处理»] }] (sources := [21882])

-- 请求 · 加州居民且数据依据CCPA处理时，用户可请求请求披露收用情况及访问
def paragraph_23207 : Clause :=
  clause 23207 "@23207" "7f4d8a119f260ac4" [
    express .user .claim .provider [.«请求披露收用情况及访问»] { required := [.«加州居民», .«数据依据CCPA处理»] },
    express .user .claim .provider [.«请求删除»] { required := [.«加州居民», .«数据依据CCPA处理», .«满足相应删除条件»] },
    express .provider .ban .user [.«区别定价或区别服务质量»]
      { required := [.«加州居民», .«数据依据CCPA处理»],
        excluded := [.«差异与信息相关», .«法律另行允许»] }] (sources := [21882])

-- 追踪 · 加州居民且数据依据CCPA处理时，平台可能可能无法响应浏览器勿跟踪信号
def paragraph_23616 : Clause :=
  clause 23616 "@23616" "7bdf7aea91e16844" [
    express .provider .possibility .user [.«可能无法响应浏览器勿跟踪信号»]
      { required := [.«加州居民», .«数据依据CCPA处理»] },
    express .group .possibility .provider [.«追踪线上活动供广告及个性化等»]
      { required := [.«加州居民», .«数据依据CCPA处理»] },
    express .user .effect .provider [.«退出不保证无广告或无第三方兴趣广告»] { required := [.«选择退出追踪»] },
    express .user .effect .provider [.«依机制排除相应网络平台的兴趣广告»]
      { required := [.«选择退出追踪»] }] (sources := [21882])

-- 名单 · 加州居民，排除本自然年已请求时，用户可每自然年一次请求为营销披露特定数据的第三方名单
def paragraph_24865 : Clause :=
  clause 24865 "@24865" "a64b8a6b93c93eab" [
    express .user .permission .provider [.«每自然年一次请求为营销披露特定数据的第三方名单»]
      { required := [.«加州居民»],
        excluded := [.«本自然年已请求»] },
    express .user .duty .provider [.«申明加州居民并提供当前加州回信地址»] { required := [.«申请营销第三方名单»] },
    express .user .advice .provider [.«预留至多三十日等待回复»]
      { required := [.«申请营销第三方名单»] }] (sources := [21882])

-- 代理 · 加州居民时，用户可按联系章节自行或由授权代理联系行权
def paragraph_25275 : Clause :=
  clause 25275 "@25275" "b9d3192911710d85" [
    express .user .permission .provider [.«按联系章节自行或由授权代理联系行权»] { required := [.«加州居民»] },
    express .provider .possibility .user [.«请求足以确认身份的信息含核实使用»]
      { required := [.«加州居民», .«收到权利请求»] }] (sources := [21882])

def agreement : Agreement where
  version := "alibaba-cainiao-privacy-us-6a2f7b0d17abfad8"
  operator := "Hangzhou Cainiao Supply Chain Management Co., Ltd.（国际隐私政策）"
  clauses := [
    paragraph_684, paragraph_714, paragraph_1747, paragraph_1869,
    paragraph_1892, paragraph_1938, paragraph_2265, paragraph_2501,
    paragraph_2937, paragraph_3395, paragraph_3977, paragraph_4531,
    paragraph_4653, paragraph_5090, paragraph_5427, paragraph_5868,
    paragraph_6525, paragraph_6607, paragraph_6649, paragraph_6694,
    paragraph_6773, paragraph_6854, paragraph_7001, paragraph_7039,
    paragraph_7245, paragraph_7375, paragraph_7699, paragraph_8438,
    paragraph_8776, paragraph_8886, paragraph_9215, paragraph_9640,
    paragraph_10039, paragraph_10133, paragraph_10416, paragraph_10461,
    paragraph_10596, paragraph_10668, paragraph_10782, paragraph_11349,
    paragraph_12107, paragraph_12654, paragraph_13495, paragraph_13921,
    paragraph_14550, paragraph_15151, paragraph_15425, paragraph_15576,
    paragraph_15640, paragraph_15712, paragraph_15846, paragraph_16001,
    paragraph_16224, paragraph_17038, paragraph_17751, paragraph_18293,
    paragraph_18877, paragraph_19136, paragraph_19670, paragraph_19875,
    paragraph_19956, paragraph_20115, paragraph_20248, paragraph_20616,
    paragraph_20986, paragraph_21168, paragraph_21324, paragraph_21486,
    paragraph_21882, paragraph_22253, paragraph_22534, paragraph_22988,
    paragraph_23207, paragraph_23616, paragraph_24865, paragraph_25275]

end Lean4Terms.Corporations.Alibaba.Cainiao.US.Privacy.Effective20230403H6a2f7b0d
