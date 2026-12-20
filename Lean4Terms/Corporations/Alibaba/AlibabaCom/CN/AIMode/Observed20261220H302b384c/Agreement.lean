import Lean4Terms.Domains.Terms.Agreement

namespace Lean4Terms.Corporations.Alibaba.AlibabaCom.CN.AIMode.Observed20261220H302b384c

open Lean4Terms.Agreements

-- 阅读 · 用户被建议仔细阅读条款
def paragraph_27 : Clause :=
  clause 27 "@27" "82c19a6fcf76677a" [
    express .user .advice .provider [.«仔细阅读条款»]]

-- 范围 · 双方对应的效果为网站为国际站AI模式网页移动端、与第二条所定主体缔结约束性协议
def paragraph_40 : Clause :=
  clause 40 "@40" "9de5f1090b6b8698" [
    express .parties .effect .provider [.«网站为国际站AI模式网页移动端», .«与第二条所定主体缔结约束性协议»]]

-- 并入 · 双方对应的效果为服务受国际站使用条款本文及其他规则约束
def paragraph_240 : Clause :=
  clause 240 "1.1" "8a2721393716fb2c" [
    express .parties .effect .provider [.«服务受国际站使用条款本文及其他规则约束»],
    express .user .effect .provider [.«接受条款并受约束»] { required := [.«访问并使用网站和服务»] },
    express .user .ban .provider [.«访问使用网站服务»] { required := [.«不接受全部条款»] },
    express .user .duty .provider [.«同意遵守用户授权协议»]
      { required := [.«用国际站凭据注册并关联Accio»] }]
    (needs := ["国际站使用条款@AIC", "用户授权协议@AIA", "其他网站规则"])

-- 资格 · 下列任一情形排除接受与使用
def paragraph_488 : Clause :=
  clause 488 "1.2" "26dfd37f4f1a185d" [] (reason := "下列任一情形排除接受与使用")

-- 年龄 · 未达订约法龄时，用户不得访问使用网站服务、接受条款
def paragraph_524 : Clause :=
  clause 524 "1.2.(a)" "a7bca156827c93b7" [
    express .user .ban .provider [.«访问使用网站服务», .«接受条款»]
      { required := [.«未达订约法龄»] }] (sources := [488])

-- 法限 · 香港居住地访问地等法律不许接收服务时，用户不得访问使用网站服务、接受条款
def paragraph_592 : Clause :=
  clause 592 "1.2.(b)" "0862bd09c4bc2266" [
    express .user .ban .provider [.«访问使用网站服务», .«接受条款»]
      { required := [.«香港居住地访问地等法律不许接收服务»] }] (sources := [488])

-- 身份 · 中文依原句或参英文补入否定，保留两种读法
def paragraph_660 : Clause :=
  clause 660 "1.2.(c)" "6efb2c1c6584e824" [
    express .user .ban .provider [.«访问使用网站服务», .«接受条款»]
      { required := [.«企业或专业身份»] } (reading := .literalRole),
    express .user .ban .provider [.«访问使用网站服务», .«接受条款»]
      { excluded := [.«企业或专业身份»] } (reading := .omittedNot),
    express .user .effect .provider [.«知悉不面向个人消费者»]] (sources := [488]) (needs := ["英文AI模式条款@AIO"])

-- 修订 · 平台有权随时在站公示修订条款
def paragraph_704 : Clause :=
  clause 704 "1.3" "8d2a87a48be04b09" [
    express .provider .power .user [.«随时在站公示修订条款»],
    express .provider .duty .user [.«在站公布通知»] { required := [.«重大变更»] },
    express .user .effect .provider [.«同意修订适用»] { required := [.«继续访问或使用»] }]

-- 译文 · 平台提供译文时，双方适用顺序为使用访问以英文为准
def paragraph_813 : Clause :=
  clause 813 "1.4" "02d5cc87c105538d" [
    express .parties .priority .provider [.«使用访问以英文为准»]
      { required := [.«平台提供译文»] }
      (takesPriority := ["英文使用条款"])]
    (needs := ["英文使用条款"])

-- 补充 · 用户可能需与平台或关联方另签线上线下协议
def paragraph_883 : Clause :=
  clause 883 "1.5" "9c2e6166ffa80c79" [
    express .user .possibility .provider [.«需与平台或关联方另签线上线下协议»],
    express .parties .priority .provider [.«仅有关服务功能优先附加协议»]
      { required := [.«附加协议与条款冲突»] }
      (takesPriority := ["冲突服务的附加协议"])]
    (needs := ["冲突服务的附加协议"])

-- 修改 · 排除授权人员书面修改时，双方不得其他方式更改条款
def paragraph_1013 : Clause :=
  clause 1013 "1.6" "48d325d8314a66cd" [
    express .parties .ban .provider [.«其他方式更改条款»] { excluded := [.«授权人员书面修改»] }]

-- 主体 · 双方对应的效果为Accio公司或杭州海外信息技术或两者签约
def paragraph_1054 : Clause :=
  clause 1054 "2.1" "91b8f9446507ef0f" [
    express .parties .effect .provider [.«Accio公司或杭州海外信息技术或两者签约»]]

-- 付费 · 中文按限制付费用户本身，英文另读
def paragraph_1130 : Clause :=
  clause 1130 "2.2" "5ccc6c21e6db2e94" [
    express .user .duty .provider [.«先注册会员»] { required := [.«使用指定服务»] },
    express .provider .power .user [.«不预告限制付费者访问使用或另设条件»]]

-- 差异 · 平台可能各地区服务范围不同
def paragraph_1239 : Clause :=
  clause 1239 "2.3" "3a34af228edf9893" [
    express .provider .possibility .user [.«各地区服务范围不同»],
    express .provider .disclaimer .user [.«保证特定服务或同等功能»]]

-- 分层 · 平台有权限制拒绝或分级提供
def paragraph_1303 : Clause :=
  clause 1303 "2.4" "7860d32f521271c8" [
    express .provider .power .user [.«限制拒绝或分级提供»]]

-- 调整 · 平台有权无须预告推出调整升级设限暂停或停止
def paragraph_1357 : Clause :=
  clause 1357 "2.5" "9e1c43ddc3e80686" [
    express .provider .power .user [.«无须预告推出调整升级设限暂停或停止»],
    express .provider .ban .user [.«实质不利影响付费享用»] { required := [.«付费服务»] }]

-- 关联 · 相关主体可能代表平台提供部分服务
def paragraph_1465 : Clause :=
  clause 1465 "2.6" "eee253755133e7b1" [
    express .group .possibility .user [.«代表平台提供部分服务»]]

-- 订阅 · 订阅AI模式套餐时，用户被建议查阅附件一订阅协议
def paragraph_1510 : Clause :=
  clause 1510 "2.7" "26f1feecb1178360" [
    express .user .advice .provider [.«查阅附件一订阅协议»] { required := [.«订阅AI模式套餐»] }]

-- 信息 · 传输信息时，用户承担的责任为对真实合法无害有效负责
def paragraph_1568 : Clause :=
  clause 1568 "3.1" "be624e0c1be006df" [
    express .user .liability .provider [.«对真实合法无害有效负责»] { required := [.«传输信息»] },
    express .user .liability .provider [.«独担法律责任»]
      { required := [.«传输信息»],
        excluded := [.«法律另有规定»] },
    express .user .ban .provider [.«利用服务危及国家公共利益扰序侵权等违法»]]

-- 安全 · 用户不得传输危及国家安全泄密颠覆分裂内容
def paragraph_1742 : Clause :=
  clause 1742 "3.1(1)" "7746f826a99cfc96" [
    express .user .ban .provider [.«传输危及国家安全泄密颠覆分裂内容»] (ways := [.input])] (sources := [1568])

-- 荣誉 · 用户不得传输损害国家荣誉利益内容
def paragraph_1775 : Clause :=
  clause 1775 "3.1(2)" "7f01dca269c759dd" [
    express .user .ban .provider [.«传输损害国家荣誉利益内容»] (ways := [.input])] (sources := [1568])

-- 民族 · 用户不得传输煽动民族仇恨歧视破坏团结内容
def paragraph_1790 : Clause :=
  clause 1790 "3.1(3)" "12e54d135b53f59c" [
    express .user .ban .provider [.«传输煽动民族仇恨歧视破坏团结内容»] (ways := [.input])] (sources := [1568])

-- 宗教 · 用户不得传输破坏宗教政策宣扬邪教迷信内容
def paragraph_1814 : Clause :=
  clause 1814 "3.1(4)" "d7b277aa42afad30" [
    express .user .ban .provider [.«传输破坏宗教政策宣扬邪教迷信内容»] (ways := [.input])] (sources := [1568])

-- 秩序 · 用户不得传输谣言扰乱社会秩序破坏稳定内容
def paragraph_1838 : Clause :=
  clause 1838 "3.1(5)" "48359b472636defd" [
    express .user .ban .provider [.«传输谣言扰乱社会秩序破坏稳定内容»] (ways := [.input])] (sources := [1568])

-- 暴力 · 用户不得传输淫秽色情赌博暴力凶杀恐怖教唆内容
def paragraph_1862 : Clause :=
  clause 1862 "3.1(6)" "cc6145cc6df77ab1" [
    express .user .ban .provider [.«传输淫秽色情赌博暴力凶杀恐怖教唆内容»] (ways := [.input])] (sources := [1568])

-- 人身 · 用户不得传输侮辱诽谤侵害他人权益内容
def paragraph_1892 : Clause :=
  clause 1892 "3.1(7)" "4818103f053bbb44" [
    express .user .ban .provider [.«传输侮辱诽谤侵害他人权益内容»] (ways := [.input])] (sources := [1568])

-- 其他 · 用户不得传输其他违法或违反公序良俗社会道德内容
def paragraph_1914 : Clause :=
  clause 1914 "3.1(8)" "efb2239fa05b181c" [
    express .user .ban .provider [.«传输其他违法或违反公序良俗社会道德内容»] (ways := [.input])] (sources := [1568])

-- 守法 · 访问或使用时，用户应遵守适用法律法规
def paragraph_1952 : Clause :=
  clause 1952 "3.2" "75f7fae4387f76c0" [
    express .user .duty .provider [.«遵守适用法律法规»] { required := [.«访问或使用»] }]

-- 确认 · 用户承诺信息限制并确认平台裁量
def paragraph_2002 : Clause :=
  clause 2002 "3.3" "56ff202060964831" [] (reason := "用户承诺信息限制并确认平台裁量")

-- 机密 · 用户不得传输披露机密敏感或未经授权个人信息
def paragraph_2017 : Clause :=
  clause 2017 "3.3(1)" "a7dd2c4158af0bcd" [
    express .user .ban .provider [.«传输披露机密敏感或未经授权个人信息»]] (sources := [2002])

