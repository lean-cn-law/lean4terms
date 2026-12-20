import Lean4Terms.Domains.Terms.Agreement

namespace Lean4Terms.Corporations.Alibaba.AlibabaCom.CN.FreeMembership.Effective20191009H3deef656

open Lean4Terms.Agreements

-- 阅读 · 用户被建议细读尤其免责与法律管辖
def paragraph_2377 : Clause :=
  clause 2377 "@2377" "2d7e0756e24609c8" [
    express .user .advice .provider [.«细读尤其免责与法律管辖»],
    express .parties .effect .provider [.«适用国际站及速卖通含俄站天猫俄站»]]

-- 会员 · 平台对应的效果为依约提供访问使用免费服务权限
def paragraph_2508 : Clause :=
  clause 2508 "1.1" "665e62edfde781c4" [
    express .provider .effect .user [.«依约提供访问使用免费服务权限»]]

-- 平台 · 双方对应的效果为国际站含网页与移动应用及其他门户
def paragraph_2695 : Clause :=
  clause 2695 "1.1.(a)" "9de314259ab1d0c0" [
    express .parties .effect .provider [.«国际站含网页与移动应用及其他门户»]] (sources := [2508])

-- 平台 · 双方对应的效果为包括速卖通网站俄站天猫俄站应用等门户
def paragraph_2807 : Clause :=
  clause 2807 "1.1.(b)" "c5eccbdb56080df0" [
    express .parties .effect .provider [.«包括速卖通网站俄站天猫俄站应用等门户»]] (sources := [2508])

-- 分配 · 下列分配区分业务、网站、来自地与访问地
def paragraph_2978 : Clause :=
  clause 2978 "1.1@2978" "81edf2f284ce13b6" [] (reason := "下列分配区分业务、网站、来自地与访问地")

-- 内地 · 来自中国大陆，排除推广服务或俄等速卖通指定用户时，双方对应的效果为杭州阿里巴巴广告签约
def paragraph_2989 : Clause :=
  clause 2989 "1.1.a" "b789239293c9beef" [
    express .parties .effect .provider [.«杭州阿里巴巴广告签约»]
      { required := [.«来自中国大陆»],
        excluded := [.«推广服务», .«俄等速卖通指定用户»] },
    express .parties .effect .provider [.«阿里香港公司签约»]
      { required := [.«来自中国大陆», .«推广服务»],
        excluded := [.«俄等速卖通指定用户»] }] (sources := [2978])
    (needs := ["国际站使用条款@AIU"])

-- 港澳 · 来自港澳，排除俄等速卖通指定用户时，双方对应的效果为阿里香港公司签约
def paragraph_3145 : Clause :=
  clause 3145 "1.1.b" "e96219db0a2452b6" [
    express .parties .effect .provider [.«阿里香港公司签约»]
      { required := [.«来自港澳»],
        excluded := [.«俄等速卖通指定用户»] }] (sources := [2978])

-- 条件 · 以下两项任一成立适用新加坡分配，仍受后款限制
def paragraph_3200 : Clause :=
  clause 3200 "1.1.c" "ac776ae48ce20b19" [] (sources := [2978]) (reason := "以下两项任一成立适用新加坡分配，仍受后款限制")

-- 来源 · 来自大陆港澳以外，排除俄等速卖通指定用户时，双方对应的效果为阿里新加坡电商签约
def paragraph_3207 : Clause :=
  clause 3207 "1.1.(i)" "d2c558d8e37c8350" [
    express .parties .effect .provider [.«阿里新加坡电商签约»]
      { required := [.«来自大陆港澳以外»],
        excluded := [.«俄等速卖通指定用户»] }] (sources := [3200])

-- 访问 · 从指定法域访问并使用国际站，排除俄等速卖通指定用户时，双方对应的效果为阿里新加坡电商签约
def paragraph_3228 : Clause :=
  clause 3228 "1.1.(ii)" "9ecf2ef8513cfb6d" [
    express .parties .effect .provider [.«阿里新加坡电商签约»]
      { required := [.«从指定法域访问并使用国际站»],
        excluded := [.«俄等速卖通指定用户»] }] (sources := [3200])

-- 地区 · 指定十一地居住或从其访问使用速卖通触发，保留本版公司名称
def paragraph_3342 : Clause :=
  clause 3342 "1.1.d" "04b721d16909c1ea" [
    express .parties .priority .provider [.«速卖通俄罗斯控股签约优先»]
      { required := [.«俄等速卖通指定用户»] }
      (takesPriority := ["免费会员1.1地域例外"]),
    express .parties .effect .provider [.«速卖通俄罗斯控股签约»]
      { required := [.«俄等速卖通指定用户»] }] (sources := [2978])
    (needs := ["免费会员1.1地域例外"])

-- 接受 · 平台可委托关联方部分服务
def paragraph_3575 : Clause :=
  clause 3575 "1.1@3575" "87e7832f6bac534f" [
    express .provider .permission .user [.«委托关联方部分服务»],
    express .user .effect .provider [.«表示接受下列条件»] { required := [.«使用服务»] },
    express .user .ban .provider [.«使用服务»] { required := [.«不接受全部条款»] },
    express .user .effect .provider [.«同意会员使用上架隐私各条款»] { required := [.«完成注册», .«点击同意»] },
    express .parties .effect .provider [.«免费会员协议尚不生效»] { excluded := [.«已激活账户»] },
    express .parties .effect .provider [.«未定义术语沿用使用条款»]] (needs := ["使用条款", "产品上架政策", "隐私政策"])

-- 修订 · 平台有权随时公告修订
def paragraph_3810 : Clause :=
  clause 3810 "1.2" "6f4fa7b8f4c5db15" [
    express .provider .power .user [.«随时公告修订»],
    express .parties .effect .provider [.«修订生效»] { required := [.«公示已满七天», .«达到公示指定日期»] },
    express .user .effect .provider [.«视为接受修订»] { required := [.«已公告修订», .«继续使用»] }]

-- 免费 · 排除依约终止时，平台对应的效果为持续免费提供
def paragraph_3916 : Clause :=
  clause 3916 "2.1" "7f98df0a3fb2abc4" [
    express .provider .effect .user [.«持续免费提供»] { excluded := [.«依约终止»] }]

