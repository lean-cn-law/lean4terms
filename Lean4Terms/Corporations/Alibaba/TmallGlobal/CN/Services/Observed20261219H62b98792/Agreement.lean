import Lean4Terms.Domains.Terms.Agreement

namespace Lean4Terms.Corporations.Alibaba.TmallGlobal.CN.Services.Observed20261219H62b98792

open Lean4Terms.Agreements

-- 中文缔约 · 双方对应的效果为用户与天猫国际经营者签订有合同效力的协议
def paragraph_81 : Clause :=
  clause 81 "@81" "5fe4be68dab687ce" [
    express .parties .effect .provider [.«用户与天猫国际经营者签订有合同效力的协议»]]

-- 英文缔约 · 双方对应的效果为用户与天猫国际经营者签订有合同效力的协议
def paragraph_162 : Clause :=
  clause 162 "@162" "199e1b222b0de644" [
    express .parties .effect .provider [.«用户与天猫国际经营者签订有合同效力的协议»]]

-- 中文构成 · 双方对应的效果为已发及将发规则不可分且与正文同效
def paragraph_378 : Clause :=
  clause 378 "1" "7cb1d574814a97e7" [
    express .parties .effect .provider [.«已发及将发规则不可分且与正文同效»],
    express .parties .effect .provider [.«公司及关联方就网站提供的服务受本协议约束»]
      { excluded := [.«另有明确声明»] }]
    (needs := ["有关规则"])

-- 英文构成 · 双方对应的效果为已发及将发规则不可分且与正文同效
def paragraph_507 : Clause :=
  clause 507 "1@507" "fb8fd3d478ee47cd" [
    express .parties .effect .provider [.«已发及将发规则不可分且与正文同效»],
    express .organization .effect .provider [.«使用网站服务的公司及关联方受协议约束»]
      { excluded := [.«另有明确声明»] }]
    (needs := ["有关规则"])

-- 中文阅读 · 用户应使用前认真阅读全部协议
def paragraph_986 : Clause :=
  clause 986 "2" "ecf481fffec5c922" [
    express .user .duty .provider [.«使用前认真阅读全部协议»],
    express .user .duty .provider [.«向公司咨询»] { required := [.«有疑问»] },
    express .user .effect .provider [.«不论是否详阅均受协议约束»] { required := [.«使用服务»] },
    express .user .ban .provider [.«以未读或未获解答主张无效或撤销»] { required := [.«使用服务»] }]

-- 英文阅读 · 用户应使用前认真阅读全部协议
def paragraph_1126 : Clause :=
  clause 1126 "2@1126" "f74d4102581cabb1" [
    express .user .duty .provider [.«使用前认真阅读全部协议»],
    express .user .duty .provider [.«向公司咨询»] { required := [.«有疑问»] },
    express .user .effect .provider [.«不论是否详阅均受协议约束»] { required := [.«使用服务»] },
    express .user .ban .provider [.«以未读或未获解答主张无效或撤销»] { required := [.«使用服务»] }]

-- 中文接受 · 用户应接受遵守本协议及所有有关规则
def paragraph_1656 : Clause :=
  clause 1656 "3" "473fb9768e3d37fd" [
    express .user .duty .provider [.«接受遵守本协议及所有有关规则»],
    express .user .duty .provider [.«立即停止注册激活或使用»]
      { required := [.«不同意本协议或任一规则»] }]
    (needs := ["有关规则"])

-- 英文接受 · 用户应接受遵守本协议及所有有关规则
def paragraph_1722 : Clause :=
  clause 1722 "3@1722" "71d398a5a0006cca" [
    express .user .duty .provider [.«接受遵守本协议及所有有关规则»],
    express .user .duty .provider [.«立即停止注册激活或使用»]
      { required := [.«不同意本协议或任一规则»] }]
    (needs := ["有关规则"])

-- 中文修订 · 平台有权按需随时制定修改协议或规则
def paragraph_1966 : Clause :=
  clause 1966 "4" "cf42152d054f1e7e" [
    express .provider .power .user [.«按需随时制定修改协议或规则»],
    express .provider .duty .user [.«网站公示变更»] { required := [.«协议或规则变更»] },
    express .provider .effect .user [.«不单独通知»] { required := [.«协议或规则变更»] },
    express .parties .effect .provider [.«公布即自动生效»] { required := [.«网站公布修订»] },
    express .user .duty .provider [.«立即停止使用»] { required := [.«不同意变更»] },
    express .user .effect .provider [.«视为接受修订»] { required := [.«变更后继续使用»] }]

-- 英文修订 · 平台有权按需随时修改协议或规则
def paragraph_2095 : Clause :=
  clause 2095 "4@2095" "a15b8b2706164e41" [
    express .provider .power .user [.«按需随时修改协议或规则»],
    express .provider .duty .user [.«网站公示变更»] { required := [.«协议或规则变更»] },
    express .provider .effect .user [.«不单独通知»] { required := [.«协议或规则变更»] },
    express .parties .effect .provider [.«公布即自动生效»] { required := [.«网站公布修订»] },
    express .user .duty .provider [.«立即停止使用»] { required := [.«不同意变更»] },
    express .user .effect .provider [.«视为接受修订»] { required := [.«变更后继续使用»] }]

-- 中文资格 · 经允许方式实际使用服务时，用户应属年满十八且具完整能力自然人或法人其他组织
def paragraph_2720 : Clause :=
  clause 2720 "@2720" "e05be169639dd5d5" [
    express .user .duty .provider [.«属年满十八且具完整能力自然人或法人其他组织»] { required := [.«经允许方式实际使用服务»] },
    express .user .liability .provider [.«承担一切相关后果»] { excluded := [.«具备主体资格»] },
    express .guardian .liability .provider [.«承担一切相关后果»] { excluded := [.«具备主体资格»] },
    express .provider .power .user [.«注销或永久冻结账户», .«向用户索偿»] { excluded := [.«具备主体资格»] }]

-- 英文资格 · 经允许方式实际使用服务时，用户应属年满十八且具完整能力自然人或法人其他组织
def paragraph_2841 : Clause :=
  clause 2841 "@2841" "41f11d6ecfb07729" [
    express .user .duty .provider [.«属年满十八且具完整能力自然人或法人其他组织»] { required := [.«经允许方式实际使用服务»] },
    express .user .liability .provider [.«承担一切相关后果»] { excluded := [.«具备主体资格»] },
    express .guardian .liability .provider [.«承担一切相关后果»] { excluded := [.«具备主体资格»] },
    express .provider .power .user [.«注销或永久冻结账户», .«向用户索偿»] { excluded := [.«具备主体资格»] }]

-- 中文约束 · 首次进入按提示阅读同意或经其他公司允许的方式实际使用时，用户对应的效果为受协议及全部有关规则约束
def paragraph_3290 : Clause :=
  clause 3290 "a)" "49f3d80576a795ca" [
    express .user .effect .provider [.«受协议及全部有关规则约束»]
      { alternatives := [.«首次进入按提示阅读同意», .«经其他公司允许的方式实际使用»] }]

-- 英文约束 · 首次使用点击提示并阅读同意或经其他公司允许的方式实际使用时，用户对应的效果为受协议及全部有关规则约束
def paragraph_3364 : Clause :=
  clause 3364 "@3364" "ec305bd3905bb249" [
    express .user .effect .provider [.«受协议及全部有关规则约束»]
      { alternatives := [.«首次使用点击提示并阅读同意», .«经其他公司允许的方式实际使用»] }]

-- 中文登录 · 用户可用淘宝或天猫国际同意提供的其他用户名密码登录
def paragraph_3650 : Clause :=
  clause 3650 "b)" "e95f5b71c8a7a57f" [
    express .user .permission .provider [.«用淘宝或天猫国际同意提供的其他用户名密码登录»],
    express .user .permission .provider [.«免重注册以淘宝凭据登录列明阿里网站»],
    express .user .effect .provider [.«同意我的淘宝查看所购及相关信息»]] (needs := ["本项列明阿里网站"])

-- 英文登录 · 用户可用淘宝或天猫国际同意提供的其他用户名密码登录
def paragraph_4047 : Clause :=
  clause 4047 "@4047" "9f00d98aa65c1f05" [
    express .user .permission .provider [.«用淘宝或天猫国际同意提供的其他用户名密码登录»],
    express .user .permission .provider [.«免重注册以淘宝凭据登录列明阿里网站»],
    express .user .effect .provider [.«同意我的淘宝查看所购及相关信息»]] (needs := ["本项列明阿里网站"])

-- 中文转移 · 排除法律规定或司法裁定或符合公司公布条件时，用户不得转让赠与或继承登录名密码
def paragraph_5106 : Clause :=
  clause 5106 "c)" "f201a17b5a00bb50" [
    express .user .ban .provider [.«转让赠与或继承登录名密码»] { excluded := [.«法律规定», .«司法裁定», .«符合公司公布条件»] },
    express .user .duty .provider [.«提交合格文件按公司流程办理»]
      { required := [.«转让赠与或继承登录凭据»] }]
    (needs := ["公司条件及流程"])

