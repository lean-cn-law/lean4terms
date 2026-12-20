import Lean4Terms.Domains.Terms.Agreement

namespace Lean4Terms.Corporations.Alibaba.AlibabaCom.US.FreeMembership.Effective20260309H48eea8b2

open Lean4Terms.Agreements

-- 阅读 · 用户被建议注意权利救济责任限制诉讼准据法管辖
def paragraph_7077 : Clause :=
  clause 7077 "@7077" "58f4f6b28e64473f" [
    express .user .advice .provider [.«注意权利救济责任限制诉讼准据法管辖»]]

-- 用途 · 双方对应的效果为国际站网站移动应用等仅限商业用途
def paragraph_7517 : Clause :=
  clause 7517 "@7517" "4085af67f1e5f0b5" [
    express .parties .effect .provider [.«国际站网站移动应用等仅限商业用途»],
    express .user .ban .provider [.«访问使用网站服务»] { required := [.«最终用户»], excluded := [.«商业用途»] },
    express .user .liability .provider [.«非商业访问使用全部风险责任»]
      { required := [.«访问或使用»],
        excluded := [.«商业用途»] },
    express .user .duty .provider [.«承认达到订约法龄»] { required := [.«自然人会员»] }]

-- 会员 · 平台对应的效果为依约提供访问使用免费服务权限
def paragraph_8366 : Clause :=
  clause 8366 "1.1" "c5a8660bf6b7481d" [
    express .provider .effect .user [.«依约提供访问使用免费服务权限»]]

-- 相对方 · 按地域、推广服务与访问条件分配
def paragraph_8912 : Clause :=
  clause 8912 "1.1@8912" "1805ea81db437c4c" [] (reason := "按地域、推广服务与访问条件分配")

-- 内地 · 来自中国大陆，排除推广服务时，双方对应的效果为杭州阿里巴巴广告签约
def paragraph_8943 : Clause :=
  clause 8943 "@8943" "0c7fed32ec4b78fe" [
    express .parties .effect .provider [.«杭州阿里巴巴广告签约»]
      { required := [.«来自中国大陆»],
        excluded := [.«推广服务»] },
    express .parties .effect .provider [.«阿里香港公司签约»]
      { required := [.«来自中国大陆», .«推广服务»] }] (sources := [8912])
    (needs := ["国际站使用条款@AIU"])

-- 境外 · 下列任一项分配新加坡主体
def paragraph_9278 : Clause :=
  clause 9278 "@9278" "6548b563e234bfa7" [] (sources := [8912]) (reason := "下列任一项分配新加坡主体")

-- 来源 · 来自大陆以外时，双方对应的效果为阿里新加坡电商签约
def paragraph_9294 : Clause :=
  clause 9294 "1.1.(i)" "27ded0e52e798bbc" [
    express .parties .effect .provider [.«阿里新加坡电商签约»]
      { required := [.«来自大陆以外»] }] (sources := [9278])

-- 访问 · 从指定法域访问并使用时，双方对应的效果为阿里新加坡电商签约
def paragraph_9346 : Clause :=
  clause 9346 "1.1.(ii)" "b73b100b0b430430" [
    express .parties .effect .provider [.«阿里新加坡电商签约»]
      { required := [.«从指定法域访问并使用»] }] (sources := [9278])

-- 法域 · 双方对应的效果为指定法域为俄及所列十国
def paragraph_9553 : Clause :=
  clause 9553 "@9553" "4bcba66fda909939" [
    express .parties .effect .provider [.«指定法域为俄及所列十国»]] (sources := [8912])

-- 接受 · 平台可委托关联方部分服务
def paragraph_9727 : Clause :=
  clause 9727 "1.1@9727" "75a46aadf2b0acbd" [
    express .provider .permission .user [.«委托关联方部分服务»],
    express .user .effect .provider [.«表示接受下列条件»] { required := [.«使用服务»] },
    express .user .ban .provider [.«使用服务»] { required := [.«不接受全部条款»] },
    express .user .effect .provider [.«同意会员使用上架隐私各条款»] { required := [.«完成注册», .«点击同意»] },
    express .parties .effect .provider [.«免费会员协议尚不生效»] { excluded := [.«已激活账户»] },
    express .parties .effect .provider [.«未定义术语沿用使用条款»]]
    (needs := ["国际站使用条款@AIU", "产品上架政策", "隐私政策"])

-- 更新 · 平台有权随时公告修订
def paragraph_10599 : Clause :=
  clause 10599 "1.2" "bc1c637587be29a1" [
    express .provider .power .user [.«随时公告修订»],
    express .parties .effect .provider [.«公布即生效»] { required := [.«已公告修订»] },
    express .user .effect .provider [.«视为接受修订»] { required := [.«已公告修订», .«继续使用»] },
    express .user .duty .provider [.«定期查看更新»],
    express .provider .noDuty .user [.«公告外主动通知»]]

-- 免费 · 排除依约终止时，平台对应的效果为不定期免费提供
def paragraph_11199 : Clause :=
  clause 11199 "2.1" "02b1d4e255a2d86a" [
    express .provider .effect .user [.«不定期免费提供»] { excluded := [.«依约终止»] }]

-- 核心 · 平台有权酌定增改或因计划内外维护暂停核心功能
def paragraph_11343 : Clause :=
  clause 11343 "2.2" "63dd8429c9bd0fbe" [
    express .provider .power .user [.«酌定增改或因计划内外维护暂停核心功能»],
    express .provider .duty .user [.«通知会员»] { required := [.«核心功能增改或维护暂停»] }]

-- 主体 · 用户可展示编辑业务基本信息
def paragraph_11600 : Clause :=
  clause 11600 "2.2.a)" "1642d36ffa411daf" [
    express .user .permission .provider [.«展示编辑业务基本信息»]] (sources := [11343])

-- 产品 · 用户可展示编辑至少五种产品描述规格图片
def paragraph_11824 : Clause :=
  clause 11824 "2.2.b)" "1bd3b4ea80c652fe" [
    express .user .permission .provider [.«展示编辑至少五种产品描述规格图片»]] (sources := [11343])

-- 求购 · 用户可无限量公开发布求购产品服务信息
def paragraph_11941 : Clause :=
  clause 11941 "2.2.c)" "1f2dd229bafcaffe" [
    express .user .permission .provider [.«无限量公开发布求购产品服务信息»]] (sources := [11343])

-- 收费 · 平台有权随时无责暂停或终止全部部分免费权益、随时自行决定对服务或功能收费
def paragraph_12107 : Clause :=
  clause 12107 "2.3" "f1ce1d4166378966" [
    express .provider .power .user [.«随时无责暂停或终止全部部分免费权益», .«随时自行决定对服务或功能收费»]]

-- 差异 · 平台可能各地区服务范围不同
def paragraph_12482 : Clause :=
  clause 12482 "2.4" "0459541184533158" [
    express .provider .possibility .user [.«各地区服务范围不同»],
    express .provider .disclaimer .user [.«保证特定服务或同等功能»]]

-- 核验 · 平台可能以平台或认可第三方核验身份或指定银行账户为交易功能条件
def paragraph_12737 : Clause :=
  clause 12737 "2.5" "92d1d80f2c74c3b6" [
    express .provider .possibility .user [.«以平台或认可第三方核验身份或指定银行账户为交易功能条件»]]

