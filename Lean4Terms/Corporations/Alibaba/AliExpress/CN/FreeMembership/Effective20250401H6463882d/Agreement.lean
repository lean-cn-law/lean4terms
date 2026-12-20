import Lean4Terms.Domains.Terms.Agreement

namespace Lean4Terms.Corporations.Alibaba.AliExpress.CN.FreeMembership.Effective20250401H6463882d

open Lean4Terms.Agreements

-- 阅读 · 用户被建议注意权利救济责任限制诉讼准据法管辖
def paragraph_61 : Clause :=
  clause 61 "@61" "3d5129ede1037d3e" [
    express .user .advice .provider [.«注意权利救济责任限制诉讼准据法管辖»]]

-- 范围 · 双方对应的效果为免费会员涵盖速卖通网站子域俄站天猫俄站移动应用等门户
def paragraph_225 : Clause :=
  clause 225 "1.1" "00475595598c5b61" [
    express .parties .effect .provider [.«免费会员涵盖速卖通网站子域俄站天猫俄站移动应用等门户»]]

-- 相对方 · 下列分配按来源、身份、居住及访问条件
def paragraph_551 : Clause :=
  clause 551 "1.1@551" "72a9e74600b0cfcd" [] (reason := "下列分配按来源、身份、居住及访问条件")

-- 大陆 · 来自中国大陆，排除推广服务或俄等指定地区用户时，双方对应的效果为杭州阿里巴巴广告签约
def paragraph_563 : Clause :=
  clause 563 "1.1.(a)" "05cbf956f655f552" [
    express .parties .effect .provider [.«杭州阿里巴巴广告签约»]
      { required := [.«来自中国大陆»],
        excluded := [.«推广服务», .«俄等指定地区用户»] },
    express .parties .effect .provider [.«阿里新加坡电商签约»]
      { required := [.«来自中国大陆», .«推广服务»],
        excluded := [.«俄等指定地区用户»] }] (sources := [551])
    (needs := ["使用条款（英文另见）@AAE"])

-- 美国 · 来自美国，排除俄等指定地区用户，买方或访客时，双方对应的效果为速卖通One签约
def paragraph_689 : Clause :=
  clause 689 "1.1.(b)" "bc26610a7d328aa9" [
    express .parties .effect .provider [.«速卖通One签约»]
      { required := [.«来自美国»],
        excluded := [.«俄等指定地区用户»],
        alternatives := [.«买方», .«访客»] },
    express .parties .effect .provider [.«速卖通美国公司签约»]
      { required := [.«来自美国», .«卖方»],
        excluded := [.«俄等指定地区用户»] }] (sources := [551])

-- 韩国 · 在韩国居住或访问使用，排除俄等指定地区用户时，双方对应的效果为韩国控股与韩国公司签约
def paragraph_832 : Clause :=
  clause 832 "1.1.(c)" "e57ac5bdbf2bed1e" [
    express .parties .effect .provider [.«韩国控股与韩国公司签约»]
      { required := [.«在韩国居住或访问使用»],
        excluded := [.«俄等指定地区用户»] }] (sources := [551])

-- 其他 · 其他地区，排除来自中国大陆或来自美国或来自韩国或俄等指定地区用户时，双方对应的效果为阿里新加坡电商签约
def paragraph_989 : Clause :=
  clause 989 "1.1.(d)" "34b1aa635e1280a8" [
    express .parties .effect .provider [.«阿里新加坡电商签约»]
      { required := [.«其他地区»],
        excluded := [.«来自中国大陆», .«来自美国», .«来自韩国», .«俄等指定地区用户»] }] (sources := [551])

-- 地域 · 俄等指定地区用户时，双方适用顺序为CIS控股签约优先
def paragraph_1118 : Clause :=
  clause 1118 "1.1.(e)" "1a840cd8378f508a" [
    express .parties .priority .provider [.«CIS控股签约优先»]
      { required := [.«俄等指定地区用户»] }
      (takesPriority := ["免费会员1.1地域例外"]),
    express .parties .effect .provider [.«CIS控股签约»]
      { required := [.«俄等指定地区用户»] }] (sources := [551])
    (needs := ["免费会员1.1地域例外"])

-- 委托 · 平台可委托关联方部分服务
def paragraph_1352 : Clause :=
  clause 1352 "1.1@1352" "c7cf2da0a905b9ab" [
    express .provider .permission .user [.«委托关联方部分服务»],
    express .user .effect .provider [.«表示接受下列条件»] { required := [.«使用服务»] },
    express .user .ban .provider [.«使用服务»] { required := [.«不接受全部条款»] },
    express .user .effect .provider [.«同意会员使用上架隐私各条款»] { required := [.«完成注册»] },
    express .parties .effect .provider [.«免费会员协议尚不生效»] { excluded := [.«已激活账户»] },
    express .parties .effect .provider [.«未定义术语沿用使用条款»]]
    (needs := ["使用条款（英文另见）@AAE", "产品上架政策", "隐私政策（英文另见）@AAP"])

-- 更新 · 平台有权随时公告修订
def paragraph_1589 : Clause :=
  clause 1589 "1.2" "1d475ff8c4b2385a" [
    express .provider .power .user [.«随时公告修订»],
    express .parties .effect .provider [.«公布即生效»] { required := [.«已公告修订»], excluded := [.«另列日期»] },
    express .parties .effect .provider [.«按标明日期生效»] { required := [.«已公告修订», .«另列日期»] },
    express .user .effect .provider [.«视为接受修订»] { required := [.«已公告修订», .«继续使用»] },
    express .user .duty .provider [.«定期查看更新»],
    express .provider .noDuty .user [.«公告外主动通知»]]

-- 免费 · 排除依约终止时，平台对应的效果为持续免费提供
def paragraph_1770 : Clause :=
  clause 1770 "2.1" "7f98df0a3fb2abc4" [
    express .provider .effect .user [.«持续免费提供»] { excluded := [.«依约终止»] }]

-- 核心 · 平台有权酌定增改或因计划内外维护暂停核心功能
def paragraph_1798 : Clause :=
  clause 1798 "2.2" "3db570d3b1a8c3b1" [
    express .provider .power .user [.«酌定增改或因计划内外维护暂停核心功能»],
    express .provider .duty .user [.«通知会员»] { required := [.«核心功能增改或维护暂停»] }]

-- 主体 · 用户可展示编辑业务基本信息
def paragraph_1873 : Clause :=
  clause 1873 "2.2.(a)" "a948103c57f1f2f3" [
    express .user .permission .provider [.«展示编辑业务基本信息»]] (sources := [1798])

-- 产品 · 用户可展示编辑产品描述规格图片
def paragraph_1905 : Clause :=
  clause 1905 "2.2.(b)" "4b7feb394264d910" [
    express .user .permission .provider [.«展示编辑产品描述规格图片»]] (sources := [1798])

-- 求购 · 用户可公开发布求购产品服务信息
def paragraph_1938 : Clause :=
  clause 1938 "2.2.(c)" "95c115fe590b2afd" [
    express .user .permission .provider [.«公开发布求购产品服务信息»]] (sources := [1798])

