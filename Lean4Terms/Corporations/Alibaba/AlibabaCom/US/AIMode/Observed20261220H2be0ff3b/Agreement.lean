import Lean4Terms.Domains.Terms.Agreement

namespace Lean4Terms.Corporations.Alibaba.AlibabaCom.US.AIMode.Observed20261220H2be0ff3b

open Lean4Terms.Agreements

-- 阅读 · 用户被建议仔细阅读条款
def paragraph_44 : Clause :=
  clause 44 "@44" "a2fa2e5b7ee45e4f" [
    express .user .advice .provider [.«仔细阅读条款»]] (needs := ["中文AI模式条款@AIM"])

-- 范围 · 双方对应的效果为网站为国际站AI模式网页移动端、与第二条所定主体缔结约束性协议
def paragraph_106 : Clause :=
  clause 106 "@106" "509e64ffabb87817" [
    express .parties .effect .provider [.«网站为国际站AI模式网页移动端», .«与第二条所定主体缔结约束性协议»]]

-- 并入 · 双方对应的效果为服务受国际站使用条款本文及其他规则约束
def paragraph_721 : Clause :=
  clause 721 "1.1" "4e6f3b1f06ba92a7" [
    express .parties .effect .provider [.«服务受国际站使用条款本文及其他规则约束»],
    express .user .effect .provider [.«接受条款并受约束»] { required := [.«访问并使用网站和服务»] },
    express .user .ban .provider [.«访问使用网站服务»] { required := [.«不接受全部条款»] },
    express .user .permission .provider [.«用国际站凭据注册并关联Accio»]
      { required := [.«遵守授权协议»] }]
    (needs := ["国际站使用条款@AIU", "用户授权协议@AIA", "其他网站规则"])

-- 资格 · 下列任一情形排除接受与使用
def paragraph_1704 : Clause :=
  clause 1704 "1.2" "0506dc2d69e607f0" [] (reason := "下列任一情形排除接受与使用")

-- 年龄 · 未达订约法龄时，用户不得访问使用网站服务、接受条款
def paragraph_1792 : Clause :=
  clause 1792 "1.2.(a)" "e141a924303da199" [
    express .user .ban .provider [.«访问使用网站服务», .«接受条款»]
      { required := [.«未达订约法龄»] }] (sources := [1704])

-- 法限 · 香港居住地访问地等法律不许接收服务时，用户不得访问使用网站服务、接受条款
def paragraph_1978 : Clause :=
  clause 1978 "1.2.(b)" "38fb6afa0f315468" [
    express .user .ban .provider [.«访问使用网站服务», .«接受条款»]
      { required := [.«香港居住地访问地等法律不许接收服务»] }] (sources := [1704])

-- 身份 · 排除企业或专业身份时，用户不得访问使用网站服务、接受条款
def paragraph_2202 : Clause :=
  clause 2202 "1.2.(c)" "0d253bf9f3aee937" [
    express .user .ban .provider [.«访问使用网站服务», .«接受条款»] { excluded := [.«企业或专业身份»] },
    express .user .effect .provider [.«知悉不面向个人消费者»]] (sources := [1704])

-- 修订 · 平台有权随时在站公示修订条款
def paragraph_2359 : Clause :=
  clause 2359 "1.3" "58bfdc9d9dfe3bbd" [
    express .provider .power .user [.«随时在站公示修订条款»],
    express .provider .duty .user [.«在站公布通知»] { required := [.«重大变更»] },
    express .user .effect .provider [.«同意修订适用»] { required := [.«继续访问或使用»] }]

-- 译文 · 平台提供译文时，双方适用顺序为使用访问以英文为准
def paragraph_2705 : Clause :=
  clause 2705 "1.4" "8b5adc51b2aea8c8" [
    express .parties .priority .provider [.«使用访问以英文为准»]
      { required := [.«平台提供译文»] }
      (takesPriority := ["英文使用条款"])]
    (needs := ["英文使用条款"])

-- 补充 · 用户可能需与平台或关联方另签线上线下协议
def paragraph_2974 : Clause :=
  clause 2974 "1.5" "2cf7a016829e0e1b" [
    express .user .possibility .provider [.«需与平台或关联方另签线上线下协议»],
    express .parties .priority .provider [.«仅有关服务功能优先附加协议»]
      { required := [.«附加协议与条款冲突»] }
      (takesPriority := ["冲突服务的附加协议"])]
    (needs := ["冲突服务的附加协议"])

-- 修改 · 排除授权人员书面修改时，双方不得其他方式更改条款
def paragraph_3407 : Clause :=
  clause 3407 "1.6" "5aa708db372807e0" [
    express .parties .ban .provider [.«其他方式更改条款»] { excluded := [.«授权人员书面修改»] }]

-- 主体 · 双方对应的效果为Accio公司或杭州国际信息技术或两者签约
def paragraph_3535 : Clause :=
  clause 3535 "2.1" "66e2892aed1e5d70" [
    express .parties .effect .provider [.«Accio公司或杭州国际信息技术或两者签约»]]

-- 付费 · 使用指定服务时，用户应先注册会员
def paragraph_3700 : Clause :=
  clause 3700 "2.2" "5105b6048e21c7ea" [
    express .user .duty .provider [.«先注册会员»] { required := [.«使用指定服务»] },
    express .provider .power .user [.«不预告限付费者或另设条件»]]

-- 差异 · 平台可能各地区服务范围不同
def paragraph_4036 : Clause :=
  clause 4036 "2.3" "f6ccac24b3c07d07" [
    express .provider .possibility .user [.«各地区服务范围不同»],
    express .provider .disclaimer .user [.«保证特定服务或同等功能»]]

-- 分层 · 平台有权限制拒绝或分级提供
def paragraph_4335 : Clause :=
  clause 4335 "2.4" "9e0fd883097b933d" [
    express .provider .power .user [.«限制拒绝或分级提供»]]

-- 调整 · 原文 any 后宾语省略，结合服务功能理解
def paragraph_4525 : Clause :=
  clause 4525 "2.5" "88f7603a67c16b17" [
    express .provider .power .user [.«无须预告推出调整升级设限暂停或停止»],
    express .provider .ban .user [.«实质不利影响付费享用»] { required := [.«付费服务»] }]

-- 关联 · 相关主体可能代表平台提供部分服务
def paragraph_4825 : Clause :=
  clause 4825 "2.6" "50727dbc85104d92" [
    express .group .possibility .user [.«代表平台提供部分服务»]]

-- 订阅 · 订阅AI模式套餐时，用户被建议查阅附件一订阅协议
def paragraph_4995 : Clause :=
  clause 4995 "2.7" "1d1d0ba3cfffaf0b" [
    express .user .advice .provider [.«查阅附件一订阅协议»] { required := [.«订阅AI模式套餐»] }]

-- 信息 · 传输信息时，用户承担的责任为对真实合法无害有效负责
def paragraph_5188 : Clause :=
  clause 5188 "3.1" "2237f22c1ac6d426" [
    express .user .liability .provider [.«对真实合法无害有效负责»] { required := [.«传输信息»] },
    express .user .liability .provider [.«独担法律责任»]
      { required := [.«传输信息»],
        excluded := [.«法律另有规定»] },
    express .user .ban .provider [.«利用服务危及国家公共利益扰序侵权等违法»]]

-- 安全 · 用户不得传输危及国家安全泄密颠覆分裂内容
def paragraph_6056 : Clause :=
  clause 6056 "3.1(1)" "4c9f688d11303e11" [
    express .user .ban .provider [.«传输危及国家安全泄密颠覆分裂内容»] (ways := [.input])] (sources := [5188])

-- 荣誉 · 用户不得传输损害国家荣誉利益内容
def paragraph_6172 : Clause :=
  clause 6172 "3.1(2)" "29902a6a47bb5501" [
    express .user .ban .provider [.«传输损害国家荣誉利益内容»] (ways := [.input])] (sources := [5188])

-- 民族 · 用户不得传输煽动民族仇恨歧视破坏团结内容
def paragraph_6215 : Clause :=
  clause 6215 "3.1(3)" "cfa3fb8f480fcfc9" [
    express .user .ban .provider [.«传输煽动民族仇恨歧视破坏团结内容»] (ways := [.input])] (sources := [5188])

-- 宗教 · 用户不得传输破坏宗教政策宣扬邪教迷信内容
def paragraph_6298 : Clause :=
  clause 6298 "3.1(4)" "cd801a146ae44b2d" [
    express .user .ban .provider [.«传输破坏宗教政策宣扬邪教迷信内容»] (ways := [.input])] (sources := [5188])

-- 秩序 · 用户不得传输谣言扰乱社会秩序破坏稳定内容
def paragraph_6386 : Clause :=
  clause 6386 "3.1(5)" "97a036c56752c3be" [
    express .user .ban .provider [.«传输谣言扰乱社会秩序破坏稳定内容»] (ways := [.input])] (sources := [5188])

-- 暴力 · 用户不得传输淫秽色情赌博暴力凶杀恐怖教唆内容
def paragraph_6466 : Clause :=
  clause 6466 "3.1(6)" "374f2ea4d09f943a" [
    express .user .ban .provider [.«传输淫秽色情赌博暴力凶杀恐怖教唆内容»] (ways := [.input])] (sources := [5188])

-- 人身 · 用户不得传输侮辱诽谤侵害他人权益内容
def paragraph_6559 : Clause :=
  clause 6559 "3.1(7)" "a13a19394ce9de53" [
    express .user .ban .provider [.«传输侮辱诽谤侵害他人权益内容»] (ways := [.input])] (sources := [5188])

-- 其他 · 用户不得传输其他违法或违反公序良俗社会道德内容
def paragraph_6656 : Clause :=
  clause 6656 "3.1(8)" "e41275b46f20a1a9" [
    express .user .ban .provider [.«传输其他违法或违反公序良俗社会道德内容»] (ways := [.input])] (sources := [5188])

-- 守法 · 访问或使用时，用户应遵守适用法律法规
def paragraph_6806 : Clause :=
  clause 6806 "3.2" "c43793a74e217ca1" [
    express .user .duty .provider [.«遵守适用法律法规»] { required := [.«访问或使用»] }]

-- 确认 · 用户承诺信息限制并确认平台裁量
def paragraph_6996 : Clause :=
  clause 6996 "3.3" "4f993d3e9506ed94" [] (reason := "用户承诺信息限制并确认平台裁量")

-- 机密 · 用户不得传输披露机密敏感或未经授权个人信息
def paragraph_7037 : Clause :=
  clause 7037 "3.3(1)" "ad9e5f3e54332300" [
    express .user .ban .provider [.«传输披露机密敏感或未经授权个人信息»]] (sources := [6996])

