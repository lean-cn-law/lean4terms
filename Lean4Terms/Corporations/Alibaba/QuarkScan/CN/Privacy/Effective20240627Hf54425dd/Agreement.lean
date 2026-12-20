import Lean4Terms.Domains.Terms.Agreement

namespace Lean4Terms.Corporations.Alibaba.QuarkScan.CN.Privacy.Effective20240627Hf54425dd

open Lean4Terms.Agreements

-- 目的 · 平台应依法采取安全保护措施
def paragraph_77 : Clause :=
  clause 77 "@77" "ebe2a99f4e22589f" [
    express .provider .duty .user [.«依法采取安全保护措施»]]

-- 阅读 · 用户应先细读理解重点条款并同意后使用
def paragraph_293 : Clause :=
  clause 293 "@293" "55585fd7ab4e6396" [
    express .user .duty .provider [.«先细读理解重点条款并同意后使用»],
    express .provider .effort .user [.«通俗解释术语»],
    express .user .permission .provider [.«联系咨询建议»]]

-- 同意 · 用户对应的效果为同意仅及必要信息处理
def paragraph_443 : Clause :=
  clause 443 "@443" "0baa0f58a2786f37" [
    express .user .effect .provider [.«同意仅及必要信息处理»],
    express .provider .duty .user [.«依实际使用单独征得同意»]
      { alternatives := [.«开启附加功能», .«处理非必要信息», .«处理敏感信息»] }]

-- 适用 · 双方对应的效果为适用于扫描王应用和未来形态
def paragraph_688 : Clause :=
  clause 688 "@688" "14347d34eba45261" [
    express .parties .effect .provider [.«适用于扫描王应用和未来形态»],
    express .parties .effect .provider [.«单独政策适用其对应产品»] { required := [.«单设隐私政策»] }]

-- 排除 · 排除本政策说明的收集使用时，双方对应的效果为合作方和第三方其他服务适用另行说明规则
def paragraph_786 : Clause :=
  clause 786 "@786" "f45b52a4212d3ba8" [
    express .parties .effect .provider [.«合作方和第三方其他服务适用另行说明规则»]
      { excluded := [.«本政策说明的收集使用»] }]
    (needs := ["第三方个人信息规则"])

-- 引入 · 下分必要和可选
def paragraph_872 : Clause :=
  clause 872 "@872" "397fa3f02fbd3f22" [] (reason := "下分必要和可选")

-- 必要 · 提供基本功能时，用户应授权收集使用必要信息
def paragraph_915 : Clause :=
  clause 915 "1" "6957eb2356b19d95" [
    express .user .duty .provider [.«授权收集使用必要信息»] { required := [.«提供基本功能»] },
    express .user .effect .provider [.«无法正常使用相应服务»] { required := [.«拒供必要信息»] }] (sources := [872])

-- 可选 · 用户可单独选择是否同意附加功能信息收集使用
def paragraph_987 : Clause :=
  clause 987 "2" "435169dfc1069dd1" [
    express .user .permission .provider [.«单独选择是否同意附加功能信息收集使用»],
    express .user .effect .provider [.«无法正常使用或达到预期效果且基本功能不受影响»]
      { required := [.«拒供附加信息»] }] (sources := [872])

-- 差异 · 双方对应的效果为功能与收集类型范围依具体产品功能
def paragraph_1087 : Clause :=
  clause 1087 "2@1087" "cedd27523db78590" [
    express .parties .effect .provider [.«功能与收集类型范围依具体产品功能»]]

-- 引入 · 下列为具体服务场景
def paragraph_1209 : Clause :=
  clause 1209 "2@1209" "a7519d2fe8f88c6e" [] (reason := "下列为具体服务场景")

-- 账号 · 创建夸克账号时，用户应提供手机号头像昵称
def paragraph_1241 : Clause :=
  clause 1241 "@1241" "3ddfd7091ec6e641" [
    express .user .duty .provider [.«提供手机号头像昵称»] { required := [.«创建夸克账号»] },
    express .user .permission .provider [.«微信QQ苹果登录»],
    express .provider .effect .user [.«从第三方收集昵称头像等授权页面账号信息»] { required := [.«第三方登录»] },
    express .user .permission .provider [.«选填昵称头像»] { required := [.«完成注册»] }]

-- 扫描 · 使用扫描含记录屏幕时，平台对应的效果为调用相机存储读取管理搜索命名文件
def paragraph_1438 : Clause :=
  clause 1438 "@1438" "b0024b59ec6f7d82" [
    express .provider .effect .user [.«调用相机存储读取管理搜索命名文件»] { required := [.«使用扫描含记录屏幕»] },
    express .user .possibility .provider [.«无法扫描»] { required := [.«拒绝相机或存储权限»] },
    express .provider .effect .user [.«发送扫描文件至云端»]
      { required := [.«保存扫描文件»],
        excluded := [.«离线扫描»] },
    express .provider .duty .user [.«加密传输»] { required := [.«扫描文件送云端»] },
    express .provider .ban .user [.«识别或作其他未授权用途»] { required := [.«扫描文件送云端»] }]

-- 离线 · 离线扫描时，平台对应的效果为仅在本地处理扫描及保存文件
def paragraph_1580 : Clause :=
  clause 1580 "@1580" "4bb384cdb62d22ff" [
    express .provider .effect .user [.«仅在本地处理扫描及保存文件»] { required := [.«离线扫描»] },
    express .provider .ban .user [.«上传扫描及保存文件»] { required := [.«离线扫描»] },
    express .user .permission .provider [.«在扫描文件页顶部无痕模式按钮关闭离线扫描»]]

-- 转换 · 使用格式转换时，平台对应的效果为调用存储权限
def paragraph_1670 : Clause :=
  clause 1670 "@1670" "4713f8613f19d18f" [
    express .provider .effect .user [.«调用存储权限»] { required := [.«使用格式转换»] },
    express .user .effect .provider [.«无法格式转换»] { required := [.«拒绝存储权限»] },
    express .provider .effect .user [.«发送文件至云端»] { required := [.«保存转换后文件»] },
    express .provider .duty .user [.«加密传输»] { required := [.«转换文件送云端»] },
    express .provider .ban .user [.«识别或作其他未授权用途»] { required := [.«转换文件送云端»] }]

