import Lean4Terms.Domains.Terms.Agreement

namespace Lean4Terms.Corporations.Alibaba.AliExpress.US.FreeMembership.Effective20260926H3cb35ac3

open Lean4Terms.Agreements

-- 阅读 · 用户被建议注意权利救济责任限制诉讼准据法管辖
def paragraph_185 : Clause :=
  clause 185 "@185" "89b8f8e6ffafd941" [
    express .user .advice .provider [.«注意权利救济责任限制诉讼准据法管辖»]]

-- 范围 · 双方对应的效果为免费会员涵盖速卖通网站子域俄站天猫俄站移动应用等门户
def paragraph_688 : Clause :=
  clause 688 "1.1" "f6b5a6ed86f4fc2b" [
    express .parties .effect .provider [.«免费会员涵盖速卖通网站子域俄站天猫俄站移动应用等门户»]]

-- 相对方 · 下列分配按来源、身份、居住及访问条件
def paragraph_1611 : Clause :=
  clause 1611 "1.1@1611" "d71ea024cd8e2c85" [] (reason := "下列分配按来源、身份、居住及访问条件")

-- 大陆 · 来自中国大陆，排除推广服务或俄等指定地区用户时，双方对应的效果为杭州阿里巴巴广告签约
def paragraph_1650 : Clause :=
  clause 1650 "1.1.(a)" "03dd0ee68f2a7016" [
    express .parties .effect .provider [.«杭州阿里巴巴广告签约»]
      { required := [.«来自中国大陆»],
        excluded := [.«推广服务», .«俄等指定地区用户»] },
    express .parties .effect .provider [.«阿里新加坡电商签约»]
      { required := [.«来自中国大陆», .«推广服务»],
        excluded := [.«俄等指定地区用户»] }] (sources := [1611])
    (needs := ["使用条款@AAE"])

-- 美国 · 来自美国，排除俄等指定地区用户，买方或访客时，双方对应的效果为速卖通One签约
def paragraph_1947 : Clause :=
  clause 1947 "1.1.(b)" "c43cf58541745c1e" [
    express .parties .effect .provider [.«速卖通One签约»]
      { required := [.«来自美国»],
        excluded := [.«俄等指定地区用户»],
        alternatives := [.«买方», .«访客»] },
    express .parties .effect .provider [.«速卖通美国公司签约»]
      { required := [.«来自美国», .«卖方»],
        excluded := [.«俄等指定地区用户»] }] (sources := [1611])

-- 韩国 · 在韩国居住或访问使用，排除俄等指定地区用户时，双方对应的效果为韩国控股与韩国公司签约
def paragraph_2213 : Clause :=
  clause 2213 "1.1.(c)" "bcc2e4d7ef23a9a7" [
    express .parties .effect .provider [.«韩国控股与韩国公司签约»]
      { required := [.«在韩国居住或访问使用»],
        excluded := [.«俄等指定地区用户»] }] (sources := [1611])

-- 其他 · 本项指向自身的定义标号与后项不一致
def paragraph_2483 : Clause :=
  clause 2483 "1.1.(d)" "1ea93b3b39ac267a" [
    express .parties .effect .provider [.«阿里新加坡电商签约»]
      { required := [.«其他地区»],
        excluded := [.«来自中国大陆», .«来自美国», .«来自韩国», .«俄等指定地区用户»] }] (sources := [1611])

-- 地域 · 俄等指定地区用户时，双方适用顺序为CIS控股签约优先
def paragraph_2767 : Clause :=
  clause 2767 "1.1.(e)" "9e1e1707ec89444c" [
    express .parties .priority .provider [.«CIS控股签约优先»]
      { required := [.«俄等指定地区用户»] }
      (takesPriority := ["免费会员1.1地域例外"]),
    express .parties .effect .provider [.«CIS控股签约»]
      { required := [.«俄等指定地区用户»] }] (sources := [1611])
    (needs := ["免费会员1.1地域例外"])

-- 委托 · 平台可委托关联方部分服务
def paragraph_3298 : Clause :=
  clause 3298 "1.1@3298" "400d2fcfd8ec8251" [
    express .provider .permission .user [.«委托关联方部分服务»]]

-- 使用 · 使用服务时，用户对应的效果为表示接受下列条件
def paragraph_3467 : Clause :=
  clause 3467 "1.1@3467" "72a1339ebe207925" [
    express .user .effect .provider [.«表示接受下列条件»] { required := [.«使用服务»] }]

-- 拒绝 · 不接受全部条款时，用户不得使用服务
def paragraph_3554 : Clause :=
  clause 3554 "1.1@3554" "599a23e49ac90c13" [
    express .user .ban .provider [.«使用服务»] { required := [.«不接受全部条款»] }]

-- 注册 · 完成注册时，用户对应的效果为同意会员使用上架隐私各条款
def paragraph_3639 : Clause :=
  clause 3639 "1.1@3639" "221e9556dc3d2797" [
    express .user .effect .provider [.«同意会员使用上架隐私各条款»]
      { required := [.«完成注册»] }]
    (needs := ["使用条款@AAE", "产品上架政策", "隐私政策@AAP"])

-- 激活 · 排除已激活账户时，双方对应的效果为免费会员协议尚不生效
def paragraph_3945 : Clause :=
  clause 3945 "1.1@3945" "a6b76f1afcc5b419" [
    express .parties .effect .provider [.«免费会员协议尚不生效»] { excluded := [.«已激活账户»] }]

-- 定义 · 双方对应的效果为未定义术语沿用使用条款
def paragraph_4061 : Clause :=
  clause 4061 "1.1@4061" "bed7015d2c156143" [
    express .parties .effect .provider [.«未定义术语沿用使用条款»]] (needs := ["使用条款@AAE"])

-- 更新 · 平台有权随时公告修订
def paragraph_4166 : Clause :=
  clause 4166 "1.2" "1c1c76c9417514ff" [
    express .provider .power .user [.«随时公告修订»],
    express .parties .effect .provider [.«公布即生效»] { required := [.«已公告修订»], excluded := [.«另列日期»] },
    express .parties .effect .provider [.«按标明日期生效»] { required := [.«已公告修订», .«另列日期»] },
    express .user .effect .provider [.«视为接受修订»] { required := [.«已公告修订», .«继续使用»] },
    express .user .duty .provider [.«定期查看更新»],
    express .provider .noDuty .user [.«公告外主动通知»]]

-- 免费 · 排除依约终止时，平台对应的效果为不定期免费提供
def paragraph_4820 : Clause :=
  clause 4820 "2.1" "02b1d4e255a2d86a" [
    express .provider .effect .user [.«不定期免费提供»] { excluded := [.«依约终止»] }]

-- 核心 · 平台有权酌定增改或因计划内外维护暂停核心功能
def paragraph_4966 : Clause :=
  clause 4966 "2.2" "9f06dbce64c03120" [
    express .provider .power .user [.«酌定增改或因计划内外维护暂停核心功能»],
    express .provider .duty .user [.«通知会员»] { required := [.«核心功能增改或维护暂停»] }]

-- 主体 · 用户可展示编辑业务基本信息
def paragraph_5226 : Clause :=
  clause 5226 "2.2.(a)" "0b8682b8b7845fcd" [
    express .user .permission .provider [.«展示编辑业务基本信息»]] (sources := [4966])

-- 产品 · 用户可展示编辑产品描述规格图片
def paragraph_5325 : Clause :=
  clause 5325 "2.2.(b)" "b7422eda8036adee" [
    express .user .permission .provider [.«展示编辑产品描述规格图片»]] (sources := [4966])

-- 求购 · 用户可公开发布求购产品服务信息
def paragraph_5436 : Clause :=
  clause 5436 "2.2.(c)" "2916edc7e85405a8" [
    express .user .permission .provider [.«公开发布求购产品服务信息»]] (sources := [4966])

-- 收费 · 平台有权随时无责暂停或终止全部部分免费权益、随时自行决定对服务或功能收费
def paragraph_5595 : Clause :=
  clause 5595 "2.3" "f8f6a915013c771b" [
    express .provider .power .user [.«随时无责暂停或终止全部部分免费权益», .«随时自行决定对服务或功能收费»]]

-- 差异 · 平台可能各地区服务范围不同
def paragraph_5978 : Clause :=
  clause 5978 "2.4" "0459541184533158" [
    express .provider .possibility .user [.«各地区服务范围不同»],
    express .provider .disclaimer .user [.«保证特定服务或同等功能»]]

-- 核验 · 平台可能以平台或认可第三方核验身份或指定银行账户为交易功能条件
def paragraph_6235 : Clause :=
  clause 6235 "2.5" "318fece6598e39f7" [
    express .provider .possibility .user [.«以平台或认可第三方核验身份或指定银行账户为交易功能条件»]]

-- 凭据 · 注册会员时，平台应发会员号及自选密码
def paragraph_6485 : Clause :=
  clause 6485 "2.6" "513759b5c6977d21" [
    express .provider .duty .user [.«发会员号及自选密码»] { required := [.«注册会员»] }]

-- 保密 · 用户应对凭据保密
def paragraph_6672 : Clause :=
  clause 6672 "2.6@6672" "cbf3364d1bed7735" [
    express .user .duty .provider [.«对凭据保密»],
    express .user .liability .provider [.«凭据下全部活动无论授权与否»]] (sources := [6485])

-- 共享 · 双方对应的效果为账号与凭据一一对应
def paragraph_6912 : Clause :=
  clause 6912 "2.6@6912" "731f2d4baa9730fc" [
    express .parties .effect .provider [.«账号与凭据一一对应»],
    express .user .ban .provider [.«分享转让允许他人包括同事使用账户或凭据»]] (sources := [6485])

-- 共用 · 账户共用时，用户可能导致平台不可弥补损害
def paragraph_7169 : Clause :=
  clause 7169 "2.6@7169" "cb894d1d3205c18b" [
    express .user .possibility .provider [.«导致平台不可弥补损害»]
      { required := [.«账户共用»] }] (sources := [6485])

