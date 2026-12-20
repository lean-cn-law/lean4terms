import Lean4Terms.Domains.Terms.Agreement

namespace Lean4Terms.Corporations.Alibaba.AlibabaCom.CN.Terms.Effective20250929H89e0837f

open Lean4Terms.Agreements

-- 阅读 · 用户被建议仔细阅读条款
def paragraph_2435 : Clause :=
  clause 2435 "@2435" "389a5661dd60b37c" [
    express .user .advice .provider [.«仔细阅读条款»]]

-- 范围 · 双方对应的效果为包括国际站网页移动应用及其他门户、与第二条所定主体缔结约束性协议
def paragraph_2450 : Clause :=
  clause 2450 "@2450" "cb428eb241fe128d" [
    express .parties .effect .provider [.«包括国际站网页移动应用及其他门户», .«与第二条所定主体缔结约束性协议»]]

-- 并入 · 双方对应的效果为网站与服务含软件产品电子平台受本文隐私上架及其他规则约束
def paragraph_2715 : Clause :=
  clause 2715 "1.1" "a90c99dd424d9490" [
    express .parties .effect .provider [.«网站与服务含软件产品电子平台受本文隐私上架及其他规则约束»],
    express .user .effect .provider [.«接受条款并受约束»] { required := [.«访问并使用网站或服务»] },
    express .user .ban .provider [.«访问使用网站服务»]
      { required := [.«不接受全部条款»] }]
    (needs := ["阿里巴巴隐私政策", "产品上架政策", "其他网站规则"])

-- 资格 · 下列任一情形排除接受与使用
def paragraph_2940 : Clause :=
  clause 2940 "1.2" "ea1e752ac9bac05c" [] (reason := "下列任一情形排除接受与使用")

-- 年龄 · 未达订约法龄时，用户不得访问使用网站服务、接受条款
def paragraph_2981 : Clause :=
  clause 2981 "1.2.(a)" "95502a0b19980ce8" [
    express .user .ban .provider [.«访问使用网站服务», .«接受条款»]
      { required := [.«未达订约法龄»] }] (sources := [2940])

-- 法限 · 香港居住地访问地等法律不许接收服务时，用户不得访问使用网站服务、接受条款
def paragraph_3009 : Clause :=
  clause 3009 "1.2.(b)" "5da7ea4dbc6c2a90" [
    express .user .ban .provider [.«访问使用网站服务», .«接受条款»]
      { required := [.«香港居住地访问地等法律不许接收服务»] }] (sources := [2940])

-- 修订 · 平台有权随时在站公示修订条款
def paragraph_3075 : Clause :=
  clause 3075 "1.3" "957235c685f792f1" [
    express .provider .power .user [.«随时在站公示修订条款»],
    express .user .effect .provider [.«同意修订适用»] { required := [.«继续访问或使用»] }]

-- 译文 · 平台提供译文时，双方适用顺序为使用访问以英文为准
def paragraph_3158 : Clause :=
  clause 3158 "1.4" "437e7e78e4a474da" [
    express .parties .priority .provider [.«使用访问以英文为准»]
      { required := [.«平台提供译文»] }
      (takesPriority := ["英文使用条款"])]
    (needs := ["英文使用条款"])

-- 补充 · 用户可能需与平台或关联方另签线上线下协议
def paragraph_3224 : Clause :=
  clause 3224 "1.5" "37c21582cc69fc47" [
    express .user .possibility .provider [.«需与平台或关联方另签线上线下协议»],
    express .parties .priority .provider [.«仅有关服务功能优先附加协议»]
      { required := [.«附加协议与条款冲突»] }
      (takesPriority := ["冲突服务的附加协议"])]
    (needs := ["冲突服务的附加协议"])

-- 修改 · 排除授权人员书面修改时，双方不得其他方式更改条款
def paragraph_3342 : Clause :=
  clause 3342 "1.6" "48d325d8314a66cd" [
    express .parties .ban .provider [.«其他方式更改条款»] { excluded := [.«授权人员书面修改»] }]

-- 内地 · 注册会员且来自中国大陆时，双方对应的效果为杭州阿里巴巴广告签约
def paragraph_3382 : Clause :=
  clause 3382 "2.1" "ecd78467bef2cfda" [
    express .parties .effect .provider [.«杭州阿里巴巴广告签约»] { required := [.«注册会员», .«来自中国大陆»] }]

-- 港澳 · 注册会员且来自港澳时，双方对应的效果为阿里香港公司签约
def paragraph_3426 : Clause :=
  clause 3426 "2.1@3426" "278b2f9661c1619e" [
    express .parties .effect .provider [.«阿里香港公司签约»] { required := [.«注册会员», .«来自港澳»] }]

-- 另列 · 以下两项任一条件成立的注册会员与新加坡主体订约
def paragraph_3465 : Clause :=
  clause 3465 "2.1@3465" "0eaa303fe45449b2" [] (reason := "以下两项任一条件成立的注册会员与新加坡主体订约")

-- 来源 · 注册会员且来自大陆港澳以外时，双方对应的效果为阿里新加坡电商签约
def paragraph_3479 : Clause :=
  clause 3479 "2.1.(a)" "de29b9981d132f86" [
    express .parties .effect .provider [.«阿里新加坡电商签约»]
      { required := [.«注册会员», .«来自大陆港澳以外»] }] (sources := [3465])

-- 访问 · 注册会员且从指定法域访问并使用时，双方对应的效果为阿里新加坡电商签约
def paragraph_3503 : Clause :=
  clause 3503 "2.1.(b)" "899e7c734a2e93bf" [
    express .parties .effect .provider [.«阿里新加坡电商签约»] { required := [.«注册会员», .«从指定法域访问并使用»] },
    express .provider .permission .user [.«委托关联方部分服务»]] (sources := [3465])

-- 法域 · 双方对应的效果为指定法域为俄及所列十国
def paragraph_3656 : Clause :=
  clause 3656 "2.1@3656" "4272044000412633" [
    express .parties .effect .provider [.«指定法域为俄及所列十国»]]

-- 注册 · 使用指定服务时，用户应先注册会员
def paragraph_3729 : Clause :=
  clause 3729 "2.2" "ef9bc8920e55b584" [
    express .user .duty .provider [.«先注册会员»] { required := [.«使用指定服务»] },
    express .provider .power .user [.«不预告限付费者或另设条件»]]

-- 差异 · 平台可能各地区服务范围不同
def paragraph_3824 : Clause :=
  clause 3824 "2.3" "959fdfe6d3815590" [
    express .provider .possibility .user [.«各地区服务范围不同»],
    express .provider .disclaimer .user [.«保证特定服务或同等功能»],
    express .provider .power .user [.«限制拒绝或分级提供»]]

-- 调整 · 平台有权无须预告推出调整升级设限暂停或停止
def paragraph_3990 : Clause :=
  clause 3990 "2.4" "3810a9b74700b649" [
    express .provider .power .user [.«无须预告推出调整升级设限暂停或停止»],
    express .provider .ban .user [.«实质不利影响付费享用»] { required := [.«付费服务»] }]

-- 关联 · 相关主体可能代表平台提供部分服务
def paragraph_4107 : Clause :=
  clause 4107 "2.5" "56c615c2328058b5" [
    express .group .possibility .user [.«代表平台提供部分服务»]]