-- 去手写 · 使用去手写等时，平台对应的效果为调用相机存储权限
def paragraph_1826 : Clause :=
  clause 1826 "@1826" "dadc710e4f804e5c" [
    express .provider .effect .user [.«调用相机存储权限»] { required := [.«使用去手写等»] },
    express .user .effect .provider [.«无法使用去手写»] { required := [.«拒绝相机或存储权限»] }]

-- 签章 · 使用防盗或签章时，平台对应的效果为调用相机存储权限
def paragraph_1903 : Clause :=
  clause 1903 "@1903" "71626cec27736c9b" [
    express .provider .effect .user [.«调用相机存储权限»] { required := [.«使用防盗或签章»] },
    express .provider .effect .user [.«仅在本地完成»] { required := [.«使用防盗或签章», .«同意授权»] },
    express .provider .ban .user [.«收集使用个人信息»] { required := [.«使用防盗或签章», .«同意授权»] }]

-- 识别 · 提取文字表格或查生僻字或拍照翻译时，平台对应的效果为本地或云端都需相机存储并作文字识别
def paragraph_1991 : Clause :=
  clause 1991 "@1991" "f4135cbe32ed41f7" [
    express .provider .effect .user [.«本地或云端都需相机存储并作文字识别»]
      { alternatives := [.«提取文字表格», .«查生僻字», .«拍照翻译»] },
    express .user .effect .provider [.«无法提取文字»] { required := [.«拒绝相机或存储权限»] }]

-- 美化 · 使用证照美化时，平台对应的效果为调用相机存储权限
def paragraph_2126 : Clause :=
  clause 2126 "@2126" "72d7af12acb6becf" [
    express .provider .effect .user [.«调用相机存储权限»] { required := [.«使用证照美化»] },
    express .user .effect .provider [.«无法证照美化»] { required := [.«拒绝相机或存储权限»] }]

-- 照片 · 证件照等处理时，平台对应的效果为服务端算法转译处理拍摄导入照片
def paragraph_2229 : Clause :=
  clause 2229 "@2229" "6d63c09e739fe3af" [
    express .provider .effect .user [.«服务端算法转译处理拍摄导入照片»] { required := [.«证件照等处理»] },
    express .provider .ban .user [.«存储原始照片», .«采集存储人脸特征数据», .«照片作未授权用途»]
      { required := [.«证件照等处理»] }]

-- 识图 · 使用识图扫码时，平台对应的效果为调用相机存储权限
def paragraph_2360 : Clause :=
  clause 2360 "@2360" "cbc16ff34b6f4c65" [
    express .provider .effect .user [.«调用相机存储权限»] { required := [.«使用识图扫码»] },
    express .user .effect .provider [.«无法识图扫码»] { required := [.«拒绝相机或存储权限»] }]

-- 打印 · 安卓用户且使用打印文档时，平台对应的效果为调用蓝牙定位连接设备打印
def paragraph_2456 : Clause :=
  clause 2456 "@2456" "96b93648fc6eea95" [
    express .provider .effect .user [.«调用蓝牙定位连接设备打印»] { required := [.«安卓用户», .«使用打印文档»] },
    express .user .effect .provider [.«无法直接打印»] { required := [.«安卓用户», .«拒绝所需权限»] }]

-- 订单 · 履行交易订单时，用户应提供第三方账户或选择其他付款方式支付
def paragraph_2605 : Clause :=
  clause 2605 "@2605" "950b2bd0ad3295be" [
    express .user .duty .provider [.«提供第三方账户或选择其他付款方式支付»] { required := [.«履行交易订单»] }]

-- 支付 · 第三方账号支付时，平台对应的效果为经SDK等共享夸克账号第三方会员名订单支付安全设备反洗钱必要信息
def paragraph_2647 : Clause :=
  clause 2647 "@2647" "04c300b6a4f91048" [
    express .provider .effect .user [.«经SDK等共享夸克账号第三方会员名订单支付安全设备反洗钱必要信息»]
      { required := [.«第三方账号支付»] }]

-- 进度 · 平台可能向交易方或支付金融机构收集支付进度信息供确认售后争议
def paragraph_2759 : Clause :=
  clause 2759 "@2759" "e4fb64df94b69d26" [
    express .provider .possibility .user [.«向交易方或支付金融机构收集支付进度信息供确认售后争议»]]

-- 受理 · 联系平台或申请售中售后或争议处理时，用户应提供必要个人信息核验会员身份
def paragraph_2854 : Clause :=
  clause 2854 "@2854" "7916333a96189938" [
    express .user .duty .provider [.«提供必要个人信息核验会员身份»] { alternatives := [.«联系平台», .«申请售中售后或争议处理»] },
    express .provider .possibility .user [.«保存沟通记录及材料»],
    express .user .duty .provider [.«提供账号和订单信息»]
      { alternatives := [.«咨询具体订单», .«投诉具体订单», .«建议具体订单»] }]

-- 质量 · 为提供改进客服时，平台可能使用客服及调查等其他信息
def paragraph_3061 : Clause :=
  clause 3061 "@3061" "8b7f551ffcb6621a" [
    express .provider .possibility .user [.«使用客服及调查等其他信息»] { required := [.«为提供改进客服»] }]

-- 通知 · 平台可能经联系方式发送多类通知、短信电话弹窗等推送商业信息
def paragraph_3151 : Clause :=
  clause 3151 "@3151" "3785371455ec5b9e" [
    express .provider .possibility .user [.«经联系方式发送多类通知», .«短信电话弹窗等推送商业信息»],
    express .user .permission .provider [.«短信邮件客服退订关闭商业及商品服务信息», .«跳过等关闭弹窗»]]

-- 推送 · 平台对应的效果为自启动和关联启动以防消息遗漏、客户端推送通知
def paragraph_3404 : Clause :=
  clause 3404 "@3404" "e1cffb633702d1d3" [
    express .provider .effect .user [.«自启动和关联启动以防消息遗漏», .«客户端推送通知»],
    express .user .permission .provider [.«设备或应用设置通知»]]