-- 赔偿 · 账户共用且造成损失时，用户承担的责任为赔平台全部损失含利润
def paragraph_7397 : Clause :=
  clause 7397 "2.6@7397" "4a9464bb57ef3fd9" [
    express .user .liability .provider [.«赔平台全部损失含利润»]
      { required := [.«账户共用», .«造成损失»] }] (sources := [6485])

-- 通知 · 账户凭据被擅用或其他安全问题时，用户应立即通知平台
def paragraph_7589 : Clause :=
  clause 7589 "2.6@7589" "72037217f34240c5" [
    express .user .duty .provider [.«立即通知平台»]
      { alternatives := [.«账户凭据被擅用», .«其他安全问题»] }] (sources := [6485])

-- 免责 · 违反凭据条款时，平台声明免于承担违反凭据条款相关损害
def paragraph_7751 : Clause :=
  clause 7751 "2.6@7751" "9d1171787a6fd6b3" [
    express .provider .disclaimer .user [.«违反凭据条款相关损害»]
      { required := [.«违反凭据条款»] }] (sources := [6485])

-- 调整 · 排除俄等指定地区用户或韩国用户时，平台有权不预告临时永久变更升级限制暂停服务功能应用
def paragraph_7908 : Clause :=
  clause 7908 "2.7" "85165eec978452a0" [
    express .provider .power .user [.«不预告临时永久变更升级限制暂停服务功能应用»]
      { excluded := [.«俄等指定地区用户», .«韩国用户»] }]

-- 新增 · 排除俄等指定地区用户或韩国用户时，平台有权增加功能应用条件
def paragraph_8205 : Clause :=
  clause 8205 "2.7@8205" "ee879fbbd98996ce" [
    express .provider .power .user [.«增加功能应用条件»] { excluded := [.«俄等指定地区用户», .«韩国用户»] },
    express .provider .noDuty .user [.«增加功能应用条件»]
      { excluded := [.«俄等指定地区用户», .«韩国用户»] }] (sources := [7908])

-- 适用 · 排除平台另行说明时，双方对应的效果为各种新增调整受本协议约束
def paragraph_8477 : Clause :=
  clause 8477 "2.7@8477" "2f31cb940630d8a3" [
    express .parties .effect .provider [.«各种新增调整受本协议约束»]
      { excluded := [.«平台另行说明»] }] (sources := [7908])

-- 俄等 · 俄等指定地区用户时，双方对应的效果为相应主体为CIS控股
def paragraph_8658 : Clause :=
  clause 8658 "2.7@8658" "e26ed30b608a2cb5" [
    express .parties .effect .provider [.«相应主体为CIS控股»]
      { required := [.«俄等指定地区用户»] }] (sources := [7908])

-- 韩国 · 韩国用户时，双方对应的效果为相应主体为韩国控股与韩国公司
def paragraph_8772 : Clause :=
  clause 8772 "2.7@8772" "b86cb182619d18f5" [
    express .parties .effect .provider [.«相应主体为韩国控股与韩国公司»]
      { required := [.«韩国用户»] }] (sources := [7908])

-- 故障 · 无法全部部分使用时，用户可能业务受损
def paragraph_8924 : Clause :=
  clause 8924 "2.8" "2cf063f4dbd055f9" [
    express .user .possibility .provider [.«业务受损»] { required := [.«无法全部部分使用»] },
    express .provider .disclaimer .user [.«无法使用通信迟误错漏及使用或不能使用引起损失»]]

-- 跨站 · 完成注册且注册时大陆IP，排除早于2013年3月18日注册或邮箱已注册其他阿里站时，平台对应的效果为加发支付宝用户名
def paragraph_9569 : Clause :=
  clause 9569 "2.9" "5976414ff3950f85" [
    express .provider .effect .user [.«加发支付宝用户名»]
      { required := [.«完成注册», .«注册时大陆IP»],
        excluded := [.«早于2013年3月18日注册», .«邮箱已注册其他阿里站»] }]

-- 例外 · 早于2013年3月18日注册或邮箱已注册其他阿里站时，平台对应的效果为不加发支付宝用户名
def paragraph_9761 : Clause :=
  clause 9761 "2.9@9761" "bf1d9bc21e9d02cc" [
    express .provider .effect .user [.«不加发支付宝用户名»]
      { alternatives := [.«早于2013年3月18日注册», .«邮箱已注册其他阿里站»] }] (sources := [9569])

-- 登录 · 获支付宝用户名时，用户可能用支付宝用户名登录所列阿里网站
def paragraph_9988 : Clause :=
  clause 9988 "2.9@9988" "8a0e1d8b709c645a" [
    express .user .possibility .provider [.«用支付宝用户名登录所列阿里网站»]
      { required := [.«获支付宝用户名»] }] (sources := [9569])

-- 资料 · 平台可为快捷访问向所列阿里站提供全部会员号关联信息
def paragraph_10260 : Clause :=
  clause 10260 "2.9@10260" "c757553937924b60" [
    express .provider .permission .user [.«为快捷访问向所列阿里站提供全部会员号关联信息»]] (sources := [9569])

-- 规则 · 双方对应的效果为支付宝用户名责任沿用会员号规则
def paragraph_10482 : Clause :=
  clause 10482 "2.9@10482" "50f10694f485efe1" [
    express .parties .effect .provider [.«支付宝用户名责任沿用会员号规则»]] (sources := [9569])

-- 处置 · 以下各项给出不通知限制访问的独立条件
def paragraph_10653 : Clause :=
  clause 10653 "2.9@10653" "3a418f4b19932ccf" [
    express .provider .disclaimer .user [.«暂停或终止相关损失»] { required := [.«按本项处分»] }]

-- 欺诈 · 使用服务欺诈时，平台有权不预告暂停限制拒绝支付宝用户名及跨站服务
def paragraph_10986 : Clause :=
  clause 10986 "2.9.(A)" "1aabc1a8be6355e2" [
    express .provider .power .user [.«不预告暂停限制拒绝支付宝用户名及跨站服务»]
      { required := [.«使用服务欺诈»] }] (sources := [10653])

-- 违法 · 违法含侵权及民刑事不法时，平台有权不预告暂停限制拒绝支付宝用户名及跨站服务
def paragraph_11111 : Clause :=
  clause 11111 "2.9.(B)" "b52a56be0d3bf569" [
    express .provider .power .user [.«不预告暂停限制拒绝支付宝用户名及跨站服务»]
      { required := [.«违法含侵权及民刑事不法»] }] (sources := [10653])

-- 责任 · 活动使平台网站或阿里站担责时，平台有权不预告暂停限制拒绝支付宝用户名及跨站服务
def paragraph_11298 : Clause :=
  clause 11298 "2.9.(C)" "f301161cdce95950" [
    express .provider .power .user [.«不预告暂停限制拒绝支付宝用户名及跨站服务»]
      { required := [.«活动使平台网站或阿里站担责»] }] (sources := [10653])

-- 发布 · 自愿经发布工具提交拟公开信息时，用户对应的效果为视为同意在站公开
def paragraph_11425 : Clause :=
  clause 11425 "2.10" "d0e794c9d25f6872" [
    express .user .effect .provider [.«视为同意在站公开»] { required := [.«自愿经发布工具提交拟公开信息»] }]

-- 资料 · 会员提交与持续维护保证
def paragraph_11806 : Clause :=
  clause 11806 "3.1" "50b48842ac1c6514" [] (reason := "会员提交与持续维护保证")

-- 真实 · 用户应按要求提供自身及业务推荐真实准确最新完整及时资料
def paragraph_11864 : Clause :=
  clause 11864 "3.1.(a)" "e9eb0d063d455e2e" [
    express .user .duty .provider [.«按要求提供自身及业务推荐真实准确最新完整及时资料»]] (sources := [11806])

-- 授权 · 用户应保持资料真实准确最新完整及时并及时修订
def paragraph_12015 : Clause :=
  clause 12015 "3.1.(b)" "49bce550b90162be" [
    express .user .duty .provider [.«保持资料真实准确最新完整及时并及时修订»],
    express .organization .duty .provider [.«提供准确登记等资料有变更新»] { required := [.«企业会员»] },
    express .provider .permission .user [.«依约定目的全球永久免费不可撤销多层再许可展示使用全部资料及行使著作宣传数据库权含未来媒介»]
      { required := [.«法律允许», .«协议目的»] },
    express .provider .duty .user [.«仅依法使用保存»] { required := [.«受数据保护法保护»] }] (sources := [11806])

-- 行为 · 以下为服务与网站使用限制
def paragraph_12878 : Clause :=
  clause 12878 "3.2" "6ec1532d4be44470" [] (reason := "以下为服务与网站使用限制")

-- 交易 · 用户不得欺诈误导要约售或试售假盗禁品及促进违法
def paragraph_13001 : Clause :=
  clause 13001 "3.2.(a)" "5e036b88fe68881a" [
    express .user .ban .provider [.«欺诈误导要约售或试售假盗禁品及促进违法»]] (sources := [12878])

-- 骗局 · 用户不得参与欺骗用户或其他非法计划
def paragraph_13272 : Clause :=
  clause 13272 "3.2.(b)" "09256bb31de3a388" [
    express .user .ban .provider [.«参与欺骗用户或其他非法计划»]] (sources := [12878])

-- 权利 · 用户不得侵害或教唆鼓励侵害知识产权宣传隐私等正当权利
def paragraph_13384 : Clause :=
  clause 13384 "3.2.(c)" "b58d97f97d84baaa" [
    express .user .ban .provider [.«侵害或教唆鼓励侵害知识产权宣传隐私等正当权利»]] (sources := [12878])

-- 冒充 · 用户不得冒充歪曲身份或关联
def paragraph_13613 : Clause :=
  clause 13613 "3.2.(d)" "f403aa1335a43eff" [
    express .user .ban .provider [.«冒充歪曲身份或关联»]] (sources := [12878])

-- 法规 · 用户不得违反出口消费者竞争反歧视广告等适用法
def paragraph_13720 : Clause :=
  clause 13720 "3.2.(e)" "f15807708b932d10" [
    express .user .ban .provider [.«违反出口消费者竞争反歧视广告等适用法»]] (sources := [12878])