-- 限制 · 原文指向第2条使用规范，该条标题为服务的提供
def paragraph_2063 : Clause :=
  clause 2063 "3.3(2)" "7247924212c68c75" [
    express .provider .power .user [.«自行判断是否涉嫌违反第二条并决定暂停终止或其他限制»]
      { required := [.«依法依约»] }] (sources := [2002])

-- 选择 · 法律允许且考虑体验规则发展等时，平台有权择定用户功能整合与暂停终止提供
def paragraph_2147 : Clause :=
  clause 2147 "3.3(3)" "fd2b092e0ce0b737" [
    express .provider .power .user [.«择定用户功能整合与暂停终止提供»]
      { required := [.«法律允许», .«考虑体验规则发展等»] }] (sources := [2002])

-- 限制 · 下列网站内容利用限制
def paragraph_2249 : Clause :=
  clause 2249 "3.4" "066b8902a18acf7c" [] (reason := "下列网站内容利用限制")

-- 复制 · 用户不得复制转载下载再发布售卖传播转售站内内容
def paragraph_2257 : Clause :=
  clause 2257 "3.4.(A)" "a25c6d8e8447b66e" [
    express .user .ban .provider [.«复制转载下载再发布售卖传播转售站内内容»]] (sources := [2249])

-- 竞争 · 用户不得为竞争经营或商业利用复制汇编使用内容
def paragraph_2356 : Clause :=
  clause 2356 "3.4.(B)" "df5d39f414bfee0d" [
    express .user .ban .provider [.«为竞争经营或商业利用复制汇编使用内容»],
    express .user .ban .provider [.«系统检索建库»] { excluded := [.«书面许可检索»] },
    express .user .ban .provider [.«使用网站内容»] { required := [.«未明许用途»] }] (sources := [2249])

-- 隐私 · 用户被建议阅读隐私与授权协议
def paragraph_2545 : Clause :=
  clause 2545 "3.5" "b4c93915d9cdab6a" [
    express .user .advice .provider [.«阅读隐私与授权协议»]] (needs := ["国际站隐私政策", "用户授权协议@AIA"])

-- 排名 · 用户被建议查阅搜索排名规则
def paragraph_2628 : Clause :=
  clause 2628 "3.5.1" "2abed85693ef4899" [
    express .user .advice .provider [.«查阅搜索排名规则»]] (needs := ["搜索结果排名规则"])

-- 外站 · 平台可通过链接接口提供外站入口
def paragraph_2677 : Clause :=
  clause 2677 "3.6" "240b78b07276ac8f" [
    express .provider .permission .user [.«通过链接接口提供外站入口»],
    express .user .duty .provider [.«使用前阅读第三方条件与隐私»],
    express .provider .effect .user [.«不控制监看外站»],
    express .provider .disclaimer .user [.«外站及其提供内容产品服务»]]

-- 系统 · 用户不得损害平台或其他用户系统网络完整性、未经授权访问系统
def paragraph_2867 : Clause :=
  clause 2867 "3.7" "d2e7f5336fc4e28a" [
    express .user .ban .provider [.«损害平台或其他用户系统网络完整性», .«未经授权访问系统»]]

-- 授权 · 法律允许且发布展示用户内容时，平台可全球永久免费不可撤销多层再许可、展示传输分发复制出版编辑改编翻译衍生、移除部分含水印标记、任何现有未来媒介含第三方渠道使用
def paragraph_2954 : Clause :=
  clause 2954 "3.8" "3af5bd69244e7f15" [
    express .provider .permission .user [.«全球永久免费不可撤销多层再许可», .«展示传输分发复制出版编辑改编翻译衍生», .«移除部分含水印标记», .«任何现有未来媒介含第三方渠道使用»]
      { required := [.«法律允许», .«发布展示用户内容»] },
    express .group .permission .user [.«同范围使用与再许可»] { required := [.«法律允许», .«发布展示用户内容»] },
    express .user .duty .provider [.«保证有权授权且内容与许可使用含衍生不侵第三方权利»] { required := [.«授予内容许可»] },
    express .user .effect .provider [.«放弃向平台关联方受让人被许可人主张内容知识产权»]
      { required := [.«法律允许», .«服务相关使用»] },
    express .provider .duty .user [.«仅依法使用保存»] { required := [.«受数据保护法保护»] }]

-- 控制 · 用户对应的效果为控制个人信息
def paragraph_3459 : Clause :=
  clause 3459 "4.1" "9f90537dc66c8114" [
    express .user .effect .provider [.«控制个人信息»],
    express .provider .duty .user [.«依法及时受理处理访问复制更正补充删除请求»]
      { required := [.«收到个人信息请求»] }]
    (needs := ["国际站隐私政策"])

-- 非个人 · 传输披露非个人信息时，双方对应的效果为上传提交不转移权利
def paragraph_3563 : Clause :=
  clause 3563 "4.2" "41fa2346e2fce755" [
    express .parties .effect .provider [.«上传提交不转移权利»] { required := [.«传输披露非个人信息»] },
    express .provider .permission .user [.«使用非个人信息»]
      { required := [.«传输披露非个人信息», .«法律允许»],
        alternatives := [.«提供维护改进服务», .«执行用户指示», .«维护国家公众或相关人权益», .«法定要求»] }]

-- 第三方 · 用户知悉并接受第三方处理与风险约定
def paragraph_3728 : Clause :=
  clause 3728 "4.3" "dde182312c0992ea" [] (reason := "用户知悉并接受第三方处理与风险约定")

-- 使用 · 平台可能引入第三方服务
def paragraph_3743 : Clause :=
  clause 3743 "4.3(1)" "2b92e9061bede1ca" [
    express .provider .possibility .user [.«引入第三方服务»],
    express .parties .effect .provider [.«部分信息经第三方处理»]
      { required := [.«引入第三方服务»] }] (sources := [3728])

-- 权限 · 平台对应的效果为无权授予第三方服务权利或提供担保支持
def paragraph_3835 : Clause :=
  clause 3835 "4.3(2)" "1a1fe7257332e1ac" [
    express .provider .effect .user [.«无权授予第三方服务权利或提供担保支持»],
    express .user .permission .external [.«直接解决使用争议»]
      { required := [.«第三方服务争议»] }] (sources := [3728])

-- 停止 · 不愿其取得信息时，用户可停用第三方服务
def paragraph_3912 : Clause :=
  clause 3912 "4.3(3)" "1526aad557c88b77" [
    express .user .permission .provider [.«停用第三方服务»] { required := [.«不愿其取得信息»] },
    express .provider .duty .user [.«停止向该第三方传输信息»] { required := [.«停用第三方服务»] }] (sources := [3728])

-- 核查 · 双方对应的效果为第三方生成内容可能有误不代表平台观点建议承诺
def paragraph_3960 : Clause :=
  clause 3960 "4.3(4)" "d4aae141f3e32027" [
    express .parties .effect .provider [.«第三方生成内容可能有误不代表平台观点建议承诺»],
    express .user .duty .provider [.«先作必要核查»] { required := [.«使用第三方生成内容»] },
    express .provider .disclaimer .user [.«第三方生成内容准确完整可用性»]] (sources := [3728])

-- 侵权 · 平台声明免于承担保证第三方输出现在未来无侵权及相关争议
def paragraph_4073 : Clause :=
  clause 4073 "4.3(5)" "28b9af04493e87e2" [
    express .provider .disclaimer .user [.«保证第三方输出现在未来无侵权及相关争议»]] (sources := [3728])

-- 举报 · 排除条款另有明文时，平台声明免于承担用户针对第三方输出行为及后果
def paragraph_4176 : Clause :=
  clause 4176 "4.3(6)" "cc34eb5a32f48dba" [
    express .provider .disclaimer .user [.«用户针对第三方输出行为及后果»] { excluded := [.«条款另有明文»] },
    express .user .permission .provider [.«通过入口反馈»]
      { alternatives := [.«发现第三方输出侵权», .«发现第三方输出违法»] },
    express .provider .duty .user [.«及时受理处理并反馈»] { required := [.«接获上述举报»] }] (sources := [3728])

-- 赔偿 · 使用服务致损或使用第三方服务致损时，用户应全赔平台损失责任处罚
def paragraph_4299 : Clause :=
  clause 4299 "4.3(7)" "fafee39790beb017" [
    express .user .duty .provider [.«全赔平台损失责任处罚»]
      { alternatives := [.«使用服务致损», .«使用第三方服务致损»] }] (sources := [3728])

-- 变更 · 依法依约且为提供服务和保护消费者时，平台有权变更条款
def paragraph_4357 : Clause :=
  clause 4357 "5.1" "e8df40b0a5a6e534" [
    express .provider .power .user [.«变更条款»] { required := [.«依法依约», .«为提供服务和保护消费者»] }]

-- 改进 · 为改善体验完善服务时，平台有权变更升级修改转让服务功能开发新服务
def paragraph_4427 : Clause :=
  clause 4427 "5.2" "8558c75ea2b9577d" [
    express .provider .power .user [.«变更升级修改转让服务功能开发新服务»] { required := [.«为改善体验完善服务»] }]

-- 账户 · 使用指定服务时，用户应注册会员
def paragraph_4526 : Clause :=
  clause 4526 "6.1" "405804c8de582d66" [
    express .user .duty .provider [.«注册会员»] { required := [.«使用指定服务»] },
    express .user .ban .provider [.«同时注册多个会员账户»] { excluded := [.«平台批准»] },
    express .provider .power .user [.«取消终止账户»] { required := [.«有理由怀疑同时注册或控制多账户»] },
    express .provider .power .user [.«以任何理由拒绝注册»]]

-- 分配 · 完成注册时，平台应分配账户会员号及自选密码
def paragraph_4690 : Clause :=
  clause 4690 "6.2" "27579d5c4184b1d8" [
    express .provider .duty .user [.«分配账户会员号及自选密码»] { required := [.«完成注册»] }]

-- 保密 · 双方对应的效果为账号与凭据一一对应
def paragraph_4752 : Clause :=
  clause 4752 "6.3" "c366d9e5c63fa735" [
    express .parties .effect .provider [.«账号与凭据一一对应»],
    express .user .duty .provider [.«保密保障凭据安全»] { required := [.«注册会员»] },
    express .user .liability .provider [.«账户全部活动无论授权与否»] { required := [.«注册会员»] },
    express .user .ban .provider [.«分享转让允许他人包括同事使用账户或凭据»] { required := [.«注册会员»] },
    express .user .duty .provider [.«立即通知平台»]
      { required := [.«注册会员»],
        alternatives := [.«知悉擅用», .«发现账户安全问题»] }]

-- 拟制 · 账户下活动时，用户对应的效果为视为已授权
def paragraph_4962 : Clause :=
  clause 4962 "6.4" "e349afbd9fe449e9" [
    express .user .effect .provider [.«视为已授权»] { required := [.«账户下活动»] }]

