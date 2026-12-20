import Lean4Terms.Domains.Terms.Agreement

namespace Lean4Terms.Corporations.Alibaba.AlibabaCom.US.ChannelTerms.Effective20260317Hc8f1c014

open Lean4Terms.Agreements

-- 阅读 · 用户被建议仔细阅读条款
def paragraph_7500 : Clause :=
  clause 7500 "@7500" "24892dcd9d5c15ec" [
    express .user .advice .provider [.«仔细阅读条款»]]

-- 范围 · 双方对应的效果为包括国际站网页移动应用及其他门户
def paragraph_7550 : Clause :=
  clause 7550 "@7550" "6fdc6ad4a69ed7be" [
    express .parties .effect .provider [.«包括国际站网页移动应用及其他门户»]]

-- 相对方 · 双方对应的效果为与第二条所定主体缔结约束性协议
def paragraph_8100 : Clause :=
  clause 8100 "@8100" "551f6eebef30b3bd" [
    express .parties .effect .provider [.«与第二条所定主体缔结约束性协议»]]

-- 对象 · 平台对应的效果为不面向最终用户
def paragraph_8383 : Clause :=
  clause 8383 "@8383" "1a13ceba7e39b022" [
    express .provider .effect .user [.«不面向最终用户»]]

-- 市场 · 双方对应的效果为仅供供应商与转售者批发交易
def paragraph_8445 : Clause :=
  clause 8445 "@8445" "cd5b64d08f0310d1" [
    express .parties .effect .provider [.«仅供供应商与转售者批发交易»]]

-- 身份 · 双方对应的效果为商品只供批发
def paragraph_8635 : Clause :=
  clause 8635 "@8635" "48cf5f39e1914f3f" [
    express .parties .effect .provider [.«商品只供批发»],
    express .user .effect .provider [.«声明专业转售且购买仅为该目的»] { required := [.«访问网站»] }]

-- 并入 · 双方对应的效果为网站与服务含软件产品电子平台受本文隐私上架及其他规则约束
def paragraph_8889 : Clause :=
  clause 8889 "1.1" "207b1796294d992a" [
    express .parties .effect .provider [.«网站与服务含软件产品电子平台受本文隐私上架及其他规则约束»],
    express .user .effect .provider [.«接受条款并受约束»] { required := [.«访问并使用网站和服务»] },
    express .user .ban .provider [.«访问使用网站服务»]
      { required := [.«不接受全部条款»] }]
    (needs := ["阿里巴巴隐私政策", "产品上架政策", "其他网站规则"])

-- 资格 · 下列任一情形排除接受与使用
def paragraph_9709 : Clause :=
  clause 9709 "1.2" "0506dc2d69e607f0" [] (reason := "下列任一情形排除接受与使用")

-- 年龄 · 未达订约法龄时，用户不得访问使用网站服务、接受条款
def paragraph_9797 : Clause :=
  clause 9797 "1.2.(a)" "e141a924303da199" [
    express .user .ban .provider [.«访问使用网站服务», .«接受条款»]
      { required := [.«未达订约法龄»] }] (sources := [9709])

-- 法限 · 香港居住地访问地等法律不许接收服务时，用户不得访问使用网站服务、接受条款
def paragraph_9983 : Clause :=
  clause 9983 "1.2.(b)" "c82a9abbf0b460c9" [
    express .user .ban .provider [.«访问使用网站服务», .«接受条款»]
      { required := [.«香港居住地访问地等法律不许接收服务»] }] (sources := [9709])

-- 角色 · 依本项并列读或结合第5.2条择一读，其他用途条件另计
def paragraph_10206 : Clause :=
  clause 10206 "1.2.(c)" "3a7ba085711c1a9c" [
    express .user .ban .provider [.«访问使用网站服务», .«接受条款»]
      { excluded := [.«以批发商身份使用»] } (reading := .wholesaleAndResale),
    express .user .ban .provider [.«访问使用网站服务», .«接受条款»]
      { excluded := [.«以转售商身份使用»] } (reading := .wholesaleAndResale),
    express .user .ban .provider [.«访问使用网站服务», .«接受条款»]
      { excluded := [.«以批发商身份使用», .«以转售商身份使用»] } (reading := .wholesaleOrResale),
    express .user .effect .provider [.«知悉不面向最终用户消费者»]] (sources := [9709])

-- 声明 · 须明确确认以下四项
def paragraph_10371 : Clause :=
  clause 10371 "1.3" "f905ac2bab995733" [] (reason := "须明确确认以下四项")

-- 市场 · 用户应确认仅批发市场
def paragraph_10422 : Clause :=
  clause 10422 "1.3.(i)" "e7e9d82e38ec7edd" [
    express .user .duty .provider [.«确认仅批发市场»]] (sources := [10371])

-- 服务 · 用户应确认仅供企业间批发
def paragraph_10486 : Clause :=
  clause 10486 "1.3.(ii)" "2854bf6ce3da49fe" [
    express .user .duty .provider [.«确认仅供企业间批发»]] (sources := [10371])

-- 目的 · 用户应声明只为向第三方转售而购买
def paragraph_10567 : Clause :=
  clause 10567 "1.3.(iii)" "03e3d437b5a117f9" [
    express .user .duty .provider [.«声明只为向第三方转售而购买»]] (sources := [10371])

-- 排除 · 用户应声明非个人工业职业自用的最终用户
def paragraph_10656 : Clause :=
  clause 10656 "1.3.(iv)" "d2cbbfe9b9d3bcfd" [
    express .user .duty .provider [.«声明非个人工业职业自用的最终用户»],
    express .provider .effect .user [.«不另核实此项用户声明»]] (sources := [10371])

-- 修订 · 平台有权随时在站公示修订条款
def paragraph_10848 : Clause :=
  clause 10848 "1.4" "dd9623fb18ad49b9" [
    express .provider .power .user [.«随时在站公示修订条款»],
    express .provider .duty .user [.«在站公布通知»] { required := [.«重大变更»] },
    express .user .effect .provider [.«同意修订适用»] { required := [.«继续访问或使用»] }]

-- 译文 · 平台提供译文时，双方适用顺序为使用访问以英文为准
def paragraph_11194 : Clause :=
  clause 11194 "1.5" "b2c7cdf5f4b2f3cc" [
    express .parties .priority .provider [.«使用访问以英文为准»]
      { required := [.«平台提供译文»] }
      (takesPriority := ["英文使用条款"])]
    (needs := ["英文使用条款"])

-- 补充 · 用户可能需与平台或关联方另签线上线下协议
def paragraph_11463 : Clause :=
  clause 11463 "1.6" "bbddfa2d5e3caa0d" [
    express .user .possibility .provider [.«需与平台或关联方另签线上线下协议»],
    express .parties .priority .provider [.«仅有关服务功能优先附加协议»]
      { required := [.«附加协议与条款冲突»] }
      (takesPriority := ["冲突服务的附加协议"])]
    (needs := ["冲突服务的附加协议", "投诉中心使用协议", "会员条款", "商业身份条款", "即时消息服务协议"])

-- 修改 · 排除授权人员书面修改时，双方不得其他方式更改条款
def paragraph_12116 : Clause :=
  clause 12116 "1.7" "0d23f76c88914ecd" [
    express .parties .ban .provider [.«其他方式更改条款»] { excluded := [.«授权人员书面修改»] }]

-- 内地 · 注册会员且来自中国大陆时，双方对应的效果为杭州阿里巴巴广告签约
def paragraph_12244 : Clause :=
  clause 12244 "2.1" "efb9c67175c80cb4" [
    express .parties .effect .provider [.«杭州阿里巴巴广告签约»] { required := [.«注册会员», .«来自中国大陆»] }]

-- 来源 · 两个新加坡主体以和或连接，个别及共同签约保留待定
def paragraph_12460 : Clause :=
  clause 12460 "2.1.(a)" "dbea7402965e3672" [
    express .parties .effect .provider [.«新加坡电商或全球供应商服务或两者签约»] { required := [.«注册会员», .«来自大陆以外»] },
    express .parties .effect .provider [.«阿里新加坡电商签约»]
      { required := [.«注册会员», .«来自大陆以外», .«选定电商公司»] },
    express .parties .effect .provider [.«全球供应商服务签约»]
      { required := [.«注册会员», .«来自大陆以外», .«选定全球供应商服务»] }] (sources := [12244])

-- 访问 · 委托句主体保留 Alibaba.uk
def paragraph_12512 : Clause :=
  clause 12512 "2.1.(b)" "20b77a50d4a89472" [
    express .parties .effect .provider [.«新加坡电商或全球供应商服务或两者签约»]
      { required := [.«注册会员», .«从指定法域访问并使用»] },
    express .parties .effect .provider [.«阿里新加坡电商签约»]
      { required := [.«注册会员», .«从指定法域访问并使用», .«选定电商公司»] },
    express .parties .effect .provider [.«全球供应商服务签约»]
      { required := [.«注册会员», .«从指定法域访问并使用», .«选定全球供应商服务»] },
    express .parties .effect .provider [.«指定法域为俄及所列十国»],
    express .external .permission .user [.«原文AlibabaUK委托关联方部分服务»]] (sources := [12244])

-- 注册 · 使用指定服务时，用户应先注册会员
def paragraph_13169 : Clause :=
  clause 13169 "2.2" "840bad0712f1ce77" [
    express .user .duty .provider [.«先注册会员»] { required := [.«使用指定服务»] },
    express .provider .power .user [.«不预告限付费者或另设条件»]]

-- 差异 · 平台可能各地区服务范围不同
def paragraph_13503 : Clause :=
  clause 13503 "2.3" "35e192c4b9269b89" [
    express .provider .possibility .user [.«各地区服务范围不同»],
    express .provider .disclaimer .user [.«保证特定服务或同等功能»],
    express .provider .power .user [.«限制拒绝或分级提供»]]

-- 调整 · 平台有权无须预告推出调整升级设限暂停或停止
def paragraph_13988 : Clause :=
  clause 13988 "2.4" "a50b49d6711cb06e" [
    express .provider .power .user [.«无须预告推出调整升级设限暂停或停止»],
    express .provider .ban .user [.«实质不利影响付费享用»] { required := [.«付费服务»] }]

-- 关联 · 相关主体可能代表平台提供部分服务
def paragraph_14297 : Clause :=
  clause 14297 "2.5" "440b9d05d2762042" [
    express .group .possibility .user [.«代表平台提供部分服务»]]

-- 推广 · 按本款列举项目界定推广服务
def paragraph_14403 : Clause :=
  clause 14403 "2.6" "9f21bd1ffe7274b7" [
    express .parties .effect .provider [.«推广含置顶和赞助展示»],
    express .parties .effect .provider [.«推广含自营第三方渠道直接间接支持用户业务品牌内容及衍生品»],
    express .parties .effect .provider [.«推广含平台后续公告服务»]]

-- 提供 · 平台有权自行决定推广服务可用范围
def paragraph_15190 : Clause :=
  clause 15190 "2.6@15190" "66a60bb6120aaa83" [
    express .provider .power .user [.«自行决定推广服务可用范围»]]

-- 守法 · 访问或使用时，用户应遵守适用法律法规
def paragraph_15354 : Clause :=
  clause 15354 "3.1" "9c5f587373cfa53b" [
    express .user .duty .provider [.«遵守适用法律法规»] { required := [.«访问或使用»] }]

-- 限制 · 下列内容利用限制适用于网站用户
def paragraph_15544 : Clause :=
  clause 15544 "3.2" "36dae87b1b96f8ad" [] (reason := "下列内容利用限制适用于网站用户")

-- 复制 · 用户不得复制下载再发布售卖分发转售服务或站内内容
def paragraph_15564 : Clause :=
  clause 15564 "3.2.(a)" "cf598a0f658ccbb5" [
    express .user .ban .provider [.«复制下载再发布售卖分发转售服务或站内内容»]] (sources := [15544])

-- 竞争 · 用户不得为竞争经营或商业利用复制汇编使用内容
def paragraph_15827 : Clause :=
  clause 15827 "3.2.(b)" "5a07e6688550f511" [
    express .user .ban .provider [.«为竞争经营或商业利用复制汇编使用内容»],
    express .user .ban .provider [.«系统检索建库»] { excluded := [.«书面许可检索»] },
    express .user .ban .provider [.«使用网站内容»] { required := [.«未明许用途»] }] (sources := [15544])

