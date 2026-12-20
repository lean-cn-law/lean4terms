import Lean4Terms.Domains.Terms.Agreement

namespace Lean4Terms.Corporations.Alibaba.Quark.CN.CarbonPrivacy.Effective20230606Hed29f6af

open Lean4Terms.Agreements

-- 目的 · 平台应依法采取安全保护措施
def paragraph_56 : Clause :=
  clause 56 "@56" "9829a3ed6b09d642" [
    express .provider .duty .user [.«依法采取安全保护措施»]]

-- 阅读 · 用户应先细读理解重点条款并同意后使用
def paragraph_272 : Clause :=
  clause 272 "@272" "c955cdc382f5ba45" [
    express .user .duty .provider [.«先细读理解重点条款并同意后使用»],
    express .provider .effort .user [.«通俗解释术语»],
    express .provider .duty .user [.«即时告知及更新说明用途范围方式»] { required := [.«特定场景»] },
    express .parties .effect .provider [.«即时告知和更新说明并入同效»],
    express .user .permission .provider [.«联系咨询建议»]]

-- 同意 · 用户对应的效果为同意仅及必要信息处理
def paragraph_525 : Clause :=
  clause 525 "@525" "0baa0f58a2786f37" [
    express .user .effect .provider [.«同意仅及必要信息处理»],
    express .provider .duty .user [.«依实际使用单独征得同意»]
      { alternatives := [.«开启附加功能», .«处理非必要信息», .«处理敏感信息»] }]

-- 范围 · 双方对应的效果为适用于碳账户小程序网页和未来形态
def paragraph_770 : Clause :=
  clause 770 "@770" "36edc5261bfc0fa4" [
    express .parties .effect .provider [.«适用于碳账户小程序网页和未来形态»],
    express .parties .effect .provider [.«单独政策适用其对应产品»] { required := [.«单设隐私政策»] }]

-- 外部 · 排除本政策说明的收集使用时，双方对应的效果为第三方服务依另行说明规则
def paragraph_868 : Clause :=
  clause 868 "@868" "4ce0623b9c880166" [
    express .parties .effect .provider [.«第三方服务依另行说明规则»] { excluded := [.«本政策说明的收集使用»] },
    express .user .advice .provider [.«查阅第三方规则谨慎提供信息»],
    express .provider .disclaimer .user [.«第三方收存用信息责任»]
      { required := [.«在法律允许范围»] }]
    (needs := ["第三方服务规则"])

-- 引入 · 下分必要与附加的收集使用
def paragraph_1232 : Clause :=
  clause 1232 "@1232" "397fa3f02fbd3f22" [] (reason := "下分必要与附加的收集使用")

-- 必要 · 提供基本功能或履行法定义务时，用户应授权收集使用必要信息
def paragraph_1275 : Clause :=
  clause 1275 "1" "e25727a4f77312ed" [
    express .user .duty .provider [.«授权收集使用必要信息»] { alternatives := [.«提供基本功能», .«履行法定义务»] },
    express .user .effect .provider [.«无法正常使用相应服务»] { required := [.«拒供必要信息»] }] (sources := [1232])

-- 可选 · 用户可单独选择是否同意附加功能信息收集使用
def paragraph_1361 : Clause :=
  clause 1361 "2" "435169dfc1069dd1" [
    express .user .permission .provider [.«单独选择是否同意附加功能信息收集使用»],
    express .user .effect .provider [.«无法正常使用或达到预期效果且基本功能不受影响»]
      { required := [.«拒供附加信息»] }] (sources := [1232])

-- 差异 · 双方对应的效果为功能与收集类型范围依具体产品功能
def paragraph_1461 : Clause :=
  clause 1461 "2@1461" "cedd27523db78590" [
    express .parties .effect .provider [.«功能与收集类型范围依具体产品功能»]]

-- 引入 · 下列为具体服务场景
def paragraph_1583 : Clause :=
  clause 1583 "2@1583" "a7519d2fe8f88c6e" [] (reason := "下列为具体服务场景")

-- 注册 · 注册碳账户时，用户应提供手机号
def paragraph_1612 : Clause :=
  clause 1612 "@1612" "94cde304bb6a2a09" [
    express .user .duty .provider [.«提供手机号»] { required := [.«注册碳账户»] },
    express .user .effect .provider [.«无法注册碳账户只可浏览»] { required := [.«拒供手机号»] }]

-- 授权 · 单独同意时，平台可能向第三方提供账户信息供注册登录
def paragraph_1693 : Clause :=
  clause 1693 "@1693" "e739bce8d2a6a4ad" [
    express .provider .possibility .user [.«向第三方提供账户信息供注册登录»] { required := [.«单独同意»] },
    express .provider .possibility .user [.«取得第三方账户信息绑定碳账户»] { required := [.«取得用户授权»] },
    express .provider .duty .user [.«限授权范围使用信息»],
    express .user .permission .provider [.«经碳账户更多我的绑定账号解绑第三方»],
    express .user .duty .provider [.«绑定手机号»] { required := [.«首次第三方授权登录»] },
    express .user .possibility .provider [.«无法正常登录»] { required := [.«首次第三方授权登录», .«拒供手机号»] },
    express .user .effect .provider [.«登录失败仍可浏览»] { required := [.«首次第三方授权登录», .«拒供手机号»] }]

-- 展示 · 已有碳账户时，平台可能显示个人信息设置积分账单
def paragraph_2033 : Clause :=
  clause 2033 "@2033" "af9d5b6d96a7b0d5" [
    express .provider .possibility .user [.«显示个人信息设置积分账单»] { required := [.«已有碳账户»] }]

-- 校验 · 平台可能依所供信息核验身份
def paragraph_2116 : Clause :=
  clause 2116 "@2116" "cf107dcdb6d97cbe" [
    express .provider .possibility .user [.«依所供信息核验身份»]]