-- 共用 · 原句名个用户未定数量，共享及多人使用按事实输入
def paragraph_5008 : Clause :=
  clause 5008 "6.5" "5cb7d866f8d936b3" [
    express .user .possibility .provider [.«导致不可弥补损害»] { required := [.«账户共用»] },
    express .user .liability .provider [.«赔平台关联方及人员全部损害含利润»] { required := [.«账户共用», .«造成损失»] },
    express .provider .disclaimer .user [.«相关损失»] { alternatives := [.«账户共用», .«未维护安全»] },
    express .provider .power .user [.«无责暂停或终止账户»] { alternatives := [.«账户共用», .«未维护安全»] }]

-- 声明 · 下两项适用于用户，地址项限企业会员
def paragraph_5241 : Clause :=
  clause 5241 "7.1" "9dd75d1451f25d8b" [] (reason := "下两项适用于用户，地址项限企业会员")

-- 权限 · 用户应保证具备接受授权和履约权力
def paragraph_5258 : Clause :=
  clause 5258 "7.1.(a)" "5fed16f25171b493" [
    express .user .duty .provider [.«保证具备接受授权和履约权力»]] (sources := [5241])

-- 目的 · 用户应保证仅为商业目的访问使用
def paragraph_5297 : Clause :=
  clause 5297 "7.1.(b)" "8ae6d39962b45d06" [
    express .user .duty .provider [.«保证仅为商业目的访问使用»]] (sources := [5241])

-- 地址 · 企业会员时，组织应注册地填主要营业地分支视为总机构
def paragraph_5323 : Clause :=
  clause 5323 "7.1.(c)" "b7b575cd1edb5251" [
    express .organization .duty .provider [.«注册地填主要营业地分支视为总机构»]
      { required := [.«企业会员»] }] (sources := [5241])

-- 资料 · 用户可能注册时需提供信息或材料
def paragraph_5404 : Clause :=
  clause 5404 "7.2" "2f14f48c71be5eda" [
    express .user .possibility .provider [.«注册时需提供信息或材料»]]

-- 质量 · 注册会员时，用户应保证注册及后续资料真实准确最新完整
def paragraph_5466 : Clause :=
  clause 5466 "7.2.(a)" "ac89a77bfa8b257d" [
    express .user .duty .provider [.«保证注册及后续资料真实准确最新完整»]
      { required := [.«注册会员»] }] (sources := [5404])

-- 维护 · 注册会员时，用户应及时维护修正以保持真实准确最新完整
def paragraph_5521 : Clause :=
  clause 5521 "7.2.(b)" "06c4b7af83c0c86a" [
    express .user .duty .provider [.«及时维护修正以保持真实准确最新完整»]
      { required := [.«注册会员»] }] (sources := [5404])

-- 联系 · 成为会员时，用户对应的效果为同意联系信息入库
def paragraph_5559 : Clause :=
  clause 5559 "7.3" "1f27a01fe6accc68" [
    express .user .effect .provider [.«同意联系信息入库»] { required := [.«成为会员»] },
    express .provider .permission .user [.«依隐私政策使用个人信息»] { required := [.«成为会员»] },
    express .group .permission .user [.«依隐私政策使用个人信息»]
      { required := [.«成为会员»] }]
    (needs := ["国际站隐私政策"])

-- 权利 · 会员对内容和交易权利的保证
def paragraph_5622 : Clause :=
  clause 5622 "7.4" "45520061d3ec0a71" [] (reason := "会员对内容和交易权利的保证")

-- 许可 · 发布展示提交用户内容时，用户应自行取得必要第三方许可
def paragraph_5639 : Clause :=
  clause 5639 "7.4.(a)" "2501b89787c065b2" [
    express .user .duty .provider [.«自行取得必要第三方许可»]
      { required := [.«发布展示提交用户内容»] }] (sources := [5622])

-- 侵权 · 发布展示提交用户内容时，用户应保证不侵第三方知识产权或其他人身财产权
def paragraph_5682 : Clause :=
  clause 5682 "7.4.(b)" "85857ffc532aa226" [
    express .user .duty .provider [.«保证不侵第三方知识产权或其他人身财产权»]
      { required := [.«发布展示提交用户内容»] }] (sources := [5622])

-- 内容 · 会员提交、展示和发布的内容须满足下列条件
def paragraph_5757 : Clause :=
  clause 5757 "7.5" "7312faf251037d44" [] (reason := "会员提交、展示和发布的内容须满足下列条件")

-- 正面 · 发布展示提交用户内容时，用户应保证内容真实准确完整合法
def paragraph_5793 : Clause :=
  clause 5793 "7.5.(a)" "65eef363bf544c6d" [
    express .user .duty .provider [.«保证内容真实准确完整合法»]
      { required := [.«发布展示提交用户内容»] }] (sources := [5757])

-- 误导 · 注册会员时，用户不得发布虚假误导欺诈内容
def paragraph_5809 : Clause :=
  clause 5809 "7.5.(b)" "d5f0cfa74ba46189" [
    express .user .ban .provider [.«发布虚假误导欺诈内容»] { required := [.«注册会员»] }] (sources := [5757])

-- 有害 · 注册会员时，用户不得发布诽谤威胁骚扰淫秽冒犯性露骨或有害未成年内容
def paragraph_5828 : Clause :=
  clause 5828 "7.5.(c)" "67bfa9edd1f58a40" [
    express .user .ban .provider [.«发布诽谤威胁骚扰淫秽冒犯性露骨或有害未成年内容»]
      { required := [.«注册会员»] }] (sources := [5757])

-- 歧视 · 注册会员时，用户不得发布或鼓励基于种族性别信仰国籍残疾性取向年龄的歧视
def paragraph_5872 : Clause :=
  clause 5872 "7.5.(d)" "1e652f6407cab5c9" [
    express .user .ban .provider [.«发布或鼓励基于种族性别信仰国籍残疾性取向年龄的歧视»]
      { required := [.«注册会员»] }] (sources := [5757])

-- 合同 · 注册会员时，用户不得内容违反条款或附加协议
def paragraph_5914 : Clause :=
  clause 5914 "7.5.(e)" "91575a4ecb7c369e" [
    express .user .ban .provider [.«内容违反条款或附加协议»] { required := [.«注册会员»] }] (sources := [5757])

-- 合规 · 注册会员时，用户不得内容违法或鼓励可能违法行为含出口消费者价格竞争广告
def paragraph_5935 : Clause :=
  clause 5935 "7.5.(f)" "7667d61c662436f2" [
    express .user .ban .provider [.«内容违法或鼓励可能违法行为含出口消费者价格竞争广告»]
      { required := [.«注册会员»] }] (sources := [5757])

-- 链接 · 注册会员时，用户不得直接间接链接含可能违规内容网站
def paragraph_6013 : Clause :=
  clause 6013 "7.5.(g)" "4ccef3294cd1ef30" [
    express .user .ban .provider [.«直接间接链接含可能违规内容网站»] { required := [.«注册会员»] }] (sources := [5757])

-- 行为 · 以下会员行为承诺各自独立
def paragraph_6048 : Clause :=
  clause 6048 "7.6" "191d6fd73920058c" [] (reason := "以下会员行为承诺各自独立")

-- 法规 · 注册会员时，用户应在站依法活动
def paragraph_6071 : Clause :=
  clause 6071 "7.6.(a)" "f22991e26bfab325" [
    express .user .duty .provider [.«在站依法活动»] { required := [.«注册会员»] }] (sources := [6048])

-- 协议 · 注册会员时，用户应遵守条款及附加协议
def paragraph_6096 : Clause :=
  clause 6096 "7.6.(b)" "c3f5823b48e77499" [
    express .user .duty .provider [.«遵守条款及附加协议»] { required := [.«注册会员»] }] (sources := [6048])

-- 欺诈 · 注册会员时，用户不得借服务欺诈含销赃盗卡
def paragraph_6120 : Clause :=
  clause 6120 "7.6.(c)" "a84430401a8a1666" [
    express .user .ban .provider [.«借服务欺诈含销赃盗卡»] { required := [.«注册会员»] }] (sources := [6048])

-- 冒充 · 注册会员时，用户不得冒充歪曲身份或关联
def paragraph_6170 : Clause :=
  clause 6170 "7.6.(d)" "9bbb806e304eef09" [
    express .user .ban .provider [.«冒充歪曲身份或关联»] { required := [.«注册会员»] }] (sources := [6048])

-- 骚扰 · 注册会员时，用户不得垃圾信息或钓鱼
def paragraph_6213 : Clause :=
  clause 6213 "7.6.(e)" "465193ac7b993c02" [
    express .user .ban .provider [.«垃圾信息或钓鱼»] { required := [.«注册会员»] }] (sources := [6048])

-- 违法 · 注册会员时，用户不得其他违法或鼓励教唆违法
def paragraph_6234 : Clause :=
  clause 6234 "7.6.(f)" "cbaf2b2f0083317e" [
    express .user .ban .provider [.«其他违法或鼓励教唆违法»] { required := [.«注册会员»] }] (sources := [6048])

-- 名录 · 注册会员时，用户不得复制利用或侵占平台专有目录数据库
def paragraph_6289 : Clause :=
  clause 6289 "7.6.(g)" "245a24081259a6ab" [
    express .user .ban .provider [.«复制利用或侵占平台专有目录数据库»]
      { required := [.«注册会员»] }] (sources := [6048])

-- 危害 · 注册会员时，用户不得使用破坏干扰截取或侵占软硬件数据和个人信息的病毒装置代码
def paragraph_6329 : Clause :=
  clause 6329 "7.6.(h)" "7733b33b3a2256da" [
    express .user .ban .provider [.«使用破坏干扰截取或侵占软硬件数据和个人信息的病毒装置代码»]
      { required := [.«注册会员»] }] (sources := [6048])

-- 完整 · 注册会员时，用户不得破坏数据系统网络完整性或未经授权访问
def paragraph_6386 : Clause :=
  clause 6386 "7.6.(i)" "51235b527997fe5e" [
    express .user .ban .provider [.«破坏数据系统网络完整性或未经授权访问»]
      { required := [.«注册会员»] }] (sources := [6048])

-- 制裁 · 注册会员时，用户应保证本人管理控制方关联方及组织经营法域未受经济或欺诈制裁
def paragraph_6452 : Clause :=
  clause 6452 "7.6.(j)" "9de60dde00f43480" [
    express .user .duty .provider [.«保证本人管理控制方关联方及组织经营法域未受经济或欺诈制裁»]
      { required := [.«注册会员»] }] (sources := [6048])