-- 诽谤 · 用户不得诽谤违法威胁骚扰
def paragraph_13931 : Clause :=
  clause 13931 "3.2.(f)" "b32ca13bb22bc264" [
    express .user .ban .provider [.«诽谤违法威胁骚扰»]] (sources := [12878])

-- 淫秽 · 用户不得淫秽色情性推广或有害未成年人内容
def paragraph_14033 : Clause :=
  clause 14033 "3.2.(g)" "b71adf8613f2a331" [
    express .user .ban .provider [.«淫秽色情性推广或有害未成年人内容»]] (sources := [12878])

-- 歧视 · 用户不得鼓励种族性别信仰国籍残疾性取向年龄歧视
def paragraph_14244 : Clause :=
  clause 14244 "3.2.(h)" "f3fdf8047b75cc35" [
    express .user .ban .provider [.«鼓励种族性别信仰国籍残疾性取向年龄歧视»]] (sources := [12878])

-- 骚扰 · 用户不得未授权广告骚扰侵私鼓励民刑等违法
def paragraph_14353 : Clause :=
  clause 14353 "3.2.(i)" "9980526d9d75678c" [
    express .user .ban .provider [.«未授权广告骚扰侵私鼓励民刑等违法»]] (sources := [12878])

-- 名录 · 用户不得试图复制利用或占有平台专有目录数据库清单
def paragraph_14638 : Clause :=
  clause 14638 "3.2.(j)" "b3920541b2bc79d7" [
    express .user .ban .provider [.«试图复制利用或占有平台专有目录数据库清单»]] (sources := [12878])

-- 危害 · 用户不得使用破坏干扰截取或侵占软硬件数据和个人信息的病毒装置代码
def paragraph_14776 : Clause :=
  clause 14776 "3.2.(k)" "ac2718f429d2b1b5" [
    express .user .ban .provider [.«使用破坏干扰截取或侵占软硬件数据和个人信息的病毒装置代码»]] (sources := [12878])

-- 系统 · 用户不得破坏系统网络完整性或试图擅入
def paragraph_14993 : Clause :=
  clause 14993 "3.2.(l)" "c4c1b8ac62bb944d" [
    express .user .ban .provider [.«破坏系统网络完整性或试图擅入»]] (sources := [12878])

-- 链接 · 用户不得链接或描述违法及协议禁止的商品服务材料
def paragraph_15227 : Clause :=
  clause 15227 "3.2.(m)" "0aa686e3a3c0191c" [
    express .user .ban .provider [.«链接或描述违法及协议禁止的商品服务材料»]] (sources := [12878])

-- 召回 · 英文此处并列临时和永久禁令，移除款另用或
def paragraph_15421 : Clause :=
  clause 15421 "3.2.(n)" "7d694b8188eebb39" [
    express .user .ban .provider [.«上架销售所涉产品»]
      { required := [.«厂商或机关召回»],
        alternatives := [.«依法禁售», .«机关指明健康安全风险», .«临时及永久禁令», .«公开缺陷或不合规通知»] }] (sources := [12878])

-- 责任 · 用户不得使平台或关联方担责
def paragraph_15907 : Clause :=
  clause 15907 "3.2.(o)" "ea49a2ff8b85dda4" [
    express .user .ban .provider [.«使平台或关联方担责»]] (sources := [12878])

-- 推荐 · 提供业务推荐人时，用户应取得所需同意批准与豁免
def paragraph_15984 : Clause :=
  clause 15984 "3.3" "46ca89dfe5b189ef" [
    express .user .duty .provider [.«取得所需同意批准与豁免»] { required := [.«提供业务推荐人»] }]

-- 身份 · 提供业务推荐人时，用户应取得担任推荐人同意
def paragraph_16199 : Clause :=
  clause 16199 "3.3.(a)" "1049053cb692a72d" [
    express .user .duty .provider [.«取得担任推荐人同意»] { required := [.«提供业务推荐人»] }] (sources := [15984])

-- 公布 · 提供业务推荐人时，用户应取得代为发布其联系信息推荐信评论同意
def paragraph_16242 : Clause :=
  clause 16242 "3.3.(b)" "e233c87f49f3764d" [
    express .user .duty .provider [.«取得代为发布其联系信息推荐信评论同意»]
      { required := [.«提供业务推荐人»] }] (sources := [15984])

-- 保密 · 提供业务推荐人时，用户应保证推荐信评论真实准确及允许第三方核实
def paragraph_16357 : Clause :=
  clause 16357 "3.3.(c)" "2b537d86f17fd809" [
    express .user .duty .provider [.«保证推荐信评论真实准确及允许第三方核实»] { required := [.«提供业务推荐人»] },
    express .external .permission .user [.«无需会员同意联系推荐人»] { required := [.«提供业务推荐人»] },
    express .user .duty .provider [.«严格保密所收个人信息»],
    express .user .ban .provider [.«向第三方含关联方披露所收个人信息»]
      { excluded := [.«本人授权或同意», .«依法配合监管执法所需»] }] (sources := [15984])

-- 评价 · 用户不得损害评价系统含违法内容自刷好评虚假无据差评
def paragraph_17035 : Clause :=
  clause 17035 "3.4" "4ffcba38904df76e" [
    express .user .ban .provider [.«损害评价系统含违法内容自刷好评虚假无据差评»],
    express .user .duty .provider [.«披露与被评用户关系»] { required := [.«发布评价»] },
    express .provider .power .user [.«依法处理评价»]]

-- 监看 · 平台有权主动监看编辑控制
def paragraph_17630 : Clause :=
  clause 17630 "3.5" "823116b52e14c254" [
    express .provider .power .user [.«主动监看编辑控制»],
    express .provider .noDuty .user [.«主动监看编辑控制»],
    express .provider .effect .user [.«不背书核验认证会员内容»],
    express .user .liability .provider [.«自负沟通内容责任»],
    express .user .possibility .provider [.«因发布承担法律责任»]]

-- 权利 · 用户应取得第三方许可确保资料不侵权或获许可、保证有权销售分销或要约
def paragraph_18259 : Clause :=
  clause 18259 "3.6" "cadd0f78751e8942" [
    express .user .duty .provider [.«取得第三方许可确保资料不侵权或获许可», .«保证有权销售分销或要约»]]

-- 加州 · 以下限适用警示的产品
def paragraph_19032 : Clause :=
  clause 19032 "3.7" "7ad892a78f42ef57" [] (reason := "以下限适用警示的产品")

-- 展示 · 需加州65号警示卖家时，用户应及时在详情页依法展示65号警示
def paragraph_19270 : Clause :=
  clause 19270 "3.7.(a)" "e79c58486b5f4b5b" [
    express .user .duty .provider [.«及时在详情页依法展示65号警示»]
      { required := [.«需加州65号警示卖家»] }] (sources := [19032])

-- 代示 · 需加州65号警示卖家时，平台可代为展示65号警示
def paragraph_19379 : Clause :=
  clause 19379 "3.7.(b)" "c5b7dcd5201b2bc7" [
    express .provider .permission .user [.«代为展示65号警示»]
      { required := [.«需加州65号警示卖家»] }] (sources := [19032])

-- 变更 · 需加州65号警示卖家，排除需修改或不再法定要求时，用户不得修订移除警示
def paragraph_19464 : Clause :=
  clause 19464 "3.7.(c)" "e9958e695ca4d9d8" [
    express .user .ban .provider [.«修订移除警示»]
      { required := [.«需加州65号警示卖家»],
        excluded := [.«需修改», .«不再法定要求»] }] (sources := [19032])

-- 处分 · 违反三点一至三点七会员保证或合理认为违反三点一至三点七或据投诉合理认为故意或实质不履约或合理认为在线盗卡或用虚假误导信息时，平台有权无补偿免责暂停终止服务及全部权益、拒限当前未来服务
def paragraph_19631 : Clause :=
  clause 19631 "3.8" "3df3ad1a1c65f53a" [
    express .provider .power .user [.«无补偿免责暂停终止服务及全部权益», .«拒限当前未来服务»]
      { alternatives := [.«违反三点一至三点七会员保证», .«合理认为违反三点一至三点七», .«据投诉合理认为故意或实质不履约», .«合理认为在线盗卡或用虚假误导信息»] }]

-- 上架 · 平台有权酌定上架数量限制及时长
def paragraph_21029 : Clause :=
  clause 21029 "3.8@21029" "c0b652ae5ff3831b" [
    express .provider .power .user [.«酌定上架数量限制及时长»],
    express .provider .power .user [.«移除材料»]
      { alternatives := [.«合理认为违法», .«合理认为可能致平台担责», .«合理认为违反协议使用条款», .«平台认为不当»] }] (sources := [19631])

-- 调查 · 疑似民刑事不当时，平台可配合公权私人调查员及受害方调查
def paragraph_21469 : Clause :=
  clause 21469 "3.8@21469" "77d29baedaa965fc" [
    express .provider .permission .user [.«配合公权私人调查员及受害方调查»]
      { required := [.«疑似民刑事不当»] }] (sources := [19631])

-- 披露 · 法律及有权机构要求含受害方或传票或其他法律行动时，平台可向有权机关提供特定信息
def paragraph_21711 : Clause :=
  clause 21711 "3.8@21711" "4ad50cab0ce05625" [
    express .provider .permission .user [.«向有权机关提供特定信息»]
      { alternatives := [.«法律及有权机构要求含受害方», .«传票或其他法律行动»] }] (sources := [19631])

-- 免责 · 依本款披露时，平台声明免于承担披露结果与损失
def paragraph_22058 : Clause :=
  clause 22058 "3.8@22058" "4a4acf02a3aa8e9c" [
    express .provider .disclaimer .user [.«披露结果与损失»] { required := [.«依本款披露»] },
    express .user .ban .provider [.«就披露起诉索赔»] { required := [.«依本款披露»] }] (sources := [21711])

-- 措施 · 前述事项相联系时的两项裁量
def paragraph_22229 : Clause :=
  clause 22229 "3.8@22229" "bacc8f53ad12a08f" [] (sources := [19631]) (reason := "前述事项相联系时的两项裁量")

