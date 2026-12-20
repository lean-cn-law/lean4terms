import Lean4Terms.Domains.Terms.Agreement

namespace Lean4Terms.Corporations.Alibaba.UC.CN.Privacy.Effective20240618H2ffae7a1

open Lean4Terms.Agreements

-- 变更 · 六月十一日增加书签管理与处理说明
def paragraph_75 : Clause :=
  clause 75 "@75" "da48d625f6da5ef4" [] (reason := "六月十一日增加书签管理与处理说明")

-- 目的 · 平台应依法采取安全保护措施
def paragraph_165 : Clause :=
  clause 165 "@165" "0765f2e75a23669e" [
    express .provider .duty .user [.«依法采取安全保护措施»]]

-- 阅读 · 用户应先细读理解并同意重点限制等
def paragraph_382 : Clause :=
  clause 382 "@382" "ae52b91e08004aa1" [
    express .user .duty .provider [.«先细读理解并同意重点限制等»],
    express .provider .effort .user [.«通俗解释术语»],
    express .provider .possibility .user [.«以即时告知功能说明等补充»],
    express .parties .effect .provider [.«即时告知和功能说明等并入同效»],
    express .user .permission .provider [.«联系咨询建议»]]

-- 功能 · 用户对应的效果为同意基本功能政策只及浏览搜索下载资讯等必要处理
def paragraph_737 : Clause :=
  clause 737 "@737" "54ba0ca32b7edf79" [
    express .user .effect .provider [.«同意基本功能政策只及浏览搜索下载资讯等必要处理»],
    express .provider .duty .user [.«单独征同意»] { required := [.«具体使用小游戏等扩展功能收集信息»] }]

-- 授权 · 使用相应基本功能时，用户应授权收集使用必要信息
def paragraph_886 : Clause :=
  clause 886 "@886" "c3079f62aeb4d734" [
    express .user .duty .provider [.«授权收集使用必要信息»] { required := [.«使用相应基本功能»] },
    express .user .effect .provider [.«不能正常使用相应产品服务»] { required := [.«拒绝所需信息»] }]

-- 注册 · 创建UC账号时，用户应提供手机号会员名和密码
def paragraph_981 : Clause :=
  clause 981 "@981" "babb1bbe3732cf78" [
    express .user .duty .provider [.«提供手机号会员名和密码»] { required := [.«创建UC账号»] },
    express .user .effect .provider [.«不能注册»] { required := [.«拒绝注册资料»] },
    express .user .permission .provider [.«浏览搜索»] { required := [.«拒绝注册资料»] },
    express .user .permission .provider [.«以列明第三方账号登录»],
    express .provider .effect .user [.«按授权页收集昵称头像等»] { required := [.«第三方账号登录»] },
    express .user .permission .provider [.«自选完善头像昵称»] { required := [.«已注册»] }]

-- 核验 · 发布评论或发布动态或文件分享或更换绑定手机号时，平台对应的效果为收集手机号核验
def paragraph_1217 : Clause :=
  clause 1217 "@1217" "874e659ccf7c3a8e" [
    express .provider .effect .user [.«收集手机号核验»]
      { alternatives := [.«发布评论», .«发布动态», .«文件分享», .«更换绑定手机号»] }]

-- 搜索 · 用户可搜索浏览网页
def paragraph_1343 : Clause :=
  clause 1343 "@1343" "c8bc15d8877bd6a3" [
    express .user .permission .provider [.«搜索浏览网页»],
    express .provider .effect .user [.«收集搜索和浏览内容时间次数含图音等», .«部分本地暂存和展示搜索史»]
      { alternatives := [.«搜索», .«网页浏览»] },
    express .provider .effect .user [.«按需申请麦克风相机或图片»] { alternatives := [.«语音搜索», .«图片搜索»] }]

-- 运营 · 搜索或网页浏览时，平台对应的效果为自动收集设备及日志用于识别适配展示与运营
def paragraph_1546 : Clause :=
  clause 1546 "@1546" "c6d7b92a434a6921" [
    express .provider .effect .user [.«自动收集设备及日志用于识别适配展示与运营»] { alternatives := [.«搜索», .«网页浏览»] }]

-- 无痕 · 退出无痕模式或重启后结束无痕时，平台对应的效果为清除本地搜索浏览史缓存及Cookie并不展示
def paragraph_1673 : Clause :=
  clause 1673 "@1673" "c89736f5d633d7d2" [
    express .provider .effect .user [.«清除本地搜索浏览史缓存及Cookie并不展示»]
      { alternatives := [.«退出无痕模式», .«重启后结束无痕»] },
    express .provider .effect .user [.«仍收设备与服务日志并用于优化»] { required := [.«使用无痕模式»] }]

-- 书签 · 排除主动使用书签功能时，平台不得读取处理书签
def paragraph_1850 : Clause :=
  clause 1850 "@1850" "0ffb52fd632c1cb9" [
    express .provider .ban .user [.«读取处理书签»] { excluded := [.«主动使用书签功能»] },
    express .provider .ban .user [.«后台自动采集书签»],
    express .provider .effect .user [.«默认书签留本地»],
    express .provider .effect .user [.«同步书签到服务器»] { required := [.«已登录», .«开启书签云同步»] },
    express .user .permission .provider [.«删除本地书签»],
    express .user .permission .provider [.«删除云端书签»] { required := [.«关闭书签云同步»] }]

-- 资讯 · 用户可浏览收藏点赞评论和反馈举报资讯
def paragraph_2072 : Clause :=
  clause 2072 "@2072" "5ce0f1e6ed4a1c8c" [
    express .user .permission .provider [.«浏览收藏点赞评论和反馈举报资讯»],
    express .provider .possibility .user [.«收集并关联账号互动记录»] { required := [.«浏览互动资讯»] },
    express .user .possibility .provider [.«提交联系方式»]
      { alternatives := [.«投诉资讯», .«反馈资讯», .«举报资讯»] },
    express .provider .effect .user [.«展示昵称头像发布内容和IP属地»] { required := [.«发布评论»] }]

-- 推荐 · 平台对应的效果为用兴趣选择设备标识日志授权资料等预测偏好、同时提供非个性化信息与搜索结果
def paragraph_2320 : Clause :=
  clause 2320 "@2320" "ead4d49ddc44e8d3" [
    express .provider .effect .user [.«用兴趣选择设备标识日志授权资料等预测偏好», .«同时提供非个性化信息与搜索结果»],
    express .provider .ban .user [.«向第三方广告平台分享搜索记录作跨平台推荐»] { excluded := [.«用户同意»] }]