-- 凭据 · 注册会员时，平台应发会员号及自选密码
def paragraph_12982 : Clause :=
  clause 12982 "2.6" "67fa3b312b12aad2" [
    express .provider .duty .user [.«发会员号及自选密码»] { required := [.«注册会员»] },
    express .user .duty .provider [.«对凭据保密»],
    express .user .liability .provider [.«凭据下全部活动无论授权与否»],
    express .parties .effect .provider [.«账号与凭据一一对应»],
    express .user .ban .provider [.«分享转让允许他人包括同事使用账户或凭据»],
    express .user .possibility .provider [.«导致平台不可弥补损害»] { required := [.«账户共用»] },
    express .user .liability .provider [.«赔平台全部损失含利润»] { required := [.«账户共用», .«造成损失»] },
    express .user .duty .provider [.«立即通知平台»] { alternatives := [.«账户凭据被擅用», .«其他安全问题»] },
    express .provider .disclaimer .user [.«违反凭据条款相关损害»] { required := [.«违反凭据条款»] }]

-- 调整 · 保留原文速卖通例外，不从本协议定义的地域自行补全速卖通用户定义
def paragraph_14385 : Clause :=
  clause 14385 "2.7" "aceca19452a1021d" [
    express .provider .power .user [.«不预告临时永久变更升级限制暂停服务功能应用»] { excluded := [.«俄等速卖通指定用户»] },
    express .provider .power .user [.«增加功能应用条件»] { excluded := [.«俄等速卖通指定用户»] },
    express .provider .noDuty .user [.«增加功能应用条件»] { excluded := [.«俄等速卖通指定用户»] },
    express .parties .effect .provider [.«各种新增调整受本协议约束»] { excluded := [.«平台另行说明»] },
    express .parties .effect .provider [.«相应主体为速卖通俄罗斯控股»]
      { required := [.«俄等速卖通指定用户»] }]
    (needs := ["速卖通相关法域用户定义"])

-- 故障 · 无法全部部分使用时，用户可能业务受损
def paragraph_15211 : Clause :=
  clause 15211 "2.8" "9a8ed14f1b1621c6" [
    express .user .possibility .provider [.«业务受损»] { required := [.«无法全部部分使用»] },
    express .provider .disclaimer .user [.«无法使用通信迟误错漏及使用或不能使用引起损失»]]

-- 跨站 · 完成注册且注册时大陆IP，排除早于2013年3月18日注册或邮箱已注册其他阿里站时，平台对应的效果为加发支付宝用户名
def paragraph_15849 : Clause :=
  clause 15849 "2.9" "41a317a052985104" [
    express .provider .effect .user [.«加发支付宝用户名»]
      { required := [.«完成注册», .«注册时大陆IP»],
        excluded := [.«早于2013年3月18日注册», .«邮箱已注册其他阿里站»] },
    express .provider .effect .user [.«不加发支付宝用户名»]
      { alternatives := [.«早于2013年3月18日注册», .«邮箱已注册其他阿里站»] },
    express .user .possibility .provider [.«用支付宝用户名登录所列阿里网站»] { required := [.«获支付宝用户名»] },
    express .provider .permission .user [.«为快捷访问向所列阿里站提供全部会员号关联信息»],
    express .parties .effect .provider [.«支付宝用户名责任沿用会员号规则»],
    express .provider .disclaimer .user [.«暂停或终止相关损失»] { required := [.«按本项处分»] }]

-- 欺诈 · 使用服务欺诈时，平台有权不预告暂停限制拒绝支付宝用户名及跨站服务
def paragraph_17234 : Clause :=
  clause 17234 "2.9.(A)" "af9a3b3aeaf96c88" [
    express .provider .power .user [.«不预告暂停限制拒绝支付宝用户名及跨站服务»]
      { required := [.«使用服务欺诈»] }] (sources := [15849])

-- 违法 · 违法含侵权及民刑事不法时，平台有权不预告暂停限制拒绝支付宝用户名及跨站服务
def paragraph_17356 : Clause :=
  clause 17356 "2.9.(B)" "b52a56be0d3bf569" [
    express .provider .power .user [.«不预告暂停限制拒绝支付宝用户名及跨站服务»]
      { required := [.«违法含侵权及民刑事不法»] }] (sources := [15849])

-- 责任 · 活动使平台网站或阿里站担责时，平台有权不预告暂停限制拒绝支付宝用户名及跨站服务
def paragraph_17543 : Clause :=
  clause 17543 "2.9.(C)" "c2a862a8bf13b0dc" [
    express .provider .power .user [.«不预告暂停限制拒绝支付宝用户名及跨站服务»]
      { required := [.«活动使平台网站或阿里站担责»] }] (sources := [15849])

-- 发布 · 自愿经发布工具提交拟公开信息时，用户对应的效果为视为同意在站公开
def paragraph_17663 : Clause :=
  clause 17663 "2.10" "70b1172d75f6368d" [
    express .user .effect .provider [.«视为同意在站公开»] { required := [.«自愿经发布工具提交拟公开信息»] }]

-- 资料 · 会员提交与持续维护保证
def paragraph_18055 : Clause :=
  clause 18055 "3.1" "50b48842ac1c6514" [] (reason := "会员提交与持续维护保证")

-- 真实 · 用户应按要求提供自身及业务推荐真实准确最新完整及时资料
def paragraph_18113 : Clause :=
  clause 18113 "3.1.(a)" "9807b28885f81a9e" [
    express .user .duty .provider [.«按要求提供自身及业务推荐真实准确最新完整及时资料»]] (sources := [18055])

-- 授权 · 用户应保持资料真实准确最新完整及时并及时修订
def paragraph_18261 : Clause :=
  clause 18261 "3.1.(b)" "fa834d43bd92e993" [
    express .user .duty .provider [.«保持资料真实准确最新完整及时并及时修订»],
    express .organization .duty .provider [.«提供准确登记等资料有变更新»] { required := [.«企业会员»] },
    express .provider .permission .user [.«依约定目的全球永久免费不可撤销多层再许可展示使用全部资料及行使著作宣传数据库权含未来媒介»]
      { required := [.«法律允许», .«协议目的»] },
    express .provider .duty .user [.«仅依法使用保存»] { required := [.«受数据保护法保护»] }] (sources := [18055])

-- 行为 · 以下为服务与网站使用限制
def paragraph_19115 : Clause :=
  clause 19115 "3.2" "6ec1532d4be44470" [] (reason := "以下为服务与网站使用限制")

-- 交易 · 用户不得欺诈误导要约售或试售假盗禁品及促进违法
def paragraph_19238 : Clause :=
  clause 19238 "3.2.a)" "49f6d263862f6c49" [
    express .user .ban .provider [.«欺诈误导要约售或试售假盗禁品及促进违法»]] (sources := [19115])

-- 骗局 · 用户不得参与欺骗用户或其他非法计划
def paragraph_19508 : Clause :=
  clause 19508 "3.2.b)" "00c53fac01013fc2" [
    express .user .ban .provider [.«参与欺骗用户或其他非法计划»]] (sources := [19115])

-- 权利 · 用户不得侵害或教唆鼓励侵害知识产权宣传隐私等正当权利
def paragraph_19619 : Clause :=
  clause 19619 "3.2.c)" "a3f4bac7f97ff45e" [
    express .user .ban .provider [.«侵害或教唆鼓励侵害知识产权宣传隐私等正当权利»]] (sources := [19115])

-- 冒充 · 用户不得冒充歪曲身份或关联
def paragraph_19847 : Clause :=
  clause 19847 "3.2.d)" "ccdb138d108d5797" [
    express .user .ban .provider [.«冒充歪曲身份或关联»]] (sources := [19115])

-- 法规 · 用户不得违反出口消费者竞争反歧视广告等适用法
def paragraph_19953 : Clause :=
  clause 19953 "3.2.e)" "4a8ca373416f0616" [
    express .user .ban .provider [.«违反出口消费者竞争反歧视广告等适用法»]] (sources := [19115])