-- 限制 · 原文指向第2条使用规范，该条标题为服务的提供
def paragraph_7219 : Clause :=
  clause 7219 "3.3(2)" "1fbeba49a679be29" [
    express .provider .power .user [.«自行判断是否涉嫌违反第二条并决定暂停终止或其他限制»]
      { required := [.«依法依约»] }] (sources := [6996])

-- 选择 · 法律允许且考虑体验规则发展等时，平台有权择定用户功能整合与暂停终止提供
def paragraph_7568 : Clause :=
  clause 7568 "3.3(3)" "6f13dea225529fa9" [
    express .provider .power .user [.«择定用户功能整合与暂停终止提供»]
      { required := [.«法律允许», .«考虑体验规则发展等»] }] (sources := [6996])

-- 限制 · 下列网站内容利用限制
def paragraph_7987 : Clause :=
  clause 7987 "3.4" "9c07da8d4c155099" [] (reason := "下列网站内容利用限制")

-- 复制 · 用户不得复制转载下载再发布售卖传播转售站内内容
def paragraph_8006 : Clause :=
  clause 8006 "3.4.(A)" "c268a53d7ac73299" [
    express .user .ban .provider [.«复制转载下载再发布售卖传播转售站内内容»]] (sources := [7987])

-- 竞争 · 用户不得为竞争经营或商业利用复制汇编使用内容
def paragraph_8270 : Clause :=
  clause 8270 "3.4.(B)" "0c7daf2cc5c1a5c1" [
    express .user .ban .provider [.«为竞争经营或商业利用复制汇编使用内容»],
    express .user .ban .provider [.«系统检索建库»] { excluded := [.«书面许可检索»] },
    express .user .ban .provider [.«使用网站内容»] { required := [.«未明许用途»] }] (sources := [7987])

-- 隐私 · 用户被建议阅读隐私与授权协议
def paragraph_8904 : Clause :=
  clause 8904 "3.5" "3514e496fcbee5a9" [
    express .user .advice .provider [.«阅读隐私与授权协议»]] (needs := ["国际站隐私政策", "用户授权协议@AIA"])

-- 排名 · 用户被建议查阅搜索排名规则
def paragraph_9150 : Clause :=
  clause 9150 "3.5.1" "0bf888f62f513ef9" [
    express .user .advice .provider [.«查阅搜索排名规则»]] (needs := ["搜索结果排名规则"])

-- 外站 · 平台可通过链接接口提供外站入口
def paragraph_9326 : Clause :=
  clause 9326 "3.6" "d141cc391360d706" [
    express .provider .permission .user [.«通过链接接口提供外站入口»],
    express .user .advice .provider [.«使用前阅读第三方条件与隐私»],
    express .provider .effect .user [.«不控制监看外站»],
    express .provider .disclaimer .user [.«外站及其提供内容产品服务»]]

-- 系统 · 用户不得损害平台或其他用户系统网络完整性、未经授权访问系统
def paragraph_9935 : Clause :=
  clause 9935 "3.7" "4279943f776c996a" [
    express .user .ban .provider [.«损害平台或其他用户系统网络完整性», .«未经授权访问系统»]]

-- 授权 · 法律允许且发布展示用户内容且直接间接有利平台运营服务或用户业务时，平台可全球永久免费不可撤销多层再许可、展示传输分发复制出版编辑改编翻译衍生、移除部分含水印标记、任何现有未来媒介含第三方渠道使用
def paragraph_10147 : Clause :=
  clause 10147 "3.8" "d232648262ce42bd" [
    express .provider .permission .user [.«全球永久免费不可撤销多层再许可», .«展示传输分发复制出版编辑改编翻译衍生», .«移除部分含水印标记», .«任何现有未来媒介含第三方渠道使用»]
      { required := [.«法律允许», .«发布展示用户内容», .«直接间接有利平台运营服务或用户业务»] },
    express .group .permission .user [.«同范围使用与再许可»]
      { required := [.«法律允许», .«发布展示用户内容», .«直接间接有利平台运营服务或用户业务»] },
    express .user .duty .provider [.«保证有权授权且内容与许可使用含衍生不侵第三方权利»] { required := [.«授予内容许可»] },
    express .user .effect .provider [.«放弃向平台关联方受让人被许可人主张内容知识产权»]
      { required := [.«法律允许», .«服务相关使用»] },
    express .provider .duty .user [.«仅依法使用保存»] { required := [.«受数据保护法保护»] }]

-- 控制 · 用户对应的效果为控制个人信息
def paragraph_11975 : Clause :=
  clause 11975 "4.1" "fbcf0cf71d7e5059" [
    express .user .effect .provider [.«控制个人信息»],
    express .provider .duty .user [.«依法及时受理处理访问复制更正补充删除请求»]
      { required := [.«收到个人信息请求»] }]
    (needs := ["国际站隐私政策"])

-- 非个人 · 传输披露非个人信息时，双方对应的效果为上传提交不转移权利
def paragraph_12344 : Clause :=
  clause 12344 "4.2" "79c3597c2af02cbb" [
    express .parties .effect .provider [.«上传提交不转移权利»] { required := [.«传输披露非个人信息»] },
    express .provider .permission .user [.«使用非个人信息»]
      { required := [.«传输披露非个人信息», .«法律允许»],
        alternatives := [.«提供维护改进服务», .«执行用户指示», .«维护国家公众或相关人权益», .«法定要求»] }]

-- 第三方 · 用户知悉并接受第三方处理与风险约定
def paragraph_13141 : Clause :=
  clause 13141 "4.3" "e98b1bfeadebc003" [] (reason := "用户知悉并接受第三方处理与风险约定")

-- 使用 · 平台可能引入第三方服务
def paragraph_13186 : Clause :=
  clause 13186 "4.3(1)" "9ec9b770ef198647" [
    express .provider .possibility .user [.«引入第三方服务»],
    express .parties .effect .provider [.«部分信息经第三方处理»]
      { required := [.«引入第三方服务»] }] (sources := [13141])

-- 权限 · 平台对应的效果为无权授予第三方服务权利或提供担保支持
def paragraph_13520 : Clause :=
  clause 13520 "4.3(2)" "e8cf959159aa14d2" [
    express .provider .effect .user [.«无权授予第三方服务权利或提供担保支持»],
    express .user .permission .external [.«直接解决使用争议»]
      { required := [.«第三方服务争议»] }] (sources := [13141])

-- 停止 · 不愿其取得信息时，用户可停用第三方服务
def paragraph_13826 : Clause :=
  clause 13826 "4.3(3)" "7215079971e87aa9" [
    express .user .permission .provider [.«停用第三方服务»] { required := [.«不愿其取得信息»] },
    express .provider .duty .user [.«停止向该第三方传输信息»]
      { required := [.«停用第三方服务»] }] (sources := [13141])

-- 核查 · 双方对应的效果为第三方生成内容可能有误不代表平台观点建议承诺
def paragraph_14004 : Clause :=
  clause 14004 "4.3(4)" "3e2b761a363774cf" [
    express .parties .effect .provider [.«第三方生成内容可能有误不代表平台观点建议承诺»],
    express .user .duty .provider [.«先作必要核查»] { required := [.«使用第三方生成内容»] },
    express .provider .disclaimer .user [.«第三方生成内容准确完整可用性»]] (sources := [13141])

-- 侵权 · 平台声明免于承担保证第三方输出现在未来无侵权及相关争议
def paragraph_14450 : Clause :=
  clause 14450 "4.3(5)" "ff496a69eaf7a055" [
    express .provider .disclaimer .user [.«保证第三方输出现在未来无侵权及相关争议»]] (sources := [13141])

-- 举报 · 排除条款另有明文时，平台声明免于承担用户针对第三方输出行为及后果
def paragraph_14811 : Clause :=
  clause 14811 "4.3(6)" "497d39e1302bbd57" [
    express .provider .disclaimer .user [.«用户针对第三方输出行为及后果»] { excluded := [.«条款另有明文»] },
    express .user .permission .provider [.«通过入口反馈»]
      { alternatives := [.«发现第三方输出侵权», .«发现第三方输出违法»] },
    express .provider .duty .user [.«及时受理处理并反馈»] { required := [.«接获上述举报»] }] (sources := [13141])

-- 赔偿 · 使用服务致损或使用第三方服务致损时，用户应全赔平台损失责任处罚
def paragraph_15314 : Clause :=
  clause 15314 "4.3(7)" "be1577cbca204cc4" [
    express .user .duty .provider [.«全赔平台损失责任处罚»]
      { alternatives := [.«使用服务致损», .«使用第三方服务致损»] }] (sources := [13141])

-- 变更 · 依法依约且为提供服务和保护消费者时，平台有权变更条款
def paragraph_15508 : Clause :=
  clause 15508 "5.1" "311142607eb1333b" [
    express .provider .power .user [.«变更条款»] { required := [.«依法依约», .«为提供服务和保护消费者»] }]

-- 改进 · 为改善体验完善服务时，平台有权变更升级修改转让服务功能
def paragraph_15791 : Clause :=
  clause 15791 "5.2" "e56b1139790b3ec8" [
    express .provider .power .user [.«变更升级修改转让服务功能»] { required := [.«为改善体验完善服务»] },
    express .provider .duty .user [.«开发新功能或服务»] { required := [.«为改善体验完善服务»] }]

-- 账户 · 使用指定服务时，用户应注册会员
def paragraph_16180 : Clause :=
  clause 16180 "6.1" "58ef813af687de4b" [
    express .user .duty .provider [.«注册会员»] { required := [.«使用指定服务»] },
    express .user .ban .provider [.«同时注册多个会员账户»] { excluded := [.«平台批准»] },
    express .provider .power .user [.«取消终止账户»] { required := [.«有理由怀疑同时注册或控制多账户»] },
    express .provider .power .user [.«以任何理由拒绝注册»]]

-- 分配 · 完成注册时，平台应分配账户会员号及自选密码
def paragraph_16684 : Clause :=
  clause 16684 "6.2" "52ad2a7933afdb7e" [
    express .provider .duty .user [.«分配账户会员号及自选密码»] { required := [.«完成注册»] }]

-- 保密 · 双方对应的效果为账号与凭据一一对应
def paragraph_16886 : Clause :=
  clause 16886 "6.3" "4c584267953dfa8d" [
    express .parties .effect .provider [.«账号与凭据一一对应»],
    express .user .duty .provider [.«保密保障凭据安全»] { required := [.«注册会员»] },
    express .user .liability .provider [.«账户全部活动无论授权与否»] { required := [.«注册会员»] },
    express .user .ban .provider [.«分享转让允许他人包括同事使用账户或凭据»] { required := [.«注册会员»] },
    express .user .duty .provider [.«立即通知平台»]
      { required := [.«注册会员»],
        alternatives := [.«知悉擅用», .«发现账户安全问题»] }]