-- 排序 · 个性化推荐或检索排序时，平台对应的效果为预测匹配排序并动态反馈优化且引入多样性
def paragraph_2516 : Clause :=
  clause 2516 "@2516" "03ec450a8dcfb2ee" [
    express .provider .effect .user [.«预测匹配排序并动态反馈优化且引入多样性»] { required := [.«个性化推荐或检索排序»] }]

-- 路径 · 用户可管理个性化推荐
def paragraph_2674 : Clause :=
  clause 2674 "@2674" "37e426b43b938d20" [
    express .user .permission .provider [.«管理个性化推荐»]]

-- 广告 · 用户可隐私设置管理个性化广告
def paragraph_2694 : Clause :=
  clause 2694 "1" "55b01fb11ba3699f" [
    express .user .permission .provider [.«隐私设置管理个性化广告»]] (sources := [2674])

-- 内容 · 用户可隐私设置管理个性化内容
def paragraph_2759 : Clause :=
  clause 2759 "2" "bd0c92726bf81ce8" [
    express .user .permission .provider [.«隐私设置管理个性化内容»]] (sources := [2674])

-- 标识 · 安卓设备时，用户可系统管理OAID
def paragraph_2822 : Clause :=
  clause 2822 "3" "ac4c92375474a4dd" [
    express .user .permission .provider [.«系统管理OAID»] { required := [.«安卓设备»] }] (sources := [2674])

-- 兴趣 · 用户可隐私设置阅读体验管理兴趣标签
def paragraph_2864 : Clause :=
  clause 2864 "4" "6c5b62d4d19ac81d" [
    express .user .permission .provider [.«隐私设置阅读体验管理兴趣标签»]] (sources := [2674])

-- 历史 · 用户可隐私设置永久清理历史行为
def paragraph_2918 : Clause :=
  clause 2918 "5" "20c3c3420502b5ed" [
    express .user .permission .provider [.«隐私设置永久清理历史行为»]] (sources := [2674])

-- 开屏 · 用户可开关摇一摇互动广告
def paragraph_2968 : Clause :=
  clause 2968 "6" "f7384c5d3b536696" [
    express .user .permission .provider [.«开关摇一摇互动广告»]] (sources := [2674])

-- 文件 · 用户可下载管理公开资源及管理本地文件
def paragraph_3039 : Clause :=
  clause 3039 "@3039" "860761b920ee182c" [
    express .user .permission .provider [.«下载管理公开资源及管理本地文件»],
    express .provider .effect .user [.«请求读写存储权限»] { alternatives := [.«下载文件», .«管理文件», .«备份文件»] }]

-- 通知 · 平台可能用主动提供联系渠道发送多类通知、短信电话弹窗等推送商业信息
def paragraph_3200 : Clause :=
  clause 3200 "@3200" "6eb9e20e8c774881" [
    express .provider .possibility .user [.«用主动提供联系渠道发送多类通知», .«短信电话弹窗等推送商业信息»],
    express .user .permission .provider [.«消息链接或应用设置退订商业信息», .«跳过等关闭弹窗»]]

-- 消息 · 平台对应的效果为客户端推送通知
def paragraph_3446 : Clause :=
  clause 3446 "@3446" "6db17c57b4e2d833" [
    express .provider .effect .user [.«客户端推送通知»],
    express .user .permission .provider [.«设备或应用设置通知»]]

-- 剪贴 · 分享信息或接收分享或参加活动时，平台对应的效果为本地读取剪贴板识别口令等
def paragraph_3555 : Clause :=
  clause 3555 "@3555" "f9ea4b5b1ddbac10" [
    express .provider .effect .user [.«本地读取剪贴板识别口令等»]
      { alternatives := [.«分享信息», .«接收分享», .«参加活动»] },
    express .provider .ban .user [.«上传剪贴板内容»] { excluded := [.«本地识别出UC相关指令»] },
    express .provider .ban .user [.«收集全部剪贴板»],
    express .provider .effect .user [.«上传分享图片»] { required := [.«分享图片»] },
    express .provider .effect .user [.«访问存储保存图片»] { required := [.«保存分享图片»] },
    express .provider .ban .user [.«读取上传其他文件图片»] { required := [.«保存分享图片»] }]

-- 验身 · 联系平台或请求处理争议时，平台可能要求必要身份资料
def paragraph_3781 : Clause :=
  clause 3781 "@3781" "617df0eb677ee0c6" [
    express .provider .possibility .user [.«要求必要身份资料»] { alternatives := [.«联系平台», .«请求处理争议»] }]

-- 客服 · 平台可能保存沟通记录资料
def paragraph_3839 : Clause :=
  clause 3839 "@3839" "269165ffc81a8e75" [
    express .provider .possibility .user [.«保存沟通记录资料»],
    express .provider .effect .user [.«使用账号和订单信息»]
      { alternatives := [.«咨询具体订单», .«投诉具体订单», .«建议具体订单»] }]

-- 智能 · 平台对应的效果为深度学习问答语音与沟通资料去标识并按使用记录改进客服
def paragraph_3983 : Clause :=
  clause 3983 "@3983" "cc45d80daf7bf81e" [
    express .provider .effect .user [.«深度学习问答语音与沟通资料去标识并按使用记录改进客服»],
    express .provider .effect .user [.«用沟通资料训练智能客服»] { required := [.«已去标识化», .«无法识别身份»] },
    express .provider .duty .user [.«显著提示»] { required := [.«使用智能客服»] }]

-- 风控 · 触发异常行为时，平台可能收集设备传感应用网络等并结合交易日志合法共享资料风控核验
def paragraph_4141 : Clause :=
  clause 4141 "@4141" "22a0cc57246ce0df" [
    express .provider .possibility .user [.«收集设备传感应用网络等并结合交易日志合法共享资料风控核验»]
      { required := [.«触发异常行为»] },
    express .external .possibility .provider [.«收集设备环境等并结合已有合规信息风控»] { required := [.«触发异常行为»] },
    express .provider .duty .user [.«依法采取必要记录审计分析处置措施»] { required := [.«异常风控»] }]

-- 权限 · 平台可能通过系统权限收集基本功能信息
def paragraph_4698 : Clause :=
  clause 4698 "@4698" "f5dbc3e3f924cb79" [
    express .provider .possibility .user [.«通过系统权限收集基本功能信息»],
    express .user .effect .provider [.«其他功能不受影响»] { required := [.«拒开权限»] },
    express .user .permission .provider [.«设备与隐私设置按项管理权限»],
    express .provider .ban .user [.«继续依该权限收集使用»] { required := [.«关闭权限»] },
    express .user .effect .provider [.«不影响此前获授权处理»] { required := [.«关闭权限»] }]