-- 减碳 · 登录碳账户且开启低碳空间时，用户可选择减碳行为并查明细
def paragraph_2177 : Clause :=
  clause 2177 "@2177" "1b7a851360d4543c" [
    express .user .permission .provider [.«选择减碳行为并查明细»] { required := [.«登录碳账户», .«开启低碳空间»] },
    express .provider .effect .user [.«收集开通日起日志含时间状态减碳量供发放统计展示»]
      { required := [.«登录碳账户», .«开启低碳空间», .«参与减碳»] }]

-- 兑换 · 注册或登录时，用户可用低碳能量兑换权益
def paragraph_2402 : Clause :=
  clause 2402 "@2402" "eb41ddc308941013" [
    express .user .permission .provider [.«用低碳能量兑换权益»] { required := [.«注册或登录»] },
    express .provider .possibility .user [.«收集夸克账户ID»] { required := [.«兑换权益»] },
    express .user .possibility .provider [.«无法兑换»] { required := [.«拒供账户ID»] }]

-- 联系 · 联系平台或申请纠纷处理时，用户应提供核验身份必要个人信息
def paragraph_2509 : Clause :=
  clause 2509 "@2509" "5ea03aac63c48d7c" [
    express .user .duty .provider [.«提供核验身份必要个人信息»] { alternatives := [.«联系平台», .«申请纠纷处理»] }]

-- 保存 · 平台可能保存沟通记录账号证明资料和联系方式等供处理问题
def paragraph_2564 : Clause :=
  clause 2564 "@2564" "34bd5cb7170cddfd" [
    express .provider .possibility .user [.«保存沟通记录账号证明资料和联系方式等供处理问题»]]

-- 质量 · 合理服务及改进需要时，平台可能使用客服及调查等其他信息
def paragraph_2663 : Clause :=
  clause 2663 "@2663" "c61e4182d0271807" [
    express .provider .possibility .user [.«使用客服及调查等其他信息»] { required := [.«合理服务及改进需要»] }]

-- 消息 · 平台可能经联系方式发送多类通知、短信电话弹窗等推送商业信息
def paragraph_2751 : Clause :=
  clause 2751 "@2751" "a8351953b434772f" [
    express .provider .possibility .user [.«经联系方式发送多类通知», .«短信电话弹窗等推送商业信息»],
    express .user .permission .provider [.«短信邮件客服退订关闭商业及商品服务信息», .«按钮关闭弹窗»]]

-- 排行 · 参加活动时，平台可能收集使用联系方式浏览记录等用于报名领取权益
def paragraph_3001 : Clause :=
  clause 3001 "@3001" "dc8f69ca04d6eb66" [
    express .provider .possibility .user [.«收集使用联系方式浏览记录等用于报名领取权益»] { required := [.«参加活动»] },
    express .provider .duty .user [.«另告知范围并征得同意»] { required := [.«活动收集使用信息»] }]

-- 利用 · 平台可能用活动资料研发改进统计分析加工
def paragraph_3112 : Clause :=
  clause 3112 "@3112" "4077a43ccc973baa" [
    express .provider .possibility .user [.«用活动资料研发改进统计分析加工»],
    express .provider .possibility .user [.«作其他用途»] { required := [.«用户同意»] }]

-- 分享 · 分享信息或接收分享或参加活动时，平台对应的效果为读剪贴板判断链接
def paragraph_3182 : Clause :=
  clause 3182 "@3182" "6a920579c657cd3c" [
    express .provider .effect .user [.«读剪贴板判断链接»] { alternatives := [.«分享信息», .«接收分享», .«参加活动»] },
    express .provider .ban .user [.«上传剪贴板内容»] { excluded := [.«本地识别分享组队等指令»] },
    express .provider .ban .user [.«收集存储剪贴板其他信息»],
    express .provider .effect .user [.«单独剪贴板不能识别身份»],
    express .provider .possibility .user [.«为分享或接收图片读相册»]]

-- 风险 · 平台对应的效果为嵌关联公司安全SDK收集设备服务日志
def paragraph_3369 : Clause :=
  clause 3369 "@3369" "457c6e31b5a730b1" [
    express .provider .effect .user [.«嵌关联公司安全SDK收集设备服务日志»],
    express .provider .possibility .user [.«整合会员交易设备日志与合法共享信息风控核验»],
    express .provider .duty .user [.«依法必要记录审计分析处置»]]

-- 附加 · 提供附加功能时，平台可能通过系统权限收集使用信息
def paragraph_3691 : Clause :=
  clause 3691 "@3691" "0b5f29b1d09cd10e" [
    express .provider .possibility .user [.«通过系统权限收集使用信息»] { required := [.«提供附加功能»] },
    express .user .effect .provider [.«不影响基本服务»] { required := [.«拒开权限»] },
    express .user .possibility .provider [.«无法享受附加体验»] { required := [.«拒开权限»] }]

-- 标识 · 平台可能发送Cookie等识别存储访问情况用于安全效率等
def paragraph_3837 : Clause :=
  clause 3837 "@3837" "54fb2286f2399bff" [
    express .provider .possibility .user [.«发送Cookie等识别存储访问情况用于安全效率等»],
    express .provider .ban .user [.«用Cookie作政策外目的»]]

-- 他人 · 提供其他用户个人信息时，用户应事先获得合法授权
def paragraph_4101 : Clause :=
  clause 4101 "@4101" "c216537ab8452491" [
    express .user .duty .provider [.«事先获得合法授权»] { required := [.«提供其他用户个人信息»] }]

-- 新用 · 改作政策未列用途或改变收集特定目的时，平台应事先获同意
def paragraph_4152 : Clause :=
  clause 4152 "@4152" "e0b7fda414c72b8c" [
    express .provider .duty .user [.«事先获同意»] { alternatives := [.«改作政策未列用途», .«改变收集特定目的»] }]