-- 英文转移 · 排除法律规定或司法裁定或符合公司公布条件时，用户不得转让赠与或继承登录名密码
def paragraph_5201 : Clause :=
  clause 5201 "@5201" "26111597a3f74480" [
    express .user .ban .provider [.«转让赠与或继承登录名密码»] { excluded := [.«法律规定», .«司法裁定», .«符合公司公布条件»] },
    express .user .duty .provider [.«提交合格文件按公司流程办理»]
      { required := [.«转让赠与或继承登录凭据»] }]
    (needs := ["公司条件及流程"])

-- 中文更新 · 使用服务时，用户应不时更新确保资料真实及时完整准确
def paragraph_5622 : Clause :=
  clause 5622 "a)@5622" "6f5eb52c65fd52ce" [
    express .user .duty .provider [.«不时更新确保资料真实及时完整准确»] { required := [.«使用服务»] },
    express .provider .power .user [.«询问或通知改正», .«直接删资料至中止终止部分或全部服务»]
      { required := [.«合理怀疑错误不实过时或不完整»] },
    express .provider .disclaimer .user [.«资料处理相关责任»] { required := [.«依本项质疑处理资料»] },
    express .user .liability .provider [.«自担直接间接损失及不利后果»] { required := [.«相关处理致损»] }]

-- 英文更新 · 使用服务时，用户应不时更新确保资料真实及时完整准确
def paragraph_5781 : Clause :=
  clause 5781 "@5781" "77fc0bc061dd624b" [
    express .user .duty .provider [.«不时更新确保资料真实及时完整准确»] { required := [.«使用服务»] },
    express .provider .power .user [.«询问或通知改正», .«直接删资料至中止终止部分或全部服务»]
      { required := [.«合理怀疑错误不实过时或不完整»] },
    express .provider .disclaimer .user [.«资料处理相关责任»] { required := [.«依本项质疑处理资料»] },
    express .user .liability .provider [.«自担直接间接损失及不利后果»] { required := [.«相关处理致损»] }]

-- 中文联系 · 用户应准确填写及时更新邮箱电话地址邮编等并维持有效、有变更按要求操作
def paragraph_6437 : Clause :=
  clause 6437 "b)@6437" "286545ed68e94350" [
    express .user .duty .provider [.«准确填写及时更新邮箱电话地址邮编等并维持有效», .«有变更按要求操作»],
    express .user .liability .provider [.«独担因无法联系而增加的费用损失»] { required := [.«所给联系方式无法联系导致»] }]

-- 英文联系 · 用户应准确填写及时更新邮箱电话地址邮编等并维持有效、有变更按要求操作
def paragraph_6603 : Clause :=
  clause 6603 "@6603" "29a22ac68465bdc1" [
    express .user .duty .provider [.«准确填写及时更新邮箱电话地址邮编等并维持有效», .«有变更按要求操作»],
    express .user .liability .provider [.«独担因无法联系而增加的费用损失»] { required := [.«所给联系方式无法联系导致»] }]

-- 中文安全 · 用户应保密登录名密码
def paragraph_7192 : Clause :=
  clause 7192 "@7192" "55e5c7ba2b9dcfce" [
    express .user .duty .provider [.«保密登录名密码»],
    express .user .liability .provider [.«对凭据下一切活动负责含披露发布点击续签购买»] { required := [.«凭据下发生操作»] }]

-- 英文安全 · 用户应保密登录名密码
def paragraph_7289 : Clause :=
  clause 7289 "@7289" "8678a0ffc510ece0" [
    express .user .duty .provider [.«保密登录名密码»],
    express .user .liability .provider [.«对凭据下一切活动负责含披露发布点击续签购买»] { required := [.«凭据下发生操作»] }]

-- 中文报告 · 发现登录名密码被擅用或发现其他违反保密情形时，用户应立即通知公司并授权向阿里网站同步
def paragraph_7641 : Clause :=
  clause 7641 "(a)" "90b5e91d7d0ab596" [
    express .user .duty .provider [.«立即通知公司并授权向阿里网站同步»]
      { alternatives := [.«发现登录名密码被擅用», .«发现其他违反保密情形»] }] (sources := [7192])

-- 英文报告 · 发现登录名密码被擅用或发现其他违反保密情形时，用户应立即通知公司并授权向阿里网站同步
def paragraph_7717 : Clause :=
  clause 7717 "@7717" "50b4afd8334ef8dd" [
    express .user .duty .provider [.«立即通知公司并授权向阿里网站同步»]
      { alternatives := [.«发现登录名密码被擅用», .«发现其他违反保密情形»] }] (sources := [7289])

-- 中文退出 · 用户应每次上网结束正确退出
def paragraph_8009 : Clause :=
  clause 8009 "(b)" "70cce6f450981b93" [
    express .user .duty .provider [.«每次上网结束正确退出»],
    express .provider .disclaimer .user [.«未遵本款造成损失»] { required := [.«未遵本款造成损失»] },
    express .provider .effect .user [.«响应需要合理时间»],
    express .provider .disclaimer .user [.«行动前已经产生的后果»]
      { required := [.«行动前产生后果»] }] (sources := [7192])

-- 英文退出 · 用户应每次上网结束正确退出
def paragraph_8128 : Clause :=
  clause 8128 "@8128" "29e4f0698a18d49f" [
    express .user .duty .provider [.«每次上网结束正确退出»],
    express .provider .disclaimer .user [.«未遵本款造成损失»] { required := [.«未遵本款造成损失»] },
    express .provider .effect .user [.«响应需要合理时间»],
    express .provider .disclaimer .user [.«行动前已经产生的后果»]
      { required := [.«行动前产生后果»] }] (sources := [7289])

-- 中文闲置 · 连续三年未登录天猫国际时，平台可能注销天猫国际登录名
def paragraph_8710 : Clause :=
  clause 8710 "a)@8710" "4a7f397133690253" [
    express .provider .possibility .user [.«注销天猫国际登录名»] { required := [.«连续三年未登录天猫国际»] },
    express .user .effect .provider [.«无法再登录天猫国际且服务终止»] { required := [.«天猫国际登录名实际注销»] }]

-- 英文闲置 · 英文数字和拼写不一致且括号不全，数字读法只作敏感性对照
def paragraph_8761 : Clause :=
  clause 8761 "@8761" "cf51b9a1360ec412" [
    express .provider .possibility .user [.«注销天猫国际登录名»]
      { required := [.«连续三年未登录天猫国际»] } (reading := .wordDuration),
    express .provider .possibility .user [.«注销天猫国际登录名»]
      { required := [.«连续三十年未登录天猫国际»] } (reading := .digitDuration),
    express .user .effect .provider [.«无法再登录天猫国际且服务终止»] { required := [.«天猫国际登录名实际注销»] }]

-- 中文跨站 · 任一阿里网站欺诈或任一阿里网站发布销售假劣侵权品或任一阿里网站侵害权益或任一阿里网站其他违法违规时，相关主体有权在阿里网站范围披露行为
def paragraph_9028 : Clause :=
  clause 9028 "b)@9028" "74d028c0c6cf3047" [
    express .group .power .user [.«在阿里网站范围披露行为»]
      { alternatives := [.«任一阿里网站欺诈», .«任一阿里网站发布销售假劣侵权品», .«任一阿里网站侵害权益», .«任一阿里网站其他违法违规»] },
    express .group .possibility .user [.«注销淘宝登录名»]
      { alternatives := [.«任一阿里网站欺诈», .«任一阿里网站发布销售假劣侵权品», .«任一阿里网站侵害权益», .«任一阿里网站其他违法违规»] },
    express .user .effect .provider [.«无法登录全部阿里网站且相关服务同时终止»]
      { required := [.«因本项实际注销淘宝登录名»] }]
    (needs := ["列明阿里网站及规则"])

-- 英文跨站 · 任一阿里网站欺诈或任一阿里网站发布销售假劣侵权品或任一阿里网站侵害权益或任一阿里网站其他违法违规时，相关主体有权在阿里网站范围披露行为
def paragraph_9158 : Clause :=
  clause 9158 "@9158" "4d14cd7b08365d0b" [
    express .group .power .user [.«在阿里网站范围披露行为»]
      { alternatives := [.«任一阿里网站欺诈», .«任一阿里网站发布销售假劣侵权品», .«任一阿里网站侵害权益», .«任一阿里网站其他违法违规»] },
    express .group .possibility .user [.«注销淘宝登录名»]
      { alternatives := [.«任一阿里网站欺诈», .«任一阿里网站发布销售假劣侵权品», .«任一阿里网站侵害权益», .«任一阿里网站其他违法违规»] },
    express .user .effect .provider [.«无法登录全部阿里网站且相关服务同时终止»]
      { required := [.«因本项实际注销淘宝登录名»] }]
    (needs := ["列明阿里网站及规则"])

-- 中文服务 · 用户可发布交易信息及查询磋商交易、评价其他会员及参加活动、使用其他信息技术服务
def paragraph_9688 : Clause :=
  clause 9688 "1@9688" "c7212accb859c33b" [
    express .user .permission .provider [.«发布交易信息及查询磋商交易», .«评价其他会员及参加活动», .«使用其他信息技术服务»]]

-- 英文服务 · 用户可发布交易信息及查询磋商交易、评价其他会员及参加活动、使用其他信息技术服务
def paragraph_9799 : Clause :=
  clause 9799 "1@9799" "ba96352535f36462" [
    express .user .permission .provider [.«发布交易信息及查询磋商交易», .«评价其他会员及参加活动», .«使用其他信息技术服务»]]