-- 账户 · 涉前述事项时，平台有权酌定暂停终止任何会员账户
def paragraph_22289 : Clause :=
  clause 22289 "3.8.(i)" "b62719b92d7dcf10" [
    express .provider .power .user [.«酌定暂停终止任何会员账户»]
      { required := [.«涉前述事项»] }] (sources := [22229])

-- 公告 · 涉前述事项时，平台有权在站或其他公开平台公布决定姓名违法违规等
def paragraph_22404 : Clause :=
  clause 22404 "3.8.(ii)" "9699e98fe72f0bdf" [
    express .provider .power .user [.«在站或其他公开平台公布决定姓名违法违规等»]
      { required := [.«涉前述事项»] }] (sources := [22229])

-- 抗辩 · 实际违约或被指违约时，用户应赔偿抗辩使平台关联方人员免责含法律费用
def paragraph_22655 : Clause :=
  clause 22655 "3.9" "5d4c85d8adf97fe8" [
    express .user .duty .provider [.«赔偿抗辩使平台关联方人员免责含法律费用»] { alternatives := [.«实际违约», .«被指违约»] },
    express .provider .power .user [.«自选律师控制抗辩解决»] { alternatives := [.«实际违约», .«被指违约»] }]

-- 内容 · 平台声明免于承担该会员及第三方发布材料
def paragraph_23123 : Clause :=
  clause 23123 "3.9@23123" "9fc924926f23a8fd" [
    express .provider .disclaimer .user [.«该会员及第三方发布材料»],
    express .user .liability .provider [.«全部材料损害风险»]] (sources := [22655])

-- 交易 · 平台对应的效果为提供信息交易平台但不代表买卖双方不控制标的
def paragraph_23523 : Clause :=
  clause 23523 "4.1" "e62d4a86474fe735" [
    express .provider .effect .user [.«提供信息交易平台但不代表买卖双方不控制标的»],
    express .provider .power .user [.«限指定会员使用功能»],
    express .provider .disclaimer .user [.«标的质量安全合法可用及履约能力»]]

-- 核实 · 平台对应的效果为核实注册资料但不确认各免费会员身份
def paragraph_24332 : Clause :=
  clause 24332 "4.2" "2e887c8de3cf2a6b" [
    express .provider .effect .user [.«核实注册资料但不确认各免费会员身份»],
    express .provider .effort .user [.«依法合理核实代表身份»] { required := [.«中国大陆卖家开店»] },
    express .user .advice .provider [.«多方评估交易相对人»]]

-- 风险 · 访问或使用时，用户承担的责任为全部交易风险
def paragraph_25092 : Clause :=
  clause 25092 "4.3" "fc2a892e02fdddc5" [
    express .user .liability .provider [.«全部交易风险»] { required := [.«访问或使用»] }]

-- 示例 · 双方对应的效果为交易风险含虚假欺诈瑕疵召回履约费用违约及运输
def paragraph_25278 : Clause :=
  clause 25278 "4.3@25278" "1ef5d88a70352073" [
    express .parties .effect .provider [.«交易风险含虚假欺诈瑕疵召回履约费用违约及运输»]] (sources := [25092])

-- 免责 · 平台声明免于承担交易风险相关损失费用及经营中断
def paragraph_25635 : Clause :=
  clause 25635 "4.3@25635" "8241eed5e2ef250f" [
    express .provider .disclaimer .user [.«交易风险相关损失费用及经营中断»]] (sources := [25092])

-- 扣费 · 该会员引起交易风险且平台发生相关开支时，平台有权暂停或终止会员账户、从会员账户扣相关成本费用
def paragraph_25890 : Clause :=
  clause 25890 "4.3@25890" "3c658d4fb8cf97e8" [
    express .provider .power .user [.«暂停或终止会员账户», .«从会员账户扣相关成本费用»]
      { required := [.«该会员引起交易风险», .«平台发生相关开支»] }] (sources := [25092])

-- 赔偿 · 交易风险所致时，用户应免除赔偿平台及人员相关请求程序费用损失
def paragraph_26116 : Clause :=
  clause 26116 "4.3@26116" "dc6127dbcd51c646" [
    express .user .duty .provider [.«免除赔偿平台及人员相关请求程序费用损失»]
      { required := [.«交易风险所致»] }] (sources := [25092])

-- 条件 · 参与交易时，用户应自定约定订立履行交易条件含不交错交被盗瑕疵召回售后税费运输等并受交易协议附加义务约束
def paragraph_26474 : Clause :=
  clause 26474 "4.4" "9715aece5d7f5c64" [
    express .user .duty .otherUser [.«自定约定订立履行交易条件含不交错交被盗瑕疵召回售后税费运输等并受交易协议附加义务约束»]
      { required := [.«参与交易»] }]
    (needs := ["交易服务协议3.2@AAT"])

-- 附加 · 用户可能购买受卖家附加条件约束
def paragraph_27291 : Clause :=
  clause 27291 "4.4@27291" "0c14d1c0b71e07b7" [
    express .user .possibility .provider [.«购买受卖家附加条件约束»]] (sources := [26474])

-- 知悉 · 知悉所列售产品服务召回潜在召回瑕疵不合规禁令或安全警告时，用户应及时通知平台
def paragraph_27414 : Clause :=
  clause 27414 "4.4@27414" "c56dca2cb775199a" [
    express .user .duty .provider [.«及时通知平台»]
      { required := [.«知悉所列售产品服务召回潜在召回瑕疵不合规禁令或安全警告»] }] (sources := [26474])

-- 移除 · 厂商或机关召回，依法禁售或机关指明健康安全风险或公开缺陷或不合规通知或临时或永久禁令时，用户应及时移除全部上架
def paragraph_27809 : Clause :=
  clause 27809 "4.4@27809" "42d9fa3d571b0b38" [
    express .user .duty .provider [.«及时移除全部上架»]
      { required := [.«厂商或机关召回»],
        alternatives := [.«依法禁售», .«机关指明健康安全风险», .«公开缺陷或不合规通知», .«临时或永久禁令»] }] (sources := [26474])

-- 协作 · 召回或安全警告时，用户应协助退回并随后销毁召回商品等
def paragraph_28301 : Clause :=
  clause 28301 "4.4@28301" "d70938d3e3d2e848" [
    express .user .duty .provider [.«协助退回并随后销毁召回商品等»]
      { alternatives := [.«召回», .«安全警告»] }] (sources := [26474])

-- 成本 · 召回或潜在召回或安全警告时，用户承担的责任为自身平台及关联方全部相关成本含退销退款仓储维修清算配送
def paragraph_28527 : Clause :=
  clause 28527 "4.4@28527" "40af160c74c8bb0e" [
    express .user .liability .provider [.«自身平台及关联方全部相关成本含退销退款仓储维修清算配送»]
      { alternatives := [.«召回», .«潜在召回», .«安全警告»] }] (sources := [26474])

-- 安全 · 平台声明免于承担会员列售含被召回产品安全性能
def paragraph_28883 : Clause :=
  clause 28883 "4.4@28883" "854b901de1bc7a51" [
    express .provider .disclaimer .user [.«会员列售含被召回产品安全性能»],
    express .group .disclaimer .user [.«会员列售含被召回产品安全性能»]] (sources := [26474])

-- 资料 · 用户应按合理要求提供交易资料
def paragraph_29120 : Clause :=
  clause 29120 "4.5" "b1d98cdc7c80a00a" [
    express .user .duty .provider [.«按合理要求提供交易资料»],
    express .provider .power .user [.«无责暂停或终止账户»] { required := [.«未提供所需交易资料»] }]

-- 免赔 · 与交易方争议时，用户应免除并赔偿平台及相关人员交易争议相关请求诉讼费用损失
def paragraph_29579 : Clause :=
  clause 29579 "4.6" "1d94a2057cf24107" [
    express .user .duty .provider [.«免除并赔偿平台及相关人员交易争议相关请求诉讼费用损失»] { required := [.«与交易方争议»] }]

-- 留存 · 退出平台时，平台有权退出后保留身份信息
def paragraph_30033 : Clause :=
  clause 30033 "4.7" "3b413a6001a4c318" [
    express .provider .power .user [.«退出后保留身份信息»] { required := [.«退出平台»] },
    express .provider .power .user [.«保留标的支付物流退换售后记录»]]

-- 讨论 · 平台对应的效果为提供讨论评价即时沟通工具鼓励坦诚尊重
def paragraph_30367 : Clause :=
  clause 30367 "5.1" "ddb5db95baaf7201" [
    express .provider .effect .user [.«提供讨论评价即时沟通工具鼓励坦诚尊重»],
    express .user .ban .provider [.«将讨论区用于营销发布商机推广公司简介»]]

-- 限责 · 平台对应的效果为援引美国通信规范230条限制第三方发帖相关责任、不编辑控制帖子
def paragraph_30836 : Clause :=
  clause 30836 "5.1@30836" "6e342980cb39fc9e" [
    express .provider .effect .user [.«援引美国通信规范230条限制第三方发帖相关责任», .«不编辑控制帖子»],
    express .provider .disclaimer .user [.«会员及第三方帖子及准确性担保»],
    express .provider .noDuty .user [.«编辑控制及调查核实第三方内容»]]

-- 知产 · 权利人或授权代表时，用户可知产保护平台投诉请求下架涉嫌侵权产品或描述
def paragraph_31637 : Clause :=
  clause 31637 "5.1@31637" "7681ff5bd798cca7" [
    express .user .permission .provider [.«知产保护平台投诉请求下架涉嫌侵权产品或描述»] { required := [.«权利人或授权代表»] }]

-- 发布 · 用户承担的责任为讨论区公私传输全部自发内容责任
def paragraph_32207 : Clause :=
  clause 32207 "5.2" "1f3189b7158e5779" [
    express .user .liability .provider [.«讨论区公私传输全部自发内容责任»],
    express .provider .effect .user [.«不控制讨论区内容»],
    express .provider .disclaimer .user [.«准确完整质量担保»]]