-- 收费 · 平台有权随时无责暂停或终止全部部分免费权益、随时自行决定对服务或功能收费
def paragraph_1989 : Clause :=
  clause 1989 "2.3" "074d1e0034713be2" [
    express .provider .power .user [.«随时无责暂停或终止全部部分免费权益», .«随时自行决定对服务或功能收费»]]

-- 差异 · 平台可能各地区服务范围不同
def paragraph_2095 : Clause :=
  clause 2095 "2.4" "f1a319308cc14f99" [
    express .provider .possibility .user [.«各地区服务范围不同»],
    express .provider .disclaimer .user [.«保证特定服务或同等功能»]]

-- 核验 · 平台可能以平台或认可第三方核验身份或指定银行账户为交易功能条件
def paragraph_2171 : Clause :=
  clause 2171 "2.5" "e64379c3dd8e9b4f" [
    express .provider .possibility .user [.«以平台或认可第三方核验身份或指定银行账户为交易功能条件»]]

-- 凭据 · 注册会员时，平台应发会员号及自选密码
def paragraph_2247 : Clause :=
  clause 2247 "2.6" "e1bcf68e86acd3c0" [
    express .provider .duty .user [.«发会员号及自选密码»] { required := [.«注册会员»] },
    express .user .duty .provider [.«对凭据保密»],
    express .user .liability .provider [.«凭据下全部活动无论授权与否»],
    express .parties .effect .provider [.«账号与凭据一一对应»],
    express .user .ban .provider [.«分享转让允许他人包括同事使用账户或凭据»],
    express .user .possibility .provider [.«导致平台不可弥补损害»] { required := [.«账户共用»] },
    express .user .liability .provider [.«赔平台全部损失含利润»] { required := [.«账户共用», .«造成损失»] },
    express .user .duty .provider [.«立即通知平台»] { alternatives := [.«账户凭据被擅用», .«其他安全问题»] },
    express .provider .disclaimer .user [.«违反凭据条款相关损害»] { required := [.«违反凭据条款»] }]

-- 调整 · 排除俄等指定地区用户或韩国用户时，平台有权不预告临时永久变更升级限制暂停服务功能应用
def paragraph_2684 : Clause :=
  clause 2684 "2.7" "393833b3e58ec96d" [
    express .provider .power .user [.«不预告临时永久变更升级限制暂停服务功能应用»]
      { excluded := [.«俄等指定地区用户», .«韩国用户»] },
    express .provider .power .user [.«增加功能应用条件»] { excluded := [.«俄等指定地区用户», .«韩国用户»] },
    express .provider .noDuty .user [.«增加功能应用条件»] { excluded := [.«俄等指定地区用户», .«韩国用户»] },
    express .parties .effect .provider [.«各种新增调整受本协议约束»] { excluded := [.«平台另行说明»] },
    express .parties .effect .provider [.«相应主体为CIS控股»] { required := [.«俄等指定地区用户»] },
    express .parties .effect .provider [.«相应主体为韩国控股与韩国公司»] { required := [.«韩国用户»] }]

-- 故障 · 无法全部部分使用时，用户可能业务受损
def paragraph_3033 : Clause :=
  clause 3033 "2.8" "dd1d043067f8b419" [
    express .user .possibility .provider [.«业务受损»] { required := [.«无法全部部分使用»] },
    express .provider .disclaimer .user [.«无法使用通信迟误错漏及使用或不能使用引起损失»]]

-- 跨站 · 完成注册且注册时大陆IP，排除早于2013年3月18日注册或邮箱已注册其他阿里站时，平台对应的效果为加发支付宝用户名
def paragraph_3230 : Clause :=
  clause 3230 "2.9" "78bd93a3df3240c4" [
    express .provider .effect .user [.«加发支付宝用户名»]
      { required := [.«完成注册», .«注册时大陆IP»],
        excluded := [.«早于2013年3月18日注册», .«邮箱已注册其他阿里站»] },
    express .provider .effect .user [.«不加发支付宝用户名»]
      { alternatives := [.«早于2013年3月18日注册», .«邮箱已注册其他阿里站»] },
    express .user .permission .provider [.«用支付宝用户名登录所列阿里网站»] { required := [.«获支付宝用户名»] },
    express .provider .permission .user [.«为快捷访问向所列阿里站提供全部会员号关联信息»],
    express .parties .effect .provider [.«支付宝用户名责任沿用会员号规则»],
    express .provider .disclaimer .user [.«暂停或终止相关损失»] { required := [.«按本项处分»] }]

-- 欺诈 · 使用服务欺诈时，平台有权不预告暂停限制拒绝支付宝用户名及跨站服务
def paragraph_3719 : Clause :=
  clause 3719 "2.9.(A)" "471b79545800c1d8" [
    express .provider .power .user [.«不预告暂停限制拒绝支付宝用户名及跨站服务»]
      { required := [.«使用服务欺诈»] }] (sources := [3230])

-- 违法 · 违法含侵权及民刑事不法时，平台有权不预告暂停限制拒绝支付宝用户名及跨站服务
def paragraph_3763 : Clause :=
  clause 3763 "2.9.(B)" "52b65341390ab26a" [
    express .provider .power .user [.«不预告暂停限制拒绝支付宝用户名及跨站服务»]
      { required := [.«违法含侵权及民刑事不法»] }] (sources := [3230])

-- 责任 · 活动使平台网站或阿里站担责时，平台有权不预告暂停限制拒绝支付宝用户名及跨站服务
def paragraph_3805 : Clause :=
  clause 3805 "2.9.(C)" "196bdf2cf3fc96d2" [
    express .provider .power .user [.«不预告暂停限制拒绝支付宝用户名及跨站服务»]
      { required := [.«活动使平台网站或阿里站担责»] }] (sources := [3230])

-- 发布 · 自愿经发布工具提交拟公开信息时，用户对应的效果为视为同意在站公开
def paragraph_3846 : Clause :=
  clause 3846 "2.10" "09ddcd7991208a52" [
    express .user .effect .provider [.«视为同意在站公开»] { required := [.«自愿经发布工具提交拟公开信息»] }]

-- 资料 · 会员提交与持续维护保证
def paragraph_3948 : Clause :=
  clause 3948 "3.1" "303f2983800e800e" [] (reason := "会员提交与持续维护保证")

-- 真实 · 用户应按要求提供自身及业务推荐真实准确最新完整及时资料
def paragraph_3968 : Clause :=
  clause 3968 "3.1.(a)" "2f2f9f2c1db1498b" [
    express .user .duty .provider [.«按要求提供自身及业务推荐真实准确最新完整及时资料»]] (sources := [3948])