-- 中文调处 · 会员间网站交易争议，本人提交调处或对方提交调处时，平台有权单方判断并作调处决定
def paragraph_10188 : Clause :=
  clause 10188 "2@10188" "b7db208e834a0212" [
    express .provider .power .user [.«单方判断并作调处决定»]
      { required := [.«会员间网站交易争议»],
        alternatives := [.«本人提交调处», .«对方提交调处»] },
    express .user .duty .provider [.«接受公司判断及调处决定»] { required := [.«依本条作出决定»] }]

-- 英文调处 · 会员间网站交易争议，本人提交调处或对方提交调处时，平台有权单方判断并作调处决定
def paragraph_10286 : Clause :=
  clause 10286 "2@10286" "4f0238d8a5200b8f" [
    express .provider .power .user [.«单方判断并作调处决定»]
      { required := [.«会员间网站交易争议»],
        alternatives := [.«本人提交调处», .«对方提交调处»] },
    express .user .duty .provider [.«接受公司判断及调处决定»] { required := [.«依本条作出决定»] }]

-- 中文提供 · 政府部门要求时，平台有权提供必要用户信息及交易记录等
def paragraph_10657 : Clause :=
  clause 10657 "3@10657" "4030934f2540ab6e" [
    express .provider .power .authority [.«提供必要用户信息及交易记录等»] { required := [.«政府部门要求»] },
    express .provider .power .external [.«向权利人提供必要身份信息»] { required := [.«涉嫌侵权», .«初判涉嫌行为存在»] }]

-- 英文提供 · 政府部门要求时，平台有权提供必要用户信息及交易记录等
def paragraph_10780 : Clause :=
  clause 10780 "3@10780" "f773025566bda1d8" [
    express .provider .power .authority [.«提供必要用户信息及交易记录等»] { required := [.«政府部门要求»] },
    express .provider .power .external [.«向权利人提供身份信息»] { required := [.«涉嫌侵权», .«初判涉嫌行为存在»] }]

-- 中文费用 · 使用服务发生费用时，用户承担的责任为独负税费及软硬件服务等其他费用
def paragraph_11384 : Clause :=
  clause 11384 "4@11384" "4f11daf7a45295fd" [
    express .user .liability .provider [.«独负税费及软硬件服务等其他费用»] { required := [.«使用服务发生费用»] }]

-- 英文费用 · 使用服务发生费用时，用户承担的责任为独负税费及软硬件服务等其他费用
def paragraph_11435 : Clause :=
  clause 11435 "4@11435" "4cb95443c334f87e" [
    express .user .liability .provider [.«独负税费及软硬件服务等其他费用»] { required := [.«使用服务发生费用»] }]

-- 中文承诺 · 用户应使用时遵守下列约定
def paragraph_11645 : Clause :=
  clause 11645 "1@11645" "0f911eccf42a4304" [
    express .user .duty .provider [.«使用时遵守下列约定»]]

-- 英文承诺 · 用户应使用时遵守下列约定
def paragraph_11674 : Clause :=
  clause 11674 "1@11674" "3feaa70059fe21a7" [
    express .user .duty .provider [.«使用时遵守下列约定»]]

-- 中文遵守 · 用户应遵守各国相关法令本协议及规则
def paragraph_11790 : Clause :=
  clause 11790 "1.a)" "ba58176604ea0987" [
    express .user .duty .provider [.«遵守各国相关法令本协议及规则»],
    express .user .ban .provider [.«违反公共利益道德或侵害他人»],
    express .user .liability .provider [.«独立承担全部法律责任»] { required := [.«违反上述承诺产生法律后果»] },
    express .user .duty .provider [.«确保公司及关联方免损»]
      { required := [.«违反上述承诺产生法律后果»] }] (sources := [11645])

-- 英文遵守 · 用户应遵守各国相关法令本协议及规则
def paragraph_11930 : Clause :=
  clause 11930 "1@11930" "0958108eba785b40" [
    express .user .duty .provider [.«遵守各国相关法令本协议及规则»],
    express .user .ban .provider [.«违反公共利益道德或侵害他人»],
    express .user .liability .provider [.«独立承担全部法律责任»] { required := [.«违反上述承诺产生法律后果»] },
    express .user .duty .provider [.«确保公司及关联方免损»]
      { required := [.«违反上述承诺产生法律后果»] }] (sources := [11674])

-- 中文诚信 · 与其他会员交易时，用户应诚信交易
def paragraph_12490 : Clause :=
  clause 12490 "1.b)" "c9772f0b27dc8154" [
    express .user .duty .provider [.«诚信交易»] { required := [.«与其他会员交易»] },
    express .user .ban .provider [.«不正当竞争扰乱交易秩序或从事无关活动»]
      { required := [.«与其他会员交易»] }] (sources := [11645])

-- 英文诚信 · 与其他会员交易时，用户应诚信交易
def paragraph_12552 : Clause :=
  clause 12552 "1@12552" "20629220c8cc16d8" [
    express .user .duty .provider [.«诚信交易»] { required := [.«与其他会员交易»] },
    express .user .ban .provider [.«不正当竞争扰乱交易秩序或从事无关活动»]
      { required := [.«与其他会员交易»] }] (sources := [11674])

-- 中文信息 · 排除合法有效政府许可时，用户不得发布禁限售商品或服务信息
def paragraph_12788 : Clause :=
  clause 12788 "1.c)" "eeeb06b45434544a" [
    express .user .ban .provider [.«发布禁限售商品或服务信息»] { excluded := [.«合法有效政府许可»] },
    express .user .ban .provider [.«发布涉嫌侵权或违反公益道德或公司认为不适售信息», .«发布其他涉嫌违法或违反协议规则信息»]] (sources := [11645])

-- 英文信息 · 排除合法有效政府许可时，用户不得发布禁限售商品或服务信息
def paragraph_12935 : Clause :=
  clause 12935 "1@12935" "b1369345f4dca79f" [
    express .user .ban .provider [.«发布禁限售商品或服务信息»] { excluded := [.«合法有效政府许可»] },
    express .user .ban .provider [.«发布涉嫌侵权或违反公益道德或公司认为不适售信息», .«发布其他涉嫌违法或违反协议规则信息»]] (sources := [11674])

-- 中文评价 · 用户不得编造歪曲不当评价、不当制造或提高本人信用、不当制造提高或降低他人信用
def paragraph_13432 : Clause :=
  clause 13432 "1.d)" "4b57b58ebb870725" [
    express .user .ban .provider [.«编造歪曲不当评价», .«不当制造或提高本人信用», .«不当制造提高或降低他人信用»]] (sources := [11645])

-- 英文评价 · 用户不得编造歪曲不当评价、不当制造或提高本人信用、不当制造提高或降低他人信用
def paragraph_13502 : Clause :=
  clause 13502 "1@13502" "450dedb7ddb03dc7" [
    express .user .ban .provider [.«编造歪曲不当评价», .«不当制造或提高本人信用», .«不当制造提高或降低他人信用»]] (sources := [11674])

-- 中文数据 · 用户不得商用网站数据
def paragraph_13750 : Clause :=
  clause 13750 "1.e)" "3100ecec6b28aefe" [
    express .user .ban .provider [.«商用网站数据»],
    express .user .ban .provider [.«复制传播等使用网站展示资料»]
      { excluded := [.«公司事先书面同意»] }] (sources := [11645])

-- 英文数据 · 用户不得商用网站数据
def paragraph_13823 : Clause :=
  clause 13823 "1@13823" "987487cb8362d600" [
    express .user .ban .provider [.«商用网站数据»],
    express .user .ban .provider [.«复制传播等使用网站展示资料»]
      { excluded := [.«公司事先书面同意»] }] (sources := [11674])

-- 中文干扰 · 用户不得以设备软件程序干涉或尝试干涉运行交易活动、对网络设施施加庞大负载
def paragraph_14055 : Clause :=
  clause 14055 "1.f)" "d2c7e2e0c6cb4a4a" [
    express .user .ban .provider [.«以设备软件程序干涉或尝试干涉运行交易活动», .«对网络设施施加庞大负载»]] (sources := [11645])

-- 英文干扰 · 用户不得以设备软件程序干涉或尝试干涉运行交易活动、对网络设施施加庞大负载
def paragraph_14144 : Clause :=
  clause 14144 "1@14144" "a129d2cb5d86306d" [
    express .user .ban .provider [.«以设备软件程序干涉或尝试干涉运行交易活动», .«对网络设施施加庞大负载»]] (sources := [11674])

-- 中文处置 · 后列公司认定、制裁及责任
def paragraph_14482 : Clause :=
  clause 14482 "2@14482" "6d989de630fdcc12" [] (reason := "后列公司认定、制裁及责任")

-- 英文处置 · 后列公司认定、制裁及责任
def paragraph_14492 : Clause :=
  clause 14492 "2@14492" "3f078b4610d13486" [] (reason := "后列公司认定、制裁及责任")

