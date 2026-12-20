import Lean4Terms.Domains.Terms.Agreement

namespace Lean4Terms.Corporations.Alibaba.Amap.CN.AccountPrivacy.Effective20260907Hd6769f45

open Lean4Terms.Agreements

-- 同意 · 平台对应的效果为适用网站客户端小程序及新形态账号服务
def paragraph_85 : Clause :=
  clause 85 "@85" "211eef3bb7ea0eca" [
    express .provider .effect .user [.«适用网站客户端小程序及新形态账号服务»],
    express .user .effect .provider [.«已知所需信息并授权相应收集使用»] { required := [.«同意本规则»] },
    express .user .duty .provider [.«使用前阅读理解重点条款并同意»]]

-- 范围 · 平台对应的效果为服务随版本设备国家地区有差异
def paragraph_315 : Clause :=
  clause 315 "@315" "a32cdafc425df60c" [
    express .provider .effect .user [.«服务随版本设备国家地区有差异»],
    express .parties .effect .provider [.«相应功能与信息条款不适用»] { required := [.«版本设备或地区未提供该功能»] }]

-- 引用 · 境内用户时，双方对应的效果为客服安全权利存储等通用事项及未尽处适用境内基本隐私政策
def paragraph_431 : Clause :=
  clause 431 "@431" "d5e2f805ef64ccf0" [
    express .parties .effect .provider [.«客服安全权利存储等通用事项及未尽处适用境内基本隐私政策»] { required := [.«境内用户»] },
    express .parties .effect .provider [.«客服安全权利存储等通用事项及未尽处适用境外基本隐私政策»]
      { required := [.«境外用户含港澳台»] }]
    (needs := ["高德地图基本功能隐私政策@AGP", "境外基本功能隐私政策"])

-- 可用性 · 使用相应功能时，用户应授权收集使用相关信息
def paragraph_704 : Clause :=
  clause 704 "@704" "5e68fadaece0b5c1" [
    express .user .duty .provider [.«授权收集使用相关信息»] { required := [.«使用相应功能»] },
    express .user .effect .provider [.«无法正常使用相应产品服务»]
      { required := [.«拒绝提供相应信息»],
        excluded := [.«已说明拒绝部分信息不影响»] },
    express .provider .duty .user [.«说明例外»] { required := [.«拒绝部分信息不影响»] }]

-- 登录 · 用户可注册登录高德账号
def paragraph_841 : Clause :=
  clause 841 "@841" "d6249dc455057790" [
    express .user .permission .provider [.«注册登录高德账号»]]

-- 手机 · 手机号注册登录或一键登录或绑定手机号时，平台对应的效果为收集手机号
def paragraph_883 : Clause :=
  clause 883 "1(1)" "9d0fd87ddfa16997" [
    express .provider .effect .user [.«收集手机号»] { alternatives := [.«手机号注册登录», .«一键登录», .«绑定手机号»] },
    express .provider .effect .user [.«收集手机号掩码»] { required := [.«一键登录»] }] (sources := [841])

-- 第三方 · 用户授权，第三方账号登录或绑定第三方账号时，平台对应的效果为收集第三方注册资料含部分昵称头像供登录找回及预订
def paragraph_940 : Clause :=
  clause 940 "1(2)" "3f1cd19823be98e6" [
    express .provider .effect .user [.«收集第三方注册资料含部分昵称头像供登录找回及预订»]
      { required := [.«用户授权»],
        alternatives := [.«第三方账号登录», .«绑定第三方账号»] }] (sources := [841])

-- 邮箱 · 邮箱注册登录或绑定邮箱时，平台对应的效果为收集邮箱为必要信息
def paragraph_1048 : Clause :=
  clause 1048 "1(3)" "87b512dc5f680cb5" [
    express .provider .effect .user [.«收集邮箱为必要信息»]
      { alternatives := [.«邮箱注册登录», .«绑定邮箱»] }] (sources := [841])

-- 凭据 · 用户可设置密码
def paragraph_1106 : Clause :=
  clause 1106 "1(4)" "1316d8047bd6a2c8" [
    express .user .permission .provider [.«设置密码»],
    express .provider .effect .user [.«收集账号名及密码»] { required := [.«选择密码登录»] }] (sources := [841])

-- 输出 · 需登录或绑定高德的第三方服务且用户授权时，平台可按授权提供昵称头像及约定信息
def paragraph_1154 : Clause :=
  clause 1154 "1(5)" "606db4598acadc52" [
    express .provider .permission .external [.«按授权提供昵称头像及约定信息»]
      { required := [.«需登录或绑定高德的第三方服务», .«用户授权»] }] (sources := [841])

-- 同步 · 高德账号跨设备或应用登录时，平台对应的效果为跨端同步账号搜索收藏地址行程车辆等使用信息且内容依服务而异
def paragraph_1228 : Clause :=
  clause 1228 "1(6)" "0a82f7caf6c71dc4" [
    express .provider .effect .user [.«跨端同步账号搜索收藏地址行程车辆等使用信息且内容依服务而异»]
      { required := [.«高德账号跨设备或应用登录»] },
    express .user .permission .provider [.«自选同步兴趣点规划路线等»]
      { required := [.«高德账号跨设备或应用登录»] }] (sources := [841])