-- 拟制 · 账户下活动时，用户对应的效果为视为已授权
def paragraph_17558 : Clause :=
  clause 17558 "6.4" "6c82b2df93eb1d48" [
    express .user .effect .provider [.«视为已授权»] { required := [.«账户下活动»] },
    express .user .effect .provider [.«视为已授权»] { required := [.«注册会员», .«使用网站服务»] }]

-- 共用 · 账户共用时，用户可能导致不可弥补损害
def paragraph_17719 : Clause :=
  clause 17719 "6.5" "8ea86cd0028d6019" [
    express .user .possibility .provider [.«导致不可弥补损害»] { required := [.«账户共用»] },
    express .user .liability .provider [.«赔平台关联方及人员全部损害含利润»] { required := [.«账户共用», .«造成损失»] },
    express .provider .disclaimer .user [.«相关损失»] { alternatives := [.«账户共用», .«未维护安全»] },
    express .provider .power .user [.«无责暂停或终止账户»] { alternatives := [.«账户共用», .«未维护安全»] }]

-- 声明 · 下两项适用于用户，地址项限企业会员
def paragraph_18547 : Clause :=
  clause 18547 "7.1" "7ff947ed8c2caf26" [] (reason := "下两项适用于用户，地址项限企业会员")

-- 权限 · 用户应保证具备接受授权和履约权力
def paragraph_18598 : Clause :=
  clause 18598 "7.1.(a)" "c71e96ffdc69ba2c" [
    express .user .duty .provider [.«保证具备接受授权和履约权力»]] (sources := [18547])

-- 目的 · 用户应保证仅为商业目的访问使用
def paragraph_18738 : Clause :=
  clause 18738 "7.1.(b)" "2dfd08725b2fccca" [
    express .user .duty .provider [.«保证仅为商业目的访问使用»]] (sources := [18547])

-- 地址 · 企业用户时，组织应注册地填主要营业地分支视为总机构
def paragraph_18825 : Clause :=
  clause 18825 "7.1.(c)" "06b515f7607bb1f7" [
    express .organization .duty .provider [.«注册地填主要营业地分支视为总机构»]
      { required := [.«企业用户»] }] (sources := [18547])

-- 资料 · 用户可能注册时需提供信息或材料
def paragraph_19151 : Clause :=
  clause 19151 "7.2" "4e1801f033b2152e" [
    express .user .possibility .provider [.«注册时需提供信息或材料»]]

-- 质量 · 注册会员时，用户应保证注册及后续资料真实准确最新完整
def paragraph_19376 : Clause :=
  clause 19376 "7.2.(a)" "6fbcf5783987dc67" [
    express .user .duty .provider [.«保证注册及后续资料真实准确最新完整»]
      { required := [.«注册会员»] }] (sources := [19151])

-- 维护 · 注册会员时，用户应及时维护修正以保持真实准确最新完整
def paragraph_19582 : Clause :=
  clause 19582 "7.2.(b)" "35b5617bee12855e" [
    express .user .duty .provider [.«及时维护修正以保持真实准确最新完整»]
      { required := [.«注册会员»] }] (sources := [19151])

-- 联系 · 成为会员时，用户对应的效果为同意联系信息入库
def paragraph_19701 : Clause :=
  clause 19701 "7.3" "2301bf7a52098153" [
    express .user .effect .provider [.«同意联系信息入库»] { required := [.«成为会员»] },
    express .provider .permission .user [.«依隐私政策使用个人信息»] { required := [.«成为会员»] },
    express .group .permission .user [.«依隐私政策使用个人信息»]
      { required := [.«成为会员»] }]
    (needs := ["国际站隐私政策"])

-- 权利 · 会员对内容和交易权利的保证
def paragraph_19928 : Clause :=
  clause 19928 "7.4" "3dd74c879761c27d" [] (reason := "会员对内容和交易权利的保证")

-- 许可 · 发布展示提交用户内容时，用户应自行取得必要第三方许可
def paragraph_19981 : Clause :=
  clause 19981 "7.4.(a)" "832b6e09f066346a" [
    express .user .duty .provider [.«自行取得必要第三方许可»]
      { required := [.«发布展示提交用户内容»] }] (sources := [19928])

-- 侵权 · 发布展示提交用户内容时，用户应保证不侵第三方知识产权或其他人身财产权
def paragraph_20143 : Clause :=
  clause 20143 "7.4.(b)" "5d5fe887a3bdb5f6" [
    express .user .duty .provider [.«保证不侵第三方知识产权或其他人身财产权»]
      { required := [.«发布展示提交用户内容»] }] (sources := [19928])

-- 内容 · 会员提交、展示和发布的内容须满足下列条件
def paragraph_20380 : Clause :=
  clause 20380 "7.5" "cf9690b735a8877e" [] (reason := "会员提交、展示和发布的内容须满足下列条件")

-- 正面 · 发布展示提交用户内容时，用户应保证内容真实准确完整合法
def paragraph_20498 : Clause :=
  clause 20498 "7.5.a)" "5057ea78245c41bf" [
    express .user .duty .provider [.«保证内容真实准确完整合法»]
      { required := [.«发布展示提交用户内容»] }] (sources := [20380])

-- 误导 · 注册会员时，用户不得发布虚假误导欺诈内容
def paragraph_20541 : Clause :=
  clause 20541 "7.5.b)" "a996d490bab2c84b" [
    express .user .ban .provider [.«发布虚假误导欺诈内容»] { required := [.«注册会员»] }] (sources := [20380])

-- 有害 · 注册会员时，用户不得发布诽谤威胁骚扰淫秽冒犯性露骨或有害未成年内容
def paragraph_20583 : Clause :=
  clause 20583 "7.5.c)" "59b2f516f98d63f2" [
    express .user .ban .provider [.«发布诽谤威胁骚扰淫秽冒犯性露骨或有害未成年内容»]
      { required := [.«注册会员»] }] (sources := [20380])

-- 歧视 · 注册会员时，用户不得发布或鼓励基于种族性别信仰国籍残疾性取向年龄的歧视
def paragraph_20741 : Clause :=
  clause 20741 "7.5.d)" "e9f927e9a6275af3" [
    express .user .ban .provider [.«发布或鼓励基于种族性别信仰国籍残疾性取向年龄的歧视»]
      { required := [.«注册会员»] }] (sources := [20380])

-- 合同 · 注册会员时，用户不得内容违反条款或附加协议
def paragraph_20900 : Clause :=
  clause 20900 "7.5.e)" "98226b228781f85d" [
    express .user .ban .provider [.«内容违反条款或附加协议»] { required := [.«注册会员»] }] (sources := [20380])

-- 合规 · 注册会员时，用户不得内容违法或鼓励可能违法行为含出口消费者价格竞争广告
def paragraph_20962 : Clause :=
  clause 20962 "7.5.f)" "ecb67bc5e07a39a1" [
    express .user .ban .provider [.«内容违法或鼓励可能违法行为含出口消费者价格竞争广告»]
      { required := [.«注册会员»] }] (sources := [20380])

-- 链接 · 注册会员时，用户不得直接间接链接含可能违规内容网站
def paragraph_21233 : Clause :=
  clause 21233 "7.5.g)" "94a0dbb5cbdd9f81" [
    express .user .ban .provider [.«直接间接链接含可能违规内容网站»]
      { required := [.«注册会员»] }] (sources := [20380])

-- 行为 · 以下会员行为承诺各自独立
def paragraph_21358 : Clause :=
  clause 21358 "7.6" "1a028b8e53473054" [] (reason := "以下会员行为承诺各自独立")

-- 法规 · 注册会员时，用户应在站依法活动
def paragraph_21434 : Clause :=
  clause 21434 "7.6.a)" "3f1c94d74d550ad3" [
    express .user .duty .provider [.«在站依法活动»] { required := [.«注册会员»] }] (sources := [21358])

-- 协议 · 注册会员时，用户应遵守条款及附加协议
def paragraph_21531 : Clause :=
  clause 21531 "7.6.c)" "6f1e9a99d09d9293" [
    express .user .duty .provider [.«遵守条款及附加协议»] { required := [.«注册会员»] }] (sources := [21358])

-- 欺诈 · 注册会员时，用户不得借服务欺诈含销赃盗卡
def paragraph_21630 : Clause :=
  clause 21630 "7.6.d)" "c5dd8f705a145df8" [
    express .user .ban .provider [.«借服务欺诈含销赃盗卡»] { required := [.«注册会员»] }] (sources := [21358])

-- 冒充 · 注册会员时，用户不得冒充歪曲身份或关联
def paragraph_21782 : Clause :=
  clause 21782 "7.6.e)" "6d0612ee0d440524" [
    express .user .ban .provider [.«冒充歪曲身份或关联»] { required := [.«注册会员»] }] (sources := [21358])

-- 骚扰 · 注册会员时，用户不得垃圾信息或钓鱼
def paragraph_21892 : Clause :=
  clause 21892 "7.6.f)" "0057b063179bb7c5" [
    express .user .ban .provider [.«垃圾信息或钓鱼»] { required := [.«注册会员»] }] (sources := [21358])

-- 违法 · 注册会员时，用户不得其他违法或鼓励教唆违法
def paragraph_21931 : Clause :=
  clause 21931 "7.6.g)" "03f686201dc57a87" [
    express .user .ban .provider [.«其他违法或鼓励教唆违法»] { required := [.«注册会员»] }] (sources := [21358])

-- 名录 · 注册会员时，用户不得试图复制利用或侵占平台专有目录数据库
def paragraph_22139 : Clause :=
  clause 22139 "7.6.h)" "fef2219ce2bb93b5" [
    express .user .ban .provider [.«试图复制利用或侵占平台专有目录数据库»]
      { required := [.«注册会员»] }] (sources := [21358])

-- 危害 · 注册会员时，用户不得使用破坏干扰截取或侵占软硬件数据和个人信息的病毒装置代码
def paragraph_22267 : Clause :=
  clause 22267 "7.6.i)" "4a713c046d0a3e7c" [
    express .user .ban .provider [.«使用破坏干扰截取或侵占软硬件数据和个人信息的病毒装置代码»]
      { required := [.«注册会员»] }] (sources := [21358])

-- 完整 · 注册会员时，用户不得破坏数据系统网络完整性或未经授权访问
def paragraph_22487 : Clause :=
  clause 22487 "7.6.j)" "0320f85209576b87" [
    express .user .ban .provider [.«破坏数据系统网络完整性或未经授权访问»]
      { required := [.«注册会员»] }] (sources := [21358])

-- 制裁 · 注册会员时，用户应保证本人管理控制方关联方及组织经营法域未受经济或欺诈制裁
def paragraph_22685 : Clause :=
  clause 22685 "7.6.k)" "505beeff0f7fcd08" [
    express .user .duty .provider [.«保证本人管理控制方关联方及组织经营法域未受经济或欺诈制裁»]
      { required := [.«注册会员»] }] (sources := [21358])