-- 中文单方 · 平台有权单方认定是否违反承诺
def paragraph_14523 : Clause :=
  clause 14523 "2.a)" "d5d733ab0aa29cd4" [
    express .provider .power .user [.«单方认定是否违反承诺»],
    express .provider .power .user [.«按认定适用规则处置或终止服务»] { required := [.«已单方认定违约»] },
    express .provider .noDuty .user [.«事先通知或取得同意»]
      { required := [.«已单方认定违约»] }] (sources := [14482])
    (needs := ["有关规则"])

-- 英文单方 · 平台有权单方认定是否违反承诺
def paragraph_14594 : Clause :=
  clause 14594 "2@14594" "cd5b957040429da3" [
    express .provider .power .user [.«单方认定是否违反承诺»],
    express .provider .power .user [.«按认定适用规则处置或终止服务»] { required := [.«已单方认定违约»] },
    express .provider .noDuty .user [.«事先通知或取得同意»]
      { required := [.«已单方认定违约»] }] (sources := [14492])
    (needs := ["有关规则"])

-- 中文秩序 · 维护交易秩序安全且恶意购买等扰乱交易时，平台有权关闭相应订单等
def paragraph_14864 : Clause :=
  clause 14864 "2.b)" "a7187477877f17be" [
    express .provider .power .user [.«关闭相应订单等»]
      { required := [.«维护交易秩序安全», .«恶意购买等扰乱交易»] }] (sources := [14482])

-- 英文秩序 · 维护交易秩序安全且恶意购买等扰乱交易时，平台有权关闭相应订单等
def paragraph_14931 : Clause :=
  clause 14931 "2@14931" "84f222841698a940" [
    express .provider .power .user [.«关闭相应订单等»]
      { required := [.«维护交易秩序安全», .«恶意购买等扰乱交易»] }] (sources := [14492])

-- 中文公示 · 任一国家生效行政司法文书确认违法侵权或公司认为涉嫌违约或违反规则或公司认为涉嫌违法时，平台有权网站公示涉案行为和已采取措施
def paragraph_15196 : Clause :=
  clause 15196 "2.c)" "19eafd7df04790c5" [
    express .provider .power .user [.«网站公示涉案行为和已采取措施»]
      { alternatives := [.«任一国家生效行政司法文书确认违法侵权», .«公司认为涉嫌违约或违反规则», .«公司认为涉嫌违法»] }] (sources := [14482])

-- 英文公示 · 任一国家生效行政司法文书确认违法侵权或公司认为涉嫌违约或违反规则或公司认为涉嫌违法时，平台有权网站公示涉案行为和已采取措施
def paragraph_15327 : Clause :=
  clause 15327 "2@15327" "084f64831aae2471" [
    express .provider .power .user [.«网站公示涉案行为和已采取措施»]
      { alternatives := [.«任一国家生效行政司法文书确认违法侵权», .«公司认为涉嫌违约或违反规则», .«公司认为涉嫌违法»] }] (sources := [14492])

-- 中文删除 · 所发信息涉嫌违法侵权或违反协议规则时，平台有权不通知删除并按规则处罚
def paragraph_15845 : Clause :=
  clause 15845 "2.d)" "9c18e53443d9e38e" [
    express .provider .power .user [.«不通知删除并按规则处罚»]
      { required := [.«所发信息涉嫌违法侵权或违反协议规则»] }] (sources := [14482])
    (needs := ["有关规则"])

-- 英文删除 · 所发信息涉嫌违法侵权或违反协议规则时，平台有权不通知删除并按规则处罚
def paragraph_15925 : Clause :=
  clause 15925 "2@15925" "900c926cbefe5946" [
    express .provider .power .user [.«不通知删除并按规则处罚»]
      { required := [.«所发信息涉嫌违法侵权或违反协议规则»] }] (sources := [14492])
    (needs := ["有关规则"])

-- 中文证据 · 站内行为或站外已影响平台及用户行为时，平台有权单方定性认定违反协议规则并相应处罚
def paragraph_16328 : Clause :=
  clause 16328 "2.e)" "fb54708269133b89" [
    express .provider .power .user [.«单方定性认定违反协议规则并相应处罚»]
      { alternatives := [.«站内行为», .«站外已影响平台及用户行为»] },
    express .user .duty .provider [.«自存全部行为相关证据»],
    express .user .liability .provider [.«承担不利后果»]
      { required := [.«无法提供充要证据»] }] (sources := [14482])

-- 英文证据 · 站内行为或尚未在站内实施但已影响平台和用户时，平台有权单方定性认定违反协议规则并相应处罚
def paragraph_16466 : Clause :=
  clause 16466 "2@16466" "2f4d4a722d4cdcf8" [
    express .provider .power .user [.«单方定性认定违反协议规则并相应处罚»]
      { alternatives := [.«站内行为», .«尚未在站内实施但已影响平台和用户»] },
    express .user .duty .provider [.«自存全部行为相关证据»],
    express .user .liability .provider [.«承担不利后果»]
      { required := [.«无法提供充分证据»] }] (sources := [14492])

-- 中文损害 · 涉嫌违反承诺致第三方损害时，用户承担的责任为独立承担全部法律责任
def paragraph_16992 : Clause :=
  clause 16992 "2.f)" "8a3ffe64eef97261" [
    express .user .liability .provider [.«独立承担全部法律责任»] { required := [.«涉嫌违反承诺致第三方损害»] },
    express .user .duty .provider [.«确保公司及关联方免损及免增费用»]
      { required := [.«涉嫌违反承诺致第三方损害»] }] (sources := [14482])

-- 英文损害 · 涉嫌违反协议致第三方损害时，用户承担的责任为独立承担全部法律责任
def paragraph_17068 : Clause :=
  clause 17068 "2@17068" "4b9bc18f7fea90dd" [
    express .user .liability .provider [.«独立承担全部法律责任»] { required := [.«涉嫌违反协议致第三方损害»] },
    express .user .duty .provider [.«确保公司及关联方免损及免增费用»]
      { required := [.«涉嫌违反协议致第三方损害»] }] (sources := [14492])

-- 中文赔偿 · 以涉嫌为门槛并保留因果
def paragraph_17321 : Clause :=
  clause 17321 "2.g)" "fab465bc53c26c72" [
    express .user .liability .provider [.«赔偿公司损失或费用含合理律师费»]
      { required := [.«涉嫌违反法律协议或规则», .«因此致公司损失被索赔或受罚»] }] (sources := [14482])

-- 英文赔偿 · 文字要求违反而非只写怀疑
def paragraph_17418 : Clause :=
  clause 17418 "2@17418" "9916ebf51602a5e8" [
    express .user .liability .provider [.«赔偿公司损失或费用含合理律师费»]
      { required := [.«实际违反法律协议或规则», .«因此致公司损失被索赔或受罚»] }] (sources := [14492])

-- 中文授权 · 用户对应的效果为不可撤销授权公司及关联方以下权利
def paragraph_17763 : Clause :=
  clause 17763 "@17763" "526d4f5fc2ea7135" [
    express .user .effect .provider [.«不可撤销授权公司及关联方以下权利»]]

-- 英文授权 · 用户对应的效果为不可撤销授权公司及关联方以下权利
def paragraph_17790 : Clause :=
  clause 17790 "@17790" "40fc0b0b9f7369f6" [
    express .user .effect .provider [.«不可撤销授权公司及关联方以下权利»]]

-- 中文交易 · 公司或获授权或双方同意第三方且用户不可撤销授权时，相关主体有权依协议规则处理全部交易及可能争议
def paragraph_17899 : Clause :=
  clause 17899 "1@17899" "6bdc399c8d182baa" [
    express .group .power .user [.«依协议规则处理全部交易及可能争议»]
      { required := [.«公司或获授权或双方同意第三方», .«用户不可撤销授权»] },
    express .user .duty .provider [.«接受相关判断调处决定»] { required := [.«已作调处决定»] },
    express .user .effect .provider [.«受决定约束»]
      { required := [.«已作调处决定»] }] (sources := [17763])
    (needs := ["有关规则"])

-- 英文交易 · 公司或获授权或双方同意第三方且用户不可撤销授权时，相关主体有权依协议规则处理现实及潜在交易争议
def paragraph_18035 : Clause :=
  clause 18035 "1@18035" "4979fe7d75a4340d" [
    express .group .power .user [.«依协议规则处理现实及潜在交易争议»]
      { required := [.«公司或获授权或双方同意第三方», .«用户不可撤销授权»] },
    express .user .duty .provider [.«接受相关判断调处决定»] { required := [.«已作调处决定»] },
    express .user .effect .provider [.«受决定约束»]
      { required := [.«已作调处决定»] }] (sources := [17790])
    (needs := ["有关规则"])

-- 中文关联 · 向公司或关联方承诺且相关公司确认违反承诺时，平台有权按承诺或协议限制账户含停终服务并公示违约
def paragraph_18544 : Clause :=
  clause 18544 "2@18544" "f0bdea2b33e31b0c" [
    express .provider .power .user [.«按承诺或协议限制账户含停终服务并公示违约»]
      { required := [.«向公司或关联方承诺», .«相关公司确认违反承诺»] },
    express .provider .noDuty .user [.«与用户核实或另取同意»] { required := [.«向公司或关联方承诺», .«相关公司确认违反承诺»] },
    express .provider .disclaimer .user [.«此项限制和公示责任»]
      { required := [.«已依确认采取限制公示»] }] (sources := [17763])