-- 营销 · 参加营销活动时，平台可能收集昵称头像联系收货订单浏览等级等供报名抽奖兑奖
def paragraph_3564 : Clause :=
  clause 3564 "@3564" "1241a513e883cf6e" [
    express .provider .possibility .user [.«收集昵称头像联系收货订单浏览等级等供报名抽奖兑奖»] { required := [.«参加营销活动»] },
    express .provider .duty .user [.«另告具体范围并征得同意»] { required := [.«参加营销活动»] }]

-- 联合 · 联合活动且已获同意时，平台对应的效果为与合办方共享必要信息或绑账号或同步进度
def paragraph_3690 : Clause :=
  clause 3690 "@3690" "f5dd5456ef848aaa" [
    express .provider .effect .user [.«与合办方共享必要信息或绑账号或同步进度»] { required := [.«联合活动», .«已获同意»] }]

-- 利用 · 平台可能用活动资料研发改进统计分析加工
def paragraph_3818 : Clause :=
  clause 3818 "@3818" "4077a43ccc973baa" [
    express .provider .possibility .user [.«用活动资料研发改进统计分析加工»],
    express .provider .possibility .user [.«作其他用途»] { required := [.«用户同意»] }]

-- 剪贴 · 分享信息或接收分享或参加活动时，平台对应的效果为读取剪贴板判断口令分享码链接
def paragraph_3889 : Clause :=
  clause 3889 "@3889" "3b591784937b77f2" [
    express .provider .effect .user [.«读取剪贴板判断口令分享码链接»]
      { alternatives := [.«分享信息», .«接收分享», .«参加活动»] },
    express .provider .ban .user [.«上传剪贴板内容»] { excluded := [.«本地识别出扫描王相关指令»] },
    express .provider .ban .user [.«收集存储剪贴板其他信息»],
    express .provider .possibility .user [.«读取手机相册»] { required := [.«分享或接收图视频»] }]

-- 风险 · 平台对应的效果为嵌关联公司安全SDK收集设备服务日志
def paragraph_4100 : Clause :=
  clause 4100 "@4100" "9671e96febcdf420" [
    express .provider .effect .user [.«嵌关联公司安全SDK收集设备服务日志»],
    express .provider .possibility .user [.«整合会员交易设备安装列表日志及合法共享信息风控核验»],
    express .provider .possibility .user [.«后台收集软件使用记录和其他标识符风控»] { required := [.«应用后台运行»] },
    express .provider .duty .user [.«依法必要记录审计分析处置»]]

-- 附加 · 提供附加功能时，平台可能通过系统权限收集使用信息
def paragraph_4476 : Clause :=
  clause 4476 "@4476" "7689113b13b6434a" [
    express .provider .possibility .user [.«通过系统权限收集使用信息»] { required := [.«提供附加功能»] },
    express .user .effect .provider [.«不影响基本服务»] { required := [.«拒开权限»] },
    express .user .possibility .provider [.«无法享受附加体验»] { required := [.«拒开权限»] }]

-- 管理 · 用户可权限设置逐项查看开启关闭权限
def paragraph_4605 : Clause :=
  clause 4605 "@4605" "046bdebe01259588" [
    express .user .permission .provider [.«权限设置逐项查看开启关闭权限»]]

-- 撤回 · 开启权限时，用户对应的效果为授权收集使用对应信息
def paragraph_4653 : Clause :=
  clause 4653 "@4653" "c17b2b01ebb2d99e" [
    express .user .effect .provider [.«授权收集使用对应信息»] { required := [.«开启权限»] },
    express .user .effect .provider [.«视为取消授权且此前处理不受影响»] { required := [.«关闭权限»] },
    express .provider .ban .user [.«继续依该权限收集使用»] { required := [.«关闭权限»] },
    express .provider .effect .user [.«无法继续对应服务»] { required := [.«关闭权限»] }] (sources := [4476])

-- 说明 · 用户可查阅权限说明
def paragraph_4792 : Clause :=
  clause 4792 "@4792" "e20260e73bb0bb35" [
    express .user .permission .provider [.«查阅权限说明»]] (needs := ["应用权限申请与使用情况说明"])

-- 标识 · 平台可能发送Cookie等识别存储访问情况用于安全效率等
def paragraph_4830 : Clause :=
  clause 4830 "@4830" "54fb2286f2399bff" [
    express .provider .possibility .user [.«发送Cookie等识别存储访问情况用于安全效率等»],
    express .provider .ban .user [.«用Cookie作政策外目的»]]

-- 偏好 · 平台可能用Cookie展示内容或优化广告
def paragraph_5076 : Clause :=
  clause 5076 "@5076" "c04b0e444be9c068" [
    express .provider .possibility .user [.«用Cookie展示内容或优化广告»],
    express .user .permission .provider [.«清缓存调整或拒收Cookie»] { required := [.«有相应浏览器功能»] },
    express .user .possibility .provider [.«依赖功能不可用»] { required := [.«修改Cookie设置»] }]

-- 合作 · 与合作方合作时，平台应遵守下列数据合作原则
def paragraph_5275 : Clause :=
  clause 5275 "@5275" "82e0e25d711f1a5a" [
    express .provider .duty .user [.«遵守下列数据合作原则»] { required := [.«与合作方合作»] }]

-- 必要 · 与合作方合作时，平台应合法基础目的正当并最小处理
def paragraph_5294 : Clause :=
  clause 5294 "1)" "a2ca48b0fe63ecf6" [
    express .provider .duty .user [.«合法基础目的正当并最小处理»]
      { required := [.«与合作方合作»] }] (sources := [5275])

-- 决定 · 与合作方合作时，平台应尊重用户知情与决定权
def paragraph_5346 : Clause :=
  clause 5346 "2)" "67dac2e21b8ab802" [
    express .provider .duty .user [.«尊重用户知情与决定权»] { required := [.«与合作方合作»] }] (sources := [5275])

-- 评估 · 与合作方合作时，平台应保障安全审查目的和能力要求遵约
def paragraph_5396 : Clause :=
  clause 5396 "3)" "ce1fe2ae992453fb" [
    express .provider .duty .user [.«保障安全审查目的和能力要求遵约»]
      { required := [.«与合作方合作»] }] (sources := [5275])

-- 主体 · 合作方包含提供相应服务的关联方和第三方
def paragraph_5493 : Clause :=
  clause 5493 "@5493" "6d34cbdf12d38eb5" [] (reason := "合作方包含提供相应服务的关联方和第三方")