-- 责任 · 注册会员时，用户不得使平台或关联方担责
def paragraph_23009 : Clause :=
  clause 23009 "7.6.l)" "70e90af85b320e48" [
    express .user .ban .provider [.«使平台或关联方担责»] { required := [.«注册会员»] }] (sources := [21358])

-- 合作 · 注册会员，提供服务所需或评估违约或处理投诉时，用户应提供必要资料批准与合理协助
def paragraph_23118 : Clause :=
  clause 23118 "7.7" "28e461c7ad01a557" [
    express .user .duty .provider [.«提供必要资料批准与合理协助»]
      { required := [.«注册会员»],
        alternatives := [.«提供服务所需», .«评估违约», .«处理投诉»] },
    express .provider .noDuty .user [.«延长服务期»] { required := [.«不配合致延迟暂停终止»] },
    express .provider .disclaimer .user [.«相应损失»] { required := [.«不配合致延迟暂停终止»] }]

-- 监看 · 平台有权主动监看编辑控制
def paragraph_23703 : Clause :=
  clause 23703 "7.8" "f3c0a3fa1ff70469" [
    express .provider .power .user [.«主动监看编辑控制»],
    express .provider .noDuty .user [.«主动监看编辑控制»],
    express .provider .effect .user [.«不背书核验认证服务中内容»]]

-- 用途 · 用户不得个人消费或个人用途使用
def paragraph_24206 : Clause :=
  clause 24206 "7.9" "23f9bde518fe38c6" [
    express .user .ban .provider [.«个人消费或个人用途使用»],
    express .user .ban .provider [.«使用网站服务»] { excluded := [.«企业或企业代表»] },
    express .user .ban .provider [.«使用网站服务»] { excluded := [.«商业用途»] }]

-- 守法 · 注册会员时，用户应自行确保访问使用符合所在法域
def paragraph_24397 : Clause :=
  clause 24397 "7.10" "8fbc560bdb508fa7" [
    express .user .duty .provider [.«自行确保访问使用符合所在法域»] { required := [.«注册会员»] }]

-- 经营 · 会员及关联方的合规保证
def paragraph_24642 : Clause :=
  clause 24642 "7.11" "ebbbaa91330503b0" [] (reason := "会员及关联方的合规保证")

-- 合规 · 注册会员时，用户应保证自己与关联方经营依法含安全隐私认证进出口劳工环境反贿赂洗钱
def paragraph_24696 : Clause :=
  clause 24696 "7.11.(a)" "6e655a1bbf1e09fb" [
    express .user .duty .provider [.«保证自己与关联方经营依法含安全隐私认证进出口劳工环境反贿赂洗钱»]
      { required := [.«注册会员»] }] (sources := [24642])

-- 制裁 · 注册会员时，用户应保证自身及关联方非已颁或拟颁贸易制裁法律限制对象
def paragraph_25170 : Clause :=
  clause 25170 "7.11.(b)" "11345c12a1f9dac9" [
    express .user .duty .provider [.«保证自身及关联方非已颁或拟颁贸易制裁法律限制对象»]
      { required := [.«注册会员»] }] (sources := [24642])

-- 标的 · 注册会员时，用户应保证自己及关联方不提供可能触发贸易制裁限制的内容信息
def paragraph_25399 : Clause :=
  clause 25399 "7.11.(c)" "e7edaad0b18b1473" [
    express .user .duty .provider [.«保证自己及关联方不提供可能触发贸易制裁限制的内容信息»]
      { required := [.«注册会员»] }] (sources := [24642])

-- 交易 · 注册会员时，用户应保证自身母公司关联方不直接间接与所指主体交易或提供资金货物服务
def paragraph_25596 : Clause :=
  clause 25596 "7.11.(d)" "bf16f274cf35c2fe" [
    express .user .duty .provider [.«保证自身母公司关联方不直接间接与所指主体交易或提供资金货物服务»]
      { required := [.«注册会员»] }] (sources := [24642])

-- 出口 · 注册会员时，用户应始终遵守适用出口制裁规则含中美及安理会
def paragraph_25759 : Clause :=
  clause 25759 "7.11.(e)" "76f9fce5039a889d" [
    express .user .duty .provider [.«始终遵守适用出口制裁规则含中美及安理会»]
      { required := [.«注册会员»] }] (sources := [24642])

-- 目的地 · 注册会员时，用户应保证自己关联方产品符合当地及目的地法律及国际公约含劳工标准
def paragraph_26077 : Clause :=
  clause 26077 "7.11.(f)" "f14a9aa64c9f0bba" [
    express .user .duty .provider [.«保证自己关联方产品符合当地及目的地法律及国际公约含劳工标准»] { required := [.«注册会员»] },
    express .provider .power .user [.«删除产品信息»] { required := [.«该市场不允许产品»] }] (sources := [24642])

-- 停用 · 不符合以上要求时，用户应立即停用服务
def paragraph_26639 : Clause :=
  clause 26639 "7.12" "1a3e43bdba5b5bc7" [
    express .user .duty .provider [.«立即停用服务»] { required := [.«不符合以上要求»] },
    express .provider .power .user [.«酌处含终止服务关订单终止账户并保留权利»]
      { alternatives := [.«合理认为违法», .«合理认为有违法威胁»] }] (sources := [24642])

-- 处置 · 平台在合理认定下列情形时可裁量处置部分或全部内容
def paragraph_27277 : Clause :=
  clause 27277 "8.1" "58df6291a1268c5b" [] (reason := "平台在合理认定下列情形时可裁量处置部分或全部内容")

-- 违法 · 合理认为内容违法时，平台有权移除修改或拒绝部分全部内容
def paragraph_27471 : Clause :=
  clause 27471 "8.1.(i)" "4399ff4e0cabbdc2" [
    express .provider .power .user [.«移除修改或拒绝部分全部内容»]
      { required := [.«合理认为内容违法»] }] (sources := [27277])

-- 违约 · 合理认为内容违约时，平台有权移除修改或拒绝部分全部内容
def paragraph_27521 : Clause :=
  clause 27521 "8.1.(ii)" "42434a7d0f0252b2" [
    express .provider .power .user [.«移除修改或拒绝部分全部内容»]
      { required := [.«合理认为内容违约»] }] (sources := [27277])

-- 责任 · 合理认为内容可能致平台或关联方担责时，平台有权移除修改或拒绝部分全部内容
def paragraph_27571 : Clause :=
  clause 27571 "8.1.(iii)" "c3ffe8d02e133a62" [
    express .provider .power .user [.«移除修改或拒绝部分全部内容»]
      { required := [.«合理认为内容可能致平台或关联方担责»] }] (sources := [27277])

-- 侵权 · 合理认为内容侵权时，平台有权移除修改或拒绝部分全部内容
def paragraph_27635 : Clause :=
  clause 27635 "8.1.(iv)" "7936452840bd7426" [
    express .provider .power .user [.«移除修改或拒绝部分全部内容»]
      { required := [.«合理认为内容侵权»] }] (sources := [27277])

-- 损害 · 合理认为可能损会员第三人平台关联方利益时，平台有权移除修改或拒绝部分全部内容
def paragraph_27674 : Clause :=
  clause 27674 "8.1.(v)" "86970cfb63e4b07e" [
    express .provider .power .user [.«移除修改或拒绝部分全部内容»]
      { required := [.«合理认为可能损会员第三人平台关联方利益»] }] (sources := [27277])

-- 其他 · 平台裁量认为其他不当且有合理依据时，平台有权移除修改或拒绝部分全部内容
def paragraph_27768 : Clause :=
  clause 27768 "8.1.(vi)" "d3f1d9e3ff3906eb" [
    express .provider .power .user [.«移除修改或拒绝部分全部内容»]
      { required := [.«平台裁量认为其他不当», .«有合理依据»] }] (sources := [27277])

-- 处分 · 会员违约或有合理理由认为会员违约时，平台有权酌情处分
def paragraph_27840 : Clause :=
  clause 27840 "8.2" "bab15ac428218a23" [
    express .provider .power .user [.«酌情处分»] { alternatives := [.«会员违约», .«有合理理由认为会员违约»] }]

-- 账号 · 会员违约或有合理理由认为会员违约时，平台有权暂停或终止本账户及平台裁定相关账户
def paragraph_28094 : Clause :=
  clause 28094 "8.2.(i)" "d4fb5c1215f6d0ea" [
    express .provider .power .user [.«暂停或终止本账户及平台裁定相关账户»]
      { alternatives := [.«会员违约», .«有合理理由认为会员违约»] },
    express .provider .disclaimer .user [.«暂停终止造成的相关损失»]
      { required := [.«依本项暂停或终止»] }] (sources := [27840])

-- 服务 · 会员违约或有合理理由认为会员违约时，平台有权限制降级暂停终止订阅及当前未来访问使用
def paragraph_28362 : Clause :=
  clause 28362 "8.2.(ii)" "03477bee4d0aff29" [
    express .provider .power .user [.«限制降级暂停终止订阅及当前未来访问使用»]
      { alternatives := [.«会员违约», .«有合理理由认为会员违约»] }] (sources := [27840])

-- 内容 · 会员违约或有合理理由认为会员违约时，平台有权移除或限制用户内容
def paragraph_28492 : Clause :=
  clause 28492 "8.2.(iii)" "370aec65be96bb7f" [
    express .provider .power .user [.«移除或限制用户内容»]
      { alternatives := [.«会员违约», .«有合理理由认为会员违约»] }] (sources := [27840])

-- 功能 · 会员违约或有合理理由认为会员违约时，平台有权酌定其他功能限制
def paragraph_28654 : Clause :=
  clause 28654 "8.2.(iv)" "782a39d717b7c1a8" [
    express .provider .power .user [.«酌定其他功能限制»]
      { alternatives := [.«会员违约», .«有合理理由认为会员违约»] }] (sources := [27840])

-- 其他 · 会员违约或有合理理由认为会员违约时，平台有权酌定必要适当其他纠正处分处罚
def paragraph_28819 : Clause :=
  clause 28819 "8.2.(v)" "b5989b45b05ccf1e" [
    express .provider .power .user [.«酌定必要适当其他纠正处分处罚»]
      { alternatives := [.«会员违约», .«有合理理由认为会员违约»] }] (sources := [27840])

-- 调查 · 疑似民刑事不当时，平台可配合公权私人调查员及受害方调查
def paragraph_28950 : Clause :=
  clause 28950 "8.3" "2e09a782e675d1cf" [
    express .provider .permission .user [.«配合公权私人调查员及受害方调查»] { required := [.«疑似民刑事不当»] },
    express .provider .permission .user [.«披露身份联系账户交易活动»]
      { required := [.«法律政策允许»],
        alternatives := [.«政府监管执法或受害方要求», .«传票或其他法律行动»] },
    express .provider .disclaimer .user [.«披露结果与损失»] { required := [.«依本款披露»] },
    express .user .ban .provider [.«就披露起诉索赔»] { required := [.«依本款披露»] }]