-- 责任 · 注册会员时，用户不得可能使平台或关联方担责
def paragraph_6538 : Clause :=
  clause 6538 "7.6.(k)" "628c20a4def8f4fa" [
    express .user .ban .provider [.«可能使平台或关联方担责»] { required := [.«注册会员»] }] (sources := [6048])

-- 合作 · 注册会员，提供服务所需或评估违约或处理投诉时，用户应提供必要资料批准与合理协助
def paragraph_6575 : Clause :=
  clause 6575 "7.7" "8ff7377dc8d7e256" [
    express .user .duty .provider [.«提供必要资料批准与合理协助»]
      { required := [.«注册会员»],
        alternatives := [.«提供服务所需», .«评估违约», .«处理投诉»] },
    express .provider .noDuty .user [.«延长服务期»] { required := [.«不配合致延迟暂停终止»] },
    express .provider .disclaimer .user [.«相应损失»] { required := [.«不配合致延迟暂停终止»] }]

-- 监看 · 平台有权主动监看编辑控制
def paragraph_6731 : Clause :=
  clause 6731 "7.8" "df3ed3ca6e3d5aae" [
    express .provider .power .user [.«主动监看编辑控制»],
    express .provider .noDuty .user [.«主动监看编辑控制»],
    express .provider .effect .user [.«不背书核验认证服务中内容»]]

-- 用途 · 用户不得个人消费或个人用途使用
def paragraph_6875 : Clause :=
  clause 6875 "7.9" "9622313f26115742" [
    express .user .ban .provider [.«个人消费或个人用途使用»],
    express .user .ban .provider [.«使用网站服务»] { excluded := [.«企业或企业代表»] },
    express .user .ban .provider [.«使用网站服务»] { excluded := [.«商业用途»] }]

-- 守法 · 注册会员时，用户应自行确保访问使用符合所在法域
def paragraph_6925 : Clause :=
  clause 6925 "7.10" "27529345fb8d50aa" [
    express .user .duty .provider [.«自行确保访问使用符合所在法域»] { required := [.«注册会员»] }]

-- 经营 · 会员及关联方的合规保证
def paragraph_6993 : Clause :=
  clause 6993 "7.11" "7fce43c136b7a8a0" [] (reason := "会员及关联方的合规保证")

-- 合规 · 注册会员时，用户应保证自己与关联方经营依法含安全隐私认证进出口劳工环境反贿赂洗钱
def paragraph_7012 : Clause :=
  clause 7012 "7.11.(a)" "1d3586fb5e25f97c" [
    express .user .duty .provider [.«保证自己与关联方经营依法含安全隐私认证进出口劳工环境反贿赂洗钱»]
      { required := [.«注册会员»] }] (sources := [6993])

-- 制裁 · 注册会员时，用户应保证自身及关联方非已颁或拟颁贸易制裁法律限制对象
def paragraph_7128 : Clause :=
  clause 7128 "7.11.(b)" "9e568debc40c66b6" [
    express .user .duty .provider [.«保证自身及关联方非已颁或拟颁贸易制裁法律限制对象»]
      { required := [.«注册会员»] }] (sources := [6993])

-- 标的 · 注册会员时，用户应保证自己及关联方不提供可能触发贸易制裁限制的内容信息
def paragraph_7193 : Clause :=
  clause 7193 "7.11.(c)" "c2728267e84df3a3" [
    express .user .duty .provider [.«保证自己及关联方不提供可能触发贸易制裁限制的内容信息»]
      { required := [.«注册会员»] }] (sources := [6993])

-- 交易 · 注册会员时，用户应保证自身母公司关联方不直接间接与所指主体交易或提供资金货物服务
def paragraph_7243 : Clause :=
  clause 7243 "7.11.(d)" "6d5c071eca2e8fb3" [
    express .user .duty .provider [.«保证自身母公司关联方不直接间接与所指主体交易或提供资金货物服务»]
      { required := [.«注册会员»] }] (sources := [6993])

-- 出口 · 注册会员时，用户应始终遵守适用出口制裁规则含中美及安理会
def paragraph_7295 : Clause :=
  clause 7295 "7.11.(e)" "2d96de724f56874a" [
    express .user .duty .provider [.«始终遵守适用出口制裁规则含中美及安理会»]
      { required := [.«注册会员»] }] (sources := [6993])

-- 目的地 · 注册会员时，用户应保证自己关联方产品符合当地及目的地法律及国际公约含劳工标准
def paragraph_7377 : Clause :=
  clause 7377 "7.11.(f)" "ecb9989c6c389fcf" [
    express .user .duty .provider [.«保证自己关联方产品符合当地及目的地法律及国际公约含劳工标准»] { required := [.«注册会员»] },
    express .provider .power .user [.«删除产品信息»] { required := [.«该市场不允许产品»] }] (sources := [6993])

-- 停用 · 不符合以上要求时，用户应立即停用服务
def paragraph_7524 : Clause :=
  clause 7524 "7.12" "2676cbf3765a6d36" [
    express .user .duty .provider [.«立即停用服务»] { required := [.«不符合以上要求»] },
    express .provider .power .user [.«酌处含终止服务关订单终止账户并保留权利»]
      { alternatives := [.«合理认为违法», .«合理认为有违法威胁»] }] (sources := [6993])

-- 处置 · 平台在合理认定下列情形时可裁量处置部分或全部内容
def paragraph_7690 : Clause :=
  clause 7690 "8.1" "293ed4a6e6ca1e16" [] (reason := "平台在合理认定下列情形时可裁量处置部分或全部内容")

-- 违法 · 合理认为内容违法时，平台有权移除修改或拒绝部分全部内容
def paragraph_7756 : Clause :=
  clause 7756 "8.1.(i)" "c1185f9ea971eacd" [
    express .provider .power .user [.«移除修改或拒绝部分全部内容»]
      { required := [.«合理认为内容违法»] }] (sources := [7690])

-- 违约 · 合理认为内容违约时，平台有权移除修改或拒绝部分全部内容
def paragraph_7771 : Clause :=
  clause 7771 "8.1.(ii)" "d113c675e3d94390" [
    express .provider .power .user [.«移除修改或拒绝部分全部内容»]
      { required := [.«合理认为内容违约»] }] (sources := [7690])

-- 责任 · 合理认为内容可能致平台或关联方担责时，平台有权移除修改或拒绝部分全部内容
def paragraph_7785 : Clause :=
  clause 7785 "8.1.(iii)" "eb24824afbc5f1a4" [
    express .provider .power .user [.«移除修改或拒绝部分全部内容»]
      { required := [.«合理认为内容可能致平台或关联方担责»] }] (sources := [7690])

-- 侵权 · 合理认为内容侵权时，平台有权移除修改或拒绝部分全部内容
def paragraph_7813 : Clause :=
  clause 7813 "8.1.(iv)" "7cd54d9c710f9e72" [
    express .provider .power .user [.«移除修改或拒绝部分全部内容»]
      { required := [.«合理认为内容侵权»] }] (sources := [7690])

-- 损害 · 合理认为可能损会员第三人平台关联方利益时，平台有权移除修改或拒绝部分全部内容
def paragraph_7828 : Clause :=
  clause 7828 "8.1.(v)" "d0d3e943d962e1fa" [
    express .provider .power .user [.«移除修改或拒绝部分全部内容»]
      { required := [.«合理认为可能损会员第三人平台关联方利益»] }] (sources := [7690])

-- 其他 · 平台裁量认为其他不当且有合理依据时，平台有权移除修改或拒绝部分全部内容
def paragraph_7865 : Clause :=
  clause 7865 "8.1.(vi)" "d15c477a1515c3be" [
    express .provider .power .user [.«移除修改或拒绝部分全部内容»]
      { required := [.«平台裁量认为其他不当», .«有合理依据»] }] (sources := [7690])

-- 处分 · 会员违约或有合理理由认为会员违约时，平台有权酌情处分
def paragraph_7899 : Clause :=
  clause 7899 "8.2" "209a4d4c2c2d4598" [
    express .provider .power .user [.«酌情处分»] { alternatives := [.«会员违约», .«有合理理由认为会员违约»] }]

-- 账号 · 会员违约或有合理理由认为会员违约时，平台有权暂停或终止本账户及平台裁定相关账户
def paragraph_7968 : Clause :=
  clause 7968 "8.2.(i)" "aed7fefcac56b83a" [
    express .provider .power .user [.«暂停或终止本账户及平台裁定相关账户»]
      { alternatives := [.«会员违约», .«有合理理由认为会员违约»] },
    express .provider .disclaimer .user [.«暂停终止造成的相关损失»]
      { required := [.«依本项暂停或终止»] }] (sources := [7899])

-- 服务 · 会员违约或有合理理由认为会员违约时，平台有权限制降级暂停终止订阅及当前未来访问使用
def paragraph_8041 : Clause :=
  clause 8041 "8.2.(ii)" "d24089f5ca9fab4d" [
    express .provider .power .user [.«限制降级暂停终止订阅及当前未来访问使用»]
      { alternatives := [.«会员违约», .«有合理理由认为会员违约»] }] (sources := [7899])

-- 内容 · 会员违约或有合理理由认为会员违约时，平台有权移除或限制用户内容
def paragraph_8083 : Clause :=
  clause 8083 "8.2.(iii)" "8dc60b087867939d" [
    express .provider .power .user [.«移除或限制用户内容»]
      { alternatives := [.«会员违约», .«有合理理由认为会员违约»] }] (sources := [7899])

-- 功能 · 会员违约或有合理理由认为会员违约时，平台有权酌定其他功能限制
def paragraph_8130 : Clause :=
  clause 8130 "8.2.(iv)" "fca091083f040db5" [
    express .provider .power .user [.«酌定其他功能限制»]
      { alternatives := [.«会员违约», .«有合理理由认为会员违约»] }] (sources := [7899])

-- 其他 · 会员违约或有合理理由认为会员违约时，平台有权酌定必要适当其他纠正处分处罚
def paragraph_8180 : Clause :=
  clause 8180 "8.2.(v)" "b5ceedd343d8d00f" [
    express .provider .power .user [.«酌定必要适当其他纠正处分处罚»]
      { alternatives := [.«会员违约», .«有合理理由认为会员违约»] }] (sources := [7899])

-- 调查 · 疑似民刑事不当时，平台可配合公权私人调查员及受害方调查
def paragraph_8223 : Clause :=
  clause 8223 "8.3" "240bc0839d29892f" [
    express .provider .permission .user [.«配合公权私人调查员及受害方调查»] { required := [.«疑似民刑事不当»] },
    express .provider .permission .user [.«披露身份联系账户交易活动»]
      { required := [.«法律政策允许»],
        alternatives := [.«政府监管执法或受害方要求», .«传票或其他法律行动»] },
    express .provider .disclaimer .user [.«披露结果与损失»] { required := [.«依本款披露»] },
    express .user .ban .provider [.«就披露起诉索赔»] { required := [.«依本款披露»] }]