-- 委托 · 平台可能委托授权方代表服务或履职
def paragraph_5547 : Clause :=
  clause 5547 "@5547" "569ee21db1d7de10" [
    express .provider .possibility .user [.«委托授权方代表服务或履职»],
    express .provider .duty .user [.«仅限定目的委托且约束不得超范围»] { required := [.«委托处理»] },
    express .external .ban .provider [.«接触超出履职所需信息»] { required := [.«受托处理»] },
    express .external .duty .user [.«另获用户同意»] { required := [.«用于非委托目的»] }]

-- 共同 · 共同处理时，平台应签约定责合规保障安全
def paragraph_5727 : Clause :=
  clause 5727 "@5727" "b2c3f2ddd5250b6e" [
    express .provider .duty .user [.«签约定责合规保障安全»] { required := [.«共同处理»] }]

-- 支付 · 用户可第三方或苹果应用内支付
def paragraph_5829 : Clause :=
  clause 5829 "@5829" "414c87a99562dc67" [
    express .user .permission .provider [.«第三方或苹果应用内支付»],
    express .provider .effect .user [.«与第三方公司使用账号支付设备反洗钱必要信息»] { required := [.«完成订单支付»] },
    express .external .effect .provider [.«使用卡号有效期等支付信息»] { required := [.«选择其他金融机构»] }]

-- 安全 · 平台对应的效果为委托合作方使用必要设备账号和日志识别风险
def paragraph_6034 : Clause :=
  clause 6034 "@6034" "a6e7f7f70ca8de19" [
    express .provider .effect .user [.«委托合作方使用必要设备账号和日志识别风险»]]

-- 稳定 · 分析服务稳定性时，第三方可能使用服务和设备标识与应用安装使用信息
def paragraph_6118 : Clause :=
  clause 6118 "2).B" "f5e18e55e50e3e01" [
    express .external .possibility .provider [.«使用服务和设备标识与应用安装使用信息»] { required := [.«分析服务稳定性»] }]

-- 其他 · 平台可能委托基础设施分析客服商家会员等合作方
def paragraph_6200 : Clause :=
  clause 6200 "@6200" "65096c8c7ec8c16d" [
    express .provider .possibility .user [.«委托基础设施分析客服商家会员等合作方»]]

-- 接入 · 平台对应的效果为嵌入授权组件
def paragraph_6284 : Clause :=
  clause 6284 "@6284" "be44f604af894c4b" [
    express .provider .effect .user [.«嵌入授权组件»],
    express .provider .duty .user [.«严查接口和SDK并约定严格数据保护»]
      { required := [.«接入授权合作程序»],
        excluded := [.«合作方单独获同意»] }]

-- 详情 · 用户可查接入SDK详情
def paragraph_6458 : Clause :=
  clause 6458 "@6458" "71b3f9235fed0835" [
    express .user .permission .provider [.«查接入SDK详情»]] (needs := ["SDK详情"])

-- 转移 · 合并分立解散破产需转移时，平台应告知接收人名及联系信息
def paragraph_6495 : Clause :=
  clause 6495 "@6495" "d6751f5bcdd06116" [
    express .provider .duty .user [.«告知接收人名及联系信息»] { required := [.«合并分立解散破产需转移»] },
    express .external .duty .user [.«延续政策法定义务»] { required := [.«接收转移信息»] },
    express .external .duty .user [.«重新获同意»]
      { required := [.«接收转移信息»],
        alternatives := [.«改变处理目的», .«改变处理方式»] }]

-- 披露 · 排除满足主动选择及单独同意条件或确定违法或严重违约违规或为保护用户公众人身财产安全时，平台不得公开披露个人信息
def paragraph_6607 : Clause :=
  clause 6607 "@6607" "b65aca31ffb9ce5c" [
    express .provider .ban .user [.«公开披露个人信息»]
      { excluded := [.«满足主动选择及单独同意条件», .«确定违法或严重违约违规», .«为保护用户公众人身财产安全»] }]
    (needs := ["本节披露条件与无需同意情形"])

-- 选择 · 满足主动选择及单独同意条件时，平台可能公开披露个人信息
def paragraph_6630 : Clause :=
  clause 6630 "1@6630" "e1ed0baa6f57890b" [
    express .provider .possibility .user [.«公开披露个人信息»]
      { required := [.«满足主动选择及单独同意条件»] }] (sources := [6607])

-- 安全 · 确定违法或严重违约违规或为保护用户公众人身财产安全时，平台可能公开披露个人信息
def paragraph_6669 : Clause :=
  clause 6669 "2@6669" "caff1f4ad3e74a36" [
    express .provider .possibility .user [.«公开披露个人信息»]
      { alternatives := [.«确定违法或严重违约违规», .«为保护用户公众人身财产安全»] }] (sources := [6607])

-- 关停 · 停止运营时，平台应及时停止收集、通知或公告停运、删除或匿名化个人信息
def paragraph_6781 : Clause :=
  clause 6781 "@6781" "c34e9150dbecfd45" [
    express .provider .duty .user [.«及时停止收集», .«通知或公告停运», .«删除或匿名化个人信息»] { required := [.«停止运营»] }]

-- 免同意 · 法定或标准免同意情形时，平台无须转移公开需授权同意
def paragraph_6899 : Clause :=
  clause 6899 "@6899" "6b9fa730c520f0d8" [
    express .provider .noDuty .user [.«转移公开需授权同意»] { required := [.«法定或标准免同意情形»] },
    express .external .noDuty .user [.«合作方使用需授权同意»] { required := [.«法定或标准免同意情形»] }]

-- 合同 · 按要求缔约履约必要时，平台无须转移公开需授权同意
def paragraph_6955 : Clause :=
  clause 6955 "1@6955" "7c020c9ecf78fcad" [
    express .provider .noDuty .user [.«转移公开需授权同意»] { required := [.«按要求缔约履约必要»] },
    express .external .noDuty .user [.«合作方使用需授权同意»] { required := [.«按要求缔约履约必要»] },
    express .provider .effect .user [.«向提供者分享交易必要信息»]
      { required := [.«用户选购商品或服务»] }] (sources := [6899])