-- 清单 · 用户可查应用权限说明
def paragraph_4891 : Clause :=
  clause 4891 "@4891" "b814eeb46d99a6ec" [
    express .user .permission .provider [.«查应用权限说明»]] (needs := ["应用权限申请与使用情况说明"])

-- 标识 · 平台可能发送Cookie等识别存储访问情况用于安全效率等
def paragraph_4931 : Clause :=
  clause 4931 "@4931" "5602d5c14c3c8278" [
    express .provider .possibility .user [.«发送Cookie等识别存储访问情况用于安全效率等»],
    express .provider .ban .user [.«用Cookie作政策外目的»]]

-- 偏好 · 平台可能用Cookie展示内容或优化广告
def paragraph_5169 : Clause :=
  clause 5169 "@5169" "2cd215caf5914270" [
    express .provider .possibility .user [.«用Cookie展示内容或优化广告»],
    express .user .permission .provider [.«清缓存调整或拒收Cookie»] { required := [.«有相应浏览器功能»] },
    express .user .possibility .provider [.«依赖功能不可用»] { required := [.«修改Cookie设置»] }]

-- 他人 · 提供其他用户个人信息时，用户应事先获得合法授权
def paragraph_5334 : Clause :=
  clause 5334 "@5334" "c216537ab8452491" [
    express .user .duty .provider [.«事先获得合法授权»] { required := [.«提供其他用户个人信息»] }]

-- 新用 · 改作政策未列用途或改变收集特定目的时，平台应事先获同意
def paragraph_5385 : Clause :=
  clause 5385 "@5385" "e0b7fda414c72b8c" [
    express .provider .duty .user [.«事先获同意»] { alternatives := [.«改作政策未列用途», .«改变收集特定目的»] }]

-- 训练 · 已安全加密且严格去标识化且不能再识别特定个人时，平台对应的效果为机器学习模型训练分析挖掘用于优化研发决策
def paragraph_5440 : Clause :=
  clause 5440 "@5440" "b15533877a74363c" [
    express .provider .effect .user [.«机器学习模型训练分析挖掘用于优化研发决策»]
      { required := [.«已安全加密», .«严格去标识化», .«不能再识别特定个人»] },
    express .user .permission .provider [.«查看算法备案»]] (needs := ["UC浏览器算法原理及数据处理情况说明"])

-- 合作 · 与合作方合作时，平台应遵守下列数据合作原则
def paragraph_5626 : Clause :=
  clause 5626 "@5626" "82e0e25d711f1a5a" [
    express .provider .duty .user [.«遵守下列数据合作原则»] { required := [.«与合作方合作»] }]

-- 必要 · 与合作方合作时，平台应合法基础目的正当并最小处理
def paragraph_5645 : Clause :=
  clause 5645 "1)" "7aa553b00d38a192" [
    express .provider .duty .user [.«合法基础目的正当并最小处理»]
      { required := [.«与合作方合作»] }] (sources := [5626])

-- 决定 · 与合作方合作时，平台应尊重用户知情与决定权
def paragraph_5698 : Clause :=
  clause 5698 "2)" "032cec4dfd1355d4" [
    express .provider .duty .user [.«尊重用户知情与决定权»] { required := [.«与合作方合作»] }] (sources := [5626])

-- 评估 · 与合作方合作时，平台应保障安全审查目的和能力要求遵约
def paragraph_5749 : Clause :=
  clause 5749 "3)" "d80adf539a5f4c98" [
    express .provider .duty .user [.«保障安全审查目的和能力要求遵约»]
      { required := [.«与合作方合作»] }] (sources := [5626])

-- 清单 · 用户可三方共享清单查合作方
def paragraph_5838 : Clause :=
  clause 5838 "3)@5838" "771ff5843ee8279c" [
    express .user .permission .provider [.«三方共享清单查合作方»]]

-- 主体 · 合作方包含提供相应服务的关联方和第三方
def paragraph_5887 : Clause :=
  clause 5887 "@5887" "e68d918fbf122290" [] (reason := "合作方包含提供相应服务的关联方和第三方")

-- 委托 · 平台可能委托授权方代表服务或履职
def paragraph_5939 : Clause :=
  clause 5939 "@5939" "569ee21db1d7de10" [
    express .provider .possibility .user [.«委托授权方代表服务或履职»],
    express .provider .duty .user [.«仅限定目的委托且约束不得超范围»] { required := [.«委托处理»] },
    express .external .ban .provider [.«接触超出履职所需信息»] { required := [.«受托处理»] },
    express .external .duty .user [.«另获用户同意»] { required := [.«用于非委托目的»] }]

-- 共同 · 共同处理时，平台应签约定责合规保障安全
def paragraph_6119 : Clause :=
  clause 6119 "@6119" "b2c3f2ddd5250b6e" [
    express .provider .duty .user [.«签约定责合规保障安全»] { required := [.«共同处理»] }]

-- 支付 · 订单支付时，用户应使用列明支付账号并选支付方式
def paragraph_6211 : Clause :=
  clause 6211 "@6211" "582ccf1bcb6e8385" [
    express .user .duty .provider [.«使用列明支付账号并选支付方式»] { required := [.«订单支付»] },
    express .provider .effect .user [.«经SDK等提供账号订单及法定必要信息»] { required := [.«订单支付»] },
    express .provider .possibility .user [.«向苹果提供必要记录协助评估»] { required := [.«处理退款请求»] }]

-- 广告 · 采用行业通用安全技术时，平台对应的效果为委托投放覆盖效果数据处理
def paragraph_6371 : Clause :=
  clause 6371 "@6371" "250537161522c1c7" [
    express .provider .effect .user [.«委托投放覆盖效果数据处理»] { required := [.«采用行业通用安全技术»] },
    express .provider .ban .user [.«委托处理身份信息»] { required := [.«广告合作»] }]

-- 安全 · 受托保障安全时，第三方可能使用严格去标识化必要设备账号日志
def paragraph_6448 : Clause :=
  clause 6448 "@6448" "4ff526ca96e67aaa" [
    express .external .possibility .provider [.«使用严格去标识化必要设备账号日志»] { required := [.«受托保障安全»] }]

-- 稳定 · 受托稳定性分析时，第三方可能使用服务与处理后标识安装等信息
def paragraph_6531 : Clause :=
  clause 6531 "3).B" "a77aed52724f6e09" [
    express .external .possibility .provider [.«使用服务与处理后标识安装等信息»] { required := [.«受托稳定性分析»] }]