-- 关联 · 收到关联协议违约通知，涉及不诚实欺诈或合理怀疑涉及不诚实欺诈时，平台有权合理裁量无责限制暂停或终止网站服务
def paragraph_29760 : Clause :=
  clause 29760 "8.4" "1f97f60d151ccd82" [
    express .provider .power .user [.«合理裁量无责限制暂停或终止网站服务»]
      { required := [.«收到关联协议违约通知»],
        alternatives := [.«涉及不诚实欺诈», .«合理怀疑涉及不诚实欺诈»] },
    express .provider .permission .user [.«调查或要求会员确认»] { required := [.«收到关联协议违约通知»] },
    express .provider .noDuty .user [.«调查或要求会员确认»] { required := [.«收到关联协议违约通知»] }]

-- 赔偿 · 注册会员，提交展示发布内容引致损失或访问使用引致损失或违反条款或附加协议引致损失时，用户应赔偿并使平台关联方人员免损含全额法律费用
def paragraph_30309 : Clause :=
  clause 30309 "8.5" "850afbae094fc92a" [
    express .user .duty .provider [.«赔偿并使平台关联方人员免损含全额法律费用»]
      { required := [.«注册会员»],
        alternatives := [.«提交展示发布内容引致损失», .«访问使用引致损失», .«违反条款或附加协议引致损失»] }]

-- 内容 · 平台声明免于承担传输用户内容等材料
def paragraph_30751 : Clause :=
  clause 30751 "8.6" "6cad17ba75697578" [
    express .provider .disclaimer .user [.«传输用户内容等材料»],
    express .user .liability .provider [.«全部材料损害风险»] { required := [.«注册会员»] }]

-- 抗辩 · 会员应赔事项时，平台有权自费接管独占抗辩
def paragraph_31148 : Clause :=
  clause 31148 "8.7" "0e8ede842cee2f87" [
    express .provider .power .user [.«自费接管独占抗辩»] { required := [.«会员应赔事项»] },
    express .user .duty .provider [.«配合主张可用抗辩»] { required := [.«平台接管抗辩»] }]

-- 标的 · 平台对应的效果为不控制标的
def paragraph_31427 : Clause :=
  clause 31427 "9.1" "9982cb4691f644c1" [
    express .provider .effect .user [.«不控制标的»],
    express .provider .disclaimer .user [.«标的质量安全合法可用»]]

-- 风险 · 访问或使用时，用户承担的责任为产品后续活动含欺诈质量交付运输侵权和终端损害索赔风险
def paragraph_31618 : Clause :=
  clause 31618 "9.2" "d1e035eb9865c96c" [
    express .user .liability .provider [.«产品后续活动含欺诈质量交付运输侵权和终端损害索赔风险»] { required := [.«访问或使用»] },
    express .provider .disclaimer .user [.«产品风险相关损失费用及经营中断»]]

-- 现状 · 平台对应的效果为按现状可用含瑕疵提供
def paragraph_33338 : Clause :=
  clause 33338 "10.1" "c5827102cc03ad55" [
    express .provider .effect .user [.«按现状可用含瑕疵提供»],
    express .provider .disclaimer .user [.«明示默示品质性能适用性等担保»] { required := [.«法律允许»] }]

-- 冲突 · 免责与居住地强行法冲突且可修改时，双方对应的效果为自动最低限度修改免责
def paragraph_33847 : Clause :=
  clause 33847 "10.1@33847" "1087eca04d7a3771" [
    express .parties .effect .provider [.«自动最低限度修改免责»] { required := [.«免责与居住地强行法冲突», .«可修改»] },
    express .parties .effect .provider [.«分割冲突免责其余有效»]
      { required := [.«免责与居住地强行法冲突»],
        excluded := [.«可修改»] }] (sources := [33338])

-- 法域 · 当地禁止免责时，平台可能声明排除可能不适用
def paragraph_34272 : Clause :=
  clause 34272 "10.1@34272" "fea56dcd5aece748" [
    express .provider .possibility .user [.«声明排除可能不适用»]
      { required := [.«当地禁止免责»] }] (sources := [33338])

-- 信息 · 法律允许时，平台声明免于承担信息效力准确当前性及标的无侵权等担保
def paragraph_34402 : Clause :=
  clause 34402 "10.2" "5234404e06dbfebe" [
    express .provider .disclaimer .user [.«信息效力准确当前性及标的无侵权等担保»] { required := [.«法律允许»] },
    express .provider .noDuty .user [.«独力取得外站商品信息第三方许可»] { required := [.«法律允许»] },
    express .provider .disclaimer .user [.«侵害该等第三方权利损失»] { required := [.«法律允许»] }]

-- 下载 · 下载或获取材料时，用户承担的责任为自担获取资料风险及双方系统和数据损失
def paragraph_35352 : Clause :=
  clause 35352 "10.3" "830d24ba1f168efe" [
    express .user .liability .provider [.«自担获取资料风险及双方系统和数据损失»] { required := [.«下载或获取材料»] },
    express .parties .effect .provider [.«口头书面建议不增加未明示担保»]]

-- 赔偿 · 访问使用含提交发布展示引致损失请求或违反包括第五条在内保证陈述或条款时，用户应赔偿并使平台关联方人员免损含全额法律费用
def paragraph_35831 : Clause :=
  clause 35831 "10.4" "8bda042d5fcd8ddf" [
    express .user .duty .provider [.«赔偿并使平台关联方人员免损含全额法律费用»]
      { alternatives := [.«访问使用含提交发布展示引致损失请求», .«违反包括第五条在内保证陈述或条款»] }]

-- 第三人 · 第三方就内容信息主张时，用户应赔偿使平台关联方人员免损含全部法律费用
def paragraph_36764 : Clause :=
  clause 36764 "10.5" "1b01dea552fc0222" [
    express .user .duty .provider [.«赔偿使平台关联方人员免损含全部法律费用»] { required := [.«第三方就内容信息主张»] },
    express .provider .disclaimer .user [.«他人发布材料»],
    express .user .liability .provider [.«他人材料全部损害风险»],
    express .provider .power .user [.«自费接管独占抗辩»] { required := [.«用户应赔事项»] },
    express .user .duty .provider [.«配合主张可用抗辩»] { required := [.«平台接管抗辩»] }]

-- 免责 · 以下损害含直接、间接、惩罚性、利润、营业及信息损失等
def paragraph_37728 : Clause :=
  clause 37728 "10.6" "2cf46da2a095c464" [] (reason := "以下损害含直接、间接、惩罚性、利润、营业及信息损失等")

-- 使用 · 使用服务网站或无法使用服务网站时，平台声明免于承担所列各类损害
def paragraph_38104 : Clause :=
  clause 38104 "10.6.a)" "90c7f6de85cb693d" [
    express .provider .disclaimer .user [.«所列各类损害»]
      { alternatives := [.«使用服务网站», .«无法使用服务网站»] }] (sources := [37728])

-- 瑕疵 · 用户或第三方提供商品样本数据服务缺陷时，平台声明免于承担所列各类损害
def paragraph_38162 : Clause :=
  clause 38162 "10.6.b)" "ab9178fd6c449ace" [
    express .provider .disclaimer .user [.«所列各类损害»]
      { required := [.«用户或第三方提供商品样本数据服务缺陷»] }] (sources := [37728])

-- 权利 · 侵犯第三方权利或相关权利主张或抗辩赔偿请求时，平台声明免于承担所列各类损害
def paragraph_38326 : Clause :=
  clause 38326 "10.6.c)" "a94e3d58429882d7" [
    express .provider .disclaimer .user [.«所列各类损害»]
      { alternatives := [.«侵犯第三方权利», .«相关权利主张或抗辩赔偿请求»] }] (sources := [37728])

-- 数据 · 第三方擅访数据隐私时，平台声明免于承担所列各类损害
def paragraph_38637 : Clause :=
  clause 38637 "10.6.d)" "69a5ff15792a264f" [
    express .provider .disclaimer .user [.«所列各类损害»]
      { required := [.«第三方擅访数据隐私»] }] (sources := [37728])

-- 言行 · 用户言行时，平台声明免于承担所列各类损害
def paragraph_38721 : Clause :=
  clause 38721 "10.6.e)" "32fc03aef45c5756" [
    express .provider .disclaimer .user [.«所列各类损害»] { required := [.«用户言行»] }] (sources := [37728])

-- 其他 · 其他网站服务相关事含过失时，平台声明免于承担所列各类损害
def paragraph_38788 : Clause :=
  clause 38788 "10.6.f)" "abc63ebe9cbe45b4" [
    express .provider .disclaimer .user [.«所列各类损害»]
      { required := [.«其他网站服务相关事含过失»] }] (sources := [37728])

-- 上限 · 访问使用索赔时，平台对应的效果为以本自然年所付访问使用费与适用法最高允许额较高者限制每用户年度总责
def paragraph_38877 : Clause :=
  clause 38877 "10.7" "d75d8a773afd9cc2" [
    express .provider .effect .user [.«以本自然年所付访问使用费与适用法最高允许额较高者限制每用户年度总责»]
      { required := [.«访问使用索赔»] },
    express .parties .priority .provider [.«尽管前述仍适用年度上限»]
      { required := [.«访问使用索赔»] }
      (takesPriority := ["AI模式第10.7条"])]
    (needs := ["AI模式第10.7条"])

-- 费用 · 双方对应的效果为第一比较项为本自然年实付访问使用费
def paragraph_39213 : Clause :=
  clause 39213 "10.7.(a)" "c7e5e396581993e4" [
    express .parties .effect .provider [.«第一比较项为本自然年实付访问使用费»]] (sources := [38877])

-- 期限 · 双方对应的效果为第二比较项为适用法最高允许额
def paragraph_39359 : Clause :=
  clause 39359 "10.7.(b)" "7512d0da01eeca12" [
    express .parties .effect .provider [.«第二比较项为适用法最高允许额»],
    express .user .duty .provider [.«证明实际损害», .«诉因起一年内或适用法较长期限内提出»]
      { required := [.«使用索赔»] }] (sources := [38877])

-- 法限 · 平台对应的效果为限免责限法律最大许可无论已知应知损失风险
def paragraph_39726 : Clause :=
  clause 39726 "10.8" "960f34c151733979" [
    express .provider .effect .user [.«限免责限法律最大许可无论已知应知损失风险»]]

-- 停运 · 下列原因导致服务系统不可用不便或故障时免赔
def paragraph_40003 : Clause :=
  clause 40003 "11.1" "aae2a987125a5a5b" [] (reason := "下列原因导致服务系统不可用不便或故障时免赔")

-- 维护 · 维护停机致障时，平台声明免于承担服务系统不可用等损失
def paragraph_40230 : Clause :=
  clause 40230 "11.1.(i)" "f8f7fd8b32aec7a5" [
    express .provider .disclaimer .user [.«服务系统不可用等损失»]
      { required := [.«维护停机致障»] }] (sources := [40003])

