import Lean4Terms.Domains.Terms.Agreement

namespace Lean4Terms.Corporations.Alibaba.Amap.CN.Family.Observed20261220Hc09e48b5

open Lean4Terms.Agreements

-- 开启 · 用户应使用时了解并确认所列事项
def paragraph_35 : Clause :=
  clause 35 "@35" "6913c9fc452b66b1" [
    express .user .duty .provider [.«使用时了解并确认所列事项»]]

-- 收集 · 使用家人地图时，平台对应的效果为为安全服务收集设备位置昵称设置等
def paragraph_79 : Clause :=
  clause 79 "1" "3eac4ed8f8ad4ee5" [
    express .provider .effect .user [.«为安全服务收集设备位置昵称设置等»] { required := [.«使用家人地图»] }]

-- 通讯 · 使用家人地图即时通讯时，第三方对应的效果为钉钉提供即时通讯
def paragraph_135 : Clause :=
  clause 135 "2" "70e402fc99f99763" [
    express .external .effect .user [.«钉钉提供即时通讯»] { required := [.«使用家人地图即时通讯»] },
    express .provider .permission .external [.«为安全及即时通讯向钉钉提供设备昵称头像»]
      { required := [.«使用家人地图即时通讯»] },
    express .external .effect .user [.«钉钉收集聊天等使用资料»] { required := [.«使用家人地图即时通讯»] },
    express .external .effect .provider [.«钉钉回传聊天信息»] { required := [.«使用家人地图即时通讯»] },
    express .provider .permission .user [.«为安全客服使用聊天信息»] { required := [.«钉钉回传聊天信息»] }]

-- 登录 · 使用家人地图时，用户应成为已登录高德用户
def paragraph_268 : Clause :=
  clause 268 "3" "146366e8d72b8ad6" [
    express .user .duty .provider [.«成为已登录高德用户»] { required := [.«使用家人地图»] },
    express .provider .effect .user [.«引导注册或登录»]
      { required := [.«使用家人地图»],
        excluded := [.«已注册并登录»] }]

-- 关系 · 已组建家庭时，平台对应的效果为记录家庭关系
def paragraph_333 : Clause :=
  clause 333 "4" "f8019e247cfa5db2" [
    express .provider .effect .user [.«记录家庭关系»] { required := [.«已组建家庭»] },
    express .provider .permission .user [.«定位并向每位家庭成员共享»] { required := [.«已组建家庭», .«开启位置共享»] }]

-- 设置 · 使用家人地图时，用户应设置系统权限
def paragraph_408 : Clause :=
  clause 408 "5" "71b35f2fc0fd32c0" [
    express .user .duty .provider [.«设置系统权限»] { required := [.«使用家人地图»] }]

-- 安卓 · 安卓设备且始终位置权限且后台运行权限含自启电量设置且始终共享位置开关时，用户可能未打开应用也能实时共享
def paragraph_434 : Clause :=
  clause 434 "5(1)" "367073682595fcd6" [
    express .user .possibility .provider [.«未打开应用也能实时共享»]
      { required := [.«安卓设备», .«始终位置权限», .«后台运行权限含自启电量设置», .«始终共享位置开关»] },
    express .provider .effect .user [.«仅运行时含后台可共享»]
      { required := [.«安卓设备», .«已开位置权限», .«开启位置共享»],
        alternatives := [.«仅使用时允许或每次询问», .«已关后台权限»] },
    express .provider .effect .user [.«不能继续位置共享»]
      { required := [.«安卓设备»],
        alternatives := [.«关闭系统定位权限», .«关闭服务位置共享»] }] (sources := [408])

-- 苹果 · 苹果系统设备且始终位置权限且始终共享位置开关时，用户可能未打开应用也能实时共享
def paragraph_686 : Clause :=
  clause 686 "5(2)" "802e0afbcccdcdd8" [
    express .user .possibility .provider [.«未打开应用也能实时共享»]
      { required := [.«苹果系统设备», .«始终位置权限», .«始终共享位置开关»] },
    express .user .possibility .provider [.«打开期间含后台共享»]
      { required := [.«苹果系统设备», .«使用期间定位权限», .«开启位置共享»] },
    express .user .power .provider [.«暂停位置共享»]
      { required := [.«苹果系统设备»],
        alternatives := [.«关闭系统定位权限», .«关闭服务位置共享»] }] (sources := [408])