-- 诽谤 · 用户不得诽谤违法威胁骚扰
def paragraph_20163 : Clause :=
  clause 20163 "3.2.f)" "22bc54aa13489173" [
    express .user .ban .provider [.«诽谤违法威胁骚扰»]] (sources := [19115])

-- 淫秽 · 用户不得淫秽色情性推广或有害未成年人内容
def paragraph_20264 : Clause :=
  clause 20264 "3.2.g)" "b2537ff7bd33bb1f" [
    express .user .ban .provider [.«淫秽色情性推广或有害未成年人内容»]] (sources := [19115])

-- 歧视 · 用户不得鼓励种族性别信仰国籍残疾性取向年龄歧视
def paragraph_20474 : Clause :=
  clause 20474 "3.2.h)" "84835819505012c6" [
    express .user .ban .provider [.«鼓励种族性别信仰国籍残疾性取向年龄歧视»]] (sources := [19115])

-- 骚扰 · 用户不得未授权广告骚扰侵私鼓励民刑等违法
def paragraph_20582 : Clause :=
  clause 20582 "3.2.i)" "3b32b92d8034a73f" [
    express .user .ban .provider [.«未授权广告骚扰侵私鼓励民刑等违法»]] (sources := [19115])

-- 名录 · 用户不得试图复制利用或占有平台专有目录数据库清单
def paragraph_20866 : Clause :=
  clause 20866 "3.2.j)" "e2c526bf346d6ec8" [
    express .user .ban .provider [.«试图复制利用或占有平台专有目录数据库清单»]] (sources := [19115])

-- 危害 · 用户不得使用破坏干扰截取或侵占软硬件数据和个人信息的病毒装置代码
def paragraph_21000 : Clause :=
  clause 21000 "3.2.k)" "fe8aced5d80a1970" [
    express .user .ban .provider [.«使用破坏干扰截取或侵占软硬件数据和个人信息的病毒装置代码»]] (sources := [19115])

-- 系统 · 用户不得破坏系统网络完整性或试图擅入
def paragraph_21216 : Clause :=
  clause 21216 "3.2.l)" "3716d22666fef1c2" [
    express .user .ban .provider [.«破坏系统网络完整性或试图擅入»]] (sources := [19115])

-- 链接 · 用户不得链接或描述违法及协议禁止的商品服务材料
def paragraph_21446 : Clause :=
  clause 21446 "3.2.m)" "796e5fff1d490e17" [
    express .user .ban .provider [.«链接或描述违法及协议禁止的商品服务材料»]] (sources := [19115])

-- 召回 · 英文此处并列临时和永久禁令，移除款另用或
def paragraph_21639 : Clause :=
  clause 21639 "3.2.n)" "31609e82a0246b30" [
    express .user .ban .provider [.«上架销售所涉产品»]
      { required := [.«厂商或机关召回»],
        alternatives := [.«依法禁售», .«机关指明健康安全风险», .«临时及永久禁令», .«公开缺陷或不合规通知»] }] (sources := [19115])

-- 责任 · 用户不得使平台或关联方担责
def paragraph_22124 : Clause :=
  clause 22124 "3.2.o)" "b63ce81a103362d8" [
    express .user .ban .provider [.«使平台或关联方担责»]] (sources := [19115])

-- 推荐 · 提供业务推荐人时，用户应取得所需同意批准与豁免
def paragraph_22193 : Clause :=
  clause 22193 "3.3" "46ca89dfe5b189ef" [
    express .user .duty .provider [.«取得所需同意批准与豁免»] { required := [.«提供业务推荐人»] }]

-- 身份 · 提供业务推荐人时，用户应取得担任推荐人同意
def paragraph_22408 : Clause :=
  clause 22408 "3.3.(a)" "1049053cb692a72d" [
    express .user .duty .provider [.«取得担任推荐人同意»] { required := [.«提供业务推荐人»] }] (sources := [22193])

-- 公布 · 提供业务推荐人时，用户应取得代为发布其联系信息推荐信评论同意
def paragraph_22451 : Clause :=
  clause 22451 "3.3.(b)" "e233c87f49f3764d" [
    express .user .duty .provider [.«取得代为发布其联系信息推荐信评论同意»]
      { required := [.«提供业务推荐人»] }] (sources := [22193])

-- 保密 · 提供业务推荐人时，用户应保证推荐信评论真实准确及允许第三方核实
def paragraph_22566 : Clause :=
  clause 22566 "3.3.(c)" "2b537d86f17fd809" [
    express .user .duty .provider [.«保证推荐信评论真实准确及允许第三方核实»] { required := [.«提供业务推荐人»] },
    express .external .permission .user [.«无需会员同意联系推荐人»] { required := [.«提供业务推荐人»] },
    express .user .duty .provider [.«严格保密所收个人信息»],
    express .user .ban .provider [.«向第三方含关联方披露所收个人信息»]
      { excluded := [.«本人授权或同意», .«依法配合监管执法所需»] }] (sources := [22193])

-- 评价 · 用户不得损害评价系统含违法内容自刷好评虚假无据差评
def paragraph_23240 : Clause :=
  clause 23240 "3.4" "7041cf232e92b14c" [
    express .user .ban .provider [.«损害评价系统含违法内容自刷好评虚假无据差评»],
    express .user .duty .provider [.«披露与被评用户关系»] { required := [.«发布评价»] },
    express .provider .power .user [.«依法处理评价»]]

-- 监看 · 平台有权主动监看编辑控制
def paragraph_23825 : Clause :=
  clause 23825 "3.5" "d0c95ea77219485c" [
    express .provider .power .user [.«主动监看编辑控制»],
    express .provider .noDuty .user [.«主动监看编辑控制»],
    express .provider .effect .user [.«不背书核验认证会员内容»],
    express .user .liability .provider [.«自负沟通内容责任»],
    express .user .possibility .provider [.«因发布承担法律责任»]]

-- 权利 · 用户应取得第三方许可确保资料不侵权或获许可、保证有权销售分销或要约
def paragraph_24444 : Clause :=
  clause 24444 "3.6" "2143ec8fca87586d" [
    express .user .duty .provider [.«取得第三方许可确保资料不侵权或获许可», .«保证有权销售分销或要约»]]

-- 加州 · 以下限适用警示的产品
def paragraph_25201 : Clause :=
  clause 25201 "3.7" "7ad892a78f42ef57" [] (reason := "以下限适用警示的产品")

-- 展示 · 需加州65号警示卖家时，用户应及时在详情页依法展示65号警示
def paragraph_25439 : Clause :=
  clause 25439 "3.7.(a)" "e79c58486b5f4b5b" [
    express .user .duty .provider [.«及时在详情页依法展示65号警示»]
      { required := [.«需加州65号警示卖家»] }] (sources := [25201])

-- 代示 · 需加州65号警示卖家时，平台可代为展示65号警示
def paragraph_25548 : Clause :=
  clause 25548 "3.7.(b)" "d59a43bcaf774131" [
    express .provider .permission .user [.«代为展示65号警示»]
      { required := [.«需加州65号警示卖家»] }] (sources := [25201])

-- 变更 · 需加州65号警示卖家，排除需修改或不再法定要求时，用户不得修订移除警示
def paragraph_25630 : Clause :=
  clause 25630 "3.7.(c)" "e9958e695ca4d9d8" [
    express .user .ban .provider [.«修订移除警示»]
      { required := [.«需加州65号警示卖家»],
        excluded := [.«需修改», .«不再法定要求»] }] (sources := [25201])