-- 合作 · 与合作方合作时，平台应遵守下列数据合作原则
def paragraph_4257 : Clause :=
  clause 4257 "@4257" "82e0e25d711f1a5a" [
    express .provider .duty .user [.«遵守下列数据合作原则»] { required := [.«与合作方合作»] }]

-- 必要 · 与合作方合作时，平台应合法基础目的正当并最小处理
def paragraph_4276 : Clause :=
  clause 4276 "1)" "98a213177d816a7c" [
    express .provider .duty .user [.«合法基础目的正当并最小处理»]
      { required := [.«与合作方合作»] }] (sources := [4257])

-- 决定 · 与合作方合作时，平台应尊重用户知情与决定权
def paragraph_4328 : Clause :=
  clause 4328 "2)" "75a66469da8998be" [
    express .provider .duty .user [.«尊重用户知情与决定权»] { required := [.«与合作方合作»] }] (sources := [4257])

-- 评估 · 与合作方合作时，平台应保障安全审查目的和能力要求遵约
def paragraph_4378 : Clause :=
  clause 4378 "3)" "d80adf539a5f4c98" [
    express .provider .duty .user [.«保障安全审查目的和能力要求遵约»]
      { required := [.«与合作方合作»] }] (sources := [4257])

-- 主体 · 合作方包含提供相应服务的关联方和第三方
def paragraph_4476 : Clause :=
  clause 4476 "@4476" "6d34cbdf12d38eb5" [] (reason := "合作方包含提供相应服务的关联方和第三方")

-- 委托 · 平台可能委托授权方代表服务或履职
def paragraph_4530 : Clause :=
  clause 4530 "@4530" "569ee21db1d7de10" [
    express .provider .possibility .user [.«委托授权方代表服务或履职»],
    express .provider .duty .user [.«仅限定目的委托且约束不得超范围»] { required := [.«委托处理»] },
    express .external .ban .provider [.«接触超出履职所需信息»] { required := [.«受托处理»] },
    express .external .duty .user [.«另获用户同意»] { required := [.«用于非委托目的»] }]

-- 共同 · 共同处理时，平台应签约定责合规保障安全
def paragraph_4710 : Clause :=
  clause 4710 "@4710" "b2c3f2ddd5250b6e" [
    express .provider .duty .user [.«签约定责合规保障安全»] { required := [.«共同处理»] }]

-- 广告 · 采用行业通用安全技术时，平台对应的效果为委托投放覆盖效果数据处理
def paragraph_4806 : Clause :=
  clause 4806 "@4806" "250537161522c1c7" [
    express .provider .effect .user [.«委托投放覆盖效果数据处理»] { required := [.«采用行业通用安全技术»] },
    express .provider .ban .user [.«委托处理身份信息»] { required := [.«广告合作»] }]

-- 安全 · 保障用户安全时，第三方可能使用必要设备账号日志
def paragraph_4884 : Clause :=
  clause 4884 "@4884" "130a13c7c16590fb" [
    express .external .possibility .provider [.«使用必要设备账号日志»] { required := [.«保障用户安全»] }]

-- 稳定 · 分析服务稳定性时，第三方可能使用服务和设备标识与应用安装使用信息
def paragraph_4961 : Clause :=
  clause 4961 "2).B" "37b780dd9c4d9b51" [
    express .external .possibility .provider [.«使用服务和设备标识与应用安装使用信息»] { required := [.«分析服务稳定性»] }]

-- 科研 · 确保数据安全且目的正当时，平台可能与伙伴科研使用去标识或匿名数据
def paragraph_5033 : Clause :=
  clause 5033 "2).C" "bdbc92bb1b1e0b02" [
    express .provider .possibility .user [.«与伙伴科研使用去标识或匿名数据»] { required := [.«确保数据安全», .«目的正当»] }]

-- 其他 · 平台可能委托基础设施分析客服等合作方
def paragraph_5126 : Clause :=
  clause 5126 "@5126" "1599150e90859218" [
    express .provider .possibility .user [.«委托基础设施分析客服等合作方»]]

-- 转移 · 合并分立解散破产需转移时，平台应告知接收人名及联系信息
def paragraph_5208 : Clause :=
  clause 5208 "@5208" "d6751f5bcdd06116" [
    express .provider .duty .user [.«告知接收人名及联系信息»] { required := [.«合并分立解散破产需转移»] },
    express .external .duty .user [.«延续政策法定义务»] { required := [.«接收转移信息»] },
    express .external .duty .user [.«重新获同意»]
      { required := [.«接收转移信息»],
        alternatives := [.«改变处理目的», .«改变处理方式»] }]

-- 披露 · 排除满足主动选择及单独同意条件或确定违法或严重违约违规或为保护用户公众人身财产安全时，平台不得公开披露个人信息
def paragraph_5320 : Clause :=
  clause 5320 "@5320" "b65aca31ffb9ce5c" [
    express .provider .ban .user [.«公开披露个人信息»]
      { excluded := [.«满足主动选择及单独同意条件», .«确定违法或严重违约违规», .«为保护用户公众人身财产安全»] }]
    (needs := ["本节披露条件与无需同意情形"])

-- 选择 · 满足主动选择及单独同意条件时，平台可能公开披露个人信息
def paragraph_5343 : Clause :=
  clause 5343 "1@5343" "e1ed0baa6f57890b" [
    express .provider .possibility .user [.«公开披露个人信息»]
      { required := [.«满足主动选择及单独同意条件»] }] (sources := [5320])

-- 安全 · 确定违法或严重违约违规或为保护用户公众人身财产安全时，平台可能公开披露个人信息
def paragraph_5382 : Clause :=
  clause 5382 "2@5382" "b6e8a9c9449d5062" [
    express .provider .possibility .user [.«公开披露个人信息»]
      { alternatives := [.«确定违法或严重违约违规», .«为保护用户公众人身财产安全»] }] (sources := [5320])