-- 代理 · 将两项缺失读作任缺一项或同时缺失，身份校验义务不受许可豁免
def paragraph_16437 : Clause :=
  clause 16437 "3.2.(c)" "7e48a1a9b0ac143b" [
    express .external .ban .provider [.«访问调用或操作平台产品服务»]
      { required := [.«第三方智能体或自动化程序»],
        excluded := [.«事先明确书面许可»] } (reading := .bothChecks),
    express .external .ban .provider [.«访问调用或操作平台产品服务»]
      { required := [.«第三方智能体或自动化程序»],
        excluded := [.«完成必要安全合规评估»] } (reading := .bothChecks),
    express .external .ban .provider [.«访问调用或操作平台产品服务»]
      { required := [.«第三方智能体或自动化程序»],
        excluded := [.«事先明确书面许可», .«完成必要安全合规评估»] } (reading := .eachMissingOnly),
    express .external .ban .provider [.«隐匿伪装身份或授权», .«规避突破安全校验措施»]
      { required := [.«第三方智能体或自动化程序»] },
    express .external .duty .provider [.«如实响应配合»] { required := [.«第三方智能体或自动化程序», .«触发安全校验»] },
    express .provider .power .user [.«采取必要技术限制风险处置并追责索赔»]
      { alternatives := [.«漠视访问要求», .«违反访问要求»] }] (sources := [15544])

-- 隐私 · 用户被建议阅读适用隐私文件
def paragraph_18119 : Clause :=
  clause 18119 "3.3" "cd539d58eca05bed" [
    express .user .advice .provider [.«阅读适用隐私文件»]] (needs := ["阿里巴巴隐私政策"])

-- 推荐 · 用户被建议阅读推荐结果规则
def paragraph_18313 : Clause :=
  clause 18313 "3.3.1" "4b25fd42a69c5d17" [
    express .user .advice .provider [.«阅读推荐结果规则»]] (needs := ["产品推荐规则"])

-- 外站 · 平台可通过链接接口提供外站入口
def paragraph_18525 : Clause :=
  clause 18525 "3.4" "f54890a6b2e00a70" [
    express .provider .permission .user [.«通过链接接口提供外站入口»],
    express .user .advice .provider [.«使用前阅读第三方条件与隐私»],
    express .provider .effect .user [.«不控制监看外站»],
    express .provider .disclaimer .user [.«外站及其提供内容产品服务»]]

-- 系统 · 用户不得损害平台或其他用户系统网络完整性、未经授权访问系统
def paragraph_19134 : Clause :=
  clause 19134 "3.5" "35fe49e72ad31298" [
    express .user .ban .provider [.«损害平台或其他用户系统网络完整性», .«未经授权访问系统»]]

-- 评价 · 用户不得损害评价系统包括小号刷好评和无据差评
def paragraph_19346 : Clause :=
  clause 19346 "3.6" "495007cfc94af563" [
    express .user .ban .provider [.«损害评价系统包括小号刷好评和无据差评»]]

-- 翻译 · 即时消息自动翻译的四项条件
def paragraph_19621 : Clause :=
  clause 19621 "3.7" "b75f3c431537aed6" [] (reason := "即时消息自动翻译的四项条件")

-- 默认 · 排除已在账户关闭自动收信翻译时，平台对应的效果为默认启用自动翻译收信
def paragraph_19640 : Clause :=
  clause 19640 "3.7.(a)" "6914892a677f0303" [
    express .provider .effect .user [.«默认启用自动翻译收信»] { excluded := [.«已在账户关闭自动收信翻译»] },
    express .user .permission .provider [.«在账户关闭自动收信翻译»]] (sources := [19621])

-- 参考 · 双方对应的效果为工具翻译仅供参考
def paragraph_19858 : Clause :=
  clause 19858 "3.7.(b)" "67f878f24b65de43" [
    express .parties .effect .provider [.«工具翻译仅供参考»],
    express .provider .disclaimer .user [.«译文准确完整及时适用明示或默示担保»]] (sources := [19621])

-- 原文 · 译文不一致或译文歧义时，双方适用顺序为原语言内容优先
def paragraph_20121 : Clause :=
  clause 20121 "3.7.(c)" "a384600149ce2c16" [
    express .parties .priority .provider [.«原语言内容优先»]
      { alternatives := [.«译文不一致», .«译文歧义»] }
      (takesPriority := ["自动翻译条款3.7c"])] (sources := [19621])
    (needs := ["自动翻译条款3.7c"])

-- 风险 · 使用或信赖自动翻译时，用户承担的责任为误解交易争议损失风险
def paragraph_20345 : Clause :=
  clause 20345 "3.7.(d)" "c36ebf3db1a8c8ca" [
    express .user .liability .provider [.«误解交易争议损失风险»] { required := [.«使用或信赖自动翻译»] },
    express .provider .disclaimer .user [.«误解交易争议损失风险»]
      { required := [.«使用或信赖自动翻译»] }] (sources := [19621])

-- 授权 · 法律允许且直接间接有利平台运营服务推广或用户业务，发布展示用户内容或向平台关联方或代表提供内容时，平台可全球永久免费不可撤销多层再许可、展示传输分发复制出版编辑改编翻译衍生、移除部分含水印标记、任何现有未来媒介含第三方渠道使用
def paragraph_20584 : Clause :=
  clause 20584 "3.8" "2d0b08c1b45ed24f" [
    express .provider .permission .user [.«全球永久免费不可撤销多层再许可», .«展示传输分发复制出版编辑改编翻译衍生», .«移除部分含水印标记», .«任何现有未来媒介含第三方渠道使用»]
      { required := [.«法律允许», .«直接间接有利平台运营服务推广或用户业务»],
        alternatives := [.«发布展示用户内容», .«向平台关联方或代表提供内容»] },
    express .group .permission .user [.«同范围使用与再许可»]
      { required := [.«法律允许», .«直接间接有利平台运营服务推广或用户业务»],
        alternatives := [.«发布展示用户内容», .«向平台关联方或代表提供内容»] }]

-- 权源 · 授予内容许可时，用户应保证有权授权且内容与许可使用含衍生不侵第三方权利
def paragraph_21849 : Clause :=
  clause 21849 "3.8@21849" "5d185fe4c922239b" [
    express .user .duty .provider [.«保证有权授权且内容与许可使用含衍生不侵第三方权利»]
      { required := [.«授予内容许可»] }] (sources := [20584])

-- 放弃 · 法律允许且服务相关使用时，用户对应的效果为放弃向平台关联方受让人被许可人主张内容知识产权
def paragraph_22220 : Clause :=
  clause 22220 "3.8@22220" "c47d8dc46804627f" [
    express .user .effect .provider [.«放弃向平台关联方受让人被许可人主张内容知识产权»]
      { required := [.«法律允许», .«服务相关使用»] }] (sources := [20584])

-- 数据 · 受数据保护法保护时，平台应仅依法使用保存
def paragraph_22493 : Clause :=
  clause 22493 "3.8@22493" "dbbb1e0efde26f95" [
    express .provider .duty .user [.«仅依法使用保存»] { required := [.«受数据保护法保护»] }] (sources := [20584])

-- 账户 · 使用指定服务时，用户应注册会员
def paragraph_22627 : Clause :=
  clause 22627 "4.1" "84993011a74902e2" [
    express .user .duty .provider [.«注册会员»] { required := [.«使用指定服务»] },
    express .user .ban .provider [.«同时注册多个会员账户»] { excluded := [.«平台批准»] },
    express .provider .power .user [.«取消终止账户»] { required := [.«有理由怀疑同时注册或控制多账户»] },
    express .provider .power .user [.«以任何理由拒绝注册»]]

-- 分配 · 完成注册时，平台应分配账户会员号及自选密码
def paragraph_23129 : Clause :=
  clause 23129 "4.2" "9e00d5d754da2858" [
    express .provider .duty .user [.«分配账户会员号及自选密码»] { required := [.«完成注册»] },
    express .provider .possibility .user [.«提供限储邮箱»]]

-- 保密 · 双方对应的效果为账号与凭据一一对应
def paragraph_23446 : Clause :=
  clause 23446 "4.3" "eb52481bfaee3271" [
    express .parties .effect .provider [.«账号与凭据一一对应»],
    express .user .duty .provider [.«保密保障凭据安全»] { required := [.«注册会员»] },
    express .user .liability .provider [.«账户全部活动无论授权与否»] { required := [.«注册会员»] },
    express .user .ban .provider [.«分享转让允许他人包括同事使用账户或凭据»] { required := [.«注册会员»] },
    express .user .duty .provider [.«立即通知平台»]
      { required := [.«注册会员»],
        alternatives := [.«知悉擅用», .«发现账户安全问题»] }]

-- 拟制 · 账户下活动时，用户对应的效果为视为已授权
def paragraph_24118 : Clause :=
  clause 24118 "4.4" "22370f286c9e2cca" [
    express .user .effect .provider [.«视为已授权»] { required := [.«账户下活动»] },
    express .user .effect .provider [.«视为已授权»] { required := [.«注册会员», .«使用网站服务»] }]

-- 共用 · 账户共用时，用户可能导致不可弥补损害
def paragraph_24519 : Clause :=
  clause 24519 "4.5" "6d2100c9055a3428" [
    express .user .possibility .provider [.«导致不可弥补损害»] { required := [.«账户共用»] },
    express .user .liability .provider [.«赔平台关联方及人员全部损害含利润»] { required := [.«账户共用», .«造成损失»] },
    express .provider .disclaimer .user [.«相关损失»] { alternatives := [.«账户共用», .«未维护安全»] },
    express .provider .power .user [.«无责暂停或终止账户»] { alternatives := [.«账户共用», .«未维护安全»] }]

-- 声明 · 下三项均以会员身份作保证
def paragraph_25350 : Clause :=
  clause 25350 "5.1" "59b372cf1e11bffa" [] (reason := "下三项均以会员身份作保证")

-- 权限 · 注册会员时，用户应保证具备接受授权和履约权力
def paragraph_25403 : Clause :=
  clause 25403 "5.1.(a)" "c71e96ffdc69ba2c" [
    express .user .duty .provider [.«保证具备接受授权和履约权力»] { required := [.«注册会员»] }] (sources := [25350])

-- 批发 · 注册会员时，用户应保证只为向第三方转售的批发业务访问使用
def paragraph_25543 : Clause :=
  clause 25543 "5.1.(b)" "91c17073e9fdda12" [
    express .user .duty .provider [.«保证只为向第三方转售的批发业务访问使用»]
      { required := [.«注册会员»] }] (sources := [25350])

-- 地址 · 企业会员时，组织应注册地填主要营业地分支视为总机构
def paragraph_25681 : Clause :=
  clause 25681 "5.1.(c)" "9ae0539ec1516789" [
    express .organization .duty .provider [.«注册地填主要营业地分支视为总机构»]
      { required := [.«企业会员»] }] (sources := [25350])

-- 身份 · 注册会员时，用户应保证为批发或转售商且非最终自用者
def paragraph_26009 : Clause :=
  clause 26009 "5.2" "7a341e6e3bc9c2c9" [
    express .user .duty .provider [.«保证为批发或转售商且非最终自用者»] { required := [.«注册会员»] }]

-- 资料 · 注册会员时，用户应提交主体业务产品服务资料
def paragraph_26163 : Clause :=
  clause 26163 "5.3" "bb840e0e430804ed" [
    express .user .duty .provider [.«提交主体业务产品服务资料»] { required := [.«注册会员»] }]

-- 质量 · 注册会员时，用户应保证注册及后续资料真实准确最新完整
def paragraph_26438 : Clause :=
  clause 26438 "5.3.(a)" "6fbcf5783987dc67" [
    express .user .duty .provider [.«保证注册及后续资料真实准确最新完整»]
      { required := [.«注册会员»] }] (sources := [26163])

-- 维护 · 注册会员时，用户应及时维护修正以保持真实准确最新完整
def paragraph_26644 : Clause :=
  clause 26644 "5.3.(b)" "35b5617bee12855e" [
    express .user .duty .provider [.«及时维护修正以保持真实准确最新完整»]
      { required := [.«注册会员»] }] (sources := [26163])

-- 联系 · 成为会员时，用户对应的效果为同意联系信息入库
def paragraph_26763 : Clause :=
  clause 26763 "5.4" "464627fbd86e048b" [
    express .user .effect .provider [.«同意联系信息入库»] { required := [.«成为会员»] },
    express .provider .permission .user [.«按隐私政策与其他用户分享联系信息及使用个人信息»] { required := [.«成为会员»] },
    express .group .permission .user [.«按隐私政策与其他用户分享联系信息及使用个人信息»]
      { required := [.«成为会员»] }]
    (needs := ["隐私政策"])