-- 编辑 · 法律允许时，平台有权不预告删除编辑帖子
def paragraph_32848 : Clause :=
  clause 32848 "5.3" "fe7266075d169abe" [
    express .provider .power .user [.«不预告删除编辑帖子»] { required := [.«法律允许»] },
    express .provider .noDuty .user [.«删除编辑帖子»],
    express .provider .power .user [.«监看及限制发言»] { required := [.«会员违约»] },
    express .provider .noDuty .user [.«监看»] { required := [.«会员违约»] },
    express .provider .disclaimer .user [.«内容错漏及讨论区使用损失»],
    express .user .duty .provider [.«评估并承担内容使用全部风险»],
    express .user .possibility .provider [.«接触冒犯内容»]]

-- 禁止 · 下列讨论区限制不影响第三条
def paragraph_33835 : Clause :=
  clause 33835 "5.4" "b6958487df06dcd5" [] (reason := "下列讨论区限制不影响第三条")

-- 有害 · 使用讨论区时，用户不得传违法有害威胁辱骂骚扰侵权诽谤低俗隐私仇恨等内容
def paragraph_33994 : Clause :=
  clause 33994 "5.4.(a)" "3256dfc61fd3b893" [
    express .user .ban .provider [.«传违法有害威胁辱骂骚扰侵权诽谤低俗隐私仇恨等内容»]
      { required := [.«使用讨论区»] } (ways := [.upload, .post, .transmit])] (sources := [33835])

-- 未成年 · 使用讨论区时，用户不得伤害未成年人
def paragraph_34235 : Clause :=
  clause 34235 "5.4.(b)" "062f6cf5e5ff9d07" [
    express .user .ban .provider [.«伤害未成年人»] { required := [.«使用讨论区»] }] (sources := [33835])

-- 身份 · 使用讨论区时，用户不得冒充虚构关联或伪装内容来源
def paragraph_34263 : Clause :=
  clause 34263 "5.4.(c)" "28fea643d220a6eb" [
    express .user .ban .provider [.«冒充虚构关联或伪装内容来源»] { required := [.«使用讨论区»] }] (sources := [33835])

-- 骚扰 · 使用讨论区时，用户不得跟踪骚扰他人
def paragraph_34421 : Clause :=
  clause 34421 "5.4.(d)" "e47f2ba224ebdfbc" [
    express .user .ban .provider [.«跟踪骚扰他人»] { required := [.«使用讨论区»] }] (sources := [33835])

-- 数据 · 使用讨论区时，用户不得为无关目的使用其他用户数据
def paragraph_34462 : Clause :=
  clause 34462 "5.4.(e)" "533678d7c3406fda" [
    express .user .ban .provider [.«为无关目的使用其他用户数据»] { required := [.«使用讨论区»] },
    express .user .ban .provider [.«披露第三方个人数据»]
      { required := [.«使用讨论区»],
        excluded := [.«第三方授权»] }] (sources := [33835])

-- 权限 · 使用讨论区时，用户不得传依法律合同信义关系无权传内容
def paragraph_34657 : Clause :=
  clause 34657 "5.4.(f)" "f3d2fc00f4c6a757" [
    express .user .ban .provider [.«传依法律合同信义关系无权传内容»]
      { required := [.«使用讨论区»] } (ways := [.upload, .post, .transmit])] (sources := [33835])

-- 侵权 · 使用讨论区时，用户不得传侵害知产等权利内容
def paragraph_34800 : Clause :=
  clause 34800 "5.4.(g)" "1ff543629131a291" [
    express .user .ban .provider [.«传侵害知产等权利内容»]
      { required := [.«使用讨论区»] } (ways := [.upload, .post, .transmit])] (sources := [33835])

-- 招揽 · 使用讨论区时，用户不得传未邀或未授权广告垃圾推广连锁信等
def paragraph_34928 : Clause :=
  clause 34928 "5.4.(h)" "656f7f926590248f" [
    express .user .ban .provider [.«传未邀或未授权广告垃圾推广连锁信等»]
      { required := [.«使用讨论区»] } (ways := [.upload, .post, .transmit])] (sources := [33835])

-- 破坏 · 使用讨论区时，用户不得传病毒等损坏干扰限制功能内容
def paragraph_35096 : Clause :=
  clause 35096 "5.4.(i)" "8e868f1333605374" [
    express .user .ban .provider [.«传病毒等损坏干扰限制功能内容»]
      { required := [.«使用讨论区»] } (ways := [.upload, .post, .transmit])] (sources := [33835])

-- 投诉 · 使用讨论区时，用户不得传含或提及平台服务投诉内容
def paragraph_35338 : Clause :=
  clause 35338 "5.4.(j)" "385871f7d16ee6c8" [
    express .user .ban .provider [.«传含或提及平台服务投诉内容»]
      { required := [.«使用讨论区»] } (ways := [.upload, .post, .transmit]),
    express .user .duty .provider [.«投向站内客服邮箱»] { required := [.«投诉平台服务»] }] (sources := [33835])

-- 法规 · 使用讨论区时，用户不得违反适用国家或内部法规
def paragraph_35591 : Clause :=
  clause 35591 "5.4.(k)" "ff1e22c55a3388ee" [
    express .user .ban .provider [.«违反适用国家或内部法规»] { required := [.«使用讨论区»] }] (sources := [33835])

-- 筛查 · 平台对应的效果为不预审
def paragraph_35660 : Clause :=
  clause 35660 "5.5" "a8a6e16b9fa9b2ec" [
    express .provider .effect .user [.«不预审»],
    express .provider .power .user [.«随时移动修改移除讨论区内容»],
    express .provider .noDuty .user [.«移动修改移除讨论区内容»]]

-- 许可 · 法律允许，上传内容或发布内容或提供用于站内发布时，平台可永久全球免版税不可撤销非独占多层再许可、全部部分使用复制修改改编出版翻译衍生分发表演展示并入其他作品含未来媒介
def paragraph_35953 : Clause :=
  clause 35953 "5.6" "c494c9f7c2e753e9" [
    express .provider .permission .user [.«永久全球免版税不可撤销非独占多层再许可», .«全部部分使用复制修改改编出版翻译衍生分发表演展示并入其他作品含未来媒介»]
      { required := [.«法律允许»],
        alternatives := [.«上传内容», .«发布内容», .«提供用于站内发布»] }]

-- 赔偿 · 第三方索赔涉及讨论评价即时工具内容使用或违反讨论限制时，用户应赔偿并使平台关联方人员伙伴免直接间接损失含利润商誉商机
def paragraph_36513 : Clause :=
  clause 36513 "5.7" "97bc758b833dbfe5" [
    express .user .duty .provider [.«赔偿并使平台关联方人员伙伴免直接间接损失含利润商誉商机»]
      { required := [.«第三方索赔涉及讨论评价即时工具内容使用或违反讨论限制»] }]

-- 处置 · 知悉违约且法律允许，与违约有关或酌认危害公众或平台等权益时，平台有权禁止删除内容
def paragraph_37109 : Clause :=
  clause 37109 "5.8" "9b0c1c7b85db5484" [
    express .provider .power .user [.«禁止删除内容»]
      { required := [.«知悉违约», .«法律允许»],
        alternatives := [.«与违约有关», .«酌认危害公众或平台等权益»] }]

-- 预防 · 平台有权采取必要行动预防违反讨论区规则
def paragraph_37462 : Clause :=
  clause 37462 "5.9" "70d46365558f0c44" [
    express .provider .power .user [.«采取必要行动预防违反讨论区规则»]]

-- 警告 · 平台认为轻微违规时，平台有权发警告信
def paragraph_37611 : Clause :=
  clause 37611 "5.9.(a)" "427e85a04be00d54" [
    express .provider .power .user [.«发警告信»] { required := [.«平台认为轻微违规»] }] (sources := [37462])

-- 禁入 · 平台认为重大违规时，平台有权禁入讨论区
def paragraph_37727 : Clause :=
  clause 37727 "5.9.(b)" "7e8f4033c042fa4a" [
    express .provider .power .user [.«禁入讨论区»] { required := [.«平台认为重大违规»] }] (sources := [37462])

-- 记录 · 平台应记录所有事件
def paragraph_37854 : Clause :=
  clause 37854 "5.9@37854" "84ba96e2a2dbb4f3" [
    express .provider .duty .user [.«记录所有事件»],
    express .provider .effect .user [.«平台作最终决定»]] (sources := [37462])

-- 建议 · 双方对应的效果为网站信息仅供参考不构成法律商业意见
def paragraph_37951 : Clause :=
  clause 37951 "5.10" "90d6b3e8671a0c4b" [
    express .parties .effect .provider [.«网站信息仅供参考不构成法律商业意见»],
    express .user .advice .provider [.«寻求独立专业意见»]]

-- 现状 · 平台对应的效果为按现状可用提供
def paragraph_38349 : Clause :=
  clause 38349 "6.1" "018e30327e6aa6c1" [
    express .provider .effect .user [.«按现状可用提供»],
    express .provider .disclaimer .user [.«明示默示担保含质量性能适用及无侵权»] { required := [.«法律允许»] },
    express .provider .possibility .user [.«声明排除可能不适用»] { required := [.«当地禁止免责»] }]

-- 信息 · 法律允许时，平台声明免于承担信息效力准确可靠质量稳定完整当前性担保
def paragraph_38982 : Clause :=
  clause 38982 "6.2" "a14c514f9ceb5fa3" [
    express .provider .disclaimer .user [.«信息效力准确可靠质量稳定完整当前性担保»] { required := [.«法律允许»] }]

-- 下载 · 下载或获取材料时，用户承担的责任为下载获取材料风险及自己系统数据损失
def paragraph_39228 : Clause :=
  clause 39228 "6.3" "5ef6fb116eb45d99" [
    express .user .liability .provider [.«下载获取材料风险及自己系统数据损失»] { required := [.«下载或获取材料»] },
    express .parties .effect .provider [.«口头书面建议不增加未明示担保»]]

-- 外部 · 平台可能提供第三方产品服务
def paragraph_39725 : Clause :=
  clause 39725 "6.4" "fb5a64374b5bb254" [
    express .provider .possibility .user [.«提供第三方产品服务»],
    express .provider .disclaimer .user [.«第三方产品服务责任与担保»],
    express .group .disclaimer .user [.«第三方产品服务责任»]]