-- 通讯 · 通信终端设备故障致无法传输时，平台声明免于承担服务系统不可用等损失
def paragraph_40268 : Clause :=
  clause 40268 "11.1.(ii)" "85beac7dc4ada585" [
    express .provider .disclaimer .user [.«服务系统不可用等损失»]
      { required := [.«通信终端设备故障致无法传输»] }] (sources := [40003])

-- 不可抗 · 天灾战乱罢工政府司法行动第三人不履行等不可抗力致系统失效时，平台声明免于承担服务系统不可用等损失
def paragraph_40377 : Clause :=
  clause 40377 "11.1.(iii)" "e766b30312a3d150" [
    express .provider .disclaimer .user [.«服务系统不可用等损失»]
      { required := [.«天灾战乱罢工政府司法行动第三人不履行等不可抗力致系统失效»] }] (sources := [40003])

-- 控制 · 超合理控制攻击电信升级第三方疫情等致暂停迟延或故障时，平台声明免于承担服务系统不可用等损失
def paragraph_40831 : Clause :=
  clause 40831 "11.1.(iv)" "86ab2911bf8fcf50" [
    express .provider .disclaimer .user [.«服务系统不可用等损失»]
      { required := [.«超合理控制攻击电信升级第三方疫情等致暂停迟延或故障»] }] (sources := [40003])

-- 知产 · 双方对应的效果为网站及内容有受保护商业秘密与知识产权
def paragraph_41390 : Clause :=
  clause 41390 "12.1" "7d8c9f17281d0d05" [
    express .parties .effect .provider [.«网站及内容有受保护商业秘密与知识产权»]]

-- 标识 · 双方对应的效果为国际站标识受版权商标等保护
def paragraph_41534 : Clause :=
  clause 41534 "12.2" "b38bfffee6eacbea" [
    express .parties .effect .provider [.«国际站标识受版权商标等保护»],
    express .user .ban .provider [.«复制修改使用发布所列标识»] { excluded := [.«获得授权»] }]

-- 发送 · 向平台法律通知时，用户应书面面交快递或挂号寄香港指定法务地址
def paragraph_41883 : Clause :=
  clause 41883 "13.1.1" "3c9fb0bf45dbf53f" [
    express .user .duty .provider [.«书面面交快递或挂号寄香港指定法务地址»] { required := [.«向平台法律通知»] },
    express .parties .effect .provider [.«对平台通知生效»] { required := [.«依指定方式平台收到»] }]

-- 通知 · 面交或按最后地址快递挂号传真电邮或免费公开区域公告时，双方对应的效果为对用户通知生效
def paragraph_42255 : Clause :=
  clause 42255 "13.1.2" "50960da044c7945a" [
    express .parties .effect .provider [.«对用户通知生效»]
      { alternatives := [.«面交或按最后地址快递挂号传真电邮», .«免费公开区域公告»] }]

-- 发出 · 平台能证明向该用户发出实体或电子沟通时，用户对应的效果为视为收到通知
def paragraph_42687 : Clause :=
  clause 42687 "13.1.2.a)" "f12a9500f29d745b" [
    express .user .effect .provider [.«视为收到通知»]
      { required := [.«平台能证明向该用户发出实体或电子沟通»] }] (sources := [42255])

-- 公告 · 免费公开区域公告时，用户对应的效果为视为收到通知
def paragraph_42816 : Clause :=
  clause 42816 "13.1.2.b)" "b30fcbb2554090fe" [
    express .user .effect .provider [.«视为收到通知»] { required := [.«免费公开区域公告»] }] (sources := [42255])

-- 书面 · 用户对应的效果为同意电子协议通知要求披露等满足书面要求
def paragraph_42936 : Clause :=
  clause 42936 "13.1.3" "2f6ad2336666240e" [
    express .user .effect .provider [.«同意电子协议通知要求披露等满足书面要求»]]

-- 监测 · 平台对应的效果为自动结合人工监测用户发布
def paragraph_43155 : Clause :=
  clause 43155 "13.1.4" "faaa1533732dbcbb" [
    express .provider .effect .user [.«自动结合人工监测用户发布»],
    express .provider .duty .user [.«移除网站内容»] { required := [.«非法内容»] }]

-- 暂停 · 违反国际站规则时，平台有权暂停服务
def paragraph_43307 : Clause :=
  clause 43307 "13.1.5" "f8496c076e7215f7" [
    express .provider .power .user [.«暂停服务»] { required := [.«违反国际站规则»] }] (needs := ["国际站规则"])

-- 量 · 决定是否依13条暂停服务时，平台应考虑特定时期明显违法内容或通知无据投诉量
def paragraph_43500 : Clause :=
  clause 43500 "13.1.5.(i)" "b53a6d70dec35cd9" [
    express .provider .duty .user [.«考虑特定时期明显违法内容或通知无据投诉量»]
      { required := [.«决定是否依13条暂停服务»] }] (sources := [43307])

-- 比 · 决定是否依13条暂停服务时，平台应考虑同期该项相对总量比例
def paragraph_43649 : Clause :=
  clause 43649 "13.1.5.(ii)" "b082f565a9a633a7" [
    express .provider .duty .user [.«考虑同期该项相对总量比例»]
      { required := [.«决定是否依13条暂停服务»] }] (sources := [43307])

-- 程度 · 决定是否依13条暂停服务时，平台应考虑内容性质后果等滥用严重度
def paragraph_43829 : Clause :=
  clause 43829 "13.1.5.(iii)" "629c6d98fad1c0a6" [
    express .provider .duty .user [.«考虑内容性质后果等滥用严重度»]
      { required := [.«决定是否依13条暂停服务»] }] (sources := [43307])

-- 意图 · 决定是否依13条暂停服务且意图足够明显时，平台应考虑用户明显意图
def paragraph_43953 : Clause :=
  clause 43953 "13.1.5.(iv)" "7e943aa41a57723f" [
    express .provider .duty .user [.«考虑用户明显意图»]
      { required := [.«决定是否依13条暂停服务», .«意图足够明显»] }] (sources := [43307])

-- 举报 · 认为特定信息违法时，用户可经举报违规入口联络客服
def paragraph_44051 : Clause :=
  clause 44051 "13.2.1" "481816cfd6bae836" [
    express .user .permission .provider [.«经举报违规入口联络客服»] { required := [.«认为特定信息违法»] }]

-- 理由 · 提交违法内容通知时，用户应充分说明违法理由
def paragraph_44270 : Clause :=
  clause 44270 "13.2.1.(a)" "f148e57350a37a27" [
    express .user .duty .provider [.«充分说明违法理由»] { required := [.«提交违法内容通知»] }] (sources := [44051])

-- 定位 · 提交违法内容通知时，用户应给出精确电子位置及必要辅助标识
def paragraph_44396 : Clause :=
  clause 44396 "13.2.1.(b)" "f67e2489ad6eb505" [
    express .user .duty .provider [.«给出精确电子位置及必要辅助标识»]
      { required := [.«提交违法内容通知»] }] (sources := [44051])

-- 声明 · 提交违法内容通知时，用户应确认善意相信指称信息准确完整
def paragraph_44602 : Clause :=
  clause 44602 "13.2.1.(c)" "dcd8a3857f4d7b11" [
    express .user .duty .provider [.«确认善意相信指称信息准确完整»]
      { required := [.«提交违法内容通知»] }] (sources := [44051])

-- 回应 · 通知含电子联系方式时，平台应确认收件
def paragraph_44733 : Clause :=
  clause 44733 "13.2.2" "19d9f41cd66c3335" [
    express .provider .duty .user [.«确认收件»] { required := [.«通知含电子联系方式»] },
    express .provider .duty .user [.«告知决定和可能救济»] { required := [.«已审通知»] }]

-- 投诉 · 已提通知且获告决定后六个月内时，用户可经帮助中心投诉
def paragraph_45086 : Clause :=
  clause 45086 "13.2.3" "52b7e4e9cf339b71" [
    express .user .permission .provider [.«经帮助中心投诉»] { required := [.«已提通知», .«获告决定后六个月内»] },
    express .provider .duty .user [.«告知投诉决定和庭外等救济»] { required := [.«已投诉»] },
    express .provider .power .user [.«暂停受理通知投诉»] { required := [.«频繁明显无据投诉或通知», .«事先警告»] }]

-- 庭外 · 已提通知或已投诉时，用户可选择认证庭外机构解决有关决定争议
def paragraph_45971 : Clause :=
  clause 45971 "13.2.4" "7faec7dd0ed68a3d" [
    express .user .permission .provider [.«选择认证庭外机构解决有关决定争议»] { alternatives := [.«已提通知», .«已投诉»] },
    express .parties .duty .provider [.«善意参与解决»] { required := [.«已选认证庭外机构»] }]

-- 仲裁 · 第十四条定义争议时，双方应仲裁解决争议
def paragraph_46429 : Clause :=
  clause 46429 "14.1" "be3f4fbfcd356587" [
    express .parties .duty .provider [.«仲裁解决争议»] { required := [.«第十四条定义争议»] }]

-- 合同 · 本条款相关含成立解释效力履行违约终止时，双方对应的效果为属第十四条争议
def paragraph_46519 : Clause :=
  clause 46519 "14.1.(i)" "74196397caeb96e8" [
    express .parties .effect .provider [.«属第十四条争议»]
      { required := [.«本条款相关含成立解释效力履行违约终止»] }] (sources := [46429])

-- 使用 · 使用网站服务争议时，双方对应的效果为属第十四条争议
def paragraph_46660 : Clause :=
  clause 46660 "14.1.(ii)" "cf84036d3a572cfb" [
    express .parties .effect .provider [.«属第十四条争议»]
      { required := [.«使用网站服务争议»] }] (sources := [46429])

-- 法定 · 本条款使用或法律相关非合同义务争议时，双方对应的效果为属第十四条争议
def paragraph_46721 : Clause :=
  clause 46721 "14.1.(iii)" "4603c4663daca0ee" [
    express .parties .effect .provider [.«属第十四条争议»]
      { required := [.«本条款使用或法律相关非合同义务争议»] }] (sources := [46429])

-- 管辖 · 仲裁约定存在效力范围适用或管辖可受理性争议时，双方对应的效果为属第十四条争议
def paragraph_46908 : Clause :=
  clause 46908 "14.1.(iv)" "7e78539c479987c3" [
    express .parties .effect .provider [.«属第十四条争议»] { required := [.«仲裁约定存在效力范围适用或管辖可受理性争议»] },
    express .parties .effect .provider [.«仲裁为唯一救济»]
      { required := [.«第十四条定义争议»] }] (sources := [46429])