-- 权利 · 会员对内容和交易权利的保证
def paragraph_27050 : Clause :=
  clause 27050 "5.5" "d47f312ac87fc10d" [] (reason := "会员对内容和交易权利的保证")

-- 许可 · 发布展示提交用户内容时，用户应自行取得必要第三方许可
def paragraph_27103 : Clause :=
  clause 27103 "5.5.(a)" "832b6e09f066346a" [
    express .user .duty .provider [.«自行取得必要第三方许可»]
      { required := [.«发布展示提交用户内容»] }] (sources := [27050])

-- 侵权 · 发布展示提交用户内容时，用户应保证不侵第三方知识产权或其他人身财产权
def paragraph_27265 : Clause :=
  clause 27265 "5.5.(b)" "b1a6eeb64530128a" [
    express .user .duty .provider [.«保证不侵第三方知识产权或其他人身财产权»]
      { required := [.«发布展示提交用户内容»] }] (sources := [27050])

-- 销售 · 注册会员时，用户应保证有权且不侵权销售交易分销出口或要约
def paragraph_27506 : Clause :=
  clause 27506 "5.5.(c)" "0807648e2b6a79b0" [
    express .user .duty .provider [.«保证有权且不侵权销售交易分销出口或要约»]
      { required := [.«注册会员»] }] (sources := [27050])

-- 历史 · 注册会员时，用户应保证自己及相关人未被主要电商封禁移除或涉售假盗版
def paragraph_27778 : Clause :=
  clause 27778 "5.5.(d)" "6a09a34b1cb0a486" [
    express .user .duty .provider [.«保证自己及相关人未被主要电商封禁移除或涉售假盗版»]
      { required := [.«注册会员»] }] (sources := [27050])

-- 内容 · 会员提交、展示和发布的内容须满足下列条件
def paragraph_27973 : Clause :=
  clause 27973 "5.6" "fe56efbbe9759ac8" [] (reason := "会员提交、展示和发布的内容须满足下列条件")

-- 正面 · 发布展示提交用户内容时，用户应保证内容真实准确完整合法
def paragraph_28091 : Clause :=
  clause 28091 "5.6.a)" "5057ea78245c41bf" [
    express .user .duty .provider [.«保证内容真实准确完整合法»]
      { required := [.«发布展示提交用户内容»] }] (sources := [27973])

-- 误导 · 注册会员时，用户不得发布虚假误导欺诈内容
def paragraph_28134 : Clause :=
  clause 28134 "5.6.b)" "a996d490bab2c84b" [
    express .user .ban .provider [.«发布虚假误导欺诈内容»] { required := [.«注册会员»] }] (sources := [27973])

-- 有害 · 注册会员时，用户不得发布诽谤威胁骚扰淫秽冒犯性露骨或有害未成年内容
def paragraph_28176 : Clause :=
  clause 28176 "5.6.c)" "59b2f516f98d63f2" [
    express .user .ban .provider [.«发布诽谤威胁骚扰淫秽冒犯性露骨或有害未成年内容»]
      { required := [.«注册会员»] }] (sources := [27973])

-- 歧视 · 注册会员时，用户不得发布或鼓励基于种族性别信仰国籍残疾性取向年龄的歧视
def paragraph_28334 : Clause :=
  clause 28334 "5.6.d)" "e9f927e9a6275af3" [
    express .user .ban .provider [.«发布或鼓励基于种族性别信仰国籍残疾性取向年龄的歧视»]
      { required := [.«注册会员»] }] (sources := [27973])

-- 上架 · 注册会员时，用户不得内容违反上架政策条款或附加协议
def paragraph_28493 : Clause :=
  clause 28493 "5.6.e)" "1164b4c75d37aa6d" [
    express .user .ban .provider [.«内容违反上架政策条款或附加协议»]
      { required := [.«注册会员»] }] (sources := [27973])
    (needs := ["产品上架政策"])

-- 合规 · 注册会员时，用户不得内容违法或鼓励可能违法行为含出口消费者价格竞争广告环境及汞等有害品
def paragraph_28589 : Clause :=
  clause 28589 "5.6.f)" "b6660ff9d541b01e" [
    express .user .ban .provider [.«内容违法或鼓励可能违法行为含出口消费者价格竞争广告环境及汞等有害品»]
      { required := [.«注册会员»] }] (sources := [27973])

-- 链接 · 注册会员时，用户不得直接间接链接含可能违规内容网站
def paragraph_28948 : Clause :=
  clause 28948 "5.6.g)" "94a0dbb5cbdd9f81" [
    express .user .ban .provider [.«直接间接链接含可能违规内容网站»]
      { required := [.«注册会员»] }] (sources := [27973])

-- 行为 · 以下会员行为承诺各自独立
def paragraph_29073 : Clause :=
  clause 29073 "5.7" "9a48f60d09887393" [] (reason := "以下会员行为承诺各自独立")

-- 法规 · 注册会员时，用户应在站依法活动
def paragraph_29149 : Clause :=
  clause 29149 "5.7.a)" "3f1c94d74d550ad3" [
    express .user .duty .provider [.«在站依法活动»] { required := [.«注册会员»] }] (sources := [29073])

-- 诚信 · 注册会员时，用户应诚信交易
def paragraph_29246 : Clause :=
  clause 29246 "5.7.b)" "d9f26c65abd7dec8" [
    express .user .duty .otherUser [.«诚信交易»] { required := [.«注册会员»] }] (sources := [29073])

-- 协议 · 注册会员时，用户应遵守条款及附加协议
def paragraph_29329 : Clause :=
  clause 29329 "5.7.c)" "6f1e9a99d09d9293" [
    express .user .duty .provider [.«遵守条款及附加协议»] { required := [.«注册会员»] }] (sources := [29073])

-- 欺诈 · 注册会员时，用户不得借服务欺诈含销赃盗卡
def paragraph_29428 : Clause :=
  clause 29428 "5.7.d)" "c5dd8f705a145df8" [
    express .user .ban .provider [.«借服务欺诈含销赃盗卡»] { required := [.«注册会员»] }] (sources := [29073])

-- 冒充 · 注册会员时，用户不得冒充歪曲身份或关联
def paragraph_29580 : Clause :=
  clause 29580 "5.7.e)" "6d0612ee0d440524" [
    express .user .ban .provider [.«冒充歪曲身份或关联»] { required := [.«注册会员»] }] (sources := [29073])

-- 骚扰 · 注册会员时，用户不得垃圾信息或钓鱼
def paragraph_29690 : Clause :=
  clause 29690 "5.7.f)" "0057b063179bb7c5" [
    express .user .ban .provider [.«垃圾信息或钓鱼»] { required := [.«注册会员»] }] (sources := [29073])

-- 违法 · 注册会员时，用户不得其他违法或鼓励教唆违法
def paragraph_29729 : Clause :=
  clause 29729 "5.7.g)" "bbe05cd36bd65743" [
    express .user .ban .provider [.«其他违法或鼓励教唆违法»] { required := [.«注册会员»] }] (sources := [29073])

-- 名录 · 注册会员时，用户不得试图复制利用或占有平台专有目录数据库清单
def paragraph_29936 : Clause :=
  clause 29936 "5.7.h)" "7f5e3b2d56656fa2" [
    express .user .ban .provider [.«试图复制利用或占有平台专有目录数据库清单»]
      { required := [.«注册会员»] }] (sources := [29073])

-- 危害 · 注册会员时，用户不得使用破坏干扰截取或侵占软硬件数据和个人信息的病毒装置代码
def paragraph_30074 : Clause :=
  clause 30074 "5.7.i)" "4a713c046d0a3e7c" [
    express .user .ban .provider [.«使用破坏干扰截取或侵占软硬件数据和个人信息的病毒装置代码»]
      { required := [.«注册会员»] }] (sources := [29073])

-- 完整 · 注册会员时，用户不得破坏数据系统网络完整性或未经授权访问
def paragraph_30294 : Clause :=
  clause 30294 "5.7.j)" "0320f85209576b87" [
    express .user .ban .provider [.«破坏数据系统网络完整性或未经授权访问»]
      { required := [.«注册会员»] }] (sources := [29073])

-- 制裁 · 注册会员时，用户应保证本人管理控制方关联方及组织经营法域未受经济或欺诈制裁
def paragraph_30492 : Clause :=
  clause 30492 "5.7.k)" "505beeff0f7fcd08" [
    express .user .duty .provider [.«保证本人管理控制方关联方及组织经营法域未受经济或欺诈制裁»]
      { required := [.«注册会员»] }] (sources := [29073])

-- 责任 · 注册会员时，用户不得使平台或关联方担责
def paragraph_30816 : Clause :=
  clause 30816 "5.7.l)" "70e90af85b320e48" [
    express .user .ban .provider [.«使平台或关联方担责»] { required := [.«注册会员»] }] (sources := [29073])

-- 同业 · 注册会员时，用户不得借网站账户服务开展相同或类似电商市场业务
def paragraph_30925 : Clause :=
  clause 30925 "5.8" "1041e9abcfc74422" [
    express .user .ban .provider [.«借网站账户服务开展相同或类似电商市场业务»] { required := [.«注册会员»] }]

-- 推荐 · 提供业务推荐人时，用户应取得所需同意批准与豁免
def paragraph_31091 : Clause :=
  clause 31091 "5.9" "719838d891fbfe94" [
    express .user .duty .provider [.«取得所需同意批准与豁免»] { required := [.«提供业务推荐人»] }]

-- 身份 · 提供业务推荐人时，用户应取得担任推荐人同意
def paragraph_31263 : Clause :=
  clause 31263 "5.9.(a)" "36b06f73a6309c24" [
    express .user .duty .provider [.«取得担任推荐人同意»] { required := [.«提供业务推荐人»] }] (sources := [31091])

-- 公布 · 提供业务推荐人时，用户应取得代为发布其联系信息推荐信评论同意
def paragraph_31297 : Clause :=
  clause 31297 "5.9.(b)" "7e811e25a1d5cad5" [
    express .user .duty .provider [.«取得代为发布其联系信息推荐信评论同意»]
      { required := [.«提供业务推荐人»] }] (sources := [31091])

-- 联系 · 提供业务推荐人时，用户应保证推荐信评论真实准确及允许第三方核实
def paragraph_31409 : Clause :=
  clause 31409 "5.9.(c)" "e68ba0bbf7ccb7da" [
    express .user .duty .provider [.«保证推荐信评论真实准确及允许第三方核实»] { required := [.«提供业务推荐人»] },
    express .external .permission .user [.«无需会员同意联系推荐人»]
      { required := [.«提供业务推荐人»] }] (sources := [31091])

-- 合作 · 注册会员，提供服务所需或评估违约或处理投诉时，用户应提供必要资料批准与合理协助
def paragraph_31700 : Clause :=
  clause 31700 "5.10" "ad94695da2e55741" [
    express .user .duty .provider [.«提供必要资料批准与合理协助»]
      { required := [.«注册会员»],
        alternatives := [.«提供服务所需», .«评估违约», .«处理投诉»] },
    express .provider .noDuty .user [.«延长服务期»] { required := [.«不配合致延迟暂停终止»] },
    express .provider .disclaimer .user [.«相应损失»] { required := [.«不配合致延迟暂停终止»] }]

-- 监看 · 平台有权主动监看编辑控制
def paragraph_32286 : Clause :=
  clause 32286 "5.11" "230ca725e230d88b" [
    express .provider .power .user [.«主动监看编辑控制»],
    express .provider .noDuty .user [.«主动监看编辑控制»],
    express .provider .effect .user [.«不背书核验认证会员内容»],
    express .user .liability .provider [.«自负沟通内容责任»] { required := [.«注册会员»] },
    express .user .possibility .provider [.«因发布承担法律责任»]]

-- 终端 · 注册会员时，用户应声明不属任一法域产品安全消费监管下最终用户包括职业工业自用
def paragraph_33004 : Clause :=
  clause 33004 "5.12" "a9078d9f85924a37" [
    express .user .duty .provider [.«声明不属任一法域产品安全消费监管下最终用户包括职业工业自用»] { required := [.«注册会员»] },
    express .user .ban .provider [.«违反转售资格取得商品»] { required := [.«注册会员»] },
    express .user .effect .provider [.«构成重大违约»] { required := [.«注册会员», .«违反转售资格取得商品»] },
    express .user .duty .provider [.«保证号码属商业使用获授权并声明不适用住宅个人呼叫短信规则»]
      { required := [.«注册会员», .«提供电话»] }]

-- 限制 · 双方对应的效果为网站服务仅供批发
def paragraph_33984 : Clause :=
  clause 33984 "5.13" "e31b136537f3fff2" [
    express .parties .effect .provider [.«网站服务仅供批发»]]

