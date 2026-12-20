import Lean4Terms.Domains.Terms.Agreement

namespace Lean4Terms.Corporations.Alibaba.Accio.US.Terms.Effective20260720Hd2ee8e4b

open Lean4Terms.Agreements

-- 阅读 · 用户被建议仔细阅读条款
def paragraph_31 : Clause :=
  clause 31 "@31" "58ff72d75862c971" [
    express .user .advice .provider [.«仔细阅读条款»]]

-- 范围 · 双方对应的效果为覆盖网站应用桌面及未来形态产品服务
def paragraph_121 : Clause :=
  clause 121 "@121" "111613d37c0ffc72" [
    express .parties .effect .provider [.«覆盖网站应用桌面及未来形态产品服务»]]

-- 提示 · 用户被建议审慎阅读理解尤其免责权利限制争议等
def paragraph_521 : Clause :=
  clause 521 "@521" "598586610fcc352c" [
    express .user .advice .provider [.«审慎阅读理解尤其免责权利限制争议等»],
    express .provider .possibility .user [.«加粗下划线或重要标识提示»]]

-- 主体 · 双方对应的效果为大陆外用户与第二条所定主体缔结约束性协议
def paragraph_889 : Clause :=
  clause 889 "@889" "a9bffeccc24ad3dd" [
    express .parties .effect .provider [.«大陆外用户与第二条所定主体缔结约束性协议»]]

-- 并入 · 原页网址与后词相连，按注册来源处理
def paragraph_1216 : Clause :=
  clause 1216 "1.1" "e325678f4f272911" [
    express .parties .effect .provider [.«产品受本文隐私及其他站内规则政策约束»],
    express .user .effect .provider [.«同意接受条款受其约束»] { required := [.«访问并使用产品»] },
    express .user .ban .provider [.«访问使用产品»] { required := [.«不接受全部条款»] },
    express .user .effect .provider [.«另受授权协议约束»]
      { required := [.«用国际站凭据注册Accio»] }]
    (needs := ["授权协议@AIA", "隐私政策@ADXP", "其他站内规则"])

-- 排除 · 满足下列任一条件排除接受与使用
def paragraph_1976 : Clause :=
  clause 1976 "1.2" "13304bb8879ddfb4" [] (reason := "满足下列任一条件排除接受与使用")

-- 年龄 · 欧盟及欧洲经济区以未满十八为例
def paragraph_2058 : Clause :=
  clause 2058 "1.2.(a)" "a6faf647c3549a2c" [
    express .user .ban .provider [.«访问使用产品», .«接受条款»]
      { required := [.«未达订约法龄»] }] (sources := [1976])

-- 法域 · 香港居住地访问地等法律不许接收服务时，用户不得访问使用产品、接受条款
def paragraph_2238 : Clause :=
  clause 2238 "1.2.(b)" "cc0139b8c72a0f02" [
    express .user .ban .provider [.«访问使用产品», .«接受条款»]
      { required := [.«香港居住地访问地等法律不许接收服务»] }] (sources := [1976])

-- 身份 · 排除企业或专业身份时，用户不得访问使用产品、接受条款
def paragraph_2454 : Clause :=
  clause 2454 "1.2.(c)" "dcf00e1696ce4738" [
    express .user .ban .provider [.«访问使用产品», .«接受条款»] { excluded := [.«企业或专业身份»] },
    express .user .effect .provider [.«知悉不面向普通消费者»],
    express .user .possibility .provider [.«需授本地资源权限»],
    express .user .liability .provider [.«自行决定授撤权限全责»]] (sources := [1976])

-- 修订 · 平台有权随时在站公示修订条款
def paragraph_2915 : Clause :=
  clause 2915 "1.3" "9fd6b2627a2ec632" [
    express .provider .power .user [.«随时在站公示修订条款»],
    express .provider .duty .user [.«在站公布通知»] { required := [.«重大变更»] },
    express .user .effect .provider [.«同意修订适用»] { required := [.«继续访问或使用»] },
    express .provider .possibility .user [.«按配置版本自动更新或需用户操作»],
    express .provider .permission .user [.«经服务软件或其他合理渠道通知»]]

-- 译本 · 平台提供译文时，双方适用顺序为译本仅便利使用访问以英文为准
def paragraph_3524 : Clause :=
  clause 3524 "1.4" "b90801a01287c55e" [
    express .parties .priority .provider [.«译本仅便利使用访问以英文为准»]
      { required := [.«平台提供译文»] }
      (takesPriority := ["英文使用条款"])]
    (needs := ["英文使用条款"])

-- 补充 · 用户可能需与平台或关联方另签线上线下协议
def paragraph_3781 : Clause :=
  clause 3781 "1.5" "55889bb0117f99a4" [
    express .user .possibility .provider [.«需与平台或关联方另签线上线下协议»],
    express .parties .priority .provider [.«仅有关服务功能优先附加协议»]
      { required := [.«附加协议与条款冲突»] }
      (takesPriority := ["冲突服务的附加协议"])]
    (needs := ["冲突服务的附加协议"])

-- 修改 · 排除授权人员书面修改时，双方不得其他方式更改条款
def paragraph_4209 : Clause :=
  clause 4209 "1.6" "794df9d64059d281" [
    express .parties .ban .provider [.«其他方式更改条款»] { excluded := [.«授权人员书面修改»] }]

-- 专项 · 另有单项条款时，双方对应的效果为单项服务适用对应文件
def paragraph_4307 : Clause :=
  clause 4307 "1.7" "8cdb51e784261485" [
    express .parties .effect .provider [.«单项服务适用对应文件»] { required := [.«另有单项条款»] }]

-- 大陆 · 注册地中国大陆时，双方对应的效果为本文不适用另适用境内协议
def paragraph_4567 : Clause :=
  clause 4567 "1.8" "4be7d5ff1f674321" [
    express .parties .effect .provider [.«本文不适用另适用境内协议»]
      { required := [.«注册地中国大陆»] }]
    (needs := ["境内使用条款@ADXZ"])

-- 外部 · 第三方提供服务时，双方对应的效果为本文不适用适用第三方另示条款
def paragraph_4785 : Clause :=
  clause 4785 "1.9" "03e94e26f887ece8" [
    express .parties .effect .provider [.«本文不适用适用第三方另示条款»] { required := [.«第三方提供服务»] }]

-- 相对方 · 双方对应的效果为与Accio全球科技签约
def paragraph_4993 : Clause :=
  clause 4993 "2.1" "fdd8ef02bdafd1e4" [
    express .parties .effect .provider [.«与Accio全球科技签约»]]

-- 条件 · 使用指定服务时，用户应先注册会员
def paragraph_5092 : Clause :=
  clause 5092 "2.2" "16b584dcca9e024f" [
    express .user .duty .provider [.«先注册会员»] { required := [.«使用指定服务»] },
    express .provider .power .user [.«另要求验证组织批准管理员指派等步骤», .«不预告限付费者或另设条件»],
    express .user .effect .provider [.«使用另受订阅协议约束»]
      { required := [.«订购付费服务»] }]
    (needs := ["订阅协议@ADXS"])

-- 差异 · 平台可能各地区服务范围不同
def paragraph_5726 : Clause :=
  clause 5726 "2.3" "3f7c9d85d42e1f71" [
    express .provider .possibility .user [.«各地区服务范围不同»],
    express .provider .disclaimer .user [.«保证跨用户组织设备账户角色模式功能服务范围相同或可用»]]

-- 分层 · 平台有权限制拒绝或分级提供
def paragraph_6086 : Clause :=
  clause 6086 "2.4" "e3726d5b50c2878b" [
    express .provider .power .user [.«限制拒绝或分级提供»]]

-- 调整 · 平台有权无须预告推出调整升级设限暂停或停止
def paragraph_6271 : Clause :=
  clause 6271 "2.5" "1c968b6841f5503e" [
    express .provider .power .user [.«无须预告推出调整升级设限暂停或停止»],
    express .provider .ban .user [.«实质不利影响付费享用»] { required := [.«付费服务»] },
    express .provider .disclaimer .user [.«保证功能模型流程集成或设备兼容持续»]]

-- 委托 · 相关主体可能代表平台提供部分服务含AI模型
def paragraph_6706 : Clause :=
  clause 6706 "2.6" "07ff81c2eec682fc" [
    express .group .possibility .user [.«代表平台提供部分服务含AI模型»],
    express .external .possibility .user [.«代表平台提供部分服务含AI模型»]]

-- 信息 · 提交或使用材料时，用户承担的责任为对提示指令本地文件浏览器等材料真实合法无害准确质量适当有效负责
def paragraph_6995 : Clause :=
  clause 6995 "3.1" "1aae9d37396f02dd" [
    express .user .liability .provider [.«对提示指令本地文件浏览器等材料真实合法无害准确质量适当有效负责»]
      { required := [.«提交或使用材料»] },
    express .user .liability .provider [.«独担法律责任»]
      { required := [.«传输信息»],
        excluded := [.«法律另有规定»] },
    express .user .ban .provider [.«利用服务危及国家公共利益扰序侵权等违法»]]

-- 安全 · 用户不得传输危及国家安全泄密颠覆分裂内容
def paragraph_7989 : Clause :=
  clause 7989 "3.1(1)" "4c9f688d11303e11" [
    express .user .ban .provider [.«传输危及国家安全泄密颠覆分裂内容»] (ways := [.input])] (sources := [6995])

-- 荣誉 · 用户不得传输损害国家荣誉利益内容
def paragraph_8105 : Clause :=
  clause 8105 "3.1(2)" "29902a6a47bb5501" [
    express .user .ban .provider [.«传输损害国家荣誉利益内容»] (ways := [.input])] (sources := [6995])

-- 民族 · 用户不得传输煽动民族仇恨歧视破坏团结内容
def paragraph_8148 : Clause :=
  clause 8148 "3.1(3)" "cfa3fb8f480fcfc9" [
    express .user .ban .provider [.«传输煽动民族仇恨歧视破坏团结内容»] (ways := [.input])] (sources := [6995])

-- 宗教 · 用户不得传输破坏宗教政策宣扬邪教迷信内容
def paragraph_8231 : Clause :=
  clause 8231 "3.1(4)" "cd801a146ae44b2d" [
    express .user .ban .provider [.«传输破坏宗教政策宣扬邪教迷信内容»] (ways := [.input])] (sources := [6995])

-- 秩序 · 用户不得传输谣言扰乱社会秩序破坏稳定内容
def paragraph_8319 : Clause :=
  clause 8319 "3.1(5)" "97a036c56752c3be" [
    express .user .ban .provider [.«传输谣言扰乱社会秩序破坏稳定内容»] (ways := [.input])] (sources := [6995])

-- 暴力 · 用户不得传输淫秽色情赌博暴力凶杀恐怖教唆内容
def paragraph_8399 : Clause :=
  clause 8399 "3.1(6)" "374f2ea4d09f943a" [
    express .user .ban .provider [.«传输淫秽色情赌博暴力凶杀恐怖教唆内容»] (ways := [.input])] (sources := [6995])

-- 人身 · 用户不得传输侮辱诽谤侵害他人权益内容
def paragraph_8492 : Clause :=
  clause 8492 "3.1(7)" "a13a19394ce9de53" [
    express .user .ban .provider [.«传输侮辱诽谤侵害他人权益内容»] (ways := [.input])] (sources := [6995])