-- 处分 · 违反三点一至三点七会员保证或合理认为违反三点一至三点七或据投诉合理认为故意或实质不履约或合理认为在线盗卡或用虚假误导信息时，平台有权无补偿免责暂停终止服务及全部权益、拒限当前未来服务
def paragraph_25793 : Clause :=
  clause 25793 "3.8" "43c57b244304d647" [
    express .provider .power .user [.«无补偿免责暂停终止服务及全部权益», .«拒限当前未来服务»]
      { alternatives := [.«违反三点一至三点七会员保证», .«合理认为违反三点一至三点七», .«据投诉合理认为故意或实质不履约», .«合理认为在线盗卡或用虚假误导信息»] },
    express .provider .power .user [.«酌定上架数量限制及时长»],
    express .provider .power .user [.«移除材料»]
      { alternatives := [.«合理认为违法», .«合理认为可能致平台担责», .«合理认为违反协议使用条款», .«平台认为不当»] },
    express .provider .permission .user [.«配合公权私人调查员及受害方调查»] { required := [.«疑似民刑事不当»] },
    express .provider .permission .user [.«向有权机关提供特定信息»]
      { alternatives := [.«法律及有权机构要求含受害方», .«传票或其他法律行动»] },
    express .provider .disclaimer .user [.«披露结果与损失»] { required := [.«依本款披露»] },
    express .user .ban .provider [.«就披露起诉索赔»] { required := [.«依本款披露»] }]

-- 账户 · 涉前述事项时，平台有权酌定暂停终止任何会员账户
def paragraph_28410 : Clause :=
  clause 28410 "3.8.(i)" "35738e9d81ee1f65" [
    express .provider .power .user [.«酌定暂停终止任何会员账户»]
      { required := [.«涉前述事项»] }] (sources := [25793])

-- 公告 · 涉前述事项时，平台有权在站或其他公开平台公布决定姓名违法违规等
def paragraph_28522 : Clause :=
  clause 28522 "3.8.(ii)" "812a39eff93cdcfd" [
    express .provider .power .user [.«在站或其他公开平台公布决定姓名违法违规等»]
      { required := [.«涉前述事项»] }] (sources := [25793])

-- 资料 · 提交发布删除材料引致责任或使用服务引致责任或违背协议或使用条款时，用户应赔偿平台和人员并使免损含全额法律费用
def paragraph_28769 : Clause :=
  clause 28769 "3.9" "608e62c7361696e3" [
    express .user .duty .provider [.«赔偿平台和人员并使免损含全额法律费用»]
      { alternatives := [.«提交发布删除材料引致责任», .«使用服务引致责任», .«违背协议或使用条款»] },
    express .provider .disclaimer .user [.«该会员及第三方发布材料»],
    express .user .liability .provider [.«全部材料损害风险»],
    express .provider .power .user [.«自费接管独占抗辩»] { required := [.«会员应赔事项»] },
    express .user .duty .provider [.«配合主张可用抗辩»] { required := [.«平台接管抗辩»] }]

-- 交易 · 平台对应的效果为提供信息交易平台但不代表买卖双方不控制标的
def paragraph_29820 : Clause :=
  clause 29820 "4.1" "f0e8b93efa8c0246" [
    express .provider .effect .user [.«提供信息交易平台但不代表买卖双方不控制标的»],
    express .provider .power .user [.«限指定会员使用功能»],
    express .provider .disclaimer .user [.«标的质量安全合法可用及履约能力»]]

-- 核实 · 平台对应的效果为核实注册资料但不确认各免费会员身份
def paragraph_30613 : Clause :=
  clause 30613 "4.2" "0ed6156fd5db5f73" [
    express .provider .effect .user [.«核实注册资料但不确认各免费会员身份»],
    express .provider .effort .user [.«依法合理核实代表身份»] { required := [.«中国大陆卖家开店»] },
    express .user .advice .provider [.«多方评估交易相对人»]]

-- 风险 · 访问或使用时，用户承担的责任为全部交易风险
def paragraph_31360 : Clause :=
  clause 31360 "4.3" "bc6955964bdc4d6e" [
    express .user .liability .provider [.«全部交易风险»] { required := [.«访问或使用»] },
    express .parties .effect .provider [.«交易风险含虚假欺诈瑕疵召回履约费用违约及运输»],
    express .provider .disclaimer .user [.«交易风险相关损失费用及经营中断»],
    express .provider .power .user [.«暂停或终止会员账户», .«从会员账户扣相关成本费用»]
      { required := [.«该会员引起交易风险», .«平台发生相关开支»] },
    express .user .duty .provider [.«免除赔偿平台及人员相关请求程序费用损失»] { required := [.«交易风险所致»] }]

-- 条件 · 参与交易时，用户应自定约定订立履行交易条件含不交错交被盗瑕疵召回售后税费运输等并受交易协议附加义务约束
def paragraph_32725 : Clause :=
  clause 32725 "4.4" "3acd4025eee6b516" [
    express .user .duty .otherUser [.«自定约定订立履行交易条件含不交错交被盗瑕疵召回售后税费运输等并受交易协议附加义务约束»]
      { required := [.«参与交易»] },
    express .user .possibility .provider [.«购买受卖家附加条件约束»],
    express .user .duty .provider [.«及时通知平台»] { required := [.«知悉所列售产品服务召回潜在召回瑕疵不合规禁令或安全警告»] },
    express .user .duty .provider [.«及时移除全部上架»]
      { required := [.«厂商或机关召回»],
        alternatives := [.«依法禁售», .«机关指明健康安全风险», .«公开缺陷或不合规通知», .«临时或永久禁令»] },
    express .user .duty .provider [.«协助退回并随后销毁召回商品等»] { alternatives := [.«召回», .«安全警告»] },
    express .user .liability .provider [.«自身平台及关联方全部相关成本含退销退款仓储维修清算配送»]
      { alternatives := [.«召回», .«潜在召回», .«安全警告»] },
    express .provider .disclaimer .user [.«会员列售含被召回产品安全性能»],
    express .group .disclaimer .user [.«会员列售含被召回产品安全性能»]] (needs := ["交易服务协议3.2"])

-- 资料 · 用户应按合理要求提供交易资料
def paragraph_35351 : Clause :=
  clause 35351 "4.5" "d2dc03cb08240d2f" [
    express .user .duty .provider [.«按合理要求提供交易资料»],
    express .provider .power .user [.«无责暂停或终止账户»] { required := [.«未提供所需交易资料»] }]

-- 免赔 · 与交易方争议时，用户应免除并赔偿平台及相关人员交易争议相关请求诉讼费用损失
def paragraph_35800 : Clause :=
  clause 35800 "4.6" "1961a4d8d15a6b38" [
    express .user .duty .provider [.«免除并赔偿平台及相关人员交易争议相关请求诉讼费用损失»] { required := [.«与交易方争议»] }]

-- 留存 · 退出平台时，平台有权退出后保留身份信息
def paragraph_36244 : Clause :=
  clause 36244 "4.7" "5fdd1d12dd636d76" [
    express .provider .power .user [.«退出后保留身份信息»] { required := [.«退出平台»] },
    express .provider .power .user [.«保留标的支付物流退换售后记录»]]

-- 讨论 · 平台对应的效果为免费提供讨论区鼓励坦诚尊重
def paragraph_36571 : Clause :=
  clause 36571 "5.1" "be4e16603d1078ec" [
    express .provider .effect .user [.«免费提供讨论区鼓励坦诚尊重»],
    express .user .ban .provider [.«将讨论区用于营销发布商机推广公司简介»]]

-- 限责 · 平台对应的效果为援引美国通信规范230条限制第三方发帖相关责任、不编辑控制帖子
def paragraph_36976 : Clause :=
  clause 36976 "5.1@36976" "124182f657e8190f" [
    express .provider .effect .user [.«援引美国通信规范230条限制第三方发帖相关责任», .«不编辑控制帖子»],
    express .provider .disclaimer .user [.«会员及第三方帖子及准确性担保»],
    express .provider .noDuty .user [.«编辑控制及调查核实第三方内容»]]