-- 授权 · 用户应保持资料真实准确最新完整及时并及时修订
def paragraph_4017 : Clause :=
  clause 4017 "3.1.(b)" "254426fd99a85aea" [
    express .user .duty .provider [.«保持资料真实准确最新完整及时并及时修订»],
    express .organization .duty .provider [.«提供准确登记等资料有变更新»] { required := [.«企业会员»] },
    express .provider .permission .user [.«依约定目的全球永久免费不可撤销多层再许可展示使用全部资料及行使著作宣传数据库权含未来媒介»]
      { required := [.«法律允许», .«协议目的»] },
    express .provider .duty .user [.«仅依法使用保存»] { required := [.«受数据保护法保护»] }] (sources := [3948])

-- 行为 · 以下为服务与网站使用限制
def paragraph_4279 : Clause :=
  clause 4279 "3.2" "f5b4acf9289bada0" [] (reason := "以下为服务与网站使用限制")

-- 交易 · 用户不得欺诈误导要约售或试售假盗禁品及促进违法
def paragraph_4313 : Clause :=
  clause 4313 "3.2.(a)" "c44e221e9badb6a8" [
    express .user .ban .provider [.«欺诈误导要约售或试售假盗禁品及促进违法»]] (sources := [4279])

-- 骗局 · 用户不得参与欺骗用户或其他非法计划
def paragraph_4390 : Clause :=
  clause 4390 "3.2.(b)" "557a63565038a242" [
    express .user .ban .provider [.«参与欺骗用户或其他非法计划»]] (sources := [4279])

-- 权利 · 用户不得侵害或教唆鼓励侵害知识产权宣传隐私等正当权利
def paragraph_4429 : Clause :=
  clause 4429 "3.2.(c)" "b4938ddc7ba16b66" [
    express .user .ban .provider [.«侵害或教唆鼓励侵害知识产权宣传隐私等正当权利»]] (sources := [4279])

-- 冒充 · 用户不得冒充歪曲身份或关联
def paragraph_4496 : Clause :=
  clause 4496 "3.2.(d)" "ae175c5f32c52b85" [
    express .user .ban .provider [.«冒充歪曲身份或关联»]] (sources := [4279])

-- 法规 · 用户不得违反出口消费者竞争反歧视广告等适用法
def paragraph_4538 : Clause :=
  clause 4538 "3.2.(e)" "64803d0de6ad5ef1" [
    express .user .ban .provider [.«违反出口消费者竞争反歧视广告等适用法»]] (sources := [4279])

-- 诽谤 · 用户不得诽谤违法威胁骚扰
def paragraph_4608 : Clause :=
  clause 4608 "3.2.(f)" "95ee13ceea19a2bb" [
    express .user .ban .provider [.«诽谤违法威胁骚扰»]] (sources := [4279])

-- 淫秽 · 用户不得淫秽色情性推广或有害未成年人内容
def paragraph_4636 : Clause :=
  clause 4636 "3.2.(g)" "f95de0a80711f2e1" [
    express .user .ban .provider [.«淫秽色情性推广或有害未成年人内容»]] (sources := [4279])

-- 歧视 · 用户不得鼓励种族性别信仰国籍残疾性取向年龄歧视
def paragraph_4703 : Clause :=
  clause 4703 "3.2.(h)" "6259d8bf50de3661" [
    express .user .ban .provider [.«鼓励种族性别信仰国籍残疾性取向年龄歧视»]] (sources := [4279])

-- 骚扰 · 用户不得未授权广告骚扰侵私鼓励民刑等违法
def paragraph_4741 : Clause :=
  clause 4741 "3.2.(i)" "27f6b99d8a573042" [
    express .user .ban .provider [.«未授权广告骚扰侵私鼓励民刑等违法»]] (sources := [4279])

-- 名录 · 用户不得试图复制利用或占有平台专有目录数据库清单
def paragraph_4820 : Clause :=
  clause 4820 "3.2.(j)" "fdc82dcb56387a03" [
    express .user .ban .provider [.«试图复制利用或占有平台专有目录数据库清单»]] (sources := [4279])

-- 危害 · 用户不得使用破坏干扰截取或侵占软硬件数据和个人信息的病毒装置代码
def paragraph_4860 : Clause :=
  clause 4860 "3.2.(k)" "6e3d3a679961b651" [
    express .user .ban .provider [.«使用破坏干扰截取或侵占软硬件数据和个人信息的病毒装置代码»]] (sources := [4279])

-- 系统 · 用户不得破坏系统网络完整性或试图擅入
def paragraph_4920 : Clause :=
  clause 4920 "3.2.(l)" "e4fcdb93c5cf7d93" [
    express .user .ban .provider [.«破坏系统网络完整性或试图擅入»]] (sources := [4279])

-- 链接 · 用户不得链接或描述违法及协议禁止的商品服务材料
def paragraph_4991 : Clause :=
  clause 4991 "3.2.(m)" "41740173b41f720a" [
    express .user .ban .provider [.«链接或描述违法及协议禁止的商品服务材料»]] (sources := [4279])

-- 召回 · 厂商或机关召回，依法禁售或机关指明健康安全风险或临时或永久禁令或公开缺陷或不合规通知时，用户不得上架销售所涉产品
def paragraph_5045 : Clause :=
  clause 5045 "3.2.(n)" "35866162319e3c77" [
    express .user .ban .provider [.«上架销售所涉产品»]
      { required := [.«厂商或机关召回»],
        alternatives := [.«依法禁售», .«机关指明健康安全风险», .«临时或永久禁令», .«公开缺陷或不合规通知»] }] (sources := [4279])

-- 责任 · 用户不得使平台或关联方担责
def paragraph_5171 : Clause :=
  clause 5171 "3.2.(o)" "d3e2c3cac2090fbf" [
    express .user .ban .provider [.«使平台或关联方担责»]] (sources := [4279])

-- 推荐 · 提供业务推荐人时，用户应取得所需同意批准与豁免
def paragraph_5199 : Clause :=
  clause 5199 "3.3" "bead2e3477338ee3" [
    express .user .duty .provider [.«取得所需同意批准与豁免»] { required := [.«提供业务推荐人»] }]

-- 身份 · 提供业务推荐人时，用户应取得担任推荐人同意
def paragraph_5281 : Clause :=
  clause 5281 "3.3.(a)" "01394c17f3591db2" [
    express .user .duty .provider [.«取得担任推荐人同意»] { required := [.«提供业务推荐人»] }] (sources := [5199])

-- 公布 · 提供业务推荐人时，用户应取得代为发布其联系信息推荐信评论同意
def paragraph_5299 : Clause :=
  clause 5299 "3.3.(b)" "b052f468e342606d" [
    express .user .duty .provider [.«取得代为发布其联系信息推荐信评论同意»]
      { required := [.«提供业务推荐人»] }] (sources := [5199])

-- 保密 · 提供业务推荐人时，用户应保证推荐信评论真实准确及允许第三方核实
def paragraph_5329 : Clause :=
  clause 5329 "3.3.(c)" "086bd61d7f5fa51f" [
    express .user .duty .provider [.«保证推荐信评论真实准确及允许第三方核实»] { required := [.«提供业务推荐人»] },
    express .external .permission .user [.«无需会员同意联系推荐人»] { required := [.«提供业务推荐人»] },
    express .user .duty .provider [.«严格保密所收个人信息»],
    express .user .ban .provider [.«向第三方含关联方披露所收个人信息»]
      { excluded := [.«本人授权或同意», .«依法配合监管执法所需»] }] (sources := [5199])