-- 其他 · 用户不得传输其他违法或违反公序良俗社会道德内容
def paragraph_8589 : Clause :=
  clause 8589 "3.1(8)" "e41275b46f20a1a9" [
    express .user .ban .provider [.«传输其他违法或违反公序良俗社会道德内容»] (ways := [.input])] (sources := [6995])

-- 守法 · 访问或使用时，用户应遵守适用法律法规
def paragraph_8739 : Clause :=
  clause 8739 "3.2" "43410f5961f1aa2f" [
    express .user .duty .provider [.«遵守适用法律法规»] { required := [.«访问或使用»] }]

-- 确认 · 用户承诺信息限制并确认平台裁量
def paragraph_8924 : Clause :=
  clause 8924 "3.3" "9e8caeab5f41ebe2" [] (reason := "用户承诺信息限制并确认平台裁量")

-- 机密 · 排除拥有所有必要权利同意授权时，用户不得传输披露保密敏感或未经授权个人信息
def paragraph_8966 : Clause :=
  clause 8966 "3.3(1)" "1cdb33bb95c07495" [
    express .user .ban .provider [.«传输披露保密敏感或未经授权个人信息»]
      { excluded := [.«拥有所有必要权利同意授权»] }] (sources := [8924])

-- 权利 · 用户应保证拥有提交上传及授权处理全部所需权利
def paragraph_9244 : Clause :=
  clause 9244 "3.3(2)" "b4915c9bed2e697f" [
    express .user .duty .provider [.«保证拥有提交上传及授权处理全部所需权利»]] (sources := [8924])

-- 限制 · 依法依约时，平台有权自行判断是否涉嫌违反第三条并决定暂停终止或其他限制
def paragraph_9456 : Clause :=
  clause 9456 "3.3(3)" "248e203225541db9" [
    express .provider .power .user [.«自行判断是否涉嫌违反第三条并决定暂停终止或其他限制»]
      { required := [.«依法依约»] }] (sources := [8924])

-- 选择 · 法律允许且考虑体验规则发展等时，平台有权择定用户功能整合与暂停终止提供
def paragraph_9768 : Clause :=
  clause 9768 "3.3(4)" "27ae6bee62cdde59" [
    express .provider .power .user [.«择定用户功能整合与暂停终止提供»]
      { required := [.«法律允许», .«考虑体验规则发展等»] }] (sources := [8924])

-- 约定 · 各项限制独立，法定许可例外限于第c项
def paragraph_10160 : Clause :=
  clause 10160 "3.4" "5b7caa696a9acd5d" [] (reason := "各项限制独立，法定许可例外限于第c项")

-- 复制 · 用户不得复制转载下载再发布售卖传播转售服务内容
def paragraph_10180 : Clause :=
  clause 10180 "3.4.(a)" "1c528cbd9e77b133" [
    express .user .ban .provider [.«复制转载下载再发布售卖传播转售服务内容»]] (sources := [10160])

-- 竞争 · 用户不得为竞争经营或商业利用复制汇编使用内容
def paragraph_10461 : Clause :=
  clause 10461 "3.4.(b)" "6db86a77189072ed" [
    express .user .ban .provider [.«为竞争经营或商业利用复制汇编使用内容»]] (sources := [10160])

-- 技术 · 排除适用法明许时，用户不得抓取逆向反编译干扰尝试访问底层模型机制软件等
def paragraph_10687 : Clause :=
  clause 10687 "3.4.(c)" "04d407bd5b9cedee" [
    express .user .ban .provider [.«抓取逆向反编译干扰尝试访问底层模型机制软件等»] { excluded := [.«适用法明许»] },
    express .user .ban .provider [.«抓取逆向反编译干扰尝试访问底层模型机制软件等»]
      { required := [.«法律允许事先通知»],
        excluded := [.«已提前书面通知»] }] (sources := [10160])

-- 修改 · 用户不得修改破坏产品原状
def paragraph_11043 : Clause :=
  clause 11043 "3.4.(d)" "c7b5e2ebab25784f" [
    express .user .ban .provider [.«修改破坏产品原状»]] (sources := [10160])

-- 接入 · 用户不得干预或尝试干预他方接入
def paragraph_11122 : Clause :=
  clause 11122 "3.4.(e)" "fb127faeb7f3f4a6" [
    express .user .ban .provider [.«干预或尝试干预他方接入»]] (sources := [10160])

-- 页面 · 用户不得修改遮挡插入弹窗等妨碍源页面
def paragraph_11244 : Clause :=
  clause 11244 "3.4.(f)" "28e3bdbd4d64397a" [
    express .user .ban .provider [.«修改遮挡插入弹窗等妨碍源页面»]] (sources := [10160])

-- 数据 · 用户不得模拟盗取产品信息数据
def paragraph_11436 : Clause :=
  clause 11436 "3.4.(g)" "eef3ed5fc7d78201" [
    express .user .ban .provider [.«模拟盗取产品信息数据»],
    express .user .ban .provider [.«自动或人工系统检索直接间接建库»] { excluded := [.«书面许可检索»] },
    express .user .ban .provider [.«利用产品内容»] { required := [.«未明许用途»] }] (sources := [10160])

-- 隐私 · 用户被建议查阅隐私政策
def paragraph_11934 : Clause :=
  clause 11934 "3.5" "e7a02f466fe39729" [
    express .user .advice .provider [.«查阅隐私政策»]] (needs := ["海外隐私政策@ADXP"])

-- 外站 · 平台可通过链接接口插件集成提供外站入口
def paragraph_12133 : Clause :=
  clause 12133 "3.6" "28f99dd3e0e70442" [
    express .provider .permission .user [.«通过链接接口插件集成提供外站入口»],
    express .user .advice .provider [.«使用前阅读第三方条件与隐私»],
    express .provider .effect .user [.«无法控制且不监督外站»],
    express .provider .disclaimer .user [.«外站及其提供内容产品服务»]]

-- 系统 · 用户不得损害平台或其他用户系统网络完整性、未经授权访问系统
def paragraph_12828 : Clause :=
  clause 12828 "3.7" "34cb300aeb0130d5" [
    express .user .ban .provider [.«损害平台或其他用户系统网络完整性», .«未经授权访问系统»]]

-- 授权 · 授权访问亦可入列，保留用途、法律和个人数据条件
def paragraph_13035 : Clause :=
  clause 13035 "3.8" "d705119770401aec" [
    express .provider .permission .user [.«全球永久免费不可撤销多层再许可», .«展示传输分发复制出版编辑改编翻译衍生», .«移除部分含水印标记», .«任何现有未来媒介含第三方渠道使用»]
      { required := [.«法律允许», .«以提交同步授权访问等方式提供内容», .«直接间接有利平台运营服务或用户业务»] },
    express .group .permission .user [.«关联方及代表同范围使用与再许可»]
      { required := [.«法律允许», .«以提交同步授权访问等方式提供内容», .«直接间接有利平台运营服务或用户业务»] },
    express .user .duty .provider [.«保证有权授权且内容与许可使用含衍生不侵第三方权利»] { required := [.«授予内容许可»] },
    express .user .effect .provider [.«放弃向平台关联方受让人被许可人主张内容知识产权»]
      { required := [.«法律允许», .«服务相关使用»] },
    express .provider .duty .user [.«仅依法使用保存»] { required := [.«受数据保护法保护»] }]

-- 控制 · 用户对应的效果为控制个人信息
def paragraph_15115 : Clause :=
  clause 15115 "4.1" "da872926a5db7c9f" [
    express .user .effect .provider [.«控制个人信息»],
    express .provider .duty .user [.«依法及时受理处理访问复制更正补充删除请求»]
      { required := [.«收到个人信息请求»] }]
    (needs := ["海外隐私政策@ADXP"])

-- 非个人 · 传输披露非个人信息时，双方对应的效果为上传提交不转移权利
def paragraph_15477 : Clause :=
  clause 15477 "4.2" "a8015d23bc5d1aa3" [
    express .parties .effect .provider [.«上传提交不转移权利»] { required := [.«传输披露非个人信息»] },
    express .provider .permission .user [.«使用非个人信息»]
      { required := [.«传输披露非个人信息», .«法律允许»],
        alternatives := [.«提供维护改进服务», .«执行用户指示», .«维护国家公众或相关人权益», .«法定要求»] },
    express .user .duty .provider [.«自负授予维护撤回本地资源访问许可»]]

-- 集成 · 启用集成连接器或第三方服务且法律允许且第三方条款允许且服务必要时，平台可访问处理传输使用第三方来源信息
def paragraph_16653 : Clause :=
  clause 16653 "4.3" "4103be09e4436456" [
    express .provider .permission .user [.«访问处理传输使用第三方来源信息»]
      { required := [.«启用集成连接器或第三方服务», .«法律允许», .«第三方条款允许», .«服务必要»] }]

-- 第三方 · 用户知悉并接受第三方处理与风险约定
def paragraph_16937 : Clause :=
  clause 16937 "4.4" "82a101d45206dc8a" [] (reason := "用户知悉并接受第三方处理与风险约定")

-- 使用 · 平台可能引入第三方服务
def paragraph_16983 : Clause :=
  clause 16983 "4.4(1)" "9ec9b770ef198647" [
    express .provider .possibility .user [.«引入第三方服务»],
    express .parties .effect .provider [.«部分信息经第三方处理»]
      { required := [.«引入第三方服务»] }] (sources := [16937])

-- 权限 · 平台对应的效果为无权授予第三方服务权利或提供担保支持
def paragraph_17317 : Clause :=
  clause 17317 "4.4(2)" "728672383c606e5d" [
    express .provider .effect .user [.«无权授予第三方服务权利或提供担保支持»],
    express .user .permission .external [.«直接解决使用争议»]
      { required := [.«第三方服务争议»] }] (sources := [16937])

-- 停止 · 不愿其取得信息时，用户可停用第三方服务
def paragraph_17643 : Clause :=
  clause 17643 "4.4(3)" "7215079971e87aa9" [
    express .user .permission .provider [.«停用第三方服务»] { required := [.«不愿其取得信息»] },
    express .provider .duty .user [.«停止向该第三方传输信息»]
      { required := [.«停用第三方服务»] }] (sources := [16937])

-- 核查 · 双方对应的效果为第三方生成内容可能有误不代表平台观点建议承诺
def paragraph_17821 : Clause :=
  clause 17821 "4.4(4)" "3e2b761a363774cf" [
    express .parties .effect .provider [.«第三方生成内容可能有误不代表平台观点建议承诺»],
    express .user .duty .provider [.«先作必要核查»] { required := [.«使用第三方生成内容»] },
    express .provider .disclaimer .user [.«第三方生成内容准确完整可用性»]] (sources := [16937])

-- 侵权 · 平台声明免于承担保证第三方输出现在未来无侵权及相关争议
def paragraph_18267 : Clause :=
  clause 18267 "4.4(5)" "ff496a69eaf7a055" [
    express .provider .disclaimer .user [.«保证第三方输出现在未来无侵权及相关争议»]] (sources := [16937])

-- 举报 · 排除条款另有明文时，平台声明免于承担用户针对第三方输出行为及后果
def paragraph_18628 : Clause :=
  clause 18628 "4.4(6)" "497d39e1302bbd57" [
    express .provider .disclaimer .user [.«用户针对第三方输出行为及后果»] { excluded := [.«条款另有明文»] },
    express .user .permission .provider [.«通过入口反馈»]
      { alternatives := [.«发现第三方输出侵权», .«发现第三方输出违法»] },
    express .provider .duty .user [.«及时受理处理并反馈»] { required := [.«接获上述举报»] }] (sources := [16937])