-- 知产 · 权利人或授权代表时，用户可知产保护平台投诉请求下架涉嫌侵权产品或描述
def paragraph_37768 : Clause :=
  clause 37768 "5.1@37768" "f390d71f48ae5139" [
    express .user .permission .provider [.«知产保护平台投诉请求下架涉嫌侵权产品或描述»] { required := [.«权利人或授权代表»] }]

-- 发布 · 用户承担的责任为讨论区公私传输全部自发内容责任
def paragraph_38325 : Clause :=
  clause 38325 "5.2" "18c806ecec5c1ffc" [
    express .user .liability .provider [.«讨论区公私传输全部自发内容责任»],
    express .provider .effect .user [.«不控制讨论区内容»],
    express .provider .disclaimer .user [.«准确完整质量担保»]]

-- 编辑 · 法律允许时，平台有权不预告删除编辑帖子
def paragraph_38956 : Clause :=
  clause 38956 "5.3" "118f9d95a3cff261" [
    express .provider .power .user [.«不预告删除编辑帖子»] { required := [.«法律允许»] },
    express .provider .noDuty .user [.«删除编辑帖子»],
    express .provider .power .user [.«监看及限制发言»] { required := [.«会员违约»] },
    express .provider .noDuty .user [.«监看及限制发言»] { required := [.«会员违约»] },
    express .provider .disclaimer .user [.«内容错漏及讨论区使用损失»],
    express .user .duty .provider [.«评估并承担内容使用全部风险»],
    express .user .possibility .provider [.«接触冒犯内容»]]

-- 禁止 · 下列讨论区限制不影响第三条
def paragraph_39927 : Clause :=
  clause 39927 "5.4" "b6958487df06dcd5" [] (reason := "下列讨论区限制不影响第三条")

-- 有害 · 使用讨论区时，用户不得传违法有害威胁辱骂骚扰侵权诽谤低俗隐私仇恨等内容
def paragraph_40086 : Clause :=
  clause 40086 "5.4.a)" "81ad98f1fea161c8" [
    express .user .ban .provider [.«传违法有害威胁辱骂骚扰侵权诽谤低俗隐私仇恨等内容»]
      { required := [.«使用讨论区»] } (ways := [.upload, .post, .transmit])] (sources := [39927])

-- 未成年 · 使用讨论区时，用户不得伤害未成年人
def paragraph_40326 : Clause :=
  clause 40326 "5.4.b)" "5b2de67e00f01d42" [
    express .user .ban .provider [.«伤害未成年人»] { required := [.«使用讨论区»] }] (sources := [39927])

-- 身份 · 使用讨论区时，用户不得冒充虚构关联或伪装内容来源
def paragraph_40353 : Clause :=
  clause 40353 "5.4.c)" "5b9088f89abddff9" [
    express .user .ban .provider [.«冒充虚构关联或伪装内容来源»] { required := [.«使用讨论区»] }] (sources := [39927])

-- 骚扰 · 使用讨论区时，用户不得跟踪骚扰他人
def paragraph_40510 : Clause :=
  clause 40510 "5.4.d)" "a2562d5ae9312fcc" [
    express .user .ban .provider [.«跟踪骚扰他人»] { required := [.«使用讨论区»] }] (sources := [39927])

-- 数据 · 使用讨论区时，用户不得为无关目的使用其他用户数据
def paragraph_40550 : Clause :=
  clause 40550 "5.4.e)" "01bde4ab84c6654c" [
    express .user .ban .provider [.«为无关目的使用其他用户数据»] { required := [.«使用讨论区»] },
    express .user .ban .provider [.«披露第三方个人数据»]
      { required := [.«使用讨论区»],
        excluded := [.«第三方授权»] }] (sources := [39927])

-- 权限 · 使用讨论区时，用户不得传依法律合同信义关系无权传内容
def paragraph_40744 : Clause :=
  clause 40744 "5.4.f)" "f7da473ad2caf528" [
    express .user .ban .provider [.«传依法律合同信义关系无权传内容»]
      { required := [.«使用讨论区»] } (ways := [.upload, .post, .transmit])] (sources := [39927])

-- 侵权 · 使用讨论区时，用户不得传侵害知产等权利内容
def paragraph_40886 : Clause :=
  clause 40886 "5.4.g)" "ec8b9b303a4b6c7b" [
    express .user .ban .provider [.«传侵害知产等权利内容»]
      { required := [.«使用讨论区»] } (ways := [.upload, .post, .transmit])] (sources := [39927])

-- 招揽 · 使用讨论区时，用户不得传未邀或未授权广告垃圾推广连锁信等
def paragraph_41013 : Clause :=
  clause 41013 "5.4.h)" "a7eff86767f7b065" [
    express .user .ban .provider [.«传未邀或未授权广告垃圾推广连锁信等»]
      { required := [.«使用讨论区»] } (ways := [.upload, .post, .transmit])] (sources := [39927])

-- 破坏 · 使用讨论区时，用户不得传病毒等损坏干扰限制功能内容
def paragraph_41180 : Clause :=
  clause 41180 "5.4.i)" "88bf80bb4aa33ca8" [
    express .user .ban .provider [.«传病毒等损坏干扰限制功能内容»]
      { required := [.«使用讨论区»] } (ways := [.upload, .post, .transmit])] (sources := [39927])

-- 投诉 · 使用讨论区时，用户不得传含或提及平台服务投诉内容
def paragraph_41421 : Clause :=
  clause 41421 "5.4.j)" "d7914feaec814da6" [
    express .user .ban .provider [.«传含或提及平台服务投诉内容»]
      { required := [.«使用讨论区»] } (ways := [.upload, .post, .transmit]),
    express .user .duty .provider [.«投向站内客服邮箱»] { required := [.«投诉平台服务»] }] (sources := [39927])

-- 法规 · 使用讨论区时，用户不得违反适用国家或内部法规
def paragraph_41670 : Clause :=
  clause 41670 "5.4.k)" "2e1c1d1af1502cd4" [
    express .user .ban .provider [.«违反适用国家或内部法规»] { required := [.«使用讨论区»] }] (sources := [39927])

-- 筛查 · 平台对应的效果为不预审
def paragraph_41738 : Clause :=
  clause 41738 "5.5" "445d90d0c2556fc8" [
    express .provider .effect .user [.«不预审»],
    express .provider .power .user [.«移动修改移除讨论区内容»],
    express .provider .noDuty .user [.«移动修改移除讨论区内容»]]

-- 许可 · 法律允许，上传内容或发布内容或提供用于站内发布时，平台可永久全球免版税不可撤销非独占多层再许可、全部部分使用复制修改改编出版翻译衍生分发表演展示并入其他作品含未来媒介
def paragraph_42009 : Clause :=
  clause 42009 "5.6" "defa756d9660688b" [
    express .provider .permission .user [.«永久全球免版税不可撤销非独占多层再许可», .«全部部分使用复制修改改编出版翻译衍生分发表演展示并入其他作品含未来媒介»]
      { required := [.«法律允许»],
        alternatives := [.«上传内容», .«发布内容», .«提供用于站内发布»] }]

-- 赔偿 · 第三方索赔涉及讨论区内容使用或违反讨论限制时，用户应赔偿并使平台关联方人员伙伴免直接间接损失含利润商誉商机
def paragraph_42562 : Clause :=
  clause 42562 "5.7" "41502d6f2613f360" [
    express .user .duty .provider [.«赔偿并使平台关联方人员伙伴免直接间接损失含利润商誉商机»]
      { required := [.«第三方索赔涉及讨论区内容使用或违反讨论限制»] }]