-- 推广 · 按本款列举项目界定推广服务
def paragraph_4142 : Clause :=
  clause 4142 "2.6" "36185f5016299b41" [
    express .parties .effect .provider [.«推广含顶级展位»],
    express .parties .effect .provider [.«推广含自营第三方渠道直接间接支持用户业务品牌内容及衍生品»],
    express .parties .effect .provider [.«推广含平台后续公告服务»]]

-- 提供 · 平台有权自行决定推广服务可用范围
def paragraph_4393 : Clause :=
  clause 4393 "2.6@4393" "4c6d7dde433a6eda" [
    express .provider .power .user [.«自行决定推广服务可用范围»]]

-- 守法 · 访问或使用时，用户应遵守适用法律法规
def paragraph_4434 : Clause :=
  clause 4434 "3.1" "7569b887794f1292" [
    express .user .duty .provider [.«遵守适用法律法规»] { required := [.«访问或使用»] }]

-- 限制 · 用户承诺下列使用限制并涉及第三方自动化
def paragraph_4488 : Clause :=
  clause 4488 "3.2" "915711fc0b85299c" [] (reason := "用户承诺下列使用限制并涉及第三方自动化")

-- 复制 · 用户不得复制下载再发布售卖分发转售服务或站内内容
def paragraph_4496 : Clause :=
  clause 4496 "3.2.(a)" "7af650f24afa1475" [
    express .user .ban .provider [.«复制下载再发布售卖分发转售服务或站内内容»]] (sources := [4488])

-- 竞争 · 用户不得为竞争经营或商业利用复制汇编使用内容
def paragraph_4592 : Clause :=
  clause 4592 "3.2.(b)" "9ac9d7dd49591029" [
    express .user .ban .provider [.«为竞争经营或商业利用复制汇编使用内容»],
    express .user .ban .provider [.«系统检索建库»] { excluded := [.«书面许可检索»] },
    express .user .ban .provider [.«使用网站内容»] { required := [.«未明许用途»] }] (sources := [4488])

-- 代理 · 第三方智能体或自动化程序，排除事先明确书面许可时，第三方不得访问调用或操作平台产品服务
def paragraph_4776 : Clause :=
  clause 4776 "3.2.(c)" "f92c8621b71aaf40" [
    express .external .ban .provider [.«访问调用或操作平台产品服务»]
      { required := [.«第三方智能体或自动化程序»],
        excluded := [.«事先明确书面许可»] },
    express .external .ban .provider [.«访问调用或操作平台产品服务»]
      { required := [.«第三方智能体或自动化程序»],
        excluded := [.«完成必要安全合规评估»] },
    express .external .ban .provider [.«隐匿伪装身份或授权», .«规避突破安全校验措施»]
      { required := [.«第三方智能体或自动化程序»] },
    express .external .duty .provider [.«如实响应配合»] { required := [.«第三方智能体或自动化程序», .«触发安全校验»] },
    express .provider .power .user [.«采取必要技术限制风险处置并追责索赔»]
      { required := [.«漠视违反访问规则»] }] (sources := [4488])

-- 隐私 · 用户被建议阅读适用隐私文件
def paragraph_5149 : Clause :=
  clause 5149 "3.3" "34679a3094cb2d4c" [
    express .user .advice .provider [.«阅读适用隐私文件»]] (needs := ["阿里巴巴隐私政策"])

-- 外站 · 平台可通过链接接口提供外站入口
def paragraph_5202 : Clause :=
  clause 5202 "3.4" "ac1a170bc4f02b60" [
    express .provider .permission .user [.«通过链接接口提供外站入口»],
    express .user .duty .provider [.«使用前阅读第三方条件与隐私»],
    express .provider .effect .user [.«不控制监看外站»],
    express .provider .disclaimer .user [.«外站及其提供内容产品服务»]]

-- 系统 · 用户不得损害平台或其他用户系统网络完整性、未经授权访问系统
def paragraph_5400 : Clause :=
  clause 5400 "3.5" "6aa141ba2aff0810" [
    express .user .ban .provider [.«损害平台或其他用户系统网络完整性», .«未经授权访问系统»]]

-- 评价 · 用户不得损害评价系统包括小号刷好评和无据差评
def paragraph_5485 : Clause :=
  clause 5485 "3.6" "8a83465dc1ea6430" [
    express .user .ban .provider [.«损害评价系统包括小号刷好评和无据差评»]]

-- 授权 · 法律允许且直接间接有利平台运营服务推广或用户业务，发布展示用户内容或向平台关联方或代表提供内容时，平台可全球永久免费不可撤销多层再许可、展示传输分发复制出版编辑改编翻译衍生、移除部分含水印标记、任何现有未来媒介含第三方渠道使用
def paragraph_5561 : Clause :=
  clause 5561 "3.7" "55daa18e45af39fe" [
    express .provider .permission .user [.«全球永久免费不可撤销多层再许可», .«展示传输分发复制出版编辑改编翻译衍生», .«移除部分含水印标记», .«任何现有未来媒介含第三方渠道使用»]
      { required := [.«法律允许», .«直接间接有利平台运营服务推广或用户业务»],
        alternatives := [.«发布展示用户内容», .«向平台关联方或代表提供内容»] },
    express .group .permission .user [.«同范围使用与再许可»]
      { required := [.«法律允许», .«直接间接有利平台运营服务推广或用户业务»],
        alternatives := [.«发布展示用户内容», .«向平台关联方或代表提供内容»] },
    express .user .duty .provider [.«保证有权授权且内容与许可使用含衍生不侵第三方权利»] { required := [.«授予内容许可»] },
    express .user .effect .provider [.«放弃向平台关联方受让人被许可人主张内容知识产权»]
      { required := [.«法律允许», .«服务相关使用»] },
    express .provider .duty .user [.«仅依法使用保存»] { required := [.«受数据保护法保护»] }]

-- 账户 · 使用指定服务时，用户应注册会员
def paragraph_6159 : Clause :=
  clause 6159 "4.1" "f8b9aad50dab9483" [
    express .user .duty .provider [.«注册会员»] { required := [.«使用指定服务»] },
    express .user .ban .provider [.«同时注册多个会员账户»] { excluded := [.«平台批准»] },
    express .provider .power .user [.«取消终止账户»] { required := [.«有理由怀疑同时注册或控制多账户»] },
    express .provider .power .user [.«以任何理由拒绝注册»]]

-- 分配 · 完成注册时，平台应分配账户会员号及自选密码
def paragraph_6309 : Clause :=
  clause 6309 "4.2" "6ffafc186f98104c" [
    express .provider .duty .user [.«分配账户会员号及自选密码»] { required := [.«完成注册»] },
    express .provider .possibility .user [.«提供限储邮箱»]]

-- 保密 · 双方对应的效果为账号与凭据一一对应
def paragraph_6408 : Clause :=
  clause 6408 "4.3" "76dc729651f64834" [
    express .parties .effect .provider [.«账号与凭据一一对应»],
    express .user .duty .provider [.«保密保障凭据安全»] { required := [.«注册会员»] },
    express .user .liability .provider [.«账户全部活动无论授权与否»] { required := [.«注册会员»] },
    express .user .ban .provider [.«分享转让允许他人包括同事使用账户或凭据»] { required := [.«注册会员»] },
    express .user .duty .provider [.«立即通知平台»]
      { required := [.«注册会员»],
        alternatives := [.«知悉擅用», .«发现账户安全问题»] }]