-- 关停 · 停止运营时，平台应及时停止收集、通知或公告停运、删除或匿名化个人信息
def paragraph_5494 : Clause :=
  clause 5494 "@5494" "c34e9150dbecfd45" [
    express .provider .duty .user [.«及时停止收集», .«通知或公告停运», .«删除或匿名化个人信息»] { required := [.«停止运营»] }]

-- 免同意 · 法定或标准免同意情形时，平台无须转移公开需授权同意
def paragraph_5612 : Clause :=
  clause 5612 "@5612" "6b9fa730c520f0d8" [
    express .provider .noDuty .user [.«转移公开需授权同意»] { required := [.«法定或标准免同意情形»] },
    express .external .noDuty .user [.«合作方使用需授权同意»] { required := [.«法定或标准免同意情形»] }]

-- 缔约 · 按要求缔约履约必要时，平台无须转移公开需授权同意
def paragraph_5668 : Clause :=
  clause 5668 "1@5668" "919325b4a4a2eabe" [
    express .provider .noDuty .user [.«转移公开需授权同意»] { required := [.«按要求缔约履约必要»] },
    express .external .noDuty .user [.«合作方使用需授权同意»]
      { required := [.«按要求缔约履约必要»] }] (sources := [5612])

-- 法定 · 履行法定职责义务必要时，平台无须转移公开需授权同意
def paragraph_5688 : Clause :=
  clause 5688 "2@5688" "7f972848817e1004" [
    express .provider .noDuty .user [.«转移公开需授权同意»] { required := [.«履行法定职责义务必要»] },
    express .external .noDuty .user [.«合作方使用需授权同意»] { required := [.«履行法定职责义务必要»] },
    express .provider .possibility .user [.«共享个人信息»]
      { required := [.«履行法定职责义务必要»] }] (sources := [5612])

-- 紧急 · 应对公共卫生突发或紧急保护必要时，平台无须转移公开需授权同意
def paragraph_5773 : Clause :=
  clause 5773 "3" "f6da5799123b7d9d" [
    express .provider .noDuty .user [.«转移公开需授权同意»] { required := [.«应对公共卫生突发或紧急保护必要»] },
    express .external .noDuty .user [.«合作方使用需授权同意»]
      { required := [.«应对公共卫生突发或紧急保护必要»] }] (sources := [5612])

-- 公益 · 公益新闻监督等合理范围时，平台无须转移公开需授权同意
def paragraph_5815 : Clause :=
  clause 5815 "4" "d2122945f1f641f5" [
    express .provider .noDuty .user [.«转移公开需授权同意»] { required := [.«公益新闻监督等合理范围»] },
    express .external .noDuty .user [.«合作方使用需授权同意»]
      { required := [.«公益新闻监督等合理范围»] }] (sources := [5612])

-- 公开 · 合法公开信息合理范围时，平台无须转移公开需授权同意
def paragraph_5852 : Clause :=
  clause 5852 "5" "cd480e0a4d23cdda" [
    express .provider .noDuty .user [.«转移公开需授权同意»] { required := [.«合法公开信息合理范围»] },
    express .external .noDuty .user [.«合作方使用需授权同意»]
      { required := [.«合法公开信息合理范围»] }] (sources := [5612])

-- 其他 · 其他法定免同意情形时，平台无须转移公开需授权同意
def paragraph_5920 : Clause :=
  clause 5920 "6" "15abaeea8ac4f53e" [
    express .provider .noDuty .user [.«转移公开需授权同意»] { required := [.«其他法定免同意情形»] },
    express .external .noDuty .user [.«合作方使用需授权同意»]
      { required := [.«其他法定免同意情形»] }] (sources := [5612])

-- 权利 · 用户可查管信息
def paragraph_5942 : Clause :=
  clause 5942 "@5942" "6fb448475d733323" [
    express .user .permission .provider [.«查管信息»],
    express .provider .duty .user [.«响应请求»] { required := [.«符合法规要求的管理请求»] }]

-- 查改 · 用户可查阅更正补充
def paragraph_5997 : Clause :=
  clause 5997 "@5997" "7c0c72f94745719e" [
    express .user .permission .provider [.«查阅更正补充»]]

-- 安全 · 已登录时，用户可经我的头像进入账户与安全
def paragraph_6020 : Clause :=
  clause 6020 "1@6020" "96564abb68d4cfed" [
    express .user .permission .provider [.«经我的头像进入账户与安全»]
      { required := [.«已登录»] }] (sources := [5997])

-- 客服 · 已登录时，用户可经我的设置咨询客服
def paragraph_6053 : Clause :=
  clause 6053 "2@6053" "3169b76d5ad3ff8a" [
    express .user .permission .provider [.«经我的设置咨询客服»] { required := [.«已登录»] }] (sources := [5997])

-- 副本 · 用户可请求获得个人信息副本
def paragraph_6083 : Clause :=
  clause 6083 "@6083" "5df92e4b7cf7b821" [
    express .user .claim .provider [.«获得个人信息副本»],
    express .user .permission .provider [.«经客服或第八条联系方式请求副本»],
    express .provider .duty .user [.«提供副本»]
      { required := [.«已请求副本», .«符合法律要求», .«技术可行»] }]
    (needs := ["第八条"])

-- 删除 · 用户可按查改路径删除部分信息、申请注销删除全部信息
def paragraph_6189 : Clause :=
  clause 6189 "@6189" "f728a895d627957e" [
    express .user .permission .provider [.«按查改路径删除部分信息», .«申请注销删除全部信息»]] (sources := [5997])

-- 申请 · 具备下列请求事由时，用户可客服请求删除
def paragraph_6242 : Clause :=
  clause 6242 "@6242" "0ea3c9b864cbf1b9" [
    express .user .permission .provider [.«客服请求删除»] { required := [.«具备下列请求事由»] }]