-- 不可抗 · 超合理控制含设备天灾战争政府第三人疫情等时，平台声明免于承担服务延迟失败中断及合同成立履行问题
def paragraph_40011 : Clause :=
  clause 40011 "6.5" "6a2544380a97fd16" [
    express .provider .disclaimer .user [.«服务延迟失败中断及合同成立履行问题»]
      { required := [.«超合理控制含设备天灾战争政府第三人疫情等»] }]

-- 免责 · 下列特殊直接间接惩罚性附带后果等各类损害限法律允许
def paragraph_40981 : Clause :=
  clause 40981 "6.6" "0131c7624abe406f" [] (reason := "下列特殊直接间接惩罚性附带后果等各类损害限法律允许")

-- 使用 · 法律允许，使用服务或不能使用服务时，平台声明免于承担所列各类损害
def paragraph_41383 : Clause :=
  clause 41383 "6.6.(a)" "3eed11cdafea6a54" [
    express .provider .disclaimer .user [.«所列各类损害»]
      { required := [.«法律允许»],
        alternatives := [.«使用服务», .«不能使用服务»] }] (sources := [40981])

-- 瑕疵 · 法律允许，产品召回或会员或第三方提供商品样本数据服务缺陷时，平台声明免于承担所列各类损害
def paragraph_41432 : Clause :=
  clause 41432 "6.6.(b)" "ca65560caf329aa4" [
    express .provider .disclaimer .user [.«所列各类损害»]
      { required := [.«法律允许»],
        alternatives := [.«产品召回», .«会员或第三方提供商品样本数据服务缺陷»] }] (sources := [40981])

-- 数据 · 法律允许且第三方擅访数据隐私时，平台声明免于承担所列各类损害
def paragraph_41606 : Clause :=
  clause 41606 "6.6.(c)" "d7728cfa4e6f2d4b" [
    express .provider .disclaimer .user [.«所列各类损害»]
      { required := [.«法律允许», .«第三方擅访数据隐私»] }] (sources := [40981])

-- 言行 · 法律允许且用户言行时，平台声明免于承担所列各类损害
def paragraph_41693 : Clause :=
  clause 41693 "6.6.(d)" "5c77a29ece600947" [
    express .provider .disclaimer .user [.«所列各类损害»]
      { required := [.«法律允许», .«用户言行»] }] (sources := [40981])

-- 其他 · 法律允许且其他网站服务相关事含过失时，平台声明免于承担所列各类损害
def paragraph_41748 : Clause :=
  clause 41748 "6.6.(e)" "91ec0effe989ecce" [
    express .provider .disclaimer .user [.«所列各类损害»]
      { required := [.«法律允许», .«其他网站服务相关事含过失»] }] (sources := [40981])

-- 上限 · 访问使用索赔时，平台对应的效果为每会员每自然年总责上限港币一百
def paragraph_41845 : Clause :=
  clause 41845 "6.7" "46e8025cb70896ca" [
    express .provider .effect .user [.«每会员每自然年总责上限港币一百»] { required := [.«访问使用索赔»] },
    express .parties .priority .provider [.«尽管前述仍适用年度上限»]
      { required := [.«访问使用索赔»] }
      (takesPriority := ["免费会员协议6.7"]),
    express .user .duty .provider [.«证明实际损害», .«诉因起一年内或适用法较长期限内提出»]
      { required := [.«使用索赔»] }]
    (needs := ["免费会员协议6.7"])

-- 隐私 · 用户被建议查看适用隐私政策
def paragraph_42509 : Clause :=
  clause 42509 "@42509" "c59beb07d3e88f68" [
    express .user .advice .provider [.«查看适用隐私政策»]]

-- 平台 · 双方对应的效果为可对应速卖通隐私政策
def paragraph_42646 : Clause :=
  clause 42646 "6.8.(a)" "a122b4b7fa7dfafe" [
    express .parties .effect .provider [.«可对应速卖通隐私政策»]] (sources := [42509])
    (needs := ["速卖通隐私政策@AAP"])

-- 俄站 · 双方对应的效果为可对应俄站隐私政策
def paragraph_42688 : Clause :=
  clause 42688 "6.8.(b)" "5ea7acd50a0cd395" [
    express .parties .effect .provider [.«可对应俄站隐私政策»]] (sources := [42509])
    (needs := ["俄站与天猫俄站隐私政策"])

-- 卖家 · 中国卖家时，双方对应的效果为对应中国卖家隐私政策
def paragraph_42757 : Clause :=
  clause 42757 "6.8.(c)" "f5cc91b4b3e526b9" [
    express .parties .effect .provider [.«对应中国卖家隐私政策»]
      { required := [.«中国卖家»] }] (sources := [42509])
    (needs := ["中国卖家隐私政策"])

-- 定义 · 前列各文件合称隐私政策
def paragraph_42825 : Clause :=
  clause 42825 "@42825" "311a22e2a559786d" [] (sources := [42646, 42688, 42757]) (reason := "前列各文件合称隐私政策")

-- 数据 · 受数据保护法保护时，平台应仅依法使用保存
def paragraph_42863 : Clause :=
  clause 42863 "@42863" "dbbb1e0efde26f95" [
    express .provider .duty .user [.«仅依法使用保存»] { required := [.«受数据保护法保护»] }]

-- 权属 · 平台对应的效果为服务系平台所有或合法许可、保留平台关联方许可人所有权知识产权商业秘密及剩余权利
def paragraph_43018 : Clause :=
  clause 43018 "7.1" "4733280d8b98fab5" [
    express .provider .effect .user [.«服务系平台所有或合法许可», .«保留平台关联方许可人所有权知识产权商业秘密及剩余权利»]]

-- 标识 · 双方对应的效果为阿里及速卖通标识归集团及关联方
def paragraph_43476 : Clause :=
  clause 43476 "7.2" "b8aaad6a79f41e78" [
    express .parties .effect .provider [.«阿里及速卖通标识归集团及关联方»],
    express .user .ban .provider [.«复制修改使用发布所列标识»] { excluded := [.«获得授权»] }]

-- 完整 · 双方对应的效果为本协议与使用条款共同构成完整约定替代同事项先前口头书面协议
def paragraph_43866 : Clause :=
  clause 43866 "8.1" "e732752fdbb78d66" [
    express .parties .effect .provider [.«本协议与使用条款共同构成完整约定替代同事项先前口头书面协议»]] (needs := ["使用条款@AAE"])

-- 关系 · 双方对应的效果为独立缔约不成立代理合伙合资雇佣特许
def paragraph_44128 : Clause :=
  clause 44128 "8.2" "6d9631f3db6b85b2" [
    express .parties .effect .provider [.«独立缔约不成立代理合伙合资雇佣特许»]]

-- 分割 · 条款被认定无效违法或不可执行时，双方对应的效果为视为从未订入且不影响其余
def paragraph_44336 : Clause :=
  clause 44336 "8.3" "f0e4f426d1af19cb" [
    express .parties .effect .provider [.«视为从未订入且不影响其余»] { required := [.«条款被认定无效违法或不可执行»] },
    express .authority .power .provider [.«按原意尽量修正使交易实现»] { required := [.«条款被认定无效违法或不可执行»] }]

-- 标题 · 双方对应的效果为标题仅参考不界定解释范围
def paragraph_45144 : Clause :=
  clause 45144 "8.4" "6b9afce5a78453f6" [
    express .parties .effect .provider [.«标题仅参考不界定解释范围»]]

-- 弃权 · 平台对应的效果为未行权或未追究不构成放弃及于后续类似违约
def paragraph_45280 : Clause :=
  clause 45280 "8.5" "273bba55588c5cb4" [
    express .provider .effect .user [.«未行权或未追究不构成放弃及于后续类似违约»]]

-- 转让 · 平台有权转让全部权利利益义务给任何人
def paragraph_45528 : Clause :=
  clause 45528 "8.6" "b20d83168838dadb" [
    express .provider .power .user [.«转让全部权利利益义务给任何人»],
    express .user .ban .provider [.«全部或部分转让协议»]]

-- 争议 · 杭州公司未列入本款六主体，另读小额与强行法
def paragraph_45857 : Clause :=
  clause 45857 "8.7" "afe10724c55d5efe" [
    express .parties .effect .provider [.«香港法排除冲突规则»]
      { alternatives := [.«阿里新加坡电商签约», .«速卖通One签约», .«速卖通美国公司签约», .«CIS控股签约», .«韩国控股签约», .«韩国公司签约»] },
    express .parties .duty .provider [.«先履行非正式争议程序»]
      { required := [.«所列签约方», .«相关争议含非合同»],
        excluded := [.«小额法院例外成立»] },
    express .parties .duty .provider [.«提交HKIAC按通知时规则终局仲裁»]
      { required := [.«所列签约方», .«程序完成或届满未解决», .«任一方请求并通知对方»],
        excluded := [.«小额法院例外成立»] },
    express .parties .permission .provider [.«进入仲裁»]
      { required := [.«所列签约方», .«程序完成或届满未解决», .«任一方请求并通知对方»],
        excluded := [.«小额法院例外成立»] } (reading := .expiryAlone)]
    (needs := ["HKIAC机构仲裁规则"])

-- 人数 · HKIAC受理时，双方对应的效果为独任仲裁
def paragraph_47139 : Clause :=
  clause 47139 "8.7@47139" "46314589b5eef751" [
    express .parties .effect .provider [.«独任仲裁»] { required := [.«HKIAC受理»] }] (sources := [45857])

-- 语言 · HKIAC受理，排除另有约定时，双方对应的效果为香港进行英文仲裁
def paragraph_47259 : Clause :=
  clause 47259 "8.7@47259" "f6ead01d8cc8dd78" [
    express .parties .effect .provider [.«香港进行英文仲裁»]
      { required := [.«HKIAC受理»],
        excluded := [.«另有约定»] }] (sources := [45857])