-- 拟制 · 账户下活动时，用户对应的效果为视为已授权
def paragraph_6629 : Clause :=
  clause 6629 "4.4" "0e1493f85c56b370" [
    express .user .effect .provider [.«视为已授权»] { required := [.«账户下活动»] }]

-- 共用 · 账户共用时，用户可能导致不可弥补损害
def paragraph_6743 : Clause :=
  clause 6743 "4.5" "da9b9f743f6070ee" [
    express .user .possibility .provider [.«导致不可弥补损害»] { required := [.«账户共用»] },
    express .user .liability .provider [.«赔平台关联方及人员全部损害含利润»] { required := [.«账户共用», .«造成损失»] },
    express .provider .disclaimer .user [.«相关损失»] { alternatives := [.«账户共用», .«未维护安全»] },
    express .provider .power .user [.«无责暂停或终止账户»] { alternatives := [.«账户共用», .«未维护安全»] }]

-- 声明 · 下三项均以会员身份作保证
def paragraph_6976 : Clause :=
  clause 6976 "5.1" "121f7fbfa87199e7" [] (reason := "下三项均以会员身份作保证")

-- 权限 · 注册会员时，用户应保证具备接受授权和履约权力
def paragraph_6991 : Clause :=
  clause 6991 "5.1.(a)" "ce7e9790ac63a5e5" [
    express .user .duty .provider [.«保证具备接受授权和履约权力»] { required := [.«注册会员»] }] (sources := [6976])

-- 目的 · 注册会员时，用户应保证仅为商业目的访问使用
def paragraph_7029 : Clause :=
  clause 7029 "5.1.(b)" "1cbd901d0e84d822" [
    express .user .duty .provider [.«保证仅为商业目的访问使用»] { required := [.«注册会员»] }] (sources := [6976])

-- 地址 · 企业会员时，组织应注册地填主要营业地分支视为总机构
def paragraph_7054 : Clause :=
  clause 7054 "5.1.(c)" "75199931255d518a" [
    express .organization .duty .provider [.«注册地填主要营业地分支视为总机构»]
      { required := [.«企业会员»] }] (sources := [6976])

-- 资料 · 注册会员时，用户应提交主体业务产品服务资料
def paragraph_7132 : Clause :=
  clause 7132 "5.2" "5f247cab56db3181" [
    express .user .duty .provider [.«提交主体业务产品服务资料»] { required := [.«注册会员»] }]

-- 质量 · 注册会员时，用户应保证注册及后续资料真实准确最新完整
def paragraph_7203 : Clause :=
  clause 7203 "5.2.(a)" "d8c26248255bd979" [
    express .user .duty .provider [.«保证注册及后续资料真实准确最新完整»]
      { required := [.«注册会员»] }] (sources := [7132])

-- 维护 · 注册会员时，用户应及时维护修正以保持真实准确最新完整
def paragraph_7251 : Clause :=
  clause 7251 "5.2.(b)" "4b4e827d5c7ba02c" [
    express .user .duty .provider [.«及时维护修正以保持真实准确最新完整»]
      { required := [.«注册会员»] }] (sources := [7132])

-- 联系 · 成为会员时，用户对应的效果为同意联系信息入库
def paragraph_7297 : Clause :=
  clause 7297 "5.3" "0d76e15e7135468a" [
    express .user .effect .provider [.«同意联系信息入库»] { required := [.«成为会员»] },
    express .provider .permission .user [.«按隐私政策与其他用户分享联系信息及使用个人信息»] { required := [.«成为会员»] },
    express .group .permission .user [.«按隐私政策与其他用户分享联系信息及使用个人信息»]
      { required := [.«成为会员»] }]
    (needs := ["隐私政策"])

-- 权利 · 会员对内容和交易权利的保证
def paragraph_7376 : Clause :=
  clause 7376 "5.4" "a483fa8576edb962" [] (reason := "会员对内容和交易权利的保证")

-- 许可 · 发布展示提交用户内容时，用户应自行取得必要第三方许可
def paragraph_7391 : Clause :=
  clause 7391 "5.4.(a)" "bbb42c30a9d094cb" [
    express .user .duty .provider [.«自行取得必要第三方许可»]
      { required := [.«发布展示提交用户内容»] }] (sources := [7376])

-- 侵权 · 发布展示提交用户内容时，用户应保证不侵第三方知识产权或其他人身财产权
def paragraph_7434 : Clause :=
  clause 7434 "5.4.(b)" "c7edccdd28c934ec" [
    express .user .duty .provider [.«保证不侵第三方知识产权或其他人身财产权»]
      { required := [.«发布展示提交用户内容»] }] (sources := [7376])

-- 销售 · 注册会员时，用户应保证有权且不侵权销售交易分销出口或要约
def paragraph_7508 : Clause :=
  clause 7508 "5.4.(c)" "06befecce1193649" [
    express .user .duty .provider [.«保证有权且不侵权销售交易分销出口或要约»]
      { required := [.«注册会员»] }] (sources := [7376])

-- 历史 · 注册会员时，用户应保证自己及相关人未被主要电商封禁移除或涉售假盗版
def paragraph_7591 : Clause :=
  clause 7591 "5.4.(d)" "3957ec874c982a09" [
    express .user .duty .provider [.«保证自己及相关人未被主要电商封禁移除或涉售假盗版»]
      { required := [.«注册会员»] }] (sources := [7376])

-- 内容 · 会员提交、展示和发布的内容须满足下列条件
def paragraph_7646 : Clause :=
  clause 7646 "5.5" "32d596209b3b90ed" [
    express .user .duty .provider [.«保证内容真实准确完整合法»] { required := [.«发布展示提交用户内容»] },
    express .user .ban .provider [.«发布虚假误导欺诈内容»] { required := [.«注册会员»] },
    express .user .ban .provider [.«发布诽谤威胁骚扰淫秽冒犯性露骨或有害未成年内容»] { required := [.«注册会员»] },
    express .user .ban .provider [.«发布或鼓励基于种族性别信仰国籍残疾性取向年龄的歧视»] { required := [.«注册会员»] },
    express .user .ban .provider [.«内容违反上架政策条款或附加协议»] { required := [.«注册会员»] },
    express .user .ban .provider [.«内容违法或鼓励可能违法行为含出口消费者价格竞争广告环境及汞等有害品»] { required := [.«注册会员»] },
    express .user .ban .provider [.«直接间接链接含可能违规内容网站»]
      { required := [.«注册会员»] }]
    (needs := ["产品上架政策"])

-- 行为 · 以下会员行为承诺各自独立
def paragraph_7964 : Clause :=
  clause 7964 "5.6" "98c375d0a778997e" [
    express .user .duty .provider [.«在站依法活动»] { required := [.«注册会员»] },
    express .user .duty .otherUser [.«诚信交易»] { required := [.«注册会员»] },
    express .user .duty .provider [.«遵守条款及附加协议»] { required := [.«注册会员»] },
    express .user .ban .provider [.«借服务欺诈含销赃盗卡»] { required := [.«注册会员»] },
    express .user .ban .provider [.«冒充歪曲身份或关联»] { required := [.«注册会员»] },
    express .user .ban .provider [.«垃圾信息或钓鱼»] { required := [.«注册会员»] },
    express .user .ban .provider [.«其他违法或鼓励教唆违法»] { required := [.«注册会员»] },
    express .user .ban .provider [.«试图复制利用或占有平台专有目录数据库清单»] { required := [.«注册会员»] },
    express .user .ban .provider [.«使用破坏干扰截取或侵占软硬件数据和个人信息的病毒装置代码»] { required := [.«注册会员»] },
    express .user .ban .provider [.«破坏数据系统网络完整性或未经授权访问»] { required := [.«注册会员»] },
    express .user .duty .provider [.«保证本人管理控制方关联方及组织经营法域未受经济或欺诈制裁»] { required := [.«注册会员»] },
    express .user .ban .provider [.«使平台或关联方担责»] { required := [.«注册会员»] }]