-- 违法 · 违法处理时，用户可客服请求删除
def paragraph_6277 : Clause :=
  clause 6277 "1@6277" "caef760178fbcb9f" [
    express .user .permission .provider [.«客服请求删除»] { required := [.«违法处理»] }] (sources := [6242])

-- 未同意 · 未经明确同意收集使用时，用户可客服请求删除
def paragraph_6300 : Clause :=
  clause 6300 "2@6300" "86ee20516d62ce83" [
    express .user .permission .provider [.«客服请求删除»]
      { required := [.«未经明确同意收集使用»] }] (sources := [6242])

-- 违约 · 严重违反约定处理时，用户可客服请求删除
def paragraph_6330 : Clause :=
  clause 6330 "3@6330" "855a4b34b714ba51" [
    express .user .permission .provider [.«客服请求删除»]
      { required := [.«严重违反约定处理»] }] (sources := [6242])

-- 目的 · 处理目的已实现或处理目的无法实现或处理不再必要时，用户可客服请求删除
def paragraph_6357 : Clause :=
  clause 6357 "4@6357" "1e6d64780b33c99f" [
    express .user .permission .provider [.«客服请求删除»]
      { alternatives := [.«处理目的已实现», .«处理目的无法实现», .«处理不再必要»] }] (sources := [6242])

-- 到期 · 停止提供产品服务或保存期限已满时，用户可客服请求删除
def paragraph_6391 : Clause :=
  clause 6391 "5@6391" "b93e2ecd57546318" [
    express .user .permission .provider [.«客服请求删除»]
      { alternatives := [.«停止提供产品服务», .«保存期限已满»] }] (sources := [6242])

-- 通知 · 决定响应删除请求，排除法规另定或接收方独立获授权时，平台尽力同时通知接收主体要求及时删除
def paragraph_6419 : Clause :=
  clause 6419 "5@6419" "fa3022300518fb06" [
    express .provider .effort .user [.«同时通知接收主体要求及时删除»]
      { required := [.«决定响应删除请求»],
        excluded := [.«法规另定», .«接收方独立获授权»] }]

-- 备份 · 已删相关信息且法律和技术限制时，平台可能无法立即删备份
def paragraph_6497 : Clause :=
  clause 6497 "5@6497" "c60890dc18eba5c4" [
    express .provider .possibility .user [.«无法立即删备份»] { required := [.«已删相关信息», .«法律和技术限制»] },
    express .provider .duty .user [.«安全存储限制其他处理至备份可清或匿名化»] { required := [.«已删相关信息», .«暂不能清除备份»] }]

-- 授权 · 用户可改变或撤回授权范围、账户安全管理绑定、个人信息收集管理中设置设备权限
def paragraph_6605 : Clause :=
  clause 6605 "@6605" "7e62e2ade15a8133" [
    express .user .permission .provider [.«改变或撤回授权范围», .«账户安全管理绑定», .«个人信息收集管理中设置设备权限»]]

-- 撤回 · 无法直接设置时，用户可客服修改授权
def paragraph_6710 : Clause :=
  clause 6710 "@6710" "8a6bd7aa17152990" [
    express .user .permission .provider [.«客服修改授权»] { required := [.«无法直接设置»] },
    express .provider .possibility .user [.«可能无法响应改授权请求»]
      { alternatives := [.«基本功能必要», .«履行法定义务必要»] },
    express .provider .ban .user [.«继续处理对应个人信息»] { required := [.«已撤回授权»] },
    express .user .effect .provider [.«不影响此前获授权处理»] { required := [.«已撤回授权»] }] (sources := [6605])

-- 注销 · 用户可申请注销账号
def paragraph_6884 : Clause :=
  clause 6884 "@6884" "2f4ce7dbcd267d51" [
    express .user .permission .provider [.«申请注销账号»]]

-- 提交 · 已登录时，用户可经夸克我的头像账号与安全提交注销申请
def paragraph_6903 : Clause :=
  clause 6903 "1@6903" "c3b8659ef57b887e" [
    express .user .permission .provider [.«经夸克我的头像账号与安全提交注销申请»]
      { required := [.«已登录»] }] (sources := [6884])

-- 咨询 · 已登录时，用户可经夸克我的设置咨询注销
def paragraph_6958 : Clause :=
  clause 6958 "2@6958" "53eec0b1bfe08119" [
    express .user .permission .provider [.«经夸克我的设置咨询注销»]
      { required := [.«已登录»] }] (sources := [6884])

-- 效果 · 主动注销完成时，平台应停止服务、依法删除或匿名化
def paragraph_6989 : Clause :=
  clause 6989 "2@6989" "2f20e83f1847d630" [
    express .provider .duty .user [.«停止服务», .«依法删除或匿名化»]
      { required := [.«主动注销完成»] }] (sources := [6884])

-- 决定 · 特定业务功能时，平台可能仅依自动机制决策
def paragraph_7055 : Clause :=
  clause 7055 "@7055" "06b4119c30a39faf" [
    express .provider .possibility .user [.«仅依自动机制决策»] { required := [.«特定业务功能»] },
    express .user .permission .provider [.«联系客服»] { required := [.«自动决策影响合法权益»] }]

-- 答复 · 用户可经客服或保护专职部门投诉信息权利问题
def paragraph_7130 : Clause :=
  clause 7130 "@7130" "866add264d2f528e" [
    express .user .permission .provider [.«经客服或保护专职部门投诉信息权利问题»],
    express .group .permission .provider [.«经客服或保护专职部门投诉信息权利问题»] { required := [.«属监护近亲等有权主体»] },
    express .provider .duty .user [.«十五天内答复»] { required := [.«信息权利请求或投诉»] }]