-- 授权 · 排除批发转售企业或其授权代表时，用户不得使用网站服务
def paragraph_34122 : Clause :=
  clause 34122 "5.13.(a)" "2f65e9fad0c0c5c8" [
    express .user .ban .provider [.«使用网站服务»] { excluded := [.«批发转售企业或其授权代表»] }] (sources := [33984])

-- 排除 · 消费者或最终用户时，用户不得使用网站服务
def paragraph_34222 : Clause :=
  clause 34222 "5.13.(b)" "d0332a251cc8ca1e" [
    express .user .ban .provider [.«使用网站服务»] { alternatives := [.«消费者», .«最终用户»] },
    express .parties .effect .provider [.«起订量阶梯价定制报价不得解释为最终用户功能»]] (sources := [33984])

-- 守法 · 注册会员时，用户应自行确保访问使用符合所在法域
def paragraph_34645 : Clause :=
  clause 34645 "5.14" "4303db60898e2409" [
    express .user .duty .provider [.«自行确保访问使用符合所在法域»] { required := [.«注册会员»] }]

-- 经营 · 会员及关联方的合规保证
def paragraph_34890 : Clause :=
  clause 34890 "5.15" "a5eb60844d48deaf" [] (reason := "会员及关联方的合规保证")

-- 合规 · 注册会员时，用户应保证自己与关联方经营依法含安全隐私认证进出口劳工环境反贿赂洗钱
def paragraph_34944 : Clause :=
  clause 34944 "5.15.(a)" "6e655a1bbf1e09fb" [
    express .user .duty .provider [.«保证自己与关联方经营依法含安全隐私认证进出口劳工环境反贿赂洗钱»]
      { required := [.«注册会员»] }] (sources := [34890])

-- 制裁 · 注册会员时，用户应保证自身及关联方非已颁或拟颁贸易制裁法律限制对象
def paragraph_35418 : Clause :=
  clause 35418 "5.15.(b)" "46614b45c433a37f" [
    express .user .duty .provider [.«保证自身及关联方非已颁或拟颁贸易制裁法律限制对象»]
      { required := [.«注册会员»] }] (sources := [34890])

-- 标的 · 注册会员时，用户应保证自己及关联方不提供可能触发贸易制裁限制的产品服务
def paragraph_35647 : Clause :=
  clause 35647 "5.15.(c)" "01b86fd665f7ee08" [
    express .user .duty .provider [.«保证自己及关联方不提供可能触发贸易制裁限制的产品服务»]
      { required := [.«注册会员»] }] (sources := [34890])

-- 交易 · 注册会员时，用户应保证自身母公司关联方不直接间接与所指主体交易或提供资金货物服务
def paragraph_35841 : Clause :=
  clause 35841 "5.15.(d)" "bf16f274cf35c2fe" [
    express .user .duty .provider [.«保证自身母公司关联方不直接间接与所指主体交易或提供资金货物服务»]
      { required := [.«注册会员»] }] (sources := [34890])

-- 出口 · 注册会员时，用户应始终遵守适用出口制裁规则含中美及安理会
def paragraph_36004 : Clause :=
  clause 36004 "5.15.(e)" "846ec8880f8fe10c" [
    express .user .duty .provider [.«始终遵守适用出口制裁规则含中美及安理会»]
      { required := [.«注册会员»] }] (sources := [34890])

-- 加州 · 适用于本人及关联方销售法定需加警示产品
def paragraph_36379 : Clause :=
  clause 36379 "5.15.(f)" "c753c38b64cd667e" [] (sources := [34890]) (reason := "适用于本人及关联方销售法定需加警示产品")

-- 展示 · 需加州65号警示卖家时，用户应及时在详情页依法展示65号警示
def paragraph_36546 : Clause :=
  clause 36546 "5.15.(i)" "9e13c638b5822484" [
    express .user .duty .provider [.«及时在详情页依法展示65号警示»]
      { required := [.«需加州65号警示卖家»] }] (sources := [36379])

-- 代示 · 需加州65号警示卖家时，平台可代为展示65号警示
def paragraph_36660 : Clause :=
  clause 36660 "5.15.(ii)" "78d8d88c34812f37" [
    express .provider .permission .user [.«代为展示65号警示»]
      { required := [.«需加州65号警示卖家»] }] (sources := [36379])

-- 变更 · 需加州65号警示卖家，排除需修改或不再法定要求时，用户不得修订移除警示
def paragraph_36743 : Clause :=
  clause 36743 "5.15.(iii)" "a08d1560d7511579" [
    express .user .ban .provider [.«修订移除警示»]
      { required := [.«需加州65号警示卖家»],
        excluded := [.«需修改», .«不再法定要求»] }] (sources := [36379])

-- 目的地 · 注册会员时，用户应保证自己关联方产品符合当地及目的地法律及国际公约含劳工标准
def paragraph_36917 : Clause :=
  clause 36917 "5.15.(g)" "9468555c04e71671" [
    express .user .duty .provider [.«保证自己关联方产品符合当地及目的地法律及国际公约含劳工标准»] { required := [.«注册会员»] },
    express .provider .power .user [.«在该市场移除或停售产品»]
      { required := [.«该市场不允许产品»] }] (sources := [34890])

-- 欧盟 · 向欧盟用户提供商品服务时，用户应保证符合适用欧盟规则
def paragraph_37547 : Clause :=
  clause 37547 "5.15.(h)" "8599295df9f57a47" [
    express .user .duty .provider [.«保证符合适用欧盟规则»]
      { required := [.«向欧盟用户提供商品服务»] }] (sources := [34890])

-- 购买 · 拟完成购买时，用户应在平台界面作下列确认
def paragraph_37687 : Clause :=
  clause 37687 "5.15.(i)@37687" "0ace04200d2da617" [
    express .user .duty .provider [.«在平台界面作下列确认»] { required := [.«拟完成购买»] }] (sources := [34890])

-- 身份 · 拟完成购买时，用户应确认专业批发或转售商身份
def paragraph_37823 : Clause :=
  clause 37823 "5.15.(a)@37823" "2399331489e04cdf" [
    express .user .duty .provider [.«确认专业批发或转售商身份»] { required := [.«拟完成购买»] }] (sources := [37687])

-- 用途 · 拟完成购买时，用户应确认批发及转售目的
def paragraph_37895 : Clause :=
  clause 37895 "5.15.(b)@37895" "bb75ed73ee20dd3b" [
    express .user .duty .provider [.«确认批发及转售目的»] { required := [.«拟完成购买»] }] (sources := [37687])

-- 最终 · 拟完成购买时，用户应确认非工业职业个人自用最终用户
def paragraph_37967 : Clause :=
  clause 37967 "5.15.(c)@37967" "f2da132ff394b985" [
    express .user .duty .provider [.«确认非工业职业个人自用最终用户»]
      { required := [.«拟完成购买»] }] (sources := [37687])

-- 理解 · 拟完成购买时，用户应确认理解接受仅供批发
def paragraph_38065 : Clause :=
  clause 38065 "5.15.(d)@38065" "786b8e96ba0ee5ae" [
    express .user .duty .provider [.«确认理解接受仅供批发»] { required := [.«拟完成购买»] }] (sources := [37687])

-- 效力 · 双方对应的效果为确认不构成认定或核实
def paragraph_38146 : Clause :=
  clause 38146 "5.15.(j)" "7d80a6059d442c6b" [
    express .parties .effect .provider [.«确认不构成认定或核实»],
    express .provider .effect .user [.«仅为中介»],
    express .provider .noDuty .user [.«独立认定监控核实身份用途»]] (sources := [34890])

-- 停用 · 不符合以上要求时，用户应立即停用服务
def paragraph_38537 : Clause :=
  clause 38537 "5.15@38537" "318b8d95eb5bf9f4" [
    express .user .duty .provider [.«立即停用服务»] { required := [.«不符合以上要求»] },
    express .provider .power .user [.«酌处含终止服务关订单终止账户并保留权利»]
      { alternatives := [.«合理认为违法», .«合理认为有违法威胁»] }] (sources := [34890])

-- 处置 · 平台在合理认定下列情形时可裁量处置部分或全部内容
def paragraph_39170 : Clause :=
  clause 39170 "6.1" "035ff237e9f85150" [] (reason := "平台在合理认定下列情形时可裁量处置部分或全部内容")

-- 违法 · 合理认为内容违法时，平台有权移除修改或拒绝部分全部内容
def paragraph_39372 : Clause :=
  clause 39372 "6.1.(i)" "4399ff4e0cabbdc2" [
    express .provider .power .user [.«移除修改或拒绝部分全部内容»]
      { required := [.«合理认为内容违法»] }] (sources := [39170])

-- 违约 · 合理认为内容违约时，平台有权移除修改或拒绝部分全部内容
def paragraph_39422 : Clause :=
  clause 39422 "6.1.(ii)" "1a8632cb47675b6f" [
    express .provider .power .user [.«移除修改或拒绝部分全部内容»]
      { required := [.«合理认为内容违约»] }] (sources := [39170])

-- 责任 · 合理认为内容可能致平台或关联方担责时，平台有权移除修改或拒绝部分全部内容
def paragraph_39457 : Clause :=
  clause 39457 "6.1.(iii)" "c3ffe8d02e133a62" [
    express .provider .power .user [.«移除修改或拒绝部分全部内容»]
      { required := [.«合理认为内容可能致平台或关联方担责»] }] (sources := [39170])

-- 侵权 · 合理认为内容侵权时，平台有权移除修改或拒绝部分全部内容
def paragraph_39521 : Clause :=
  clause 39521 "6.1.(iv)" "7936452840bd7426" [
    express .provider .power .user [.«移除修改或拒绝部分全部内容»]
      { required := [.«合理认为内容侵权»] }] (sources := [39170])

-- 损害 · 合理认为可能损会员第三人平台关联方利益时，平台有权移除修改或拒绝部分全部内容
def paragraph_39560 : Clause :=
  clause 39560 "6.1.(v)" "86970cfb63e4b07e" [
    express .provider .power .user [.«移除修改或拒绝部分全部内容»]
      { required := [.«合理认为可能损会员第三人平台关联方利益»] }] (sources := [39170])

-- 其他 · 平台裁量认为其他不当且有合理依据时，平台有权移除修改或拒绝部分全部内容
def paragraph_39654 : Clause :=
  clause 39654 "6.1.(vi)" "d3f1d9e3ff3906eb" [
    express .provider .power .user [.«移除修改或拒绝部分全部内容»]
      { required := [.«平台裁量认为其他不当», .«有合理依据»] }] (sources := [39170])

-- 处分 · 会员违约或有合理理由认为会员违约时，平台有权酌情处分
def paragraph_39726 : Clause :=
  clause 39726 "6.2" "3ba6d89b23db6da9" [
    express .provider .power .user [.«酌情处分»] { alternatives := [.«会员违约», .«有合理理由认为会员违约»] }]

-- 账号 · 会员违约或有合理理由认为会员违约时，平台有权暂停或终止本账户及平台裁定相关账户
def paragraph_39979 : Clause :=
  clause 39979 "6.2.(i)" "d4fb5c1215f6d0ea" [
    express .provider .power .user [.«暂停或终止本账户及平台裁定相关账户»]
      { alternatives := [.«会员违约», .«有合理理由认为会员违约»] },
    express .provider .disclaimer .user [.«暂停终止造成的相关损失»]
      { required := [.«依本项暂停或终止»] }] (sources := [39726])

-- 服务 · 会员违约或有合理理由认为会员违约时，平台有权限制降级暂停终止订阅及当前未来访问使用
def paragraph_40247 : Clause :=
  clause 40247 "6.2.(ii)" "03477bee4d0aff29" [
    express .provider .power .user [.«限制降级暂停终止订阅及当前未来访问使用»]
      { alternatives := [.«会员违约», .«有合理理由认为会员违约»] }] (sources := [39726])

-- 内容 · 会员违约或有合理理由认为会员违约时，平台有权移除或限制上架及内容数量
def paragraph_40377 : Clause :=
  clause 40377 "6.2.(iii)" "70160258cb62ad6b" [
    express .provider .power .user [.«移除或限制上架及内容数量»]
      { alternatives := [.«会员违约», .«有合理理由认为会员违约»] }] (sources := [39726])

-- 功能 · 会员违约或有合理理由认为会员违约时，平台有权酌定其他功能限制
def paragraph_40599 : Clause :=
  clause 40599 "6.2.(iv)" "782a39d717b7c1a8" [
    express .provider .power .user [.«酌定其他功能限制»]
      { alternatives := [.«会员违约», .«有合理理由认为会员违约»] }] (sources := [39726])