-- 关联 · 收到关联协议违约通知，涉及不诚实欺诈或合理怀疑涉及不诚实欺诈时，平台有权合理裁量无责限制暂停或终止网站服务
def paragraph_8448 : Clause :=
  clause 8448 "8.4" "3641df066e75406e" [
    express .provider .power .user [.«合理裁量无责限制暂停或终止网站服务»]
      { required := [.«收到关联协议违约通知»],
        alternatives := [.«涉及不诚实欺诈», .«合理怀疑涉及不诚实欺诈»] },
    express .provider .permission .user [.«调查或要求会员确认»] { required := [.«收到关联协议违约通知»] },
    express .provider .noDuty .user [.«调查或要求会员确认»] { required := [.«收到关联协议违约通知»] }]

-- 赔偿 · 注册会员，提交展示发布内容引致损失或访问使用引致损失或违反条款或附加协议引致损失时，用户应赔偿并使平台关联方人员免损含全额法律费用
def paragraph_8614 : Clause :=
  clause 8614 "8.5" "580781d65a42403a" [
    express .user .duty .provider [.«赔偿并使平台关联方人员免损含全额法律费用»]
      { required := [.«注册会员»],
        alternatives := [.«提交展示发布内容引致损失», .«访问使用引致损失», .«违反条款或附加协议引致损失»] }]

-- 内容 · 平台声明免于承担传输用户内容等材料
def paragraph_8744 : Clause :=
  clause 8744 "8.6" "3e1e051c8ee1cf77" [
    express .provider .disclaimer .user [.«传输用户内容等材料»],
    express .user .liability .provider [.«全部材料损害风险»] { required := [.«注册会员»] }]

-- 抗辩 · 会员应赔事项时，平台有权自费接管独占抗辩
def paragraph_8861 : Clause :=
  clause 8861 "8.7" "8a84df29a0b7b794" [
    express .provider .power .user [.«自费接管独占抗辩»] { required := [.«会员应赔事项»] },
    express .user .duty .provider [.«配合主张可用抗辩»] { required := [.«平台接管抗辩»] }]

-- 标的 · 平台对应的效果为不控制标的
def paragraph_8944 : Clause :=
  clause 8944 "9.1" "b9ed5cf24127c3af" [
    express .provider .effect .user [.«不控制标的»],
    express .provider .disclaimer .user [.«标的质量安全合法可用»]]

-- 风险 · 访问或使用时，用户承担的责任为产品后续活动含欺诈质量交付运输侵权和终端损害索赔风险
def paragraph_8996 : Clause :=
  clause 8996 "9.2" "8b136d04c355c265" [
    express .user .liability .provider [.«产品后续活动含欺诈质量交付运输侵权和终端损害索赔风险»] { required := [.«访问或使用»] },
    express .provider .disclaimer .user [.«产品风险相关损失费用及经营中断»]]

-- 现状 · 平台对应的效果为按现状可用含瑕疵提供
def paragraph_9413 : Clause :=
  clause 9413 "10.1" "c8a0a3812be734e4" [
    express .provider .effect .user [.«按现状可用含瑕疵提供»],
    express .provider .disclaimer .user [.«明示默示品质性能适用性等担保»] { required := [.«法律允许»] }]

-- 冲突 · 免责与居住地强行法冲突且可修改时，双方对应的效果为自动最低限度修改免责
def paragraph_9572 : Clause :=
  clause 9572 "10.1@9572" "22deb3003d0735be" [
    express .parties .effect .provider [.«自动最低限度修改免责»] { required := [.«免责与居住地强行法冲突», .«可修改»] },
    express .parties .effect .provider [.«分割冲突免责其余有效»]
      { required := [.«免责与居住地强行法冲突»],
        excluded := [.«可修改»] }] (sources := [9413])

-- 法域 · 当地禁止免责时，平台可能声明排除可能不适用
def paragraph_9664 : Clause :=
  clause 9664 "10.1@9664" "d9976fc45496ffdf" [
    express .provider .possibility .user [.«声明排除可能不适用»]
      { required := [.«当地禁止免责»] }] (sources := [9413])

-- 信息 · 法律允许时，平台声明免于承担信息效力准确当前性及标的无侵权等担保
def paragraph_9699 : Clause :=
  clause 9699 "10.2" "87965c49c55b691e" [
    express .provider .disclaimer .user [.«信息效力准确当前性及标的无侵权等担保»] { required := [.«法律允许»] },
    express .provider .noDuty .user [.«独力取得外站商品信息第三方许可»] { required := [.«法律允许»] },
    express .provider .disclaimer .user [.«侵害该等第三方权利损失»] { required := [.«法律允许»] }]

-- 下载 · 下载或获取材料时，用户承担的责任为自担获取资料风险及双方系统和数据损失
def paragraph_9954 : Clause :=
  clause 9954 "10.3" "88316ab6a1767ae0" [
    express .user .liability .provider [.«自担获取资料风险及双方系统和数据损失»] { required := [.«下载或获取材料»] },
    express .parties .effect .provider [.«口头书面建议不增加未明示担保»]]

-- 赔偿 · 访问使用含提交发布展示引致损失请求或违反包括第五条在内保证陈述或条款时，用户应赔偿并使平台关联方人员免损含全额法律费用
def paragraph_10106 : Clause :=
  clause 10106 "10.4" "199f2c8d8f73a879" [
    express .user .duty .provider [.«赔偿并使平台关联方人员免损含全额法律费用»]
      { alternatives := [.«访问使用含提交发布展示引致损失请求», .«违反包括第五条在内保证陈述或条款»] }]

-- 第三人 · 第三方就内容信息主张时，用户应赔偿使平台关联方人员免损含全部法律费用
def paragraph_10395 : Clause :=
  clause 10395 "10.5" "c018ef6d1c9a6ea8" [
    express .user .duty .provider [.«赔偿使平台关联方人员免损含全部法律费用»] { required := [.«第三方就内容信息主张»] },
    express .provider .disclaimer .user [.«他人发布材料»],
    express .user .liability .provider [.«他人材料全部损害风险»],
    express .provider .power .user [.«自费接管独占抗辩»] { required := [.«用户应赔事项»] },
    express .user .duty .provider [.«配合主张可用抗辩»] { required := [.«平台接管抗辩»] }]

-- 免责 · 以下损害含直接、间接、惩罚性、利润、营业及信息损失等
def paragraph_10680 : Clause :=
  clause 10680 "10.6" "b2a2b40c3f515372" [] (reason := "以下损害含直接、间接、惩罚性、利润、营业及信息损失等")

-- 使用 · 使用服务网站或无法使用服务网站时，平台声明免于承担所列各类损害
def paragraph_10801 : Clause :=
  clause 10801 "10.6.(a)" "378f7991e92ad753" [
    express .provider .disclaimer .user [.«所列各类损害»]
      { alternatives := [.«使用服务网站», .«无法使用服务网站»] }] (sources := [10680])

-- 瑕疵 · 用户或第三方提供商品样本数据服务缺陷时，平台声明免于承担所列各类损害
def paragraph_10818 : Clause :=
  clause 10818 "10.6.(b)" "bd87c1c0ead074da" [
    express .provider .disclaimer .user [.«所列各类损害»]
      { required := [.«用户或第三方提供商品样本数据服务缺陷»] }] (sources := [10680])

-- 权利 · 侵犯第三方权利或相关权利主张或抗辩赔偿请求时，平台声明免于承担所列各类损害
def paragraph_10870 : Clause :=
  clause 10870 "10.6.(c)" "066cde250ad2a8c5" [
    express .provider .disclaimer .user [.«所列各类损害»]
      { alternatives := [.«侵犯第三方权利», .«相关权利主张或抗辩赔偿请求»] }] (sources := [10680])

-- 数据 · 第三方擅访数据隐私时，平台声明免于承担所列各类损害
def paragraph_10945 : Clause :=
  clause 10945 "10.6.(d)" "24b2aae6ae12cecd" [
    express .provider .disclaimer .user [.«所列各类损害»]
      { required := [.«第三方擅访数据隐私»] }] (sources := [10680])

-- 言行 · 用户言行时，平台声明免于承担所列各类损害
def paragraph_10971 : Clause :=
  clause 10971 "10.6.(e)" "99a172e384048ea0" [
    express .provider .disclaimer .user [.«所列各类损害»] { required := [.«用户言行»] }] (sources := [10680])

-- 其他 · 其他网站服务相关事含过失时，平台声明免于承担所列各类损害
def paragraph_10992 : Clause :=
  clause 10992 "10.6.(f)" "1f793a5aafa5cf9a" [
    express .provider .disclaimer .user [.«所列各类损害»]
      { required := [.«其他网站服务相关事含过失»] }] (sources := [10680])

-- 上限 · 访问使用索赔时，平台对应的效果为以本自然年所付访问使用费与适用法最高允许额较高者限制每用户年度总责
def paragraph_11026 : Clause :=
  clause 11026 "10.7" "c66e58d11f6a10c4" [
    express .provider .effect .user [.«以本自然年所付访问使用费与适用法最高允许额较高者限制每用户年度总责»]
      { required := [.«访问使用索赔»] },
    express .parties .priority .provider [.«尽管前述仍适用年度上限»]
      { required := [.«访问使用索赔»] }
      (takesPriority := ["AI模式第10.7条"])]
    (needs := ["AI模式第10.7条"])

-- 费用 · 双方对应的效果为第一比较项为本自然年实付访问使用费
def paragraph_11125 : Clause :=
  clause 11125 "10.7.(a)" "55b5e7fe8c0b9403" [
    express .parties .effect .provider [.«第一比较项为本自然年实付访问使用费»]] (sources := [11026])

-- 期限 · 双方对应的效果为第二比较项为适用法最高允许额
def paragraph_11166 : Clause :=
  clause 11166 "10.7.(b)" "458cf0e3e4875639" [
    express .parties .effect .provider [.«第二比较项为适用法最高允许额»],
    express .user .duty .provider [.«证明实际损害», .«诉因起一年内或适用法较长期限内提出»]
      { required := [.«使用索赔»] }] (sources := [11026])

-- 法限 · 平台对应的效果为限免责限法律最大许可无论已知应知损失风险
def paragraph_11257 : Clause :=
  clause 11257 "10.8" "0d7cabcceea90439" [
    express .provider .effect .user [.«限免责限法律最大许可无论已知应知损失风险»]]

-- 停运 · 下列原因导致服务系统不可用不便或故障时免赔
def paragraph_11335 : Clause :=
  clause 11335 "11.1" "a05aae5d4c5813da" [] (reason := "下列原因导致服务系统不可用不便或故障时免赔")