-- 区域 · 用户可逐一为家人设范围
def paragraph_902 : Clause :=
  clause 902 "6" "e9a626e4afa90b4e" [
    express .user .permission .provider [.«逐一为家人设范围»],
    express .user .possibility .provider [.«收到区域进出提示»] { required := [.«家人进出设定区域»] }]

-- 项目 · 下列为家人地图所列服务
def paragraph_962 : Clause :=
  clause 962 "7" "d4feddd724fd2ff4" [] (reason := "下列为家人地图所列服务")

-- 定位 · 开启位置共享时，用户对应的效果为开启后共享家人位置
def paragraph_976 : Clause :=
  clause 976 "7.i" "e92eb2f604f5bbb7" [
    express .user .effect .provider [.«开启后共享家人位置»] { required := [.«开启位置共享»] },
    express .user .power .provider [.«关闭位置共享»]] (sources := [962])

-- 电量 · 开启低电量提醒时，其他用户可订阅用户低电量提醒
def paragraph_1002 : Clause :=
  clause 1002 "7.ii" "db6a22112b7558db" [
    express .otherUser .permission .provider [.«订阅用户低电量提醒»]
      { required := [.«开启低电量提醒»] }] (sources := [962])

-- 到达 · 已共享位置时，其他用户可为已共享位置设置提醒
def paragraph_1031 : Clause :=
  clause 1031 "7.iii" "632556c849e81c28" [
    express .otherUser .permission .provider [.«为已共享位置设置提醒»] { required := [.«已共享位置»] },
    express .provider .effect .otherUser [.«主动通知添加提醒家人»]
      { required := [.«用户离开或到达设定地»] }] (sources := [962])

-- 平安 · 用户可为自己添加报平安提醒
def paragraph_1088 : Clause :=
  clause 1088 "7.iv" "8a163de7728c0d20" [
    express .user .permission .provider [.«为自己添加报平安提醒»],
    express .provider .effect .otherUser [.«主动通知其余家人»]
      { required := [.«已设报平安», .«用户离开或到达设定地»] }] (sources := [962])

-- 聊天 · 用户可在家庭聊发送文字语音图片
def paragraph_1141 : Clause :=
  clause 1141 "7.v" "c235ca0409a0afe6" [
    express .user .permission .otherUser [.«在家庭聊发送文字语音图片»]] (sources := [962])

-- 行程 · 开启行程共享时，平台对应的效果为向家人共享当日行程
def paragraph_1170 : Clause :=
  clause 1170 "7.vi" "ff3ef8565e5c5b20" [
    express .provider .effect .otherUser [.«向家人共享当日行程»]
      { required := [.«开启行程共享»] }] (sources := [962])

-- 电话 · 用户可通过所绑号码与家人通话
def paragraph_1202 : Clause :=
  clause 1202 "7.vii" "50863ef97d8b0fe1" [
    express .user .permission .otherUser [.«通过所绑号码与家人通话»]] (sources := [962])

-- 运动 · 平台对应的效果为展示统计家人运动、据步数授权骑步导航运动计算步数时长估热量
def paragraph_1232 : Clause :=
  clause 1232 "7@1232" "36ad1ea42c0c3134" [
    express .provider .effect .user [.«展示统计家人运动», .«据步数授权骑步导航运动计算步数时长估热量»],
    express .user .power .provider [.«经家庭设置关闭运动记录共享»]] (sources := [962])

-- 费用 · 平台对应的效果为所列功能免费且未授予任何人获利使用权
def paragraph_1345 : Clause :=
  clause 1345 "7@1345" "70dc93b0b97d89ca" [
    express .provider .effect .user [.«所列功能免费且未授予任何人获利使用权»],
    express .provider .disclaimer .user [.«获利使用相关损失»]
      { required := [.«获利使用导致损失»] }] (sources := [962])