-- 同业 · 注册会员时，用户不得借网站账户服务开展相同或类似电商市场业务
def paragraph_8500 : Clause :=
  clause 8500 "5.7" "8086353ee66ce8f7" [
    express .user .ban .provider [.«借网站账户服务开展相同或类似电商市场业务»] { required := [.«注册会员»] }]

-- 推荐 · 提供业务推荐人时，用户应取得所需同意批准与豁免
def paragraph_8545 : Clause :=
  clause 8545 "5.8" "dbe0622f86de6ed9" [
    express .user .duty .provider [.«取得所需同意批准与豁免»] { required := [.«提供业务推荐人»] }]

-- 身份 · 提供业务推荐人时，用户应取得担任推荐人同意
def paragraph_8602 : Clause :=
  clause 8602 "5.8.(a)" "f83b9e6b35e8d6b8" [
    express .user .duty .provider [.«取得担任推荐人同意»] { required := [.«提供业务推荐人»] }] (sources := [8545])

-- 公布 · 提供业务推荐人时，用户应取得代为发布其联系信息推荐信评论同意
def paragraph_8623 : Clause :=
  clause 8623 "5.8.(b)" "548bcc34cd7e9c11" [
    express .user .duty .provider [.«取得代为发布其联系信息推荐信评论同意»]
      { required := [.«提供业务推荐人»] }] (sources := [8545])

-- 联系 · 提供业务推荐人时，用户应保证推荐信评论真实准确及允许第三方核实
def paragraph_8658 : Clause :=
  clause 8658 "5.8.(c)" "283c7478b05aa2f1" [
    express .user .duty .provider [.«保证推荐信评论真实准确及允许第三方核实»] { required := [.«提供业务推荐人»] },
    express .external .permission .user [.«无需会员同意联系推荐人»]
      { required := [.«提供业务推荐人»] }] (sources := [8545])

-- 合作 · 注册会员，提供服务所需或评估违约或处理投诉时，用户应提供必要资料批准与合理协助
def paragraph_8744 : Clause :=
  clause 8744 "5.9" "a7a23565b3345aeb" [
    express .user .duty .provider [.«提供必要资料批准与合理协助»]
      { required := [.«注册会员»],
        alternatives := [.«提供服务所需», .«评估违约», .«处理投诉»] },
    express .provider .noDuty .user [.«延长服务期»] { required := [.«不配合致延迟暂停终止»] },
    express .provider .disclaimer .user [.«相应损失»] { required := [.«不配合致延迟暂停终止»] }]

-- 监看 · 平台有权主动监看编辑控制
def paragraph_8907 : Clause :=
  clause 8907 "5.10" "8e5bf8eb8b052930" [
    express .provider .power .user [.«主动监看编辑控制»],
    express .provider .noDuty .user [.«主动监看编辑控制»],
    express .provider .effect .user [.«不背书核验认证会员内容»],
    express .user .liability .provider [.«自负沟通内容责任»] { required := [.«注册会员»] },
    express .user .possibility .provider [.«因发布承担法律责任»]]

-- 用途 · 用户不得个人消费或个人用途使用
def paragraph_9115 : Clause :=
  clause 9115 "5.11" "915d12281514c994" [
    express .user .ban .provider [.«个人消费或个人用途使用»],
    express .user .ban .provider [.«使用网站服务»] { excluded := [.«公司或公司代表»] },
    express .user .ban .provider [.«使用网站服务»] { excluded := [.«公司目的»] }]

-- 守法 · 注册会员时，用户应自行确保访问使用符合所在法域
def paragraph_9167 : Clause :=
  clause 9167 "5.12" "27df9e0776ab77cd" [
    express .user .duty .provider [.«自行确保访问使用符合所在法域»] { required := [.«注册会员»] }]

-- 经营 · 会员及关联方的合规保证
def paragraph_9232 : Clause :=
  clause 9232 "5.13" "c4b10af75ca53d42" [] (reason := "会员及关联方的合规保证")

-- 合规 · 注册会员时，用户应保证自己与关联方经营依法含安全隐私认证进出口劳工环境反贿赂洗钱
def paragraph_9249 : Clause :=
  clause 9249 "5.13.(a)" "046cb894170cfd9d" [
    express .user .duty .provider [.«保证自己与关联方经营依法含安全隐私认证进出口劳工环境反贿赂洗钱»]
      { required := [.«注册会员»] }] (sources := [9232])

-- 制裁 · 注册会员时，用户应保证自身及关联方非已颁或拟颁贸易制裁法律限制对象
def paragraph_9368 : Clause :=
  clause 9368 "5.13.(b)" "e1416b101c418847" [
    express .user .duty .provider [.«保证自身及关联方非已颁或拟颁贸易制裁法律限制对象»]
      { required := [.«注册会员»] }] (sources := [9232])

-- 标的 · 注册会员时，用户应保证自己及关联方不提供可能触发贸易制裁限制的产品服务
def paragraph_9434 : Clause :=
  clause 9434 "5.13.(c)" "dbf109eb611d4abb" [
    express .user .duty .provider [.«保证自己及关联方不提供可能触发贸易制裁限制的产品服务»]
      { required := [.«注册会员»] }] (sources := [9232])

-- 交易 · 注册会员时，用户应保证自身母公司关联方不直接间接与所指主体交易或提供资金货物服务
def paragraph_9500 : Clause :=
  clause 9500 "5.13.(d)" "53932be4bffa9ba8" [
    express .user .duty .provider [.«保证自身母公司关联方不直接间接与所指主体交易或提供资金货物服务»]
      { required := [.«注册会员»] }] (sources := [9232])

-- 出口 · 注册会员时，用户应始终遵守适用出口制裁规则含中美及安理会
def paragraph_9558 : Clause :=
  clause 9558 "5.13.(e)" "94b48f776c9eab2d" [
    express .user .duty .provider [.«始终遵守适用出口制裁规则含中美及安理会»]
      { required := [.«注册会员»] }] (sources := [9232])

-- 加州 · 适用于本人及关联方销售法定需加警示产品
def paragraph_9653 : Clause :=
  clause 9653 "5.13.(f)" "4bf2c7d8cc1b36e9" [] (sources := [9232]) (reason := "适用于本人及关联方销售法定需加警示产品")

-- 展示 · 需加州65号警示卖家时，用户应及时在详情页依法展示65号警示
def paragraph_9713 : Clause :=
  clause 9713 "5.13.(a)@9713" "140423ebabe83a12" [
    express .user .duty .provider [.«及时在详情页依法展示65号警示»]
      { required := [.«需加州65号警示卖家»] }] (sources := [9653])

-- 代示 · 需加州65号警示卖家时，平台可代为展示65号警示
def paragraph_9746 : Clause :=
  clause 9746 "5.13.(b)@9746" "c3a4501eb07b2826" [
    express .provider .permission .user [.«代为展示65号警示»]
      { required := [.«需加州65号警示卖家»] }] (sources := [9653])