-- 法定 · 履行法定职责义务必要时，平台无须转移公开需授权同意
def paragraph_7052 : Clause :=
  clause 7052 "2@7052" "7f972848817e1004" [
    express .provider .noDuty .user [.«转移公开需授权同意»] { required := [.«履行法定职责义务必要»] },
    express .external .noDuty .user [.«合作方使用需授权同意»] { required := [.«履行法定职责义务必要»] },
    express .provider .possibility .user [.«共享个人信息»]
      { required := [.«履行法定职责义务必要»] }] (sources := [6899])

-- 紧急 · 应对公共卫生突发或紧急保护必要时，平台无须转移公开需授权同意
def paragraph_7137 : Clause :=
  clause 7137 "3" "f6da5799123b7d9d" [
    express .provider .noDuty .user [.«转移公开需授权同意»] { required := [.«应对公共卫生突发或紧急保护必要»] },
    express .external .noDuty .user [.«合作方使用需授权同意»]
      { required := [.«应对公共卫生突发或紧急保护必要»] }] (sources := [6899])

-- 公益 · 公益新闻监督等合理范围时，平台无须转移公开需授权同意
def paragraph_7179 : Clause :=
  clause 7179 "4" "d2122945f1f641f5" [
    express .provider .noDuty .user [.«转移公开需授权同意»] { required := [.«公益新闻监督等合理范围»] },
    express .external .noDuty .user [.«合作方使用需授权同意»]
      { required := [.«公益新闻监督等合理范围»] }] (sources := [6899])

-- 公开 · 合法公开信息合理范围时，平台无须转移公开需授权同意
def paragraph_7216 : Clause :=
  clause 7216 "5" "cd480e0a4d23cdda" [
    express .provider .noDuty .user [.«转移公开需授权同意»] { required := [.«合法公开信息合理范围»] },
    express .external .noDuty .user [.«合作方使用需授权同意»]
      { required := [.«合法公开信息合理范围»] }] (sources := [6899])

-- 其他 · 其他法定免同意情形时，平台无须转移公开需授权同意
def paragraph_7284 : Clause :=
  clause 7284 "6" "15abaeea8ac4f53e" [
    express .provider .noDuty .user [.«转移公开需授权同意»] { required := [.«其他法定免同意情形»] },
    express .external .noDuty .user [.«合作方使用需授权同意»]
      { required := [.«其他法定免同意情形»] }] (sources := [6899])

-- 权利 · 用户可查管信息
def paragraph_7306 : Clause :=
  clause 7306 "@7306" "6fb448475d733323" [
    express .user .permission .provider [.«查管信息»],
    express .provider .duty .user [.«响应请求»] { required := [.«符合法规要求的管理请求»] }]

-- 查改 · 用户可查阅更正补充
def paragraph_7361 : Clause :=
  clause 7361 "@7361" "7c0c72f94745719e" [
    express .user .permission .provider [.«查阅更正补充»]]

-- 安全 · 已登录时，用户可经我的头像进入账户与安全
def paragraph_7384 : Clause :=
  clause 7384 "1@7384" "88105eaa6b081288" [
    express .user .permission .provider [.«经我的头像进入账户与安全»]
      { required := [.«已登录»] }] (sources := [7361])

-- 安全 · 已登录时，用户可经我的进入账户与安全
def paragraph_7420 : Clause :=
  clause 7420 "2@7420" "c7ecfbbd647ea8c2" [
    express .user .permission .provider [.«经我的进入账户与安全»]
      { required := [.«已登录»] }] (sources := [7361])

-- 副本 · 用户可请求获得个人信息副本
def paragraph_7451 : Clause :=
  clause 7451 "@7451" "5df92e4b7cf7b821" [
    express .user .claim .provider [.«获得个人信息副本»],
    express .user .permission .provider [.«经客服或第八条联系方式请求副本»],
    express .provider .duty .user [.«提供副本»]
      { required := [.«已请求副本», .«符合法律要求», .«技术可行»] }]
    (needs := ["第八条"])

-- 删除 · 用户可按查改路径删除部分信息、申请注销删除全部信息
def paragraph_7557 : Clause :=
  clause 7557 "@7557" "f728a895d627957e" [
    express .user .permission .provider [.«按查改路径删除部分信息», .«申请注销删除全部信息»]] (sources := [7361])

-- 申请 · 具备下列请求事由时，用户可客服请求删除
def paragraph_7610 : Clause :=
  clause 7610 "@7610" "a235b1af1d9e5ed7" [
    express .user .permission .provider [.«客服请求删除»] { required := [.«具备下列请求事由»] }]

-- 违法 · 违法处理时，用户可客服请求删除
def paragraph_7643 : Clause :=
  clause 7643 "1@7643" "caef760178fbcb9f" [
    express .user .permission .provider [.«客服请求删除»] { required := [.«违法处理»] }] (sources := [7610])

-- 未同意 · 未经明确同意收集使用时，用户可客服请求删除
def paragraph_7666 : Clause :=
  clause 7666 "2@7666" "86ee20516d62ce83" [
    express .user .permission .provider [.«客服请求删除»]
      { required := [.«未经明确同意收集使用»] }] (sources := [7610])

-- 违约 · 严重违反约定处理时，用户可客服请求删除
def paragraph_7696 : Clause :=
  clause 7696 "3@7696" "855a4b34b714ba51" [
    express .user .permission .provider [.«客服请求删除»]
      { required := [.«严重违反约定处理»] }] (sources := [7610])

-- 目的 · 处理目的已实现或处理目的无法实现或处理不再必要时，用户可客服请求删除
def paragraph_7723 : Clause :=
  clause 7723 "4@7723" "1e6d64780b33c99f" [
    express .user .permission .provider [.«客服请求删除»]
      { alternatives := [.«处理目的已实现», .«处理目的无法实现», .«处理不再必要»] }] (sources := [7610])

-- 到期 · 停止提供产品服务或保存期限已满时，用户可客服请求删除
def paragraph_7757 : Clause :=
  clause 7757 "5@7757" "b93e2ecd57546318" [
    express .user .permission .provider [.«客服请求删除»]
      { alternatives := [.«停止提供产品服务», .«保存期限已满»] }] (sources := [7610])