-- 处置 · 知悉违约且法律允许，与违约有关或酌认危害公众或平台等权益时，平台有权禁止删除内容
def paragraph_43115 : Clause :=
  clause 43115 "5.8" "14c4756826f1845f" [
    express .provider .power .user [.«禁止删除内容»]
      { required := [.«知悉违约», .«法律允许»],
        alternatives := [.«与违约有关», .«酌认危害公众或平台等权益»] }]

-- 预防 · 平台有权采取必要行动预防违反讨论区规则
def paragraph_43455 : Clause :=
  clause 43455 "5.9" "61a415d9f128b485" [
    express .provider .power .user [.«采取必要行动预防违反讨论区规则»]]

-- 警告 · 平台认为轻微违规时，平台有权发警告信
def paragraph_43601 : Clause :=
  clause 43601 "5.9.a)" "e627e346ace0cf34" [
    express .provider .power .user [.«发警告信»] { required := [.«平台认为轻微违规»] }] (sources := [43455])

-- 禁入 · 平台认为重大违规时，平台有权禁入讨论区
def paragraph_43713 : Clause :=
  clause 43713 "5.9.b)" "3412e08165ef2a45" [
    express .provider .power .user [.«禁入讨论区»] { required := [.«平台认为重大违规»] }] (sources := [43455])

-- 记录 · 平台应记录所有事件
def paragraph_43836 : Clause :=
  clause 43836 "5.9@43836" "54b0a8232f08712c" [
    express .provider .duty .user [.«记录所有事件»],
    express .provider .effect .user [.«平台作最终决定»]] (sources := [43455])

-- 建议 · 双方对应的效果为网站信息仅供参考不构成法律商业意见
def paragraph_43926 : Clause :=
  clause 43926 "5.10" "81ebd59ed48d5260" [
    express .parties .effect .provider [.«网站信息仅供参考不构成法律商业意见»],
    express .user .advice .provider [.«寻求独立专业意见»]]

-- 现状 · 平台对应的效果为按现状可用提供
def paragraph_44313 : Clause :=
  clause 44313 "6.1" "b5cc291e2a12f24a" [
    express .provider .effect .user [.«按现状可用提供»],
    express .provider .disclaimer .user [.«明示默示担保含质量性能适用及无侵权»] { required := [.«法律允许»] },
    express .provider .possibility .user [.«声明排除可能不适用»] { required := [.«当地禁止免责»] }]

-- 信息 · 法律允许时，平台声明免于承担信息效力准确可靠质量稳定完整当前性担保
def paragraph_44933 : Clause :=
  clause 44933 "6.2" "5e83cd3df9ac28a6" [
    express .provider .disclaimer .user [.«信息效力准确可靠质量稳定完整当前性担保»] { required := [.«法律允许»] }]

-- 下载 · 下载或获取材料时，用户承担的责任为下载获取材料风险及自己系统数据损失
def paragraph_45172 : Clause :=
  clause 45172 "6.3" "6d36e62ef31d81ee" [
    express .user .liability .provider [.«下载获取材料风险及自己系统数据损失»] { required := [.«下载或获取材料»] },
    express .parties .effect .provider [.«口头书面建议不增加未明示担保»]]

-- 外部 · 平台可能提供第三方产品服务
def paragraph_45662 : Clause :=
  clause 45662 "6.4" "7173f2aa928994fe" [
    express .provider .possibility .user [.«提供第三方产品服务»],
    express .provider .disclaimer .user [.«第三方产品服务责任与担保»],
    express .group .disclaimer .user [.«第三方产品服务责任»]]

-- 不可抗 · 超合理控制含设备天灾战争政府第三人疫情等时，平台声明免于承担服务延迟失败中断及合同成立履行问题
def paragraph_45941 : Clause :=
  clause 45941 "6.5" "c739ab25281b4ec1" [
    express .provider .disclaimer .user [.«服务延迟失败中断及合同成立履行问题»]
      { required := [.«超合理控制含设备天灾战争政府第三人疫情等»] }]

-- 免责 · 下列特殊直接间接惩罚性附带后果等各类损害限法律允许
def paragraph_46904 : Clause :=
  clause 46904 "6.6" "2dd54b7d6e28dcc3" [] (reason := "下列特殊直接间接惩罚性附带后果等各类损害限法律允许")

-- 使用 · 法律允许，使用服务或不能使用服务时，平台声明免于承担所列各类损害
def paragraph_47303 : Clause :=
  clause 47303 "6.6.a)" "83c96131758be08b" [
    express .provider .disclaimer .user [.«所列各类损害»]
      { required := [.«法律允许»],
        alternatives := [.«使用服务», .«不能使用服务»] }] (sources := [46904])

-- 瑕疵 · 法律允许，产品召回或会员或第三方提供商品样本数据服务缺陷时，平台声明免于承担所列各类损害
def paragraph_47351 : Clause :=
  clause 47351 "6.6.b)" "9ddc8dcf58b93c1a" [
    express .provider .disclaimer .user [.«所列各类损害»]
      { required := [.«法律允许»],
        alternatives := [.«产品召回», .«会员或第三方提供商品样本数据服务缺陷»] }] (sources := [46904])

-- 数据 · 法律允许且第三方擅访数据隐私时，平台声明免于承担所列各类损害
def paragraph_47524 : Clause :=
  clause 47524 "6.6.c)" "00adfe14ba29b324" [
    express .provider .disclaimer .user [.«所列各类损害»]
      { required := [.«法律允许», .«第三方擅访数据隐私»] }] (sources := [46904])

-- 言行 · 法律允许且用户言行时，平台声明免于承担所列各类损害
def paragraph_47610 : Clause :=
  clause 47610 "6.6.d)" "4126cad3dc10d5c9" [
    express .provider .disclaimer .user [.«所列各类损害»]
      { required := [.«法律允许», .«用户言行»] }] (sources := [46904])

-- 其他 · 法律允许且其他网站服务相关事含过失时，平台声明免于承担所列各类损害
def paragraph_47664 : Clause :=
  clause 47664 "6.6.e)" "6fda350832283ce5" [
    express .provider .disclaimer .user [.«所列各类损害»]
      { required := [.«法律允许», .«其他网站服务相关事含过失»] }] (sources := [46904])

-- 上限 · 访问使用索赔时，平台对应的效果为每会员每自然年总责上限港币一百
def paragraph_47756 : Clause :=
  clause 47756 "6.7" "8e20bc42603bfb50" [
    express .provider .effect .user [.«每会员每自然年总责上限港币一百»] { required := [.«访问使用索赔»] },
    express .parties .priority .provider [.«尽管前述仍适用年度上限»]
      { required := [.«访问使用索赔»] }
      (takesPriority := ["免费会员协议6.7"]),
    express .user .duty .provider [.«证明实际损害», .«诉因起一年内或适用法较长期限内提出»]
      { required := [.«使用索赔»] }]
    (needs := ["免费会员协议6.7"])

-- 隐私 · 用户被建议查看适用隐私政策
def paragraph_48413 : Clause :=
  clause 48413 "@48413" "5ea67f7f746cd9b9" [
    express .user .advice .provider [.«查看适用隐私政策»]] (needs := ["阿里巴巴国际站隐私政策"])

-- 数据 · 受数据保护法保护时，平台应仅依法使用保存
def paragraph_48584 : Clause :=
  clause 48584 "@48584" "dbbb1e0efde26f95" [
    express .provider .duty .user [.«仅依法使用保存»] { required := [.«受数据保护法保护»] }]