-- 变更 · 需加州65号警示卖家，排除需修改或不再法定要求时，用户不得修订移除警示
def paragraph_9770 : Clause :=
  clause 9770 "5.13.(c)@9770" "7a1eb16011f9b952" [
    express .user .ban .provider [.«修订移除警示»]
      { required := [.«需加州65号警示卖家»],
        excluded := [.«需修改», .«不再法定要求»] }] (sources := [9653])

-- 目的地 · 注册会员时，用户应保证自己关联方产品符合当地及目的地法律及国际公约含劳工标准
def paragraph_9831 : Clause :=
  clause 9831 "5.13.(g)" "a4571f47e636a67e" [
    express .user .duty .provider [.«保证自己关联方产品符合当地及目的地法律及国际公约含劳工标准»] { required := [.«注册会员»] },
    express .provider .power .user [.«在该市场移除或停售产品»]
      { required := [.«该市场不允许产品»] }] (sources := [9232])

-- 停用 · 不符合以上要求时，用户应立即停用服务
def paragraph_10010 : Clause :=
  clause 10010 "5.13@10010" "d1035baf40cfbf67" [
    express .user .duty .provider [.«立即停用服务»] { required := [.«不符合以上要求»] },
    express .provider .power .user [.«酌处含终止服务关订单终止账户并保留权利»]
      { alternatives := [.«合理认为违法», .«合理认为有违法威胁»] }] (sources := [9232])

-- 处置 · 平台在合理认定下列情形时可裁量处置部分或全部内容
def paragraph_10175 : Clause :=
  clause 10175 "6.1" "660d708cbd27ddde" [] (reason := "平台在合理认定下列情形时可裁量处置部分或全部内容")

-- 违法 · 合理认为内容违法时，平台有权移除修改或拒绝部分全部内容
def paragraph_10256 : Clause :=
  clause 10256 "6.1.(i)" "c1185f9ea971eacd" [
    express .provider .power .user [.«移除修改或拒绝部分全部内容»]
      { required := [.«合理认为内容违法»] }] (sources := [10175])

-- 违约 · 合理认为内容违约时，平台有权移除修改或拒绝部分全部内容
def paragraph_10271 : Clause :=
  clause 10271 "6.1.(ii)" "193bc8c13fa82348" [
    express .provider .power .user [.«移除修改或拒绝部分全部内容»]
      { required := [.«合理认为内容违约»] }] (sources := [10175])

-- 责任 · 合理认为内容可能致平台或关联方担责时，平台有权移除修改或拒绝部分全部内容
def paragraph_10281 : Clause :=
  clause 10281 "6.1.(iii)" "dbf3d8e1c2d23dbe" [
    express .provider .power .user [.«移除修改或拒绝部分全部内容»]
      { required := [.«合理认为内容可能致平台或关联方担责»] }] (sources := [10175])

-- 侵权 · 合理认为内容侵权时，平台有权移除修改或拒绝部分全部内容
def paragraph_10306 : Clause :=
  clause 10306 "6.1.(iv)" "56daed7fa77c847c" [
    express .provider .power .user [.«移除修改或拒绝部分全部内容»]
      { required := [.«合理认为内容侵权»] }] (sources := [10175])

-- 损害 · 合理认为可能损会员第三人平台关联方利益时，平台有权移除修改或拒绝部分全部内容
def paragraph_10319 : Clause :=
  clause 10319 "6.1.(v)" "da662dde7c1a346b" [
    express .provider .power .user [.«移除修改或拒绝部分全部内容»]
      { required := [.«合理认为可能损会员第三人平台关联方利益»] }] (sources := [10175])

-- 其他 · 平台裁量认为其他不当且有合理依据时，平台有权移除修改或拒绝部分全部内容
def paragraph_10351 : Clause :=
  clause 10351 "6.1.(vi)" "ad4aa1b325616026" [
    express .provider .power .user [.«移除修改或拒绝部分全部内容»]
      { required := [.«平台裁量认为其他不当», .«有合理依据»] }] (sources := [10175])

-- 处分 · 会员违约或有合理理由认为会员违约时，平台有权酌情处分
def paragraph_10382 : Clause :=
  clause 10382 "6.2" "fbfea60518a94bb9" [
    express .provider .power .user [.«酌情处分»] { alternatives := [.«会员违约», .«有合理理由认为会员违约»] }]

-- 账号 · 会员违约或有合理理由认为会员违约时，平台有权暂停或终止本账户及平台裁定相关账户
def paragraph_10446 : Clause :=
  clause 10446 "6.2.(i)" "5677cfa4b1c0e127" [
    express .provider .power .user [.«暂停或终止本账户及平台裁定相关账户»]
      { alternatives := [.«会员违约», .«有合理理由认为会员违约»] },
    express .provider .disclaimer .user [.«暂停终止造成的相关损失»]
      { required := [.«依本项暂停或终止»] }] (sources := [10382])

-- 服务 · 会员违约或有合理理由认为会员违约时，平台有权限制降级暂停终止订阅及当前未来访问使用
def paragraph_10524 : Clause :=
  clause 10524 "6.2.(ii)" "c81e540849ec271f" [
    express .provider .power .user [.«限制降级暂停终止订阅及当前未来访问使用»]
      { alternatives := [.«会员违约», .«有合理理由认为会员违约»] }] (sources := [10382])

-- 内容 · 会员违约或有合理理由认为会员违约时，平台有权移除或限制上架及内容数量
def paragraph_10562 : Clause :=
  clause 10562 "6.2.(iii)" "eda80286e188df9f" [
    express .provider .power .user [.«移除或限制上架及内容数量»]
      { alternatives := [.«会员违约», .«有合理理由认为会员违约»] }] (sources := [10382])

-- 功能 · 会员违约或有合理理由认为会员违约时，平台有权酌定其他功能限制
def paragraph_10624 : Clause :=
  clause 10624 "6.2.(iv)" "93bae6fe8322f415" [
    express .provider .power .user [.«酌定其他功能限制»]
      { alternatives := [.«会员违约», .«有合理理由认为会员违约»] }] (sources := [10382])

-- 其他 · 会员违约或有合理理由认为会员违约时，平台有权酌定必要适当其他纠正处分处罚
def paragraph_10675 : Clause :=
  clause 10675 "6.2.(v)" "7e6a6e554008e9a1" [
    express .provider .power .user [.«酌定必要适当其他纠正处分处罚»]
      { alternatives := [.«会员违约», .«有合理理由认为会员违约»] }] (sources := [10382])

-- 认定 · 下列情形视为违约，未穷尽
def paragraph_10717 : Clause :=
  clause 10717 "6.3" "e46c2e0ad69a3517" [
    express .user .effect .provider [.«视为会员违约»]
      { required := [.«第三方投诉索赔», .«合理认为故意或实质不履约含收款未交或重大不符»] },
    express .user .effect .provider [.«视为会员违约»] { required := [.«合理怀疑盗卡或用虚假误导资料交易»] },
    express .user .effect .provider [.«视为会员违约»] { required := [.«合理怀疑信息过期不全不实不准误导»] },
    express .user .effect .provider [.«视为会员违约»] { required := [.«平台认为可能致自身关联方或其他用户财产损失或法律责任»] }]