-- 身份 · 信息权利请求或投诉时，平台可能先验证身份再处理
def paragraph_7242 : Clause :=
  clause 7242 "@7242" "65610ee63564c6d9" [
    express .provider .possibility .user [.«先验证身份再处理»] { required := [.«信息权利请求或投诉»] }]

-- 费用 · 合理请求时，平台对应的效果为原则免费
def paragraph_7323 : Clause :=
  clause 7323 "@7323" "52347fd22a7c6b36" [
    express .provider .effect .user [.«原则免费»] { required := [.«合理请求»] },
    express .provider .power .user [.«酌收费用»] { required := [.«多次超出合理»] },
    express .provider .possibility .user [.«拒绝请求»]
      { alternatives := [.«无身份直接关联», .«无正当理由重复», .«技术手段过多», .«他人权益风险», .«不切实际»] }]

-- 留存 · 排除法律强制留存时，平台不得超目的必要期留存
def paragraph_7479 : Clause :=
  clause 7479 "@7479" "5db1177088fd4eee" [
    express .provider .ban .user [.«超目的必要期留存»] { excluded := [.«法律强制留存»] },
    express .provider .duty .user [.«自交易完成至少保存三年商品服务及交易信息»]
      { required := [.«适用所举电商法义务»] }]
    (needs := ["中华人民共和国电子商务法"])

-- 交易 · 平台对应的效果为考量交易和留档查询投诉所需
def paragraph_7592 : Clause :=
  clause 7592 "1@7592" "f253ec6e14aa8aeb" [
    express .provider .effect .user [.«考量交易和留档查询投诉所需»]] (sources := [7479])

-- 安全 · 平台对应的效果为考量服务安全质量
def paragraph_7632 : Clause :=
  clause 7632 "2@7632" "6370028cb3a49df8" [
    express .provider .effect .user [.«考量服务安全质量»]] (sources := [7479])

-- 同意 · 平台对应的效果为考量是否同意更长留存
def paragraph_7652 : Clause :=
  clause 7652 "3@7652" "5f2f246cfd36f8ad" [
    express .provider .effect .user [.«考量是否同意更长留存»]] (sources := [7479])

-- 诉讼 · 平台对应的效果为考量时效起诉辩护需要
def paragraph_7668 : Clause :=
  clause 7668 "4@7668" "66378f9494ae7526" [
    express .provider .effect .user [.«考量时效起诉辩护需要»]] (sources := [7479])

-- 特别 · 平台对应的效果为考量特别约定和法规
def paragraph_7704 : Clause :=
  clause 7704 "5@7704" "c8d58ad52c7c9111" [
    express .provider .effect .user [.«考量特别约定和法规»]] (sources := [7479])

-- 到期 · 已超保留期时，平台应依法删除或匿名化
def paragraph_7730 : Clause :=
  clause 7730 "5@7730" "808ddaefc881b876" [
    express .provider .duty .user [.«依法删除或匿名化»] { required := [.«已超保留期»] }]

-- 出境 · 境内运营收集产生时，平台应境内存储
def paragraph_7775 : Clause :=
  clause 7775 "@7775" "ad94b9e0d3b829d3" [
    express .provider .duty .user [.«境内存储»] { required := [.«境内运营收集产生»] },
    express .provider .duty .user [.«先履行法定义务»] { required := [.«出境情形»] }]

-- 法律 · 明确法律规定且已履行法定义务时，平台对应的效果为向可能的境外实体提供信息
def paragraph_7849 : Clause :=
  clause 7849 "1@7849" "c583f1c0893c4a2f" [
    express .provider .effect .user [.«向可能的境外实体提供信息»]
      { required := [.«明确法律规定», .«已履行法定义务»] }] (sources := [7775])

-- 同意 · 单独同意且已履行法定义务时，平台对应的效果为向可能的境外实体提供信息
def paragraph_7863 : Clause :=
  clause 7863 "2@7863" "276fb94a6170ab66" [
    express .provider .effect .user [.«向可能的境外实体提供信息»]
      { required := [.«单独同意», .«已履行法定义务»] }] (sources := [7775])

-- 交易 · 用户方跨境电商等缔约履约必要且已履行法定义务时，平台对应的效果为向可能的境外实体提供信息
def paragraph_7875 : Clause :=
  clause 7875 "3@7875" "c291527fe2ee5348" [
    express .provider .effect .user [.«向可能的境外实体提供信息»]
      { required := [.«用户方跨境电商等缔约履约必要», .«已履行法定义务»] }] (sources := [7775])

-- 保护 · 出境情形时，平台应依法依本政策保护信息安全
def paragraph_7912 : Clause :=
  clause 7912 "3@7912" "a0d2a6872ef69e60" [
    express .provider .duty .user [.«依法依本政策保护信息安全»] { required := [.«出境情形»] }] (sources := [7775])

-- 安全 · 平台对应的效果为说明已采取行业标准措施和重要系统等保三级以上测评
def paragraph_7960 : Clause :=
  clause 7960 "@7960" "699584f8061c6d21" [
    express .provider .effect .user [.«说明已采取行业标准措施和重要系统等保三级以上测评»],
    express .provider .duty .user [.«采用加密防攻击与访问控制»],
    express .provider .effort .user [.«限授权人员访问»]]

-- 管理 · 平台对应的效果为说明已建全周期体系与专门机构负责人及培训
def paragraph_8195 : Clause :=
  clause 8195 "@8195" "e1ba751716b854a4" [
    express .provider .effect .user [.«说明已建全周期体系与专门机构负责人及培训»]]

-- 事件 · 防护受损致未授权处理等侵害权益时，平台应及时应急处置尽量降低影响
def paragraph_8350 : Clause :=
  clause 8350 "@8350" "9c29096308ccda9e" [
    express .provider .duty .user [.«及时应急处置尽量降低影响»] { required := [.«防护受损致未授权处理等侵害权益»] },
    express .provider .duty .user [.«依法告知安全事件情况影响措施建议补救», .«按监管要求上报»] { required := [.«个人信息安全事件»] },
    express .provider .duty .user [.«合理有效公告»] { required := [.«个人信息安全事件», .«难以逐一告知»] }]