-- 赔偿 · 使用服务致损或使用第三方服务致损时，用户应全赔平台损失责任处罚
def paragraph_19131 : Clause :=
  clause 19131 "4.4(7)" "da15f0781508441a" [
    express .user .duty .provider [.«全赔平台损失责任处罚»]
      { alternatives := [.«使用服务致损», .«使用第三方服务致损»] }] (sources := [16937])

-- 输出 · 平台对应的效果为仅供参考及运营支持
def paragraph_19293 : Clause :=
  clause 19293 "4.4(8)" "94c6e1d3c5b0b645" [
    express .provider .effect .user [.«仅供参考及运营支持»],
    express .provider .effect .user [.«不构成专业建议»] { excluded := [.«另有明确书面约定»] },
    express .user .duty .provider [.«自行审查核验适用性»] { alternatives := [.«信赖输出», .«用于经营»] },
    express .user .liability .provider [.«输出所据行动决策全部责任»] { required := [.«根据输出行动»] },
    express .provider .disclaimer .user [.«保证准确完整时效无误不侵权及目的适用»]] (sources := [16937])

-- 变更 · 依法依约且为提供服务和保护消费者时，平台有权变更条款
def paragraph_20101 : Clause :=
  clause 20101 "5.1" "1b377604fc80fa73" [
    express .provider .power .user [.«变更条款»] { required := [.«依法依约», .«为提供服务和保护消费者»] }]

-- 更新 · 为改善体验完善服务时，平台有权变更升级修改转让服务功能开发新服务
def paragraph_20353 : Clause :=
  clause 20353 "5.2" "bff2ca6e560dd2a3" [
    express .provider .power .user [.«变更升级修改转让服务功能开发新服务»] { required := [.«为改善体验完善服务»] },
    express .provider .power .user [.«要求安装更新补丁或新版本方可继续使用»],
    express .provider .disclaimer .user [.«相关问题»]
      { alternatives := [.«系统硬件浏览器搜索或外部工具不支持», .«撤销权限»] }]

-- 账户 · 使用指定服务时，用户应注册会员
def paragraph_21217 : Clause :=
  clause 21217 "6.1" "8a3a8647abb854c5" [
    express .user .duty .provider [.«注册会员»] { required := [.«使用指定服务»] },
    express .user .ban .provider [.«同时注册多个会员账户»] { excluded := [.«平台批准»] },
    express .provider .power .user [.«取消终止账户»] { required := [.«有理由怀疑同时注册或控制多账户»] },
    express .provider .power .user [.«以任何理由拒绝注册»],
    express .provider .power .user [.«要求设备注册软件安装验证等»],
    express .provider .power .user [.«取消暂停或终止账户»]
      { alternatives := [.«账户设备用途与条款不符», .«账户设备用途与附加协议不符», .«账户设备用途与预期用途不符»] }]

-- 分配 · 完成注册时，平台应分配账户会员号及自选密码
def paragraph_22102 : Clause :=
  clause 22102 "6.2" "212e63503a6ff3c0" [
    express .provider .duty .user [.«分配账户会员号及自选密码»] { required := [.«完成注册»] },
    express .provider .possibility .user [.«附有限容量网页邮箱供收发»] { required := [.«完成注册»] }]

-- 保密 · 双方对应的效果为账号与凭据一一对应
def paragraph_22423 : Clause :=
  clause 22423 "6.3" "37f021d5e3990743" [
    express .parties .effect .provider [.«账号与凭据一一对应»],
    express .user .duty .provider [.«保密保障凭据安全»] { required := [.«注册会员»] },
    express .user .liability .provider [.«账户全部活动无论授权与否»] { required := [.«注册会员»] },
    express .user .ban .provider [.«分享转让允许他人包括同事使用账户或凭据»] { required := [.«注册会员»] },
    express .user .duty .provider [.«立即通知平台»]
      { required := [.«注册会员»],
        alternatives := [.«知悉擅用», .«发现账户安全问题»] }]

-- 拟制 · 使用产品或账户活动时，用户对应的效果为视为已授权
def paragraph_23090 : Clause :=
  clause 23090 "6.4" "fd3f02595b406900" [
    express .user .effect .provider [.«视为已授权»] { required := [.«使用产品或账户活动»] }]

-- 共用 · 共用包括分享账号或允许所属企业外多人使用
def paragraph_23261 : Clause :=
  clause 23261 "6.5" "ce509bc68d8cf1ff" [
    express .user .possibility .provider [.«导致不可弥补损害»] { required := [.«账户共用»] },
    express .user .liability .provider [.«赔平台关联方及人员全部损害含利润»] { required := [.«账户共用», .«造成损失»] },
    express .provider .disclaimer .user [.«相关损失»] { alternatives := [.«账户共用», .«未维护安全»] },
    express .provider .power .user [.«无责暂停或终止账户»] { alternatives := [.«账户共用», .«未维护安全»] }]

-- 声明 · 资格用途地址代理权限和设备权限按各自前提适用
def paragraph_24081 : Clause :=
  clause 24081 "7.1" "882ce6015696b1d6" [] (reason := "资格用途地址代理权限和设备权限按各自前提适用")

-- 权限 · 用户应保证具备接受授权和履约权力
def paragraph_24133 : Clause :=
  clause 24133 "7.1.(a)" "c71e96ffdc69ba2c" [
    express .user .duty .provider [.«保证具备接受授权和履约权力»]] (sources := [24081])

-- 目的 · 用户应保证仅为商业目的访问使用
def paragraph_24273 : Clause :=
  clause 24273 "7.1.(b)" "74484fd429496b78" [
    express .user .duty .provider [.«保证仅为商业目的访问使用»]] (sources := [24081])

-- 地址 · 企业会员时，组织应注册地填主要营业地分支视为总机构
def paragraph_24352 : Clause :=
  clause 24352 "7.1.(c)" "037ee791ad9ce26a" [
    express .organization .duty .provider [.«注册地填主要营业地分支视为总机构»]
      { required := [.«企业会员»] }] (sources := [24081])

-- 代表 · 代表组织时，用户应保证有正式授权为组织签约
def paragraph_24678 : Clause :=
  clause 24678 "7.1.(d)" "9d0fbdabdab8009b" [
    express .user .duty .provider [.«保证有正式授权为组织签约»] { required := [.«代表组织»] }] (sources := [24081])

-- 设备 · 需要安装至设备或需访问本地资源时，用户应保证有权安装并授予必要权限
def paragraph_24806 : Clause :=
  clause 24806 "7.1.(e)" "89da19b9623fffff" [
    express .user .duty .provider [.«保证有权安装并授予必要权限»]
      { alternatives := [.«需要安装至设备», .«需访问本地资源»] }] (sources := [24081])

-- 资料 · 用户可能注册时需提供信息或材料
def paragraph_25031 : Clause :=
  clause 25031 "7.2" "7a14790552fac15f" [
    express .user .possibility .provider [.«注册时需提供信息或材料»]]

-- 质量 · 注册会员时，用户应保证注册及后续资料真实准确最新完整
def paragraph_25266 : Clause :=
  clause 25266 "7.2.(a)" "5a002c2f1057a32f" [
    express .user .duty .provider [.«保证注册及后续资料真实准确最新完整»]
      { required := [.«注册会员»] }] (sources := [25031])

-- 维护 · 注册会员时，用户应及时维护修正以保持真实准确最新完整
def paragraph_25466 : Clause :=
  clause 25466 "7.2.(b)" "acb30ede77238a85" [
    express .user .duty .provider [.«及时维护修正以保持真实准确最新完整»]
      { required := [.«注册会员»] }] (sources := [25031])

-- 数据 · 注册会员时，用户应保证所供数据指令材料合法取得使用
def paragraph_25585 : Clause :=
  clause 25585 "7.2.(c)" "2bbbe8fe90d313ae" [
    express .user .duty .provider [.«保证所供数据指令材料合法取得使用»]
      { required := [.«注册会员»] }] (sources := [25031])

-- 权限 · 注册会员时，用户应保证可依约授予访问处理存储传输使用等权利
def paragraph_25746 : Clause :=
  clause 25746 "7.2.(d)" "f87c389ec6de71c2" [
    express .user .duty .provider [.«保证可依约授予访问处理存储传输使用等权利»]
      { required := [.«注册会员»] }] (sources := [25031])

-- 联系 · 成为会员时，用户对应的效果为同意联系信息入库
def paragraph_26006 : Clause :=
  clause 26006 "7.3" "9c4448fe9be3c9cf" [
    express .user .effect .provider [.«同意联系信息入库»] { required := [.«成为会员»] },
    express .provider .permission .user [.«依隐私政策使用个人信息»] { required := [.«成为会员»] },
    express .group .permission .user [.«依隐私政策使用个人信息»]
      { required := [.«成为会员»] }]
    (needs := ["海外隐私政策@ADXP"])

-- 权利 · 会员对内容和交易权利的保证
def paragraph_26234 : Clause :=
  clause 26234 "7.4" "7092de66bc8c5dbb" [] (reason := "会员对内容和交易权利的保证")

-- 许可 · 发布展示提交用户内容时，用户应自行取得必要第三方许可
def paragraph_26288 : Clause :=
  clause 26288 "7.4.(a)" "832b6e09f066346a" [
    express .user .duty .provider [.«自行取得必要第三方许可»]
      { required := [.«发布展示提交用户内容»] }] (sources := [26234])

-- 侵权 · 发布展示提交用户内容时，用户应保证不侵第三方知识产权或其他人身财产权
def paragraph_26450 : Clause :=
  clause 26450 "7.4.(b)" "94bb78b1b137fd5c" [
    express .user .duty .provider [.«保证不侵第三方知识产权或其他人身财产权»]
      { required := [.«发布展示提交用户内容»] }] (sources := [26234])

-- 本地 · 已授本地资源访问权限时，用户应确保访问获准且本地第三方数据可合法用于服务
def paragraph_26687 : Clause :=
  clause 26687 "7.4.(c)" "378996c90bed694d" [
    express .user .duty .provider [.«确保访问获准且本地第三方数据可合法用于服务»]
      { required := [.«已授本地资源访问权限»] }] (sources := [26234])

-- 限制 · 注册会员时，用户应确保所供本地及第三方材料不违保密隐私等限制
def paragraph_27007 : Clause :=
  clause 27007 "7.4.(d)" "29a121a6793b008c" [
    express .user .duty .provider [.«确保所供本地及第三方材料不违保密隐私等限制»]
      { required := [.«注册会员»] }] (sources := [26234])

-- 内容 · 会员提交、展示和发布的内容须满足下列条件
def paragraph_27165 : Clause :=
  clause 27165 "7.5" "d873b076846523d6" [
    express .user .duty .provider [.«保证内容真实准确完整合法»] { required := [.«发布展示提交用户内容»] },
    express .user .ban .provider [.«提交发布展示虚假误导欺诈内容»] { required := [.«注册会员»] },
    express .user .ban .provider [.«提交发布展示诽谤威胁骚扰淫秽冒犯性露骨或有害未成年内容»] { required := [.«注册会员»] },
    express .user .ban .provider [.«提交发布展示或鼓励基于种族性别信仰国籍残疾性取向年龄的歧视»] { required := [.«注册会员»] },
    express .user .ban .provider [.«内容违反条款或附加协议»] { required := [.«注册会员»] },
    express .user .ban .provider [.«内容违法或鼓励可能违法行为含出口消费者价格竞争广告»] { required := [.«注册会员»] },
    express .user .ban .provider [.«直接间接链接含可能违规内容网站»] { required := [.«注册会员»] }]