-- 通知 · 决定响应删除请求，排除法规另定或接收方独立获授权时，平台尽力同时通知接收主体要求及时删除
def paragraph_7785 : Clause :=
  clause 7785 "5@7785" "fa3022300518fb06" [
    express .provider .effort .user [.«同时通知接收主体要求及时删除»]
      { required := [.«决定响应删除请求»],
        excluded := [.«法规另定», .«接收方独立获授权»] }]

-- 备份 · 已删相关信息且法律和技术限制时，平台可能无法立即删备份
def paragraph_7863 : Clause :=
  clause 7863 "5@7863" "c60890dc18eba5c4" [
    express .provider .possibility .user [.«无法立即删备份»] { required := [.«已删相关信息», .«法律和技术限制»] },
    express .provider .duty .user [.«安全存储限制其他处理至备份可清或匿名化»] { required := [.«已删相关信息», .«暂不能清除备份»] }]

-- 授权 · 用户可改变或撤回授权范围、账户安全管理绑定、个人信息收集管理中设置设备权限
def paragraph_7971 : Clause :=
  clause 7971 "@7971" "7e62e2ade15a8133" [
    express .user .permission .provider [.«改变或撤回授权范围», .«账户安全管理绑定», .«个人信息收集管理中设置设备权限»]]

-- 撤回 · 无法直接设置时，用户可客服修改授权
def paragraph_8076 : Clause :=
  clause 8076 "@8076" "40fc7ba5ebd89c8e" [
    express .user .permission .provider [.«客服修改授权»] { required := [.«无法直接设置»] },
    express .provider .possibility .user [.«可能无法响应改授权请求»]
      { alternatives := [.«基本功能必要», .«履行法定义务必要»] },
    express .provider .ban .user [.«继续处理对应个人信息»] { required := [.«已撤回授权»] },
    express .user .effect .provider [.«不影响此前获授权处理»] { required := [.«已撤回授权»] }] (sources := [7971])

-- 注销 · 用户可申请注销账号
def paragraph_8253 : Clause :=
  clause 8253 "@8253" "2f4ce7dbcd267d51" [
    express .user .permission .provider [.«申请注销账号»]]

-- 提交 · 已登录时，用户可经扫描王我的头像账号与安全提交注销申请
def paragraph_8272 : Clause :=
  clause 8272 "1@8272" "3fd77a353e603725" [
    express .user .permission .provider [.«经扫描王我的头像账号与安全提交注销申请»]
      { required := [.«已登录»] }] (sources := [8253])

-- 咨询 · 已登录时，用户可经扫描王我的设置咨询注销
def paragraph_8329 : Clause :=
  clause 8329 "2@8329" "7e44a920f6db7118" [
    express .user .permission .provider [.«经扫描王我的设置咨询注销»]
      { required := [.«已登录»] }] (sources := [8253])

-- 效果 · 主动注销完成时，平台应停止服务、依法删除或匿名化
def paragraph_8363 : Clause :=
  clause 8363 "2@8363" "2f20e83f1847d630" [
    express .provider .duty .user [.«停止服务», .«依法删除或匿名化»]
      { required := [.«主动注销完成»] }] (sources := [8253])

-- 决定 · 特定业务功能时，平台可能仅依自动机制决策
def paragraph_8429 : Clause :=
  clause 8429 "@8429" "06b4119c30a39faf" [
    express .provider .possibility .user [.«仅依自动机制决策»] { required := [.«特定业务功能»] },
    express .user .permission .provider [.«联系客服»] { required := [.«自动决策影响合法权益»] }]

-- 答复 · 用户可经客服或保护专职部门投诉信息权利问题
def paragraph_8504 : Clause :=
  clause 8504 "@8504" "41e2daf3675e4dac" [
    express .user .permission .provider [.«经客服或保护专职部门投诉信息权利问题»],
    express .group .permission .provider [.«经客服或保护专职部门投诉信息权利问题»] { required := [.«属监护近亲等有权主体»] },
    express .provider .duty .user [.«十五天内答复»] { required := [.«信息权利请求或投诉»] }]

-- 身份 · 信息权利请求或投诉时，平台可能先验证身份再处理
def paragraph_8616 : Clause :=
  clause 8616 "@8616" "65610ee63564c6d9" [
    express .provider .possibility .user [.«先验证身份再处理»] { required := [.«信息权利请求或投诉»] }]

-- 费用 · 合理请求时，平台对应的效果为原则免费
def paragraph_8697 : Clause :=
  clause 8697 "@8697" "52347fd22a7c6b36" [
    express .provider .effect .user [.«原则免费»] { required := [.«合理请求»] },
    express .provider .power .user [.«酌收费用»] { required := [.«多次超出合理»] },
    express .provider .possibility .user [.«拒绝请求»]
      { alternatives := [.«无身份直接关联», .«无正当理由重复», .«技术手段过多», .«他人权益风险», .«不切实际»] }]

-- 留存 · 排除法律强制留存时，平台不得超目的必要期留存
def paragraph_8853 : Clause :=
  clause 8853 "@8853" "7b07b3ce2fe80ded" [
    express .provider .ban .user [.«超目的必要期留存»] { excluded := [.«法律强制留存»] },
    express .provider .duty .user [.«自交易完成至少保存三年商品服务及交易信息»]
      { required := [.«适用所举电商法义务»] }]
    (needs := ["中华人民共和国电子商务法"])

-- 标准 · 判断期限采用下列主要标准
def paragraph_8944 : Clause :=
  clause 8944 "@8944" "0bce36fb13bfe39c" [] (reason := "判断期限采用下列主要标准")

-- 交易 · 平台对应的效果为考量交易和留档查询投诉所需
def paragraph_8967 : Clause :=
  clause 8967 "1@8967" "f253ec6e14aa8aeb" [
    express .provider .effect .user [.«考量交易和留档查询投诉所需»]] (sources := [8944])

-- 安全 · 平台对应的效果为考量服务安全质量
def paragraph_9007 : Clause :=
  clause 9007 "2@9007" "6370028cb3a49df8" [
    express .provider .effect .user [.«考量服务安全质量»]] (sources := [8944])

-- 同意 · 平台对应的效果为考量是否同意更长留存
def paragraph_9027 : Clause :=
  clause 9027 "3@9027" "5f2f246cfd36f8ad" [
    express .provider .effect .user [.«考量是否同意更长留存»]] (sources := [8944])