-- 前置 · 第十四条定义争议时，双方应先尝试协商
def paragraph_47266 : Clause :=
  clause 47266 "14.2" "7f699b94ba70f9cd" [
    express .parties .duty .provider [.«先尝试协商»] { required := [.«第十四条定义争议»] },
    express .parties .duty .provider [.«提交HKIAC依提交时规则香港为仲裁地英语终局仲裁»]
      { required := [.«第十四条定义争议», .«依十三条送达书面争议通知后三十天未解»] },
    express .parties .effect .provider [.«独任仲裁»]
      { required := [.«依本条仲裁»],
        excluded := [.«争议额超过一百万美元»] },
    express .parties .effect .provider [.«三名仲裁员»] { required := [.«依本条仲裁», .«争议额超过一百万美元»] },
    express .parties .effect .provider [.«仲裁员费用开支按附表三»]
      { required := [.«依本条仲裁»] }] (sources := [46429])
    (needs := ["HKIAC机构仲裁规则"])

-- 保密 · 依本条仲裁，排除法律要求或各方事先书面同意时，双方不得披露仲裁存在内容结果
def paragraph_48202 : Clause :=
  clause 48202 "14.3" "fb3dba1a02b4dc24" [
    express .parties .ban .provider [.«披露仲裁存在内容结果»]
      { required := [.«依本条仲裁»],
        excluded := [.«法律要求», .«各方事先书面同意»] },
    express .external .ban .provider [.«披露仲裁存在内容结果»]
      { required := [.«依本条仲裁», .«仲裁员»],
        excluded := [.«法律要求», .«各方事先书面同意»] },
    express .parties .permission .provider [.«向有管辖权法院申请执行»] { required := [.«本条仲裁裁决»] },
    express .parties .priority .provider [.«本条仲裁协议适用香港法»]
      (takesPriority := ["AI模式第14.3条"])] (sources := [46429])
    (needs := ["AI模式第14.3条"])

-- 个别 · 第十四条定义争议时，双方应仅以个人身份提交
def paragraph_48686 : Clause :=
  clause 48686 "14.4" "64b73a2e4b607340" [
    express .parties .duty .provider [.«仅以个人身份提交»] { required := [.«第十四条定义争议»] },
    express .parties .ban .provider [.«作为代表原告或集体成员集体共同仲裁»]
      { required := [.«第十四条定义争议»] }] (sources := [46429])

-- 完整 · 双方对应的效果为构成完整约定替代同事项先前口头书面约定并受附加协议制约
def paragraph_48874 : Clause :=
  clause 48874 "15.1" "9922a0c0f11fbf3f" [
    express .parties .effect .provider [.«构成完整约定替代同事项先前口头书面约定并受附加协议制约»]] (needs := ["附加协议"])

-- 关系 · 双方对应的效果为独立缔约不成立代理合伙合资雇佣特许
def paragraph_49146 : Clause :=
  clause 49146 "15.2" "0d729103f3304f19" [
    express .parties .effect .provider [.«独立缔约不成立代理合伙合资雇佣特许»]]

-- 分割 · 条款被认定无效或不可执行时，双方对应的效果为删除该项其余继续有效执行
def paragraph_49336 : Clause :=
  clause 49336 "15.3" "858b1e09a3def0ed" [
    express .parties .effect .provider [.«删除该项其余继续有效执行»] { required := [.«条款被认定无效或不可执行»] }]

-- 标题 · 双方对应的效果为标题仅参考不界定解释范围
def paragraph_49508 : Clause :=
  clause 49508 "15.4" "527f2ac8d385b69a" [
    express .parties .effect .provider [.«标题仅参考不界定解释范围»]]

-- 弃权 · 平台对应的效果为未行权或未追究不构成放弃及于后续类似违约
def paragraph_49640 : Clause :=
  clause 49640 "15.5" "7fb95c4f6230d0f7" [
    express .provider .effect .user [.«未行权或未追究不构成放弃及于后续类似违约»]]

-- 转让 · 平台有权转让全部权利利益义务给任何人
def paragraph_49890 : Clause :=
  clause 49890 "15.6" "7fb346bbe0ea4c0c" [
    express .provider .power .user [.«转让全部权利利益义务给任何人»],
    express .user .ban .provider [.«全部或部分转让协议»]]

-- 法律 · 双方对应的效果为签署履行解释争议解决适用香港法
def paragraph_50188 : Clause :=
  clause 50188 "15.7" "abc4f5b7618ea8bf" [
    express .parties .effect .provider [.«签署履行解释争议解决适用香港法»]]

-- 反馈 · 用户可向客服反馈咨询
def paragraph_50329 : Clause :=
  clause 50329 "15.8" "7b43f6b2d853ccaa" [
    express .user .permission .provider [.«向客服反馈咨询»]]

-- 订阅 · 支付订阅费时，用户对应的效果为确认订阅受附件及主条款约束
def paragraph_50613 : Clause :=
  clause 50613 "@50613" "0e3d6e805d375d4b" [
    express .user .effect .provider [.«确认订阅受附件及主条款约束»] { required := [.«支付订阅费»] }]

-- 步骤 · 个人订阅时，用户应先创账户按指引完成订阅
def paragraph_50790 : Clause :=
  clause 50790 "附录1" "57d00a5cfb895a2b" [
    express .user .duty .provider [.«先创账户按指引完成订阅»] { required := [.«个人订阅»] }]

-- 说明 · 平台应订购时说明内容功能服务和期限
def paragraph_50970 : Clause :=
  clause 50970 "附录2" "ab4e4ff9459fd7fc" [
    express .provider .duty .user [.«订购时说明内容功能服务和期限»],
    express .provider .power .user [.«变更内容功能服务»],
    express .provider .disclaimer .user [.«持续提供特定内容功能服务»]]

-- 费用 · 书面例外处原拼写为 Alibaba.com.com
def paragraph_51406 : Clause :=
  clause 51406 "附录3" "eb3cc516aa2b4440" [
    express .user .possibility .provider [.«访问服务功能可能收费»],
    express .user .duty .provider [.«付附件二适用费用»] { excluded := [.«另有平台书面通知»] },
    express .provider .effect .user [.«费外依法计税按账户姓名地址定税务供应地»],
    express .user .duty .provider [.«全额支付不扣政府征费»] { excluded := [.«依法扣缴»] },
    express .user .duty .provider [.«补足净收到发票金额»] { required := [.«依法扣缴»] }]

-- 账单 · 购买访问权限时，用户应提供完整准确账单信息
def paragraph_52289 : Clause :=
  clause 52289 "附录4" "9bdaed078b7e3345" [
    express .user .duty .provider [.«提供完整准确账单信息»] { required := [.«购买访问权限»] },
    express .provider .permission .user [.«向付款方式收取费用和税»] { required := [.«购买访问权限»] },
    express .provider .permission .user [.«定期收取费用和税»] { alternatives := [.«周期收费», .«按用量收费»] }]

-- 经销 · 经销商订阅时，用户应向应用经销商付款
def paragraph_52775 : Clause :=
  clause 52775 "附录5" "f4ef1ae58b162763" [
    express .user .duty .external [.«向应用经销商付款»] { required := [.«经销商订阅»] },
    express .parties .priority .provider [.«经销商支付账单退款规则取代本条款»]
      { required := [.«经销商订阅»] }
      (takesPriority := ["附件一第5条"]),
    express .parties .effect .provider [.«付款不可退»] { excluded := [.«条款明确例外», .«法律要求退款», .«经销商订阅»] },
    express .user .advice .provider [.«下单前核对参阅定价»]] (needs := ["附件一第5条", "经销商支付账单退款条款"])

-- 管理 · 网站唯一渠道按字面或与第12项协调解释
def paragraph_53377 : Clause :=
  clause 53377 "附录6" "b2e84a01e44c42a3" [
    express .user .ban .provider [.«经站外修改含取消»] (reading := .siteOnly),
    express .user .ban .provider [.«经站外修改含取消»]
      { excluded := [.«经销商渠道取消»] } (reading := .resellerRoute),
    express .parties .effect .provider [.«两账户自动关联»] { required := [.«用国际站凭据注册Accio»] },
    express .parties .effect .provider [.«修改自动同时适用于AI模式与Accio»]
      { required := [.«用国际站凭据注册Accio», .«订阅已修改»] },
    express .parties .effect .provider [.«共享套餐总量»] { required := [.«用国际站凭据注册Accio»] }]

-- 变价 · 本项指向第11条取消，同看第12条渠道
def paragraph_53971 : Clause :=
  clause 53971 "附录7" "9fbec3c61774fa75" [
    express .user .duty .provider [.«每期开始预付平台或经销商»] { required := [.«订阅»] },
    express .provider .power .user [.«调整订阅费»],
    express .provider .ban .user [.«改变当前期内适用费用»],
    express .provider .duty .user [.«提前通知»] { required := [.«涨价»] },
    express .user .effect .provider [.«同意涨价»]
      { required := [.«涨价»],
        excluded := [.«涨价续期前依第十一项取消»] }]

-- 附费 · 平台有权提高费用或提供付费附加功能
def paragraph_54738 : Clause :=
  clause 54738 "附录8" "9daddafc961629fa" [
    express .provider .power .user [.«提高费用或提供付费附加功能»],
    express .provider .duty .user [.«扣前提供审查接受机会»] { required := [.«收取附加费»] },
    express .provider .power .user [.«终止服务功能访问»] { required := [.«不接受附加费»] }]

-- 差错 · 平台声明免于承担第三方支付处理技术错误迟延等问题
def paragraph_55173 : Clause :=
  clause 55173 "附录9" "96f290bd2020fcef" [
    express .provider .disclaimer .user [.«第三方支付处理技术错误迟延等问题»]]

-- 续订 · 付费订阅，排除已取消订阅时，双方对应的效果为平台或经销商预定日扣费等长连续续订
def paragraph_55326 : Clause :=
  clause 55326 "附录10" "375e4b792936d4b3" [
    express .parties .effect .provider [.«平台或经销商预定日扣费等长连续续订»]
      { required := [.«付费订阅»],
        excluded := [.«已取消订阅»] },
    express .provider .duty .user [.«订购时告知»] { required := [.«有最低期限»] },
    express .user .advice .provider [.«查阅定价政策»]]

-- 取消 · 末日前二十四小时与示例次月起点前二十四小时分读
def paragraph_56080 : Clause :=
  clause 56080 "附录11" "7dc49a4167acf35f" [
    express .user .duty .provider [.«末日起点前至少二十四小时取消»]
      { required := [.«欲免续期扣费»] } (reading := .lastDayStart),
    express .user .duty .provider [.«到期前至少二十四小时取消»]
      { required := [.«欲免续期扣费»] } (reading := .termExpiry),
    express .parties .effect .provider [.«不退费且已付期内保持访问»] { required := [.«取消付费订阅»] }]