-- 支持 · 平台可能委托其他基础设施分析客服等支持方
def paragraph_6623 : Clause :=
  clause 6623 "@6623" "1585d55a27671b17" [
    express .provider .possibility .user [.«委托其他基础设施分析客服等支持方»]]

-- 接入 · 平台对应的效果为嵌入SDK等
def paragraph_6698 : Clause :=
  clause 6698 "@6698" "60569fc4c1a42cc2" [
    express .provider .effect .user [.«嵌入SDK等»],
    express .provider .duty .user [.«安全检测接口和SDK并约定严格保护»] { required := [.«接入授权合作程序»] }]

-- 详情 · 用户可查接入SDK详情
def paragraph_6856 : Clause :=
  clause 6856 "@6856" "fe64a6f69542e6ce" [
    express .user .permission .provider [.«查接入SDK详情»]] (needs := ["SDK详情"])

-- 转移 · 合并分立解散破产需转移时，平台应告知接收人名及联系信息
def paragraph_6882 : Clause :=
  clause 6882 "@6882" "d6751f5bcdd06116" [
    express .provider .duty .user [.«告知接收人名及联系信息»] { required := [.«合并分立解散破产需转移»] },
    express .external .duty .user [.«延续政策法定义务»] { required := [.«接收转移信息»] },
    express .external .duty .user [.«重新获同意»]
      { required := [.«接收转移信息»],
        alternatives := [.«改变处理目的», .«改变处理方式»] }]

-- 披露 · 排除满足主动选择及单独同意条件或确定严重违法违规违约或为保护用户公众人身财产安全时，平台不得公开披露个人信息
def paragraph_6994 : Clause :=
  clause 6994 "@6994" "b65aca31ffb9ce5c" [
    express .provider .ban .user [.«公开披露个人信息»]
      { excluded := [.«满足主动选择及单独同意条件», .«确定严重违法违规违约», .«为保护用户公众人身财产安全»] }]
    (needs := ["本节披露条件与无需同意情形"])

-- 选择 · 满足主动选择及单独同意条件时，平台可能公开披露个人信息
def paragraph_7017 : Clause :=
  clause 7017 "1@7017" "e1ed0baa6f57890b" [
    express .provider .possibility .user [.«公开披露个人信息»]
      { required := [.«满足主动选择及单独同意条件»] }] (sources := [6994])

-- 安全 · 确定严重违法违规违约或为保护用户公众人身财产安全时，平台可能公开披露个人信息
def paragraph_7056 : Clause :=
  clause 7056 "2@7056" "9bc4775d6263fa56" [
    express .provider .possibility .user [.«公开披露个人信息»]
      { alternatives := [.«确定严重违法违规违约», .«为保护用户公众人身财产安全»] }] (sources := [6994])

-- 关停 · 停止运营时，平台应及时停止收集、通知或公告停运、依留存删除条款删或匿名化相关信息
def paragraph_7172 : Clause :=
  clause 7172 "@7172" "6b102c192cb28f52" [
    express .provider .duty .user [.«及时停止收集», .«通知或公告停运», .«依留存删除条款删或匿名化相关信息»]
      { required := [.«停止运营»] }]
    (needs := ["存储期限", "删除"])

-- 免同意 · 法定或标准免同意情形时，平台无须转移公开需授权同意
def paragraph_7323 : Clause :=
  clause 7323 "@7323" "6b9fa730c520f0d8" [
    express .provider .noDuty .user [.«转移公开需授权同意»] { required := [.«法定或标准免同意情形»] },
    express .external .noDuty .user [.«合作方使用需授权同意»] { required := [.«法定或标准免同意情形»] }]

-- 合同 · 按要求缔约履约必要时，平台无须转移公开需授权同意
def paragraph_7379 : Clause :=
  clause 7379 "1@7379" "ac24a5ce04ad8119" [
    express .provider .noDuty .user [.«转移公开需授权同意»] { required := [.«按要求缔约履约必要»] },
    express .external .noDuty .user [.«合作方使用需授权同意»] { required := [.«按要求缔约履约必要»] },
    express .provider .effect .user [.«分享必要订单信息给相关服务商或市场运营者»]
      { required := [.«用户选购商品或服务»] }] (sources := [7323])

-- 法定 · 履行法定职责义务必要时，平台无须转移公开需授权同意
def paragraph_7496 : Clause :=
  clause 7496 "2@7496" "09f626d690b54685" [
    express .provider .noDuty .user [.«转移公开需授权同意»] { required := [.«履行法定职责义务必要»] },
    express .external .noDuty .user [.«合作方使用需授权同意»] { required := [.«履行法定职责义务必要»] },
    express .provider .possibility .user [.«共享个人信息»]
      { required := [.«履行法定职责义务必要»] }] (sources := [7323])

-- 紧急 · 应对公共卫生突发或紧急保护必要时，平台无须转移公开需授权同意
def paragraph_7581 : Clause :=
  clause 7581 "3@7581" "f52725f6d13fd9d3" [
    express .provider .noDuty .user [.«转移公开需授权同意»] { required := [.«应对公共卫生突发或紧急保护必要»] },
    express .external .noDuty .user [.«合作方使用需授权同意»]
      { required := [.«应对公共卫生突发或紧急保护必要»] }] (sources := [7323])

-- 公益 · 公益新闻监督等合理范围时，平台无须转移公开需授权同意
def paragraph_7623 : Clause :=
  clause 7623 "4@7623" "a012f03b77d7681a" [
    express .provider .noDuty .user [.«转移公开需授权同意»] { required := [.«公益新闻监督等合理范围»] },
    express .external .noDuty .user [.«合作方使用需授权同意»]
      { required := [.«公益新闻监督等合理范围»] }] (sources := [7323])

-- 公开 · 合法公开信息合理范围时，平台无须转移公开需授权同意
def paragraph_7660 : Clause :=
  clause 7660 "5@7660" "db363787d0db4048" [
    express .provider .noDuty .user [.«转移公开需授权同意»] { required := [.«合法公开信息合理范围»] },
    express .external .noDuty .user [.«合作方使用需授权同意»]
      { required := [.«合法公开信息合理范围»] }] (sources := [7323])

-- 其他 · 其他法定免同意情形时，平台无须转移公开需授权同意
def paragraph_7728 : Clause :=
  clause 7728 "6@7728" "ac1ed490c9ad0480" [
    express .provider .noDuty .user [.«转移公开需授权同意»] { required := [.«其他法定免同意情形»] },
    express .external .noDuty .user [.«合作方使用需授权同意»]
      { required := [.«其他法定免同意情形»] }] (sources := [7323])