-- 邀请 · 用户可经第三方软件或短信分享链接口令邀请家人
def paragraph_1396 : Clause :=
  clause 1396 "8" "1cc40113c5552904" [
    express .user .permission .provider [.«经第三方软件或短信分享链接口令邀请家人»],
    express .provider .priority .user [.«邀请有效时间依实际展示»]
      (takesPriority := ["一般邀请期限"])]
    (needs := ["一般邀请期限", "邀请时实际有效期"])

-- 纪律 · 使用家庭聊时，用户应遵守法规监管行业公序良俗
def paragraph_1499 : Clause :=
  clause 1499 "9" "448b00adb00fef9c" [
    express .user .duty .provider [.«遵守法规监管行业公序良俗»] { required := [.«使用家庭聊»] },
    express .user .ban .provider [.«传销卖货等交易宣传引导», .«发布传播危害国家淫暴歧视骚扰造假侵犯隐私等违法侵权悖俗内容»]
      { required := [.«使用家庭聊»] },
    express .user .liability .provider [.«自负造成的责任损失»] { required := [.«家庭聊违规致损»] },
    express .provider .power .user [.«不经同意删除所发传播内容»] { required := [.«家庭聊违规»] },
    express .group .power .authority [.«高德及钉钉向公安等机关举报并提供相关信息»] { required := [.«家庭聊违规»] }]

-- 儿童 · 未满十四岁时，未成年人应征询监护人同意后使用
def paragraph_1822 : Clause :=
  clause 1822 "10" "4c6eb62c9922820e" [
    express .minor .duty .provider [.«征询监护人同意后使用»] { required := [.«未满十四岁»] },
    express .provider .effect .user [.«不主动识别儿童年龄»],
    express .guardian .advice .provider [.«指导儿童勿上传真实肖像等»]]

-- 资费 · 使用家人地图时，第三方对应的效果为电信商收流量费
def paragraph_1930 : Clause :=
  clause 1930 "11" "e69427f41f483228" [
    express .external .effect .user [.«电信商收流量费»] { required := [.«使用家人地图»] },
    express .user .advice .provider [.«咨询电信商收费»]]

-- 误差 · 信号网络等客观技术原因时，平台可能位置共享失效或不达预期
def paragraph_1986 : Clause :=
  clause 1986 "12" "97b7cf6f07cea075" [
    express .provider .possibility .user [.«位置共享失效或不达预期»] { required := [.«信号网络等客观技术原因»] },
    express .user .duty .provider [.«不作唯一依据并以实际为准»]]

-- 救济 · 违法等不当行为时，相关主体有权高德与钉钉可用全部法定补救
def paragraph_2053 : Clause :=
  clause 2053 "13" "2be9a2dd53ab6c36" [
    express .group .power .user [.«高德与钉钉可用全部法定补救»] { required := [.«违法等不当行为»] }]

-- 补充 · 未尽事项时，用户被建议查服务条款与隐私政策
def paragraph_2097 : Clause :=
  clause 2097 "14" "714771fd2c0fbead" [
    express .user .advice .provider [.«查服务条款与隐私政策»]
      { required := [.«未尽事项»] }]
    (needs := ["高德服务条款@AGD", "隐私权政策"])

def agreement : Agreement where
  version := "alibaba-amap-family-cn-c09e48b5a3da1bfe"
  operator := "高德地图（家人地图，钉钉提供即时通讯）"
  clauses := [
    paragraph_35, paragraph_79, paragraph_135, paragraph_268,
    paragraph_333, paragraph_408, paragraph_434, paragraph_686,
    paragraph_902, paragraph_962, paragraph_976, paragraph_1002,
    paragraph_1031, paragraph_1088, paragraph_1141, paragraph_1170,
    paragraph_1202, paragraph_1232, paragraph_1345, paragraph_1396,
    paragraph_1499, paragraph_1822, paragraph_1930, paragraph_1986,
    paragraph_2053, paragraph_2097]

end Lean4Terms.Corporations.Alibaba.Amap.CN.Family.Observed20261220Hc09e48b5