-- 行为 · 下列会员承诺覆盖当前和后续行为
def paragraph_28144 : Clause :=
  clause 28144 "7.6" "53962a5025a564c8" [
    express .user .duty .provider [.«在产品中依法活动»] { required := [.«注册会员»] },
    express .user .duty .provider [.«遵守条款及附加协议»] { required := [.«注册会员»] },
    express .user .ban .provider [.«借服务欺诈含销赃盗卡»] { required := [.«注册会员»] },
    express .user .ban .provider [.«冒充歪曲身份或关联»] { required := [.«注册会员»] },
    express .user .ban .provider [.«垃圾信息或钓鱼»] { required := [.«注册会员»] },
    express .user .ban .provider [.«其他违法或鼓励教唆违法»] { required := [.«注册会员»] },
    express .user .ban .provider [.«尝试复制翻印开发或侵占平台专有目录数据库»] { required := [.«注册会员»] },
    express .user .ban .provider [.«使用破坏干扰截取或侵占软硬件数据和个人信息的病毒装置代码»] { required := [.«注册会员»] },
    express .user .ban .provider [.«破坏数据系统网络完整性或未经授权访问»] { required := [.«注册会员»] },
    express .user .duty .provider [.«保证本人管理控制方关联方及组织经营法域未受经济或欺诈制裁»] { required := [.«注册会员»] },
    express .user .ban .provider [.«可能使平台或关联方担责», .«利用产品规避设备浏览器搜索权限速率等保护»]
      { required := [.«注册会员»] },
    express .user .duty .provider [.«及时撤销本地权限»] { required := [.«注册会员», .«不再希望访问本地资源»] }]

-- 合作 · 注册会员，提供服务所需或评估违约或处理投诉时，用户应提供必要资料批准与合理协助
def paragraph_30225 : Clause :=
  clause 30225 "7.7" "bb332885ac17daca" [
    express .user .duty .provider [.«提供必要资料批准与合理协助»]
      { required := [.«注册会员»],
        alternatives := [.«提供服务所需», .«评估违约», .«处理投诉»] },
    express .provider .noDuty .user [.«延长服务期»] { required := [.«不配合致延迟暂停终止»] },
    express .provider .disclaimer .user [.«相应损失»] { required := [.«不配合致延迟暂停终止»] }]

-- 监看 · 平台有权主动监看编辑控制
def paragraph_30799 : Clause :=
  clause 30799 "7.8" "73dd0875f1e480fc" [
    express .provider .power .user [.«主动监看编辑控制»],
    express .provider .noDuty .user [.«主动监看编辑控制»],
    express .provider .effect .user [.«不背书核验认证内容提示输出本地文件浏览数据工作流及行动»]]

-- 用途 · 用户不得个人消费或个人用途使用
def paragraph_31429 : Clause :=
  clause 31429 "7.9" "61e06380c1eeba81" [
    express .user .ban .provider [.«个人消费或个人用途使用»],
    express .user .ban .provider [.«使用产品»] { excluded := [.«企业或企业代表»] },
    express .user .ban .provider [.«使用产品»] { excluded := [.«商业用途»] }]

-- 守法 · 注册会员时，用户应自行确保访问使用符合所在法域
def paragraph_31617 : Clause :=
  clause 31617 "7.10" "94cd488d88938322" [
    express .user .duty .provider [.«自行确保访问使用符合所在法域»] { required := [.«注册会员»] }]

-- 经营 · 会员及关联方的合规保证
def paragraph_31860 : Clause :=
  clause 31860 "7.11" "6ce71f85c4c36e5e" [] (reason := "会员及关联方的合规保证")

-- 合规 · 注册会员时，用户应保证自己与关联方经营依法含安全知产隐私消费者认证进出口竞争价格广告劳工环境反贿赂洗钱
def paragraph_31915 : Clause :=
  clause 31915 "7.11.(a)" "6e655a1bbf1e09fb" [
    express .user .duty .provider [.«保证自己与关联方经营依法含安全知产隐私消费者认证进出口竞争价格广告劳工环境反贿赂洗钱»]
      { required := [.«注册会员»] }] (sources := [31860])

-- 制裁 · 注册会员时，用户应保证自身及关联方非已颁或拟颁贸易制裁法律限制对象
def paragraph_32389 : Clause :=
  clause 32389 "7.11.(b)" "11345c12a1f9dac9" [
    express .user .duty .provider [.«保证自身及关联方非已颁或拟颁贸易制裁法律限制对象»]
      { required := [.«注册会员»] }] (sources := [31860])

-- 标的 · 注册会员时，用户应保证自己及关联方不提供可能触发贸易制裁限制的内容信息
def paragraph_32618 : Clause :=
  clause 32618 "7.11.(c)" "e7edaad0b18b1473" [
    express .user .duty .provider [.«保证自己及关联方不提供可能触发贸易制裁限制的内容信息»]
      { required := [.«注册会员»] }] (sources := [31860])

-- 交易 · 注册会员时，用户应保证自身母公司关联方不直接间接与所指主体交易或提供资金货物服务
def paragraph_32815 : Clause :=
  clause 32815 "7.11.(d)" "bf16f274cf35c2fe" [
    express .user .duty .provider [.«保证自身母公司关联方不直接间接与所指主体交易或提供资金货物服务»]
      { required := [.«注册会员»] }] (sources := [31860])

-- 出口 · 注册会员时，用户应始终遵守适用出口制裁规则含中美及安理会
def paragraph_32978 : Clause :=
  clause 32978 "7.11.(e)" "76f9fce5039a889d" [
    express .user .duty .provider [.«始终遵守适用出口制裁规则含中美及安理会»]
      { required := [.«注册会员»] }] (sources := [31860])

-- 目的地 · 注册会员时，用户应保证自己关联方产品符合当地及目的地法律及国际公约含劳工标准
def paragraph_33296 : Clause :=
  clause 33296 "7.11.(f)" "91195da0bfe3c372" [
    express .user .duty .provider [.«保证自己关联方产品符合当地及目的地法律及国际公约含劳工标准»] { required := [.«注册会员»] },
    express .provider .power .user [.«删除产品信息»] { required := [.«该市场不允许产品»] }] (sources := [31860])

-- 停用 · 不符合以上要求时，用户应立即停用服务
def paragraph_33867 : Clause :=
  clause 33867 "7.12" "d215a35fa4925eea" [
    express .user .duty .provider [.«立即停用服务»] { required := [.«不符合以上要求»] },
    express .provider .power .user [.«酌处含终止服务关订单终止账户禁用设备工作流集成智能体撤权停同步并保留权利»]
      { alternatives := [.«合理认为违法», .«合理认为有违法威胁»] }] (sources := [31860])

-- 处置 · 平台在合理认定下列情形时可裁量处置部分或全部内容
def paragraph_34632 : Clause :=
  clause 34632 "8.1" "d07f96587e008700" [] (reason := "平台在合理认定下列情形时可裁量处置部分或全部内容")

-- 违法 · 合理认为内容违法时，平台有权移除修改或拒绝部分全部内容
def paragraph_34830 : Clause :=
  clause 34830 "8.1.(i)" "4399ff4e0cabbdc2" [
    express .provider .power .user [.«移除修改或拒绝部分全部内容»]
      { required := [.«合理认为内容违法»] }] (sources := [34632])

-- 违约 · 合理认为内容违约时，平台有权移除修改或拒绝部分全部内容
def paragraph_34880 : Clause :=
  clause 34880 "8.1.(ii)" "1a8632cb47675b6f" [
    express .provider .power .user [.«移除修改或拒绝部分全部内容»]
      { required := [.«合理认为内容违约»] }] (sources := [34632])

-- 责任 · 合理认为内容可能致平台或关联方担责时，平台有权移除修改或拒绝部分全部内容
def paragraph_34915 : Clause :=
  clause 34915 "8.1.(iii)" "68ad84a9c614e78b" [
    express .provider .power .user [.«移除修改或拒绝部分全部内容»]
      { required := [.«合理认为内容可能致平台或关联方担责»] }] (sources := [34632])

-- 侵权 · 合理认为内容侵权时，平台有权移除修改或拒绝部分全部内容
def paragraph_34973 : Clause :=
  clause 34973 "8.1.(iv)" "7936452840bd7426" [
    express .provider .power .user [.«移除修改或拒绝部分全部内容»]
      { required := [.«合理认为内容侵权»] }] (sources := [34632])

-- 损害 · 合理认为可能损会员第三人平台关联方利益时，平台有权移除修改或拒绝部分全部内容
def paragraph_35012 : Clause :=
  clause 35012 "8.1.(v)" "ce1287db21f48826" [
    express .provider .power .user [.«移除修改或拒绝部分全部内容»]
      { required := [.«合理认为可能损会员第三人平台关联方利益»] }] (sources := [34632])

-- 其他 · 平台裁量认为其他不当且有合理依据时，平台有权移除修改或拒绝部分全部内容
def paragraph_35100 : Clause :=
  clause 35100 "8.1.(vi)" "dcef3ed8f9879580" [
    express .provider .power .user [.«移除修改或拒绝部分全部内容»]
      { required := [.«平台裁量认为其他不当», .«有合理依据»] }] (sources := [34632])

-- 处分 · 会员违约或有合理理由认为会员违约时，平台有权酌情处分
def paragraph_35166 : Clause :=
  clause 35166 "8.2" "bdebc034e8cd0640" [
    express .provider .power .user [.«酌情处分»] { alternatives := [.«会员违约», .«有合理理由认为会员违约»] }]

-- 账号 · 会员违约或有合理理由认为会员违约时，平台有权暂停或终止本账户及平台裁定相关账户
def paragraph_35408 : Clause :=
  clause 35408 "8.2.(i)" "734f9c867bd06c9a" [
    express .provider .power .user [.«暂停或终止本账户及平台裁定相关账户»]
      { alternatives := [.«会员违约», .«有合理理由认为会员违约»] },
    express .provider .disclaimer .user [.«暂停终止造成的相关损失»]
      { required := [.«依本项暂停或终止»] }] (sources := [35166])

-- 服务 · 会员违约或有合理理由认为会员违约时，平台有权限制降级暂停终止订阅及当前未来访问使用
def paragraph_35670 : Clause :=
  clause 35670 "8.2.(ii)" "03477bee4d0aff29" [
    express .provider .power .user [.«限制降级暂停终止订阅及当前未来访问使用»]
      { alternatives := [.«会员违约», .«有合理理由认为会员违约»] }] (sources := [35166])

-- 内容 · 会员违约或有合理理由认为会员违约时，平台有权移除或限制用户内容
def paragraph_35800 : Clause :=
  clause 35800 "8.2.(iii)" "370aec65be96bb7f" [
    express .provider .power .user [.«移除或限制用户内容»]
      { alternatives := [.«会员违约», .«有合理理由认为会员违约»] }] (sources := [35166])

-- 功能 · 会员违约或有合理理由认为会员违约时，平台有权酌定其他功能限制
def paragraph_35962 : Clause :=
  clause 35962 "8.2.(iv)" "fff23d0e66fc4836" [
    express .provider .power .user [.«酌定其他功能限制»]
      { alternatives := [.«会员违约», .«有合理理由认为会员违约»] }] (sources := [35166])