-- 交易 · 网上交易时，用户对应的效果为可能向交易相对方披露个人信息
def paragraph_8622 : Clause :=
  clause 8622 "@8622" "d110e47b83b35074" [
    express .user .effect .provider [.«可能向交易相对方披露个人信息»] { required := [.«网上交易»] },
    express .user .advice .provider [.«保护信息仅必要提供并慎用交易工具»]]

-- 泄露 · 担心信息泄露时，用户被建议立即联络客服
def paragraph_8774 : Clause :=
  clause 8774 "@8774" "77eac0b308a4d6d2" [
    express .user .advice .provider [.«立即联络客服»] { required := [.«担心信息泄露»] }]

-- 修订 · 新服务及流程变化时，平台可能更新政策说明变化
def paragraph_8837 : Clause :=
  clause 8837 "@8837" "2daf03edb1d702da" [
    express .provider .possibility .user [.«更新政策说明变化»] { required := [.«新服务及流程变化»] },
    express .provider .ban .user [.«限制政策权利»] { excluded := [.«明确同意»] }]

-- 重大 · 重大变更时，平台应网站公示或弹窗等显著通知
def paragraph_8940 : Clause :=
  clause 8940 "@8940" "62037ed067706f9d" [
    express .provider .duty .user [.«网站公示或弹窗等显著通知»] { required := [.«重大变更»] }]

-- 列举 · 重大变更示例开放
def paragraph_8993 : Clause :=
  clause 8993 "@8993" "184ee70294e63202" [] (reason := "重大变更示例开放")

-- 模式 · 业务模式重大变化时，平台对应的效果为构成重大变更
def paragraph_9011 : Clause :=
  clause 9011 "1@9011" "48e58a27676d918b" [
    express .provider .effect .user [.«构成重大变更»] { required := [.«业务模式重大变化»] }] (sources := [8993])

-- 主体 · 业务交易变更主体且目的或方式改变时，平台对应的效果为构成重大变更
def paragraph_9059 : Clause :=
  clause 9059 "2@9059" "33d1b32e23eedf70" [
    express .provider .effect .user [.«构成重大变更»]
      { required := [.«业务交易变更主体且目的或方式改变»] }] (sources := [8993])

-- 对象 · 共享披露主要对象变化时，平台对应的效果为构成重大变更
def paragraph_9105 : Clause :=
  clause 9105 "3@9105" "dd052ed4ae2f31a6" [
    express .provider .effect .user [.«构成重大变更»] { required := [.«共享披露主要对象变化»] }] (sources := [8993])

-- 权利 · 信息权利及行使方式重大变化时，平台对应的效果为构成重大变更
def paragraph_9129 : Clause :=
  clause 9129 "4@9129" "43ae61ca91521569" [
    express .provider .effect .user [.«构成重大变更»]
      { required := [.«信息权利及行使方式重大变化»] }] (sources := [8993])

-- 渠道 · 保护负责人联络和投诉渠道变化时，平台对应的效果为构成重大变更
def paragraph_9153 : Clause :=
  clause 9153 "5@9153" "4fc06f45d90ad7ae" [
    express .provider .effect .user [.«构成重大变更»]
      { required := [.«保护负责人联络和投诉渠道变化»] }] (sources := [8993])

-- 评估 · 影响评估表明重大影响时，平台对应的效果为构成重大变更
def paragraph_9183 : Clause :=
  clause 9183 "6@9183" "464d079b69db2aa9" [
    express .provider .effect .user [.«构成重大变更»] { required := [.«影响评估表明重大影响»] }] (sources := [8993])

-- 年龄 · 用户可免注册登录使用夸克
def paragraph_9225 : Clause :=
  clause 9225 "@9225" "4e53dd03c00745a3" [
    express .user .permission .provider [.«免注册登录使用夸克»],
    express .provider .effect .user [.«一般无法识别年龄»],
    express .minor .duty .provider [.«请监护人阅读且获同意再使用提供信息»]]

-- 儿童 · 未满十四周岁时，未成年人应与监护人先读专门规则获同意并在指导下使用
def paragraph_9323 : Clause :=
  clause 9323 "@9323" "c60d0d2abe3dd1de" [
    express .minor .duty .provider [.«与监护人先读专门规则获同意并在指导下使用»] { required := [.«未满十四周岁»] },
    express .guardian .duty .provider [.«读专门规则并指导使用»]
      { required := [.«监护未满十四周岁儿童»] }]
    (needs := ["夸克儿童个人信息保护规则及监护人须知"])

-- 监护 · 监护人被建议关注授权情况有疑问联系保护专职部门
def paragraph_9463 : Clause :=
  clause 9463 "@9463" "7d1601f2dfe710db" [
    express .guardian .advice .provider [.«关注授权情况有疑问联系保护专职部门»],
    express .guardian .permission .provider [.«经隐私设置未成年人反馈»]]

-- 回复 · 通过所列途径提出相关请求时，平台应十五天内答复
def paragraph_9577 : Clause :=
  clause 9577 "@9577" "b815de14dd2ff198" [
    express .provider .duty .user [.«十五天内答复»] { required := [.«通过所列途径提出相关请求»] }]

-- 客服 · 用户可客服咨询建议政策
def paragraph_9608 : Clause :=
  clause 9608 "1@9608" "5f671b607ed5b152" [
    express .user .permission .provider [.«客服咨询建议政策»]] (sources := [9577])