-- 其他 · 会员违约或有合理理由认为会员违约时，平台有权酌定必要适当其他纠正处分处罚
def paragraph_40764 : Clause :=
  clause 40764 "6.2.(v)" "b5989b45b05ccf1e" [
    express .provider .power .user [.«酌定必要适当其他纠正处分处罚»]
      { alternatives := [.«会员违约», .«有合理理由认为会员违约»] }] (sources := [39726])

-- 认定 · 下列情形视为违约，未穷尽
def paragraph_40895 : Clause :=
  clause 40895 "6.3" "fbd198df2114cd99" [] (reason := "下列情形视为违约，未穷尽")

-- 履约 · 第三方投诉索赔且合理认为故意或实质不履约含收款未交或重大不符时，用户对应的效果为视为会员违约
def paragraph_41063 : Clause :=
  clause 41063 "6.3.a)" "c4b64906a707ea2e" [
    express .user .effect .provider [.«视为会员违约»]
      { required := [.«第三方投诉索赔», .«合理认为故意或实质不履约含收款未交或重大不符»] }] (sources := [40895])

-- 盗卡 · 合理怀疑盗卡或用虚假误导资料交易时，用户对应的效果为视为会员违约
def paragraph_41606 : Clause :=
  clause 41606 "6.3.b)" "3f966ba2502f4010" [
    express .user .effect .provider [.«视为会员违约»]
      { required := [.«合理怀疑盗卡或用虚假误导资料交易»] }] (sources := [40895])

-- 信息 · 合理怀疑信息过期不全不实不准误导时，用户对应的效果为视为会员违约
def paragraph_41784 : Clause :=
  clause 41784 "6.3.c)" "5402db4b9668b9b7" [
    express .user .effect .provider [.«视为会员违约»]
      { required := [.«合理怀疑信息过期不全不实不准误导»] }] (sources := [40895])

-- 损失 · 平台认为可能致自身关联方或其他用户财产损失或法律责任时，用户对应的效果为视为会员违约
def paragraph_41948 : Clause :=
  clause 41948 "6.3.d)" "db71ba84fce22dcb" [
    express .user .effect .provider [.«视为会员违约»]
      { required := [.«平台认为可能致自身关联方或其他用户财产损失或法律责任»] }] (sources := [40895])

-- 调查 · 疑似民刑事不当时，平台可配合公权私人调查员及受害方调查
def paragraph_42095 : Clause :=
  clause 42095 "6.4" "f81a67b6116082be" [
    express .provider .permission .user [.«配合公权私人调查员及受害方调查»] { required := [.«疑似民刑事不当»] },
    express .provider .permission .user [.«披露身份联系账户交易活动»]
      { required := [.«法律政策允许»],
        alternatives := [.«政府监管执法或受害方要求», .«传票或其他法律行动»] },
    express .provider .disclaimer .user [.«披露结果与损失»] { required := [.«依本款披露»] },
    express .user .ban .provider [.«就披露起诉索赔»] { required := [.«依本款披露»] }]

-- 关联 · 收到关联协议违约通知，涉及不诚实欺诈或合理怀疑涉及不诚实欺诈时，平台有权合理裁量无责限制暂停或终止网站服务
def paragraph_42905 : Clause :=
  clause 42905 "6.5" "5150deb17426bc31" [
    express .provider .power .user [.«合理裁量无责限制暂停或终止网站服务»]
      { required := [.«收到关联协议违约通知»],
        alternatives := [.«涉及不诚实欺诈», .«合理怀疑涉及不诚实欺诈»] },
    express .provider .permission .user [.«调查或要求会员确认»] { required := [.«收到关联协议违约通知»] },
    express .provider .noDuty .user [.«调查或要求会员确认»] { required := [.«收到关联协议违约通知»] }]

-- 赔偿 · 注册会员，提交展示发布内容引致损失或访问使用引致损失或违反条款或附加协议引致损失时，用户应赔偿并使平台关联方人员免损含全额法律费用
def paragraph_43512 : Clause :=
  clause 43512 "6.6" "b14f4c99869e10df" [
    express .user .duty .provider [.«赔偿并使平台关联方人员免损含全额法律费用»]
      { required := [.«注册会员»],
        alternatives := [.«提交展示发布内容引致损失», .«访问使用引致损失», .«违反条款或附加协议引致损失»] }]

-- 内容 · 平台声明免于承担传输用户内容等材料
def paragraph_43954 : Clause :=
  clause 43954 "6.7" "6bf90c95d60c0619" [
    express .provider .disclaimer .user [.«传输用户内容等材料»],
    express .user .liability .provider [.«全部材料损害风险»] { required := [.«注册会员»] },
    express .provider .power .user [.«自费接管独占抗辩»] { required := [.«会员应赔事项»] },
    express .user .duty .provider [.«配合主张可用抗辩»] { required := [.«平台接管抗辩»] }]

-- 交易 · 平台对应的效果为提供供销双方批发信息及起订量阶梯价定制报价等非零售平台、提供订单平台且不代表具体交易方、不控制标的及履约能力
def paragraph_44652 : Clause :=
  clause 44652 "7.1" "709d4d06d03a480c" [
    express .provider .effect .user [.«提供供销双方批发信息及起订量阶梯价定制报价等非零售平台», .«提供订单平台且不代表具体交易方», .«不控制标的及履约能力»],
    express .provider .disclaimer .user [.«标的质量安全合法可用及履约能力»],
    express .parties .effect .provider [.«会员线上交易受交易服务协议约束»]] (needs := ["交易服务协议"])

-- 核实 · 平台对应的效果为部分核实付费注册信息但不确认每人身份
def paragraph_45800 : Clause :=
  clause 45800 "7.2" "951663c153b5dfbd" [
    express .provider .effect .user [.«部分核实付费注册信息但不确认每人身份»],
    express .user .advice .provider [.«多方评估交易相对人»]]

-- 风险 · 买方或卖方时，用户承担的责任为交易及标的后续活动全部风险
def paragraph_46372 : Clause :=
  clause 46372 "7.3" "d259230894aef517" [
    express .user .liability .provider [.«交易及标的后续活动全部风险»] { alternatives := [.«买方», .«卖方»] }]

-- 示例 · 双方对应的效果为交易风险含欺诈质量履约费用运输侵权抗辩及索赔
def paragraph_46839 : Clause :=
  clause 46839 "7.3@46839" "96f800ac2bbe20ac" [
    express .parties .effect .provider [.«交易风险含欺诈质量履约费用运输侵权抗辩及索赔»]] (sources := [46372])

-- 损害 · 双方对应的效果为交易风险含消费者最终用户等使用受损索赔
def paragraph_47766 : Clause :=
  clause 47766 "7.3@47766" "596bfa660e93e6fc" [
    express .parties .effect .provider [.«交易风险含消费者最终用户等使用受损索赔»]] (sources := [46372])

-- 定义 · 前述各项合称交易风险
def paragraph_48012 : Clause :=
  clause 48012 "7.3@48012" "a8337a5d32ad706e" [] (sources := [46372, 46839, 47766]) (reason := "前述各项合称交易风险")

-- 免责 · 平台声明免于承担交易风险相关损失费用及经营中断
def paragraph_48079 : Clause :=
  clause 48079 "7.3@48079" "f637531c761096bf" [
    express .provider .disclaimer .user [.«交易风险相关损失费用及经营中断»]] (sources := [48012])

-- 再售 · 双方对应的效果为终端消费者提法指会员下游客户
def paragraph_48308 : Clause :=
  clause 48308 "7.3@48308" "4b4b0e33d8a167ca" [
    express .parties .effect .provider [.«终端消费者提法指会员下游客户»],
    express .user .liability .provider [.«再售全部风险含产品安全市场监管»] { required := [.«注册会员»] }]

-- 条件 · 买方或卖方时，用户应自定履行付款退货担保运输保险税费权属许可仓储等并受交易协议附加义务约束
def paragraph_48777 : Clause :=
  clause 48777 "7.4" "3f22a353732806f1" [
    express .user .duty .otherUser [.«自定履行付款退货担保运输保险税费权属许可仓储等并受交易协议附加义务约束»]
      { alternatives := [.«买方», .«卖方»] }]
    (needs := ["交易服务协议3.2"])

-- 资料 · 用户应按合理要求提供交易资料
def paragraph_49287 : Clause :=
  clause 49287 "7.5" "8b55a0fa399c6ba6" [
    express .user .duty .provider [.«按合理要求提供交易资料»],
    express .provider .power .user [.«无责暂停或终止账户»] { required := [.«未提供所需交易资料»] }]

-- 免赔 · 与交易方争议时，用户应免除并赔偿平台及相关人员交易争议相关请求诉讼费用损失
def paragraph_49746 : Clause :=
  clause 49746 "7.6" "779e2413b19bf63a" [
    express .user .duty .provider [.«免除并赔偿平台及相关人员交易争议相关请求诉讼费用损失»] { required := [.«与交易方争议»] }]

-- 沟通 · 卖方时，用户应声明所供内容含商业通信
def paragraph_50176 : Clause :=
  clause 50176 "7.7" "cfce66eed44ec752" [
    express .user .duty .provider [.«声明所供内容含商业通信»] { required := [.«卖方»] },
    express .user .effect .provider [.«知悉卖家内容含商业通信»] { required := [.«买方»] }]

-- 现状 · 平台对应的效果为按现状可用含瑕疵提供
def paragraph_50333 : Clause :=
  clause 50333 "8.1" "756701c1477ac3a2" [
    express .provider .effect .user [.«按现状可用含瑕疵提供»],
    express .provider .disclaimer .user [.«明示默示品质性能适用性等担保»] { required := [.«法律允许»] }]

-- 信息 · 法律允许时，平台声明免于承担信息效力准确当前性及标的无侵权等担保
def paragraph_50842 : Clause :=
  clause 50842 "8.2" "181981177cdee82d" [
    express .provider .disclaimer .user [.«信息效力准确当前性及标的无侵权等担保»] { required := [.«法律允许»] }]

-- 下载 · 下载或获取材料时，用户承担的责任为自担获取资料风险及双方系统和数据损失
def paragraph_51470 : Clause :=
  clause 51470 "8.3" "31928d8dca391c46" [
    express .user .liability .provider [.«自担获取资料风险及双方系统和数据损失»] { required := [.«下载或获取材料»] },
    express .parties .effect .provider [.«口头书面建议不增加未明示担保»]]

-- 外部 · 平台可能提供第三方产品服务
def paragraph_51948 : Clause :=
  clause 51948 "8.4" "9f8a7917088bc41c" [
    express .provider .possibility .user [.«提供第三方产品服务»],
    express .provider .disclaimer .user [.«第三方产品服务责任与担保»],
    express .group .disclaimer .user [.«第三方产品服务责任»]]

-- 赔偿 · 访问使用及推广引致损失请求或违反包括第五条在内保证陈述或条款时，用户应赔偿并使平台关联方人员免损含全额法律费用
def paragraph_52227 : Clause :=
  clause 52227 "8.5" "3132d33fe207fd19" [
    express .user .duty .provider [.«赔偿并使平台关联方人员免损含全额法律费用»]
      { alternatives := [.«访问使用及推广引致损失请求», .«违反包括第五条在内保证陈述或条款»] }]

-- 第三人 · 第三方就内容信息产品主张时，用户应赔偿使平台关联方人员免损含全部法律费用
def paragraph_53226 : Clause :=
  clause 53226 "8.6" "0f1c07eb330e3a2d" [
    express .user .duty .provider [.«赔偿使平台关联方人员免损含全部法律费用»] { required := [.«第三方就内容信息产品主张»] },
    express .provider .disclaimer .user [.«他人发布材料»],
    express .user .liability .provider [.«他人材料全部损害风险»],
    express .provider .power .user [.«自费接管独占抗辩»] { required := [.«用户应赔事项»] },
    express .user .duty .provider [.«配合主张可用抗辩»] { required := [.«平台接管抗辩»] }]

-- 免责 · 以下损害含直接、间接、惩罚性、利润、营业及信息损失等
def paragraph_54199 : Clause :=
  clause 54199 "8.7" "92b23748644f5b50" [] (reason := "以下损害含直接、间接、惩罚性、利润、营业及信息损失等")