-- 权利 · 用户可查管信息
def paragraph_7750 : Clause :=
  clause 7750 "@7750" "6fb448475d733323" [
    express .user .permission .provider [.«查管信息»],
    express .provider .duty .user [.«响应请求»] { required := [.«符合法规要求的管理请求»] }]

-- 查改 · 用户可查阅更正补充
def paragraph_7805 : Clause :=
  clause 7805 "@7805" "7c0c72f94745719e" [
    express .user .permission .provider [.«查阅更正补充»]]

-- 查阅 · 已登录时，用户可设置查看个人和共享清单
def paragraph_7828 : Clause :=
  clause 7828 "1@7828" "fcd49517683eba5f" [
    express .user .permission .provider [.«设置查看个人和共享清单»]
      { required := [.«已登录»] }] (sources := [7805])

-- 编辑 · 已登录时，用户可修改头像昵称换绑手机
def paragraph_7879 : Clause :=
  clause 7879 "2@7879" "53f95282ea811301" [
    express .user .permission .provider [.«修改头像昵称换绑手机»]
      { required := [.«已登录»] }] (sources := [7805])

-- 客服 · 已登录时，用户可通过我的联系客服
def paragraph_7917 : Clause :=
  clause 7917 "3@7917" "bf8a43f692abe335" [
    express .user .permission .provider [.«通过我的联系客服»] { required := [.«已登录»] }] (sources := [7805])

-- 复制 · 用户可复制个人信息
def paragraph_7954 : Clause :=
  clause 7954 "@7954" "52fd8ba5e4739237" [
    express .user .permission .provider [.«复制个人信息»]]

-- 下载 · 已登录时，用户可隐私设置请求下载个人信息
def paragraph_7971 : Clause :=
  clause 7971 "1@7971" "f48cc72eae4b8768" [
    express .user .permission .provider [.«隐私设置请求下载个人信息»]
      { required := [.«已登录»] }] (sources := [7954])

-- 其他 · 用户可按查改路径查询复制
def paragraph_8012 : Clause :=
  clause 8012 "2@8012" "8d4d56de55ed63ac" [
    express .user .permission .provider [.«按查改路径查询复制»]] (sources := [7954, 7805])

-- 删除 · 用户可按查改路径删除部分信息、申请注销删除全部信息
def paragraph_8057 : Clause :=
  clause 8057 "@8057" "ee28e787a09c7db7" [
    express .user .permission .provider [.«按查改路径删除部分信息», .«申请注销删除全部信息»]] (sources := [7805])

-- 申请 · 具备下列请求事由时，用户可客服或第八条渠道请求删除
def paragraph_8110 : Clause :=
  clause 8110 "@8110" "a1f18ecbbb735516" [
    express .user .permission .provider [.«客服或第八条渠道请求删除»]
      { required := [.«具备下列请求事由»] }]
    (needs := ["第八条"])

-- 违法 · 违法处理时，用户可客服或第八条渠道请求删除
def paragraph_8156 : Clause :=
  clause 8156 "1@8156" "c9a2cceecda9e4c3" [
    express .user .permission .provider [.«客服或第八条渠道请求删除»]
      { required := [.«违法处理»] }] (sources := [8110])

-- 未同意 · 未经明确同意收集使用时，用户可客服或第八条渠道请求删除
def paragraph_8180 : Clause :=
  clause 8180 "2@8180" "92faee2a26b6e276" [
    express .user .permission .provider [.«客服或第八条渠道请求删除»]
      { required := [.«未经明确同意收集使用»] }] (sources := [8110])

-- 违约 · 严重违反约定处理时，用户可客服或第八条渠道请求删除
def paragraph_8210 : Clause :=
  clause 8210 "3@8210" "faf5b3878927ab1f" [
    express .user .permission .provider [.«客服或第八条渠道请求删除»]
      { required := [.«严重违反约定处理»] }] (sources := [8110])

-- 目的 · 处理目的已实现或处理目的无法实现或处理不再必要时，用户可客服或第八条渠道请求删除
def paragraph_8238 : Clause :=
  clause 8238 "4@8238" "00509902a562878f" [
    express .user .permission .provider [.«客服或第八条渠道请求删除»]
      { alternatives := [.«处理目的已实现», .«处理目的无法实现», .«处理不再必要»] }] (sources := [8110])

-- 到期 · 停止提供产品服务或保存期限已满时，用户可客服或第八条渠道请求删除
def paragraph_8273 : Clause :=
  clause 8273 "5@8273" "f91d9ff013b1c2ce" [
    express .user .permission .provider [.«客服或第八条渠道请求删除»]
      { alternatives := [.«停止提供产品服务», .«保存期限已满»] }] (sources := [8110])

-- 通知 · 决定响应删除请求，排除法规另定或接收方独立获授权时，平台尽力同时通知接收主体要求及时删除
def paragraph_8303 : Clause :=
  clause 8303 "5@8303" "fa3022300518fb06" [
    express .provider .effort .user [.«同时通知接收主体要求及时删除»]
      { required := [.«决定响应删除请求»],
        excluded := [.«法规另定», .«接收方独立获授权»] }]

-- 备份 · 已删相关信息且法律和技术限制时，平台可能无法立即删备份
def paragraph_8381 : Clause :=
  clause 8381 "5@8381" "3080e80caa405bb7" [
    express .provider .possibility .user [.«无法立即删备份»] { required := [.«已删相关信息», .«法律和技术限制»] },
    express .provider .duty .user [.«安全存储限制其他处理至备份可清或匿名化»] { required := [.«已删相关信息», .«暂不能清除备份»] }]

-- 授权 · 用户可改变或撤回授权范围
def paragraph_8486 : Clause :=
  clause 8486 "@8486" "2b56787fb5713e3b" [
    express .user .permission .provider [.«改变或撤回授权范围»]]

-- 绑定 · 用户可管理手机号及第三方账号绑定
def paragraph_8522 : Clause :=
  clause 8522 "1@8522" "573b5344b4557f7c" [
    express .user .permission .provider [.«管理手机号及第三方账号绑定»]] (sources := [8486])

-- 兴趣 · 用户可隐私设置阅读兴趣管理标签
def paragraph_8582 : Clause :=
  clause 8582 "2@8582" "55cb6b60b60ecd2c" [
    express .user .permission .provider [.«隐私设置阅读兴趣管理标签»]] (sources := [8486])