-- 设备 · 会员违约或有合理理由认为会员违约时，平台有权禁用设备访问工作流集成智能体撤权停同步
def paragraph_36117 : Clause :=
  clause 36117 "8.2.(v)" "aecb952345a97a34" [
    express .provider .power .user [.«禁用设备访问工作流集成智能体撤权停同步»]
      { alternatives := [.«会员违约», .«有合理理由认为会员违约»] }] (sources := [35166])

-- 其他 · 会员违约或有合理理由认为会员违约时，平台有权酌定必要适当其他纠正处分处罚
def paragraph_36267 : Clause :=
  clause 36267 "8.2.(vi)" "21a4df849d647d3b" [
    express .provider .power .user [.«酌定必要适当其他纠正处分处罚»]
      { alternatives := [.«会员违约», .«有合理理由认为会员违约»] }] (sources := [35166])

-- 调查 · 疑似民刑事不当时，平台可配合公权私人调查员及受害方调查
def paragraph_36393 : Clause :=
  clause 36393 "8.3" "6d35e0652fefbb81" [
    express .provider .permission .user [.«配合公权私人调查员及受害方调查»] { required := [.«疑似民刑事不当»] },
    express .provider .permission .user [.«披露身份联系账户交易活动提示本地文件浏览查询输出工作流日志»]
      { required := [.«法律政策允许»],
        alternatives := [.«政府监管执法或受害方要求», .«传票或其他法律行动»] },
    express .provider .disclaimer .user [.«披露结果与损失»] { required := [.«依本款披露»] },
    express .user .ban .provider [.«就披露起诉索赔»] { required := [.«依本款披露»] }]

-- 关联 · 收到关联协议违约通知，涉及不诚实欺诈或合理怀疑涉及不诚实欺诈时，平台有权合理裁量无责限制暂停或终止产品使用
def paragraph_37271 : Clause :=
  clause 37271 "8.4" "9cba08b87a2f6638" [
    express .provider .power .user [.«合理裁量无责限制暂停或终止产品使用»]
      { required := [.«收到关联协议违约通知»],
        alternatives := [.«涉及不诚实欺诈», .«合理怀疑涉及不诚实欺诈»] },
    express .provider .permission .user [.«调查或要求会员确认»] { required := [.«收到关联协议违约通知»] },
    express .provider .noDuty .user [.«调查或要求会员确认»] { required := [.«收到关联协议违约通知»] }]

-- 赔偿 · 注册会员，提交展示发布内容引致损失或访问使用引致损失或违反条款或附加协议引致损失时，用户应赔偿并使平台关联方人员免损含全额法律费用
def paragraph_37791 : Clause :=
  clause 37791 "8.5" "1186cb51f08c7a28" [
    express .user .duty .provider [.«赔偿并使平台关联方人员免损含全额法律费用»]
      { required := [.«注册会员»],
        alternatives := [.«提交展示发布内容引致损失», .«访问使用引致损失», .«违反条款或附加协议引致损失»] }]

-- 内容 · 平台声明免于承担用户内容材料输出行动及经权限访问的本地或第三方内容
def paragraph_38225 : Clause :=
  clause 38225 "8.6" "71418dac426d386f" [
    express .provider .disclaimer .user [.«用户内容材料输出行动及经权限访问的本地或第三方内容»],
    express .user .liability .provider [.«全部材料损害风险»] { required := [.«注册会员»] }]

-- 抗辩 · 会员应赔事项时，平台有权自费接管独占抗辩
def paragraph_38752 : Clause :=
  clause 38752 "8.7" "fe517bd2512988b7" [
    express .provider .power .user [.«自费接管独占抗辩»] { required := [.«会员应赔事项»] },
    express .user .duty .provider [.«配合主张可用抗辩»] { required := [.«平台接管抗辩»] }]

-- 风险 · 平台对应的效果为不控制所展示产品服务数据推荐行动输出
def paragraph_39020 : Clause :=
  clause 39020 "9.1" "c0fc338639308402" [
    express .provider .effect .user [.«不控制所展示产品服务数据推荐行动输出»],
    express .provider .disclaimer .user [.«所展示产品服务质量安全合法可用性及数据推荐行动输出»]]

-- 后续 · 访问或使用时，用户承担的责任为产品后续依赖执行风险含虚假偏差遗漏错误及未授权动作、质量交付付款运输担保争议风险、知识产权索赔抗辩费用及使用者损害风险
def paragraph_39436 : Clause :=
  clause 39436 "9.2" "3f7eefa43c434871" [
    express .user .liability .provider [.«产品后续依赖执行风险含虚假偏差遗漏错误及未授权动作», .«质量交付付款运输担保争议风险», .«知识产权索赔抗辩费用及使用者损害风险»]
      { required := [.«访问或使用»] },
    express .provider .disclaimer .user [.«产品风险相关损失费用及经营中断»]]

-- 标识 · 条文例示欧韩义务，仅在适用时
def paragraph_41511 : Clause :=
  clause 41511 "10.1" "f4f95d533ae82232" [
    express .provider .duty .user [.«依法加显式及隐式标识»]
      { required := [.«生成合成内容»] }]
    (needs := ["欧盟人工智能法第50条", "韩国适用规则"])

-- 显式 · 双方对应的效果为显式为内容或交互界面可感知的标记
def paragraph_42101 : Clause :=
  clause 42101 "10.2" "67ac204e723c5e89" [
    express .parties .effect .provider [.«显式为内容或交互界面可感知的标记»],
    express .provider .duty .user [.«依法依标准适当加显式标识»] { required := [.«生成合成内容»] },
    express .provider .effect .user [.«位置形式以展示为准可调整»]]

-- 隐式 · 双方对应的效果为隐式为数据中不明显可感知的机器可读技术标记
def paragraph_42734 : Clause :=
  clause 42734 "10.3" "5bc937cff04b50a7" [
    express .parties .effect .provider [.«隐式为数据中不明显可感知的机器可读技术标记»],
    express .provider .duty .user [.«在文件元数据嵌入隐式标识以溯源»]
      { required := [.«生成合成内容»] }]
    (needs := ["欧盟人工智能法第50条"])

-- 保护 · 排除产品提供方式时，用户不得移除遮挡裁切篡改隐藏或尝试规避任一标识
def paragraph_43325 : Clause :=
  clause 43325 "10.4" "a648947dc3166bbb" [
    express .user .ban .provider [.«移除遮挡裁切篡改隐藏或尝试规避任一标识»] { excluded := [.«产品提供方式»] },
    express .user .possibility .provider [.«承担相应法律责任»] { required := [.«破坏标识»] },
    express .user .effect .provider [.«成为后续使用传播责任主体»] { required := [.«非产品方式使显式标识消失»] }]

-- 责任 · 非产品方式使显式标识消失时，用户承担的责任为承担输出使用全部法律责任
def paragraph_43970 : Clause :=
  clause 43970 "10.4(1)" "91061af7be87fc36" [
    express .user .liability .provider [.«承担输出使用全部法律责任»]
      { required := [.«非产品方式使显式标识消失»] }] (sources := [43325])

-- 补标 · 非产品方式使显式标识消失，法规要求标识或行业要求标识或平台或场景要求标识时，用户应自行合规标识告知最终用户
def paragraph_44049 : Clause :=
  clause 44049 "10.4(2)" "88d419307aef5bb5" [
    express .user .duty .provider [.«自行合规标识告知最终用户»]
      { required := [.«非产品方式使显式标识消失»],
        alternatives := [.«法规要求标识», .«行业要求标识», .«平台或场景要求标识»] }] (sources := [43325])

-- 用途 · 用户不得用生成内容误导欺骗侵权等违法不当使用
def paragraph_44380 : Clause :=
  clause 44380 "10.5" "037fb3c4c8652518" [
    express .user .ban .provider [.«用生成内容误导欺骗侵权等违法不当使用»]]

-- 赔偿 · 导致投诉诉讼索赔或处罚调查，移除或破坏标识或未尽补标或披露义务含欧韩附加义务或违反上述用途限制时，用户承担的责任为独担全部法律责任、赔平台关联方全部损失
def paragraph_44714 : Clause :=
  clause 44714 "10.6" "5efce13aa3299a45" [
    express .user .liability .provider [.«独担全部法律责任», .«赔平台关联方全部损失»]
      { required := [.«导致投诉诉讼索赔或处罚调查»],
        alternatives := [.«移除或破坏标识», .«未尽补标或披露义务含欧韩附加义务», .«违反上述用途限制»] }]

-- 区域 · 欧盟附加披露条文入口
def paragraph_45333 : Clause :=
  clause 45333 "10.7" "b18a897571585b6c" [] (reason := "欧盟附加披露条文入口")

-- 范围 · 在欧盟设立或在欧盟生成内容或在欧盟传播内容时，双方对应的效果为第十章第七节适用
def paragraph_45417 : Clause :=
  clause 45417 "10.7@45417" "9bfca11989477165" [
    express .parties .effect .provider [.«第十章第七节适用»]
      { alternatives := [.«在欧盟设立», .«在欧盟生成内容», .«在欧盟传播内容»] }] (sources := [45333])

-- 部署 · 欧盟附加条文适用且生成并自用或供他人时，用户对应的效果为按部署者处理且平台标识不免义务
def paragraph_45540 : Clause :=
  clause 45540 "10.7(1)" "6f15075147d9a505" [
    express .user .effect .provider [.«按部署者处理且平台标识不免义务»]
      { required := [.«欧盟附加条文适用», .«生成并自用或供他人»] }] (sources := [45417])
    (needs := ["欧盟人工智能法第3条"])

-- 披露 · 欧盟附加条文适用且生成处理构成所定义深度伪造且属于部署者时，用户应披露人工生成或操纵
def paragraph_45952 : Clause :=
  clause 45952 "10.7(2)" "f8a376998da147c7" [
    express .user .duty .provider [.«披露人工生成或操纵»]
      { required := [.«欧盟附加条文适用», .«生成处理构成所定义深度伪造», .«属于部署者»] }] (sources := [45417])
    (needs := ["欧盟人工智能法第50条"])

-- 时间 · 欧盟部署者须披露时，用户应至迟首次交互或接触时清晰可辨披露
def paragraph_46496 : Clause :=
  clause 46496 "10.7(3)" "f3017744f3b45cd6" [
    express .user .duty .provider [.«至迟首次交互或接触时清晰可辨披露»] { required := [.«欧盟部署者须披露»] },
    express .user .permission .provider [.«以不妨碍欣赏方式披露»]
      { required := [.«欧盟部署者须披露», .«明显艺术创意讽刺虚构等»] },
    express .user .ban .provider [.«省略披露»] { required := [.«欧盟部署者须披露»] }] (sources := [45952])

-- 替代 · 欧盟部署者须披露时，用户不得以平台标识替代自己披露
def paragraph_46943 : Clause :=
  clause 46943 "10.7(4)" "2b42a6da1ba72542" [
    express .user .ban .provider [.«以平台标识替代自己披露»] { required := [.«欧盟部署者须披露»] },
    express .user .duty .provider [.«用产品披露标识功能»]
      { required := [.«欧盟部署者须披露», .«平台提供功能»] }] (sources := [45952])