-- 英文关联 · 向公司或关联方承诺且相关公司确认违反承诺时，平台有权按承诺或协议限制账户含停终服务并公示违约
def paragraph_18745 : Clause :=
  clause 18745 "2@18745" "5d423caeb4c61895" [
    express .provider .power .user [.«按承诺或协议限制账户含停终服务并公示违约»]
      { required := [.«向公司或关联方承诺», .«相关公司确认违反承诺»] },
    express .provider .noDuty .user [.«与用户核实或另取同意»] { required := [.«向公司或关联方承诺», .«相关公司确认违反承诺»] },
    express .provider .disclaimer .user [.«此项限制和公示责任»]
      { required := [.«已依确认采取限制公示»] }] (sources := [17790])

-- 中文通知 · 违反本协议或有关规则或违反与公司或关联方其他协议时，平台有权以任何方式通知关联方并要求限制权益、要求将支付账户款项付给指定对象、要求停终服务或公示违约
def paragraph_19521 : Clause :=
  clause 19521 "3@19521" "97ae6ab536f47f6e" [
    express .provider .power .group [.«以任何方式通知关联方并要求限制权益», .«要求将支付账户款项付给指定对象», .«要求停终服务或公示违约»]
      { alternatives := [.«违反本协议或有关规则», .«违反与公司或关联方其他协议»] }] (sources := [17763])

-- 英文通知 · 违反本协议或有关规则或违反与公司或关联方其他协议时，平台有权以任何方式通知关联方并要求限制权益、要求用户经支付账户向指定人付款、要求停终服务或公示违约
def paragraph_19672 : Clause :=
  clause 19672 "3@19672" "3ff222f196e47bdd" [
    express .provider .power .group [.«以任何方式通知关联方并要求限制权益», .«要求用户经支付账户向指定人付款», .«要求停终服务或公示违约»]
      { alternatives := [.«违反本协议或有关规则», .«违反与公司或关联方其他协议»] }] (sources := [17790])

-- 中文数据 · 用户提供数据信息时，相关主体可获独家全球永久免费使用许可且可多层再授权
def paragraph_20209 : Clause :=
  clause 20209 "4@20209" "790023b2525c5558" [
    express .group .permission .user [.«获独家全球永久免费使用许可且可多层再授权»] { required := [.«用户提供数据信息»] },
    express .group .permission .user [.«使用复制修订改写发布翻译分发执行展示或制作衍生作品», .«通过现有未来媒介技术纳入其他作品»]
      { required := [.«全部或部分注册交易展示等资料数据»] }] (sources := [17763])

-- 英文数据 · 用户提供数据信息时，相关主体可获独家全球永久免费使用许可且可再授权
def paragraph_20414 : Clause :=
  clause 20414 "4@20414" "c7c4782c502bbf6b" [
    express .group .permission .user [.«获独家全球永久免费使用许可且可再授权»] { required := [.«用户提供数据信息»] },
    express .group .permission .user [.«使用复制修订编辑发布翻译分发执行展示或制作衍生作品», .«通过现有未来媒介技术纳入其他作品»]
      { required := [.«全部或部分注册交易展示等资料数据»] }] (sources := [17790])

-- 中文互通 · 对方为提供其他服务的阿里网站或组织时，平台可向其他服务提供者传递注册激活或使用期间提供形成信息、从其他服务提供者获取注册激活或使用期间提供形成信息
def paragraph_21105 : Clause :=
  clause 21105 "5" "2eda3a9a638b36a5" [
    express .provider .permission .user [.«向其他服务提供者传递注册激活或使用期间提供形成信息», .«从其他服务提供者获取注册激活或使用期间提供形成信息»]
      { required := [.«对方为提供其他服务的阿里网站或组织»] },
    express .user .ban .provider [.«据此追究集团公司关联方及阿里网站责任»]
      { required := [.«本项跨服务资料传递»] }] (sources := [17763])

-- 英文互通 · 对方为提供其他服务的阿里网站或组织时，平台可向其他服务提供者传递注册激活或使用期间提供形成信息、从其他服务提供者获取注册激活或使用期间提供形成信息
def paragraph_21276 : Clause :=
  clause 21276 "5@21276" "d4b8f316b7e12974" [
    express .provider .permission .user [.«向其他服务提供者传递注册激活或使用期间提供形成信息», .«从其他服务提供者获取注册激活或使用期间提供形成信息»]
      { required := [.«对方为提供其他服务的阿里网站或组织»] },
    express .user .ban .provider [.«据此追究集团公司关联方及阿里网站责任»]
      { required := [.«本项跨服务资料传递»] }] (sources := [17790])

-- 中文现状 · 平台应按现状可得提供服务
def paragraph_22026 : Clause :=
  clause 22026 "1@22026" "7cdaec15b67ecdad" [
    express .provider .duty .user [.«按现状可得提供服务»],
    express .provider .disclaimer .user [.«对适用无误持续准确可靠等明默保证», .«技术信息有效正确可靠质量稳定完整及时等承诺»]]

-- 英文现状 · 平台应按现状可得提供服务
def paragraph_22174 : Clause :=
  clause 22174 "1@22174" "19a3af49c7e01193" [
    express .provider .duty .user [.«按现状可得提供服务»],
    express .provider .disclaimer .user [.«对适用无误持续准确可靠等明默保证», .«技术信息有效正确可靠质量稳定完整及时等承诺»]]

-- 中文场所 · 平台对应的效果为仅提供场所且用户发布信息可有瑕疵、无法控制质量安全合法性与真实性准确性及当事人履约能力
def paragraph_22782 : Clause :=
  clause 22782 "2@22782" "77002d1c03053390" [
    express .provider .effect .user [.«仅提供场所且用户发布信息可有瑕疵», .«无法控制质量安全合法性与真实性准确性及当事人履约能力»],
    express .user .duty .provider [.«谨慎判断真实性合法性有效性»],
    express .user .liability .provider [.«自担相关责任损失»]]

-- 英文场所 · 平台对应的效果为仅提供场所且用户发布信息可有瑕疵、无法控制质量安全合法性与真实性准确性及当事人履约能力
def paragraph_22997 : Clause :=
  clause 22997 "2@22997" "6891843cc27d7afa" [
    express .provider .effect .user [.«仅提供场所且用户发布信息可有瑕疵», .«无法控制质量安全合法性与真实性准确性及当事人履约能力»],
    express .user .duty .provider [.«谨慎判断真实性合法性有效性»],
    express .user .liability .provider [.«自担相关责任损失»]]

-- 中文预审 · 排除法规明确要求预审时，平台无须事先审查所有数据商品服务交易等相关事项
def paragraph_23849 : Clause :=
  clause 23849 "3@23849" "b9ee42ccc3d8e6fe" [
    express .provider .noDuty .user [.«事先审查所有数据商品服务交易等相关事项»] { excluded := [.«法规明确要求预审»] }]

-- 英文预审 · 排除法规明确要求预审时，平台无须事先审查所有数据商品服务交易等相关事项
def paragraph_23967 : Clause :=
  clause 23967 "3@23967" "bf9d7d84f43de406" [
    express .provider .noDuty .user [.«事先审查所有数据商品服务交易等相关事项»] { excluded := [.«法规明确要求预审»] }]

-- 中文预审 · 合理认为特定会员及具体交易可能重大违法违约时，平台有权事先审查数据商品服务交易等相关事项
def paragraph_24394 : Clause :=
  clause 24394 "3.a)" "e7bc2d2b47e38382" [
    express .provider .power .user [.«事先审查数据商品服务交易等相关事项»]
      { required := [.«合理认为特定会员及具体交易可能重大违法违约»] }] (sources := [23849])

-- 英文预审 · 合理认为特定会员可能重大违法违约或合理认为特定交易可能重大违法违约时，平台有权事先审查数据商品服务交易等相关事项
def paragraph_24433 : Clause :=
  clause 24433 "3@24433" "723d298fc7ef91a2" [
    express .provider .power .user [.«事先审查数据商品服务交易等相关事项»]
      { alternatives := [.«合理认为特定会员可能重大违法违约», .«合理认为特定交易可能重大违法违约»] }] (sources := [23967])

-- 中文预审 · 合理认为站内行为涉嫌违法不当时，平台有权事先审查数据商品服务交易等相关事项
def paragraph_24605 : Clause :=
  clause 24605 "3.b)" "8d5dc64864f3075c" [
    express .provider .power .user [.«事先审查数据商品服务交易等相关事项»]
      { required := [.«合理认为站内行为涉嫌违法不当»] }] (sources := [23849])

-- 英文预审 · 合理认为站内行为涉嫌违法不当时，平台有权事先审查数据商品服务交易等相关事项
def paragraph_24639 : Clause :=
  clause 24639 "3@24639" "a10ed674a4acd5b9" [
    express .provider .power .user [.«事先审查数据商品服务交易等相关事项»]
      { required := [.«合理认为站内行为涉嫌违法不当»] }] (sources := [23967])