-- 诉讼 · 平台对应的效果为考量时效起诉辩护需要
def paragraph_9043 : Clause :=
  clause 9043 "4@9043" "66378f9494ae7526" [
    express .provider .effect .user [.«考量时效起诉辩护需要»]] (sources := [8944])

-- 特别 · 平台对应的效果为考量特别约定和法规
def paragraph_9079 : Clause :=
  clause 9079 "5@9079" "c8d58ad52c7c9111" [
    express .provider .effect .user [.«考量特别约定和法规»]] (sources := [8944])

-- 到期 · 已超保留期时，平台应依法删除或匿名化
def paragraph_9105 : Clause :=
  clause 9105 "5@9105" "808ddaefc881b876" [
    express .provider .duty .user [.«依法删除或匿名化»] { required := [.«已超保留期»] }]

-- 出境 · 境内产生或收集时，平台应境内服务器存储
def paragraph_9150 : Clause :=
  clause 9150 "@9150" "682280676bc60a1b" [
    express .provider .duty .user [.«境内服务器存储»] { required := [.«境内产生或收集»] },
    express .provider .ban .user [.«向境外提供个人信息»]
      { required := [.«境内产生或收集»],
        excluded := [.«单独同意», .«为履行用户合同», .«遵循法定义务»] }]

-- 安全 · 平台对应的效果为说明已采取行业标准措施和重要系统等保三级以上测评
def paragraph_9262 : Clause :=
  clause 9262 "@9262" "699584f8061c6d21" [
    express .provider .effect .user [.«说明已采取行业标准措施和重要系统等保三级以上测评»],
    express .provider .duty .user [.«采用加密防攻击与访问控制»],
    express .provider .effort .user [.«限授权人员访问»]]

-- 管理 · 平台对应的效果为说明已有全周期数据安全管理体系
def paragraph_9497 : Clause :=
  clause 9497 "@9497" "28302b34a98ec46d" [
    express .provider .effect .user [.«说明已有全周期数据安全管理体系»]]

-- 事件 · 防护受损致未授权处理等侵害权益时，平台应及时应急处置尽量降低影响
def paragraph_9584 : Clause :=
  clause 9584 "@9584" "9c29096308ccda9e" [
    express .provider .duty .user [.«及时应急处置尽量降低影响»] { required := [.«防护受损致未授权处理等侵害权益»] },
    express .provider .duty .user [.«依法告知安全事件情况影响措施建议补救», .«按监管要求上报»] { required := [.«个人信息安全事件»] },
    express .provider .duty .user [.«合理有效公告»] { required := [.«个人信息安全事件», .«难以逐一告知»] }]

-- 修订 · 新服务及流程变化时，平台可能更新政策说明变化
def paragraph_9852 : Clause :=
  clause 9852 "@9852" "2daf03edb1d702da" [
    express .provider .possibility .user [.«更新政策说明变化»] { required := [.«新服务及流程变化»] },
    express .provider .ban .user [.«限制政策权利»] { excluded := [.«明确同意»] }]

-- 重大 · 重大变更时，平台应网站公示或弹窗等显著通知
def paragraph_9955 : Clause :=
  clause 9955 "@9955" "b7731cffd39b5616" [
    express .provider .duty .user [.«网站公示或弹窗等显著通知»] { required := [.«重大变更»] }]

-- 列举 · 重大变更示例开放
def paragraph_10011 : Clause :=
  clause 10011 "@10011" "184ee70294e63202" [] (reason := "重大变更示例开放")

-- 模式 · 业务模式重大变化时，平台对应的效果为构成重大变更
def paragraph_10029 : Clause :=
  clause 10029 "1@10029" "48e58a27676d918b" [
    express .provider .effect .user [.«构成重大变更»] { required := [.«业务模式重大变化»] }] (sources := [10011])

-- 主体 · 业务交易变更主体且目的或方式改变时，平台对应的效果为构成重大变更
def paragraph_10077 : Clause :=
  clause 10077 "2@10077" "33d1b32e23eedf70" [
    express .provider .effect .user [.«构成重大变更»]
      { required := [.«业务交易变更主体且目的或方式改变»] }] (sources := [10011])

-- 对象 · 共享披露主要对象变化时，平台对应的效果为构成重大变更
def paragraph_10123 : Clause :=
  clause 10123 "3@10123" "dd052ed4ae2f31a6" [
    express .provider .effect .user [.«构成重大变更»]
      { required := [.«共享披露主要对象变化»] }] (sources := [10011])

-- 权利 · 信息权利及行使方式重大变化时，平台对应的效果为构成重大变更
def paragraph_10147 : Clause :=
  clause 10147 "4@10147" "43ae61ca91521569" [
    express .provider .effect .user [.«构成重大变更»]
      { required := [.«信息权利及行使方式重大变化»] }] (sources := [10011])

-- 渠道 · 保护负责人联络和投诉渠道变化时，平台对应的效果为构成重大变更
def paragraph_10171 : Clause :=
  clause 10171 "5@10171" "4fc06f45d90ad7ae" [
    express .provider .effect .user [.«构成重大变更»]
      { required := [.«保护负责人联络和投诉渠道变化»] }] (sources := [10011])

-- 评估 · 影响评估表明重大影响时，平台对应的效果为构成重大变更
def paragraph_10201 : Clause :=
  clause 10201 "6@10201" "464d079b69db2aa9" [
    express .provider .effect .user [.«构成重大变更»]
      { required := [.«影响评估表明重大影响»] }] (sources := [10011])

-- 年龄 · 用户可免注册登录使用扫描王
def paragraph_10243 : Clause :=
  clause 10243 "@10243" "84288744c8320e37" [
    express .user .permission .provider [.«免注册登录使用扫描王»],
    express .provider .effect .user [.«一般无法识别年龄»],
    express .minor .duty .provider [.«请监护人阅读且获同意再使用提供信息»]]

-- 回复 · 通过所列途径提出相关请求时，平台应十五天内答复
def paragraph_10351 : Clause :=
  clause 10351 "@10351" "b815de14dd2ff198" [
    express .provider .duty .user [.«十五天内答复»] { required := [.«通过所列途径提出相关请求»] }]