-- 调查 · 疑似民刑事不当时，平台可配合公权私人调查员及受害方调查
def paragraph_11028 : Clause :=
  clause 11028 "6.4" "f81a08220ed0a764" [
    express .provider .permission .user [.«配合公权私人调查员及受害方调查»] { required := [.«疑似民刑事不当»] },
    express .provider .permission .user [.«披露身份联系账户交易活动»]
      { required := [.«法律政策允许»],
        alternatives := [.«政府监管执法或受害方要求», .«传票或其他法律行动»] },
    express .provider .disclaimer .user [.«披露结果与损失»] { required := [.«依本款披露»] },
    express .user .ban .provider [.«就披露起诉索赔»] { required := [.«依本款披露»] }]

-- 关联 · 收到关联协议违约通知，涉及不诚实欺诈或合理怀疑涉及不诚实欺诈时，平台有权合理裁量无责限制暂停或终止网站服务
def paragraph_11258 : Clause :=
  clause 11258 "6.5" "0ad7412b68f08527" [
    express .provider .power .user [.«合理裁量无责限制暂停或终止网站服务»]
      { required := [.«收到关联协议违约通知»],
        alternatives := [.«涉及不诚实欺诈», .«合理怀疑涉及不诚实欺诈»] },
    express .provider .permission .user [.«调查或要求会员确认»] { required := [.«收到关联协议违约通知»] },
    express .provider .noDuty .user [.«调查或要求会员确认»] { required := [.«收到关联协议违约通知»] }]

-- 赔偿 · 注册会员，提交展示发布内容引致损失或访问使用引致损失或违反条款或附加协议引致损失时，用户应赔偿并使平台关联方人员免损含全额法律费用
def paragraph_11435 : Clause :=
  clause 11435 "6.6" "d460fd4f072b17ae" [
    express .user .duty .provider [.«赔偿并使平台关联方人员免损含全额法律费用»]
      { required := [.«注册会员»],
        alternatives := [.«提交展示发布内容引致损失», .«访问使用引致损失», .«违反条款或附加协议引致损失»] }]

-- 内容 · 平台声明免于承担传输用户内容等材料
def paragraph_11561 : Clause :=
  clause 11561 "6.7" "ac58300e303ef196" [
    express .provider .disclaimer .user [.«传输用户内容等材料»],
    express .user .liability .provider [.«全部材料损害风险»] { required := [.«注册会员»] },
    express .provider .power .user [.«自费接管独占抗辩»] { required := [.«会员应赔事项»] },
    express .user .duty .provider [.«配合主张可用抗辩»] { required := [.«平台接管抗辩»] }]

-- 交易 · 平台对应的效果为提供买卖信息平台及会员下单缔约履约平台、不代表具体买卖方不控制标的
def paragraph_11762 : Clause :=
  clause 11762 "7.1" "ea56adf508f0e22f" [
    express .provider .effect .user [.«提供买卖信息平台及会员下单缔约履约平台», .«不代表具体买卖方不控制标的»],
    express .provider .disclaimer .user [.«标的质量安全合法可用及履约能力»],
    express .parties .effect .provider [.«会员线上交易受交易服务协议约束»]] (needs := ["交易服务协议"])

-- 核实 · 平台对应的效果为部分核实付费注册信息但不确认每人身份
def paragraph_11972 : Clause :=
  clause 11972 "7.2" "c0d9f38cfe6acf16" [
    express .provider .effect .user [.«部分核实付费注册信息但不确认每人身份»],
    express .user .advice .provider [.«多方评估交易相对人»]]

-- 风险 · 买方或卖方时，用户承担的责任为交易及标的后续活动全部风险
def paragraph_12133 : Clause :=
  clause 12133 "7.3" "b4320eb4ca1c0def" [
    express .user .liability .provider [.«交易及标的后续活动全部风险»] { alternatives := [.«买方», .«卖方»] },
    express .parties .effect .provider [.«交易风险含欺诈质量履约费用运输侵权抗辩及索赔»],
    express .parties .effect .provider [.«交易风险含消费者最终用户等使用受损索赔»],
    express .provider .disclaimer .user [.«交易风险相关损失费用及经营中断»]]

-- 条件 · 买方或卖方时，用户应自定履行付款退货担保运输保险税费权属许可仓储等并受交易协议附加义务约束
def paragraph_12629 : Clause :=
  clause 12629 "7.4" "46d1f67a006ff2bb" [
    express .user .duty .otherUser [.«自定履行付款退货担保运输保险税费权属许可仓储等并受交易协议附加义务约束»]
      { alternatives := [.«买方», .«卖方»] }]
    (needs := ["交易服务协议3.2"])

-- 资料 · 用户应按合理要求提供交易资料
def paragraph_12781 : Clause :=
  clause 12781 "7.5" "5087742ccce7cd95" [
    express .user .duty .provider [.«按合理要求提供交易资料»],
    express .provider .power .user [.«无责暂停或终止账户»] { required := [.«未提供所需交易资料»] }]

-- 免赔 · 与交易方争议时，用户应免除并赔偿平台及相关人员交易争议相关请求诉讼费用损失
def paragraph_12918 : Clause :=
  clause 12918 "7.6" "80f62fde9f9d3ecd" [
    express .user .duty .provider [.«免除并赔偿平台及相关人员交易争议相关请求诉讼费用损失»] { required := [.«与交易方争议»] }]

-- 现状 · 平台对应的效果为按现状可用含瑕疵提供
def paragraph_13062 : Clause :=
  clause 13062 "8.1" "4372ba6ad8b9eab6" [
    express .provider .effect .user [.«按现状可用含瑕疵提供»],
    express .provider .disclaimer .user [.«明示默示品质性能适用性等担保»] { required := [.«法律允许»] }]

-- 信息 · 法律允许时，平台声明免于承担信息效力准确当前性及标的无侵权等担保
def paragraph_13215 : Clause :=
  clause 13215 "8.2" "6747985896cc646e" [
    express .provider .disclaimer .user [.«信息效力准确当前性及标的无侵权等担保»] { required := [.«法律允许»] }]

-- 下载 · 下载或获取材料时，用户承担的责任为自担获取资料风险及双方系统和数据损失
def paragraph_13394 : Clause :=
  clause 13394 "8.3" "9e3e9360c8712e1a" [
    express .user .liability .provider [.«自担获取资料风险及双方系统和数据损失»] { required := [.«下载或获取材料»] },
    express .parties .effect .provider [.«口头书面建议不增加未明示担保»]]

-- 外部 · 平台可能提供第三方产品服务
def paragraph_13555 : Clause :=
  clause 13555 "8.4" "14ad36cb704cec10" [
    express .provider .possibility .user [.«提供第三方产品服务»],
    express .provider .disclaimer .user [.«第三方产品服务责任与担保»],
    express .group .disclaimer .user [.«第三方产品服务责任»]]

-- 赔偿 · 访问使用及推广引致损失请求或违反包括第五条在内保证陈述或条款时，用户应赔偿并使平台关联方人员免损含全额法律费用
def paragraph_13639 : Clause :=
  clause 13639 "8.5" "ada514cc8da601cb" [
    express .user .duty .provider [.«赔偿并使平台关联方人员免损含全额法律费用»]
      { alternatives := [.«访问使用及推广引致损失请求», .«违反包括第五条在内保证陈述或条款»] }]