-- 中文决定 · 公司或获授权或双方同意第三方且用户不可撤销授权且会员间网站交易争议时，相关主体有权受理并单方判定事实规则、调整订单状态或指令支付机构向一方或双方支付全部或部分争议款
def paragraph_24771 : Clause :=
  clause 24771 "4@24771" "a27fcabd1225f366" [
    express .group .power .user [.«受理并单方判定事实规则», .«调整订单状态或指令支付机构向一方或双方支付全部或部分争议款»]
      { required := [.«公司或获授权或双方同意第三方», .«用户不可撤销授权», .«会员间网站交易争议»] },
    express .user .effect .provider [.«受决定约束»] { required := [.«已作调处决定»] },
    express .provider .power .user [.«直接动用支付账户款项执行»] { required := [.«调处决定已作出且未在限期内执行»] },
    express .provider .noDuty .user [.«直接动用支付账户款项执行»]
      { required := [.«调处决定已作出且未在限期内执行»] }]
    (needs := ["有关规则"])

-- 英文决定 · 公司或获授权或双方同意第三方且用户不可撤销授权且会员间网站交易争议时，相关主体有权受理并独立依事实规则裁断、调整订单状态或请求支付机构向一方或双方支付全部或部分争议款
def paragraph_24965 : Clause :=
  clause 24965 "4@24965" "2b240b1417e9aa77" [
    express .group .power .user [.«受理并独立依事实规则裁断», .«调整订单状态或请求支付机构向一方或双方支付全部或部分争议款»]
      { required := [.«公司或获授权或双方同意第三方», .«用户不可撤销授权», .«会员间网站交易争议»] },
    express .user .effect .provider [.«受决定约束»] { required := [.«已作调处决定»] },
    express .provider .power .user [.«直接动用支付账户款项执行»] { required := [.«调处决定已作出且未在限期内执行»] },
    express .provider .noDuty .user [.«直接动用支付账户款项执行»]
      { required := [.«调处决定已作出且未在限期内执行»] }]
    (needs := ["有关规则"])

-- 中文调处 · 相关主体对应的效果为调处主体非司法机构按普通人标准辨证
def paragraph_25789 : Clause :=
  clause 25789 "4@25789" "67043941d3467bad" [
    express .group .effect .user [.«调处主体非司法机构按普通人标准辨证»],
    express .group .disclaimer .user [.«保证调处如愿及结论责任»] { required := [.«获授权进行调处»] },
    express .user .duty .external [.«自行向受益人索偿»] { required := [.«因调处受损»] }]

-- 英文调处 · 相关主体对应的效果为调处主体非司法机构按普通人标准辨证
def paragraph_25944 : Clause :=
  clause 25944 "4@25944" "87e19bfa5f36af3e" [
    express .group .effect .user [.«调处主体非司法机构按普通人标准辨证»],
    express .group .disclaimer .user [.«保证调处如愿及结论责任»] { required := [.«获授权进行调处»] },
    express .user .duty .external [.«自行向受益人索偿»] { required := [.«因调处受损»] }]

-- 中文免责 · 以下列损失原因为限，覆盖利润商誉使用数据及无形损失，不以告知为前置
def paragraph_26610 : Clause :=
  clause 26610 "5@26610" "b5dc38a66ce47c28" [] (reason := "以下列损失原因为限，覆盖利润商誉使用数据及无形损失，不以告知为前置")

-- 英文免责 · 以下列损失原因为限，覆盖利润商誉使用数据及无形损失，不以告知为前置
def paragraph_26705 : Clause :=
  clause 26705 "5@26705" "f167a546ff58f35c" [] (reason := "以下列损失原因为限，覆盖利润商誉使用数据及无形损失，不以告知为前置")

-- 中文使用 · 使用或无法使用服务致损时，平台声明免于承担赔偿有形无形损失
def paragraph_27059 : Clause :=
  clause 27059 "5.a)" "28e11c9138753232" [
    express .provider .disclaimer .user [.«赔偿有形无形损失»]
      { required := [.«使用或无法使用服务致损»] }] (sources := [26610])

-- 英文使用 · 使用或无法使用服务致损时，平台声明免于承担赔偿有形无形损失
def paragraph_27073 : Clause :=
  clause 27073 "5@27073" "36025fbcdeb95d55" [
    express .provider .disclaimer .user [.«赔偿有形无形损失»]
      { required := [.«使用或无法使用服务致损»] }] (sources := [26705])

-- 中文盗用 · 第三方未获批用账户或改资料致损时，平台声明免于承担赔偿有形无形损失
def paragraph_27116 : Clause :=
  clause 27116 "5.b)" "e540d04743015148" [
    express .provider .disclaimer .user [.«赔偿有形无形损失»]
      { required := [.«第三方未获批用账户或改资料致损»] }] (sources := [26610])

-- 英文盗用 · 第三方未获批用账户或改资料致损时，平台声明免于承担赔偿有形无形损失
def paragraph_27142 : Clause :=
  clause 27142 "5@27142" "458237a92d89dd3e" [
    express .provider .disclaimer .user [.«赔偿有形无形损失»]
      { required := [.«第三方未获批用账户或改资料致损»] }] (sources := [26705])

-- 中文交易 · 服务中购买获取商品样品数据信息交易或替代行为致费用损失时，平台声明免于承担赔偿有形无形损失
def paragraph_27218 : Clause :=
  clause 27218 "5.c)" "f3898106ed5cb9c7" [
    express .provider .disclaimer .user [.«赔偿有形无形损失»]
      { required := [.«服务中购买获取商品样品数据信息交易或替代行为致费用损失»] }] (sources := [26610])

-- 英文交易 · 服务中购买获取商品样品数据信息交易或其他行为致费用损失时，平台声明免于承担赔偿有形无形损失
def paragraph_27266 : Clause :=
  clause 27266 "5@27266" "2532d333d4a4fb08" [
    express .provider .disclaimer .user [.«赔偿有形无形损失»]
      { required := [.«服务中购买获取商品样品数据信息交易或其他行为致费用损失»] }] (sources := [26705])

-- 中文误解 · 误解服务致损时，平台声明免于承担赔偿有形无形损失
def paragraph_27418 : Clause :=
  clause 27418 "5.d)" "945d8b4325807e4f" [
    express .provider .disclaimer .user [.«赔偿有形无形损失»]
      { required := [.«误解服务致损»] }] (sources := [26610])

-- 英文误解 · 误解服务致损时，平台声明免于承担赔偿有形无形损失
def paragraph_27430 : Clause :=
  clause 27430 "5@27430" "9363cd28dddd488c" [
    express .provider .disclaimer .user [.«赔偿有形无形损失»]
      { required := [.«误解服务致损»] }] (sources := [26705])

-- 中文其他 · 非公司原因所致服务相关其他损失时，平台声明免于承担赔偿有形无形损失
def paragraph_27462 : Clause :=
  clause 27462 "5.e)" "0e5f54eee8eace8c" [
    express .provider .disclaimer .user [.«赔偿有形无形损失»]
      { required := [.«非公司原因所致服务相关其他损失»] }] (sources := [26610])

-- 英文其他 · 非公司原因所致服务相关其他损失时，平台声明免于承担赔偿有形无形损失
def paragraph_27490 : Clause :=
  clause 27490 "5@27490" "2927437927eab0bb" [
    express .provider .disclaimer .user [.«赔偿有形无形损失»]
      { required := [.«非公司原因所致服务相关其他损失»] }] (sources := [26705])

-- 中文延误 · 正常维护连接系统或电力故障所致或罢工劳资争议动乱生产不足灾害战争所致或政府行为司法行政命令所致或第三方不作为所致时，平台声明免于承担无法服务或延误责任
def paragraph_27587 : Clause :=
  clause 27587 "6" "ca3b7e8959d9e653" [
    express .provider .disclaimer .user [.«无法服务或延误责任»]
      { alternatives := [.«正常维护连接系统或电力故障所致», .«罢工劳资争议动乱生产不足灾害战争所致», .«政府行为司法行政命令所致», .«第三方不作为所致»] }]

-- 英文延误 · 正常维护连接系统或电力故障所致或罢工劳资争议动乱生产不足灾害战争所致或政府行为司法行政命令所致或第三方作为所致时，平台声明免于承担无法服务或延误责任
def paragraph_27735 : Clause :=
  clause 27735 "6@27735" "e78f9d70cefddc7c" [
    express .provider .disclaimer .user [.«无法服务或延误责任»]
      { alternatives := [.«正常维护连接系统或电力故障所致», .«罢工劳资争议动乱生产不足灾害战争所致», .«政府行为司法行政命令所致», .«第三方作为所致»] }]

-- 中文停服 · 平台有权任意事由不预告停终部分或全部服务、暂冻或永久注销站内权限
def paragraph_28287 : Clause :=
  clause 28287 "1@28287" "f070441f507831e2" [
    express .provider .power .user [.«任意事由不预告停终部分或全部服务», .«暂冻或永久注销站内权限»],
    express .provider .disclaimer .userOrThird [.«停服冻结对用户第三方责任»] { required := [.«依此项停服冻结»] }]

-- 英文停服 · 平台有权任意事由不预告停终部分或全部服务、暂冻或永久注销站内权限
def paragraph_28381 : Clause :=
  clause 28381 "1@28381" "13e6497302d84569" [
    express .provider .power .user [.«任意事由不预告停终部分或全部服务», .«暂冻或永久注销站内权限»],
    express .provider .disclaimer .userOrThird [.«停服冻结对用户第三方责任»] { required := [.«依此项停服冻结»] }]