-- 核心 · 平台有权酌定增改或因计划内外维护暂停核心功能
def paragraph_3944 : Clause :=
  clause 3944 "2.2" "f607977d8787f3f1" [
    express .provider .power .user [.«酌定增改或因计划内外维护暂停核心功能»],
    express .provider .duty .user [.«预先通知会员»] { required := [.«核心功能增改或维护暂停»] }]

-- 主体 · 用户可展示编辑业务基本信息
def paragraph_4017 : Clause :=
  clause 4017 "2.2.a)" "1a8b15c758e44064" [
    express .user .permission .provider [.«展示编辑业务基本信息»]] (sources := [3944])

-- 产品 · 用户可展示编辑至少五种产品描述规格图片
def paragraph_4081 : Clause :=
  clause 4081 "2.2.b)" "7e71560d6a39833d" [
    express .user .permission .provider [.«展示编辑至少五种产品描述规格图片»]] (sources := [3944])

-- 求购 · 用户可无限量公开发布求购产品服务信息
def paragraph_4116 : Clause :=
  clause 4116 "2.2.c)" "ac3974e6ad4eb203" [
    express .user .permission .provider [.«无限量公开发布求购产品服务信息»]] (sources := [3944])

-- 收费 · 平台有权随时无责暂停或终止全部部分免费权益、随时自行决定对服务或功能收费
def paragraph_4171 : Clause :=
  clause 4171 "2.3" "0c7b265f6e944ec7" [
    express .provider .power .user [.«随时无责暂停或终止全部部分免费权益», .«随时自行决定对服务或功能收费»]]

-- 差异 · 平台可能各地区服务范围不同
def paragraph_4262 : Clause :=
  clause 4262 "2.4" "42b22baa8b4c023e" [
    express .provider .possibility .user [.«各地区服务范围不同»],
    express .provider .disclaimer .user [.«保证特定服务或同等功能»]]

-- 核验 · 平台可能以平台或认可第三方核验身份或指定银行账户为交易功能条件
def paragraph_4344 : Clause :=
  clause 4344 "2.5" "ba8cc1dd0164804b" [
    express .provider .possibility .user [.«以平台或认可第三方核验身份或指定银行账户为交易功能条件»]]

-- 凭据 · 注册会员时，平台应发会员号及自选密码
def paragraph_4415 : Clause :=
  clause 4415 "2.6" "b5278761ea2e69cf" [
    express .provider .duty .user [.«发会员号及自选密码»] { required := [.«注册会员»] },
    express .user .duty .provider [.«对凭据保密»],
    express .user .liability .provider [.«凭据下全部活动无论授权与否»],
    express .parties .effect .provider [.«账号与凭据一一对应»],
    express .user .ban .provider [.«分享转让允许他人包括同事使用账户或凭据»],
    express .user .possibility .provider [.«导致平台不可弥补损害»] { required := [.«账户共用»] },
    express .user .liability .provider [.«赔平台全部损失含利润»] { required := [.«账户共用», .«造成损失»] },
    express .user .duty .provider [.«立即通知平台»] { alternatives := [.«账户凭据被擅用», .«其他安全问题»] },
    express .provider .disclaimer .user [.«违反凭据条款相关损害»] { required := [.«违反凭据条款»] }]

-- 调整 · 排除俄等速卖通指定用户时，平台有权不预告临时永久变更升级限制暂停服务功能应用
def paragraph_4841 : Clause :=
  clause 4841 "2.7" "da1a94e610e2d653" [
    express .provider .power .user [.«不预告临时永久变更升级限制暂停服务功能应用»] { excluded := [.«俄等速卖通指定用户»] },
    express .provider .power .user [.«增加功能应用条件»] { excluded := [.«俄等速卖通指定用户»] },
    express .provider .noDuty .user [.«增加功能应用条件»] { excluded := [.«俄等速卖通指定用户»] },
    express .parties .effect .provider [.«各种新增调整受本协议约束»] { excluded := [.«平台另行说明»] },
    express .parties .effect .provider [.«相应主体为速卖通俄罗斯控股»] { required := [.«俄等速卖通指定用户»] }]

-- 故障 · 无法全部部分使用时，用户可能业务受损
def paragraph_5106 : Clause :=
  clause 5106 "2.8" "a68b953160da829b" [
    express .user .possibility .provider [.«业务受损»] { required := [.«无法全部部分使用»] },
    express .provider .disclaimer .user [.«无法使用通信迟误错漏及使用或不能使用引起损失»]]