-- 维护 · 维护停机致障时，平台声明免于承担服务系统不可用等损失
def paragraph_11397 : Clause :=
  clause 11397 "11.1.(i)" "7016455f52c43805" [
    express .provider .disclaimer .user [.«服务系统不可用等损失»]
      { required := [.«维护停机致障»] }] (sources := [11335])

-- 通讯 · 通信终端设备故障致无法传输时，平台声明免于承担服务系统不可用等损失
def paragraph_11408 : Clause :=
  clause 11408 "11.1.(ii)" "512654f88e5ca6ed" [
    express .provider .disclaimer .user [.«服务系统不可用等损失»]
      { required := [.«通信终端设备故障致无法传输»] }] (sources := [11335])

-- 不可抗 · 天灾战乱罢工政府司法行动第三人不履行等不可抗力致系统失效时，平台声明免于承担服务系统不可用等损失
def paragraph_11433 : Clause :=
  clause 11433 "11.1.(iii)" "1c9d23df8f6af0bb" [
    express .provider .disclaimer .user [.«服务系统不可用等损失»]
      { required := [.«天灾战乱罢工政府司法行动第三人不履行等不可抗力致系统失效»] }] (sources := [11335])

-- 控制 · 超合理控制攻击电信升级第三方疫情等致暂停迟延或故障时，平台声明免于承担服务系统不可用等损失
def paragraph_11556 : Clause :=
  clause 11556 "11.1.(iv)" "60d2c547fc2d9bf1" [
    express .provider .disclaimer .user [.«服务系统不可用等损失»]
      { required := [.«超合理控制攻击电信升级第三方疫情等致暂停迟延或故障»] }] (sources := [11335])

-- 知产 · 双方对应的效果为网站及内容有受保护商业秘密与知识产权
def paragraph_11702 : Clause :=
  clause 11702 "12.1" "7994ad03a9f2f7eb" [
    express .parties .effect .provider [.«网站及内容有受保护商业秘密与知识产权»]]

-- 标识 · 双方对应的效果为国际站标识受版权商标等保护
def paragraph_11742 : Clause :=
  clause 11742 "12.2" "2a1ce9c177c38ad7" [
    express .parties .effect .provider [.«国际站标识受版权商标等保护»],
    express .user .ban .provider [.«复制修改使用发布所列标识»] { excluded := [.«获得授权»] }]

-- 发送 · 向平台法律通知时，用户应书面面交快递或挂号寄香港指定法务地址
def paragraph_11851 : Clause :=
  clause 11851 "13.1.1" "526a7ab9097c9338" [
    express .user .duty .provider [.«书面面交快递或挂号寄香港指定法务地址»] { required := [.«向平台法律通知»] },
    express .parties .effect .provider [.«对平台通知生效»] { required := [.«依指定方式平台收到»] }]

-- 通知 · 面交或按最后地址快递挂号传真电邮或免费公开区域公告时，双方对应的效果为对用户通知生效
def paragraph_11970 : Clause :=
  clause 11970 "13.1.2" "e2e5458e5aeb5000" [
    express .parties .effect .provider [.«对用户通知生效»]
      { alternatives := [.«面交或按最后地址快递挂号传真电邮», .«免费公开区域公告»] }]

-- 发出 · 平台能证明向该用户发出实体或电子沟通时，用户对应的效果为视为收到通知
def paragraph_12094 : Clause :=
  clause 12094 "13.1.2.(a)" "68e8bccd1d78ae33" [
    express .user .effect .provider [.«视为收到通知»]
      { required := [.«平台能证明向该用户发出实体或电子沟通»] }] (sources := [11970])

-- 公告 · 免费公开区域公告时，用户对应的效果为视为收到通知
def paragraph_12134 : Clause :=
  clause 12134 "13.1.2.(b)" "fb2bc5345639b60a" [
    express .user .effect .provider [.«视为收到通知»] { required := [.«免费公开区域公告»] }] (sources := [11970])

-- 书面 · 用户对应的效果为同意电子协议通知要求披露等满足书面要求
def paragraph_12171 : Clause :=
  clause 12171 "13.1.3" "49f3a512ffc35959" [
    express .user .effect .provider [.«同意电子协议通知要求披露等满足书面要求»]]

-- 监测 · 平台对应的效果为自动结合人工监测用户发布
def paragraph_12240 : Clause :=
  clause 12240 "13.1.4" "34ce28e761063cc4" [
    express .provider .effect .user [.«自动结合人工监测用户发布»],
    express .provider .duty .user [.«移除网站内容»] { required := [.«非法内容»] }]

-- 暂停 · 违反国际站规则时，平台有权暂停服务
def paragraph_12290 : Clause :=
  clause 12290 "13.1.5" "610925f231451c3f" [
    express .provider .power .user [.«暂停服务»] { required := [.«违反国际站规则»] }] (needs := ["国际站规则"])

-- 量 · 决定是否依13条暂停服务时，平台应考虑特定时期明显违法内容或通知无据投诉量
def paragraph_12351 : Clause :=
  clause 12351 "13.1.5.(i)" "d9343d7d73222c00" [
    express .provider .duty .user [.«考虑特定时期明显违法内容或通知无据投诉量»]
      { required := [.«决定是否依13条暂停服务»] }] (sources := [12290])

-- 比 · 决定是否依13条暂停服务时，平台应考虑同期该项相对总量比例
def paragraph_12384 : Clause :=
  clause 12384 "13.1.5.(ii)" "48be7a8819e91136" [
    express .provider .duty .user [.«考虑同期该项相对总量比例»]
      { required := [.«决定是否依13条暂停服务»] }] (sources := [12290])

-- 程度 · 决定是否依13条暂停服务时，平台应考虑内容性质后果等滥用严重度
def paragraph_12424 : Clause :=
  clause 12424 "13.1.5.(iii)" "cdb5cb18ec107cfb" [
    express .provider .duty .user [.«考虑内容性质后果等滥用严重度»]
      { required := [.«决定是否依13条暂停服务»] }] (sources := [12290])

-- 意图 · 决定是否依13条暂停服务且意图足够明显时，平台应考虑用户明显意图
def paragraph_12455 : Clause :=
  clause 12455 "13.1.5.(iv)" "13cebbb797ae6829" [
    express .provider .duty .user [.«考虑用户明显意图»]
      { required := [.«决定是否依13条暂停服务», .«意图足够明显»] }] (sources := [12290])

-- 举报 · 认为特定信息违法时，用户可经举报违规入口联络客服
def paragraph_12488 : Clause :=
  clause 12488 "13.2.1" "05d620705e968148" [
    express .user .permission .provider [.«经举报违规入口联络客服»] { required := [.«认为特定信息违法»] }]

-- 理由 · 提交违法内容通知时，用户应充分说明违法理由
def paragraph_12549 : Clause :=
  clause 12549 "13.2.1.(a)" "1b7bd6e4da4ca660" [
    express .user .duty .provider [.«充分说明违法理由»] { required := [.«提交违法内容通知»] }] (sources := [12488])

-- 定位 · 提交违法内容通知时，用户应给出精确电子位置及必要辅助标识
def paragraph_12575 : Clause :=
  clause 12575 "13.2.1.(b)" "3812bd772da3a8d0" [
    express .user .duty .provider [.«给出精确电子位置及必要辅助标识»]
      { required := [.«提交违法内容通知»] }] (sources := [12488])

-- 声明 · 提交违法内容通知时，用户应确认善意相信指称信息准确完整
def paragraph_12622 : Clause :=
  clause 12622 "13.2.1.(c)" "d33cc4a138af1e5c" [
    express .user .duty .provider [.«确认善意相信指称信息准确完整»]
      { required := [.«提交违法内容通知»] }] (sources := [12488])

-- 回应 · 通知含电子联系方式时，平台应确认收件
def paragraph_12651 : Clause :=
  clause 12651 "13.2.2" "48f43f69b497746a" [
    express .provider .duty .user [.«确认收件»] { required := [.«通知含电子联系方式»] },
    express .provider .duty .user [.«告知决定和可能救济»] { required := [.«已审通知»] }]

-- 投诉 · 已提通知且获告决定后六个月内时，用户可经帮助中心投诉
def paragraph_12740 : Clause :=
  clause 12740 "13.2.3" "77cf6d2851fa1378" [
    express .user .permission .provider [.«经帮助中心投诉»] { required := [.«已提通知», .«获告决定后六个月内»] },
    express .provider .duty .user [.«告知投诉决定和庭外等救济»] { required := [.«已投诉»] },
    express .provider .power .user [.«暂停受理通知投诉»] { required := [.«频繁明显无据投诉或通知», .«事先警告»] }]

-- 庭外 · 已提通知或已投诉时，用户可选择认证庭外机构解决有关决定争议
def paragraph_12961 : Clause :=
  clause 12961 "13.2.4" "993041c473d25e9d" [
    express .user .permission .provider [.«选择认证庭外机构解决有关决定争议»] { alternatives := [.«已提通知», .«已投诉»] },
    express .parties .duty .provider [.«善意参与解决»] { required := [.«已选认证庭外机构»] }]

-- 仲裁 · 第十四条定义争议时，双方应仲裁解决争议
def paragraph_13090 : Clause :=
  clause 13090 "@13090" "5b3edb9909dd0e42" [
    express .parties .duty .provider [.«仲裁解决争议»] { required := [.«第十四条定义争议»] }]

-- 合同 · 本条款相关含成立解释效力履行违约终止时，双方对应的效果为属第十四条争议
def paragraph_13140 : Clause :=
  clause 13140 "14.(i)" "254ada20a8d3cc35" [
    express .parties .effect .provider [.«属第十四条争议»]
      { required := [.«本条款相关含成立解释效力履行违约终止»] }] (sources := [13090])

-- 使用 · 使用网站服务争议时，双方对应的效果为属第十四条争议
def paragraph_13188 : Clause :=
  clause 13188 "14.(ii)" "ec6e8db26fc28516" [
    express .parties .effect .provider [.«属第十四条争议»]
      { required := [.«使用网站服务争议»] }] (sources := [13090])

-- 法定 · 本条款使用或法律相关非合同义务争议时，双方对应的效果为属第十四条争议
def paragraph_13215 : Clause :=
  clause 13215 "14.(iii)" "6b48cc5de13cea0b" [
    express .parties .effect .provider [.«属第十四条争议»]
      { required := [.«本条款使用或法律相关非合同义务争议»] }] (sources := [13090])

-- 管辖 · 仲裁约定存在效力范围适用或管辖可受理性争议时，双方对应的效果为属第十四条争议
def paragraph_13280 : Clause :=
  clause 13280 "14.(iv)" "00fb122ffa98242e" [
    express .parties .effect .provider [.«属第十四条争议»] { required := [.«仲裁约定存在效力范围适用或管辖可受理性争议»] },
    express .parties .effect .provider [.«仲裁为唯一救济»]
      { required := [.«第十四条定义争议»] }] (sources := [13090])