-- 中文解约 · 后列直接解约及永久冻结网站权限的权力事由
def paragraph_28719 : Clause :=
  clause 28719 "2@28719" "92de6bf5e25af4cf" [] (reason := "后列直接解约及永久冻结网站权限的权力事由")

-- 英文解约 · 后列直接解约及永久冻结网站权限的权力事由
def paragraph_28768 : Clause :=
  clause 28768 "2@28768" "6da975fe1a964d46" [] (reason := "后列直接解约及永久冻结网站权限的权力事由")

-- 中文重入 · 公司终止服务且涉嫌直接间接或冒名重新注册使用时，平台有权直接解约及永久冻结网站权限
def paragraph_28947 : Clause :=
  clause 28947 "2.a)@28947" "784ced3d737b221c" [
    express .provider .power .user [.«直接解约及永久冻结网站权限»]
      { required := [.«公司终止服务», .«涉嫌直接间接或冒名重新注册使用»] }] (sources := [28719])

-- 英文重入 · 公司终止服务且涉嫌直接间接或冒名重新注册使用时，平台有权直接解约及永久冻结网站权限
def paragraph_28988 : Clause :=
  clause 28988 "2@28988" "4ce7f16c2319dcfd" [
    express .provider .power .user [.«直接解约及永久冻结网站权限»]
      { required := [.«公司终止服务», .«涉嫌直接间接或冒名重新注册使用»] }] (sources := [28768])

-- 中文邮箱 · 邮箱不存在或无法收信且无其他联系方式时，平台有权直接解约及永久冻结网站权限
def paragraph_29168 : Clause :=
  clause 29168 "2.b)@29168" "254c3d7131cdd779" [
    express .provider .power .user [.«直接解约及永久冻结网站权限»] { required := [.«邮箱不存在或无法收信», .«无其他联系方式»] },
    express .provider .power .user [.«直接解约及永久冻结网站权限»]
      { required := [.«其他方式已通知更改邮箱», .«三工作日内未换有效邮箱»] }] (sources := [28719])

-- 英文邮箱 · 邮箱不存在或无法收信且无其他联系方式时，平台有权直接解约及永久冻结网站权限
def paragraph_29259 : Clause :=
  clause 29259 "2@29259" "5fe992731979d017" [
    express .provider .power .user [.«直接解约及永久冻结网站权限»] { required := [.«邮箱不存在或无法收信», .«无其他联系方式»] },
    express .provider .power .user [.«直接解约及永久冻结网站权限»]
      { required := [.«其他方式已通知更改邮箱», .«三工作日内未换有效邮箱»] }] (sources := [28768])

-- 中文资料 · 主要用户信息不实不准不及时或不完整时，平台有权直接解约及永久冻结网站权限
def paragraph_29589 : Clause :=
  clause 29589 "2.c)@29589" "607988d263ab7e90" [
    express .provider .power .user [.«直接解约及永久冻结网站权限»]
      { required := [.«主要用户信息不实不准不及时或不完整»] }] (sources := [28719])

-- 英文资料 · 主要用户信息不实不准不及时或不完整时，平台有权直接解约及永久冻结网站权限
def paragraph_29623 : Clause :=
  clause 29623 "2@29623" "0e387ad15f4311f0" [
    express .provider .power .user [.«直接解约及永久冻结网站权限»]
      { required := [.«主要用户信息不实不准不及时或不完整»] }] (sources := [28768])

-- 中文拒绝 · 本协议或有关规则变更且明示并通知不接受修改时，平台有权直接解约及永久冻结网站权限
def paragraph_29710 : Clause :=
  clause 29710 "2.d)@29710" "2cb6f6f040af6b1c" [
    express .provider .power .user [.«直接解约及永久冻结网站权限»]
      { required := [.«本协议或有关规则变更», .«明示并通知不接受修改»] }] (sources := [28719])

-- 英文拒绝 · 本协议或有关规则变更且明示并通知不接受修改时，平台有权直接解约及永久冻结网站权限
def paragraph_29754 : Clause :=
  clause 29754 "2@29754" "c573af373a83a309" [
    express .provider .power .user [.«直接解约及永久冻结网站权限»]
      { required := [.«本协议或有关规则变更», .«明示并通知不接受修改»] }] (sources := [28768])

-- 中文其他 · 公司认为应终止任何服务的其他情形时，平台有权直接解约及永久冻结网站权限
def paragraph_29941 : Clause :=
  clause 29941 "2.e)@29941" "d7e251a56939354f" [
    express .provider .power .user [.«直接解约及永久冻结网站权限»]
      { required := [.«公司认为应终止任何服务的其他情形»] }] (sources := [28719])

-- 英文其他 · 公司认为应终止任何服务的其他情形时，平台有权直接解约及永久冻结网站权限
def paragraph_29963 : Clause :=
  clause 29963 "2@29963" "c8cfcfb7108082d4" [
    express .provider .power .user [.«直接解约及永久冻结网站权限»]
      { required := [.«公司认为应终止任何服务的其他情形»] }] (sources := [28768])

-- 中文保留 · 账户已终止或天猫国际站内权限已永久冻结时，平台无须为用户保留或披露账户信息、向用户或第三方转发未读或未发过信息
def paragraph_30053 : Clause :=
  clause 30053 "3@30053" "4189ff16745b7a93" [
    express .provider .noDuty .user [.«为用户保留或披露账户信息», .«向用户或第三方转发未读或未发过信息»]
      { alternatives := [.«账户已终止», .«天猫国际站内权限已永久冻结»] }]

-- 英文保留 · 账户已终止或天猫国际站内权限已永久冻结时，平台无须为用户保留或披露账户信息、向用户或第三方转发未读或已发送信息
def paragraph_30141 : Clause :=
  clause 30141 "3@30141" "d1e3eddebe57eef7" [
    express .provider .noDuty .user [.«为用户保留或披露账户信息», .«向用户或第三方转发未读或已发送信息»]
      { alternatives := [.«账户已终止», .«天猫国际站内权限已永久冻结»] }]

-- 中文存续 · 下列权利以双方合同关系已经终止为前提
def paragraph_30467 : Clause :=
  clause 30467 "4@30467" "8ae4383fddf62380" [] (reason := "下列权利以双方合同关系已经终止为前提")

-- 英文存续 · 下列权利以双方合同关系已经终止为前提
def paragraph_30497 : Clause :=
  clause 30497 "4@30497" "f0a4522f12000270" [] (reason := "下列权利以双方合同关系已经终止为前提")

-- 中文留存 · 双方合同关系已终止时，平台有权继续保存用户信息及使用期间全部交易信息
def paragraph_30633 : Clause :=
  clause 30633 "4.a)" "1d88c576de85f812" [
    express .provider .power .user [.«继续保存用户信息及使用期间全部交易信息»]
      { required := [.«双方合同关系已终止»] }] (sources := [30467])

-- 英文留存 · 双方合同关系已终止时，平台有权继续保存用户信息及使用期间全部交易信息
def paragraph_30663 : Clause :=
  clause 30663 "4@30663" "817966f279fff489" [
    express .provider .power .user [.«继续保存用户信息及使用期间全部交易信息»]
      { required := [.«双方合同关系已终止»] }] (sources := [30497])

-- 中文追究 · 双方合同关系已终止且使用期间违法或违反本协议及规则时，平台有权依本协议继续主张权利
def paragraph_30768 : Clause :=
  clause 30768 "4.b)" "33a0aaa15d474cbe" [
    express .provider .power .user [.«依本协议继续主张权利»]
      { required := [.«双方合同关系已终止», .«使用期间违法或违反本协议及规则»] }] (sources := [30467])

-- 英文追究 · 双方合同关系已终止且使用期间违法或违反本协议及规则时，平台有权依本协议继续主张权利
def paragraph_30820 : Clause :=
  clause 30820 "4@30820" "ca20cc6be4f7a788" [
    express .provider .power .user [.«依本协议继续主张权利»]
      { required := [.«双方合同关系已终止», .«使用期间违法或违反本协议及规则»] }] (sources := [30497])

-- 中文在途 · 公司已停终服务且按下列方式处理此前交易时，用户应独力处理争议并确保公司及关联方不负损失费用
def paragraph_31030 : Clause :=
  clause 31030 "5@31030" "7c0f2552410d3b64" [
    express .user .duty .provider [.«独力处理争议并确保公司及关联方不负损失费用»]
      { required := [.«公司已停终服务», .«按下列方式处理此前交易»] },
    express .user .liability .provider [.«自担争议损失或新增费用»]
      { required := [.«公司已停终服务», .«按下列方式处理此前交易»] }]

-- 英文在途 · 公司已停终服务且按下列方式处理此前交易时，用户应独力处理争议并确保公司及关联方不负损失费用
def paragraph_31141 : Clause :=
  clause 31141 "5@31141" "63b8dabcbf8c82fc" [
    express .user .duty .provider [.«独力处理争议并确保公司及关联方不负损失费用»]
      { required := [.«公司已停终服务», .«按下列方式处理此前交易»] },
    express .user .liability .provider [.«自担争议损失或新增费用»]
      { required := [.«公司已停终服务», .«按下列方式处理此前交易»] }]