-- 评价 · 用户不得损害评价系统含违法内容自刷好评虚假无据差评
def paragraph_5507 : Clause :=
  clause 5507 "3.4" "5d0da6f08e323ad1" [
    express .user .ban .provider [.«损害评价系统含违法内容自刷好评虚假无据差评»],
    express .user .duty .provider [.«披露与被评用户关系»] { required := [.«发布评价»] },
    express .provider .power .user [.«依法处理评价»]]

-- 监看 · 平台有权主动监看编辑控制
def paragraph_5656 : Clause :=
  clause 5656 "3.5" "b5792cadb3e921fe" [
    express .provider .power .user [.«主动监看编辑控制»],
    express .provider .noDuty .user [.«主动监看编辑控制»],
    express .provider .effect .user [.«不背书核验认证会员内容»],
    express .user .liability .provider [.«自负沟通内容责任»],
    express .user .possibility .provider [.«因发布承担法律责任»]]

-- 权利 · 用户应取得第三方许可确保资料不侵权或获许可、保证有权销售分销或要约
def paragraph_5846 : Clause :=
  clause 5846 "3.6" "a5de808d9a4ddfe5" [
    express .user .duty .provider [.«取得第三方许可确保资料不侵权或获许可», .«保证有权销售分销或要约»]]

-- 加州 · 以下限适用警示的产品
def paragraph_6065 : Clause :=
  clause 6065 "3.7" "aa3cecd519d286c8" [] (reason := "以下限适用警示的产品")

-- 展示 · 需加州65号警示卖家时，用户应及时在详情页依法展示65号警示
def paragraph_6150 : Clause :=
  clause 6150 "3.7.(a)" "78d7b5cac6be01b5" [
    express .user .duty .provider [.«及时在详情页依法展示65号警示»]
      { required := [.«需加州65号警示卖家»] }] (sources := [6065])

-- 代示 · 需加州65号警示卖家时，平台可代为展示65号警示
def paragraph_6180 : Clause :=
  clause 6180 "3.7.(b)" "a222a4e7ee1dfa4b" [
    express .provider .permission .user [.«代为展示65号警示»]
      { required := [.«需加州65号警示卖家»] }] (sources := [6065])

-- 变更 · 需加州65号警示卖家，排除需修改或不再法定要求时，用户不得修订移除警示
def paragraph_6205 : Clause :=
  clause 6205 "3.7.(c)" "983a9702fb01b294" [
    express .user .ban .provider [.«修订移除警示»]
      { required := [.«需加州65号警示卖家»],
        excluded := [.«需修改», .«不再法定要求»] }] (sources := [6065])