-- 听审 · 仲裁庭时，第三方可考虑金额案情指令视频或电子听审
def paragraph_47362 : Clause :=
  clause 47362 "8.7@47362" "74c69b86d142d566" [
    express .external .permission .user [.«考虑金额案情指令视频或电子听审»]
      { required := [.«仲裁庭»] }] (sources := [45857])

-- 效力 · HKIAC裁决时，双方对应的效果为裁决终局有拘束力
def paragraph_47543 : Clause :=
  clause 47543 "8.7@47543" "545c4993cf5ef67c" [
    express .parties .effect .provider [.«裁决终局有拘束力»] { required := [.«HKIAC裁决»] },
    express .parties .effect .provider [.«败方负担仲裁费»]
      { required := [.«HKIAC裁决»],
        excluded := [.«裁决另定»] }] (sources := [45857])

-- 执行 · HKIAC裁决时，双方可向有管辖权法院申请执行
def paragraph_47747 : Clause :=
  clause 47747 "8.7@47747" "95636f67264d6b91" [
    express .parties .permission .provider [.«向有管辖权法院申请执行»]
      { required := [.«HKIAC裁决»] }] (sources := [45857])

-- 前置 · 拟依本条仲裁时，双方应仲裁前完整履行非正式程序
def paragraph_47857 : Clause :=
  clause 47857 "8.7.(A)" "598fed74080295df" [
    express .parties .duty .provider [.«仲裁前完整履行非正式程序»] { required := [.«拟依本条仲裁»] },
    express .parties .ban .provider [.«向HKIAC提交仲裁通知»]
      { required := [.«拟依本条仲裁»],
        excluded := [.«完整履行前置程序»] },
    express .authority .permission .provider [.«暂停或驳回仲裁诉讼»] { required := [.«有管辖权», .«未履行先决条件»] },
    express .parties .effect .provider [.«时效及提交期限暂停至一方依E可仲裁»] { required := [.«平台收到实质符合B的争议通知»] }]

-- 通知 · 用户启动非正式程序时，用户应向指定客服邮箱或网站更新指定渠道提交书面争议通知
def paragraph_48756 : Clause :=
  clause 48756 "8.7.(B)" "729ddcc3b5f3abd3" [
    express .user .duty .provider [.«向指定客服邮箱或网站更新指定渠道提交书面争议通知»] { required := [.«用户启动非正式程序»] },
    express .provider .duty .user [.«按指定方式提交书面争议通知»] { required := [.«平台为申请人»] }]

-- 身份 · 作为申请人时，双方应载明全名联系方式及账户标识
def paragraph_49079 : Clause :=
  clause 49079 "8.7.(I)" "bcbb1d327988777a" [
    express .parties .duty .provider [.«载明全名联系方式及账户标识»]
      { required := [.«作为申请人»] }] (sources := [48756])

-- 争议 · 作为申请人时，双方应详述争议与所涉交易商品服务
def paragraph_49169 : Clause :=
  clause 49169 "8.7.(II)" "1153d53b327ada27" [
    express .parties .duty .provider [.«详述争议与所涉交易商品服务»]
      { required := [.«作为申请人»] }] (sources := [48756])

-- 请求 · 作为申请人时，双方应具体列明救济含金钱请求金额
def paragraph_49282 : Clause :=
  clause 49282 "8.7.(III)" "80ec45961a00a168" [
    express .parties .duty .provider [.«具体列明救济含金钱请求金额»]
      { required := [.«作为申请人»] }] (sources := [48756])

-- 依据 · 作为申请人时，双方应列明请求依据含相关订单号或交易日期
def paragraph_49360 : Clause :=
  clause 49360 "8.7.(IV)" "3bc787f7482846ef" [
    express .parties .duty .provider [.«列明请求依据含相关订单号或交易日期»]
      { required := [.«作为申请人»] }] (sources := [48756])

-- 凭证 · 作为申请人时，双方应至少交提交前三十日内生成未编辑订单详情截图或PDF含单号日期描述金额状态
def paragraph_49449 : Clause :=
  clause 49449 "8.7.(V)" "c70c77991ee14431" [
    express .parties .duty .provider [.«至少交提交前三十日内生成未编辑订单详情截图或PDF含单号日期描述金额状态»]
      { required := [.«作为申请人»] },
    express .parties .permission .provider [.«另交书证»] { required := [.«作为申请人»] },
    express .parties .effect .provider [.«通知不完整»]
      { required := [.«缺必需订单详情导出»] }] (sources := [48756])

-- 宣誓 · 作为申请人时，双方应作签名个人宣誓声明
def paragraph_49928 : Clause :=
  clause 49928 "8.7.(VI)" "197884e6ae244d40" [
    express .parties .duty .provider [.«作签名个人宣誓声明»] { required := [.«作为申请人»] }] (sources := [48756])

-- 准确 · 作为申请人时，双方应声明据所知所信真实准确
def paragraph_50028 : Clause :=
  clause 50028 "8.7.(a)" "d4033e8f63f71d51" [
    express .parties .duty .provider [.«声明据所知所信真实准确»]
      { required := [.«作为申请人»] }] (sources := [49928])

-- 转让 · 作为申请人时，双方应声明未为本程序转让请求并披露既往转让资助含律所安排
def paragraph_50133 : Clause :=
  clause 50133 "8.7.(b)" "30b31c50afa83c8f" [
    express .parties .duty .provider [.«声明未为本程序转让请求并披露既往转让资助含律所安排»]
      { required := [.«作为申请人»] }] (sources := [49928])

-- 审核 · 作为申请人时，双方应声明亲阅且准确反映亲身经历
def paragraph_50466 : Clause :=
  clause 50466 "8.7.(c)" "a9f444ec2d7a7610" [
    express .parties .duty .provider [.«声明亲阅且准确反映亲身经历»]
      { required := [.«作为申请人»] }] (sources := [49928])

-- 补正 · 静默拟制仅明指C，起算分回溯收件及审查届满两读
def paragraph_50621 : Clause :=
  clause 50621 "@50621" "581623690f421b53" [
    express .provider .permission .user [.«收件起十四自然日审查完整性»] { required := [.«收到争议通知»] },
    express .provider .duty .user [.«十四自然日内书面列明缺陷»] { required := [.«认定通知不完整»] },
    express .user .permission .provider [.«三十自然日内补正重交»] { required := [.«收到缺陷通知»] },
    express .parties .effect .provider [.«确认期从收到完整含补正通知起»] { required := [.«收到完整通知»] },
    express .parties .effect .provider [.«就C视为完整»] { required := [.«十四自然日内未告缺陷»] },
    express .parties .effect .provider [.«确认期回溯收件»]
      { required := [.«十四自然日内未告缺陷»] } (reading := .originalReceipt),
    express .parties .effect .provider [.«确认期自静默届满»]
      { required := [.«十四自然日内未告缺陷»] } (reading := .silenceExpiry)] (sources := [48756])

-- 缺项 · 缺要求信息含声明不全时，双方对应的效果为通知不完整、不满足本节
def paragraph_51359 : Clause :=
  clause 51359 "@51359" "3f180cb2b7b7b566" [
    express .parties .effect .provider [.«通知不完整», .«不满足本节»]
      { required := [.«缺要求信息含声明不全»] }] (sources := [48756])

-- 协商 · 就C完整，排除选择集中审查时，平台应十四自然日内确认并指定代表
def paragraph_51583 : Clause :=
  clause 51583 "8.7.(C)" "3c308f403887533c" [
    express .provider .duty .user [.«十四自然日内确认并指定代表»]
      { required := [.«就C完整»],
        excluded := [.«选择集中审查»] },
    express .parties .duty .provider [.«确认起六十自然日诚信协商»]
      { required := [.«已确认收件»],
        excluded := [.«集中审查尚未完成»] },
    express .provider .permission .user [.«提出退换补偿额度或其他方案»] { required := [.«协商期内»] },
    express .parties .effect .provider [.«构成实质违约»] { required := [.«未诚信参加含无理拒绝沟通方案»] },
    express .parties .permission .provider [.«后续程序援引抗辩»] { required := [.«对方未诚信参加»] }]

-- 代理 · 平台可由受训争议团队管理程序
def paragraph_52529 : Clause :=
  clause 52529 "8.7.(D)" "fec398cd45811cac" [
    express .provider .permission .user [.«由受训争议团队管理程序»],
    express .parties .noDuty .provider [.«聘律师»] { required := [.«非正式程序»] },
    express .parties .permission .provider [.«自费聘律师»] { required := [.«非正式程序»] }]

-- 完成 · 收件路径赋双方，催告逾期路径明确赋申请人
def paragraph_52884 : Clause :=
  clause 52884 "8.7.(E)" "1992a71b4f71e9ca" [
    express .provider .duty .user [.«发未解决书面完成通知»] { required := [.«协商期满未解»] },
    express .parties .permission .provider [.«进入仲裁»] { required := [.«收到完成通知»] },
    express .user .permission .provider [.«书面催发完成通知»] { required := [.«申请人», .«协商期满十四日仍未发»] },
    express .user .permission .provider [.«进入仲裁»] { required := [.«申请人», .«收催告后十四日仍未发»] },
    express .parties .ban .provider [.«进入仲裁»]
      { excluded := [.«收到完成通知», .«申请人催告例外»] } (reading := .noticeOrDemand)]

-- 集中 · 拟依本条仲裁时，双方应每件独立满足前置要求
def paragraph_53625 : Clause :=
  clause 53625 "8.7.(F)" "c83bc26a50d1eb9f" [
    express .parties .duty .provider [.«每件独立满足前置要求»] { required := [.«拟依本条仲裁»] },
    express .provider .power .user [.«集中审查该三十日通知»]
      { required := [.«已书面通知代理或协调人»],
        alternatives := [.«同所或协调方三十日内至少二十五项», .«申请人并非以自己身份行事的自然人»] }]

-- 确认 · 选择集中审查时，平台应最后一件收件起九十自然日内确认
def paragraph_54315 : Clause :=
  clause 54315 "8.7.(I)@54315" "114988d7da5c7a69" [
    express .provider .duty .user [.«最后一件收件起九十自然日内确认»]
      { required := [.«选择集中审查»] }] (sources := [53625])