-- 中文上架 · 公司停终服务且此前已上传且尚未交易时，平台有权同时删除物品信息
def paragraph_31605 : Clause :=
  clause 31605 "5.a)@31605" "5646dbecf4823338" [
    express .provider .power .user [.«同时删除物品信息»]
      { required := [.«公司停终服务», .«此前已上传», .«尚未交易»] }] (sources := [31030])

-- 英文上架 · 公司停终服务且此前已上传且尚未交易时，平台有权同时删除物品信息
def paragraph_31667 : Clause :=
  clause 31667 "5@31667" "05265bfb9c1a59e3" [
    express .provider .power .user [.«同时删除物品信息»]
      { required := [.«公司停终服务», .«此前已上传», .«尚未交易»] }] (sources := [31141])

-- 中文未履行 · 公司停终服务且此前与会员订立买卖合同且尚未实际履行时，平台有权删除买卖合同及物品信息
def paragraph_31967 : Clause :=
  clause 31967 "5.b)@31967" "09c8cd053d1a8be3" [
    express .provider .power .user [.«删除买卖合同及物品信息»]
      { required := [.«公司停终服务», .«此前与会员订立买卖合同», .«尚未实际履行»] }] (sources := [31030])

-- 英文未履行 · 公司停终服务且此前与会员订立买卖合同且尚未实际履行时，平台有权删除买卖合同及物品信息
def paragraph_32031 : Clause :=
  clause 32031 "5@32031" "7fa7fc25552ee7af" [
    express .provider .power .user [.«删除买卖合同及物品信息»]
      { required := [.«公司停终服务», .«此前与会员订立买卖合同», .«尚未实际履行»] }] (sources := [31141])

-- 中文部分 · 公司停终服务且此前与会员订立买卖合同且已部分履行时，平台可不删除该项交易
def paragraph_32332 : Clause :=
  clause 32332 "5.c)@32332" "a366a6c687dee917" [
    express .provider .permission .user [.«不删除该项交易»]
      { required := [.«公司停终服务», .«此前与会员订立买卖合同», .«已部分履行»] },
    express .provider .power .otherUser [.«同时通知交易对方»]
      { required := [.«公司停终服务», .«此前与会员订立买卖合同», .«已部分履行»] }] (sources := [31030])

-- 英文部分 · 公司停终服务且此前与会员订立买卖合同且已部分履行时，平台可不删除该项交易
def paragraph_32410 : Clause :=
  clause 32410 "5@32410" "8e6c86b6c050ab84" [
    express .provider .permission .user [.«不删除该项交易»]
      { required := [.«公司停终服务», .«此前与会员订立买卖合同», .«已部分履行»] },
    express .provider .power .otherUser [.«同时通知交易对方»]
      { required := [.«公司停终服务», .«此前与会员订立买卖合同», .«已部分履行»] }] (sources := [31141])

-- 中文隐私 · 平台应在站内公布隐私政策
def paragraph_32786 : Clause :=
  clause 32786 "@32786" "a12eadb1884b7d5e" [
    express .provider .duty .user [.«在站内公布隐私政策»],
    express .provider .power .user [.«不时修订隐私政策»],
    express .parties .effect .provider [.«隐私政策为协议有效组成»]] (needs := ["天猫国际隐私权政策"])

-- 英文隐私 · 平台应在站内公布隐私政策
def paragraph_32828 : Clause :=
  clause 32828 "@32828" "bf94a9a4f314bb64" [
    express .provider .duty .user [.«在站内公布隐私政策»],
    express .provider .power .user [.«不时修订隐私政策»],
    express .parties .effect .provider [.«隐私政策为协议有效组成»]] (needs := ["天猫国际隐私权政策"])

-- 中文仲裁 · 双方对应的效果为效力解释变更执行与争议按香港法且排除冲突规则
def paragraph_33056 : Clause :=
  clause 33056 "1@33056" "dcc081f59889bce5" [
    express .parties .effect .provider [.«效力解释变更执行与争议按香港法且排除冲突规则»],
    express .parties .duty .provider [.«依递交通知时有效的香港国际仲裁中心机构规则在香港仲裁», .«采用三名仲裁员及英语»]
      { required := [.«本协议所涉争议纠纷索赔含效力违约终止»] }]
    (needs := ["提交通知时的香港国际仲裁中心机构规则"])

-- 英文仲裁 · 双方对应的效果为效力解释变更执行与争议按香港法且排除冲突规则
def paragraph_33205 : Clause :=
  clause 33205 "1@33205" "cb297a1aea872f1a" [
    express .parties .effect .provider [.«效力解释变更执行与争议按香港法且排除冲突规则»],
    express .parties .duty .provider [.«依递交通知时有效的香港国际仲裁中心机构规则在香港仲裁», .«采用三名仲裁员及英语»]
      { required := [.«本协议所涉争议纠纷索赔含效力违约终止»] }]
    (needs := ["提交通知时的香港国际仲裁中心机构规则"])

-- 中文语言 · 本协议中英文有歧义时，平台适用顺序为以用户协议中文版为准
def paragraph_33875 : Clause :=
  clause 33875 "1@33875" "b0dfc3f18c58101c" [
    express .provider .priority .user [.«以用户协议中文版为准»]
      { required := [.«本协议中英文有歧义»] }
      (takesPriority := ["本协议英文版"])]
    (needs := ["本协议英文版"])

-- 英文语言 · 本协议中英文有歧义时，平台适用顺序为以用户协议中文版为准
def paragraph_33898 : Clause :=
  clause 33898 "1@33898" "74f2a784149de0bd" [
    express .provider .priority .user [.«以用户协议中文版为准»]
      { required := [.«本协议中英文有歧义»] }
      (takesPriority := ["本协议英文版"])]
    (needs := ["本协议英文版"])

def agreement : Agreement where
  version := "alibaba-tmallglobal-services-cn-62b987928ac79f26"
  operator := "Taobao China Holding Limited（用户协议页首拼写）"
  clauses := [
    paragraph_81, paragraph_162, paragraph_378, paragraph_507,
    paragraph_986, paragraph_1126, paragraph_1656, paragraph_1722,
    paragraph_1966, paragraph_2095, paragraph_2720, paragraph_2841,
    paragraph_3290, paragraph_3364, paragraph_3650, paragraph_4047,
    paragraph_5106, paragraph_5201, paragraph_5622, paragraph_5781,
    paragraph_6437, paragraph_6603, paragraph_7192, paragraph_7289,
    paragraph_7641, paragraph_7717, paragraph_8009, paragraph_8128,
    paragraph_8710, paragraph_8761, paragraph_9028, paragraph_9158,
    paragraph_9688, paragraph_9799, paragraph_10188, paragraph_10286,
    paragraph_10657, paragraph_10780, paragraph_11384, paragraph_11435,
    paragraph_11645, paragraph_11674, paragraph_11790, paragraph_11930,
    paragraph_12490, paragraph_12552, paragraph_12788, paragraph_12935,
    paragraph_13432, paragraph_13502, paragraph_13750, paragraph_13823,
    paragraph_14055, paragraph_14144, paragraph_14482, paragraph_14492,
    paragraph_14523, paragraph_14594, paragraph_14864, paragraph_14931,
    paragraph_15196, paragraph_15327, paragraph_15845, paragraph_15925,
    paragraph_16328, paragraph_16466, paragraph_16992, paragraph_17068,
    paragraph_17321, paragraph_17418, paragraph_17763, paragraph_17790,
    paragraph_17899, paragraph_18035, paragraph_18544, paragraph_18745,
    paragraph_19521, paragraph_19672, paragraph_20209, paragraph_20414,
    paragraph_21105, paragraph_21276, paragraph_22026, paragraph_22174,
    paragraph_22782, paragraph_22997, paragraph_23849, paragraph_23967,
    paragraph_24394, paragraph_24433, paragraph_24605, paragraph_24639,
    paragraph_24771, paragraph_24965, paragraph_25789, paragraph_25944,
    paragraph_26610, paragraph_26705, paragraph_27059, paragraph_27073,
    paragraph_27116, paragraph_27142, paragraph_27218, paragraph_27266,
    paragraph_27418, paragraph_27430, paragraph_27462, paragraph_27490,
    paragraph_27587, paragraph_27735, paragraph_28287, paragraph_28381,
    paragraph_28719, paragraph_28768, paragraph_28947, paragraph_28988,
    paragraph_29168, paragraph_29259, paragraph_29589, paragraph_29623,
    paragraph_29710, paragraph_29754, paragraph_29941, paragraph_29963,
    paragraph_30053, paragraph_30141, paragraph_30467, paragraph_30497,
    paragraph_30633, paragraph_30663, paragraph_30768, paragraph_30820,
    paragraph_31030, paragraph_31141, paragraph_31605, paragraph_31667,
    paragraph_31967, paragraph_32031, paragraph_32332, paragraph_32410,
    paragraph_32786, paragraph_32828, paragraph_33056, paragraph_33205,
    paragraph_33875, paragraph_33898]

end Lean4Terms.Corporations.Alibaba.TmallGlobal.CN.Services.Observed20261219H62b98792
