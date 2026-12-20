import Lean4Terms.Domains.Terms.Agreement

namespace Lean4Terms.Corporations.Alibaba.Amap.CN.Group.Effective20230925H18119677

open Lean4Terms.Agreements

-- 群组 · 平台对应的效果为支持多人多组共享位置标记路线足迹分享及同目的地导航
def paragraph_81 : Clause :=
  clause 81 "@81" "1ae8f06373be191d" [
    express .provider .effect .user [.«支持多人多组共享位置标记路线足迹分享及同目的地导航»]]

-- 同意 · 平台对应的效果为适用客户端等群组附加功能
def paragraph_181 : Clause :=
  clause 181 "@181" "c587ae2dafa0e3b8" [
    express .provider .effect .user [.«适用客户端等群组附加功能»],
    express .user .effect .provider [.«了解功能和必要信息并授权收集使用»] { required := [.«同意群组规则»] },
    express .user .duty .provider [.«详细阅读理解重点条款同意后使用»]]

-- 引用 · 双方对应的效果为通用规则合作转移权利存储保护等及未尽事项适用基本隐私政策
def paragraph_399 : Clause :=
  clause 399 "@399" "0106a8615c6117ea" [
    express .parties .effect .provider [.«通用规则合作转移权利存储保护等及未尽事项适用基本隐私政策»]]
    (needs := ["高德地图基本功能隐私政策@AGP"])

-- 登录 · 使用群组服务时，用户应先登录再用群组
def paragraph_615 : Clause :=
  clause 615 "@615" "ba44debf53bcaab6" [
    express .user .duty .provider [.«先登录再用群组»] { required := [.«使用群组服务»] },
    express .provider .effect .user [.«必要收集手机掩码及第三方昵称头像等»] { required := [.«经高德账号注册登录群组»] }]

-- 必要 · 使用群组服务时，平台对应的效果为为安全服务收集账号头像昵称设置群名社交关系与标记路线足迹等
def paragraph_697 : Clause :=
  clause 697 "@697" "d176d138003a3116" [
    express .provider .effect .user [.«为安全服务收集账号头像昵称设置群名社交关系与标记路线足迹等»] { required := [.«使用群组服务»] }]

-- 互动 · 使用群组互动时，第三方对应的效果为钉钉提供互动并收集聊天等信息
def paragraph_792 : Clause :=
  clause 792 "@792" "4b072bb417d85b62" [
    express .external .effect .user [.«钉钉提供互动并收集聊天等信息»] { required := [.«使用群组互动»] },
    express .external .effect .provider [.«钉钉回传聊天信息»] { required := [.«使用群组互动»] },
    express .provider .permission .user [.«为安全客服使用聊天信息»] { required := [.«钉钉回传聊天信息»] }]

-- 同步 · 高德账号跨设备或应用登录时，平台对应的效果为账号及群组信息跨端同步且具体依服务
def paragraph_874 : Clause :=
  clause 874 "@874" "7881ad3c3d4aefd0" [
    express .provider .effect .user [.«账号及群组信息跨端同步且具体依服务»] { required := [.«高德账号跨设备或应用登录»] }]

-- 共享 · 用户有权选择是否共享位置
def paragraph_1008 : Clause :=
  clause 1008 "@1008" "3b216c30923df198" [
    express .user .power .provider [.«选择是否共享位置»],
    express .provider .effect .user [.«收集动态位置»] { required := [.«使用群组位置共享»] },
    express .user .effect .provider [.«无法完整使用位置共享»] { excluded := [.«开启定位权限»] },
    express .user .effect .provider [.«无法完整使用位置共享»] { excluded := [.«开启群组共享开关»] },
    express .user .permission .provider [.«使用群组其他功能»] { excluded := [.«开启群组共享开关»] },
    express .provider .effect .user [.«自动执行位置共享»] { required := [.«开启定位权限», .«开启群组共享开关»] },
    express .provider .effect .user [.«后台持续记录位置»]
      { required := [.«开启定位权限», .«开启群组共享开关», .«特殊类型群组»] }]
    (needs := ["系统权限提示及产品前端展示"])

-- 车牌 · 主动填写车牌时，平台对应的效果为为识别收集车牌
def paragraph_1293 : Clause :=
  clause 1293 "@1293" "5860dccc2b5ff31a" [
    express .provider .effect .user [.«为识别收集车牌»] { required := [.«主动填写车牌»] }]

-- 邀请 · 邀请好友入群时，用户可经第三方软件短信等分享链接口令
def paragraph_1322 : Clause :=
  clause 1322 "@1322" "46a3078a0a40c7dc" [
    express .user .permission .provider [.«经第三方软件短信等分享链接口令»] { required := [.«邀请好友入群»] },
    express .provider .effect .user [.«邀请有效期依实际情况»],
    express .provider .effect .user [.«调用剪切板功能»] { required := [.«读取分享口令»] },
    express .user .power .provider [.«关闭剪切板使用»],
    express .user .effect .provider [.«口令功能无法正常使用»] { required := [.«关闭剪切板使用»] }]

-- 合作 · 为安全及提供互动交流时，平台可向钉钉提供账号ID和设备标识昵称头像群组成员关系
def paragraph_1519 : Clause :=
  clause 1519 "@1519" "783a5e6787c744e4" [
    express .provider .permission .external [.«向钉钉提供账号ID和设备标识昵称头像群组成员关系»]
      { required := [.«为安全及提供互动交流»] }]

-- 上限 · 平台对应的效果为限制创建加入的群组和人数
def paragraph_1596 : Clause :=
  clause 1596 "1" "a9ad2768d6563796" [
    express .provider .effect .user [.«限制创建加入的群组和人数»],
    express .provider .priority .user [.«数量按产品展示»]
      (takesPriority := ["一般数量说明"])]
    (needs := ["一般数量说明", "产品人数展示"])