-- 使用 · 使用服务网站或无法使用服务网站时，平台声明免于承担所列各类损害
def paragraph_54574 : Clause :=
  clause 54574 "8.7.a)" "90c7f6de85cb693d" [
    express .provider .disclaimer .user [.«所列各类损害»]
      { alternatives := [.«使用服务网站», .«无法使用服务网站»] }] (sources := [54199])

-- 瑕疵 · 用户或第三方提供商品样本数据服务缺陷时，平台声明免于承担所列各类损害
def paragraph_54632 : Clause :=
  clause 54632 "8.7.b)" "0cbc8c9e5d61ea45" [
    express .provider .disclaimer .user [.«所列各类损害»]
      { required := [.«用户或第三方提供商品样本数据服务缺陷»] }] (sources := [54199])

-- 权利 · 侵犯第三方权利或相关权利主张或抗辩赔偿请求时，平台声明免于承担所列各类损害
def paragraph_54785 : Clause :=
  clause 54785 "8.7.c)" "693ca86aec9422a9" [
    express .provider .disclaimer .user [.«所列各类损害»]
      { alternatives := [.«侵犯第三方权利», .«相关权利主张或抗辩赔偿请求»] }] (sources := [54199])

-- 数据 · 第三方擅访数据隐私时，平台声明免于承担所列各类损害
def paragraph_55256 : Clause :=
  clause 55256 "8.7.d)" "69a5ff15792a264f" [
    express .provider .disclaimer .user [.«所列各类损害»]
      { required := [.«第三方擅访数据隐私»] }] (sources := [54199])

-- 言行 · 用户言行时，平台声明免于承担所列各类损害
def paragraph_55340 : Clause :=
  clause 55340 "8.7.e)" "32fc03aef45c5756" [
    express .provider .disclaimer .user [.«所列各类损害»] { required := [.«用户言行»] }] (sources := [54199])

-- 其他 · 其他网站服务相关事含过失时，平台声明免于承担所列各类损害
def paragraph_55407 : Clause :=
  clause 55407 "8.7.f)" "abc63ebe9cbe45b4" [
    express .provider .disclaimer .user [.«所列各类损害»]
      { required := [.«其他网站服务相关事含过失»] }] (sources := [54199])

-- 上限 · 访问使用索赔时，平台对应的效果为以本自然年所付访问使用费与适用法最高允许额较高者限制每用户年度总责
def paragraph_55496 : Clause :=
  clause 55496 "8.8" "4c011002222deb3e" [
    express .provider .effect .user [.«以本自然年所付访问使用费与适用法最高允许额较高者限制每用户年度总责»]
      { required := [.«访问使用索赔»] },
    express .parties .priority .provider [.«尽管前述仍适用年度上限»]
      { required := [.«访问使用索赔»] }
      (takesPriority := ["使用条款8.8"])]
    (needs := ["使用条款8.8"])

-- 费用 · 双方对应的效果为第一比较项为本自然年实付访问使用费
def paragraph_55831 : Clause :=
  clause 55831 "8.8.(a)" "c7e5e396581993e4" [
    express .parties .effect .provider [.«第一比较项为本自然年实付访问使用费»]] (sources := [55496])

-- 期限 · 双方对应的效果为第二比较项为适用法最高允许额
def paragraph_55977 : Clause :=
  clause 55977 "8.8.(b)" "7512d0da01eeca12" [
    express .parties .effect .provider [.«第二比较项为适用法最高允许额»],
    express .user .duty .provider [.«证明实际损害», .«诉因起一年内或适用法较长期限内提出»]
      { required := [.«使用索赔»] }] (sources := [55496])

-- 法限 · 平台对应的效果为限免责限法律最大许可无论已知应知损失风险
def paragraph_56344 : Clause :=
  clause 56344 "8.9" "26c28927daa23676" [
    express .provider .effect .user [.«限免责限法律最大许可无论已知应知损失风险»]]

-- 停运 · 下列原因导致服务系统不可用不便或故障时免赔
def paragraph_56619 : Clause :=
  clause 56619 "9.1" "753c6c9c1a15c896" [] (reason := "下列原因导致服务系统不可用不便或故障时免赔")

-- 维护 · 维护停机致障时，平台声明免于承担服务系统不可用等损失
def paragraph_56845 : Clause :=
  clause 56845 "9.1.(i)" "f8f7fd8b32aec7a5" [
    express .provider .disclaimer .user [.«服务系统不可用等损失»]
      { required := [.«维护停机致障»] }] (sources := [56619])

-- 通讯 · 通信终端设备故障致无法传输时，平台声明免于承担服务系统不可用等损失
def paragraph_56883 : Clause :=
  clause 56883 "9.1.(ii)" "85beac7dc4ada585" [
    express .provider .disclaimer .user [.«服务系统不可用等损失»]
      { required := [.«通信终端设备故障致无法传输»] }] (sources := [56619])

-- 不可抗 · 天灾战乱罢工政府司法行动第三人不履行等不可抗力致系统失效时，平台声明免于承担服务系统不可用等损失
def paragraph_56992 : Clause :=
  clause 56992 "9.1.(iii)" "07007095eb9df9c1" [
    express .provider .disclaimer .user [.«服务系统不可用等损失»]
      { required := [.«天灾战乱罢工政府司法行动第三人不履行等不可抗力致系统失效»] }] (sources := [56619])

-- 控制 · 超合理控制攻击电信升级第三方疫情等致暂停迟延或故障时，平台声明免于承担服务系统不可用等损失
def paragraph_57447 : Clause :=
  clause 57447 "9.1.(iv)" "5c4f0880e0f0b4a9" [
    express .provider .disclaimer .user [.«服务系统不可用等损失»]
      { required := [.«超合理控制攻击电信升级第三方疫情等致暂停迟延或故障»] }] (sources := [56619])

-- 归属 · 平台对应的效果为网站内容由平台所有或合法许可、平台关联方或许可人保留所有权知识产权商业秘密与剩余权利
def paragraph_58006 : Clause :=
  clause 58006 "10.1" "096b3faf0d9552a3" [
    express .provider .effect .user [.«网站内容由平台所有或合法许可», .«平台关联方或许可人保留所有权知识产权商业秘密与剩余权利»]]

-- 标识 · 双方对应的效果为阿里及国际站标识归集团金牌供应商诚信通归阿里巴巴有限公司及关联方
def paragraph_58518 : Clause :=
  clause 58518 "10.2" "c0fdf1dc8e896397" [
    express .parties .effect .provider [.«阿里及国际站标识归集团金牌供应商诚信通归阿里巴巴有限公司及关联方»],
    express .user .ban .provider [.«复制修改使用发布所列标识»] { excluded := [.«获得授权»] }]

-- 第三方 · 平台可能引入第三方核验等服务
def paragraph_59040 : Clause :=
  clause 59040 "10.3" "f0e247df45dc132b" [
    express .provider .possibility .user [.«引入第三方核验等服务»],
    express .user .ban .provider [.«使用其商标服务标志标识»] { excluded := [.«第三方事前书面批准»] }]

-- 衍生 · 法律允许且平台或关联方依约用用户内容创作衍生时，平台对应的效果为享有衍生作品全部权益
def paragraph_59354 : Clause :=
  clause 59354 "10.4" "7cc4f6f329b78722" [
    express .provider .effect .user [.«享有衍生作品全部权益»] { required := [.«法律允许», .«平台或关联方依约用用户内容创作衍生»] },
    express .provider .permission .user [.«自由转让许可授予第三方或关联方»]
      { required := [.«法律允许», .«平台或关联方依约用用户内容创作衍生»] }]

-- 发送 · 向平台法律通知，杭州阿里巴巴广告签约或阿里新加坡电商签约时，用户应书面面交快递或挂号信寄新加坡指定地址
def paragraph_59724 : Clause :=
  clause 59724 "11.1.1" "92b18651576bce6e" [
    express .user .duty .provider [.«书面面交快递或挂号信寄新加坡指定地址»]
      { required := [.«向平台法律通知»],
        alternatives := [.«杭州阿里巴巴广告签约», .«阿里新加坡电商签约»] },
    express .parties .effect .provider [.«对平台通知生效»]
      { required := [.«依指定方式平台收到»],
        alternatives := [.«杭州阿里巴巴广告签约», .«阿里新加坡电商签约»] }]

-- 通知 · 面交或按最后地址快递挂号传真电邮或免费公开区域公告时，双方对应的效果为对用户通知生效
def paragraph_60171 : Clause :=
  clause 60171 "11.1.2" "69dc21bf3bf6c4cf" [
    express .parties .effect .provider [.«对用户通知生效»]
      { alternatives := [.«面交或按最后地址快递挂号传真电邮», .«免费公开区域公告»] }]

-- 发出 · 平台能证明向该用户发出实体或电子沟通时，用户对应的效果为视为收到通知
def paragraph_60603 : Clause :=
  clause 60603 "11.1.2.a)" "f12a9500f29d745b" [
    express .user .effect .provider [.«视为收到通知»]
      { required := [.«平台能证明向该用户发出实体或电子沟通»] }] (sources := [60171])

-- 公告 · 免费公开区域公告时，用户对应的效果为视为收到通知
def paragraph_60732 : Clause :=
  clause 60732 "11.1.2.b)" "b30fcbb2554090fe" [
    express .user .effect .provider [.«视为收到通知»] { required := [.«免费公开区域公告»] }] (sources := [60171])

-- 书面 · 用户对应的效果为同意电子协议通知要求披露等满足书面要求
def paragraph_60852 : Clause :=
  clause 60852 "11.1.3" "4607fe180d6819c1" [
    express .user .effect .provider [.«同意电子协议通知要求披露等满足书面要求»]]

-- 监测 · 平台对应的效果为自动结合人工监测用户发布
def paragraph_61071 : Clause :=
  clause 61071 "11.1.4" "a5be1447985e3f06" [
    express .provider .effect .user [.«自动结合人工监测用户发布»],
    express .provider .duty .user [.«移除网站内容»] { required := [.«非法内容»] }]

-- 暂停 · 违反规则中心规则时，平台有权暂停服务
def paragraph_61232 : Clause :=
  clause 61232 "11.1.5" "760b26f72f2bbdea" [
    express .provider .power .user [.«暂停服务»] { required := [.«违反规则中心规则»] }] (needs := ["规则中心"])

-- 量 · 决定是否依11条暂停服务时，平台应考虑特定时期明显违法内容或通知无据投诉量
def paragraph_61457 : Clause :=
  clause 61457 "11.1.5.(i)" "b53a6d70dec35cd9" [
    express .provider .duty .user [.«考虑特定时期明显违法内容或通知无据投诉量»]
      { required := [.«决定是否依11条暂停服务»] }] (sources := [61232])

-- 比 · 决定是否依11条暂停服务时，平台应考虑同期该项相对总量比例
def paragraph_61606 : Clause :=
  clause 61606 "11.1.5.(ii)" "b082f565a9a633a7" [
    express .provider .duty .user [.«考虑同期该项相对总量比例»]
      { required := [.«决定是否依11条暂停服务»] }] (sources := [61232])

-- 程度 · 决定是否依11条暂停服务时，平台应考虑内容性质后果等滥用严重度
def paragraph_61786 : Clause :=
  clause 61786 "11.1.5.(iii)" "629c6d98fad1c0a6" [
    express .provider .duty .user [.«考虑内容性质后果等滥用严重度»]
      { required := [.«决定是否依11条暂停服务»] }] (sources := [61232])

-- 意图 · 决定是否依11条暂停服务且意图足够明显时，平台应考虑用户明显意图
def paragraph_61910 : Clause :=
  clause 61910 "11.1.5.(iv)" "7e943aa41a57723f" [
    express .provider .duty .user [.«考虑用户明显意图»]
      { required := [.«决定是否依11条暂停服务», .«意图足够明显»] }] (sources := [61232])

-- 举报 · 涉欧盟或欧洲经济区用户本节且认为特定信息违法时，用户可在商品页举报或经帮助中心通知
def paragraph_62028 : Clause :=
  clause 62028 "11.2.1" "bb9c7ed30bde4b2b" [
    express .user .permission .provider [.«在商品页举报或经帮助中心通知»]
      { required := [.«涉欧盟或欧洲经济区用户本节», .«认为特定信息违法»] }]

-- 理由 · 涉欧盟或欧洲经济区用户本节且提交违法内容通知时，用户应充分说明违法理由
def paragraph_62293 : Clause :=
  clause 62293 "11.2.1.(a)" "f148e57350a37a27" [
    express .user .duty .provider [.«充分说明违法理由»]
      { required := [.«涉欧盟或欧洲经济区用户本节», .«提交违法内容通知»] }] (sources := [62028])