-- 区域 · 韩国附加条文入口
def paragraph_47240 : Clause :=
  clause 47240 "10.8" "c85c812f98a93ff4" [] (reason := "韩国附加条文入口")

-- 范围 · 在韩国设立或在韩国生成内容或在韩国传播内容时，双方对应的效果为第十章第八节追加适用
def paragraph_47312 : Clause :=
  clause 47312 "10.8@47312" "85656c4ea51f6798" [
    express .parties .effect .provider [.«第十章第八节追加适用»]
      { alternatives := [.«在韩国设立», .«在韩国生成内容», .«在韩国传播内容»] }] (sources := [47240])

-- 经营 · 韩国附加条文适用且借此向韩国用户提供产品服务时，用户应独立预告标识披露不因平台已做免除
def paragraph_47488 : Clause :=
  clause 47488 "10.8(1)" "c55d4176a31491b5" [
    express .user .duty .provider [.«独立预告标识披露不因平台已做免除»]
      { required := [.«韩国附加条文适用», .«借此向韩国用户提供产品服务»] }] (sources := [47312])
    (needs := ["韩国人工智能框架法第31条"])

-- 可辨 · 韩国附加条文适用且生成处理深度伪造或难辨虚拟内容时，用户应确保清楚标明披露人工生成
def paragraph_48246 : Clause :=
  clause 48246 "10.8(2)" "7d790ab404ed4839" [
    express .user .duty .provider [.«确保清楚标明披露人工生成»]
      { required := [.«韩国附加条文适用», .«生成处理深度伪造或难辨虚拟内容»] }] (sources := [47312])
    (needs := ["韩国科技信息通信部指引"])

-- 限制 · 韩国附加条文适用时，双方对应的效果为标识披露不能免除以下禁止
def paragraph_48717 : Clause :=
  clause 48717 "10.8(3)" "b0f2096f290bdddc" [
    express .parties .effect .provider [.«标识披露不能免除以下禁止»]
      { required := [.«韩国附加条文适用»] }] (sources := [47312])

-- 禁止 · 韩国附加条文适用时，用户不得制作散布持有购买存储观看性剥削伪造影音
def paragraph_48947 : Clause :=
  clause 48947 "10.8(3).(a)" "37e0ee6abdbcc4c6" [
    express .user .ban .provider [.«制作散布持有购买存储观看性剥削伪造影音»]
      { required := [.«韩国附加条文适用»] }] (sources := [48717])
    (needs := ["文列韩国特别法第14条之二"])

-- 选举 · 韩国附加条文适用且选前九十日内时，用户不得竞选目的制编发放映张贴深度伪造
def paragraph_49202 : Clause :=
  clause 49202 "10.8(3).(b)" "18df2a1843976ffc" [
    express .user .ban .provider [.«竞选目的制编发放映张贴深度伪造»] { required := [.«韩国附加条文适用», .«选前九十日内»] },
    express .user .duty .provider [.«标明生成或虚拟选举信息»]
      { required := [.«韩国附加条文适用», .«虚拟或人工生成选举信息»],
        excluded := [.«选前九十日内»] }] (sources := [48717])
    (needs := ["文列韩国选举法第82条之八"])

-- 独立 · 韩国附加条文适用且违反第十章第八节第三项时，用户可能单独承担刑事责任
def paragraph_49520 : Clause :=
  clause 49520 "10.8(4)" "c766c72664edc1f7" [
    express .user .possibility .provider [.«单独承担刑事责任»]
      { required := [.«韩国附加条文适用», .«违反第十章第八节第三项»] },
    express .user .liability .provider [.«独担责任并依第十章第六节赔偿»]
      { required := [.«韩国附加条文适用», .«违反第十章第八节第三项», .«导致投诉诉讼索赔或处罚调查»] }] (sources := [47312])

-- 外部 · 平台可能包含或链接第三方产品
def paragraph_49890 : Clause :=
  clause 49890 "11.1" "989654992ce92ce6" [
    express .provider .possibility .user [.«包含或链接第三方产品»],
    express .user .duty .provider [.«自评匹配自行决定接受第三方协议规则隐私»] { required := [.«获取使用第三方产品»] }]

-- 区分 · 排除另有明文时，双方对应的效果为本协议及产品规则不适用第三方产品
def paragraph_50468 : Clause :=
  clause 50468 "11.2" "2100ff11c00f1b62" [
    express .parties .effect .provider [.«本协议及产品规则不适用第三方产品»] { excluded := [.«另有明文»] },
    express .user .duty .external [.«自行解决承担争议损失责任数据风险等»] { required := [.«获取使用第三方产品»] }]

-- 免责 · 法律允许时，平台声明免于承担第三方可用稳定安全合法持续功能及结果担保
def paragraph_50858 : Clause :=
  clause 50858 "11.3" "dbec9f5d9ebe73c8" [
    express .provider .disclaimer .user [.«第三方可用稳定安全合法持续功能及结果担保»] { required := [.«法律允许»] },
    express .provider .disclaimer .user [.«接口规则权限数据中断下架不可达或第三方违约等损失责任»] { required := [.«法律允许»] }]

-- 现状 · 平台对应的效果为服务输出依法按现状可用含瑕疵提供
def paragraph_51426 : Clause :=
  clause 51426 "12.1" "86626a008a929c77" [
    express .provider .effect .user [.«服务输出依法按现状可用含瑕疵提供»],
    express .provider .disclaimer .user [.«明示默示品质性能适用性等担保»] { required := [.«法律允许»] }]

-- 信息 · 法律允许时，平台声明免于承担信息效力准确当前性及标的无侵权等担保
def paragraph_51944 : Clause :=
  clause 51944 "12.2" "886ee0054906a93d" [
    express .provider .disclaimer .user [.«信息效力准确当前性及标的无侵权等担保»] { required := [.«法律允许»] },
    express .provider .noDuty .user [.«独力取得外站商品信息第三方许可»] { required := [.«法律允许»] },
    express .provider .disclaimer .user [.«侵害该等第三方权利损失», .«产品服务输出与本地软件无误连续兼容等担保»]
      { required := [.«法律允许»] },
    express .parties .effect .provider [.«输出提及不代表认可合作»]]

-- 插件 · 平台可能提供自有或外部智能工具
def paragraph_53317 : Clause :=
  clause 53317 "12.3" "c3132a495610900e" [
    express .provider .possibility .user [.«提供自有或外部智能工具»],
    express .user .liability .provider [.«自选自负全部后果及行动法律责任»] { required := [.«使用技能»] },
    express .provider .disclaimer .user [.«任何技能准确可靠安全合法适用担保及使用损失»] { required := [.«法律允许»] }]

-- 下载 · 下载或获取材料时，用户承担的责任为自担获取资料风险及双方系统和数据损失
def paragraph_54178 : Clause :=
  clause 54178 "12.4" "955f328d5a4bbb6e" [
    express .user .liability .provider [.«自担获取资料风险及双方系统和数据损失»] { required := [.«下载或获取材料»] },
    express .parties .effect .provider [.«口头书面建议不增加未明示担保»]]

-- 赔偿 · 访问使用含提交发布展示引致损失请求或违反包括第十二条第六款在内保证陈述或条款时，用户应赔偿并使平台关联方人员免损含全额法律费用
def paragraph_54733 : Clause :=
  clause 54733 "12.5" "dc647852269b0f19" [
    express .user .duty .provider [.«赔偿并使平台关联方人员免损含全额法律费用»]
      { alternatives := [.«访问使用含提交发布展示引致损失请求», .«违反包括第十二条第六款在内保证陈述或条款»] }]

-- 第三人 · 第三方就内容信息主张时，用户应赔偿使平台关联方人员免损含全部法律费用
def paragraph_55659 : Clause :=
  clause 55659 "12.6" "93023c7fc34d2d10" [
    express .user .duty .provider [.«赔偿使平台关联方人员免损含全部法律费用»] { required := [.«第三方就内容信息主张»] },
    express .provider .disclaimer .user [.«他人发布材料»],
    express .user .liability .provider [.«他人材料全部损害风险»],
    express .provider .power .user [.«自费接管独占抗辩»] { required := [.«用户应赔事项»] },
    express .user .duty .provider [.«配合主张可用抗辩»] { required := [.«平台接管抗辩»] }]

-- 免责 · 以下损害含直接、间接、惩罚性、利润、营业及信息损失等
def paragraph_56609 : Clause :=
  clause 56609 "12.7" "0581c234f3f41a97" [
    express .provider .disclaimer .user [.«所列各类损害»] { alternatives := [.«使用服务产品», .«无法使用服务产品»] },
    express .provider .disclaimer .user [.«所列各类损害»] { required := [.«用户或第三方提供商品样本数据服务缺陷»] },
    express .provider .disclaimer .user [.«所列各类损害»]
      { alternatives := [.«侵犯第三方权利», .«相关权利主张或抗辩赔偿请求»] },
    express .provider .disclaimer .user [.«所列各类损害»] { required := [.«第三方擅访数据隐私»] },
    express .provider .disclaimer .user [.«所列各类损害»] { required := [.«用户言行»] },
    express .provider .disclaimer .user [.«所列各类损害»] { required := [.«其他产品服务相关事含过失»] }]

-- 上限 · 访问使用索赔时，平台对应的效果为以本自然年所付访问使用费与适用法最高允许额较高者限制每用户年度总责
def paragraph_57750 : Clause :=
  clause 57750 "12.8" "af034e40e42942ab" [
    express .provider .effect .user [.«以本自然年所付访问使用费与适用法最高允许额较高者限制每用户年度总责»]
      { required := [.«访问使用索赔»] },
    express .parties .priority .provider [.«尽管前述仍适用年度上限»]
      { required := [.«访问使用索赔»] }
      (takesPriority := ["海外使用条款第十二章前述约定"])]
    (needs := ["海外使用条款第十二章前述约定"])

-- 费用 · 双方对应的效果为第一比较项为本自然年实付访问使用费
def paragraph_58078 : Clause :=
  clause 58078 "12.8.(a)" "e47db51608cd8502" [
    express .parties .effect .provider [.«第一比较项为本自然年实付访问使用费»]] (sources := [57750])

-- 期限 · 双方对应的效果为第二比较项为适用法最高允许额
def paragraph_58216 : Clause :=
  clause 58216 "12.8.(b)" "f5a8207521c83b98" [
    express .parties .effect .provider [.«第二比较项为适用法最高允许额»],
    express .user .duty .provider [.«证明实际损害», .«诉因起一年内或适用法较长期限内提出»]
      { required := [.«使用索赔»] }] (sources := [57750])

-- 法限 · 平台对应的效果为限免责限法律最大许可无论已知应知损失风险
def paragraph_58580 : Clause :=
  clause 58580 "12.9" "e628068609d1b11a" [
    express .provider .effect .user [.«限免责限法律最大许可无论已知应知损失风险»]]

-- 停运 · 下列原因导致服务系统不可用不便或故障时免赔
def paragraph_58852 : Clause :=
  clause 58852 "13.1" "c146bdaa27d4ecf0" [] (reason := "下列原因导致服务系统不可用不便或故障时免赔")

-- 维护 · 维护停机致障时，平台声明免于承担服务系统不可用等损失
def paragraph_59074 : Clause :=
  clause 59074 "13.1.(i)" "f8f7fd8b32aec7a5" [
    express .provider .disclaimer .user [.«服务系统不可用等损失»]
      { required := [.«维护停机致障»] }] (sources := [58852])