-- 入口 · 第三方链接申请入群时，平台对应的效果为判断注册登录定位权限等
def paragraph_1639 : Clause :=
  clause 1639 "2" "b1e04f2913b082df" [
    express .provider .effect .user [.«判断注册登录定位权限等»] { required := [.«第三方链接申请入群»] },
    express .provider .effect .user [.«引导补充开启»]
      { required := [.«第三方链接申请入群»],
        excluded := [.«符合要求»] }]

-- 实时 · 开启定位权限且开启群组共享开关，使用群组服务或使用涉及定位权限功能时，平台对应的效果为使用期间实时向他人共享位置
def paragraph_1736 : Clause :=
  clause 1736 "3" "383ac60dd0141129" [
    express .provider .effect .otherUser [.«使用期间实时向他人共享位置»]
      { required := [.«开启定位权限», .«开启群组共享开关»],
        alternatives := [.«使用群组服务», .«使用涉及定位权限功能»] },
    express .user .advice .provider [.«审慎使用»]]

-- 纪律 · 使用群组服务时，用户应遵守法规行业公序维护国家安全和正确反映版图
def paragraph_1814 : Clause :=
  clause 1814 "4" "047d7e582c5078f4" [
    express .user .duty .provider [.«遵守法规行业公序维护国家安全和正确反映版图»] { required := [.«使用群组服务»] },
    express .user .ban .provider [.«传销卖货等交易宣传引导», .«标记展示传播违法侵权悖俗等内容»] { required := [.«使用群组服务»] },
    express .user .liability .provider [.«自担造成的损失及责任»] { required := [.«群组违规致损»] },
    express .provider .power .user [.«不经同意删违规内容»] { required := [.«群组违规»] },
    express .group .power .authority [.«高德及钉钉向公安等机关举报并提供相关信息»] { required := [.«群组违规»] }]

-- 群主 · 群主时，用户应依法依约履行管理规范信息发布
def paragraph_2162 : Clause :=
  clause 2162 "5" "6b9e2cfb95efddd9" [
    express .user .duty .provider [.«依法依约履行管理规范信息发布»] { required := [.«群主»] },
    express .user .duty .provider [.«立即处理成员违法违规»] { required := [.«群主», .«成员违法违规»] }]

-- 许可 · 群组标记位置路线足迹等用户内容时，平台可永久全球免费可转让可分许可不可撤销非排他使用、持有存储传输复制修改翻译改编汇编衍生、传播发行出版公开演示展示分发分许可及其他合法使用
def paragraph_2259 : Clause :=
  clause 2259 "6" "e6d2d1247575b28d" [
    express .provider .permission .user [.«永久全球免费可转让可分许可不可撤销非排他使用», .«持有存储传输复制修改翻译改编汇编衍生», .«传播发行出版公开演示展示分发分许可及其他合法使用»]
      { required := [.«群组标记位置路线足迹等用户内容»] }]

-- 费用 · 使用群组服务时，第三方对应的效果为电信商收流量费
def paragraph_2480 : Clause :=
  clause 2480 "7" "2562e392f48e0905" [
    express .external .effect .user [.«电信商收流量费»] { required := [.«使用群组服务»] },
    express .user .advice .provider [.«咨询电信商收费»]]

-- 商业 · 平台对应的效果为群组服务免费且未授权获利使用
def paragraph_2535 : Clause :=
  clause 2535 "8" "3682bb0da8bf4a77" [
    express .provider .effect .user [.«群组服务免费且未授权获利使用»],
    express .provider .disclaimer .user [.«获利使用相关损失»] { required := [.«获利使用导致损失»] }]

-- 提示 · 信号网络等客观技术原因时，平台可能位置共享失效或不达预期
def paragraph_2587 : Clause :=
  clause 2587 "9" "bd55da8149367e67" [
    express .provider .possibility .user [.«位置共享失效或不达预期»] { required := [.«信号网络等客观技术原因»] },
    express .user .duty .provider [.«不作唯一依据并以实际为准»]]

-- 处置 · 平台有权监督使用行为并按协议要求安全审核
def paragraph_2655 : Clause :=
  clause 2655 "10" "ae3a2a6cc4d2907d" [
    express .provider .power .user [.«监督使用行为并按协议要求安全审核»],
    express .provider .power .user [.«警告限功封号等», .«暂停群主管理取消建群资格», .«强制解散群组»]
      { alternatives := [.«平台发现用户群组违规», .«用户举报用户群组违规»] } (reading := .reportSuffices),
    express .provider .power .user [.«警告限功封号等», .«暂停群主管理取消建群资格», .«强制解散群组»]
      { required := [.«群组违规»],
        alternatives := [.«平台发现用户群组违规», .«用户举报用户群组违规»] } (reading := .violationRequired),
    express .provider .power .user [.«保留全部法定补救权利»] { required := [.«违法等不当行为»] }]

def agreement : Agreement where
  version := "alibaba-amap-group-cn-18119677aecd7416"
  operator := "高德（群组服务，互动交流由钉钉提供）"
  clauses := [
    paragraph_81, paragraph_181, paragraph_399, paragraph_615,
    paragraph_697, paragraph_792, paragraph_874, paragraph_1008,
    paragraph_1293, paragraph_1322, paragraph_1519, paragraph_1596,
    paragraph_1639, paragraph_1736, paragraph_1814, paragraph_2162,
    paragraph_2259, paragraph_2480, paragraph_2535, paragraph_2587,
    paragraph_2655]

end Lean4Terms.Corporations.Alibaba.Amap.CN.Group.Effective20230925H18119677