-- 系统 · 用户可隐私设置按项管理权限
def paragraph_8620 : Clause :=
  clause 8620 "3@8620" "8cc644a2b763a8a8" [
    express .user .permission .provider [.«隐私设置按项管理权限»]] (sources := [8486])

-- 推荐 · 用户可个性化广告内容分别设置
def paragraph_8664 : Clause :=
  clause 8664 "4@8664" "d8b82bef4c464bff" [
    express .user .permission .provider [.«个性化广告内容分别设置»],
    express .user .permission .provider [.«系统管理OAID»] { required := [.«安卓设备»] }] (sources := [8486])

-- 人工 · 无法直接设置时，用户可客服或第八条渠道改授权
def paragraph_8802 : Clause :=
  clause 8802 "4@8802" "1ab4795b03c8d00c" [
    express .user .permission .provider [.«客服或第八条渠道改授权»] { required := [.«无法直接设置»] },
    express .provider .possibility .user [.«可能无法响应改授权请求»]
      { alternatives := [.«基本功能必要», .«履行法定义务必要»] },
    express .provider .ban .user [.«继续处理对应个人信息»] { required := [.«已撤回授权»] },
    express .user .effect .provider [.«不影响此前获授权处理»]
      { required := [.«已撤回授权»] }] (sources := [8486])
    (needs := ["第八条"])

-- 注销 · 用户可申请注销账号
def paragraph_8992 : Clause :=
  clause 8992 "@8992" "2f4ce7dbcd267d51" [
    express .user .permission .provider [.«申请注销账号»]]

-- 自助 · 用户可应用头像下账号注销申请
def paragraph_9011 : Clause :=
  clause 9011 "1@9011" "68bddfd9b323b36e" [
    express .user .permission .provider [.«应用头像下账号注销申请»]] (sources := [8992])

-- 客服 · 用户可联系客服申请注销
def paragraph_9047 : Clause :=
  clause 9047 "2@9047" "b9331c5b101a98fc" [
    express .user .permission .provider [.«联系客服申请注销»],
    express .user .permission .provider [.«联系客服申请注销»] { required := [.«无法自助注销»] },
    express .provider .duty .user [.«停止服务», .«依法删除或匿名化»] { required := [.«主动注销完成»] },
    express .provider .duty .user [.«匿名化或仅存储保护»]
      { required := [.«主动注销完成», .«技术难以删除»],
        excluded := [.«法规另定»] }] (sources := [8992])

-- 决定 · 特定业务功能时，平台可能仅依自动机制决策
def paragraph_9241 : Clause :=
  clause 9241 "@9241" "06b4119c30a39faf" [
    express .provider .possibility .user [.«仅依自动机制决策»] { required := [.«特定业务功能»] },
    express .user .permission .provider [.«联系客服»] { required := [.«自动决策影响合法权益»] }]

-- 答复 · 用户可客服或负责人邮箱投诉信息权利问题
def paragraph_9316 : Clause :=
  clause 9316 "@9316" "271faecead4de2fa" [
    express .user .permission .provider [.«客服或负责人邮箱投诉信息权利问题»],
    express .group .permission .provider [.«客服或负责人邮箱投诉信息权利问题»] { required := [.«属监护近亲等有权主体»] },
    express .provider .duty .user [.«十五天内答复»] { required := [.«信息权利请求或投诉»] }]

-- 身份 · 信息权利请求或投诉时，平台可能先验证身份再处理
def paragraph_9429 : Clause :=
  clause 9429 "@9429" "65610ee63564c6d9" [
    express .provider .possibility .user [.«先验证身份再处理»] { required := [.«信息权利请求或投诉»] }]

-- 费用 · 合理请求时，平台对应的效果为原则免费
def paragraph_9510 : Clause :=
  clause 9510 "@9510" "a1778cf32c76aadb" [
    express .provider .effect .user [.«原则免费»] { required := [.«合理请求»] },
    express .provider .power .user [.«酌收费用»] { required := [.«多次重复超出合理»] },
    express .provider .possibility .user [.«拒绝请求»]
      { alternatives := [.«无身份直接关联», .«无正当理由重复», .«技术手段过多», .«他人权益风险», .«不切实际»] }]

-- 留存 · 排除法律强制留存时，平台不得超目的必要期留存
def paragraph_9676 : Clause :=
  clause 9676 "@9676" "7b07b3ce2fe80ded" [
    express .provider .ban .user [.«超目的必要期留存»] { excluded := [.«法律强制留存»] },
    express .provider .duty .user [.«自交易完成至少保存三年商品服务及交易信息»]
      { required := [.«适用所举电商法义务»] }]
    (needs := ["中华人民共和国电子商务法"])

-- 标准 · 主要判断因素并非固定期间
def paragraph_9767 : Clause :=
  clause 9767 "@9767" "0bce36fb13bfe39c" [] (reason := "主要判断因素并非固定期间")

-- 交易 · 平台对应的效果为考量交易和留档查询投诉所需
def paragraph_9790 : Clause :=
  clause 9790 "1@9790" "f253ec6e14aa8aeb" [
    express .provider .effect .user [.«考量交易和留档查询投诉所需»]] (sources := [9767])

-- 安全 · 平台对应的效果为考量服务安全质量
def paragraph_9830 : Clause :=
  clause 9830 "2@9830" "6370028cb3a49df8" [
    express .provider .effect .user [.«考量服务安全质量»]] (sources := [9767])

-- 同意 · 平台对应的效果为考量是否同意更长留存
def paragraph_9850 : Clause :=
  clause 9850 "3@9850" "5f2f246cfd36f8ad" [
    express .provider .effect .user [.«考量是否同意更长留存»]] (sources := [9767])

-- 特别 · 平台对应的效果为考量特别约定和法规
def paragraph_9866 : Clause :=
  clause 9866 "4@9866" "781f44f14832dd59" [
    express .provider .effect .user [.«考量特别约定和法规»]] (sources := [9767])

-- 到期 · 已超保留期时，平台应依法删除或匿名化
def paragraph_9894 : Clause :=
  clause 9894 "4@9894" "808ddaefc881b876" [
    express .provider .duty .user [.«依法删除或匿名化»] { required := [.«已超保留期»] }]

-- 出境 · 境内产生或收集时，平台应境内服务器存储
def paragraph_9939 : Clause :=
  clause 9939 "@9939" "f3a74b4ff3647229" [
    express .provider .duty .user [.«境内服务器存储»] { required := [.«境内产生或收集»] },
    express .provider .ban .user [.«向境外提供个人信息»]
      { required := [.«境内产生或收集»],
        excluded := [.«单独同意», .«为履行用户合同», .«遵循法定义务»] }]