-- 客服 · 用户可客服咨询建议政策
def paragraph_10382 : Clause :=
  clause 10382 "1@10382" "2821a3f2e33af7b3" [
    express .user .permission .provider [.«客服咨询建议政策»]] (sources := [10351])

-- 联系 · 用户可邮件或电话联系保护专职部门
def paragraph_10424 : Clause :=
  clause 10424 "2@10424" "63af9aa983dad506" [
    express .user .permission .provider [.«邮件或电话联系保护专职部门»],
    express .user .duty .provider [.«注明与扫描王有关并说明具体事实»] { required := [.«联系个人信息保护专职部门»] },
    express .provider .possibility .user [.«不回复»] { required := [.«与政策或个人信息权利无关»] },
    express .user .permission .provider [.«向被告住所地有管辖权法院起诉»]
      { required := [.«不满意回复»] }] (sources := [10351])

-- 产品 · 夸克扫描王应用和小程序
def paragraph_10663 : Clause :=
  clause 10663 "@10663" "8968b6be20f7b7fb" [] (reason := "夸克扫描王应用和小程序")

-- 提供者 · 广州市动悦信息技术有限公司
def paragraph_10720 : Clause :=
  clause 10720 "@10720" "78918d71f53f8ead" [] (reason := "广州市动悦信息技术有限公司")

-- 关联 · 以上市年报披露的服务提供者关联公司为准
def paragraph_10747 : Clause :=
  clause 10747 "@10747" "6ab8a330eea1db27" [] (reason := "以上市年报披露的服务提供者关联公司为准")

-- 范围 · 可识别自然人信息排除匿名化
def paragraph_10824 : Clause :=
  clause 10824 "@10824" "316feae7420ef07a" [] (reason := "可识别自然人信息排除匿名化")

-- 敏感 · 依泄露非法使用风险及类别含不满十四岁者个人信息
def paragraph_10876 : Clause :=
  clause 10876 "@10876" "32c917a63b6e84ba" [] (reason := "依泄露非法使用风险及类别含不满十四岁者个人信息")

-- 儿童 · 未满十四周岁
def paragraph_10989 : Clause :=
  clause 10989 "@10989" "7b959f786b5a8b76" [] (reason := "未满十四周岁")

-- 设备 · 设备标识应用系统及网络环境蓝牙传感器广播组件剪贴板等按实际
def paragraph_11006 : Clause :=
  clause 11006 "@11006" "9a6128e5e957bbb1" [] (reason := "设备标识应用系统及网络环境蓝牙传感器广播组件剪贴板等按实际")

-- 日志 · 使用产品服务时，平台对应的效果为自动收集点击崩溃性能日志和网络环境等使用详情
def paragraph_11270 : Clause :=
  clause 11270 "@11270" "f5c4727ab3fe0738" [
    express .provider .effect .user [.«自动收集点击崩溃性能日志和网络环境等使用详情»] { required := [.«使用产品服务»] }]

-- 去标识 · 无额外信息时无法识别
def paragraph_11371 : Clause :=
  clause 11371 "@11371" "8f19dcfddcc98b50" [] (reason := "无额外信息时无法识别")

-- 匿名化 · 无法识别且不能复原
def paragraph_11414 : Clause :=
  clause 11414 "@11414" "26da07f0cdf4a49f" [] (reason := "无法识别且不能复原")

def agreement : Agreement where
  version := "alibaba-quarkscan-privacy-cn-f54425dd8e8ea2cf"
  operator := "广州市动悦信息技术有限公司"
  clauses := [
    paragraph_77, paragraph_293, paragraph_443, paragraph_688,
    paragraph_786, paragraph_872, paragraph_915, paragraph_987,
    paragraph_1087, paragraph_1209, paragraph_1241, paragraph_1438,
    paragraph_1580, paragraph_1670, paragraph_1826, paragraph_1903,
    paragraph_1991, paragraph_2126, paragraph_2229, paragraph_2360,
    paragraph_2456, paragraph_2605, paragraph_2647, paragraph_2759,
    paragraph_2854, paragraph_3061, paragraph_3151, paragraph_3404,
    paragraph_3564, paragraph_3690, paragraph_3818, paragraph_3889,
    paragraph_4100, paragraph_4476, paragraph_4605, paragraph_4653,
    paragraph_4792, paragraph_4830, paragraph_5076, paragraph_5275,
    paragraph_5294, paragraph_5346, paragraph_5396, paragraph_5493,
    paragraph_5547, paragraph_5727, paragraph_5829, paragraph_6034,
    paragraph_6118, paragraph_6200, paragraph_6284, paragraph_6458,
    paragraph_6495, paragraph_6607, paragraph_6630, paragraph_6669,
    paragraph_6781, paragraph_6899, paragraph_6955, paragraph_7052,
    paragraph_7137, paragraph_7179, paragraph_7216, paragraph_7284,
    paragraph_7306, paragraph_7361, paragraph_7384, paragraph_7420,
    paragraph_7451, paragraph_7557, paragraph_7610, paragraph_7643,
    paragraph_7666, paragraph_7696, paragraph_7723, paragraph_7757,
    paragraph_7785, paragraph_7863, paragraph_7971, paragraph_8076,
    paragraph_8253, paragraph_8272, paragraph_8329, paragraph_8363,
    paragraph_8429, paragraph_8504, paragraph_8616, paragraph_8697,
    paragraph_8853, paragraph_8944, paragraph_8967, paragraph_9007,
    paragraph_9027, paragraph_9043, paragraph_9079, paragraph_9105,
    paragraph_9150, paragraph_9262, paragraph_9497, paragraph_9584,
    paragraph_9852, paragraph_9955, paragraph_10011, paragraph_10029,
    paragraph_10077, paragraph_10123, paragraph_10147, paragraph_10171,
    paragraph_10201, paragraph_10243, paragraph_10351, paragraph_10382,
    paragraph_10424, paragraph_10663, paragraph_10720, paragraph_10747,
    paragraph_10824, paragraph_10876, paragraph_10989, paragraph_11006,
    paragraph_11270, paragraph_11371, paragraph_11414]

end Lean4Terms.Corporations.Alibaba.QuarkScan.CN.Privacy.Effective20240627Hf54425dd