-- 第三人 · 第三方就内容信息产品主张时，用户应赔偿使平台关联方人员免损含全部法律费用
def paragraph_13942 : Clause :=
  clause 13942 "8.6" "24b1755e4cceecf3" [
    express .user .duty .provider [.«赔偿使平台关联方人员免损含全部法律费用»] { required := [.«第三方就内容信息产品主张»] },
    express .provider .disclaimer .user [.«他人发布材料»],
    express .user .liability .provider [.«他人材料全部损害风险»],
    express .provider .power .user [.«自费接管独占抗辩»] { required := [.«用户应赔事项»] },
    express .user .duty .provider [.«配合主张可用抗辩»] { required := [.«平台接管抗辩»] }]

-- 免责 · 以下损害含直接、间接、惩罚性、利润、营业及信息损失等
def paragraph_14217 : Clause :=
  clause 14217 "8.7" "d3fbb117a2b1e7b7" [
    express .provider .disclaimer .user [.«所列各类损害»] { alternatives := [.«使用服务网站», .«无法使用服务网站»] },
    express .provider .disclaimer .user [.«所列各类损害»] { required := [.«用户或第三方购得或取得商品样本数据服务缺陷»] },
    express .provider .disclaimer .user [.«所列各类损害»]
      { alternatives := [.«侵犯第三方权利», .«相关权利主张或抗辩赔偿请求»] },
    express .provider .disclaimer .user [.«所列各类损害»] { required := [.«第三方擅访数据隐私»] },
    express .provider .disclaimer .user [.«所列各类损害»] { required := [.«用户言行»] },
    express .provider .disclaimer .user [.«所列各类损害»] { required := [.«其他网站服务相关事含过失»] }]

-- 上限 · 访问使用索赔时，平台对应的效果为以本自然年所付访问使用费与适用法最高允许额较高者限制每用户年度总责
def paragraph_14625 : Clause :=
  clause 14625 "8.8" "d4a76b02359ea84c" [
    express .provider .effect .user [.«以本自然年所付访问使用费与适用法最高允许额较高者限制每用户年度总责»]
      { required := [.«访问使用索赔»] },
    express .parties .priority .provider [.«尽管前述仍适用年度上限»]
      { required := [.«访问使用索赔»] }
      (takesPriority := ["使用条款8.8"])]
    (needs := ["使用条款8.8"])

-- 费用 · 双方对应的效果为第一比较项为本自然年实付访问使用费
def paragraph_14725 : Clause :=
  clause 14725 "8.8.(a)" "06db544b07808c25" [
    express .parties .effect .provider [.«第一比较项为本自然年实付访问使用费»]] (sources := [14625])

-- 期限 · 双方对应的效果为第二比较项为适用法最高允许额
def paragraph_14770 : Clause :=
  clause 14770 "8.8.(b)" "650728c6a94b7493" [
    express .parties .effect .provider [.«第二比较项为适用法最高允许额»],
    express .user .duty .provider [.«证明实际损害», .«诉因起一年内或适用法较长期限内提出»]
      { required := [.«使用索赔»] }] (sources := [14625])

-- 法限 · 平台对应的效果为限免责限法律最大许可无论已知应知损失风险
def paragraph_14869 : Clause :=
  clause 14869 "8.9" "30a14e1a4bb24f7f" [
    express .provider .effect .user [.«限免责限法律最大许可无论已知应知损失风险»]]

-- 停运 · 下列原因导致服务系统不可用不便或故障时免赔
def paragraph_14956 : Clause :=
  clause 14956 "9.1" "ffda256514fe1347" [] (reason := "下列原因导致服务系统不可用不便或故障时免赔")

-- 维护 · 维护停机致障时，平台声明免于承担服务系统不可用等损失
def paragraph_15020 : Clause :=
  clause 15020 "9.1.(i)" "2f174961201f2cae" [
    express .provider .disclaimer .user [.«服务系统不可用等损失»]
      { required := [.«维护停机致障»] }] (sources := [14956])

-- 通讯 · 通信中断或电信设备故障致无法传输时，平台声明免于承担服务系统不可用等损失
def paragraph_15031 : Clause :=
  clause 15031 "9.1.(ii)" "db7341b79b4dc767" [
    express .provider .disclaimer .user [.«服务系统不可用等损失»]
      { required := [.«通信中断或电信设备故障致无法传输»] }] (sources := [14956])

-- 不可抗 · 天灾战乱罢工政府司法行动第三人不履行等不可抗力致系统失效时，平台声明免于承担服务系统不可用等损失
def paragraph_15057 : Clause :=
  clause 15057 "9.1.(iii)" "73c344f18a572ee1" [
    express .provider .disclaimer .user [.«服务系统不可用等损失»]
      { required := [.«天灾战乱罢工政府司法行动第三人不履行等不可抗力致系统失效»] }] (sources := [14956])

-- 控制 · 超合理控制攻击电信升级第三方疫情等致暂停迟延或故障时，平台声明免于承担服务系统不可用等损失
def paragraph_15181 : Clause :=
  clause 15181 "9.1.(iv)" "25b215c9f0309d59" [
    express .provider .disclaimer .user [.«服务系统不可用等损失»]
      { required := [.«超合理控制攻击电信升级第三方疫情等致暂停迟延或故障»] }] (sources := [14956])

-- 归属 · 平台对应的效果为网站内容由平台所有或合法许可、平台关联方或许可人保留所有权知识产权商业秘密与剩余权利
def paragraph_15316 : Clause :=
  clause 15316 "10.1" "c45b480387d29cc3" [
    express .provider .effect .user [.«网站内容由平台所有或合法许可», .«平台关联方或许可人保留所有权知识产权商业秘密与剩余权利»]]

-- 标识 · 双方对应的效果为阿里及国际站标识归集团金牌供应商诚信通归阿里巴巴有限公司及关联方
def paragraph_15480 : Clause :=
  clause 15480 "10.2" "b1f9b862683237f7" [
    express .parties .effect .provider [.«阿里及国际站标识归集团金牌供应商诚信通归阿里巴巴有限公司及关联方»],
    express .user .ban .provider [.«复制修改使用发布所列标识»] { excluded := [.«获得授权»] }]

-- 第三方 · 平台可能引入第三方核验等服务
def paragraph_15696 : Clause :=
  clause 15696 "10.3" "8db42a5c0056d106" [
    express .provider .possibility .user [.«引入第三方核验等服务»],
    express .user .ban .provider [.«使用其商标服务标志标识»] { excluded := [.«第三方事前书面批准»] }]

-- 衍生 · 法律允许且平台或关联方依约用用户内容创作衍生时，平台对应的效果为享有衍生作品全部权益
def paragraph_15781 : Clause :=
  clause 15781 "10.4" "d42c9f3319b7397c" [
    express .provider .effect .user [.«享有衍生作品全部权益»] { required := [.«法律允许», .«平台或关联方依约用用户内容创作衍生»] },
    express .provider .permission .user [.«自由转让许可授予第三方或关联方»]
      { required := [.«法律允许», .«平台或关联方依约用用户内容创作衍生»] }]

-- 发送 · 向平台法律通知时，用户应书面面交快递或挂号寄香港指定法务地址
def paragraph_15892 : Clause :=
  clause 15892 "11.1" "b4992699c40c5606" [
    express .user .duty .provider [.«书面面交快递或挂号寄香港指定法务地址»] { required := [.«向平台法律通知»] },
    express .parties .effect .provider [.«对平台通知生效»] { required := [.«依指定方式平台收到»] }]