-- 前置 · 第十四条定义争议时，双方应先尝试协商
def paragraph_13391 : Clause :=
  clause 13391 "@13391" "692838d332333cfe" [
    express .parties .duty .provider [.«先尝试协商»] { required := [.«第十四条定义争议»] },
    express .parties .duty .provider [.«提交HKIAC依提交时规则香港为仲裁地英语终局仲裁»]
      { required := [.«第十四条定义争议», .«依十三条送达书面争议通知后三十天未解»] },
    express .parties .effect .provider [.«独任仲裁»]
      { required := [.«依本条仲裁»],
        excluded := [.«争议额超过一百万美元»] },
    express .parties .effect .provider [.«三名仲裁员»] { required := [.«依本条仲裁», .«争议额超过一百万美元»] },
    express .parties .effect .provider [.«仲裁员费用开支按附表三»]
      { required := [.«依本条仲裁»] }] (sources := [13090])
    (needs := ["HKIAC机构仲裁规则"])

-- 保密 · 依本条仲裁，排除法律要求或各方事先书面同意时，双方不得披露仲裁存在内容结果
def paragraph_13650 : Clause :=
  clause 13650 "@13650" "d8c398526498a52e" [
    express .parties .ban .provider [.«披露仲裁存在内容结果»]
      { required := [.«依本条仲裁»],
        excluded := [.«法律要求», .«各方事先书面同意»] },
    express .external .ban .provider [.«披露仲裁存在内容结果»]
      { required := [.«依本条仲裁», .«仲裁员»],
        excluded := [.«法律要求», .«各方事先书面同意»] },
    express .parties .permission .provider [.«向有管辖权法院申请执行»] { required := [.«本条仲裁裁决»] },
    express .parties .priority .provider [.«本条仲裁协议适用香港法»]
      (takesPriority := ["AI模式第14.3条"])] (sources := [13090])
    (needs := ["AI模式第14.3条"])

-- 个别 · 第十四条定义争议时，双方应仅以个人身份提交
def paragraph_13784 : Clause :=
  clause 13784 "@13784" "27ce42c381a650c2" [
    express .parties .duty .provider [.«仅以个人身份提交»] { required := [.«第十四条定义争议»] },
    express .parties .ban .provider [.«作为代表原告或集体成员集体共同仲裁»]
      { required := [.«第十四条定义争议»] }] (sources := [13090])

-- 完整 · 双方对应的效果为构成完整约定替代同事项先前口头书面约定并受附加协议制约
def paragraph_13851 : Clause :=
  clause 13851 "15.1" "a571e10c5cb7d3e1" [
    express .parties .effect .provider [.«构成完整约定替代同事项先前口头书面约定并受附加协议制约»]] (needs := ["附加协议"])

-- 关系 · 双方对应的效果为独立缔约不成立代理合伙合资雇佣特许
def paragraph_13922 : Clause :=
  clause 13922 "15.2" "81cd3d01732f1754" [
    express .parties .effect .provider [.«独立缔约不成立代理合伙合资雇佣特许»]]

-- 分割 · 条款被认定无效或不可执行时，双方对应的效果为删除该项其余继续有效执行
def paragraph_13982 : Clause :=
  clause 13982 "15.3" "12b1d08e7fe7295f" [
    express .parties .effect .provider [.«删除该项其余继续有效执行»] { required := [.«条款被认定无效或不可执行»] }]

-- 标题 · 双方对应的效果为标题仅参考不界定解释范围
def paragraph_14028 : Clause :=
  clause 14028 "15.4" "7c6c69c5318fe844" [
    express .parties .effect .provider [.«标题仅参考不界定解释范围»]]

-- 弃权 · 平台对应的效果为未行权或未追究不构成放弃及于后续类似违约
def paragraph_14069 : Clause :=
  clause 14069 "15.5" "a2ff446f6acef644" [
    express .provider .effect .user [.«未行权或未追究不构成放弃及于后续类似违约»]]

-- 转让 · 平台有权转让全部权利利益义务给任何人
def paragraph_14150 : Clause :=
  clause 14150 "15.6" "88f84e5c84be9f40" [
    express .provider .power .user [.«转让全部权利利益义务给任何人»],
    express .user .ban .provider [.«全部或部分转让协议»]]

-- 法律 · 双方对应的效果为签署履行解释争议解决适用香港法
def paragraph_14252 : Clause :=
  clause 14252 "15.7" "549523eaa8eb59cc" [
    express .parties .effect .provider [.«签署履行解释争议解决适用香港法»]]

-- 反馈 · 用户可向客服反馈咨询
def paragraph_14284 : Clause :=
  clause 14284 "15.8" "379a37573108e670" [
    express .user .permission .provider [.«向客服反馈咨询»]]

-- 订阅 · 支付订阅费时，用户对应的效果为确认订阅受附件及主条款约束
def paragraph_14428 : Clause :=
  clause 14428 "@14428" "bd15612525ff35bb" [
    express .user .effect .provider [.«确认订阅受附件及主条款约束»] { required := [.«支付订阅费»] }]

-- 步骤 · 个人订阅时，用户应先创账户按指引完成订阅
def paragraph_14469 : Clause :=
  clause 14469 "附录1" "2a4136f459e1f6c7" [
    express .user .duty .provider [.«先创账户按指引完成订阅»] { required := [.«个人订阅»] }]

-- 说明 · 平台应订购时说明内容功能服务和期限
def paragraph_14521 : Clause :=
  clause 14521 "附录2" "1ac22ef1982ee191" [
    express .provider .duty .user [.«订购时说明内容功能服务和期限»],
    express .provider .power .user [.«变更内容功能服务»],
    express .provider .disclaimer .user [.«持续提供特定内容功能服务»]]

-- 费用 · 用户可能访问服务功能可能收费
def paragraph_14623 : Clause :=
  clause 14623 "附录3" "aa018d4d877446e1" [
    express .user .possibility .provider [.«访问服务功能可能收费»],
    express .user .duty .provider [.«付附件二适用费用»] { excluded := [.«另有平台书面通知»] },
    express .provider .effect .user [.«费外依法计税按账户姓名地址定税务供应地»],
    express .user .duty .provider [.«全额支付不扣政府征费»] { excluded := [.«依法扣缴»] },
    express .user .duty .provider [.«补足净收到发票金额»] { required := [.«依法扣缴»] }]

-- 账单 · 购买访问权限时，用户应提供完整准确账单信息
def paragraph_14860 : Clause :=
  clause 14860 "附录4" "fb785d1cf206a918" [
    express .user .duty .provider [.«提供完整准确账单信息»] { required := [.«购买访问权限»] },
    express .provider .permission .user [.«向付款方式收取费用和税»] { required := [.«购买访问权限»] },
    express .provider .permission .user [.«定期收取费用和税»] { alternatives := [.«周期收费», .«按用量收费»] }]

-- 经销 · 经销商订阅时，用户应向应用经销商付款
def paragraph_14990 : Clause :=
  clause 14990 "附录5" "1081eab43f594b3f" [
    express .user .duty .external [.«向应用经销商付款»] { required := [.«经销商订阅»] },
    express .parties .priority .provider [.«经销商支付账单退款规则取代本条款»]
      { required := [.«经销商订阅»] }
      (takesPriority := ["附件一第5条"]),
    express .parties .effect .provider [.«付款不可退»] { excluded := [.«条款明确例外», .«法律要求退款», .«经销商订阅»] },
    express .user .advice .provider [.«下单前核对参阅定价»]] (needs := ["附件一第5条", "经销商支付账单退款条款"])

-- 管理 · 网站唯一渠道按字面或与第12项协调解释
def paragraph_15177 : Clause :=
  clause 15177 "附录6" "69efcd876fc6d194" [
    express .user .ban .provider [.«经站外修改含取消»] (reading := .siteOnly),
    express .user .ban .provider [.«经站外修改含取消»]
      { excluded := [.«经销商渠道取消»] } (reading := .resellerRoute),
    express .parties .effect .provider [.«两账户自动关联»] { required := [.«用国际站凭据登录Accio»] },
    express .parties .effect .provider [.«修改自动同时适用于AI模式与Accio»]
      { required := [.«用国际站凭据登录Accio», .«订阅已修改»] },
    express .parties .effect .provider [.«共享套餐总量»] { required := [.«用国际站凭据登录Accio»] }]

-- 变价 · 本项指向第11条取消，同看第12条渠道
def paragraph_15383 : Clause :=
  clause 15383 "附录7" "93859e4110dc024c" [
    express .user .duty .provider [.«每期开始预付»] { required := [.«订阅»] },
    express .provider .power .user [.«调整订阅费»],
    express .provider .ban .user [.«改变当前期内适用费用»],
    express .provider .duty .user [.«提前通知»] { required := [.«涨价»] },
    express .user .effect .provider [.«同意涨价»]
      { required := [.«涨价»],
        excluded := [.«涨价续期前依第十一项取消»] }]

-- 附费 · 平台有权提高费用或提供付费附加功能
def paragraph_15548 : Clause :=
  clause 15548 "附录8" "6228a9f9f68b529a" [
    express .provider .power .user [.«提高费用或提供付费附加功能»],
    express .provider .duty .user [.«扣前提供审查接受机会»] { required := [.«收取附加费»] },
    express .provider .power .user [.«终止服务功能访问»] { required := [.«不接受附加费»] }]

-- 差错 · 平台声明免于承担第三方支付处理技术错误迟延等问题
def paragraph_15660 : Clause :=
  clause 15660 "附录9" "b13eb5b112ee5ac6" [
    express .provider .disclaimer .user [.«第三方支付处理技术错误迟延等问题»]]

-- 续订 · 付费订阅，排除已取消订阅时，双方对应的效果为平台或经销商预定日扣费等长连续续订
def paragraph_15706 : Clause :=
  clause 15706 "附录10" "7140b6902cdf92d3" [
    express .parties .effect .provider [.«平台或经销商预定日扣费等长连续续订»]
      { required := [.«付费订阅»],
        excluded := [.«已取消订阅»] },
    express .provider .duty .user [.«订购时告知»] { required := [.«有最低期限»] },
    express .user .advice .provider [.«查阅定价政策»]]

-- 取消 · 末日前二十四小时与示例次月起点前二十四小时分读
def paragraph_15910 : Clause :=
  clause 15910 "附录11" "37853ea2b038f0e7" [
    express .user .duty .provider [.«末日起点前至少二十四小时取消»]
      { required := [.«欲免续期扣费»] } (reading := .lastDayStart),
    express .user .duty .provider [.«到期前至少二十四小时取消»]
      { required := [.«欲免续期扣费»] } (reading := .termExpiry),
    express .parties .effect .provider [.«不退费且已付期内保持访问»] { required := [.«取消付费订阅»] }]