-- 定位 · 涉欧盟或欧洲经济区用户本节且提交违法内容通知时，用户应给出精确电子位置及必要辅助标识
def paragraph_62419 : Clause :=
  clause 62419 "11.2.1.(b)" "f67e2489ad6eb505" [
    express .user .duty .provider [.«给出精确电子位置及必要辅助标识»]
      { required := [.«涉欧盟或欧洲经济区用户本节», .«提交违法内容通知»] }] (sources := [62028])

-- 身份 · 涉欧盟或欧洲经济区用户本节且提交违法内容通知，排除涉及所列欧盟指令第三至七条罪行时，用户应给出姓名和邮箱
def paragraph_62625 : Clause :=
  clause 62625 "11.2.1.(c)" "ba4b92f1bdc68086" [
    express .user .duty .provider [.«给出姓名和邮箱»]
      { required := [.«涉欧盟或欧洲经济区用户本节», .«提交违法内容通知»],
        excluded := [.«涉及所列欧盟指令第三至七条罪行»] }] (sources := [62028])
    (needs := ["指令2011年93号"])

-- 声明 · 涉欧盟或欧洲经济区用户本节且提交违法内容通知时，用户应确认善意相信指称信息准确完整
def paragraph_62863 : Clause :=
  clause 62863 "11.2.1.(d)" "b46d17efe0a25208" [
    express .user .duty .provider [.«确认善意相信指称信息准确完整»]
      { required := [.«涉欧盟或欧洲经济区用户本节», .«提交违法内容通知»] }] (sources := [62028])

-- 回应 · 涉欧盟或欧洲经济区用户本节且通知含电子联系方式时，平台应确认收件
def paragraph_62994 : Clause :=
  clause 62994 "11.2.2" "63405e442d8e649b" [
    express .provider .duty .user [.«确认收件»] { required := [.«涉欧盟或欧洲经济区用户本节», .«通知含电子联系方式»] },
    express .provider .duty .user [.«告知决定和可能救济»] { required := [.«涉欧盟或欧洲经济区用户本节», .«已审通知»] }]

-- 投诉 · 涉欧盟或欧洲经济区用户本节且已提通知且获告决定后六个月内时，用户可经帮助中心表格投诉
def paragraph_63348 : Clause :=
  clause 63348 "11.2.3" "8196c0d23d2155e9" [
    express .user .permission .provider [.«经帮助中心表格投诉»]
      { required := [.«涉欧盟或欧洲经济区用户本节», .«已提通知», .«获告决定后六个月内»] },
    express .provider .duty .user [.«告知投诉决定和庭外等救济»] { required := [.«涉欧盟或欧洲经济区用户本节», .«已投诉»] },
    express .provider .power .user [.«暂停受理通知投诉»]
      { required := [.«涉欧盟或欧洲经济区用户本节», .«频繁明显无据投诉或通知», .«事先警告»] }]

-- 庭外 · 涉欧盟或欧洲经济区用户本节，已提通知或已投诉时，用户可选择认证庭外机构解决有关决定争议
def paragraph_64279 : Clause :=
  clause 64279 "11.2.4" "e725e2ebd20476ab" [
    express .user .permission .provider [.«选择认证庭外机构解决有关决定争议»]
      { required := [.«涉欧盟或欧洲经济区用户本节»],
        alternatives := [.«已提通知», .«已投诉»] },
    express .parties .duty .provider [.«善意参与解决»] { required := [.«涉欧盟或欧洲经济区用户本节», .«已选认证庭外机构»] }]

-- 滥用 · 涉欧盟或欧洲经济区用户本节时，平台对应的效果为维持防处滥用程序
def paragraph_64715 : Clause :=
  clause 64715 "11.2.5" "095bee66590a4ec1" [
    express .provider .effect .user [.«维持防处滥用程序»] { required := [.«涉欧盟或欧洲经济区用户本节»] }]

-- 内容 · 涉欧盟或欧洲经济区用户本节且反复发布上传分享适用法定义违法内容时，双方对应的效果为属于滥用
def paragraph_64918 : Clause :=
  clause 64918 "11.2.5.(a)" "6f0c7cd0b7023b42" [
    express .parties .effect .provider [.«属于滥用»]
      { required := [.«涉欧盟或欧洲经济区用户本节», .«反复发布上传分享适用法定义违法内容»] }] (sources := [64715])

-- 通知 · 涉欧盟或欧洲经济区用户本节且反复明显无据DSA第16条通知时，双方对应的效果为属于滥用
def paragraph_65034 : Clause :=
  clause 65034 "11.2.5.(b)" "7f81647b19543d66" [
    express .parties .effect .provider [.«属于滥用»]
      { required := [.«涉欧盟或欧洲经济区用户本节», .«反复明显无据DSA第16条通知»] }] (sources := [64715])
    (needs := ["数字服务法第16条"])

-- 投诉 · 涉欧盟或欧洲经济区用户本节且反复明显无据DSA第20条投诉时，双方对应的效果为属于滥用
def paragraph_65193 : Clause :=
  clause 65193 "11.2.5.(c)" "6ca704a0845f8768" [
    express .parties .effect .provider [.«属于滥用»]
      { required := [.«涉欧盟或欧洲经济区用户本节», .«反复明显无据DSA第20条投诉»] }] (sources := [64715])
    (needs := ["数字服务法第20条"])

-- 其他 · 涉欧盟或欧洲经济区用户本节且反复显著破坏完整安全或信任时，双方对应的效果为属于滥用
def paragraph_65281 : Clause :=
  clause 65281 "11.2.5.(d)" "339840e5e0eb5690" [
    express .parties .effect .provider [.«属于滥用»]
      { required := [.«涉欧盟或欧洲经济区用户本节», .«反复显著破坏完整安全或信任»] }] (sources := [64715])

-- 措施 · 涉欧盟或欧洲经济区用户本节且发现反复滥用时，平台有权采取合比例且有效措施
def paragraph_65418 : Clause :=
  clause 65418 "11.2.5@65418" "0c29f590f463f326" [
    express .provider .power .user [.«采取合比例且有效措施»] { required := [.«涉欧盟或欧洲经济区用户本节», .«发现反复滥用»] }]

-- 警告 · 涉欧盟或欧洲经济区用户本节且发现反复滥用时，平台有权正式警告解释性质及适用规定
def paragraph_65571 : Clause :=
  clause 65571 "11.2.5.(a)@65571" "69c8a778d54f85fb" [
    express .provider .power .user [.«正式警告解释性质及适用规定»]
      { required := [.«涉欧盟或欧洲经济区用户本节», .«发现反复滥用»] }] (sources := [65418])

-- 发布 · 涉欧盟或欧洲经济区用户本节且发现反复滥用时，平台有权暂停发布上架等展示能力
def paragraph_65697 : Clause :=
  clause 65697 "11.2.5.(b)@65697" "f10962b4ccfee08e" [
    express .provider .power .user [.«暂停发布上架等展示能力»]
      { required := [.«涉欧盟或欧洲经济区用户本节», .«发现反复滥用»] }] (sources := [65418])

-- 暂停 · 涉欧盟或欧洲经济区用户本节且发现反复滥用时，平台有权暂停受理通知投诉
def paragraph_65810 : Clause :=
  clause 65810 "11.2.5.(c)@65810" "55799efb5b0f2d4f" [
    express .provider .power .user [.«暂停受理通知投诉»]
      { required := [.«涉欧盟或欧洲经济区用户本节», .«发现反复滥用»] }] (sources := [65418])

-- 终止 · 涉欧盟或欧洲经济区用户本节且发现反复滥用，严重情形或重复情形时，平台有权永久终止账户或访问
def paragraph_65904 : Clause :=
  clause 65904 "11.2.5.(d)@65904" "dc518a07b1c78126" [
    express .provider .power .user [.«永久终止账户或访问»]
      { required := [.«涉欧盟或欧洲经济区用户本节», .«发现反复滥用»],
        alternatives := [.«严重情形», .«重复情形»] }] (sources := [65418])

-- 先行 · 涉欧盟或欧洲经济区用户本节且拟依滥用款暂停或终止时，平台应先行警告给合理停止机会、客观合比例且警告后合理期内决定
def paragraph_66019 : Clause :=
  clause 66019 "11.2.5@66019" "bb2dabec275b68ad" [
    express .provider .duty .user [.«先行警告给合理停止机会», .«客观合比例且警告后合理期内决定»]
      { required := [.«涉欧盟或欧洲经济区用户本节», .«拟依滥用款暂停或终止»] }] (sources := [65418])

-- 记录 · 涉欧盟或欧洲经济区用户本节且依本款行动时，平台应内部记录且透明度报告汇总
def paragraph_66322 : Clause :=
  clause 66322 "11.2.5@66322" "a58ceb9a39147d3a" [
    express .provider .duty .user [.«内部记录且透明度报告汇总»]
      { required := [.«涉欧盟或欧洲经济区用户本节», .«依本款行动»] }] (sources := [65418])
    (needs := ["数字服务法第15条"])

-- 争议 · 涉欧盟或欧洲经济区用户本节且依本款受限时，用户可依内部投诉机制异议
def paragraph_66493 : Clause :=
  clause 66493 "11.2.5@66493" "5955de9910b88894" [
    express .user .permission .provider [.«依内部投诉机制异议»]
      { required := [.«涉欧盟或欧洲经济区用户本节», .«依本款受限»] }] (sources := [63348, 65418])

-- 仲裁 · 阿里新加坡电商签约且第十二条定义争议时，双方应仲裁解决争议
def paragraph_66817 : Clause :=
  clause 66817 "12.1" "28db303341c1af23" [
    express .parties .duty .provider [.«仲裁解决争议»] { required := [.«阿里新加坡电商签约», .«第十二条定义争议»] }]

-- 合同 · 条款或附加协议相关含成立解释效力履行违约终止时，双方对应的效果为属第十二条争议
def paragraph_67015 : Clause :=
  clause 67015 "12.1.(i)" "0a2c7715a952ed6b" [
    express .parties .effect .provider [.«属第十二条争议»]
      { required := [.«条款或附加协议相关含成立解释效力履行违约终止»] }] (sources := [66817])

-- 使用 · 使用网站服务争议时，双方对应的效果为属第十二条争议
def paragraph_67187 : Clause :=
  clause 67187 "12.1.(ii)" "cf84036d3a572cfb" [
    express .parties .effect .provider [.«属第十二条争议»]
      { required := [.«使用网站服务争议»] }] (sources := [66817])

-- 法定 · 条款附加协议使用沟通或法律相关非合同义务争议时，双方对应的效果为属第十二条争议
def paragraph_67248 : Clause :=
  clause 67248 "12.1.(iii)" "5cf51600d7f7cfd9" [
    express .parties .effect .provider [.«属第十二条争议»]
      { required := [.«条款附加协议使用沟通或法律相关非合同义务争议»] }] (sources := [66817])

-- 管辖 · 仲裁约定存在效力范围适用或管辖可受理性争议时，双方对应的效果为属第十二条争议
def paragraph_67519 : Clause :=
  clause 67519 "12.1.(iv)" "925d504f9ed6a89f" [
    express .parties .effect .provider [.«属第十二条争议»] { required := [.«仲裁约定存在效力范围适用或管辖可受理性争议»] },
    express .parties .effect .provider [.«仲裁为唯一救济»]
      { required := [.«阿里新加坡电商签约», .«第十二条定义争议»] }] (sources := [66817])

-- 前置 · 阿里新加坡电商签约且第十二条定义争议时，双方应先尝试协商
def paragraph_67879 : Clause :=
  clause 67879 "12.2" "a64e4e1e0e6bcf15" [
    express .parties .duty .provider [.«先尝试协商»] { required := [.«阿里新加坡电商签约», .«第十二条定义争议»] },
    express .parties .duty .provider [.«提交HKIAC依提交时规则香港为仲裁地英语终局仲裁»]
      { required := [.«阿里新加坡电商签约», .«第十二条定义争议», .«依十一条一款送达书面争议通知后三十天未解»] }] (sources := [66817])
    (needs := ["HKIAC机构仲裁规则"])

-- 保密 · 依本条仲裁，排除法律要求或各方事先书面同意时，双方不得披露仲裁存在内容结果
def paragraph_68537 : Clause :=
  clause 68537 "12.3" "7651b6ae6b8a7e8e" [
    express .parties .ban .provider [.«披露仲裁存在内容结果»]
      { required := [.«依本条仲裁»],
        excluded := [.«法律要求», .«各方事先书面同意»] },
    express .external .ban .provider [.«披露仲裁存在内容结果»]
      { required := [.«依本条仲裁», .«仲裁员»],
        excluded := [.«法律要求», .«各方事先书面同意»] },
    express .parties .permission .provider [.«向有管辖权法院申请执行»] { required := [.«本条仲裁裁决»] },
    express .parties .effect .provider [.«本条仲裁协议适用香港法不影响实体准据法»]
      { required := [.«阿里新加坡电商签约»] }] (sources := [66817])