-- 通知 · 面交或按最后地址快递挂号传真电邮或免费公开区域公告时，双方对应的效果为对用户通知生效
def paragraph_16098 : Clause :=
  clause 16098 "11.2" "802626b8275a061d" [
    express .parties .effect .provider [.«对用户通知生效»]
      { alternatives := [.«面交或按最后地址快递挂号传真电邮», .«免费公开区域公告»] }]

-- 发出 · 平台能证明向该用户发出实体或电子沟通时，用户对应的效果为视为收到通知
def paragraph_16242 : Clause :=
  clause 16242 "11.2.a)" "665e9dd3452bb8b4" [
    express .user .effect .provider [.«视为收到通知»] { required := [.«平台能证明向该用户发出实体或电子沟通»] },
    express .user .effect .provider [.«视为收到通知»] { required := [.«免费公开区域公告»] }] (sources := [16098])

-- 书面 · 用户对应的效果为同意电子协议通知要求披露等满足书面要求
def paragraph_16309 : Clause :=
  clause 16309 "11.3" "698533b337f2a8af" [
    express .user .effect .provider [.«同意电子协议通知要求披露等满足书面要求»]]

-- 完整 · 双方对应的效果为构成完整约定替代同事项先前口头书面约定并受附加协议制约
def paragraph_16382 : Clause :=
  clause 16382 "12.1" "8830faaee78145df" [
    express .parties .effect .provider [.«构成完整约定替代同事项先前口头书面约定并受附加协议制约»]] (needs := ["附加协议"])

-- 关系 · 双方对应的效果为独立缔约不成立代理合伙合资雇佣特许
def paragraph_16468 : Clause :=
  clause 16468 "12.2" "1ee69df325682b14" [
    express .parties .effect .provider [.«独立缔约不成立代理合伙合资雇佣特许»]]

-- 分割 · 条款被认定无效或不可执行时，双方对应的效果为删除该项其余继续有效执行
def paragraph_16517 : Clause :=
  clause 16517 "12.3" "abd2a54d6a941c2c" [
    express .parties .effect .provider [.«删除该项其余继续有效执行»] { required := [.«条款被认定无效或不可执行»] }]

-- 标题 · 双方对应的效果为标题仅参考不界定解释范围
def paragraph_16570 : Clause :=
  clause 16570 "12.4" "fdb2ecf2ad04837e" [
    express .parties .effect .provider [.«标题仅参考不界定解释范围»]]

-- 弃权 · 平台对应的效果为未行权或未追究不构成放弃及于后续类似违约
def paragraph_16613 : Clause :=
  clause 16613 "12.5" "5b8a731337f40d34" [
    express .provider .effect .user [.«未行权或未追究不构成放弃及于后续类似违约»]]

-- 转让 · 平台有权转让全部权利利益义务给任何人
def paragraph_16689 : Clause :=
  clause 16689 "12.6" "fb6c03aa1538e3e7" [
    express .provider .power .user [.«转让全部权利利益义务给任何人»],
    express .user .ban .provider [.«全部或部分转让协议»]]

-- 争议 · 杭州阿里巴巴广告签约时，双方对应的效果为中国法与杭州余杭基层法院专属管辖
def paragraph_16778 : Clause :=
  clause 16778 "12.7" "5ad2cf65e1fd32b1" [
    express .parties .effect .provider [.«中国法与杭州余杭基层法院专属管辖»] { required := [.«杭州阿里巴巴广告签约»] },
    express .parties .effect .provider [.«香港法排除冲突规则»]
      { alternatives := [.«阿里香港公司签约», .«阿里新加坡电商签约»] },
    express .parties .effect .provider [.«香港法院专属管辖»]
      { excluded := [.«适用法另定»],
        alternatives := [.«阿里香港公司签约», .«阿里新加坡电商签约»] }]

-- 反馈 · 用户可向客服反馈咨询
def paragraph_16999 : Clause :=
  clause 16999 "12.8" "d5fee32896f312fe" [
    express .user .permission .provider [.«向客服反馈咨询»]]

-- 文本 · 双方适用顺序为英文规则优先
def paragraph_17154 : Clause :=
  clause 17154 "12.8@17154" "3d19bb111f677350" [
    express .parties .priority .provider [.«英文规则优先»]
      (takesPriority := ["国际站规则页尾英文版说明"])]
    (needs := ["国际站规则页尾英文版说明", "国际站英文使用条款"])

def agreement : Agreement where
  version := "alibaba-alibabacom-terms-cn-89e0837fa5036d6f"
  operator := "杭州阿里巴巴广告有限公司、阿里巴巴香港有限公司或 Alibaba.com Singapore E-Commerce Private Limited"
  clauses := [
    paragraph_2435, paragraph_2450, paragraph_2715, paragraph_2940,
    paragraph_2981, paragraph_3009, paragraph_3075, paragraph_3158,
    paragraph_3224, paragraph_3342, paragraph_3382, paragraph_3426,
    paragraph_3465, paragraph_3479, paragraph_3503, paragraph_3656,
    paragraph_3729, paragraph_3824, paragraph_3990, paragraph_4107,
    paragraph_4142, paragraph_4393, paragraph_4434, paragraph_4488,
    paragraph_4496, paragraph_4592, paragraph_4776, paragraph_5149,
    paragraph_5202, paragraph_5400, paragraph_5485, paragraph_5561,
    paragraph_6159, paragraph_6309, paragraph_6408, paragraph_6629,
    paragraph_6743, paragraph_6976, paragraph_6991, paragraph_7029,
    paragraph_7054, paragraph_7132, paragraph_7203, paragraph_7251,
    paragraph_7297, paragraph_7376, paragraph_7391, paragraph_7434,
    paragraph_7508, paragraph_7591, paragraph_7646, paragraph_7964,
    paragraph_8500, paragraph_8545, paragraph_8602, paragraph_8623,
    paragraph_8658, paragraph_8744, paragraph_8907, paragraph_9115,
    paragraph_9167, paragraph_9232, paragraph_9249, paragraph_9368,
    paragraph_9434, paragraph_9500, paragraph_9558, paragraph_9653,
    paragraph_9713, paragraph_9746, paragraph_9770, paragraph_9831,
    paragraph_10010, paragraph_10175, paragraph_10256, paragraph_10271,
    paragraph_10281, paragraph_10306, paragraph_10319, paragraph_10351,
    paragraph_10382, paragraph_10446, paragraph_10524, paragraph_10562,
    paragraph_10624, paragraph_10675, paragraph_10717, paragraph_11028,
    paragraph_11258, paragraph_11435, paragraph_11561, paragraph_11762,
    paragraph_11972, paragraph_12133, paragraph_12629, paragraph_12781,
    paragraph_12918, paragraph_13062, paragraph_13215, paragraph_13394,
    paragraph_13555, paragraph_13639, paragraph_13942, paragraph_14217,
    paragraph_14625, paragraph_14725, paragraph_14770, paragraph_14869,
    paragraph_14956, paragraph_15020, paragraph_15031, paragraph_15057,
    paragraph_15181, paragraph_15316, paragraph_15480, paragraph_15696,
    paragraph_15781, paragraph_15892, paragraph_16098, paragraph_16242,
    paragraph_16309, paragraph_16382, paragraph_16468, paragraph_16517,
    paragraph_16570, paragraph_16613, paragraph_16689, paragraph_16778,
    paragraph_16999, paragraph_17154]

end Lean4Terms.Corporations.Alibaba.AlibabaCom.CN.Terms.Effective20250929H89e0837f