-- 渠道 · 网站订阅且符合附件二定价政策时，用户可通过提供方式无理由取消
def paragraph_56687 : Clause :=
  clause 56687 "附录12" "91c9aaa4cf76c72d" [
    express .user .permission .provider [.«通过提供方式无理由取消»] { required := [.«网站订阅», .«符合附件二定价政策»] },
    express .user .duty .provider [.«依经销商条款经经销商取消»] { required := [.«经销商订阅», .«拟取消订阅»] },
    express .user .advice .provider [.«查经销商官方说明»] { required := [.«经销商订阅»] }] (needs := ["应用经销商条款"])

-- 组成 · 双方对应的效果为完整协议含条款使用隐私附件其他政策且相对方为Accio公司或杭州国际信息技术或两者
def paragraph_57175 : Clause :=
  clause 57175 "附录13" "45335023039ec070" [
    express .parties .effect .provider [.«完整协议含条款使用隐私附件其他政策且相对方为Accio公司或杭州国际信息技术或两者»],
    express .parties .effect .provider [.«并入各项仍有效»] { excluded := [.«订阅协议明文取代修改废止»] },
    express .parties .duty .provider [.«在明文内尽量作有效可执行解释»]
      { required := [.«订阅约定与完整协议冲突»] }]
    (needs := ["国际站使用条款@AIU", "隐私政策", "其他平台政策"])

-- 续费 · 排除用户明确取消自动续订时，双方对应的效果为每计费期末自动续订
def paragraph_58094 : Clause :=
  clause 58094 "@58094" "dbdccc8024c887df" [
    express .parties .effect .provider [.«每计费期末自动续订»] { excluded := [.«用户明确取消自动续订»] }]

-- 生效 · 提出取消时，双方对应的效果为周期结束后取消生效
def paragraph_58250 : Clause :=
  clause 58250 "@58250" "8f3c3511acdfd9ec" [
    express .parties .effect .provider [.«周期结束后取消生效»] { required := [.«提出取消»] },
    express .parties .effect .provider [.«剩余不退款»] { required := [.«到期前取消»] }]

-- 降级 · 用户不得当前周期内降级
def paragraph_58458 : Clause :=
  clause 58458 "@58458" "2ce2a721b046358e" [
    express .user .ban .provider [.«当前周期内降级»],
    express .user .advice .provider [.«本期末日前至少一天取消再订新套餐»] { required := [.«想要降级»] },
    express .parties .effect .provider [.«新套餐自动续订»]
      { required := [.«新订套餐»],
        excluded := [.«已取消订阅»] }]

-- 升级 · 同订阅期升档时，双方对应的效果为升级立即生效
def paragraph_58919 : Clause :=
  clause 58919 "附录4.a" "cbeaf6fa9267e248" [
    express .parties .effect .provider [.«升级立即生效»] { required := [.«同订阅期升档»] }]

-- 周期 · 同订阅期升档时，双方对应的效果为计费周期不变
def paragraph_58965 : Clause :=
  clause 58965 "附录4.b" "ed5d9315bc76d18b" [
    express .parties .effect .provider [.«计费周期不变»] { required := [.«同订阅期升档»] }]

-- 收费 · 同订阅期升档时，平台对应的效果为依本期剩余天数收高档比例价抵低档比例价
def paragraph_59005 : Clause :=
  clause 59005 "附录4.iii" "dac2863df69617c8" [
    express .provider .effect .user [.«依本期剩余天数收高档比例价抵低档比例价»] { required := [.«同订阅期升档»] }]

-- 额度 · 同订阅期升档时，平台应补入搜索权限差额
def paragraph_59185 : Clause :=
  clause 59185 "附录4.iv" "7ec5613a86efe85f" [
    express .provider .duty .user [.«补入搜索权限差额»] { required := [.«同订阅期升档»] }]

-- 升级 · 月转年时，双方对应的效果为升级立即生效
def paragraph_59308 : Clause :=
  clause 59308 "附录5.a" "cbeaf6fa9267e248" [
    express .parties .effect .provider [.«升级立即生效»] { required := [.«月转年»] }]

-- 周期 · 月转年时，双方对应的效果为升级日起重算计费周期
def paragraph_59354 : Clause :=
  clause 59354 "附录5.b" "3b8529249cf335aa" [
    express .parties .effect .provider [.«升级日起重算计费周期»] { required := [.«月转年»] }]

-- 收费 · 月转年时，平台对应的效果为收年度全价抵本期剩余天数月度比例价
def paragraph_59410 : Clause :=
  clause 59410 "附录5.iii" "e8d682cb252532d8" [
    express .provider .effect .user [.«收年度全价抵本期剩余天数月度比例价»] { required := [.«月转年»] }]

-- 额度 · 月转年时，平台应重置AI模式搜索量至套餐上限
def paragraph_59575 : Clause :=
  clause 59575 "附录5.iv" "59f0376fc8839803" [
    express .provider .duty .user [.«重置AI模式搜索量至套餐上限»] { required := [.«月转年»] }]

-- 旧版 · 平台有权调整套餐并对新客停售
def paragraph_59653 : Clause :=
  clause 59653 "@59653" "9a24831265a5fde0" [
    express .provider .power .user [.«调整套餐并对新客停售»],
    express .provider .duty .user [.«书面通知能否继续»] { required := [.«已订旧版»] },
    express .user .ban .provider [.«重订原旧版»] { required := [.«已取消旧版»] },
    express .user .permission .provider [.«随时订其他可用套餐»]]

-- 试用 · 用户不得同账户多次试用
def paragraph_60143 : Clause :=
  clause 60143 "@60143" "47921751c7210a50" [
    express .user .ban .provider [.«同账户多次试用»],
    express .parties .effect .provider [.«订阅立即终止未用权限没收»] { required := [.«试用中退免费»] },
    express .parties .effect .provider [.«试用立即终止转适用定价一至五项»] { required := [.«试用中入门专业商业档间升降»] }]

-- 取整 · 按比例计价时，平台对应的效果为向上取整至两位小数
def paragraph_60700 : Clause :=
  clause 60700 "@60700" "56545454a61ec5fd" [
    express .provider .effect .user [.«向上取整至两位小数»] { required := [.«按比例计价»] }]

def agreement : Agreement where
  version := "alibaba-alibabacom-aimode-us-2be0ff3ba231c1eb"
  operator := "Accio Global Technology PTE.LTD. 和／或 Hangzhou Alibaba International Information Technology Co., Ltd."
  clauses := [
    paragraph_44, paragraph_106, paragraph_721, paragraph_1704,
    paragraph_1792, paragraph_1978, paragraph_2202, paragraph_2359,
    paragraph_2705, paragraph_2974, paragraph_3407, paragraph_3535,
    paragraph_3700, paragraph_4036, paragraph_4335, paragraph_4525,
    paragraph_4825, paragraph_4995, paragraph_5188, paragraph_6056,
    paragraph_6172, paragraph_6215, paragraph_6298, paragraph_6386,
    paragraph_6466, paragraph_6559, paragraph_6656, paragraph_6806,
    paragraph_6996, paragraph_7037, paragraph_7219, paragraph_7568,
    paragraph_7987, paragraph_8006, paragraph_8270, paragraph_8904,
    paragraph_9150, paragraph_9326, paragraph_9935, paragraph_10147,
    paragraph_11975, paragraph_12344, paragraph_13141, paragraph_13186,
    paragraph_13520, paragraph_13826, paragraph_14004, paragraph_14450,
    paragraph_14811, paragraph_15314, paragraph_15508, paragraph_15791,
    paragraph_16180, paragraph_16684, paragraph_16886, paragraph_17558,
    paragraph_17719, paragraph_18547, paragraph_18598, paragraph_18738,
    paragraph_18825, paragraph_19151, paragraph_19376, paragraph_19582,
    paragraph_19701, paragraph_19928, paragraph_19981, paragraph_20143,
    paragraph_20380, paragraph_20498, paragraph_20541, paragraph_20583,
    paragraph_20741, paragraph_20900, paragraph_20962, paragraph_21233,
    paragraph_21358, paragraph_21434, paragraph_21531, paragraph_21630,
    paragraph_21782, paragraph_21892, paragraph_21931, paragraph_22139,
    paragraph_22267, paragraph_22487, paragraph_22685, paragraph_23009,
    paragraph_23118, paragraph_23703, paragraph_24206, paragraph_24397,
    paragraph_24642, paragraph_24696, paragraph_25170, paragraph_25399,
    paragraph_25596, paragraph_25759, paragraph_26077, paragraph_26639,
    paragraph_27277, paragraph_27471, paragraph_27521, paragraph_27571,
    paragraph_27635, paragraph_27674, paragraph_27768, paragraph_27840,
    paragraph_28094, paragraph_28362, paragraph_28492, paragraph_28654,
    paragraph_28819, paragraph_28950, paragraph_29760, paragraph_30309,
    paragraph_30751, paragraph_31148, paragraph_31427, paragraph_31618,
    paragraph_33338, paragraph_33847, paragraph_34272, paragraph_34402,
    paragraph_35352, paragraph_35831, paragraph_36764, paragraph_37728,
    paragraph_38104, paragraph_38162, paragraph_38326, paragraph_38637,
    paragraph_38721, paragraph_38788, paragraph_38877, paragraph_39213,
    paragraph_39359, paragraph_39726, paragraph_40003, paragraph_40230,
    paragraph_40268, paragraph_40377, paragraph_40831, paragraph_41390,
    paragraph_41534, paragraph_41883, paragraph_42255, paragraph_42687,
    paragraph_42816, paragraph_42936, paragraph_43155, paragraph_43307,
    paragraph_43500, paragraph_43649, paragraph_43829, paragraph_43953,
    paragraph_44051, paragraph_44270, paragraph_44396, paragraph_44602,
    paragraph_44733, paragraph_45086, paragraph_45971, paragraph_46429,
    paragraph_46519, paragraph_46660, paragraph_46721, paragraph_46908,
    paragraph_47266, paragraph_48202, paragraph_48686, paragraph_48874,
    paragraph_49146, paragraph_49336, paragraph_49508, paragraph_49640,
    paragraph_49890, paragraph_50188, paragraph_50329, paragraph_50613,
    paragraph_50790, paragraph_50970, paragraph_51406, paragraph_52289,
    paragraph_52775, paragraph_53377, paragraph_53971, paragraph_54738,
    paragraph_55173, paragraph_55326, paragraph_56080, paragraph_56687,
    paragraph_57175, paragraph_58094, paragraph_58250, paragraph_58458,
    paragraph_58919, paragraph_58965, paragraph_59005, paragraph_59185,
    paragraph_59308, paragraph_59354, paragraph_59410, paragraph_59575,
    paragraph_59653, paragraph_60143, paragraph_60700]

end Lean4Terms.Corporations.Alibaba.AlibabaCom.US.AIMode.Observed20261220H2be0ff3b