-- 渠道 · 网站订阅时，用户可通过提供方式无理由取消
def paragraph_16074 : Clause :=
  clause 16074 "附录12" "6ce32c0ad864e41b" [
    express .user .permission .provider [.«通过提供方式无理由取消»] { required := [.«网站订阅»] },
    express .user .duty .provider [.«依经销商条款经经销商取消»] { required := [.«经销商订阅», .«拟取消订阅»] },
    express .user .advice .provider [.«查经销商官方说明»] { required := [.«经销商订阅»] }] (needs := ["应用经销商条款"])

-- 组成 · 双方对应的效果为完整协议含条款使用隐私附件其他政策且相对方为Accio公司或杭州国际信息技术或两者
def paragraph_16198 : Clause :=
  clause 16198 "附录13" "1b03139046e9b16e" [
    express .parties .effect .provider [.«完整协议含条款使用隐私附件其他政策且相对方为Accio公司或杭州国际信息技术或两者»],
    express .parties .effect .provider [.«并入各项仍有效»] { excluded := [.«订阅协议明文取代修改废止»] },
    express .parties .duty .provider [.«在明文内尽量作有效可执行解释»]
      { required := [.«订阅约定与完整协议冲突»] }]
    (needs := ["国际站使用条款@AIC", "隐私政策", "其他平台政策"])

-- 续费 · 排除用户明确取消自动续订时，双方对应的效果为每计费期末自动续订
def paragraph_16448 : Clause :=
  clause 16448 "@16448" "0f6bc5624d9f5b42" [
    express .parties .effect .provider [.«每计费期末自动续订»] { excluded := [.«用户明确取消自动续订»] }]

-- 生效 · 提出取消时，双方对应的效果为周期结束后取消生效且剩余不退费
def paragraph_16489 : Clause :=
  clause 16489 "@16489" "f0fd86d9327f409e" [
    express .parties .effect .provider [.«周期结束后取消生效且剩余不退费»] { required := [.«提出取消»] }]

-- 降级 · 用户不得当前周期内降级
def paragraph_16530 : Clause :=
  clause 16530 "@16530" "730a08ca06e6ce20" [
    express .user .ban .provider [.«当前周期内降级»],
    express .user .advice .provider [.«到期前一天取消再订新套餐»] { required := [.«需改变当前套餐»] },
    express .parties .effect .provider [.«新套餐自动续订»]
      { required := [.«新订套餐»],
        excluded := [.«已取消订阅»] }]

-- 升级 · 同订阅期升档时，双方对应的效果为升级立即生效
def paragraph_16631 : Clause :=
  clause 16631 "附录4.a" "364210f473965b17" [
    express .parties .effect .provider [.«升级立即生效»] { required := [.«同订阅期升档»] }]

-- 周期 · 同订阅期升档时，双方对应的效果为计费周期不变
def paragraph_16642 : Clause :=
  clause 16642 "附录4.b" "1f65d7fabf5a147d" [
    express .parties .effect .provider [.«计费周期不变»] { required := [.«同订阅期升档»] }]

-- 收费 · 同订阅期升档时，平台对应的效果为依本期剩余天数收高档比例价抵低档比例价
def paragraph_16655 : Clause :=
  clause 16655 "附录4.c" "26e5cc610749665e" [
    express .provider .effect .user [.«依本期剩余天数收高档比例价抵低档比例价»] { required := [.«同订阅期升档»] }]

-- 额度 · 同订阅期升档时，平台应补入搜索权限差额
def paragraph_16708 : Clause :=
  clause 16708 "附录4.d" "b0ca4e7c2e624e63" [
    express .provider .duty .user [.«补入搜索权限差额»] { required := [.«同订阅期升档»] }]

-- 升级 · 月转年时，双方对应的效果为升级立即生效
def paragraph_16744 : Clause :=
  clause 16744 "附录5.a" "364210f473965b17" [
    express .parties .effect .provider [.«升级立即生效»] { required := [.«月转年»] }]

-- 周期 · 月转年时，双方对应的效果为升级日起重算计费周期
def paragraph_16755 : Clause :=
  clause 16755 "附录5.b" "26b2bde6b6cbc9d4" [
    express .parties .effect .provider [.«升级日起重算计费周期»] { required := [.«月转年»] }]

-- 收费 · 月转年时，平台对应的效果为收年度全价抵本期剩余天数月度比例价
def paragraph_16773 : Clause :=
  clause 16773 "附录5.c" "3482406613f204e8" [
    express .provider .effect .user [.«收年度全价抵本期剩余天数月度比例价»] { required := [.«月转年»] }]

-- 额度 · 月转年时，平台应重置至新套餐搜索量
def paragraph_16821 : Clause :=
  clause 16821 "附录5.d" "953d5cb013e277ff" [
    express .provider .duty .user [.«重置至新套餐搜索量»] { required := [.«月转年»] }]

-- 旧版 · 平台有权调整套餐并对新客停售
def paragraph_16850 : Clause :=
  clause 16850 "@16850" "821c77884e44e684" [
    express .provider .power .user [.«调整套餐并对新客停售»],
    express .provider .duty .user [.«书面通知能否继续»] { required := [.«已订旧版»] },
    express .user .ban .provider [.«重订原旧版»] { required := [.«已取消旧版»] },
    express .user .permission .provider [.«随时订其他可用套餐»]]

-- 试用 · 用户不得同账户多次试用
def paragraph_16981 : Clause :=
  clause 16981 "@16981" "ba89dcfdefb2ccf9" [
    express .user .ban .provider [.«同账户多次试用»],
    express .parties .effect .provider [.«订阅立即终止未用权限没收»] { required := [.«试用中退免费»] },
    express .parties .effect .provider [.«试用立即终止转适用定价一至五项»] { required := [.«试用中付费档间升降»] }]

-- 取整 · 按比例计价时，平台对应的效果为四舍五入至两位小数
def paragraph_17114 : Clause :=
  clause 17114 "@17114" "77abfa9d14e0b4c3" [
    express .provider .effect .user [.«四舍五入至两位小数»] { required := [.«按比例计价»] }]

def agreement : Agreement where
  version := "alibaba-alibabacom-aimode-cn-302b384c38e6ce4e"
  operator := "Accio Global Technology PTE.LTD. 和／或杭州阿里巴巴海外信息技术有限公司（附件另写国际信息技术）"
  clauses := [
    paragraph_27, paragraph_40, paragraph_240, paragraph_488,
    paragraph_524, paragraph_592, paragraph_660, paragraph_704,
    paragraph_813, paragraph_883, paragraph_1013, paragraph_1054,
    paragraph_1130, paragraph_1239, paragraph_1303, paragraph_1357,
    paragraph_1465, paragraph_1510, paragraph_1568, paragraph_1742,
    paragraph_1775, paragraph_1790, paragraph_1814, paragraph_1838,
    paragraph_1862, paragraph_1892, paragraph_1914, paragraph_1952,
    paragraph_2002, paragraph_2017, paragraph_2063, paragraph_2147,
    paragraph_2249, paragraph_2257, paragraph_2356, paragraph_2545,
    paragraph_2628, paragraph_2677, paragraph_2867, paragraph_2954,
    paragraph_3459, paragraph_3563, paragraph_3728, paragraph_3743,
    paragraph_3835, paragraph_3912, paragraph_3960, paragraph_4073,
    paragraph_4176, paragraph_4299, paragraph_4357, paragraph_4427,
    paragraph_4526, paragraph_4690, paragraph_4752, paragraph_4962,
    paragraph_5008, paragraph_5241, paragraph_5258, paragraph_5297,
    paragraph_5323, paragraph_5404, paragraph_5466, paragraph_5521,
    paragraph_5559, paragraph_5622, paragraph_5639, paragraph_5682,
    paragraph_5757, paragraph_5793, paragraph_5809, paragraph_5828,
    paragraph_5872, paragraph_5914, paragraph_5935, paragraph_6013,
    paragraph_6048, paragraph_6071, paragraph_6096, paragraph_6120,
    paragraph_6170, paragraph_6213, paragraph_6234, paragraph_6289,
    paragraph_6329, paragraph_6386, paragraph_6452, paragraph_6538,
    paragraph_6575, paragraph_6731, paragraph_6875, paragraph_6925,
    paragraph_6993, paragraph_7012, paragraph_7128, paragraph_7193,
    paragraph_7243, paragraph_7295, paragraph_7377, paragraph_7524,
    paragraph_7690, paragraph_7756, paragraph_7771, paragraph_7785,
    paragraph_7813, paragraph_7828, paragraph_7865, paragraph_7899,
    paragraph_7968, paragraph_8041, paragraph_8083, paragraph_8130,
    paragraph_8180, paragraph_8223, paragraph_8448, paragraph_8614,
    paragraph_8744, paragraph_8861, paragraph_8944, paragraph_8996,
    paragraph_9413, paragraph_9572, paragraph_9664, paragraph_9699,
    paragraph_9954, paragraph_10106, paragraph_10395, paragraph_10680,
    paragraph_10801, paragraph_10818, paragraph_10870, paragraph_10945,
    paragraph_10971, paragraph_10992, paragraph_11026, paragraph_11125,
    paragraph_11166, paragraph_11257, paragraph_11335, paragraph_11397,
    paragraph_11408, paragraph_11433, paragraph_11556, paragraph_11702,
    paragraph_11742, paragraph_11851, paragraph_11970, paragraph_12094,
    paragraph_12134, paragraph_12171, paragraph_12240, paragraph_12290,
    paragraph_12351, paragraph_12384, paragraph_12424, paragraph_12455,
    paragraph_12488, paragraph_12549, paragraph_12575, paragraph_12622,
    paragraph_12651, paragraph_12740, paragraph_12961, paragraph_13090,
    paragraph_13140, paragraph_13188, paragraph_13215, paragraph_13280,
    paragraph_13391, paragraph_13650, paragraph_13784, paragraph_13851,
    paragraph_13922, paragraph_13982, paragraph_14028, paragraph_14069,
    paragraph_14150, paragraph_14252, paragraph_14284, paragraph_14428,
    paragraph_14469, paragraph_14521, paragraph_14623, paragraph_14860,
    paragraph_14990, paragraph_15177, paragraph_15383, paragraph_15548,
    paragraph_15660, paragraph_15706, paragraph_15910, paragraph_16074,
    paragraph_16198, paragraph_16448, paragraph_16489, paragraph_16530,
    paragraph_16631, paragraph_16642, paragraph_16655, paragraph_16708,
    paragraph_16744, paragraph_16755, paragraph_16773, paragraph_16821,
    paragraph_16850, paragraph_16981, paragraph_17114]

end Lean4Terms.Corporations.Alibaba.AlibabaCom.CN.AIMode.Observed20261220H302b384c