-- 安全 · 平台对应的效果为说明已采取行业标准措施和重要系统等保三级以上测评
def paragraph_10049 : Clause :=
  clause 10049 "@10049" "699584f8061c6d21" [
    express .provider .effect .user [.«说明已采取行业标准措施和重要系统等保三级以上测评»],
    express .provider .duty .user [.«采用加密防攻击与访问控制»],
    express .provider .effort .user [.«限授权人员访问»]]

-- 管理 · 平台对应的效果为说明已建全周期体系与专门机构负责人及培训
def paragraph_10284 : Clause :=
  clause 10284 "@10284" "9a50c69901f841ab" [
    express .provider .effect .user [.«说明已建全周期体系与专门机构负责人及培训»]]

-- 事件 · 防护受损致未授权处理等侵害权益时，平台应及时应急处置尽量降低影响
def paragraph_10452 : Clause :=
  clause 10452 "@10452" "9c29096308ccda9e" [
    express .provider .duty .user [.«及时应急处置尽量降低影响»] { required := [.«防护受损致未授权处理等侵害权益»] },
    express .provider .duty .user [.«依法告知安全事件情况影响措施建议补救», .«按监管要求上报»] { required := [.«个人信息安全事件»] },
    express .provider .duty .user [.«合理有效公告»] { required := [.«个人信息安全事件», .«难以逐一告知»] }]

-- 保护 · 浏览交易第三方网站等时，用户对应的效果为可能向第三方披露个人信息
def paragraph_10724 : Clause :=
  clause 10724 "@10724" "2390a31d137dfa4c" [
    express .user .effect .provider [.«可能向第三方披露个人信息»] { required := [.«浏览交易第三方网站等»] },
    express .user .permission .provider [.«与第三方交流»],
    express .user .advice .provider [.«保护信息仅必要提供并慎用交易工具»]]

-- 泄露 · 担心信息泄露时，用户被建议立即联络客服
def paragraph_10894 : Clause :=
  clause 10894 "@10894" "eca68259623a01e1" [
    express .user .advice .provider [.«立即联络客服»] { required := [.«担心信息泄露»] },
    express .user .permission .provider [.«自助解换绑召回密码申诉投诉举报»]]

-- 修订 · 新服务及流程变化时，平台可能更新政策并适当提醒
def paragraph_11025 : Clause :=
  clause 11025 "@11025" "70cabfecc699972d" [
    express .provider .possibility .user [.«更新政策并适当提醒»] { required := [.«新服务及流程变化»] },
    express .provider .ban .user [.«限制政策权利»] { excluded := [.«明确同意»] }]

-- 重大 · 重大变更时，平台应再次显著通知并依法征同意
def paragraph_11163 : Clause :=
  clause 11163 "@11163" "bb1acf04d5c32db4" [
    express .provider .duty .user [.«再次显著通知并依法征同意»] { required := [.«重大变更»] }]

-- 列举 · 重大变更示例开放
def paragraph_11242 : Clause :=
  clause 11242 "@11242" "184ee70294e63202" [] (reason := "重大变更示例开放")

-- 模式 · 业务模式重大变化时，平台对应的效果为构成重大变更
def paragraph_11260 : Clause :=
  clause 11260 "1@11260" "48e58a27676d918b" [
    express .provider .effect .user [.«构成重大变更»] { required := [.«业务模式重大变化»] }] (sources := [11242])

-- 主体 · 业务交易变更主体且目的或方式改变时，平台对应的效果为构成重大变更
def paragraph_11308 : Clause :=
  clause 11308 "2@11308" "33d1b32e23eedf70" [
    express .provider .effect .user [.«构成重大变更»]
      { required := [.«业务交易变更主体且目的或方式改变»] }] (sources := [11242])

-- 对象 · 共享披露主要对象变化时，平台对应的效果为构成重大变更
def paragraph_11354 : Clause :=
  clause 11354 "3@11354" "dd052ed4ae2f31a6" [
    express .provider .effect .user [.«构成重大变更»]
      { required := [.«共享披露主要对象变化»] }] (sources := [11242])

-- 权利 · 信息权利及行使方式重大变化时，平台对应的效果为构成重大变更
def paragraph_11378 : Clause :=
  clause 11378 "4@11378" "43ae61ca91521569" [
    express .provider .effect .user [.«构成重大变更»]
      { required := [.«信息权利及行使方式重大变化»] }] (sources := [11242])

-- 渠道 · 保护负责人联络和投诉渠道变化时，平台对应的效果为构成重大变更
def paragraph_11402 : Clause :=
  clause 11402 "5@11402" "4fc06f45d90ad7ae" [
    express .provider .effect .user [.«构成重大变更»]
      { required := [.«保护负责人联络和投诉渠道变化»] }] (sources := [11242])

-- 评估 · 影响评估表明重大影响时，平台对应的效果为构成重大变更
def paragraph_11432 : Clause :=
  clause 11432 "6@11432" "ec03f8ea0093c073" [
    express .provider .effect .user [.«构成重大变更»]
      { required := [.«影响评估表明重大影响»] }] (sources := [11242])

-- 年龄 · 用户可免注册登录使用浏览器
def paragraph_11473 : Clause :=
  clause 11473 "@11473" "978e3aafe5d2cae1" [
    express .user .permission .provider [.«免注册登录使用浏览器»],
    express .provider .effect .user [.«一般无法识别年龄»],
    express .minor .duty .provider [.«请监护人阅读且获同意再使用提供信息»]]

-- 儿童 · 未满十四周岁时，未成年人应与监护人先读专门规则获同意并在指导下使用
def paragraph_11576 : Clause :=
  clause 11576 "@11576" "79a0154ed9964514" [
    express .minor .duty .provider [.«与监护人先读专门规则获同意并在指导下使用»] { required := [.«未满十四周岁»] },
    express .guardian .duty .provider [.«读专门规则并指导使用»]
      { required := [.«监护未满十四周岁儿童»] }]
    (needs := ["UC浏览器儿童个人信息保护规则及监护人须知"])

-- 监护 · 监护人被建议关注授权情况有疑问联系负责人
def paragraph_11722 : Clause :=
  clause 11722 "@11722" "c2f3f89819c5cc4b" [
    express .guardian .advice .provider [.«关注授权情况有疑问联系负责人»]]

-- 联系 · 通过所列途径提出相关请求时，平台应及时响应且十五天内回复
def paragraph_11804 : Clause :=
  clause 11804 "@11804" "126ba38a23d45f02" [
    express .provider .duty .user [.«及时响应且十五天内回复»] { required := [.«通过所列途径提出相关请求»] }]