-- 权属 · 平台对应的效果为服务系平台所有或合法许可、保留平台关联方许可人所有权知识产权商业秘密及剩余权利
def paragraph_48730 : Clause :=
  clause 48730 "7.1" "d85c5a8fdc63f750" [
    express .provider .effect .user [.«服务系平台所有或合法许可», .«保留平台关联方许可人所有权知识产权商业秘密及剩余权利»]]

-- 标识 · 双方对应的效果为阿里及国际站标识归集团金牌供应商诚信通归阿里巴巴有限公司及关联方
def paragraph_49178 : Clause :=
  clause 49178 "7.2" "e4c8869dc74691d3" [
    express .parties .effect .provider [.«阿里及国际站标识归集团金牌供应商诚信通归阿里巴巴有限公司及关联方»],
    express .user .ban .provider [.«复制修改使用发布所列标识»] { excluded := [.«获得授权»] }]

-- 纳入 · 双方应适用使用条款第十一条
def paragraph_49709 : Clause :=
  clause 49709 "8.1" "9a01c124b08fb6fd" [
    express .parties .duty .provider [.«适用使用条款第十一条»],
    express .parties .effect .provider [.«通知款平台指称涵盖香港新加坡电商与杭州三公司»]] (needs := ["使用条款第十一条@AIU"])

-- 仲裁 · 第九条定义争议，阿里新加坡电商签约或阿里香港公司签约时，双方应仲裁解决争议
def paragraph_50229 : Clause :=
  clause 50229 "9.1" "69bcb72f4981a223" [
    express .parties .duty .provider [.«仲裁解决争议»]
      { required := [.«第九条定义争议»],
        alternatives := [.«阿里新加坡电商签约», .«阿里香港公司签约»] }]

-- 合同 · 本会员协议相关含成立解释效力履行违约终止时，双方对应的效果为属第九条争议
def paragraph_50460 : Clause :=
  clause 50460 "9.1.(i)" "4be1fcea26c031ac" [
    express .parties .effect .provider [.«属第九条争议»]
      { required := [.«本会员协议相关含成立解释效力履行违约终止»] }] (sources := [50229])

-- 使用 · 使用网站服务争议时，双方对应的效果为属第九条争议
def paragraph_50606 : Clause :=
  clause 50606 "9.1.(ii)" "cf84036d3a572cfb" [
    express .parties .effect .provider [.«属第九条争议»]
      { required := [.«使用网站服务争议»] }] (sources := [50229])

-- 法定 · 本协议使用沟通或法律相关非合同义务争议时，双方对应的效果为属第九条争议
def paragraph_50667 : Clause :=
  clause 50667 "9.1.(iii)" "ee8f9fb0c48653b3" [
    express .parties .effect .provider [.«属第九条争议»]
      { required := [.«本协议使用沟通或法律相关非合同义务争议»] }] (sources := [50229])

-- 管辖 · 仲裁约定存在效力范围适用或管辖可受理性争议时，双方对应的效果为属第九条争议
def paragraph_50912 : Clause :=
  clause 50912 "9.1.(iv)" "eee7b7c3be694129" [
    express .parties .effect .provider [.«属第九条争议»] { required := [.«仲裁约定存在效力范围适用或管辖可受理性争议»] },
    express .parties .effect .provider [.«仲裁为唯一救济»]
      { required := [.«第九条定义争议»],
        alternatives := [.«阿里新加坡电商签约», .«阿里香港公司签约»] }] (sources := [50229])

-- 前置 · 第九条定义争议，阿里新加坡电商签约或阿里香港公司签约时，双方应先尝试协商
def paragraph_51276 : Clause :=
  clause 51276 "9.2" "78e30ed4a01910d8" [
    express .parties .duty .provider [.«先尝试协商»]
      { required := [.«第九条定义争议»],
        alternatives := [.«阿里新加坡电商签约», .«阿里香港公司签约»] },
    express .parties .duty .provider [.«提交HKIAC依提交时规则香港为仲裁地英语终局仲裁»]
      { required := [.«第九条定义争议», .«送达书面争议通知后三十天未解»],
        alternatives := [.«阿里新加坡电商签约», .«阿里香港公司签约»] }] (sources := [50229])
    (needs := ["HKIAC机构仲裁规则"])

-- 保密 · 依本条仲裁，排除法律要求或各方事先书面同意时，双方不得披露仲裁存在内容结果
def paragraph_51890 : Clause :=
  clause 51890 "9.3" "77ccfed85881139b" [
    express .parties .ban .provider [.«披露仲裁存在内容结果»]
      { required := [.«依本条仲裁»],
        excluded := [.«法律要求», .«各方事先书面同意»] },
    express .external .ban .provider [.«披露仲裁存在内容结果»]
      { required := [.«依本条仲裁», .«仲裁员»],
        excluded := [.«法律要求», .«各方事先书面同意»] },
    express .parties .permission .provider [.«向有管辖权法院申请执行»] { required := [.«本条仲裁裁决»] },
    express .parties .effect .provider [.«本条仲裁协议适用香港法不影响实体准据法»]
      { alternatives := [.«阿里新加坡电商签约», .«阿里香港公司签约»] }] (sources := [50229])

-- 个别 · 第九条定义争议，阿里新加坡电商签约或阿里香港公司签约时，双方应仅以个人身份提交
def paragraph_52462 : Clause :=
  clause 52462 "9.4" "40bff4ef4d3cca1d" [
    express .parties .duty .provider [.«仅以个人身份提交»]
      { required := [.«第九条定义争议»],
        alternatives := [.«阿里新加坡电商签约», .«阿里香港公司签约»] },
    express .parties .ban .provider [.«集体代表合并大规模方式仲裁或解决»]
      { required := [.«第九条定义争议»],
        alternatives := [.«阿里新加坡电商签约», .«阿里香港公司签约»] }] (sources := [50229])

-- 分割 · 以下仲裁约定部分无效后果受适用法最大允许范围限制
def paragraph_52824 : Clause :=
  clause 52824 "9.5" "e2f168d3063b1e1c" [] (sources := [50229]) (reason := "以下仲裁约定部分无效后果受适用法最大允许范围限制")

-- 去除 · 法律允许且仲裁条款部分违法或不可执行时，双方对应的效果为分割违法或不可执行部分
def paragraph_52993 : Clause :=
  clause 52993 "9.5.(a)" "a244e74dcb7d88bc" [
    express .parties .effect .provider [.«分割违法或不可执行部分»]
      { required := [.«法律允许», .«仲裁条款部分违法或不可执行»] }] (sources := [52824])

-- 剩余 · 法律允许且仲裁条款部分违法或不可执行时，双方对应的效果为其余仲裁约定充分生效
def paragraph_53087 : Clause :=
  clause 53087 "9.5.(b)" "9348ccdb52c13d97" [
    express .parties .effect .provider [.«其余仲裁约定充分生效»]
      { required := [.«法律允许», .«仲裁条款部分违法或不可执行»] }] (sources := [52824])

-- 请求 · 法律允许且仲裁条款部分违法或不可执行时，双方对应的效果为分割不影响就其余个别请求强制仲裁
def paragraph_53176 : Clause :=
  clause 53176 "9.5.(c)" "bb39fb82f3c6cc16" [
    express .parties .effect .provider [.«分割不影响就其余个别请求强制仲裁»]
      { required := [.«法律允许», .«仲裁条款部分违法或不可执行»] }] (sources := [52824])

-- 禁限 · 法律允许且分割或改写仲裁协议时，双方不得以容许或要求集体代表私人检察协调合并等程序方式分割改写
def paragraph_53423 : Clause :=
  clause 53423 "9.5.(i)" "6046fd79f5488038" [
    express .parties .ban .provider [.«以容许或要求集体代表私人检察协调合并等程序方式分割改写»]
      { required := [.«法律允许», .«分割或改写仲裁协议»] }] (sources := [53176])