-- 个别 · 阿里新加坡电商签约且第十二条定义争议时，双方应仅以个人身份提交
def paragraph_69132 : Clause :=
  clause 69132 "12.4" "f3308e026988264e" [
    express .parties .duty .provider [.«仅以个人身份提交»] { required := [.«阿里新加坡电商签约», .«第十二条定义争议»] },
    express .parties .ban .provider [.«集体代表合并大规模方式仲裁或解决»]
      { required := [.«阿里新加坡电商签约», .«第十二条定义争议»] }] (sources := [66817])

-- 分割 · 以下仲裁约定部分无效后果受适用法最大允许范围限制
def paragraph_69496 : Clause :=
  clause 69496 "12.5" "441f2550b5e0ff37" [] (sources := [66817]) (reason := "以下仲裁约定部分无效后果受适用法最大允许范围限制")

-- 去除 · 法律允许且仲裁条款部分违法或不可执行时，双方对应的效果为分割违法或不可执行部分
def paragraph_69668 : Clause :=
  clause 69668 "12.5.(a)" "a244e74dcb7d88bc" [
    express .parties .effect .provider [.«分割违法或不可执行部分»]
      { required := [.«法律允许», .«仲裁条款部分违法或不可执行»] }] (sources := [69496])

-- 剩余 · 法律允许且仲裁条款部分违法或不可执行时，双方对应的效果为其余仲裁约定充分生效
def paragraph_69762 : Clause :=
  clause 69762 "12.5.(b)" "9348ccdb52c13d97" [
    express .parties .effect .provider [.«其余仲裁约定充分生效»]
      { required := [.«法律允许», .«仲裁条款部分违法或不可执行»] }] (sources := [69496])

-- 请求 · 法律允许且仲裁条款部分违法或不可执行时，双方对应的效果为分割不影响就其余个别请求强制仲裁
def paragraph_69851 : Clause :=
  clause 69851 "12.5.(c)" "bb39fb82f3c6cc16" [
    express .parties .effect .provider [.«分割不影响就其余个别请求强制仲裁»]
      { required := [.«法律允许», .«仲裁条款部分违法或不可执行»] }] (sources := [69496])

-- 禁限 · 法律允许且分割或改写仲裁协议时，双方不得以容许或要求集体代表私人检察协调合并等程序方式分割改写
def paragraph_70098 : Clause :=
  clause 70098 "12.5.(i)" "6046fd79f5488038" [
    express .parties .ban .provider [.«以容许或要求集体代表私人检察协调合并等程序方式分割改写»]
      { required := [.«法律允许», .«分割或改写仲裁协议»] }] (sources := [69851])

-- 意思 · 阿里新加坡电商签约时，双方对应的效果为明确不同意上述程序
def paragraph_70369 : Clause :=
  clause 70369 "12.5.(ii)" "437d1eef8053a03f" [
    express .parties .effect .provider [.«明确不同意上述程序»]
      { required := [.«阿里新加坡电商签约»] }] (sources := [69851])

-- 存续 · 法律允许，仲裁条款分割或仲裁条款改写或仲裁条款不可执行时，双方对应的效果为十二条四和十三条八仍完全有效
def paragraph_70440 : Clause :=
  clause 70440 "12.5.(iii)" "407b899575677735" [
    express .parties .effect .provider [.«十二条四和十三条八仍完全有效»]
      { required := [.«法律允许»],
        alternatives := [.«仲裁条款分割», .«仲裁条款改写», .«仲裁条款不可执行»] }] (sources := [69851])

-- 完整 · 双方对应的效果为构成完整约定替代同事项先前口头书面约定并受附加协议制约
def paragraph_70764 : Clause :=
  clause 70764 "13.1" "9cc27f418c3c7215" [
    express .parties .effect .provider [.«构成完整约定替代同事项先前口头书面约定并受附加协议制约»]] (needs := ["附加协议"])

-- 关系 · 双方对应的效果为独立缔约不成立代理合伙合资雇佣特许
def paragraph_71036 : Clause :=
  clause 71036 "13.2" "c069aa8edcf4d76e" [
    express .parties .effect .provider [.«独立缔约不成立代理合伙合资雇佣特许»]]

-- 分割 · 条款被认定无效或不可执行时，双方对应的效果为删除该项其余继续有效执行
def paragraph_71226 : Clause :=
  clause 71226 "13.3" "5b75fc9b940eb337" [
    express .parties .effect .provider [.«删除该项其余继续有效执行»] { required := [.«条款被认定无效或不可执行»] }]

-- 标题 · 双方对应的效果为标题仅参考不界定解释范围
def paragraph_71398 : Clause :=
  clause 71398 "13.4" "4c1a898ab32ea2e5" [
    express .parties .effect .provider [.«标题仅参考不界定解释范围»]]

-- 弃权 · 平台对应的效果为未行权或未追究不构成放弃及于后续类似违约
def paragraph_71530 : Clause :=
  clause 71530 "13.5" "dc5a4abeecd8ca22" [
    express .provider .effect .user [.«未行权或未追究不构成放弃及于后续类似违约»]]

-- 转让 · 平台有权转让全部权利利益义务给任何人
def paragraph_71780 : Clause :=
  clause 71780 "13.6" "0c826776e7394314" [
    express .provider .power .user [.«转让全部权利利益义务给任何人»],
    express .user .ban .provider [.«全部或部分转让协议»]]

-- 法域 · 杭州阿里巴巴广告签约时，双方对应的效果为中国法与杭州余杭基层法院专属管辖
def paragraph_72078 : Clause :=
  clause 72078 "13.7" "4ff940099c1c586c" [
    express .parties .effect .provider [.«中国法与杭州余杭基层法院专属管辖»] { required := [.«杭州阿里巴巴广告签约»] },
    express .parties .effect .provider [.«香港法排除冲突规则»] { required := [.«阿里新加坡电商签约»] },
    express .parties .duty .provider [.«依第十二条仲裁»] { required := [.«阿里新加坡电商签约», .«第十二条定义争议»] }]

-- 个别 · 法律允许且第十二条定义争议时，双方应个别解决
def paragraph_72741 : Clause :=
  clause 72741 "13.8" "976fb17db9a4c2b6" [
    express .parties .duty .provider [.«个别解决»] { required := [.«法律允许», .«第十二条定义争议»] },
    express .parties .ban .provider [.«发起参加集体诉讼仲裁私人检察或代表程序»] { required := [.«法律允许», .«第十二条定义争议»] },
    express .parties .effect .provider [.«放弃法院或仲裁集体代表参与权»]
      { required := [.«法律允许»],
        alternatives := [.«订立条款», .«订立附加协议»] }]

-- 反馈 · 用户可向客服反馈咨询
def paragraph_73369 : Clause :=
  clause 73369 "13.9" "62314d1fe2d0987f" [
    express .user .permission .provider [.«向客服反馈咨询»]]

def agreement : Agreement where
  version := "alibaba-alibabacom-channelterms-us-c8f1c014fce1e99c"
  operator := "杭州阿里巴巴广告有限公司、Alibaba.com Singapore E-Commerce Private Limited 或 ALIBABA.COM GLOBAL SUPPLIER SERVICES PTE. LTD.（后两者可并列）"
  clauses := [
    paragraph_7500, paragraph_7550, paragraph_8100, paragraph_8383,
    paragraph_8445, paragraph_8635, paragraph_8889, paragraph_9709,
    paragraph_9797, paragraph_9983, paragraph_10206, paragraph_10371,
    paragraph_10422, paragraph_10486, paragraph_10567, paragraph_10656,
    paragraph_10848, paragraph_11194, paragraph_11463, paragraph_12116,
    paragraph_12244, paragraph_12460, paragraph_12512, paragraph_13169,
    paragraph_13503, paragraph_13988, paragraph_14297, paragraph_14403,
    paragraph_15190, paragraph_15354, paragraph_15544, paragraph_15564,
    paragraph_15827, paragraph_16437, paragraph_18119, paragraph_18313,
    paragraph_18525, paragraph_19134, paragraph_19346, paragraph_19621,
    paragraph_19640, paragraph_19858, paragraph_20121, paragraph_20345,
    paragraph_20584, paragraph_21849, paragraph_22220, paragraph_22493,
    paragraph_22627, paragraph_23129, paragraph_23446, paragraph_24118,
    paragraph_24519, paragraph_25350, paragraph_25403, paragraph_25543,
    paragraph_25681, paragraph_26009, paragraph_26163, paragraph_26438,
    paragraph_26644, paragraph_26763, paragraph_27050, paragraph_27103,
    paragraph_27265, paragraph_27506, paragraph_27778, paragraph_27973,
    paragraph_28091, paragraph_28134, paragraph_28176, paragraph_28334,
    paragraph_28493, paragraph_28589, paragraph_28948, paragraph_29073,
    paragraph_29149, paragraph_29246, paragraph_29329, paragraph_29428,
    paragraph_29580, paragraph_29690, paragraph_29729, paragraph_29936,
    paragraph_30074, paragraph_30294, paragraph_30492, paragraph_30816,
    paragraph_30925, paragraph_31091, paragraph_31263, paragraph_31297,
    paragraph_31409, paragraph_31700, paragraph_32286, paragraph_33004,
    paragraph_33984, paragraph_34122, paragraph_34222, paragraph_34645,
    paragraph_34890, paragraph_34944, paragraph_35418, paragraph_35647,
    paragraph_35841, paragraph_36004, paragraph_36379, paragraph_36546,
    paragraph_36660, paragraph_36743, paragraph_36917, paragraph_37547,
    paragraph_37687, paragraph_37823, paragraph_37895, paragraph_37967,
    paragraph_38065, paragraph_38146, paragraph_38537, paragraph_39170,
    paragraph_39372, paragraph_39422, paragraph_39457, paragraph_39521,
    paragraph_39560, paragraph_39654, paragraph_39726, paragraph_39979,
    paragraph_40247, paragraph_40377, paragraph_40599, paragraph_40764,
    paragraph_40895, paragraph_41063, paragraph_41606, paragraph_41784,
    paragraph_41948, paragraph_42095, paragraph_42905, paragraph_43512,
    paragraph_43954, paragraph_44652, paragraph_45800, paragraph_46372,
    paragraph_46839, paragraph_47766, paragraph_48012, paragraph_48079,
    paragraph_48308, paragraph_48777, paragraph_49287, paragraph_49746,
    paragraph_50176, paragraph_50333, paragraph_50842, paragraph_51470,
    paragraph_51948, paragraph_52227, paragraph_53226, paragraph_54199,
    paragraph_54574, paragraph_54632, paragraph_54785, paragraph_55256,
    paragraph_55340, paragraph_55407, paragraph_55496, paragraph_55831,
    paragraph_55977, paragraph_56344, paragraph_56619, paragraph_56845,
    paragraph_56883, paragraph_56992, paragraph_57447, paragraph_58006,
    paragraph_58518, paragraph_59040, paragraph_59354, paragraph_59724,
    paragraph_60171, paragraph_60603, paragraph_60732, paragraph_60852,
    paragraph_61071, paragraph_61232, paragraph_61457, paragraph_61606,
    paragraph_61786, paragraph_61910, paragraph_62028, paragraph_62293,
    paragraph_62419, paragraph_62625, paragraph_62863, paragraph_62994,
    paragraph_63348, paragraph_64279, paragraph_64715, paragraph_64918,
    paragraph_65034, paragraph_65193, paragraph_65281, paragraph_65418,
    paragraph_65571, paragraph_65697, paragraph_65810, paragraph_65904,
    paragraph_66019, paragraph_66322, paragraph_66493, paragraph_66817,
    paragraph_67015, paragraph_67187, paragraph_67248, paragraph_67519,
    paragraph_67879, paragraph_68537, paragraph_69132, paragraph_69496,
    paragraph_69668, paragraph_69762, paragraph_69851, paragraph_70098,
    paragraph_70369, paragraph_70440, paragraph_70764, paragraph_71036,
    paragraph_71226, paragraph_71398, paragraph_71530, paragraph_71780,
    paragraph_72078, paragraph_72741, paragraph_73369]

end Lean4Terms.Corporations.Alibaba.AlibabaCom.US.ChannelTerms.Effective20260317Hc8f1c014