-- 起算 · 集中审查尚未完成时，双方对应的效果为全部审完前个案协商期不起算
def paragraph_54466 : Clause :=
  clause 54466 "8.7.(II)@54466" "47815edadb612826" [
    express .parties .effect .provider [.«全部审完前个案协商期不起算»] { required := [.«集中审查尚未完成»] },
    express .parties .effect .provider [.«不满足B»]
      { required := [.«多份通知»],
        alternatives := [.«形式实质大致雷同», .«无个别事实支持»] }] (sources := [53625])

-- 存续 · 双方对应的效果为前置程序义务终止届满后仍存续且不限事件时间
def paragraph_54890 : Clause :=
  clause 54890 "8.7.(G)" "e40aeff3998707ed" [
    express .parties .effect .provider [.«前置程序义务终止届满后仍存续且不限事件时间»]]

-- 集体 · 法律允许，排除参与政府执法时，双方不得以集体合并代表等方式主张
def paragraph_55132 : Clause :=
  clause 55132 "@55132" "d5d7562b00474b96" [
    express .parties .ban .provider [.«以集体合并代表等方式主张»]
      { required := [.«法律允许»],
        excluded := [.«参与政府执法»] },
    express .parties .effect .provider [.«放弃适用所有场所且双方自愿不依赖集体救济承诺»],
    express .parties .effect .provider [.«不阻止参与公权执法»] { required := [.«参与政府执法»] }]

-- 小额 · 小额法院有管辖权且符合金额与事项且真正个别请求，排除多人协调同步提出时，用户可选择小额法院
def paragraph_55925 : Clause :=
  clause 55925 "@55925" "c91734e9e1585d3d" [
    express .user .permission .provider [.«选择小额法院»]
      { required := [.«小额法院有管辖权», .«符合金额与事项», .«真正个别请求»],
        excluded := [.«多人协调同步提出»] },
    express .parties .priority .provider [.«小额例外优先»]
      { required := [.«小额法院例外成立»] }
      (takesPriority := ["小额法院例外"]),
    express .parties .effect .provider [.«回到仲裁程序»]
      { alternatives := [.«小额起诉超限», .«变更后超限», .«法院拒绝或不能审理»] }]
    (needs := ["小额法院例外"])

-- 撤诉 · 已提小额，排除完整履行前置程序时，用户不得自愿撤回后改提仲裁
def paragraph_56540 : Clause :=
  clause 56540 "@56540" "7557063f9580645d" [
    express .user .ban .provider [.«自愿撤回后改提仲裁»]
      { required := [.«已提小额»],
        excluded := [.«完整履行前置程序»] }] (sources := [55925])

-- 多人 · 多人协调同步提出时，双方对应的效果为小额例外不授权
def paragraph_56746 : Clause :=
  clause 56746 "@56746" "c24481ca2814e73d" [
    express .parties .effect .provider [.«小额例外不授权»]
      { required := [.«多人协调同步提出»] }] (sources := [55925])

-- 分割 · 双方对应的效果为仲裁与集体放弃独立
def paragraph_56981 : Clause :=
  clause 56981 "8.10.(A)" "daab1f343918287c" [
    express .parties .effect .provider [.«仲裁与集体放弃独立»],
    express .parties .effect .provider [.«集体放弃仍有效且只可个别主张»]
      { required := [.«仲裁条款全部部分被有权机构判无效不可执行或不适用»] }]

-- 反向 · 集体放弃全部部分被有权机构判无效不可执行或不适用时，双方对应的效果为仲裁仍有效并按约仲裁
def paragraph_57793 : Clause :=
  clause 57793 "8.10.(B)" "d3ae6500496a4756" [
    express .parties .effect .provider [.«仲裁仍有效并按约仲裁»]
      { required := [.«集体放弃全部部分被有权机构判无效不可执行或不适用»] }]

-- 独立 · 双方对应的效果为两项意思独立且本章他项或对特定人案适用失效不影响其余
def paragraph_58227 : Clause :=
  clause 58227 "8.10.(C)" "e5febcdac52b27b2" [
    express .parties .effect .provider [.«两项意思独立且本章他项或对特定人案适用失效不影响其余»]]

-- 存续 · 双方对应的效果为分割约定在终止届满其他项失效时仍适用
def paragraph_58803 : Clause :=
  clause 58803 "8.10.(D)" "5d0f9ed11d04d2c8" [
    express .parties .effect .provider [.«分割约定在终止届满其他项失效时仍适用»]]

-- 强行法 · 双方对应的效果为不限弃强行权利包括惯居消费保护与获授权代政府求民罚、不作限制法定权利解释
def paragraph_59081 : Clause :=
  clause 59081 "@59081" "3d3f2bcab4b2b328" [
    express .parties .effect .provider [.«不限弃强行权利包括惯居消费保护与获授权代政府求民罚», .«不作限制法定权利解释»],
    express .parties .effect .provider [.«冲突条文最小修改其余继续有效»] { required := [.«争议条款与强行法冲突»] }]

-- 语言 · 英文与其他语言版冲突时，双方适用顺序为英文本优先
def paragraph_59825 : Clause :=
  clause 59825 "8.12" "a3f783c8c0061870" [
    express .parties .priority .provider [.«英文本优先»]
      { required := [.«英文与其他语言版冲突»] }
      (takesPriority := ["免费会员协议英文版"])]
    (needs := ["免费会员协议英文版"])

-- 名称 · CIS控股曾用名指向俄站控股
def paragraph_59966 : Clause :=
  clause 59966 "1" "9fb574c80016a0f9" [] (sources := [2767]) (reason := "CIS控股曾用名指向俄站控股")

def agreement : Agreement where
  version := "alibaba-aliexpress-freemembership-us-3cb35ac3dd539197"
  operator := "杭州阿里巴巴广告有限公司、AliExpress E-Commerce One Pte. Ltd.、AliExpress International (United States) Corporation 等按 1.1 分配"
  clauses := [
    paragraph_185, paragraph_688, paragraph_1611, paragraph_1650,
    paragraph_1947, paragraph_2213, paragraph_2483, paragraph_2767,
    paragraph_3298, paragraph_3467, paragraph_3554, paragraph_3639,
    paragraph_3945, paragraph_4061, paragraph_4166, paragraph_4820,
    paragraph_4966, paragraph_5226, paragraph_5325, paragraph_5436,
    paragraph_5595, paragraph_5978, paragraph_6235, paragraph_6485,
    paragraph_6672, paragraph_6912, paragraph_7169, paragraph_7397,
    paragraph_7589, paragraph_7751, paragraph_7908, paragraph_8205,
    paragraph_8477, paragraph_8658, paragraph_8772, paragraph_8924,
    paragraph_9569, paragraph_9761, paragraph_9988, paragraph_10260,
    paragraph_10482, paragraph_10653, paragraph_10986, paragraph_11111,
    paragraph_11298, paragraph_11425, paragraph_11806, paragraph_11864,
    paragraph_12015, paragraph_12878, paragraph_13001, paragraph_13272,
    paragraph_13384, paragraph_13613, paragraph_13720, paragraph_13931,
    paragraph_14033, paragraph_14244, paragraph_14353, paragraph_14638,
    paragraph_14776, paragraph_14993, paragraph_15227, paragraph_15421,
    paragraph_15907, paragraph_15984, paragraph_16199, paragraph_16242,
    paragraph_16357, paragraph_17035, paragraph_17630, paragraph_18259,
    paragraph_19032, paragraph_19270, paragraph_19379, paragraph_19464,
    paragraph_19631, paragraph_21029, paragraph_21469, paragraph_21711,
    paragraph_22058, paragraph_22229, paragraph_22289, paragraph_22404,
    paragraph_22655, paragraph_23123, paragraph_23523, paragraph_24332,
    paragraph_25092, paragraph_25278, paragraph_25635, paragraph_25890,
    paragraph_26116, paragraph_26474, paragraph_27291, paragraph_27414,
    paragraph_27809, paragraph_28301, paragraph_28527, paragraph_28883,
    paragraph_29120, paragraph_29579, paragraph_30033, paragraph_30367,
    paragraph_30836, paragraph_31637, paragraph_32207, paragraph_32848,
    paragraph_33835, paragraph_33994, paragraph_34235, paragraph_34263,
    paragraph_34421, paragraph_34462, paragraph_34657, paragraph_34800,
    paragraph_34928, paragraph_35096, paragraph_35338, paragraph_35591,
    paragraph_35660, paragraph_35953, paragraph_36513, paragraph_37109,
    paragraph_37462, paragraph_37611, paragraph_37727, paragraph_37854,
    paragraph_37951, paragraph_38349, paragraph_38982, paragraph_39228,
    paragraph_39725, paragraph_40011, paragraph_40981, paragraph_41383,
    paragraph_41432, paragraph_41606, paragraph_41693, paragraph_41748,
    paragraph_41845, paragraph_42509, paragraph_42646, paragraph_42688,
    paragraph_42757, paragraph_42825, paragraph_42863, paragraph_43018,
    paragraph_43476, paragraph_43866, paragraph_44128, paragraph_44336,
    paragraph_45144, paragraph_45280, paragraph_45528, paragraph_45857,
    paragraph_47139, paragraph_47259, paragraph_47362, paragraph_47543,
    paragraph_47747, paragraph_47857, paragraph_48756, paragraph_49079,
    paragraph_49169, paragraph_49282, paragraph_49360, paragraph_49449,
    paragraph_49928, paragraph_50028, paragraph_50133, paragraph_50466,
    paragraph_50621, paragraph_51359, paragraph_51583, paragraph_52529,
    paragraph_52884, paragraph_53625, paragraph_54315, paragraph_54466,
    paragraph_54890, paragraph_55132, paragraph_55925, paragraph_56540,
    paragraph_56746, paragraph_56981, paragraph_57793, paragraph_58227,
    paragraph_58803, paragraph_59081, paragraph_59825, paragraph_59966]

end Lean4Terms.Corporations.Alibaba.AliExpress.US.FreeMembership.Effective20260926H3cb35ac3