-- 处分 · 违反三点一至三点七会员保证或合理认为违反三点一至三点七或据投诉合理认为故意或实质不履约或合理认为在线盗卡或用虚假误导信息时，平台有权无补偿免责暂停终止服务及全部权益、拒限当前未来服务
def paragraph_6265 : Clause :=
  clause 6265 "3.8" "ef06e33afc36e6ca" [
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
def paragraph_7005 : Clause :=
  clause 7005 "3.8.(i)" "aba4e00d3c9cc0db" [
    express .provider .power .user [.«酌定暂停终止任何会员账户»] { required := [.«涉前述事项»] }] (sources := [6265])

-- 公告 · 涉前述事项时，平台有权在站公布决定姓名及站内或其他公开平台违法违规等
def paragraph_7040 : Clause :=
  clause 7040 "3.8.(ii)" "06e62ba0bd13ccd9" [
    express .provider .power .user [.«在站公布决定姓名及站内或其他公开平台违法违规等»]
      { required := [.«涉前述事项»] }] (sources := [6265])

-- 抗辩 · 实际违约或被指违约时，用户应赔偿抗辩使平台关联方人员免责含法律费用
def paragraph_7114 : Clause :=
  clause 7114 "3.9" "b170f68917eed5ad" [
    express .user .duty .provider [.«赔偿抗辩使平台关联方人员免责含法律费用»] { alternatives := [.«实际违约», .«被指违约»] },
    express .provider .power .user [.«自选律师控制抗辩解决»] { alternatives := [.«实际违约», .«被指违约»] }]

-- 资料 · 提交发布删除材料引致责任或使用服务引致责任或违背协议或使用条款时，用户应赔偿平台和人员并使免损含全额法律费用
def paragraph_7253 : Clause :=
  clause 7253 "3.9@7253" "ba0af487e3fc221b" [
    express .user .duty .provider [.«赔偿平台和人员并使免损含全额法律费用»]
      { alternatives := [.«提交发布删除材料引致责任», .«使用服务引致责任», .«违背协议或使用条款»] },
    express .provider .disclaimer .user [.«该会员及第三方发布材料»],
    express .user .liability .provider [.«全部材料损害风险»]] (sources := [7114])

-- 交易 · 平台对应的效果为提供信息交易平台但不代表买卖双方不控制标的
def paragraph_7491 : Clause :=
  clause 7491 "4.1" "bf1c40af9c523dd4" [
    express .provider .effect .user [.«提供信息交易平台但不代表买卖双方不控制标的»],
    express .provider .power .user [.«限指定会员使用功能»],
    express .provider .disclaimer .user [.«标的质量安全合法可用及履约能力»]]

-- 核实 · 平台对应的效果为核实注册资料但不确认各免费会员身份
def paragraph_7693 : Clause :=
  clause 7693 "4.2" "d7fefbc4df34de0f" [
    express .provider .effect .user [.«核实注册资料但不确认各免费会员身份»],
    express .provider .effort .user [.«依法合理核实代表身份»] { required := [.«中国大陆卖家开店»] },
    express .user .advice .provider [.«多方评估交易相对人»]]

-- 风险 · 访问或使用时，用户承担的责任为全部交易风险
def paragraph_7917 : Clause :=
  clause 7917 "4.3" "06975f613568cc57" [
    express .user .liability .provider [.«全部交易风险»] { required := [.«访问或使用»] },
    express .parties .effect .provider [.«交易风险含虚假欺诈瑕疵召回履约费用违约及运输»],
    express .provider .disclaimer .user [.«交易风险相关损失费用及经营中断»],
    express .provider .power .user [.«暂停或终止会员账户», .«从会员账户扣相关成本费用»]
      { required := [.«该会员引起交易风险», .«平台发生相关开支»] },
    express .user .duty .provider [.«免除赔偿平台及人员相关请求程序费用损失»] { required := [.«交易风险所致»] }]

-- 条件 · 参与交易时，用户应自定约定订立履行交易条件含不交错交被盗瑕疵召回售后税费运输等并受交易协议附加义务约束
def paragraph_8320 : Clause :=
  clause 8320 "4.4" "bce314afdcf89c4d" [
    express .user .duty .otherUser [.«自定约定订立履行交易条件含不交错交被盗瑕疵召回售后税费运输等并受交易协议附加义务约束»]
      { required := [.«参与交易»] },
    express .user .possibility .provider [.«购买受卖家附加条件约束»],
    express .user .duty .provider [.«立即通知平台»] { required := [.«知悉所列售产品服务召回潜在召回瑕疵不合规禁令或安全警告»] },
    express .user .duty .provider [.«立即移除全部上架»]
      { required := [.«厂商或机关召回»],
        alternatives := [.«依法禁售», .«机关指明健康安全风险», .«公开缺陷或不合规通知», .«临时或永久禁令»] },
    express .user .duty .provider [.«协助退回并随后销毁召回商品等»] { alternatives := [.«召回», .«安全警告»] },
    express .user .liability .provider [.«自身平台及关联方全部相关成本含退销退款仓储维修清算配送»]
      { alternatives := [.«召回», .«潜在召回», .«安全警告»] },
    express .provider .disclaimer .user [.«会员列售含被召回产品安全性能»],
    express .group .disclaimer .user [.«会员列售含被召回产品安全性能»]] (needs := ["交易服务协议3.2@AACT"])

-- 资料 · 用户应按合理要求提供交易资料
def paragraph_9044 : Clause :=
  clause 9044 "4.5" "8e27c627324980fb" [
    express .user .duty .provider [.«按合理要求提供交易资料»],
    express .provider .power .user [.«无责暂停或终止账户»] { required := [.«未提供所需交易资料»] }]

-- 免赔 · 与交易方争议时，用户应免除并赔偿平台及相关人员交易争议相关请求诉讼费用损失
def paragraph_9170 : Clause :=
  clause 9170 "4.6" "79b0bf923d537a32" [
    express .user .duty .provider [.«免除并赔偿平台及相关人员交易争议相关请求诉讼费用损失»] { required := [.«与交易方争议»] }]

-- 留存 · 退出平台时，平台有权退出后保留身份信息
def paragraph_9324 : Clause :=
  clause 9324 "4.7" "b0cf962f8e8a0cd7" [
    express .provider .power .user [.«退出后保留身份信息»] { required := [.«退出平台»] },
    express .provider .power .user [.«保留标的支付物流退换售后记录»]]

-- 讨论 · 平台对应的效果为收费或免费提供讨论评价即时沟通工具鼓励坦诚尊重
def paragraph_9411 : Clause :=
  clause 9411 "5.1" "275337c6b878db15" [
    express .provider .effect .user [.«收费或免费提供讨论评价即时沟通工具鼓励坦诚尊重»],
    express .user .ban .provider [.«将讨论区用于营销发布商机推广公司简介»]]

-- 限责 · 平台对应的效果为援引美国通信规范230条限制第三方发帖相关责任、不编辑控制帖子
def paragraph_9531 : Clause :=
  clause 9531 "5.1@9531" "cd3d1570757e9b56" [
    express .provider .effect .user [.«援引美国通信规范230条限制第三方发帖相关责任», .«不编辑控制帖子»],
    express .provider .disclaimer .user [.«会员及第三方帖子及准确性担保»],
    express .provider .noDuty .user [.«编辑控制及调查核实第三方内容»]]

-- 知产 · 权利人或授权代表时，用户可知产保护平台投诉请求下架涉嫌侵权产品或描述
def paragraph_9766 : Clause :=
  clause 9766 "5.1@9766" "321b6d924cb944fa" [
    express .user .permission .provider [.«知产保护平台投诉请求下架涉嫌侵权产品或描述»] { required := [.«权利人或授权代表»] }]

-- 发布 · 用户承担的责任为讨论区公私传输全部自发内容责任
def paragraph_9924 : Clause :=
  clause 9924 "5.2" "a00082ef4c66eb2b" [
    express .user .liability .provider [.«讨论区公私传输全部自发内容责任»],
    express .provider .effect .user [.«不控制讨论区内容»],
    express .provider .disclaimer .user [.«准确完整质量担保»]]

-- 编辑 · 法律允许时，平台有权不预告删除编辑帖子
def paragraph_10106 : Clause :=
  clause 10106 "5.3" "5742bca8ac404622" [
    express .provider .power .user [.«不预告删除编辑帖子»] { required := [.«法律允许»] },
    express .provider .noDuty .user [.«删除编辑帖子»],
    express .provider .power .user [.«监看及限制发言»] { required := [.«会员违约»] },
    express .provider .noDuty .user [.«监看»] { required := [.«会员违约»] },
    express .provider .disclaimer .user [.«内容错漏及讨论区使用损失»],
    express .user .duty .provider [.«评估并承担内容使用全部风险»],
    express .user .possibility .provider [.«接触冒犯内容»]]

-- 禁止 · 下列讨论区限制不影响第三条
def paragraph_10398 : Clause :=
  clause 10398 "5.4" "9bc62c267b44633b" [] (reason := "下列讨论区限制不影响第三条")

-- 有害 · 使用讨论区时，用户不得传违法有害威胁辱骂骚扰欺骗诽谤低俗隐私仇恨等内容
def paragraph_10450 : Clause :=
  clause 10450 "5.4.(a)" "fb1d775dc63a8175" [
    express .user .ban .provider [.«传违法有害威胁辱骂骚扰欺骗诽谤低俗隐私仇恨等内容»]
      { required := [.«使用讨论区»] } (ways := [.upload, .post, .transmit])] (sources := [10398])

-- 未成年 · 使用讨论区时，用户不得伤害未成年人
def paragraph_10537 : Clause :=
  clause 10537 "5.4.(b)" "1368e7e160b1124c" [
    express .user .ban .provider [.«伤害未成年人»] { required := [.«使用讨论区»] }] (sources := [10398])

-- 身份 · 使用讨论区时，用户不得冒充虚构关联或伪装内容来源
def paragraph_10554 : Clause :=
  clause 10554 "5.4.(c)" "0ad125811acd6377" [
    express .user .ban .provider [.«冒充虚构关联或伪装内容来源»] { required := [.«使用讨论区»] }] (sources := [10398])

-- 骚扰 · 使用讨论区时，用户不得跟踪骚扰他人
def paragraph_10614 : Clause :=
  clause 10614 "5.4.(d)" "9e43affab8aacd70" [
    express .user .ban .provider [.«跟踪骚扰他人»] { required := [.«使用讨论区»] }] (sources := [10398])

-- 数据 · 使用讨论区时，用户不得为无关目的使用其他用户数据
def paragraph_10634 : Clause :=
  clause 10634 "5.4.(e)" "3f2a2afc8c8b206b" [
    express .user .ban .provider [.«为无关目的使用其他用户数据»] { required := [.«使用讨论区»] },
    express .user .ban .provider [.«披露第三方个人数据»]
      { required := [.«使用讨论区»],
        excluded := [.«第三方授权»] }] (sources := [10398])

-- 权限 · 使用讨论区时，用户不得传依法律合同信义关系无权传内容
def paragraph_10691 : Clause :=
  clause 10691 "5.4.(f)" "ed49762189b4c8dd" [
    express .user .ban .provider [.«传依法律合同信义关系无权传内容»]
      { required := [.«使用讨论区»] } (ways := [.upload, .post, .transmit])] (sources := [10398])

-- 侵权 · 使用讨论区时，用户不得传侵害知产等权利内容
def paragraph_10737 : Clause :=
  clause 10737 "5.4.(g)" "9179251c19856b2d" [
    express .user .ban .provider [.«传侵害知产等权利内容»]
      { required := [.«使用讨论区»] } (ways := [.upload, .post, .transmit])] (sources := [10398])

-- 招揽 · 使用讨论区时，用户不得传未邀或未授权广告垃圾推广连锁信等
def paragraph_10782 : Clause :=
  clause 10782 "5.4.(h)" "7a150271d03068a5" [
    express .user .ban .provider [.«传未邀或未授权广告垃圾推广连锁信等»]
      { required := [.«使用讨论区»] } (ways := [.upload, .post, .transmit])] (sources := [10398])

-- 破坏 · 使用讨论区时，用户不得传病毒等损坏干扰限制功能内容
def paragraph_10851 : Clause :=
  clause 10851 "5.4.(i)" "a1219503a045045b" [
    express .user .ban .provider [.«传病毒等损坏干扰限制功能内容»]
      { required := [.«使用讨论区»] } (ways := [.upload, .post, .transmit])] (sources := [10398])

-- 投诉 · 使用讨论区时，用户不得传含或提及平台服务投诉内容
def paragraph_10925 : Clause :=
  clause 10925 "5.4.(j)" "1ecc9b820c12cdbc" [
    express .user .ban .provider [.«传含或提及平台服务投诉内容»]
      { required := [.«使用讨论区»] } (ways := [.upload, .post, .transmit]),
    express .user .duty .provider [.«投向站内客服邮箱»] { required := [.«投诉平台服务»] }] (sources := [10398])

-- 法规 · 使用讨论区时，用户不得违反适用国家或内部法规
def paragraph_11010 : Clause :=
  clause 11010 "5.4.(k)" "c7dab5ea4291ad5c" [
    express .user .ban .provider [.«违反适用国家或内部法规»] { required := [.«使用讨论区»] }] (sources := [10398])

-- 筛查 · 平台对应的效果为不预审
def paragraph_11033 : Clause :=
  clause 11033 "5.5" "97ce0e0e1bb7834f" [
    express .provider .effect .user [.«不预审»],
    express .provider .power .user [.«随时移动修改移除讨论区内容»],
    express .provider .noDuty .user [.«移动修改移除讨论区内容»]]

-- 许可 · 法律允许，上传内容或发布内容或提供用于站内发布时，平台可永久全球免版税不可撤销非独占多层再许可、全部部分使用复制修改改编出版翻译衍生分发表演展示并入其他作品使用当前已知或开发媒介
def paragraph_11110 : Clause :=
  clause 11110 "5.6" "28db7c1275c004e0" [
    express .provider .permission .user [.«永久全球免版税不可撤销非独占多层再许可», .«全部部分使用复制修改改编出版翻译衍生分发表演展示并入其他作品使用当前已知或开发媒介»]
      { required := [.«法律允许»],
        alternatives := [.«上传内容», .«发布内容», .«提供用于站内发布»] }]

-- 赔偿 · 第三方索赔涉及讨论评价即时工具内容使用或违反讨论限制时，用户应赔偿并使平台关联方人员伙伴免直接间接损失含利润商誉商机
def paragraph_11305 : Clause :=
  clause 11305 "5.7" "a85787a20f4da972" [
    express .user .duty .provider [.«赔偿并使平台关联方人员伙伴免直接间接损失含利润商誉商机»]
      { required := [.«第三方索赔涉及讨论评价即时工具内容使用或违反讨论限制»] }]

-- 处置 · 知悉违约且法律允许，与违约有关或酌认危害公众或平台等权益时，平台有权禁止删除内容
def paragraph_11484 : Clause :=
  clause 11484 "5.8" "ead8a03ffcd0125e" [
    express .provider .power .user [.«禁止删除内容»]
      { required := [.«知悉违约», .«法律允许»],
        alternatives := [.«与违约有关», .«酌认危害公众或平台等权益»] }]

-- 预防 · 平台有权采取必要行动预防违反讨论区规则
def paragraph_11589 : Clause :=
  clause 11589 "5.9" "874d74957a0329f0" [
    express .provider .power .user [.«采取必要行动预防违反讨论区规则»]]

-- 警告 · 平台认为轻微违规时，平台有权发警告信
def paragraph_11642 : Clause :=
  clause 11642 "5.9.(a)" "058628d57f514bff" [
    express .provider .power .user [.«发警告信»] { required := [.«平台认为轻微违规»] }] (sources := [11589])

-- 禁入 · 平台认为重大违规时，平台有权禁入讨论区
def paragraph_11675 : Clause :=
  clause 11675 "5.9.(b)" "0d9dbdb9ff627675" [
    express .provider .power .user [.«禁入讨论区»] { required := [.«平台认为重大违规»] }] (sources := [11589])

-- 记录 · 平台应记录所有事件
def paragraph_11710 : Clause :=
  clause 11710 "5.9@11710" "a7a7cc663a6492e9" [
    express .provider .duty .user [.«记录所有事件»],
    express .provider .effect .user [.«平台作最终决定»]] (sources := [11589])

-- 建议 · 双方对应的效果为网站信息仅供参考不构成法律商业意见
def paragraph_11750 : Clause :=
  clause 11750 "5.10" "8f02f7d1ab3ed538" [
    express .parties .effect .provider [.«网站信息仅供参考不构成法律商业意见»],
    express .user .duty .provider [.«寻求独立专业意见»]]

-- 现状 · 平台对应的效果为按现状可用提供
def paragraph_11860 : Clause :=
  clause 11860 "6.1" "9434668acc505f94" [
    express .provider .effect .user [.«按现状可用提供»],
    express .provider .disclaimer .user [.«明示默示担保含质量性能适用及无侵权»] { required := [.«法律允许»] },
    express .provider .possibility .user [.«声明排除可能不适用»] { required := [.«当地禁止免责»] }]

-- 信息 · 法律允许时，平台声明免于承担信息效力准确可靠质量稳定完整当前性担保
def paragraph_12037 : Clause :=
  clause 12037 "6.2" "090b15ed6cc592cc" [
    express .provider .disclaimer .user [.«信息效力准确可靠质量稳定完整当前性担保»] { required := [.«法律允许»] }]

-- 下载 · 下载或获取材料时，用户承担的责任为下载获取材料风险及自己系统数据损失
def paragraph_12112 : Clause :=
  clause 12112 "6.3" "0fee18bcb954bc4e" [
    express .user .liability .provider [.«下载获取材料风险及自己系统数据损失»] { required := [.«下载或获取材料»] },
    express .parties .effect .provider [.«口头书面建议不增加未明示担保»]]

-- 外部 · 平台可能提供第三方产品服务
def paragraph_12265 : Clause :=
  clause 12265 "6.4" "29c4c5f36ecd7e2d" [
    express .provider .possibility .user [.«提供第三方产品服务»],
    express .provider .disclaimer .user [.«第三方产品服务责任与担保»],
    express .group .disclaimer .user [.«第三方产品服务责任»]]

-- 不可抗 · 超合理控制含设备天灾战争政府第三人疫情等时，平台声明免于承担服务延迟失败中断及合同成立履行问题
def paragraph_12349 : Clause :=
  clause 12349 "6.5" "16045c1087bd533e" [
    express .provider .disclaimer .user [.«服务延迟失败中断及合同成立履行问题»]
      { required := [.«超合理控制含设备天灾战争政府第三人疫情等»] }]

-- 免责 · 下列特殊直接间接惩罚性附带后果等各类损害限法律允许
def paragraph_12620 : Clause :=
  clause 12620 "6.6" "2ebd5d2766cd92f3" [] (reason := "下列特殊直接间接惩罚性附带后果等各类损害限法律允许")

-- 使用 · 法律允许，使用服务或不能使用服务时，平台声明免于承担所列各类损害
def paragraph_12753 : Clause :=
  clause 12753 "6.6.(a)" "7e9ae705d6d6bdb8" [
    express .provider .disclaimer .user [.«所列各类损害»]
      { required := [.«法律允许»],
        alternatives := [.«使用服务», .«不能使用服务»] }] (sources := [12620])

-- 瑕疵 · 法律允许，产品召回或会员或第三方提供商品样本数据服务缺陷时，平台声明免于承担所列各类损害
def paragraph_12770 : Clause :=
  clause 12770 "6.6.(b)" "aa521fae633c18d4" [
    express .provider .disclaimer .user [.«所列各类损害»]
      { required := [.«法律允许»],
        alternatives := [.«产品召回», .«会员或第三方提供商品样本数据服务缺陷»] }] (sources := [12620])

-- 数据 · 法律允许且第三方擅访数据隐私时，平台声明免于承担所列各类损害
def paragraph_12855 : Clause :=
  clause 12855 "6.6.(c)" "2166aee5a3d086c5" [
    express .provider .disclaimer .user [.«所列各类损害»]
      { required := [.«法律允许», .«第三方擅访数据隐私»] }] (sources := [12620])

-- 言行 · 法律允许且用户言行时，平台声明免于承担所列各类损害
def paragraph_12882 : Clause :=
  clause 12882 "6.6.(d)" "59ae927b5092a801" [
    express .provider .disclaimer .user [.«所列各类损害»]
      { required := [.«法律允许», .«用户言行»] }] (sources := [12620])

-- 其他 · 法律允许且其他网站服务相关事含过失时，平台声明免于承担所列各类损害
def paragraph_12902 : Clause :=
  clause 12902 "6.6.(e)" "995be0e1c385025c" [
    express .provider .disclaimer .user [.«所列各类损害»]
      { required := [.«法律允许», .«其他网站服务相关事含过失»] }] (sources := [12620])

-- 上限 · 访问使用索赔时，平台对应的效果为每会员每自然年总责上限港币一百
def paragraph_12935 : Clause :=
  clause 12935 "6.7" "5500ad0637f7859e" [
    express .provider .effect .user [.«每会员每自然年总责上限港币一百»] { required := [.«访问使用索赔»] },
    express .parties .priority .provider [.«尽管前述仍适用年度上限»]
      { required := [.«访问使用索赔»] }
      (takesPriority := ["免费会员协议6.7"]),
    express .user .duty .provider [.«证明实际损害», .«诉因起一年内或适用法较长期限内提出»]
      { required := [.«使用索赔»] }]
    (needs := ["免费会员协议6.7"])

-- 隐私 · 用户被建议查看适用隐私政策
def paragraph_13117 : Clause :=
  clause 13117 "@13117" "74701ea95044b4bc" [
    express .user .advice .provider [.«查看适用隐私政策»]]

-- 平台 · 双方对应的效果为可对应速卖通隐私政策
def paragraph_13159 : Clause :=
  clause 13159 "6.8.(a)" "f0ad9a61bed96943" [
    express .parties .effect .provider [.«可对应速卖通隐私政策»]] (sources := [13117])
    (needs := ["速卖通隐私政策（英文另见）@AAP"])

-- 俄站 · 双方对应的效果为可对应俄站隐私政策
def paragraph_13175 : Clause :=
  clause 13175 "6.8.(b)" "0b1d797d0f150f03" [
    express .parties .effect .provider [.«可对应俄站隐私政策»]] (sources := [13117])
    (needs := ["俄站与天猫俄站隐私政策"])

-- 卖家 · 中国卖家时，双方对应的效果为对应中国卖家隐私政策
def paragraph_13221 : Clause :=
  clause 13221 "6.8.(c)" "b0fd75e86ef130bf" [
    express .parties .effect .provider [.«对应中国卖家隐私政策»]
      { required := [.«中国卖家»] }] (sources := [13117])
    (needs := ["中国卖家隐私政策"])

-- 定义 · 前列各文件合称隐私政策
def paragraph_13244 : Clause :=
  clause 13244 "@13244" "5d70dc93212a550d" [] (sources := [13159, 13175, 13221]) (reason := "前列各文件合称隐私政策")

-- 数据 · 受数据保护法保护时，平台应仅依法使用保存
def paragraph_13256 : Clause :=
  clause 13256 "@13256" "11f44137090b1131" [
    express .provider .duty .user [.«仅依法使用保存»] { required := [.«受数据保护法保护»] }]

-- 权属 · 平台对应的效果为服务系平台所有或合法许可、保留平台关联方许可人所有权知识产权商业秘密及剩余权利
def paragraph_13293 : Clause :=
  clause 13293 "7.1" "737d29ecac4bb9d8" [
    express .provider .effect .user [.«服务系平台所有或合法许可», .«保留平台关联方许可人所有权知识产权商业秘密及剩余权利»]]

-- 标识 · 双方对应的效果为阿里及速卖通标识归集团及关联方
def paragraph_13436 : Clause :=
  clause 13436 "7.2" "e48901528b0087b2" [
    express .parties .effect .provider [.«阿里及速卖通标识归集团及关联方»],
    express .user .ban .provider [.«复制修改使用发布所列标识»] { excluded := [.«获得授权»] }]

-- 完整 · 双方对应的效果为本协议与使用条款共同构成完整约定替代同事项先前口头书面协议
def paragraph_13581 : Clause :=
  clause 13581 "8.1" "31597c4bdaefc8e5" [
    express .parties .effect .provider [.«本协议与使用条款共同构成完整约定替代同事项先前口头书面协议»]]
    (needs := ["使用条款（英文另见）@AAE"])

-- 关系 · 双方对应的效果为独立缔约不成立代理合伙合资雇佣特许
def paragraph_13664 : Clause :=
  clause 13664 "8.2" "7d420dace6e47470" [
    express .parties .effect .provider [.«独立缔约不成立代理合伙合资雇佣特许»]]

-- 分割 · 条款被认定无效违法或不可执行时，双方对应的效果为视为从未订入且不影响其余
def paragraph_13717 : Clause :=
  clause 13717 "8.3" "19ff81fda1fae59e" [
    express .parties .effect .provider [.«视为从未订入且不影响其余»] { required := [.«条款被认定无效违法或不可执行»] },
    express .authority .power .provider [.«按原意尽量修正使交易实现»] { required := [.«条款被认定无效违法或不可执行»] }]

-- 标题 · 双方对应的效果为标题仅参考不界定解释范围
def paragraph_13941 : Clause :=
  clause 13941 "8.4" "25a72b41a87fa3f1" [
    express .parties .effect .provider [.«标题仅参考不界定解释范围»]]

-- 弃权 · 平台对应的效果为未行权或未追究不构成放弃及于后续类似违约
def paragraph_13982 : Clause :=
  clause 13982 "8.5" "4a27d296dccd49a8" [
    express .provider .effect .user [.«未行权或未追究不构成放弃及于后续类似违约»]]

-- 转让 · 平台有权转让全部权利利益义务给任何人
def paragraph_14061 : Clause :=
  clause 14061 "8.6" "56ba005c7ecb0ad7" [
    express .provider .power .user [.«转让全部权利利益义务给任何人»],
    express .user .ban .provider [.«全部或部分转让协议»]]

-- 法院 · 指向2.1但该款只写免费期间，分字面和按1.1主体回读
def paragraph_14157 : Clause :=
  clause 14157 "8.7" "f188b327a00761ef" [
    express .parties .effect .provider [.«中国法及杭州互联网法院专属管辖»]
      { required := [.«按第二条第一款与杭州广告签约»] } (reading := .sameNumber),
    express .parties .effect .provider [.«中国法及杭州互联网法院专属管辖»]
      { required := [.«杭州阿里巴巴广告签约»] } (reading := .crossReference)]

-- 境外 · 阿里新加坡电商签约或速卖通One签约或速卖通美国公司签约或CIS控股签约或韩国控股签约或韩国公司签约时，双方对应的效果为香港法排除冲突规则
def paragraph_14239 : Clause :=
  clause 14239 "8.7@14239" "06bc9a5baaac4ae8" [
    express .parties .effect .provider [.«香港法排除冲突规则»]
      { alternatives := [.«阿里新加坡电商签约», .«速卖通One签约», .«速卖通美国公司签约», .«CIS控股签约», .«韩国控股签约», .«韩国公司签约»] },
    express .parties .duty .provider [.«先友好协商并于书面请求后七天内开始»]
      { required := [.«所列境外主体», .«相关争议含非合同»] },
    express .parties .duty .provider [.«提交HKIAC按通知时规则终局仲裁»]
      { required := [.«所列境外主体», .«协商三十天未解», .«任一方请求并通知对方»],
        excluded := [.«适用法另有规定»] },
    express .parties .effect .provider [.«独任仲裁»] { required := [.«HKIAC受理»] },
    express .parties .effect .provider [.«香港进行英文仲裁»]
      { required := [.«HKIAC受理»],
        excluded := [.«另有约定»] },
    express .parties .effect .provider [.«裁决终局有拘束力»] { required := [.«HKIAC裁决»] },
    express .parties .effect .provider [.«败方负担仲裁费»]
      { required := [.«HKIAC裁决»],
        excluded := [.«裁决另定»] },
    express .parties .permission .provider [.«向有管辖权法院申请执行»]
      { required := [.«HKIAC裁决»] }]
    (needs := ["HKIAC仲裁规则"])

-- 语言 · 英文与其他语言版冲突时，双方适用顺序为英文本优先
def paragraph_14895 : Clause :=
  clause 14895 "8.8" "2f6e119a18544c84" [
    express .parties .priority .provider [.«英文本优先»]
      { required := [.«英文与其他语言版冲突»] }
      (takesPriority := ["免费会员协议英文版"])]
    (needs := ["免费会员协议英文版"])

-- 名称 · CIS控股曾用名指向俄站控股
def paragraph_14932 : Clause :=
  clause 14932 "1" "339e5c679f8c951f" [] (sources := [1118]) (reason := "CIS控股曾用名指向俄站控股")

def agreement : Agreement where
  version := "alibaba-aliexpress-freemembership-cn-6463882d2f1d7184"
  operator := "杭州阿里巴巴广告有限公司及第1.1条列明的地域与推广主体"
  clauses := [
    paragraph_61, paragraph_225, paragraph_551, paragraph_563,
    paragraph_689, paragraph_832, paragraph_989, paragraph_1118,
    paragraph_1352, paragraph_1589, paragraph_1770, paragraph_1798,
    paragraph_1873, paragraph_1905, paragraph_1938, paragraph_1989,
    paragraph_2095, paragraph_2171, paragraph_2247, paragraph_2684,
    paragraph_3033, paragraph_3230, paragraph_3719, paragraph_3763,
    paragraph_3805, paragraph_3846, paragraph_3948, paragraph_3968,
    paragraph_4017, paragraph_4279, paragraph_4313, paragraph_4390,
    paragraph_4429, paragraph_4496, paragraph_4538, paragraph_4608,
    paragraph_4636, paragraph_4703, paragraph_4741, paragraph_4820,
    paragraph_4860, paragraph_4920, paragraph_4991, paragraph_5045,
    paragraph_5171, paragraph_5199, paragraph_5281, paragraph_5299,
    paragraph_5329, paragraph_5507, paragraph_5656, paragraph_5846,
    paragraph_6065, paragraph_6150, paragraph_6180, paragraph_6205,
    paragraph_6265, paragraph_7005, paragraph_7040, paragraph_7114,
    paragraph_7253, paragraph_7491, paragraph_7693, paragraph_7917,
    paragraph_8320, paragraph_9044, paragraph_9170, paragraph_9324,
    paragraph_9411, paragraph_9531, paragraph_9766, paragraph_9924,
    paragraph_10106, paragraph_10398, paragraph_10450, paragraph_10537,
    paragraph_10554, paragraph_10614, paragraph_10634, paragraph_10691,
    paragraph_10737, paragraph_10782, paragraph_10851, paragraph_10925,
    paragraph_11010, paragraph_11033, paragraph_11110, paragraph_11305,
    paragraph_11484, paragraph_11589, paragraph_11642, paragraph_11675,
    paragraph_11710, paragraph_11750, paragraph_11860, paragraph_12037,
    paragraph_12112, paragraph_12265, paragraph_12349, paragraph_12620,
    paragraph_12753, paragraph_12770, paragraph_12855, paragraph_12882,
    paragraph_12902, paragraph_12935, paragraph_13117, paragraph_13159,
    paragraph_13175, paragraph_13221, paragraph_13244, paragraph_13256,
    paragraph_13293, paragraph_13436, paragraph_13581, paragraph_13664,
    paragraph_13717, paragraph_13941, paragraph_13982, paragraph_14061,
    paragraph_14157, paragraph_14239, paragraph_14895, paragraph_14932]

end Lean4Terms.Corporations.Alibaba.AliExpress.CN.FreeMembership.Effective20250401H6463882d