-- 通讯 · 通信终端设备故障致无法传输时，平台声明免于承担服务系统不可用等损失
def paragraph_59112 : Clause :=
  clause 59112 "13.1.(ii)" "85beac7dc4ada585" [
    express .provider .disclaimer .user [.«服务系统不可用等损失»]
      { required := [.«通信终端设备故障致无法传输»] }] (sources := [58852])

-- 不可抗 · 天灾战乱罢工政府司法行动第三人不履行等不可抗力致系统失效时，平台声明免于承担服务系统不可用等损失
def paragraph_59221 : Clause :=
  clause 59221 "13.1.(iii)" "e766b30312a3d150" [
    express .provider .disclaimer .user [.«服务系统不可用等损失»]
      { required := [.«天灾战乱罢工政府司法行动第三人不履行等不可抗力致系统失效»] }] (sources := [58852])

-- 控制 · 超合理控制攻击电信升级第三方疫情等致暂停本地访问同步迟延或故障时，平台声明免于承担服务系统不可用等损失
def paragraph_59675 : Clause :=
  clause 59675 "13.1.(iv)" "812049a05fe75993" [
    express .provider .disclaimer .user [.«服务系统不可用等损失»]
      { required := [.«超合理控制攻击电信升级第三方疫情等致暂停本地访问同步迟延或故障»] }] (sources := [58852])

-- 知产 · 双方对应的效果为产品及内容有受保护商业秘密与知识产权
def paragraph_60363 : Clause :=
  clause 60363 "14.1" "43d88c0b980e98fc" [
    express .parties .effect .provider [.«产品及内容有受保护商业秘密与知识产权»]]

-- 标识 · 双方对应的效果为Accio标识受版权商标等保护
def paragraph_60526 : Clause :=
  clause 60526 "14.2" "c475958033c486e6" [
    express .parties .effect .provider [.«Accio标识受版权商标等保护»],
    express .user .ban .provider [.«复制修改使用发布所列标识»] { excluded := [.«获得授权»] }]

-- 法律 · 两种解释均要求书面，按发送方式列举或连同地址栏阅读
def paragraph_60871 : Clause :=
  clause 60871 "15.1.1" "7cc49ca2a943d8df" [
    express .user .duty .provider [.«书面面交快递或挂号寄指定法务地址»]
      { required := [.«向平台法律通知»] } (reading := .listedMethods),
    express .user .duty .provider [.«书面经列明实体或电邮地址送达»]
      { required := [.«向平台法律通知»] } (reading := .listedAddresses)]

-- 名称 · 双方对应的效果为收件主体Accio全球科技
def paragraph_61046 : Clause :=
  clause 61046 "15.1.1@61046" "84179d80050dba05" [
    express .parties .effect .provider [.«收件主体Accio全球科技»]] (sources := [60871])

-- 实址 · 双方对应的效果为实体通知地址在香港铜锣湾
def paragraph_61086 : Clause :=
  clause 61086 "15.1.1@61086" "bdfab309685aea63" [
    express .parties .effect .provider [.«实体通知地址在香港铜锣湾»]] (sources := [60871])

-- 邮箱 · 该栏列电邮，但句首未列电子方式
def paragraph_61178 : Clause :=
  clause 61178 "15.1.1@61178" "5f91f721a728caa5" [
    express .parties .effect .provider [.«法律通知段列客户邮箱»]] (sources := [60871])

-- 收件 · 双方对应的效果为指定法务部收件
def paragraph_61224 : Clause :=
  clause 61224 "15.1.1@61224" "98a794410d1eca7f" [
    express .parties .effect .provider [.«指定法务部收件»]] (sources := [60871])

-- 生效 · 依指定实体方式收到时，双方对应的效果为对平台通知生效
def paragraph_61253 : Clause :=
  clause 61253 "15.1.1@61253" "992646c49c9d68b2" [
    express .parties .effect .provider [.«对平台通知生效»]
      { required := [.«依指定实体方式收到»] } (reading := .listedMethods),
    express .parties .effect .provider [.«对平台通知生效»]
      { alternatives := [.«依指定实体方式收到», .«依所列电邮收到书面通知»] } (reading := .listedAddresses)] (sources := [60871])

-- 通知 · 面交或按最后地址快递挂号传真电邮或免费公开区域公告时，双方对应的效果为对用户通知生效
def paragraph_61347 : Clause :=
  clause 61347 "15.1.2" "e7cc402c24cedd08" [
    express .parties .effect .provider [.«对用户通知生效»]
      { alternatives := [.«面交或按最后地址快递挂号传真电邮», .«免费公开区域公告»] },
    express .user .effect .provider [.«视为收到通知»] { required := [.«平台能证明向该用户发出实体或电子沟通»] },
    express .user .effect .provider [.«视为收到通知»] { required := [.«免费公开区域公告»] }]

-- 书面 · 用户对应的效果为同意电子协议通知要求披露等满足书面要求
def paragraph_62029 : Clause :=
  clause 62029 "15.1.3" "cad62f01e3a9ee61" [
    express .user .effect .provider [.«同意电子协议通知要求披露等满足书面要求»]]

-- 监测 · 平台对应的效果为自动结合人工监测用户发布
def paragraph_62243 : Clause :=
  clause 62243 "15.1.4" "acb53fa2d5b8c2e1" [
    express .provider .effect .user [.«自动结合人工监测用户发布»],
    express .provider .duty .user [.«移除产品内容»] { required := [.«非法内容»] }]

-- 暂停 · 违反Accio规则时，平台有权暂停服务
def paragraph_62399 : Clause :=
  clause 62399 "15.1.5" "80c83d95be42b13f" [
    express .provider .power .user [.«暂停服务»] { required := [.«违反Accio规则»] }] (needs := ["Accio规则"])

-- 量 · 决定是否依第十五章暂停服务时，平台应考虑特定时期明显违法内容或通知无据投诉量
def paragraph_62587 : Clause :=
  clause 62587 "15.1.5.(i)" "b53a6d70dec35cd9" [
    express .provider .duty .user [.«考虑特定时期明显违法内容或通知无据投诉量»]
      { required := [.«决定是否依第十五章暂停服务»] }] (sources := [62399])

-- 比 · 决定是否依第十五章暂停服务时，平台应考虑同期该项相对总量比例
def paragraph_62736 : Clause :=
  clause 62736 "15.1.5.(ii)" "b082f565a9a633a7" [
    express .provider .duty .user [.«考虑同期该项相对总量比例»]
      { required := [.«决定是否依第十五章暂停服务»] }] (sources := [62399])

-- 程度 · 决定是否依第十五章暂停服务时，平台应考虑内容性质后果等滥用严重度
def paragraph_62916 : Clause :=
  clause 62916 "15.1.5.(iii)" "629c6d98fad1c0a6" [
    express .provider .duty .user [.«考虑内容性质后果等滥用严重度»]
      { required := [.«决定是否依第十五章暂停服务»] }] (sources := [62399])

-- 意图 · 决定是否依第十五章暂停服务且意图证据充分时，平台应考虑用户明显意图
def paragraph_63040 : Clause :=
  clause 63040 "15.1.5.(iv)" "7e943aa41a57723f" [
    express .provider .duty .user [.«考虑用户明显意图»]
      { required := [.«决定是否依第十五章暂停服务», .«意图证据充分»] }] (sources := [62399])

-- 举报 · 认为特定信息违法时，用户可联络客服
def paragraph_63139 : Clause :=
  clause 63139 "15.2.1" "6f8c95d54e3a80fe" [
    express .user .permission .provider [.«联络客服»] { required := [.«认为特定信息违法»] }]

-- 理由 · 提交违法内容通知时，用户应充分说明违法理由
def paragraph_63332 : Clause :=
  clause 63332 "15.2.1.(a)" "f148e57350a37a27" [
    express .user .duty .provider [.«充分说明违法理由»] { required := [.«提交违法内容通知»] }] (sources := [63139])

-- 定位 · 提交违法内容通知时，用户应给出精确电子位置及必要辅助标识
def paragraph_63458 : Clause :=
  clause 63458 "15.2.1.(b)" "f67e2489ad6eb505" [
    express .user .duty .provider [.«给出精确电子位置及必要辅助标识»]
      { required := [.«提交违法内容通知»] }] (sources := [63139])

-- 声明 · 提交违法内容通知时，用户应确认善意相信指称信息准确完整
def paragraph_63664 : Clause :=
  clause 63664 "15.2.1.(c)" "dcd8a3857f4d7b11" [
    express .user .duty .provider [.«确认善意相信指称信息准确完整»]
      { required := [.«提交违法内容通知»] }] (sources := [63139])

-- 回应 · 通知含电子联系方式时，平台应确认收件
def paragraph_63795 : Clause :=
  clause 63795 "15.2.2" "3cf03cd22a1819b7" [
    express .provider .duty .user [.«确认收件»] { required := [.«通知含电子联系方式»] },
    express .provider .duty .user [.«告知决定和可能救济»] { required := [.«已审通知»] }]

-- 投诉 · 已提通知且获告决定后六个月内时，用户可经指定邮箱投诉
def paragraph_64137 : Clause :=
  clause 64137 "15.2.3" "75e468c92a0b3ba9" [
    express .user .permission .provider [.«经指定邮箱投诉»] { required := [.«已提通知», .«获告决定后六个月内»] },
    express .provider .duty .user [.«告知投诉决定和庭外等救济»] { required := [.«已投诉»] },
    express .provider .power .user [.«暂停受理通知投诉»] { required := [.«频繁明显无据投诉或通知», .«事先警告»] }]

-- 庭外 · 已提通知或已投诉时，用户可选择认证庭外机构解决有关决定争议
def paragraph_65011 : Clause :=
  clause 65011 "15.2.4" "83ad0507df133526" [
    express .user .permission .provider [.«选择认证庭外机构解决有关决定争议»] { alternatives := [.«已提通知», .«已投诉»] },
    express .parties .duty .provider [.«善意参与解决»] { required := [.«已选认证庭外机构»] }]

-- 仲裁 · 第十六条定义争议时，双方应仲裁解决争议
def paragraph_65458 : Clause :=
  clause 65458 "16.1" "1fbdab201ec14d5a" [
    express .parties .duty .provider [.«仲裁解决争议»] { required := [.«第十六条定义争议»] }]

-- 合同 · 本条款相关含成立解释效力履行违约终止时，双方对应的效果为属第十六条争议
def paragraph_65540 : Clause :=
  clause 65540 "16.1.(i)" "74196397caeb96e8" [
    express .parties .effect .provider [.«属第十六条争议»]
      { required := [.«本条款相关含成立解释效力履行违约终止»] }] (sources := [65458])

-- 使用 · 关于使用产品时，双方对应的效果为属第十六条争议
def paragraph_65681 : Clause :=
  clause 65681 "16.1.(ii)" "d6bb341c3d260444" [
    express .parties .effect .provider [.«属第十六条争议»]
      { required := [.«关于使用产品»] }] (sources := [65458])

-- 非约 · 涉条款使用或适用法的非合同义务时，双方对应的效果为属第十六条争议
def paragraph_65728 : Clause :=
  clause 65728 "16.1.(iii)" "a03440f50dffb94c" [
    express .parties .effect .provider [.«属第十六条争议»]
      { required := [.«涉条款使用或适用法的非合同义务»] }] (sources := [65458])