-- 客服 · 用户可客服咨询建议政策
def paragraph_11842 : Clause :=
  clause 11842 "1@11842" "aff02972da8699a0" [
    express .user .permission .provider [.«客服咨询建议政策»]] (sources := [11804])

-- 邮件 · 用户可联系保护负责人
def paragraph_11886 : Clause :=
  clause 11886 "2@11886" "64b586d4a4a5419a" [
    express .user .permission .provider [.«联系保护负责人»],
    express .user .duty .provider [.«注明有关UC浏览器并叙事实»] { required := [.«联系保护负责人»] },
    express .provider .possibility .user [.«不回复»]
      { required := [.«与政策或个人信息权利无关»] }] (sources := [11804])

-- 诉讼 · 不满意回复时，用户可向被告住所地有管辖权法院起诉
def paragraph_12036 : Clause :=
  clause 12036 "3@12036" "b0e029b7eeda1f6b" [
    express .user .permission .provider [.«向被告住所地有管辖权法院起诉»]
      { required := [.«不满意回复»] }] (sources := [11804])

-- 产品 · 包括网站应用小程序
def paragraph_12118 : Clause :=
  clause 12118 "@12118" "ebc379f4f387ecde" [] (reason := "包括网站应用小程序")

-- 提供者 · 境内广州市动景计算机科技有限公司
def paragraph_12158 : Clause :=
  clause 12158 "@12158" "ff358207eb5b3551" [] (reason := "境内广州市动景计算机科技有限公司")

-- 关联 · 以阿里巴巴集团控股有限公司最新上市年报披露为准
def paragraph_12229 : Clause :=
  clause 12229 "@12229" "cebdfefb1f212495" [] (reason := "以阿里巴巴集团控股有限公司最新上市年报披露为准")

-- 范围 · 可识别自然人信息排除匿名化
def paragraph_12306 : Clause :=
  clause 12306 "@12306" "a320eff9a647cc7a" [] (reason := "可识别自然人信息排除匿名化")

-- 敏感 · 依泄露非法使用风险及类别含不满十四岁者个人信息
def paragraph_12358 : Clause :=
  clause 12358 "@12358" "ea7272121dd8d3fb" [] (reason := "依泄露非法使用风险及类别含不满十四岁者个人信息")

-- 儿童 · 未满十四周岁
def paragraph_12480 : Clause :=
  clause 12480 "@12480" "7b959f786b5a8b76" [] (reason := "未满十四周岁")

-- 设备 · 含设备标识应用系统传感器和网络运营商等按实际版本
def paragraph_12497 : Clause :=
  clause 12497 "@12497" "55aaad8be0c30274" [] (reason := "含设备标识应用系统传感器和网络运营商等按实际版本")

-- 日志 · 使用产品服务时，平台对应的效果为自动留存含交互发布性能及网络环境等使用日志
def paragraph_12766 : Clause :=
  clause 12766 "@12766" "8fc1ca7a6e8db937" [
    express .provider .effect .user [.«自动留存含交互发布性能及网络环境等使用日志»] { required := [.«使用产品服务»] }]

-- 去标识 · 无额外信息时无法识别
def paragraph_12892 : Clause :=
  clause 12892 "@12892" "8f19dcfddcc98b50" [] (reason := "无额外信息时无法识别")

-- 匿名化 · 无法识别且不能复原
def paragraph_12935 : Clause :=
  clause 12935 "@12935" "26da07f0cdf4a49f" [] (reason := "无法识别且不能复原")

def agreement : Agreement where
  version := "alibaba-uc-privacy-cn-2ffae7a1cf23e0fb"
  operator := "广州市动景计算机科技有限公司"
  clauses := [
    paragraph_75, paragraph_165, paragraph_382, paragraph_737,
    paragraph_886, paragraph_981, paragraph_1217, paragraph_1343,
    paragraph_1546, paragraph_1673, paragraph_1850, paragraph_2072,
    paragraph_2320, paragraph_2516, paragraph_2674, paragraph_2694,
    paragraph_2759, paragraph_2822, paragraph_2864, paragraph_2918,
    paragraph_2968, paragraph_3039, paragraph_3200, paragraph_3446,
    paragraph_3555, paragraph_3781, paragraph_3839, paragraph_3983,
    paragraph_4141, paragraph_4698, paragraph_4891, paragraph_4931,
    paragraph_5169, paragraph_5334, paragraph_5385, paragraph_5440,
    paragraph_5626, paragraph_5645, paragraph_5698, paragraph_5749,
    paragraph_5838, paragraph_5887, paragraph_5939, paragraph_6119,
    paragraph_6211, paragraph_6371, paragraph_6448, paragraph_6531,
    paragraph_6623, paragraph_6698, paragraph_6856, paragraph_6882,
    paragraph_6994, paragraph_7017, paragraph_7056, paragraph_7172,
    paragraph_7323, paragraph_7379, paragraph_7496, paragraph_7581,
    paragraph_7623, paragraph_7660, paragraph_7728, paragraph_7750,
    paragraph_7805, paragraph_7828, paragraph_7879, paragraph_7917,
    paragraph_7954, paragraph_7971, paragraph_8012, paragraph_8057,
    paragraph_8110, paragraph_8156, paragraph_8180, paragraph_8210,
    paragraph_8238, paragraph_8273, paragraph_8303, paragraph_8381,
    paragraph_8486, paragraph_8522, paragraph_8582, paragraph_8620,
    paragraph_8664, paragraph_8802, paragraph_8992, paragraph_9011,
    paragraph_9047, paragraph_9241, paragraph_9316, paragraph_9429,
    paragraph_9510, paragraph_9676, paragraph_9767, paragraph_9790,
    paragraph_9830, paragraph_9850, paragraph_9866, paragraph_9894,
    paragraph_9939, paragraph_10049, paragraph_10284, paragraph_10452,
    paragraph_10724, paragraph_10894, paragraph_11025, paragraph_11163,
    paragraph_11242, paragraph_11260, paragraph_11308, paragraph_11354,
    paragraph_11378, paragraph_11402, paragraph_11432, paragraph_11473,
    paragraph_11576, paragraph_11722, paragraph_11804, paragraph_11842,
    paragraph_11886, paragraph_12036, paragraph_12118, paragraph_12158,
    paragraph_12229, paragraph_12306, paragraph_12358, paragraph_12480,
    paragraph_12497, paragraph_12766, paragraph_12892, paragraph_12935]

end Lean4Terms.Corporations.Alibaba.UC.CN.Privacy.Effective20240618H2ffae7a1