-- 意思 · 阿里新加坡电商签约或阿里香港公司签约时，双方对应的效果为明确不同意上述程序
def paragraph_53694 : Clause :=
  clause 53694 "9.5.(ii)" "437d1eef8053a03f" [
    express .parties .effect .provider [.«明确不同意上述程序»]
      { alternatives := [.«阿里新加坡电商签约», .«阿里香港公司签约»] }] (sources := [53176])

-- 存续 · 所指第10.8条是语言优先款
def paragraph_53765 : Clause :=
  clause 53765 "9.5.(iii)" "3e808a763aa05b9d" [
    express .parties .effect .provider [.«九条四和十条八仍完全有效»]
      { required := [.«法律允许»],
        alternatives := [.«仲裁条款分割», .«仲裁条款改写», .«仲裁条款不可执行»] }] (sources := [53176])

-- 完整 · 双方对应的效果为本协议与使用条款共同构成完整约定替代同事项先前口头书面协议
def paragraph_54072 : Clause :=
  clause 54072 "10.1" "2ce1713904489d3e" [
    express .parties .effect .provider [.«本协议与使用条款共同构成完整约定替代同事项先前口头书面协议»]] (needs := ["使用条款@AIU"])

-- 关系 · 双方对应的效果为独立缔约不成立代理合伙合资雇佣特许
def paragraph_54328 : Clause :=
  clause 54328 "10.2" "a73af8cff7dfff59" [
    express .parties .effect .provider [.«独立缔约不成立代理合伙合资雇佣特许»]]

-- 分割 · 条款被认定无效违法或不可执行时，双方对应的效果为视为从未订入且不影响其余
def paragraph_54530 : Clause :=
  clause 54530 "10.3" "92e938728c53133a" [
    express .parties .effect .provider [.«视为从未订入且不影响其余»] { required := [.«条款被认定无效违法或不可执行»] },
    express .authority .power .provider [.«按原意尽量修正使交易实现»] { required := [.«条款被认定无效违法或不可执行»] }]

-- 标题 · 双方对应的效果为标题仅参考不界定解释范围
def paragraph_55335 : Clause :=
  clause 55335 "10.4" "72f652317a53f0f7" [
    express .parties .effect .provider [.«标题仅参考不界定解释范围»]]

-- 弃权 · 平台对应的效果为未行权或未追究不构成放弃及于后续类似违约
def paragraph_55468 : Clause :=
  clause 55468 "10.5" "1d2fe09529a30af7" [
    express .provider .effect .user [.«未行权或未追究不构成放弃及于后续类似违约»]]

-- 转让 · 平台有权转让全部权利利益义务给任何人
def paragraph_55707 : Clause :=
  clause 55707 "10.6" "e730ea1bdcc84470" [
    express .provider .power .user [.«转让全部权利利益义务给任何人»],
    express .user .ban .provider [.«全部或部分转让协议»]]

-- 法域 · 香港法院范围分字面全称与限于第九条仲裁范围外事项两读，均保留适用法例外
def paragraph_56027 : Clause :=
  clause 56027 "10.7" "ad65996a7510e15a" [
    express .parties .effect .provider [.«中国法和中国法院专属管辖»] { required := [.«杭州阿里巴巴广告签约»] },
    express .parties .effect .provider [.«香港法排除冲突规则»]
      { alternatives := [.«阿里新加坡电商签约», .«阿里香港公司签约»] },
    express .parties .effect .provider [.«香港法院专属管辖»]
      { excluded := [.«适用法另定»],
        alternatives := [.«阿里新加坡电商签约», .«阿里香港公司签约»] } (reading := .courtAll),
    express .parties .effect .provider [.«香港法院专属管辖»]
      { excluded := [.«适用法另定», .«第九条定义争议»],
        alternatives := [.«阿里新加坡电商签约», .«阿里香港公司签约»] } (reading := .courtResidual)]

-- 语言 · 英文与其他语言版冲突时，双方适用顺序为英文本优先
def paragraph_56724 : Clause :=
  clause 56724 "10.8" "1453d149dc68af0b" [
    express .parties .priority .provider [.«英文本优先»]
      { required := [.«英文与其他语言版冲突»] }
      (takesPriority := ["免费会员协议英文版"])]
    (needs := ["免费会员协议英文版"])

def agreement : Agreement where
  version := "alibaba-alibabacom-freemembership-us-48eea8b2ec26cc16"
  operator := "杭州阿里巴巴广告有限公司、Alibaba.com Hong Kong Limited 或 Alibaba.com Singapore E-Commerce Private Limited"
  clauses := [
    paragraph_7077, paragraph_7517, paragraph_8366, paragraph_8912,
    paragraph_8943, paragraph_9278, paragraph_9294, paragraph_9346,
    paragraph_9553, paragraph_9727, paragraph_10599, paragraph_11199,
    paragraph_11343, paragraph_11600, paragraph_11824, paragraph_11941,
    paragraph_12107, paragraph_12482, paragraph_12737, paragraph_12982,
    paragraph_14385, paragraph_15211, paragraph_15849, paragraph_17234,
    paragraph_17356, paragraph_17543, paragraph_17663, paragraph_18055,
    paragraph_18113, paragraph_18261, paragraph_19115, paragraph_19238,
    paragraph_19508, paragraph_19619, paragraph_19847, paragraph_19953,
    paragraph_20163, paragraph_20264, paragraph_20474, paragraph_20582,
    paragraph_20866, paragraph_21000, paragraph_21216, paragraph_21446,
    paragraph_21639, paragraph_22124, paragraph_22193, paragraph_22408,
    paragraph_22451, paragraph_22566, paragraph_23240, paragraph_23825,
    paragraph_24444, paragraph_25201, paragraph_25439, paragraph_25548,
    paragraph_25630, paragraph_25793, paragraph_28410, paragraph_28522,
    paragraph_28769, paragraph_29820, paragraph_30613, paragraph_31360,
    paragraph_32725, paragraph_35351, paragraph_35800, paragraph_36244,
    paragraph_36571, paragraph_36976, paragraph_37768, paragraph_38325,
    paragraph_38956, paragraph_39927, paragraph_40086, paragraph_40326,
    paragraph_40353, paragraph_40510, paragraph_40550, paragraph_40744,
    paragraph_40886, paragraph_41013, paragraph_41180, paragraph_41421,
    paragraph_41670, paragraph_41738, paragraph_42009, paragraph_42562,
    paragraph_43115, paragraph_43455, paragraph_43601, paragraph_43713,
    paragraph_43836, paragraph_43926, paragraph_44313, paragraph_44933,
    paragraph_45172, paragraph_45662, paragraph_45941, paragraph_46904,
    paragraph_47303, paragraph_47351, paragraph_47524, paragraph_47610,
    paragraph_47664, paragraph_47756, paragraph_48413, paragraph_48584,
    paragraph_48730, paragraph_49178, paragraph_49709, paragraph_50229,
    paragraph_50460, paragraph_50606, paragraph_50667, paragraph_50912,
    paragraph_51276, paragraph_51890, paragraph_52462, paragraph_52824,
    paragraph_52993, paragraph_53087, paragraph_53176, paragraph_53423,
    paragraph_53694, paragraph_53765, paragraph_54072, paragraph_54328,
    paragraph_54530, paragraph_55335, paragraph_55468, paragraph_55707,
    paragraph_56027, paragraph_56724]

end Lean4Terms.Corporations.Alibaba.AlibabaCom.US.FreeMembership.Effective20260309H48eea8b2