-- 展示 · 平台对应的效果为按成长规则及服务资料确定等级成就权益、公开账号等级成就
def paragraph_1444 : Clause :=
  clause 1444 "1(7)" "650242a13c652851" [
    express .provider .effect .user [.«按成长规则及服务资料确定等级成就权益», .«公开账号等级成就»]] (sources := [841])
    (needs := ["用户成长规则"])

-- 资料 · 注册登录成功时，用户可自愿完善档案或上传图片生成二维形象
def paragraph_1517 : Clause :=
  clause 1517 "2(1)" "fdbccb9b1a1f758e" [
    express .user .permission .provider [.«自愿完善档案或上传图片生成二维形象»] { required := [.«注册登录成功»] },
    express .provider .effect .user [.«用于主页活动展示及权益发放», .«昵称头像公开»] { required := [.«用户提交相应资料»] }]

-- 关注 · 使用账号关注时，平台对应的效果为收集非必要关注被关注及好友关系、依据互动和关系推荐用户
def paragraph_1629 : Clause :=
  clause 1629 "2(2)" "3635fb6b9e5d2801" [
    express .provider .effect .user [.«收集非必要关注被关注及好友关系», .«依据互动和关系推荐用户»]
      { required := [.«使用账号关注»] }]

-- 主页 · 平台对应的效果为个人主页展示资料账号记录粉丝及关注等
def paragraph_1733 : Clause :=
  clause 1733 "2(3)" "2e3c5bbe1f0ff88d" [
    express .provider .effect .user [.«个人主页展示资料账号记录粉丝及关注等»],
    express .user .permission .provider [.«经主页或头像查看管理»]]

-- 默认 · 平台对应的效果为默认公开资料及部分记录含注册日期贡献评论指南路况问答
def paragraph_1819 : Clause :=
  clause 1819 "2(4)" "2e7cfdb4437e9e06" [
    express .provider .effect .user [.«默认公开资料及部分记录含注册日期贡献评论指南路况问答»],
    express .otherUser .permission .provider [.«点击头像查看他人主页»],
    express .user .power .provider [.«修改默认公开状态»]] (sources := [1733])

-- 核验 · 使用特定功能时，平台对应的效果为为监管安全反诈等收集非必要验证信息
def paragraph_1932 : Clause :=
  clause 1932 "@1932" "9947ee595edfb112" [
    express .provider .effect .user [.«为监管安全反诈等收集非必要验证信息»] { required := [.«使用特定功能»] },
    express .provider .possibility .user [.«委托第三方核验实名»] { required := [.«实名认证»] },
    express .provider .ban .user [.«用于实名及法定用途以外目的»] { excluded := [.«用户明示授权»] },
    express .user .permission .provider [.«拒绝提供»],
    express .user .possibility .provider [.«无法使用需实名功能»] { required := [.«拒绝提供验证信息»] },
    express .user .effect .provider [.«不影响使用其他功能»] { required := [.«拒绝提供验证信息»] }]

-- 申诉 · 使用申诉找回时，平台对应的效果为按路径收集使用手机邮箱昵称免密协议号订单及实名资料等
def paragraph_2175 : Clause :=
  clause 2175 "3(1)" "8670f3e3dc2ee0bc" [
    express .provider .effect .user [.«按路径收集使用手机邮箱昵称免密协议号订单及实名资料等»] { required := [.«使用申诉找回»] },
    express .provider .permission .user [.«以手机号实名信息经第三方认证核实身份号码»]
      { required := [.«使用申诉找回»] }] (sources := [1932])

-- 认证 · 开放平台实名或位置标注认领或其他身份认证时，平台对应的效果为收集本人或上传联系人管理员的姓名证件联系方式照片位置等
def paragraph_2323 : Clause :=
  clause 2323 "3(2)" "4979e609d47b1d94" [
    express .provider .effect .user [.«收集本人或上传联系人管理员的姓名证件联系方式照片位置等»]
      { alternatives := [.«开放平台实名», .«位置标注认领», .«其他身份认证»] },
    express .provider .possibility .user [.«接入支付宝实名服务»] { required := [.«认证时»] },
    express .external .effect .user [.«收集姓名身份证号及人脸照片»] { required := [.«接入支付宝认证»] },
    express .provider .effect .user [.«依类型收集企业执照授权门脸及法代持证照等»]
      { required := [.«选择相关企业认证»] }] (sources := [1932])

-- 保护 · 平台应遵循本规则及适用基本隐私政策收集存储保护使用
def paragraph_2531 : Clause :=
  clause 2531 "@2531" "77753075d80c357b" [
    express .provider .duty .user [.«遵循本规则及适用基本隐私政策收集存储保护使用»]] (sources := [431])

def agreement : Agreement where
  version := "alibaba-amap-accountprivacy-cn-d6769f4548db1fcb"
  operator := "高德（按具体账号服务）"
  clauses := [
    paragraph_85, paragraph_315, paragraph_431, paragraph_704,
    paragraph_841, paragraph_883, paragraph_940, paragraph_1048,
    paragraph_1106, paragraph_1154, paragraph_1228, paragraph_1444,
    paragraph_1517, paragraph_1629, paragraph_1733, paragraph_1819,
    paragraph_1932, paragraph_2175, paragraph_2323, paragraph_2531]

end Lean4Terms.Corporations.Alibaba.Amap.CN.AccountPrivacy.Effective20260907Hd6769f45