-- 跨站 · 完成注册且注册时大陆IP，排除早于2013年3月18日注册或邮箱已注册其他阿里站时，平台对应的效果为加发支付宝用户名
def paragraph_5299 : Clause :=
  clause 5299 "2.9" "2221eb1197b64fb9" [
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
def paragraph_5757 : Clause :=
  clause 5757 "2.9.(a)" "18f9bfcb094ea953" [
    express .provider .power .user [.«不预告暂停限制拒绝支付宝用户名及跨站服务»]
      { required := [.«使用服务欺诈»] }] (sources := [5299])

-- 违法 · 违法含侵权及民刑事不法时，平台有权不预告暂停限制拒绝支付宝用户名及跨站服务
def paragraph_5800 : Clause :=
  clause 5800 "2.9.(b)" "b5f8fdbb1fccadf5" [
    express .provider .power .user [.«不预告暂停限制拒绝支付宝用户名及跨站服务»]
      { required := [.«违法含侵权及民刑事不法»] }] (sources := [5299])

-- 责任 · 活动使平台网站或阿里站担责时，平台有权不预告暂停限制拒绝支付宝用户名及跨站服务
def paragraph_5842 : Clause :=
  clause 5842 "2.9.(c)" "e29a6d98046c9fbb" [
    express .provider .power .user [.«不预告暂停限制拒绝支付宝用户名及跨站服务»]
      { required := [.«活动使平台网站或阿里站担责»] }] (sources := [5299])

-- 发布 · 自愿经发布工具提交拟公开信息时，用户对应的效果为视为同意在站公开
def paragraph_5882 : Clause :=
  clause 5882 "2.10" "3e1e1f23e0385dc0" [
    express .user .effect .provider [.«视为同意在站公开»] { required := [.«自愿经发布工具提交拟公开信息»] }]

-- 资料 · 会员提交与持续维护保证
def paragraph_5993 : Clause :=
  clause 5993 "3.1" "e3bb22131d5bb3ce" [] (reason := "会员提交与持续维护保证")

-- 真实 · 用户应按要求提供自身及业务推荐真实准确最新完整资料
def paragraph_6013 : Clause :=
  clause 6013 "3.1.(a)" "133c61e048401e12" [
    express .user .duty .provider [.«按要求提供自身及业务推荐真实准确最新完整资料»]] (sources := [5993])

-- 授权 · 用户应保持资料真实准确最新完整及时并立即修订
def paragraph_6057 : Clause :=
  clause 6057 "3.1.(b)" "fec204a4d0243432" [
    express .user .duty .provider [.«保持资料真实准确最新完整及时并立即修订»],
    express .provider .permission .user [.«依约定目的全球永久免费不可撤销多层再许可展示使用全部资料及行使著作宣传数据库权含未来媒介»]
      { required := [.«法律允许», .«协议目的»] },
    express .provider .duty .user [.«仅依法使用保存»] { required := [.«受数据保护法保护»] }] (sources := [5993])

-- 行为 · 以下为服务与网站使用限制
def paragraph_6258 : Clause :=
  clause 6258 "3.2" "4ee9201497c0768a" [] (reason := "以下为服务与网站使用限制")

-- 交易 · 用户不得欺诈信息要约售或试售假盗禁品及促进违法
def paragraph_6292 : Clause :=
  clause 6292 "3.2.a)" "1168528e2b4cd473" [
    express .user .ban .provider [.«欺诈信息要约售或试售假盗禁品及促进违法»]] (sources := [6258])

-- 骗局 · 用户不得参与欺骗用户或其他非法计划
def paragraph_6364 : Clause :=
  clause 6364 "3.2.b)" "68d3bf2e882e0580" [
    express .user .ban .provider [.«参与欺骗用户或其他非法计划»]] (sources := [6258])

-- 权利 · 用户不得侵害或教唆鼓励侵害知识产权宣传隐私等正当权利
def paragraph_6401 : Clause :=
  clause 6401 "3.2.c)" "d9f468e9cd726d67" [
    express .user .ban .provider [.«侵害或教唆鼓励侵害知识产权宣传隐私等正当权利»]] (sources := [6258])

-- 冒充 · 用户不得冒充歪曲身份或关联
def paragraph_6468 : Clause :=
  clause 6468 "3.2.d)" "a2dacec0c48f9a05" [
    express .user .ban .provider [.«冒充歪曲身份或关联»]] (sources := [6258])

-- 法规 · 用户不得违反出口消费者竞争反歧视广告等适用法
def paragraph_6509 : Clause :=
  clause 6509 "3.2.e)" "a3b78ae4efe4304b" [
    express .user .ban .provider [.«违反出口消费者竞争反歧视广告等适用法»]] (sources := [6258])

-- 诽谤 · 用户不得诽谤违法威胁骚扰
def paragraph_6577 : Clause :=
  clause 6577 "3.2.f)" "70d5e3ce0b3417ba" [
    express .user .ban .provider [.«诽谤违法威胁骚扰»]] (sources := [6258])

-- 淫秽 · 用户不得淫秽色情性推广或有害未成年人内容
def paragraph_6604 : Clause :=
  clause 6604 "3.2.g)" "d6aa0be274d7e0ba" [
    express .user .ban .provider [.«淫秽色情性推广或有害未成年人内容»]] (sources := [6258])

-- 歧视 · 用户不得鼓励种族性别信仰国籍残疾性取向年龄歧视
def paragraph_6672 : Clause :=
  clause 6672 "3.2.h)" "0a24631145a81a04" [
    express .user .ban .provider [.«鼓励种族性别信仰国籍残疾性取向年龄歧视»]] (sources := [6258])

-- 骚扰 · 用户不得未授权广告骚扰侵私鼓励民刑等违法
def paragraph_6709 : Clause :=
  clause 6709 "3.2.i)" "39db1dbb53d3cb76" [
    express .user .ban .provider [.«未授权广告骚扰侵私鼓励民刑等违法»]] (sources := [6258])

-- 名录 · 用户不得试图复制利用或占有平台专有目录数据库清单
def paragraph_6781 : Clause :=
  clause 6781 "3.2.j)" "1689a5c06bb3729f" [
    express .user .ban .provider [.«试图复制利用或占有平台专有目录数据库清单»]] (sources := [6258])

-- 危害 · 用户不得使用破坏干扰截取或侵占软硬件数据和个人信息的病毒装置代码
def paragraph_6819 : Clause :=
  clause 6819 "3.2.k)" "69da21a5371635c0" [
    express .user .ban .provider [.«使用破坏干扰截取或侵占软硬件数据和个人信息的病毒装置代码»]] (sources := [6258])

-- 系统 · 用户不得威胁系统网络安全或试图擅入
def paragraph_6879 : Clause :=
  clause 6879 "3.2.l)" "0260d22bd1f70057" [
    express .user .ban .provider [.«威胁系统网络安全或试图擅入»]] (sources := [6258])

-- 链接 · 用户不得链接或描述违法及协议禁止的商品服务材料
def paragraph_6948 : Clause :=
  clause 6948 "3.2.m)" "503ff872ad370e2b" [
    express .user .ban .provider [.«链接或描述违法及协议禁止的商品服务材料»]] (sources := [6258])

-- 责任 · 用户不得使平台或关联方担责
def paragraph_7002 : Clause :=
  clause 7002 "3.2.n)" "e7df94a460b60016" [
    express .user .ban .provider [.«使平台或关联方担责»]] (sources := [6258])

-- 推荐 · 提供业务推荐人时，用户应取得所需同意批准与豁免
def paragraph_7028 : Clause :=
  clause 7028 "3.3" "6f8e6c984b3e10b7" [
    express .user .duty .provider [.«取得所需同意批准与豁免»] { required := [.«提供业务推荐人»] }]

-- 身份 · 提供业务推荐人时，用户应取得担任推荐人同意
def paragraph_7109 : Clause :=
  clause 7109 "3.3.(a)" "01394c17f3591db2" [
    express .user .duty .provider [.«取得担任推荐人同意»] { required := [.«提供业务推荐人»] }] (sources := [7028])

-- 公布 · 提供业务推荐人时，用户应取得代为发布其联系信息推荐信评论同意
def paragraph_7127 : Clause :=
  clause 7127 "3.3.(b)" "378c2de1ae072c5a" [
    express .user .duty .provider [.«取得代为发布其联系信息推荐信评论同意»]
      { required := [.«提供业务推荐人»] }] (sources := [7028])

-- 核实 · 提供业务推荐人时，用户应保证推荐信评论真实准确及允许第三方核实
def paragraph_7157 : Clause :=
  clause 7157 "3.3.(c)" "4e67c1a0d1136fa6" [
    express .user .duty .provider [.«保证推荐信评论真实准确及允许第三方核实»] { required := [.«提供业务推荐人»] },
    express .external .permission .user [.«无需会员同意联系推荐人»]
      { required := [.«提供业务推荐人»] }] (sources := [7028])

-- 评价 · 用户不得损害评价系统包括小号刷好评和无据差评
def paragraph_7255 : Clause :=
  clause 7255 "3.4" "7382c0bed5cade36" [
    express .user .ban .provider [.«损害评价系统包括小号刷好评和无据差评»]]

-- 监看 · 平台有权主动监看编辑控制
def paragraph_7331 : Clause :=
  clause 7331 "3.5" "e153f8189d026a2a" [
    express .provider .power .user [.«主动监看编辑控制»],
    express .provider .noDuty .user [.«主动监看编辑控制»],
    express .provider .effect .user [.«不背书核验认证会员内容»],
    express .user .liability .provider [.«自负沟通内容责任»],
    express .user .possibility .provider [.«因发布承担法律责任»]]

-- 权利 · 用户应取得第三方许可确保资料不侵权或获许可、保证有权销售分销或要约
def paragraph_7515 : Clause :=
  clause 7515 "3.6" "0ce4a9f404dd2c63" [
    express .user .duty .provider [.«取得第三方许可确保资料不侵权或获许可», .«保证有权销售分销或要约»]]

-- 处分 · 违反三点一至三点六会员保证或合理认为违反三点一至三点六或据投诉合理认为故意或实质不履约或合理认为在线盗卡或用虚假误导信息时，平台有权无补偿免责暂停终止服务及全部权益、拒限当前未来服务
def paragraph_7727 : Clause :=
  clause 7727 "3.7" "e9b8bc84638710c1" [
    express .provider .power .user [.«无补偿免责暂停终止服务及全部权益», .«拒限当前未来服务»]
      { alternatives := [.«违反三点一至三点六会员保证», .«合理认为违反三点一至三点六», .«据投诉合理认为故意或实质不履约», .«合理认为在线盗卡或用虚假误导信息»] },
    express .provider .power .user [.«酌定上架数量限制及时长»],
    express .provider .power .user [.«移除材料»]
      { alternatives := [.«合理认为违法», .«合理认为可能致平台担责», .«合理认为违反协议使用条款», .«平台认为不当»] },
    express .provider .permission .user [.«配合公权私人调查员及受害方调查»] { required := [.«疑似民刑事不当»] },
    express .provider .permission .user [.«披露身份联系账户交易活动»]
      { required := [.«法律政策允许»],
        alternatives := [.«政府监管执法或受害方要求», .«传票或其他法律行动»] },
    express .provider .disclaimer .user [.«披露结果与损失»] { required := [.«依本款披露»] },
    express .user .ban .provider [.«就披露起诉索赔»] { required := [.«依本款披露»] },
    express .provider .power .user [.«酌定暂停终止任何会员账户»] { required := [.«涉本款前述事项»] }]

-- 资料 · 提交发布删除材料引致责任或使用服务引致责任或违背协议或使用条款时，用户应赔偿平台和人员并使免损含全额法律费用
def paragraph_8460 : Clause :=
  clause 8460 "3.8" "1de9ad5366bdce28" [
    express .user .duty .provider [.«赔偿平台和人员并使免损含全额法律费用»]
      { alternatives := [.«提交发布删除材料引致责任», .«使用服务引致责任», .«违背协议或使用条款»] },
    express .provider .disclaimer .user [.«该会员及第三方发布材料»],
    express .user .liability .provider [.«全部材料损害风险»],
    express .provider .power .user [.«自费接管独占抗辩»] { required := [.«会员应赔事项»] },
    express .user .duty .provider [.«配合主张可用抗辩»] { required := [.«平台接管抗辩»] }]

-- 交易 · 平台对应的效果为提供信息交易平台但不代表买卖双方不控制标的
def paragraph_8760 : Clause :=
  clause 8760 "4.1" "e92670e48debb1d2" [
    express .provider .effect .user [.«提供信息交易平台但不代表买卖双方不控制标的»],
    express .provider .power .user [.«限指定会员使用功能»],
    express .provider .disclaimer .user [.«标的质量安全合法可用及履约能力»]]

-- 核实 · 平台对应的效果为核实注册资料但不确认各免费会员身份
def paragraph_8958 : Clause :=
  clause 8958 "4.2" "c2caa7b058b2e9ab" [
    express .provider .effect .user [.«核实注册资料但不确认各免费会员身份»],
    express .provider .effort .user [.«依法合理核实代表身份»] { required := [.«中国大陆卖家开店»] },
    express .user .advice .provider [.«多方评估交易相对人»]]

-- 风险 · 访问或使用时，用户承担的责任为全部交易风险
def paragraph_9176 : Clause :=
  clause 9176 "4.3" "117733c3f6ef80ac" [
    express .user .liability .provider [.«全部交易风险»] { required := [.«访问或使用»] },
    express .parties .effect .provider [.«交易风险含虚假欺诈瑕疵履约费用违约及运输»],
    express .provider .disclaimer .user [.«交易风险相关损失费用及经营中断»] { excluded := [.«依法应担责»] }]

-- 条件 · 参与交易时，用户应自定履行付款退货担保运输保险税费权属许可仓储等并受交易协议附加义务约束
def paragraph_9394 : Clause :=
  clause 9394 "4.4" "6d6e965af15937ff" [
    express .user .duty .otherUser [.«自定履行付款退货担保运输保险税费权属许可仓储等并受交易协议附加义务约束»]
      { required := [.«参与交易»] }]
    (needs := ["交易服务协议3.2"])

-- 资料 · 用户应按合理要求提供交易资料
def paragraph_9540 : Clause :=
  clause 9540 "4.5" "f1cbc84ef1b724b9" [
    express .user .duty .provider [.«按合理要求提供交易资料»],
    express .provider .power .user [.«无责暂停或终止账户»] { required := [.«未提供所需交易资料»] }]

-- 免赔 · 与交易方争议时，用户应免除并赔偿平台及相关人员交易争议相关请求诉讼费用损失
def paragraph_9653 : Clause :=
  clause 9653 "4.6" "5177346eaec9bade" [
    express .user .duty .provider [.«免除并赔偿平台及相关人员交易争议相关请求诉讼费用损失»] { required := [.«与交易方争议»] }]

-- 讨论 · 平台对应的效果为免费提供讨论区鼓励坦诚尊重
def paragraph_9808 : Clause :=
  clause 9808 "5.1" "223aab5ab9ceab11" [
    express .provider .effect .user [.«免费提供讨论区鼓励坦诚尊重»],
    express .user .ban .provider [.«将讨论区用于营销发布商机推广公司简介»]]

-- 发帖 · 排除平台过错时，用户承担的责任为讨论区公私传输全部自发内容责任
def paragraph_9910 : Clause :=
  clause 9910 "5.2" "ae5b7a89ebeb6b7c" [
    express .user .liability .provider [.«讨论区公私传输全部自发内容责任»] { excluded := [.«平台过错»] },
    express .provider .effect .user [.«不控制讨论区内容»] { excluded := [.«法律另有规定»] },
    express .provider .disclaimer .user [.«准确完整质量担保»]]

-- 编辑 · 平台有权不预告删除编辑帖子
def paragraph_10105 : Clause :=
  clause 10105 "5.3" "8a3fd91dcced74d8" [
    express .provider .power .user [.«不预告删除编辑帖子»],
    express .provider .noDuty .user [.«删除编辑帖子»],
    express .provider .power .user [.«监看及限制发言»] { required := [.«会员违约»] },
    express .provider .noDuty .user [.«监看及限制发言»] { required := [.«会员违约»] },
    express .provider .disclaimer .user [.«内容错漏及讨论区使用损失»] { excluded := [.«依法应担责»] },
    express .user .duty .provider [.«评估并承担内容使用全部风险»],
    express .user .possibility .provider [.«接触冒犯内容»]]

-- 禁止 · 下列讨论区限制不影响第三条
def paragraph_10389 : Clause :=
  clause 10389 "5.4" "ce4c52d56c2c526f" [] (reason := "下列讨论区限制不影响第三条")

-- 有害 · 使用讨论区时，用户不得传违法有害威胁辱骂骚扰欺骗诽谤低俗隐私仇恨等内容
def paragraph_10440 : Clause :=
  clause 10440 "5.4.a)" "458c5d7e91acd8d7" [
    express .user .ban .provider [.«传违法有害威胁辱骂骚扰欺骗诽谤低俗隐私仇恨等内容»]
      { required := [.«使用讨论区»] } (ways := [.upload, .post, .transmit])] (sources := [10389])

-- 未成年 · 使用讨论区时，用户不得伤害未成年人
def paragraph_10528 : Clause :=
  clause 10528 "5.4.b)" "150acb196965202a" [
    express .user .ban .provider [.«伤害未成年人»] { required := [.«使用讨论区»] }] (sources := [10389])

-- 身份 · 使用讨论区时，用户不得冒充虚构关联或伪装内容来源
def paragraph_10544 : Clause :=
  clause 10544 "5.4.c)" "e7ba04bc6388b887" [
    express .user .ban .provider [.«冒充虚构关联或伪装内容来源»] { required := [.«使用讨论区»] }] (sources := [10389])

-- 骚扰 · 使用讨论区时，用户不得跟踪骚扰他人
def paragraph_10601 : Clause :=
  clause 10601 "5.4.d)" "975083c16609f9eb" [
    express .user .ban .provider [.«跟踪骚扰他人»] { required := [.«使用讨论区»] }] (sources := [10389])

-- 数据 · 使用讨论区时，用户不得为无关目的使用其他用户数据
def paragraph_10620 : Clause :=
  clause 10620 "5.4.e)" "59fd50f214262c57" [
    express .user .ban .provider [.«为无关目的使用其他用户数据»] { required := [.«使用讨论区»] },
    express .user .ban .provider [.«披露第三方个人数据»]
      { required := [.«使用讨论区»],
        excluded := [.«第三方授权»] }] (sources := [10389])

-- 权限 · 使用讨论区时，用户不得传依法律合同信义关系无权传内容
def paragraph_10678 : Clause :=
  clause 10678 "5.4.f)" "26d270c90b0c6e8c" [
    express .user .ban .provider [.«传依法律合同信义关系无权传内容»]
      { required := [.«使用讨论区»] } (ways := [.upload, .post, .transmit])] (sources := [10389])

-- 侵权 · 使用讨论区时，用户不得传侵害知产等权利内容
def paragraph_10723 : Clause :=
  clause 10723 "5.4.g)" "ab2bab2ee21862f9" [
    express .user .ban .provider [.«传侵害知产等权利内容»]
      { required := [.«使用讨论区»] } (ways := [.upload, .post, .transmit])] (sources := [10389])

-- 招揽 · 使用讨论区时，用户不得传未邀或未授权广告垃圾推广连锁信等
def paragraph_10767 : Clause :=
  clause 10767 "5.4.h)" "18914bb64c6b5dcb" [
    express .user .ban .provider [.«传未邀或未授权广告垃圾推广连锁信等»]
      { required := [.«使用讨论区»] } (ways := [.upload, .post, .transmit])] (sources := [10389])

-- 破坏 · 使用讨论区时，用户不得传病毒等损坏干扰限制功能内容
def paragraph_10835 : Clause :=
  clause 10835 "5.4.i)" "7db39ef614755ff6" [
    express .user .ban .provider [.«传病毒等损坏干扰限制功能内容»]
      { required := [.«使用讨论区»] } (ways := [.upload, .post, .transmit])] (sources := [10389])

-- 投诉 · 使用讨论区时，用户不得传含或提及平台服务投诉内容
def paragraph_10908 : Clause :=
  clause 10908 "5.4.j)" "f46bdd71eb227ddc" [
    express .user .ban .provider [.«传含或提及平台服务投诉内容»]
      { required := [.«使用讨论区»] } (ways := [.upload, .post, .transmit]),
    express .user .duty .provider [.«投向站内客服邮箱»] { required := [.«投诉平台服务»] }] (sources := [10389])

-- 法规 · 使用讨论区时，用户不得违反适用国家或内部法规
def paragraph_10991 : Clause :=
  clause 10991 "5.4.k)" "c5c9b1cdaf9199a2" [
    express .user .ban .provider [.«违反适用国家或内部法规»] { required := [.«使用讨论区»] }] (sources := [10389])

-- 筛查 · 平台对应的效果为不预审
def paragraph_11013 : Clause :=
  clause 11013 "5.5" "d7a50fdf46d060fb" [
    express .provider .effect .user [.«不预审»],
    express .provider .power .user [.«调整修改移除讨论区内容»],
    express .provider .noDuty .user [.«调整修改移除讨论区内容»]]

-- 许可 · 法律允许，上传内容或发布内容或提供用于站内发布时，平台可永久全球免版税不可撤销非独占多层再许可、全部部分使用复制修改改编出版翻译衍生分发表演展示并入其他作品使用当前已知或开发媒介
def paragraph_11083 : Clause :=
  clause 11083 "5.6" "518459b02148992e" [
    express .provider .permission .user [.«永久全球免版税不可撤销非独占多层再许可», .«全部部分使用复制修改改编出版翻译衍生分发表演展示并入其他作品使用当前已知或开发媒介»]
      { required := [.«法律允许»],
        alternatives := [.«上传内容», .«发布内容», .«提供用于站内发布»] },
    express .provider .duty .user [.«仅依法使用保存»] { required := [.«受数据保护法保护»] }]

-- 赔偿 · 第三方索赔涉及讨论区内容使用或违反讨论限制时，用户应赔偿并使平台关联方人员伙伴免直接间接损失含利润商誉商机
def paragraph_11302 : Clause :=
  clause 11302 "5.7" "2b1c5fed0b49e4f0" [
    express .user .duty .provider [.«赔偿并使平台关联方人员伙伴免直接间接损失含利润商誉商机»]
      { required := [.«第三方索赔涉及讨论区内容使用或违反讨论限制»] }]

-- 处置 · 知悉违约，与违约有关或酌认危害公众或平台等权益时，平台有权禁止删除内容
def paragraph_11467 : Clause :=
  clause 11467 "5.8" "a07b6f4229086dea" [
    express .provider .power .user [.«禁止删除内容»]
      { required := [.«知悉违约»],
        alternatives := [.«与违约有关», .«酌认危害公众或平台等权益»] }]

-- 预防 · 平台有权采取必要行动预防违反讨论区规则
def paragraph_11555 : Clause :=
  clause 11555 "5.9" "e6844acf43e8ae36" [
    express .provider .power .user [.«采取必要行动预防违反讨论区规则»]]

-- 警告 · 平台认为轻微违规时，平台有权发警告信
def paragraph_11608 : Clause :=
  clause 11608 "5.9.a)" "303896537fd3eb18" [
    express .provider .power .user [.«发警告信»] { required := [.«平台认为轻微违规»] }] (sources := [11555])

-- 禁入 · 平台认为重大违规时，平台有权禁入讨论区
def paragraph_11640 : Clause :=
  clause 11640 "5.9.b)" "9cd7abc81d3eeb61" [
    express .provider .power .user [.«禁入讨论区»] { required := [.«平台认为重大违规»] }] (sources := [11555])

-- 记录 · 平台应记录所有事件
def paragraph_11673 : Clause :=
  clause 11673 "5.9@11673" "a799e0a157ed3ca2" [
    express .provider .duty .user [.«记录所有事件»],
    express .provider .effect .user [.«平台作最终决定»]] (sources := [11555])

-- 建议 · 双方对应的效果为网站信息仅供参考不构成法律商业意见
def paragraph_11710 : Clause :=
  clause 11710 "5.10" "bd5af4aba0ba5434" [
    express .parties .effect .provider [.«网站信息仅供参考不构成法律商业意见»],
    express .user .duty .provider [.«寻求独立专业意见»]]

-- 现状 · 平台对应的效果为按现状可用提供
def paragraph_11816 : Clause :=
  clause 11816 "6.1" "10fa6dc2cd9e85d2" [
    express .provider .effect .user [.«按现状可用提供»],
    express .provider .disclaimer .user [.«明示默示担保含质量性能适用及无侵权»]
      { required := [.«法律允许»],
        excluded := [.«法律另有要求»] }]

-- 信息 · 法律允许时，平台声明免于承担信息效力准确可靠质量稳定完整当前性担保
def paragraph_11965 : Clause :=
  clause 11965 "6.2" "2cdcad9f66944dba" [
    express .provider .disclaimer .user [.«信息效力准确可靠质量稳定完整当前性担保»] { required := [.«法律允许»] }]

-- 下载 · 下载或获取材料时，用户承担的责任为下载获取材料风险及自己系统数据损失
def paragraph_12039 : Clause :=
  clause 12039 "6.3" "de6a4cbce1390066" [
    express .user .liability .provider [.«下载获取材料风险及自己系统数据损失»] { required := [.«下载或获取材料»] },
    express .parties .effect .provider [.«口头书面建议不增加未明示担保»]]

-- 外部 · 平台可能提供第三方产品服务
def paragraph_12188 : Clause :=
  clause 12188 "6.4" "2df2785208f3da58" [
    express .provider .possibility .user [.«提供第三方产品服务»],
    express .provider .disclaimer .user [.«第三方产品服务责任与担保»],
    express .group .disclaimer .user [.«第三方产品服务责任»]]

-- 不可抗 · 超合理控制含设备天灾战争政府第三人违约等时，平台声明免于承担服务延迟故障或中断
def paragraph_12269 : Clause :=
  clause 12269 "6.5" "75aa378292396c6d" [
    express .provider .disclaimer .user [.«服务延迟故障或中断»] { required := [.«超合理控制含设备天灾战争政府第三人违约等»] }]

-- 免责 · 下列特殊直接间接惩罚性附带后果等各类损害限法律允许
def paragraph_12428 : Clause :=
  clause 12428 "6.6" "57e51b822f0ed81c" [] (reason := "下列特殊直接间接惩罚性附带后果等各类损害限法律允许")

-- 使用 · 法律允许，使用服务或不能使用服务时，平台声明免于承担所列各类损害
def paragraph_12565 : Clause :=
  clause 12565 "6.6.a)" "81b56254fbdc7a1b" [
    express .provider .disclaimer .user [.«所列各类损害»]
      { required := [.«法律允许»],
        alternatives := [.«使用服务», .«不能使用服务»] }] (sources := [12428])

-- 瑕疵 · 法律允许且会员或第三方提供商品样本数据服务缺陷时，平台声明免于承担所列各类损害
def paragraph_12581 : Clause :=
  clause 12581 "6.6.b)" "28df004580cfb4f8" [
    express .provider .disclaimer .user [.«所列各类损害»]
      { required := [.«法律允许», .«会员或第三方提供商品样本数据服务缺陷»] }] (sources := [12428])

-- 数据 · 法律允许且第三方擅访数据隐私时，平台声明免于承担所列各类损害
def paragraph_12631 : Clause :=
  clause 12631 "6.6.c)" "d1fc6ae84f4dc836" [
    express .provider .disclaimer .user [.«所列各类损害»]
      { required := [.«法律允许», .«第三方擅访数据隐私»] }] (sources := [12428])

-- 言行 · 法律允许且用户言行时，平台声明免于承担所列各类损害
def paragraph_12657 : Clause :=
  clause 12657 "6.6.d)" "ed46d48a2409a0ed" [
    express .provider .disclaimer .user [.«所列各类损害»]
      { required := [.«法律允许», .«用户言行»] }] (sources := [12428])

-- 其他 · 法律允许且其他网站服务相关事含过失时，平台声明免于承担所列各类损害
def paragraph_12676 : Clause :=
  clause 12676 "6.6.e)" "0a94f5a4c44ae53b" [
    express .provider .disclaimer .user [.«所列各类损害»]
      { required := [.«法律允许», .«其他网站服务相关事含过失»] }] (sources := [12428])

-- 上限 · 访问使用索赔时，平台对应的效果为每会员每自然年总责上限港币一百
def paragraph_12708 : Clause :=
  clause 12708 "6.7" "7bd8300429ae7664" [
    express .provider .effect .user [.«每会员每自然年总责上限港币一百»] { required := [.«访问使用索赔»] },
    express .parties .priority .provider [.«尽管前述仍适用年度上限»]
      { required := [.«访问使用索赔»] }
      (takesPriority := ["免费会员协议6.7"]),
    express .user .duty .provider [.«证明实际损害», .«诉因起一年内或适用法较长期限内提出»]
      { required := [.«使用索赔»] }]
    (needs := ["免费会员协议6.7"])

-- 隐私 · 用户被建议查看适用隐私政策
def paragraph_12886 : Clause :=
  clause 12886 "@12886" "6021839dff8e8a96" [
    express .user .advice .provider [.«查看适用隐私政策»]]

-- 国际站 · 访问使用国际站时，用户被建议查看国际站隐私政策
def paragraph_12928 : Clause :=
  clause 12928 "a" "9d71f12ba0ebe945" [
    express .user .advice .provider [.«查看国际站隐私政策»]
      { required := [.«访问使用国际站»] }] (sources := [12886])
    (needs := ["阿里巴巴国际站隐私政策"])

-- 速卖通 · 访问使用速卖通时，用户被建议查看速卖通或俄站隐私政策
def paragraph_12978 : Clause :=
  clause 12978 "b" "5d620bbd7a84d0b0" [
    express .user .advice .provider [.«查看速卖通或俄站隐私政策»]
      { required := [.«访问使用速卖通»] }] (sources := [12886])
    (needs := ["速卖通隐私政策", "俄罗斯站隐私政策"])

-- 定义 · 前列各文件合称隐私政策
def paragraph_13041 : Clause :=
  clause 13041 "@13041" "5d70dc93212a550d" [] (sources := [12928, 12978]) (reason := "前列各文件合称隐私政策")

-- 权属 · 平台对应的效果为服务系平台所有或合法许可、保留平台关联方许可人所有权知识产权商业秘密及剩余权利
def paragraph_13060 : Clause :=
  clause 13060 "7.1" "3f90cd50ad71bf00" [
    express .provider .effect .user [.«服务系平台所有或合法许可», .«保留平台关联方许可人所有权知识产权商业秘密及剩余权利»]]

-- 标识 · 双方对应的效果为阿里国际站标识归集团金牌供应商诚信通速卖通归阿里巴巴有限公司及关联方
def paragraph_13197 : Clause :=
  clause 13197 "7.2" "6ab9833c959ea9fb" [
    express .parties .effect .provider [.«阿里国际站标识归集团金牌供应商诚信通速卖通归阿里巴巴有限公司及关联方»],
    express .user .ban .provider [.«复制修改使用发布所列标识»] { excluded := [.«获得授权»] }]

-- 完整 · 双方对应的效果为本协议与使用条款共同构成完整约定替代同事项先前口头书面协议
def paragraph_13431 : Clause :=
  clause 13431 "8.1" "f50ef0bc2e6eeaff" [
    express .parties .effect .provider [.«本协议与使用条款共同构成完整约定替代同事项先前口头书面协议»]] (needs := ["使用条款"])

-- 关系 · 双方对应的效果为独立缔约不成立代理合伙合资雇佣特许
def paragraph_13513 : Clause :=
  clause 13513 "8.2" "f84f6212b2898862" [
    express .parties .effect .provider [.«独立缔约不成立代理合伙合资雇佣特许»]]

-- 分割 · 条款被认定无效或不可执行时，双方对应的效果为删除该项其余继续有效执行
def paragraph_13565 : Clause :=
  clause 13565 "8.3" "fb40ab67500a9fba" [
    express .parties .effect .provider [.«删除该项其余继续有效执行»] { required := [.«条款被认定无效或不可执行»] }]

-- 标题 · 双方对应的效果为标题仅参考不界定解释范围
def paragraph_13616 : Clause :=
  clause 13616 "8.4" "5f47b28e2acb0fd5" [
    express .parties .effect .provider [.«标题仅参考不界定解释范围»]]

-- 弃权 · 平台对应的效果为未行权或未追究不构成放弃及于后续类似违约
def paragraph_13657 : Clause :=
  clause 13657 "8.5" "a7f7e0a591dbf730" [
    express .provider .effect .user [.«未行权或未追究不构成放弃及于后续类似违约»]]

-- 转让 · 平台有权转让全部权利利益义务给任何人
def paragraph_13729 : Clause :=
  clause 13729 "8.6" "d9e4bb1b39168acc" [
    express .provider .power .user [.«转让全部权利利益义务给任何人»],
    express .user .ban .provider [.«全部或部分转让协议»]]

-- 法院 · 杭州阿里巴巴广告签约时，双方对应的效果为中国法和中国法院专属管辖
def paragraph_13823 : Clause :=
  clause 13823 "8.7" "7e471dc4a005e6c2" [
    express .parties .effect .provider [.«中国法和中国法院专属管辖»] { required := [.«杭州阿里巴巴广告签约»] },
    express .parties .effect .provider [.«香港法排除冲突规则»]
      { alternatives := [.«阿里香港公司签约», .«阿里新加坡电商签约»] },
    express .parties .effect .provider [.«香港法院专属管辖»]
      { excluded := [.«适用法另定»],
        alternatives := [.«阿里香港公司签约», .«阿里新加坡电商签约»] },
    express .parties .effect .provider [.«俄罗斯法排除冲突规则»] { required := [.«速卖通俄罗斯控股签约»] },
    express .parties .effect .provider [.«俄罗斯法院专属管辖»]
      { required := [.«速卖通俄罗斯控股签约»],
        excluded := [.«适用法另定»] }]

-- 语言 · 语言版本有分歧时，双方适用顺序为英文规则优先
def paragraph_14170 : Clause :=
  clause 14170 "8.8" "d47895f98e84d10a" [
    express .parties .priority .provider [.«英文规则优先»]
      { required := [.«语言版本有分歧»] }
      (takesPriority := ["免费会员协议8.8"])]
    (needs := ["免费会员协议8.8"])

-- 链接 · 提供英文版本入口，须独立核实文本对应关系
def paragraph_14209 : Clause :=
  clause 14209 "8.8@14209" "5ca36fdbc3cd5ce1" [] (needs := ["英文免费会员协议"]) (reason := "提供英文版本入口，须独立核实文本对应关系")

def agreement : Agreement where
  version := "alibaba-alibabacom-freemembership-cn-3deef6568ee03758"
  operator := "杭州阿里巴巴广告有限公司、Alibaba.com Hong Kong Limited、Alibaba.com Singapore E-Commerce Private Limited 或 AliExpress Russia Holding Private Limited"
  clauses := [
    paragraph_2377, paragraph_2508, paragraph_2695, paragraph_2807,
    paragraph_2978, paragraph_2989, paragraph_3145, paragraph_3200,
    paragraph_3207, paragraph_3228, paragraph_3342, paragraph_3575,
    paragraph_3810, paragraph_3916, paragraph_3944, paragraph_4017,
    paragraph_4081, paragraph_4116, paragraph_4171, paragraph_4262,
    paragraph_4344, paragraph_4415, paragraph_4841, paragraph_5106,
    paragraph_5299, paragraph_5757, paragraph_5800, paragraph_5842,
    paragraph_5882, paragraph_5993, paragraph_6013, paragraph_6057,
    paragraph_6258, paragraph_6292, paragraph_6364, paragraph_6401,
    paragraph_6468, paragraph_6509, paragraph_6577, paragraph_6604,
    paragraph_6672, paragraph_6709, paragraph_6781, paragraph_6819,
    paragraph_6879, paragraph_6948, paragraph_7002, paragraph_7028,
    paragraph_7109, paragraph_7127, paragraph_7157, paragraph_7255,
    paragraph_7331, paragraph_7515, paragraph_7727, paragraph_8460,
    paragraph_8760, paragraph_8958, paragraph_9176, paragraph_9394,
    paragraph_9540, paragraph_9653, paragraph_9808, paragraph_9910,
    paragraph_10105, paragraph_10389, paragraph_10440, paragraph_10528,
    paragraph_10544, paragraph_10601, paragraph_10620, paragraph_10678,
    paragraph_10723, paragraph_10767, paragraph_10835, paragraph_10908,
    paragraph_10991, paragraph_11013, paragraph_11083, paragraph_11302,
    paragraph_11467, paragraph_11555, paragraph_11608, paragraph_11640,
    paragraph_11673, paragraph_11710, paragraph_11816, paragraph_11965,
    paragraph_12039, paragraph_12188, paragraph_12269, paragraph_12428,
    paragraph_12565, paragraph_12581, paragraph_12631, paragraph_12657,
    paragraph_12676, paragraph_12708, paragraph_12886, paragraph_12928,
    paragraph_12978, paragraph_13041, paragraph_13060, paragraph_13197,
    paragraph_13431, paragraph_13513, paragraph_13565, paragraph_13616,
    paragraph_13657, paragraph_13729, paragraph_13823, paragraph_14170,
    paragraph_14209]

end Lean4Terms.Corporations.Alibaba.AlibabaCom.CN.FreeMembership.Effective20191009H3deef656