-- 管辖 · 仲裁约定存在效力范围适用或管辖可受理性争议时，双方对应的效果为属第十六条争议
def paragraph_65901 : Clause :=
  clause 65901 "16.1.(iv)" "45f7404f42a8f96c" [
    express .parties .effect .provider [.«属第十六条争议»] { required := [.«仲裁约定存在效力范围适用或管辖可受理性争议»] },
    express .parties .effect .provider [.«仲裁为唯一救济»]
      { required := [.«第十六条定义争议»] }] (sources := [65458])

-- 前置 · 第十六条定义争议时，双方应先尝试协商
def paragraph_66253 : Clause :=
  clause 66253 "16.2" "310a2191bed69914" [
    express .parties .duty .provider [.«先尝试协商»] { required := [.«第十六条定义争议»] },
    express .parties .duty .provider [.«提交HKIAC依提交时规则香港为仲裁地英语终局仲裁»]
      { required := [.«第十六条定义争议», .«依十五条送达书面争议通知后三十天未解»] },
    express .parties .effect .provider [.«独任仲裁»]
      { required := [.«依本条仲裁»],
        excluded := [.«争议额超过一百万美元»] },
    express .parties .effect .provider [.«三名仲裁员»] { required := [.«依本条仲裁», .«争议额超过一百万美元»] },
    express .parties .effect .provider [.«仲裁员费用开支按附表三»]
      { required := [.«依本条仲裁»] }] (sources := [65458])
    (needs := ["HKIAC机构仲裁规则"])

-- 保密 · 依本条仲裁，排除法律要求或各方事先书面同意时，双方不得披露仲裁存在内容结果
def paragraph_67185 : Clause :=
  clause 67185 "16.3" "a16ef71b9017f54d" [
    express .parties .ban .provider [.«披露仲裁存在内容结果»]
      { required := [.«依本条仲裁»],
        excluded := [.«法律要求», .«各方事先书面同意»] },
    express .external .ban .provider [.«披露仲裁存在内容结果»]
      { required := [.«依本条仲裁», .«仲裁员»],
        excluded := [.«法律要求», .«各方事先书面同意»] },
    express .parties .permission .provider [.«向有管辖权法院申请执行»] { required := [.«本条仲裁裁决»] },
    express .parties .priority .provider [.«本条仲裁协议适用香港法»]
      (takesPriority := ["Accio使用条款第16条第3项"])] (sources := [65458])
    (needs := ["Accio使用条款第16条第3项"])

-- 个别 · 第十六条定义争议时，双方应仅以个人身份提交
def paragraph_67670 : Clause :=
  clause 67670 "16.4" "cb6f82b9eb75ee36" [
    express .parties .duty .provider [.«仅以个人身份提交»] { required := [.«第十六条定义争议»] },
    express .parties .ban .provider [.«作为代表原告或集体成员集体共同仲裁»]
      { required := [.«第十六条定义争议»] }] (sources := [65458])

-- 完整 · 双方对应的效果为构成完整约定替代同事项先前口头书面约定并受附加协议制约
def paragraph_67859 : Clause :=
  clause 67859 "17.1" "5d0e171ab01ac135" [
    express .parties .effect .provider [.«构成完整约定替代同事项先前口头书面约定并受附加协议制约»]] (needs := ["附加协议"])

-- 关系 · 双方对应的效果为独立缔约不成立代理合伙合资雇佣特许
def paragraph_68122 : Clause :=
  clause 68122 "17.2" "4ff6158e7ecd52dc" [
    express .parties .effect .provider [.«独立缔约不成立代理合伙合资雇佣特许»]]

-- 分割 · 条款被认定无效或不可执行时，双方对应的效果为删除该项其余继续有效执行
def paragraph_68307 : Clause :=
  clause 68307 "17.3" "4bff39f3fb34c509" [
    express .parties .effect .provider [.«删除该项其余继续有效执行»] { required := [.«条款被认定无效或不可执行»] }]

-- 标题 · 双方对应的效果为标题仅参考不界定解释范围
def paragraph_68480 : Clause :=
  clause 68480 "17.4" "a051321c52840d6f" [
    express .parties .effect .provider [.«标题仅参考不界定解释范围»]]

-- 弃权 · 平台对应的效果为未行权或未追究不构成放弃及于后续类似违约
def paragraph_68614 : Clause :=
  clause 68614 "17.5" "1dd1ca5870dff26e" [
    express .provider .effect .user [.«未行权或未追究不构成放弃及于后续类似违约»]]

-- 转让 · 平台有权转让全部权利利益义务给任何人
def paragraph_68853 : Clause :=
  clause 68853 "17.6" "6d68123ecf9e3111" [
    express .provider .power .user [.«转让全部权利利益义务给任何人»],
    express .user .ban .provider [.«全部或部分转让协议»]]

-- 法律 · 双方对应的效果为签署履行解释争议解决适用香港法
def paragraph_69140 : Clause :=
  clause 69140 "17.7" "91d0e211f7cb431c" [
    express .parties .effect .provider [.«签署履行解释争议解决适用香港法»]]

-- 反馈 · 用户可经指定邮箱提意见与问题
def paragraph_69282 : Clause :=
  clause 69282 "17.8" "1788a1a8e617adc2" [
    express .user .permission .provider [.«经指定邮箱提意见与问题»]]

-- 平台 · 双方对应的效果为Accio定义为提供产品的平台
def paragraph_69455 : Clause :=
  clause 69455 "@69455" "c54632c37b974b23" [
    express .parties .effect .provider [.«Accio定义为提供产品的平台»]]

-- 产品 · 双方对应的效果为含网站应用桌面及未来形态
def paragraph_69509 : Clause :=
  clause 69509 "@69509" "a01d0a9c3dc8f764" [
    express .parties .effect .provider [.«含网站应用桌面及未来形态»]]

-- 提供 · 双方对应的效果为服务提供者Accio全球科技
def paragraph_69694 : Clause :=
  clause 69694 "@69694" "7ade6fa8ce036409" [
    express .parties .effect .provider [.«服务提供者Accio全球科技»]]

-- 服务 · 双方对应的效果为产品内或经产品提供全部功能与服务
def paragraph_69752 : Clause :=
  clause 69752 "@69752" "a19d3b2465d06b2e" [
    express .parties .effect .provider [.«产品内或经产品提供全部功能与服务»]]

-- 关联 · 双方对应的效果为直接间接联系且控制共同控制或重大影响构成关联公司
def paragraph_69834 : Clause :=
  clause 69834 "@69834" "f8bf60abf0d471e9" [
    express .parties .effect .provider [.«直接间接联系且控制共同控制或重大影响构成关联公司»]]

-- 地域 · 双方对应的效果为中国境内限关税制度适用区域排除港澳台
def paragraph_70086 : Clause :=
  clause 70086 "@70086" "39c7a01f881123a0" [
    express .parties .effect .provider [.«中国境内限关税制度适用区域排除港澳台»]]

def agreement : Agreement where
  version := "alibaba-accio-terms-us-d2ee8e4b106c2a3d"
  operator := "ACCIO GLOBAL TECHNOLOGY PTE. LTD."
  clauses := [
    paragraph_31, paragraph_121, paragraph_521, paragraph_889,
    paragraph_1216, paragraph_1976, paragraph_2058, paragraph_2238,
    paragraph_2454, paragraph_2915, paragraph_3524, paragraph_3781,
    paragraph_4209, paragraph_4307, paragraph_4567, paragraph_4785,
    paragraph_4993, paragraph_5092, paragraph_5726, paragraph_6086,
    paragraph_6271, paragraph_6706, paragraph_6995, paragraph_7989,
    paragraph_8105, paragraph_8148, paragraph_8231, paragraph_8319,
    paragraph_8399, paragraph_8492, paragraph_8589, paragraph_8739,
    paragraph_8924, paragraph_8966, paragraph_9244, paragraph_9456,
    paragraph_9768, paragraph_10160, paragraph_10180, paragraph_10461,
    paragraph_10687, paragraph_11043, paragraph_11122, paragraph_11244,
    paragraph_11436, paragraph_11934, paragraph_12133, paragraph_12828,
    paragraph_13035, paragraph_15115, paragraph_15477, paragraph_16653,
    paragraph_16937, paragraph_16983, paragraph_17317, paragraph_17643,
    paragraph_17821, paragraph_18267, paragraph_18628, paragraph_19131,
    paragraph_19293, paragraph_20101, paragraph_20353, paragraph_21217,
    paragraph_22102, paragraph_22423, paragraph_23090, paragraph_23261,
    paragraph_24081, paragraph_24133, paragraph_24273, paragraph_24352,
    paragraph_24678, paragraph_24806, paragraph_25031, paragraph_25266,
    paragraph_25466, paragraph_25585, paragraph_25746, paragraph_26006,
    paragraph_26234, paragraph_26288, paragraph_26450, paragraph_26687,
    paragraph_27007, paragraph_27165, paragraph_28144, paragraph_30225,
    paragraph_30799, paragraph_31429, paragraph_31617, paragraph_31860,
    paragraph_31915, paragraph_32389, paragraph_32618, paragraph_32815,
    paragraph_32978, paragraph_33296, paragraph_33867, paragraph_34632,
    paragraph_34830, paragraph_34880, paragraph_34915, paragraph_34973,
    paragraph_35012, paragraph_35100, paragraph_35166, paragraph_35408,
    paragraph_35670, paragraph_35800, paragraph_35962, paragraph_36117,
    paragraph_36267, paragraph_36393, paragraph_37271, paragraph_37791,
    paragraph_38225, paragraph_38752, paragraph_39020, paragraph_39436,
    paragraph_41511, paragraph_42101, paragraph_42734, paragraph_43325,
    paragraph_43970, paragraph_44049, paragraph_44380, paragraph_44714,
    paragraph_45333, paragraph_45417, paragraph_45540, paragraph_45952,
    paragraph_46496, paragraph_46943, paragraph_47240, paragraph_47312,
    paragraph_47488, paragraph_48246, paragraph_48717, paragraph_48947,
    paragraph_49202, paragraph_49520, paragraph_49890, paragraph_50468,
    paragraph_50858, paragraph_51426, paragraph_51944, paragraph_53317,
    paragraph_54178, paragraph_54733, paragraph_55659, paragraph_56609,
    paragraph_57750, paragraph_58078, paragraph_58216, paragraph_58580,
    paragraph_58852, paragraph_59074, paragraph_59112, paragraph_59221,
    paragraph_59675, paragraph_60363, paragraph_60526, paragraph_60871,
    paragraph_61046, paragraph_61086, paragraph_61178, paragraph_61224,
    paragraph_61253, paragraph_61347, paragraph_62029, paragraph_62243,
    paragraph_62399, paragraph_62587, paragraph_62736, paragraph_62916,
    paragraph_63040, paragraph_63139, paragraph_63332, paragraph_63458,
    paragraph_63664, paragraph_63795, paragraph_64137, paragraph_65011,
    paragraph_65458, paragraph_65540, paragraph_65681, paragraph_65728,
    paragraph_65901, paragraph_66253, paragraph_67185, paragraph_67670,
    paragraph_67859, paragraph_68122, paragraph_68307, paragraph_68480,
    paragraph_68614, paragraph_68853, paragraph_69140, paragraph_69282,
    paragraph_69455, paragraph_69509, paragraph_69694, paragraph_69752,
    paragraph_69834, paragraph_70086]

end Lean4Terms.Corporations.Alibaba.Accio.US.Terms.Effective20260720Hd2ee8e4b