-- 联系 · 用户可联系个人信息保护专职部门
def paragraph_9647 : Clause :=
  clause 9647 "2@9647" "74363b8b1404d64b" [
    express .user .permission .provider [.«联系个人信息保护专职部门»],
    express .user .duty .provider [.«注明与夸克有关并说明具体事实»] { required := [.«联系个人信息保护专职部门»] },
    express .provider .possibility .user [.«不回复»] { required := [.«与政策或个人信息权利无关»] },
    express .user .permission .provider [.«向广州互联网法院起诉»]
      { required := [.«不满意回复»] }] (sources := [9577])

-- 产品 · 夸克网站及客户端
def paragraph_9865 : Clause :=
  clause 9865 "@9865" "8e55076df7d53a7c" [] (reason := "夸克网站及客户端")

-- 提供者 · 广州市动悦信息技术有限公司
def paragraph_9894 : Clause :=
  clause 9894 "@9894" "c7768872a8043a30" [] (reason := "广州市动悦信息技术有限公司")

-- 关联 · 以上市年报披露的服务提供者关联公司为准
def paragraph_9936 : Clause :=
  clause 9936 "@9936" "3b9a23993b31637c" [] (reason := "以上市年报披露的服务提供者关联公司为准")

-- 支付 · 支付宝公司为支付宝中国网络技术有限公司
def paragraph_10012 : Clause :=
  clause 10012 "@10012" "9fcbcaf16b63ebb3" [] (reason := "支付宝公司为支付宝中国网络技术有限公司")

-- 范围 · 可识别自然人信息排除匿名化
def paragraph_10046 : Clause :=
  clause 10046 "@10046" "316feae7420ef07a" [] (reason := "可识别自然人信息排除匿名化")

-- 敏感 · 依泄露非法使用风险及类别含不满十四岁者个人信息
def paragraph_10098 : Clause :=
  clause 10098 "@10098" "32c917a63b6e84ba" [] (reason := "依泄露非法使用风险及类别含不满十四岁者个人信息")

-- 儿童 · 未满十四周岁
def paragraph_10211 : Clause :=
  clause 10211 "@10211" "7b959f786b5a8b76" [] (reason := "未满十四周岁")

-- 设备 · 含设备识别符应用安装硬件系统及网络环境等按实际采集
def paragraph_10228 : Clause :=
  clause 10228 "@10228" "8c6ad022657840d0" [] (reason := "含设备识别符应用安装硬件系统及网络环境等按实际采集")

-- 日志 · 使用产品服务时，平台对应的效果为自动收集浏览点击搜索收藏交易售后关注评论分享性能和网络环境等记录
def paragraph_10422 : Clause :=
  clause 10422 "@10422" "51621c485691da2a" [
    express .provider .effect .user [.«自动收集浏览点击搜索收藏交易售后关注评论分享性能和网络环境等记录»]
      { required := [.«使用产品服务»] }]

-- 去标识 · 无额外信息时无法识别
def paragraph_10568 : Clause :=
  clause 10568 "@10568" "8f19dcfddcc98b50" [] (reason := "无额外信息时无法识别")

-- 匿名化 · 无法识别且不能复原
def paragraph_10611 : Clause :=
  clause 10611 "@10611" "26da07f0cdf4a49f" [] (reason := "无法识别且不能复原")

def agreement : Agreement where
  version := "alibaba-quark-carbonprivacy-cn-ed29f6afa196f4f2"
  operator := "广州市动悦信息技术有限公司"
  clauses := [
    paragraph_56, paragraph_272, paragraph_525, paragraph_770,
    paragraph_868, paragraph_1232, paragraph_1275, paragraph_1361,
    paragraph_1461, paragraph_1583, paragraph_1612, paragraph_1693,
    paragraph_2033, paragraph_2116, paragraph_2177, paragraph_2402,
    paragraph_2509, paragraph_2564, paragraph_2663, paragraph_2751,
    paragraph_3001, paragraph_3112, paragraph_3182, paragraph_3369,
    paragraph_3691, paragraph_3837, paragraph_4101, paragraph_4152,
    paragraph_4257, paragraph_4276, paragraph_4328, paragraph_4378,
    paragraph_4476, paragraph_4530, paragraph_4710, paragraph_4806,
    paragraph_4884, paragraph_4961, paragraph_5033, paragraph_5126,
    paragraph_5208, paragraph_5320, paragraph_5343, paragraph_5382,
    paragraph_5494, paragraph_5612, paragraph_5668, paragraph_5688,
    paragraph_5773, paragraph_5815, paragraph_5852, paragraph_5920,
    paragraph_5942, paragraph_5997, paragraph_6020, paragraph_6053,
    paragraph_6083, paragraph_6189, paragraph_6242, paragraph_6277,
    paragraph_6300, paragraph_6330, paragraph_6357, paragraph_6391,
    paragraph_6419, paragraph_6497, paragraph_6605, paragraph_6710,
    paragraph_6884, paragraph_6903, paragraph_6958, paragraph_6989,
    paragraph_7055, paragraph_7130, paragraph_7242, paragraph_7323,
    paragraph_7479, paragraph_7592, paragraph_7632, paragraph_7652,
    paragraph_7668, paragraph_7704, paragraph_7730, paragraph_7775,
    paragraph_7849, paragraph_7863, paragraph_7875, paragraph_7912,
    paragraph_7960, paragraph_8195, paragraph_8350, paragraph_8622,
    paragraph_8774, paragraph_8837, paragraph_8940, paragraph_8993,
    paragraph_9011, paragraph_9059, paragraph_9105, paragraph_9129,
    paragraph_9153, paragraph_9183, paragraph_9225, paragraph_9323,
    paragraph_9463, paragraph_9577, paragraph_9608, paragraph_9647,
    paragraph_9865, paragraph_9894, paragraph_9936, paragraph_10012,
    paragraph_10046, paragraph_10098, paragraph_10211, paragraph_10228,
    paragraph_10422, paragraph_10568, paragraph_10611]

end Lean4Terms.Corporations.Alibaba.Quark.CN.CarbonPrivacy.Effective20230606Hed29f6af
