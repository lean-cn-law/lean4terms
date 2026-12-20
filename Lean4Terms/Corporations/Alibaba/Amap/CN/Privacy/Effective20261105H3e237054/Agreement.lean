import Lean4Terms.Domains.Terms.Agreement

namespace Lean4Terms.Corporations.Alibaba.Amap.CN.Privacy.Effective20261105H3e237054

open Lean4Terms.Agreements

-- 保护 · 平台应按法律法规采取相应安全保护措施
def paragraph_89 : Clause :=
  clause 89 "@89" "b81d031906088c8e" [
    express .provider .duty .user [.«按法律法规采取相应安全保护措施»],
    express .provider .effort .user [.«保护个人信息安全可控»]]

-- 适用 · 用户应先细读理解同意再使用
def paragraph_300 : Clause :=
  clause 300 "@300" "02c2641419c73aee" [
    express .user .duty .provider [.«先细读理解同意再使用»],
    express .parties .effect .provider [.«改用高德境外隐私政策»] { required := [.«境外用户含港澳台»] },
    express .provider .duty .user [.«特定场景另说明收集目的范围使用方式»],
    express .parties .effect .provider [.«即时告知和更新说明并入同效»],
    express .provider .effort .user [.«简明解释术语»],
    express .user .permission .provider [.«按文末方式联系»]] (needs := ["高德境外基本功能隐私政策", "即时告知和功能更新说明"])

-- 基本 · 平台对应的效果为定位导航所需位置及起终点为必要信息
def paragraph_624 : Clause :=
  clause 624 "@624" "e36f18d2261ef1a5" [
    express .provider .effect .user [.«定位导航所需位置及起终点为必要信息»],
    express .user .effect .provider [.«仅同意基本功能相关处理»] { required := [.«同意本隐私政策»] },
    express .provider .duty .user [.«另行征求同意»]
      { required := [.«使用扩展功能»] }]
    (needs := ["常见类型移动互联网应用程序必要个人信息范围规定"])

-- 目录 · 介绍下列九部分及附录
def paragraph_779 : Clause :=
  clause 779 "@779" "83307b34cd41e2fc" [] (reason := "介绍下列九部分及附录")

-- 范围 · 排除产品另设隐私政策时，平台对应的效果为适用网站应用小程序接口开发包后台系统及终端等
def paragraph_932 : Clause :=
  clause 932 "@932" "f0d110c4b43c9d58" [
    express .provider .effect .user [.«适用网站应用小程序接口开发包后台系统及终端等»] { excluded := [.«产品另设隐私政策»] },
    express .provider .priority .user [.«适用对应隐私政策»]
      { required := [.«产品另设隐私政策»] }
      (takesPriority := ["基本政策"])]
    (needs := ["基本政策"])

-- 差异 · 因版本设备地区不提供相应功能时，双方对应的效果为相应条款及信息处理不适用
def paragraph_1176 : Clause :=
  clause 1176 "@1176" "53ec4370420bda70" [
    express .parties .effect .provider [.«相应条款及信息处理不适用»] { required := [.«因版本设备地区不提供相应功能»] }]

-- 外部 · 使用第三方服务，排除本政策说明的处理活动时，双方对应的效果为适用第三方信息规则
def paragraph_1306 : Clause :=
  clause 1306 "@1306" "27c8c129079ed01b" [
    express .parties .effect .provider [.«适用第三方信息规则»]
      { required := [.«使用第三方服务»],
        excluded := [.«本政策说明的处理活动»] },
    express .provider .duty .user [.«服务页明示第三方»] { required := [.«使用第三方服务»] },
    express .user .advice .provider [.«事先了解确认隐私保护»]
      { required := [.«使用第三方服务»] }]
    (needs := ["第三方个人信息规则"])

-- 选择 · 为实现基本功能或为履行法定义务时，用户应授权必要信息收用
def paragraph_1503 : Clause :=
  clause 1503 "@1503" "b8e27b5683e36cc6" [
    express .user .duty .provider [.«授权必要信息收用»] { alternatives := [.«为实现基本功能», .«为履行法定义务»] },
    express .user .effect .provider [.«无法正常使用»] { required := [.«拒绝必要信息»] },
    express .user .power .provider [.«单独选择是否同意收用非必要信息»],
    express .user .effect .provider [.«达不到拟有效果但基本功能仍可用»] { required := [.«拒绝非必要信息»] }]

-- 场景 · 引出基本功能收集使用
def paragraph_1669 : Clause :=
  clause 1669 "@1669" "efdea913add076fb" [] (reason := "引出基本功能收集使用")

-- 定位 · 使用位置服务时，平台对应的效果为为定位收用动态位置及网络卫星设备传感等数据
def paragraph_1714 : Clause :=
  clause 1714 "@1714" "7a0b9f345b3ca575" [
    express .provider .effect .user [.«为定位收用动态位置及网络卫星设备传感等数据»] { required := [.«使用位置服务»] }]

-- 导航 · 使用导航路线规划等时，平台对应的效果为必要收集起终点规划线路位置并用终点作地点标记
def paragraph_1873 : Clause :=
  clause 1873 "1(1)" "a4e240d58cfcbb7a" [
    express .provider .effect .user [.«必要收集起终点规划线路位置并用终点作地点标记»] { required := [.«使用导航路线规划等»] }]

-- 定位 · 使用定位时，平台对应的效果为必要收集设备动态位置及其他日志
def paragraph_1995 : Clause :=
  clause 1995 "1(2)" "85e4794bda8f9991" [
    express .provider .effect .user [.«必要收集设备动态位置及其他日志»] { required := [.«使用定位»] }]

-- 常去 · 用户可设置修改删除常去地点、云端上传同步同一账号的常去地点、选择推测常去地点路线
def paragraph_2047 : Clause :=
  clause 2047 "1(3)" "244a0e6b2959f9a3" [
    express .user .permission .provider [.«设置修改删除常去地点», .«云端上传同步同一账号的常去地点», .«选择推测常去地点路线»],
    express .provider .effect .user [.«按导航位置历史推测常去地点路线属非必要»] { required := [.«开启推测»] }]

-- 路况 · 为实时预测和智能交通时，平台对应的效果为统计分析位置以判断路况供出行参考
def paragraph_2231 : Clause :=
  clause 2231 "1(4)" "4ec886402fbe4ea0" [
    express .provider .effect .user [.«统计分析位置以判断路况供出行参考»] { required := [.«为实时预测和智能交通»] }]

-- 音乐 · 导航中听歌且登录第三方账号时，平台对应的效果为从第三方取得账号资料会员歌单音乐等非必要数据
def paragraph_2344 : Clause :=
  clause 2344 "1(5)" "1c3c52b1b4502752" [
    express .provider .effect .user [.«从第三方取得账号资料会员歌单音乐等非必要数据»]
      { required := [.«导航中听歌», .«登录第三方账号»] }]

-- 权限 · 使用位置服务时，用户应开位置权限
def paragraph_2434 : Clause :=
  clause 2434 "@2434" "8a2e497da3aa6d9a" [
    express .user .duty .provider [.«开位置权限»] { required := [.«使用位置服务»] },
    express .user .duty .provider [.«另开存储相机»] { required := [.«步行导航»] },
    express .user .duty .provider [.«另开麦克风»] { required := [.«语音交互»] },
    express .user .permission .provider [.«经系统关闭权限»],
    express .user .possibility .provider [.«无法获得对应功能或效果»] { required := [.«关闭相关权限»] }]

-- 浏览 · 基于位置浏览地图兴趣点生活信息时，平台对应的效果为必要收集位置浏览点击设备标识参数系统及日志
def paragraph_2544 : Clause :=
  clause 2544 "2(1)" "70498ab21bf1bf2a" [
    express .provider .effect .user [.«必要收集位置浏览点击设备标识参数系统及日志»] { required := [.«基于位置浏览地图兴趣点生活信息»] }]

-- 收藏 · 用户可选私密或粉丝可见收藏夹并可标想去在动态公开、选择公开私密榜单及自建夹内容
def paragraph_2697 : Clause :=
  clause 2697 "2(2)" "3f66c33d0ad3e633" [
    express .user .permission .provider [.«选私密或粉丝可见收藏夹并可标想去在动态公开», .«选择公开私密榜单及自建夹内容»],
    express .provider .effect .user [.«必要收集图文地点榜单公开状态及日志»] { required := [.«收藏地点»] },
    express .provider .effect .user [.«公开展示内容昵称头像并推荐»] { required := [.«设置公开收藏»] },
    express .user .duty .provider [.«授权相册»] { required := [.«通过照片选点»] },
    express .provider .effect .user [.«取所选照片拍摄位置属非必要»] { required := [.«通过照片选点»] },
    express .provider .ban .user [.«保存照片信息»] { required := [.«通过照片选点»] }]

-- 搜索 · 使用搜索时，平台对应的效果为自动记录关键词唤醒后语音历史位置浏览点击标识和日志
def paragraph_2994 : Clause :=
  clause 2994 "@2994" "1d514ee521069b06" [
    express .provider .effect .user [.«自动记录关键词唤醒后语音历史位置浏览点击标识和日志»] { required := [.«使用搜索»] }]

-- 会话 · 使用AI会话时，平台对应的效果为收集输入文本语音视频画面用于回复
def paragraph_3148 : Clause :=
  clause 3148 "@3148" "bfe8cb0dcc87a8e4" [
    express .provider .effect .user [.«收集输入文本语音视频画面用于回复»] { required := [.«使用AI会话»] },
    express .provider .duty .user [.«删除视频画面»] { required := [.«输入视频画面», .«退出AI会话»] },
    express .provider .permission .user [.«按请求检索回复家单位搜索导航历史等»] { required := [.«会话中提出相应请求»] },
    express .provider .effect .user [.«记住总结有用细节供回复参考»]
      { required := [.«使用AI会话», .«记忆功能开启», .«提及或要求记住有用细节»] },
    express .user .permission .provider [.«设置关闭或重开会话记忆»],
    express .user .permission .provider [.«通过会话指令查阅管理记忆»] { required := [.«记忆功能开启»] },
    express .user .permission .provider [.«联系人工客服»] { required := [.«未找到关闭按钮»] },
    express .user .permission .provider [.«点赞踩等评价反馈»] { required := [.«使用AI会话»] },
    express .provider .effect .user [.«收用评价反馈»] { required := [.«作出会话反馈»] }] (needs := ["记忆功能FAQ"])

-- 优化 · 已去标识化且确保无法重识别时，平台对应的效果为会话评价反馈用于产品分析模型测评优化
def paragraph_3613 : Clause :=
  clause 3613 "@3613" "9374ea34c80662f2" [
    express .provider .effect .user [.«会话评价反馈用于产品分析模型测评优化»] { required := [.«已去标识化», .«确保无法重识别»] },
    express .user .advice .provider [.«按第九条联系»] { required := [.«不希望输入用于模型优化»] }]

-- 语音 · 语音搜索或语音会话时，用户应开启麦克风权限
def paragraph_3739 : Clause :=
  clause 3739 "@3739" "1d597deb0bcb28d5" [
    express .user .duty .provider [.«开启麦克风权限»] { alternatives := [.«语音搜索», .«语音会话»] },
    express .user .permission .provider [.«经系统关闭权限»],
    express .user .possibility .provider [.«无法获得对应功能或效果»] { required := [.«关闭相关权限»] }]

-- 共建 · 用户可反馈贡献地点道路错误点评路况等、授权相机照片视频存储麦克风、经系统关闭照片定位
def paragraph_3838 : Clause :=
  clause 3838 "@3838" "39c5ac1eab14aee3" [
    express .user .permission .provider [.«反馈贡献地点道路错误点评路况等», .«授权相机照片视频存储麦克风», .«经系统关闭照片定位»],
    express .provider .effect .user [.«必要收集反馈贡献图文时间位置音视频手机号等和日志»] { required := [.«参与地图共建»] },
    express .provider .effect .user [.«上传图片含位置»] { required := [.«上传图片», .«相机或照片有定位权限»] },
    express .provider .effect .user [.«据位置收藏搜索导航推送待反馈信息»]]

-- 消息 · 平台可能自行或委托按登记联系方式经短信电话微信邮件应用等通知核验调研争议促销
def paragraph_4203 : Clause :=
  clause 4203 "@4203" "ae67238a96ec104e" [
    express .provider .possibility .user [.«自行或委托按登记联系方式经短信电话微信邮件应用等通知核验调研争议促销»],
    express .user .power .provider [.«隐私管理短信或联系退订商业信息», .«跳过关闭弹窗», .«设备或应用设置通知及消息免打扰»]]

-- 分享 · 用户可组件分享自有收藏标记的位置路线地图信息
def paragraph_4570 : Clause :=
  clause 4570 "2(1)@4570" "ee9e98b22764ced9" [
    express .user .permission .provider [.«组件分享自有收藏标记的位置路线地图信息»],
    express .provider .effect .user [.«收集分享历史关系和日志»] { required := [.«使用分享功能»] }]

-- 口令 · 使用分享口令时，平台对应的效果为调用剪贴板
def paragraph_4658 : Clause :=
  clause 4658 "2(2)@4658" "bd3ed5a367e99589" [
    express .provider .effect .user [.«调用剪贴板»] { required := [.«使用分享口令»] },
    express .user .power .provider [.«关闭剪贴板使用»],
    express .user .effect .provider [.«不能正常用口令»] { required := [.«关闭剪贴板»] }]

-- 互动 · 使用创新广告交互时，平台对应的效果为调加速度传感器判断运动且称单独数据不涉位置不能结合识人
def paragraph_4740 : Clause :=
  clause 4740 "2(3)" "982c985f98b53dad" [
    express .provider .effect .user [.«调加速度传感器判断运动且称单独数据不涉位置不能结合识人»] { required := [.«使用创新广告交互»] },
    express .user .power .provider [.«关闭开屏扭动广告»],
    express .provider .duty .user [.«停止展示开屏扭动广告»] { required := [.«关闭开屏扭动广告»] }]

-- 他人 · 发布分享含他人个人信息时，用户应事先征得权利人同意
def paragraph_4900 : Clause :=
  clause 4900 "2(4)" "e3fc5bbf9b569418" [
    express .user .duty .provider [.«事先征得权利人同意»] { required := [.«发布分享含他人个人信息»] },
    express .user .duty .provider [.«另得监护人同意»] { required := [.«公开发布儿童个人信息»] },
    express .otherUser .claim .provider [.«要求更正删除»] { required := [.«涉及本人信息»] },
    express .guardian .claim .provider [.«要求更正删除»] { required := [.«涉及监护儿童信息»] }]

-- 客服 · 联系咨询投诉举报或申请处理时，用户应提供必要个人信息核验
def paragraph_5046 : Clause :=
  clause 5046 "1" "000ce7ae5bc53ac5" [
    express .user .duty .provider [.«提供必要个人信息核验»] { required := [.«联系咨询投诉举报或申请处理»] },
    express .provider .effect .user [.«用账号订单或服务记录核查»] { required := [.«联系咨询投诉举报或申请处理»] }]

-- 记录 · 为联系解决或记录客服事项时，平台可能自存或委托保存通话沟通账号订单证据及联系方式等
def paragraph_5208 : Clause :=
  clause 5208 "2" "04e061cea2e4cea2" [
    express .provider .possibility .user [.«自存或委托保存通话沟通账号订单证据及联系方式等»]
      { required := [.«为联系解决或记录客服事项»] }]

-- 联系 · 合理提供改进服务所需时，平台可能按绑定号码主动联系、使用软件界面活动记录客服信息问卷等
def paragraph_5322 : Clause :=
  clause 5322 "3" "77d44d109ab0400b" [
    express .provider .possibility .user [.«按绑定号码主动联系», .«使用软件界面活动记录客服信息问卷等»]
      { required := [.«合理提供改进服务所需»] }]

-- 安全 · 为安全风控识别违规时，平台对应的效果为收用设备标识应用系统网络重力传感器及运营商信息
def paragraph_5474 : Clause :=
  clause 5474 "@5474" "3b385826fecaa7d6" [
    express .provider .effect .user [.«收用设备标识应用系统网络重力传感器及运营商信息»] { required := [.«为安全风控识别违规»] },
    express .provider .possibility .user [.«整合账号日志及授权或依法共享资料»] { required := [.«为安全风控识别违规»] },
    express .provider .duty .user [.«依法记录审计分析处置»] { required := [.«需要安全处置»] }]

-- 权限 · 平台对应的效果为按功能所需和实开权限调用
def paragraph_5962 : Clause :=
  clause 5962 "1@5962" "f0f578e03f144ee3" [
    express .provider .effect .user [.«按功能所需和实开权限调用»],
    express .user .power .provider [.«查看并选择开关部分或全部权限»],
    express .user .effect .provider [.«授权为对应服务收用相关信息»] { required := [.«开启权限»] },
    express .user .effect .provider [.«撤销对应授权且无法使用相应服务»] { required := [.«关闭权限»] },
    express .provider .duty .user [.«不再依该权限继续收用»] { required := [.«关闭权限»] },
    express .parties .effect .provider [.«不影响此前依授权收用»] { required := [.«关闭权限»] }]

-- 系统 · 用户被建议按设备系统指引操作
def paragraph_6208 : Clause :=
  clause 6208 "2@6208" "74a902fea61a8d26" [
    express .user .advice .provider [.«按设备系统指引操作»],
    express .external .possibility .provider [.«同时开放其他权限»] { required := [.«必要信息授权»] },
    express .provider .effect .user [.«无法手动或自动关闭系统授权»]]

-- 说明 · 用户可查阅权限申请与使用说明
def paragraph_6297 : Clause :=
  clause 6297 "2@6297" "b814eeb46d99a6ec" [
    express .user .permission .provider [.«查阅权限申请与使用说明»]] (needs := ["应用权限申请与使用情况说明"])

-- 标识 · 使用服务时，平台可能发送标识收存访问信息用于安全效率免重复操作
def paragraph_6338 : Clause :=
  clause 6338 "@6338" "a860691f09179f71" [
    express .provider .possibility .user [.«发送标识收存访问信息用于安全效率免重复操作»] { required := [.«使用服务»] },
    express .provider .ban .user [.«超政策目的用Cookie»]]

-- 拒绝 · 平台可能用Cookie展示信息功能分析及优化广告体验
def paragraph_6584 : Clause :=
  clause 6584 "@6584" "cd6026a214d8c1bb" [
    express .provider .possibility .user [.«用Cookie展示信息功能分析及优化广告体验»],
    express .user .power .provider [.«清除或调整拒收Cookie»],
    express .user .possibility .provider [.«无法使用依赖功能»] { required := [.«修改Cookie设置»] }]

-- 特征 · 合法收集或取得授权时，平台可自行或委托汇聚设备位置浏览搜索导航收藏交易会话等形成习惯兴趣特征
def paragraph_6780 : Clause :=
  clause 6780 "1@6780" "41eef8edfba7a313" [
    express .provider .permission .user [.«自行或委托汇聚设备位置浏览搜索导航收藏交易会话等形成习惯兴趣特征»]
      { required := [.«合法收集或取得授权»] },
    express .provider .possibility .user [.«跨设备产品关联设备电话与账号等»]
      { required := [.«同一业务实体控制», .«不改变安全保障管理水平», .«合法收集», .«为一致体验»] },
    express .provider .duty .user [.«保障汇聚后安全»]]

-- 保护 · 无法识别特定个人时，平台对应的效果为去标识匿名假名等并按需隐私计算分析
def paragraph_7217 : Clause :=
  clause 7217 "1@7217" "d21829de06a5ba17" [
    express .provider .effect .user [.«去标识匿名假名等并按需隐私计算分析»] { required := [.«无法识别特定个人»] },
    express .provider .duty .user [.«确保处理安全»]]

-- 目的 · 引出信息和技术的四类用途
def paragraph_7330 : Clause :=
  clause 7330 "1@7330" "1248a8fd85464c87" [] (reason := "引出信息和技术的四类用途")

-- 自动 · 平台对应的效果为个性化展示营销及排序含显著标注的人工智能或非人工智能推送
def paragraph_7353 : Clause :=
  clause 7353 "1(1)@7353" "4151370674e57e49" [
    express .provider .effect .user [.«个性化展示营销及排序含显著标注的人工智能或非人工智能推送»]] (sources := [7330])

-- 选择 · 用户有权关个性化推荐或广告
def paragraph_7479 : Clause :=
  clause 7479 "1@7479" "4f32d2161f179de8" [
    express .user .power .provider [.«关个性化推荐或广告»],
    express .user .permission .provider [.«联系人工客服»]
      { required := [.«未找到关闭按钮»] }] (sources := [7353])

-- 排序 · 站内搜索时，用户有权选距离好评等非针对个人排序
def paragraph_7599 : Clause :=
  clause 7599 "1@7599" "823b7df2698d9822" [
    express .user .power .provider [.«选距离好评等非针对个人排序»] { required := [.«站内搜索»] }] (sources := [7353])

-- 算法 · 用户可查看个推检索算法说明
def paragraph_7675 : Clause :=
  clause 7675 "1@7675" "164aa07a719ff6b3" [
    express .user .permission .provider [.«查看个推检索算法说明»]] (sources := [7353]) (needs := ["高德算法原理说明"])

-- 榜单 · 平台可能按搜索到达等行为群体统计作地点榜单并展示
def paragraph_7736 : Clause :=
  clause 7736 "1(2)@7736" "650d2ebf311634fc" [
    express .provider .possibility .user [.«按搜索到达等行为群体统计作地点榜单并展示»]] (sources := [7330])
    (needs := ["高德排序精选类算法"])

-- 研究 · 已去标识化时，平台对应的效果为研究统计预测计算支持产品决策运营
def paragraph_7881 : Clause :=
  clause 7881 "1(3)@7881" "64690b2f4926d00f" [
    express .provider .effect .user [.«研究统计预测计算支持产品决策运营»]
      { required := [.«已去标识化»] }] (sources := [7330])

-- 群体 · 无法识别或反推个人信息时，平台对应的效果为聚合匿名群体分析
def paragraph_7985 : Clause :=
  clause 7985 "1(4)@7985" "18e806b108e77412" [
    express .provider .effect .user [.«聚合匿名群体分析»] { required := [.«无法识别或反推个人信息»] },
    express .provider .possibility .user [.«机器学习或模型训练并提供推荐广告选址交通等技术服务»]
      { required := [.«无法识别或反推个人信息»] }] (sources := [7330])

-- 其他 · 引出其他收用规则
def paragraph_8141 : Clause :=
  clause 8141 "1@8141" "79c6de0aeb573f30" [] (reason := "引出其他收用规则")

-- 扩展 · 用户有权单独选择扩展功能相关同意
def paragraph_8157 : Clause :=
  clause 8157 "1@8157" "2bfe9dd1837e48b7" [
    express .user .power .provider [.«单独选择扩展功能相关同意»],
    express .user .effect .provider [.«不能正常使用相应扩展或未达效果且不影响基本功能»] { required := [.«拒绝扩展信息»] },
    express .user .duty .provider [.«登录高德账号»] { required := [.«使用扩展功能»] }] (needs := ["附录二各扩展规则"])

-- 补充 · 选择未涵盖的新服务且需收集信息时，平台应另说明范围目的并征同意
def paragraph_8296 : Clause :=
  clause 8296 "1@8296" "de8182411fa15120" [
    express .provider .duty .user [.«另说明范围目的并征同意»] { required := [.«选择未涵盖的新服务», .«需收集信息»] }]

-- 差异 · 平台对应的效果为基本及扩展功能和处理类型范围随产品及选择不同
def paragraph_8408 : Clause :=
  clause 8408 "1@8408" "2d818313a0308b38" [
    express .provider .effect .user [.«基本及扩展功能和处理类型范围随产品及选择不同»]]

-- 清单 · 用户可设置中查个人信息收集清单
def paragraph_8528 : Clause :=
  clause 8528 "1@8528" "838c6170fe9106ab" [
    express .user .permission .provider [.«设置中查个人信息收集清单»]]

-- 原则 · 引出合作原则
def paragraph_8642 : Clause :=
  clause 8642 "@8642" "82e0e25d711f1a5a" [] (reason := "引出合作原则")

-- 必要 · 与合作方处理数据时，平台应具合法基础正当目的限最小范围
def paragraph_8661 : Clause :=
  clause 8661 "1(1)@8661" "0019cc438600ff3c" [
    express .provider .duty .user [.«具合法基础正当目的限最小范围»]
      { required := [.«与合作方处理数据»] }] (sources := [8642])

-- 知情 · 与合作方处理数据时，平台应尊重知情决定权
def paragraph_8714 : Clause :=
  clause 8714 "1(2)@8714" "be7d26cc618bdf78" [
    express .provider .duty .user [.«尊重知情决定权»] { required := [.«与合作方处理数据»] }] (sources := [8642])

-- 保障 · 与合作方处理数据时，平台应保障安全评估目的能力并要求依约
def paragraph_8765 : Clause :=
  clause 8765 "1(3)@8765" "217b343f3f5e051d" [
    express .provider .duty .user [.«保障安全评估目的能力并要求依约»]
      { required := [.«与合作方处理数据»] }] (sources := [8642])

-- 委托 · 平台可能委托授权方履职提供服务
def paragraph_8861 : Clause :=
  clause 8861 "@8861" "569ee21db1d7de10" [
    express .provider .possibility .user [.«委托授权方履职提供服务»],
    express .provider .duty .user [.«限声明的正当合法必要具体明确目的并约定禁止超范围使用»] { required := [.«委托处理»] },
    express .external .ban .provider [.«接触履职非必要数据»] { required := [.«委托处理»] },
    express .external .duty .user [.«另征同意»] { required := [.«用于未委托目的»] }]

-- 共同 · 共同处理个人信息时，平台应依法约定各自权责并保障合规安全
def paragraph_9041 : Clause :=
  clause 9041 "@9041" "b2c3f2ddd5250b6e" [
    express .provider .duty .user [.«依法约定各自权责并保障合规安全»] { required := [.«共同处理个人信息»] }]

-- 服务 · 订购咨询使用第三方商品服务且提供服务确需时，平台对应的效果为提供姓名号码部分身份订单位置及咨询浏览等
def paragraph_9134 : Clause :=
  clause 9134 "@9134" "a59f5be50e9ec67a" [
    express .provider .effect .external [.«提供姓名号码部分身份订单位置及咨询浏览等»]
      { required := [.«订购咨询使用第三方商品服务», .«提供服务确需»] }]

-- 发票 · 申请第三方开票时，平台对应的效果为提供抬头税号日期手机邮箱收件人订单等
def paragraph_9296 : Clause :=
  clause 9296 "@9296" "71fce9ad1b1cb763" [
    express .provider .effect .external [.«提供抬头税号日期手机邮箱收件人订单等»] { required := [.«申请第三方开票»] },
    express .user .duty .external [.«另提供收件人手机号配送地址»] { required := [.«申请第三方纸票»] }]

-- 投放 · 广告推广分析优化时，平台可能提供去标识或匿名设备标识标签分析统计信息
def paragraph_9445 : Clause :=
  clause 9445 "(2).A" "816b1483da549257" [
    express .provider .possibility .external [.«提供去标识或匿名设备标识标签分析统计信息»]
      { required := [.«广告推广分析优化»] }]

-- 衡量 · 衡量优化广告效果时，平台可能提供设备标识点击浏览展示及转化数据
def paragraph_9591 : Clause :=
  clause 9591 "(2).B" "f78b344ac7e8e61c" [
    express .provider .possibility .external [.«提供设备标识点击浏览展示及转化数据»] { required := [.«衡量优化广告效果»] }]

-- 合作 · 获前述广告数据时，第三方可能按自身规则和合法资料优化投放
def paragraph_9686 : Clause :=
  clause 9686 "(2).C" "6928329a30f3550e" [
    express .external .possibility .provider [.«按自身规则和合法资料优化投放»] { required := [.«获前述广告数据»] },
    express .provider .duty .user [.«要求保护并限约定用途»] { required := [.«提供前述广告数据»] },
    express .external .ban .provider [.«超约定用途使用»]
      { required := [.«获前述广告数据»] }] (sources := [9445, 9591])

-- 安全 · 为安全风控识别违规时，第三方可能使用必要账号会员交易设备位置日志等
def paragraph_9797 : Clause :=
  clause 9797 "(3).A" "1de0b0250e840b40" [
    express .external .possibility .user [.«使用必要账号会员交易设备位置日志等»] { required := [.«为安全风控识别违规»] },
    express .provider .effect .external [.«向运营商提供手机和注册或绑定时间核验»] { required := [.«识别二次放号风险»] }]

-- 稳定 · 为稳定性分析时，第三方可能使用服务情况设备标识和应用总体安装使用情况等
def paragraph_10257 : Clause :=
  clause 10257 "(3).B" "ce02ece217faef37" [
    express .external .possibility .user [.«使用服务情况设备标识和应用总体安装使用情况等»] { required := [.«为稳定性分析»] }]

-- 科研 · 学术科研且安全且目的正当时，平台可能与合作方使用去标识或匿名数据
def paragraph_10327 : Clause :=
  clause 10327 "(3).C" "a43627bcbb99ca3c" [
    express .provider .possibility .user [.«与合作方使用去标识或匿名数据»] { required := [.«学术科研», .«安全且目的正当»] }]

-- 征信 · 已授权机构向第三方查询时，平台对应的效果为向查询机构提供特征信息综合统计分析加工结果
def paragraph_10422 : Clause :=
  clause 10422 "@10422" "4f51eb858a446b1d" [
    express .provider .effect .external [.«向查询机构提供特征信息综合统计分析加工结果»] { required := [.«已授权机构向第三方查询»] },
    express .provider .ban .user [.«提供原始信息»] { required := [.«已授权机构向第三方查询»] },
    express .user .permission .provider [.«联系机构或平台取消授权»]]

-- 接入 · 平台对应的效果为嵌入授权合作方SDK等
def paragraph_10602 : Clause :=
  clause 10602 "@10602" "e443c74490c4e808" [
    express .provider .effect .user [.«嵌入授权合作方SDK等»],
    express .provider .duty .user [.«严格检测接口与开发包并约定保护措施»] { required := [.«接入授权合作方»] }]

-- 明细 · 用户可查接入SDK明细
def paragraph_10777 : Clause :=
  clause 10777 "@10777" "fe64a6f69542e6ce" [
    express .user .permission .provider [.«查接入SDK明细»]] (needs := ["接入SDK详情"])

-- 支持 · 平台对应的效果为委托业务支持方处理含基础设施分析统计客服调查
def paragraph_10807 : Clause :=
  clause 10807 "@10807" "3a8033bd48af6fe4" [
    express .provider .effect .user [.«委托业务支持方处理含基础设施分析统计客服调查»]]

-- 明细 · 用户可查合作方情况
def paragraph_10906 : Clause :=
  clause 10906 "@10906" "a585e62daf0563ff" [
    express .user .permission .provider [.«查合作方情况»]] (needs := ["数据合作方情况说明"])

-- 转移 · 合并分立收购重组转让等调整时，平台可能转移个人信息
def paragraph_10941 : Clause :=
  clause 10941 "@10941" "ba1f6bb54d792f67" [
    express .provider .possibility .user [.«转移个人信息»] { required := [.«合并分立收购重组转让等调整»] },
    express .provider .duty .user [.«通知或公告接收方名称联系方式并要求依法且不低于原标准保护»] { required := [.«发生前述变更»] },
    express .provider .duty .user [.«要求接收方重新取得授权»] { required := [.«发生前述变更», .«接收方变更处理目的方式»] }]

-- 公开 · 排除用户主动选择及其他单独同意或确定违法或严重违规或为保护用户或公众人身财产安全时，平台不得公开披露个人信息
def paragraph_11120 : Clause :=
  clause 11120 "@11120" "b65aca31ffb9ce5c" [
    express .provider .ban .user [.«公开披露个人信息»]
      { excluded := [.«用户主动选择及其他单独同意», .«确定违法或严重违规», .«为保护用户或公众人身财产安全»] }]

-- 同意 · 用户主动选择及其他单独同意时，平台可能公开披露个人信息
def paragraph_11143 : Clause :=
  clause 11143 "1@11143" "e1ed0baa6f57890b" [
    express .provider .possibility .user [.«公开披露个人信息»]
      { required := [.«用户主动选择及其他单独同意»] }] (sources := [11120])

-- 违规 · 确定违法或严重违规或为保护用户或公众人身财产安全时，平台可能披露个人信息含违规及处置
def paragraph_11182 : Clause :=
  clause 11182 "2@11182" "0b14467d2dfc0036" [
    express .provider .possibility .user [.«披露个人信息含违规及处置»]
      { alternatives := [.«确定违法或严重违规», .«为保护用户或公众人身财产安全»] }] (sources := [11120])

-- 停运 · 停止运营产品服务时，平台应及时停止收集、通知或公告、删除或匿名化已关停相关资料
def paragraph_11285 : Clause :=
  clause 11285 "@11285" "d17386ca70d571bc" [
    express .provider .duty .user [.«及时停止收集», .«通知或公告», .«删除或匿名化已关停相关资料»]
      { required := [.«停止运营产品服务»] }]

-- 例外 · 声明以下合作使用转移公开免同意，保留政策自述
def paragraph_11401 : Clause :=
  clause 11401 "@11401" "6b9fa730c520f0d8" [] (reason := "声明以下合作使用转移公开免同意，保留政策自述")

-- 合同 · 依请求订立或履约所必需时，平台无须合作使用转移公开另取授权
def paragraph_11457 : Clause :=
  clause 11457 "1@11457" "2d9a38d5d1bd2d3a" [
    express .provider .noDuty .user [.«合作使用转移公开另取授权»] { required := [.«依请求订立或履约所必需»] },
    express .provider .effect .external [.«按必要范围向提供方给个人资料»]
      { required := [.«选择第三方商品服务», .«预订售后安全所必需»] }] (sources := [11401])

-- 法定 · 法定职责或义务必需时，平台无须合作使用转移公开另取授权
def paragraph_11551 : Clause :=
  clause 11551 "2@11551" "879719dc5315ec15" [
    express .provider .noDuty .user [.«合作使用转移公开另取授权»] { required := [.«法定职责或义务必需»] },
    express .provider .possibility .user [.«共享个人信息»]
      { required := [.«法定职责或义务必需»] }] (sources := [11401])

-- 紧急 · 应对突发公共卫生事件或紧急保护生命健康财产必要时，平台无须合作使用转移公开另取授权
def paragraph_11635 : Clause :=
  clause 11635 "3@11635" "f6da5799123b7d9d" [
    express .provider .noDuty .user [.«合作使用转移公开另取授权»]
      { alternatives := [.«应对突发公共卫生事件», .«紧急保护生命健康财产必要»] }] (sources := [11401])

-- 公益 · 公益报道监督等且合理范围内时，平台无须合作使用转移公开另取授权
def paragraph_11677 : Clause :=
  clause 11677 "4" "d2122945f1f641f5" [
    express .provider .noDuty .user [.«合作使用转移公开另取授权»]
      { required := [.«公益报道监督等», .«合理范围内»] }] (sources := [11401])

-- 公开 · 合理范围内，自行公开信息或其他合法公开信息时，平台无须合作使用转移公开另取授权
def paragraph_11714 : Clause :=
  clause 11714 "5" "cd480e0a4d23cdda" [
    express .provider .noDuty .user [.«合作使用转移公开另取授权»]
      { required := [.«合理范围内»],
        alternatives := [.«自行公开信息», .«其他合法公开信息»] }] (sources := [11401])

-- 其他 · 其他法定情形时，平台无须合作使用转移公开另取授权
def paragraph_11782 : Clause :=
  clause 11782 "6" "15abaeea8ac4f53e" [
    express .provider .noDuty .user [.«合作使用转移公开另取授权»]
      { required := [.«其他法定情形»] }] (sources := [11401])

-- 响应 · 用户可按下列方式查阅管理
def paragraph_11804 : Clause :=
  clause 11804 "@11804" "6fb448475d733323" [
    express .user .permission .provider [.«按下列方式查阅管理»],
    express .provider .duty .user [.«响应请求»] { required := [.«符合法规要求»] }]

-- 访问 · 排除法规规定例外时，平台尽力保障随时访问
def paragraph_11859 : Clause :=
  clause 11859 "@11859" "0173f81ddf8b02b0" [
    express .provider .effort .user [.«保障随时访问»] { excluded := [.«法规规定例外»] }]

-- 账号 · 用户可登录后编辑资料查改补及设置更改密码
def paragraph_11937 : Clause :=
  clause 11937 "1@11937" "36a74c7ae54d090e" [
    express .user .permission .provider [.«登录后编辑资料查改补及设置更改密码»]] (sources := [11859])

-- 使用 · 用户可查阅清除搜索导航历史轨迹
def paragraph_12021 : Clause :=
  clause 12021 "2@12021" "2bc7771dc2227eca" [
    express .user .permission .provider [.«查阅清除搜索导航历史轨迹»]] (sources := [11859])

-- 订单 · 用户可查阅清除订单交易发票记录
def paragraph_12098 : Clause :=
  clause 12098 "3@12098" "9f63cb4abc147e7a" [
    express .user .permission .provider [.«查阅清除订单交易发票记录»],
    express .user .effect .provider [.«高德内不能更改订单»]
      { required := [.«第三方回传订单»] }] (sources := [11859])

-- 副本 · 用户可第九条联系获取个人基本资料行程副本、自行下载个人基本资料
def paragraph_12213 : Clause :=
  clause 12213 "@12213" "0fe144ebcad42f41" [
    express .user .permission .provider [.«第九条联系获取个人基本资料行程副本», .«自行下载个人基本资料»],
    express .provider .duty .user [.«十五日内回复副本请求»] { required := [.«收到副本请求»] }]

-- 删除 · 用户可经功能路径主动删除或申请注销以删除全部信息
def paragraph_12326 : Clause :=
  clause 12326 "1@12326" "f25b10c6f9996ab7" [
    express .user .permission .provider [.«经功能路径主动删除或申请注销以删除全部信息»]]

-- 请求 · 可按第九条在以下情形提出删除请求
def paragraph_12387 : Clause :=
  clause 12387 "2@12387" "fa14b319619276e6" [] (reason := "可按第九条在以下情形提出删除请求")

-- 违法 · 信息处理违法时，用户可联系请求删除
def paragraph_12429 : Clause :=
  clause 12429 "2(1)@12429" "dec7fd8ddc0ac1b7" [
    express .user .permission .provider [.«联系请求删除»]
      { required := [.«信息处理违法»] }] (sources := [12387])

-- 同意 · 收用个人信息，排除取得明确同意时，用户可联系请求删除
def paragraph_12453 : Clause :=
  clause 12453 "2(2)@12453" "ba7de3cecfc47629" [
    express .user .permission .provider [.«联系请求删除»]
      { required := [.«收用个人信息»],
        excluded := [.«取得明确同意»] }] (sources := [12387])

-- 违约 · 处理严重违约时，用户可联系请求删除
def paragraph_12484 : Clause :=
  clause 12484 "2(3)@12484" "b7b5b0d3eb6dce92" [
    express .user .permission .provider [.«联系请求删除»]
      { required := [.«处理严重违约»] }] (sources := [12387])

-- 目的 · 目的已实现或目的无法实现或已非必要时，用户可联系请求删除
def paragraph_12512 : Clause :=
  clause 12512 "2(4)@12512" "46407c7dafef34bd" [
    express .user .permission .provider [.«联系请求删除»]
      { alternatives := [.«目的已实现», .«目的无法实现», .«已非必要»] }] (sources := [12387])

-- 关停 · 停止提供产品服务或保存期届满时，用户可联系请求删除
def paragraph_12547 : Clause :=
  clause 12547 "2(5)" "f5a0e89b4af4bb11" [
    express .user .permission .provider [.«联系请求删除»]
      { alternatives := [.«停止提供产品服务», .«保存期届满»] }] (sources := [12387])

-- 下游 · 决定响应删除请求，排除法规另有规定或接收者独立取得授权时，平台尽力同时通知接收者要求及时删除
def paragraph_12576 : Clause :=
  clause 12576 "2@12576" "fa3022300518fb06" [
    express .provider .effort .user [.«同时通知接收者要求及时删除»]
      { required := [.«决定响应删除请求»],
        excluded := [.«法规另有规定», .«接收者独立取得授权»] }]

-- 备份 · 已自行或协助删除且法律安全技术限制时，平台可能备份无法立即删除
def paragraph_12654 : Clause :=
  clause 12654 "2@12654" "c60890dc18eba5c4" [
    express .provider .possibility .user [.«备份无法立即删除»] { required := [.«已自行或协助删除», .«法律安全技术限制»] },
    express .provider .duty .user [.«安全存储并限制进一步处理直至清除或匿名化»]
      { required := [.«已自行或协助删除», .«备份未能立即删除»] }]

-- 撤回 · 引出五种授权调整途径
def paragraph_12762 : Clause :=
  clause 12762 "@12762" "2b56787fb5713e3b" [] (reason := "引出五种授权调整途径")

-- 绑定 · 用户有权设置中解绑第三方并管理已授权应用
def paragraph_12798 : Clause :=
  clause 12798 "1@12798" "9029eb0fd488daa6" [
    express .user .power .provider [.«设置中解绑第三方并管理已授权应用»]] (sources := [12762])

-- 应用 · 用户有权在应用设置管理系统权限
def paragraph_12842 : Clause :=
  clause 12842 "2@12842" "e8b7da30d5577018" [
    express .user .power .provider [.«在应用设置管理系统权限»]] (sources := [12762])

-- 设备 · 用户有权在设备系统管理权限
def paragraph_12890 : Clause :=
  clause 12890 "3@12890" "ebc803a45ee5310d" [
    express .user .power .provider [.«在设备系统管理权限»]] (sources := [12762])

-- 撤销 · 用户有权改资料删信息关功能等撤销授权
def paragraph_12924 : Clause :=
  clause 12924 "4@12924" "23aa9c2a746b5722" [
    express .user .power .provider [.«改资料删信息关功能等撤销授权»]] (sources := [12762])

-- 标识 · 用户有权经系统或链接管理广告标识授权
def paragraph_12955 : Clause :=
  clause 12955 "5@12955" "5e9157b049b667d7" [
    express .user .power .provider [.«经系统或链接管理广告标识授权»]] (sources := [12762])

-- 链接 · 广告标识设置入口
def paragraph_13021 : Clause :=
  clause 13021 "5@13021" "4368a06dde286abc" [] (sources := [12955]) (reason := "广告标识设置入口")

-- 撤回 · 无法直接改变授权时，用户可联系客服修改
def paragraph_13028 : Clause :=
  clause 13028 "5@13028" "f1a93b2d2e8525eb" [
    express .user .permission .provider [.«联系客服修改»] { required := [.«无法直接改变授权»] },
    express .provider .possibility .user [.«无法响应改变授权»]
      { alternatives := [.«基本功能必要信息», .«履行法定义务必要信息»] },
    express .provider .duty .user [.«不再处理相应个人信息»] { required := [.«已撤回授权»] },
    express .parties .effect .provider [.«不影响此前依授权处理»] { required := [.«已撤回授权»] }]

-- 注销 · 已注册高德账号时，用户可申请注销
def paragraph_13199 : Clause :=
  clause 13199 "@13199" "d8d6fe2068f14433" [
    express .user .permission .provider [.«申请注销»] { required := [.«已注册高德账号»] }]

-- 路径 · 已注册高德账号时，用户可设置内提交注销申请
def paragraph_13228 : Clause :=
  clause 13228 "1@13228" "8d44741d5bf81c5d" [
    express .user .permission .provider [.«设置内提交注销申请»]
      { required := [.«已注册高德账号»] }] (sources := [13199])

-- 客服 · 已注册高德账号时，用户可联系客服申请注销
def paragraph_13259 : Clause :=
  clause 13259 "2@13259" "2f65fdc65923a5ed" [
    express .user .permission .provider [.«联系客服申请注销»]
      { required := [.«已注册高德账号»] }] (sources := [13199])

-- 暂缓 · 原文未给跳转订单状态，分字面存在和只限在途两读
def paragraph_13276 : Clause :=
  clause 13276 "2@13276" "5b80aaa576942cd1" [
    express .provider .duty .user [.«注销前验证身份结合使用情况判断»] { required := [.«是否支持注销待定»] },
    express .provider .effect .user [.«不立即支持注销»]
      { alternatives := [.«有未付叫车订单», .«第三方账号解绑或服务关闭未处理», .«账号内有信息服务跳转订单»] } (reading := .anyLinkedOrder),
    express .provider .effect .user [.«不立即支持注销»]
      { alternatives := [.«有未付叫车订单», .«第三方账号解绑或服务关闭未处理»] } (reading := .pendingLinkedOrder),
    express .provider .effect .user [.«不立即支持注销»]
      { required := [.«账号内有信息服务跳转订单», .«该跳转订单尚未完成»] } (reading := .pendingLinkedOrder)]
    (needs := ["高德账号注销须知@AGX"])

-- 后果 · 高德账号注销完成时，平台应停止提供产品服务
def paragraph_13432 : Clause :=
  clause 13432 "2@13432" "4ccec5f67dfbf9de" [
    express .provider .duty .user [.«停止提供产品服务»] { required := [.«高德账号注销完成»] },
    express .provider .duty .user [.«依法删除匿名化或仅存储并采取必要安全保护»]
      { required := [.«高德账号注销完成»],
        excluded := [.«法规另有规定», .«注销须知另有说明»] }]
    (needs := ["高德账号注销须知@AGX"])

-- 自动 · 某些业务功能时，平台可能仅依非人工自动机制决定
def paragraph_13550 : Clause :=
  clause 13550 "@13550" "0cd62c61054ce7ab" [
    express .provider .possibility .user [.«仅依非人工自动机制决定»] { required := [.«某些业务功能»] },
    express .user .permission .provider [.«经第九条联系»] { required := [.«自动决定影响合法权益»] }]

-- 时限 · 将此处十五天和第九条查验后十五日分别测试
def paragraph_13637 : Clause :=
  clause 13637 "@13637" "e73d2101a68667f1" [
    express .group .permission .provider [.«用户监护人近亲属等按第九条或直接向保护负责人请求»],
    express .provider .duty .user [.«十五日内答复»] { required := [.«收到权利请求»] },
    express .provider .duty .user [.«自收到起十五日内答复»]
      { required := [.«收到权利请求»] } (reading := .requestClock),
    express .provider .duty .user [.«自收件验身均完成起十五日内答复»]
      { required := [.«收到权利请求», .«完成身份核验»] } (reading := .verificationClock)]
    (needs := ["第九条通知核验流程"])

-- 验证 · 收到权利请求时，平台可能先以账号书面等合理方式核验
def paragraph_13758 : Clause :=
  clause 13758 "@13758" "98804aef4060cd15" [
    express .provider .possibility .user [.«先以账号书面等合理方式核验»] { required := [.«收到权利请求»] }]

-- 费用 · 合理请求时，平台对应的效果为原则不收费
def paragraph_13839 : Clause :=
  clause 13839 "@13839" "a1778cf32c76aadb" [
    express .provider .effect .user [.«原则不收费»] { required := [.«合理请求»] },
    express .provider .power .user [.«酌收费用»] { required := [.«重复多次且超合理限度»] },
    express .provider .possibility .user [.«拒绝请求»]
      { alternatives := [.«与身份无直接关联», .«无理由重复», .«技术手段过多», .«危及他人合法权益», .«不切实际»] }]

-- 留存 · 所列时长为政策举例，未判断法定范围
def paragraph_13997 : Clause :=
  clause 13997 "@13997" "9c8b6c59334c5bf0" [
    express .provider .duty .user [.«限目的必要期限保留»] { excluded := [.«法律强制留存»] },
    express .provider .effect .user [.«举例网络日志至少六个月», .«举例商品服务交易信息完成交易起至少三年»]]

-- 标准 · 列举留存期限判断标准
def paragraph_14116 : Clause :=
  clause 14116 "@14116" "0bce36fb13bfe39c" [] (reason := "列举留存期限判断标准")

-- 记录 · 平台对应的效果为考虑记录服务应对查询投诉
def paragraph_14139 : Clause :=
  clause 14139 "1@14139" "e274cc1312b87e23" [
    express .provider .effect .user [.«考虑记录服务应对查询投诉»]] (sources := [14116])

-- 安全 · 平台对应的效果为考虑服务安全和质量
def paragraph_14167 : Clause :=
  clause 14167 "2@14167" "6370028cb3a49df8" [
    express .provider .effect .user [.«考虑服务安全和质量»]] (sources := [14116])

-- 延长 · 平台对应的效果为考虑是否同意更长留存
def paragraph_14187 : Clause :=
  clause 14187 "3@14187" "5f2f246cfd36f8ad" [
    express .provider .effect .user [.«考虑是否同意更长留存»]] (sources := [14116])

-- 时效 · 平台对应的效果为考虑诉讼时效需求
def paragraph_14203 : Clause :=
  clause 14203 "4@14203" "f29da7f315c126dc" [
    express .provider .effect .user [.«考虑诉讼时效需求»]] (sources := [14116])

-- 特别 · 平台对应的效果为考虑特别约定或法律期限
def paragraph_14218 : Clause :=
  clause 14218 "5@14218" "2a73d599dd8138ca" [
    express .provider .effect .user [.«考虑特别约定或法律期限»]] (sources := [14116])

-- 期满 · 超出保留期时，平台应依法删除或匿名化
def paragraph_14246 : Clause :=
  clause 14246 "5@14246" "808ddaefc881b876" [
    express .provider .duty .user [.«依法删除或匿名化»] { required := [.«超出保留期»] }]

-- 出境 · 境内运营收集产生时，平台对应的效果为原则境内存储
def paragraph_14291 : Clause :=
  clause 14291 "@14291" "5dbff8d63158a05a" [
    express .provider .effect .user [.«原则境内存储»] { required := [.«境内运营收集产生»] },
    express .provider .effect .user [.«履行法定义务后向境外实体提供»]
      { alternatives := [.«适用法律明文规定», .«单独同意出境», .«为履行双方合同»] }]

-- 规定 · 适用法律明文规定时，平台对应的效果为履行法定义务后向境外实体提供
def paragraph_14371 : Clause :=
  clause 14371 "1@14371" "c583f1c0893c4a2f" [
    express .provider .effect .user [.«履行法定义务后向境外实体提供»]
      { required := [.«适用法律明文规定»] }] (sources := [14291])

-- 同意 · 单独同意出境时，平台对应的效果为履行法定义务后向境外实体提供
def paragraph_14385 : Clause :=
  clause 14385 "2@14385" "276fb94a6170ab66" [
    express .provider .effect .user [.«履行法定义务后向境外实体提供»]
      { required := [.«单独同意出境»] }] (sources := [14291])

-- 合同 · 为履行双方合同时，平台对应的效果为履行法定义务后向境外实体提供
def paragraph_14397 : Clause :=
  clause 14397 "3@14397" "89d70824328fc583" [
    express .provider .effect .user [.«履行法定义务后向境外实体提供»]
      { required := [.«为履行双方合同»] }] (sources := [14291])

-- 安全 · 前述向境外提供信息时，平台应依政策依法保护
def paragraph_14412 : Clause :=
  clause 14412 "3@14412" "a0d2a6872ef69e60" [
    express .provider .duty .user [.«依政策依法保护»] { required := [.«前述向境外提供信息»] }] (sources := [14291])

-- 措施 · 平台应采用业界标准合理可行防护如加密访问控制
def paragraph_14460 : Clause :=
  clause 14460 "@14460" "b861c3db350074d0" [
    express .provider .duty .user [.«采用业界标准合理可行防护如加密访问控制»],
    express .provider .effort .user [.«确保仅授权人员可访问»],
    express .provider .effect .user [.«自述重要系统通过等保及所列认证»]]

-- 管理 · 平台对应的效果为建立全周期管理培训考试
def paragraph_14713 : Clause :=
  clause 14713 "@14713" "dc99684c305f77d2" [
    express .provider .effect .user [.«建立全周期管理培训考试»]]

-- 事件 · 防护破坏致未授权访问等损及权益时，平台应及时启动应急预案减轻影响
def paragraph_14834 : Clause :=
  clause 14834 "@14834" "9c29096308ccda9e" [
    express .provider .duty .user [.«及时启动应急预案减轻影响»] { required := [.«防护破坏致未授权访问等损及权益»] },
    express .provider .duty .user [.«依法告知概况影响措施建议补救并按要求上报»] { required := [.«发生个人信息安全事件»] },
    express .provider .duty .user [.«以合理有效公告告知»] { required := [.«发生个人信息安全事件», .«难以逐一告知»] }]

-- 安全 · 用户被建议保护信息仅必要时提供警惕其他交易工具
def paragraph_15107 : Clause :=
  clause 15107 "@15107" "feb78aaa347fd4be" [
    express .user .advice .provider [.«保护信息仅必要时提供警惕其他交易工具»]]

-- 泄露 · 担心泄露时，用户被建议立即联系高德客服
def paragraph_15224 : Clause :=
  clause 15224 "@15224" "de1d5a7b8edfa7fa" [
    express .user .advice .provider [.«立即联系高德客服»] { required := [.«担心泄露»] },
    express .user .permission .provider [.«在账号与安全自主管理设备»]]

-- 交流 · 用户被建议交互时注意信息安全
def paragraph_15322 : Clause :=
  clause 15322 "1@15322" "3cbd1687b810c00d" [
    express .user .advice .provider [.«交互时注意信息安全»]]

-- 限制 · 平台声明免于承担百分之百信息安全保证
def paragraph_15403 : Clause :=
  clause 15403 "2@15403" "e02ed37c07e8823f" [
    express .provider .disclaimer .user [.«百分之百信息安全保证»],
    express .provider .effort .user [.«持续提升安全措施»]]

-- 网络 · 平台对应的效果为无法控制用户系统网络硬件
def paragraph_15509 : Clause :=
  clause 15509 "3@15509" "a4ebbbb841c0ad86" [
    express .provider .effect .user [.«无法控制用户系统网络硬件»],
    express .user .advice .provider [.«注意保护安全»]]

-- 匿名 · 信息已匿名化时，平台对应的效果为数据可使用流通
def paragraph_15564 : Clause :=
  clause 15564 "4@15564" "3f1904698dc7dd20" [
    express .provider .effect .user [.«数据可使用流通»] { required := [.«信息已匿名化»] },
    express .provider .noDuty .user [.«另行通知并征同意»] { required := [.«保存处理匿名化信息»] }]

-- 适法 · 双方对应的效果为中国法且不计冲突法
def paragraph_15641 : Clause :=
  clause 15641 "@15641" "c4c5014bccafac95" [
    express .parties .effect .provider [.«中国法且不计冲突法»]]

-- 争议 · 政策内容或执行争议时，双方应友好协商
def paragraph_15688 : Clause :=
  clause 15688 "@15688" "a19c0e0a7c3a5707" [
    express .parties .duty .provider [.«友好协商»] { required := [.«政策内容或执行争议»] },
    express .parties .duty .provider [.«提交被告住所地法院»] { required := [.«政策内容或执行争议», .«协商不成»] }]

-- 修改 · 平台对应的效果为随业务调整更新不定期修订并纳入政策
def paragraph_15765 : Clause :=
  clause 15765 "@15765" "f7db03fc201dd07e" [
    express .provider .effect .user [.«随业务调整更新不定期修订并纳入政策»]]

-- 保障 · 排除取得明确同意时，平台不得削减政策权利
def paragraph_15807 : Clause :=
  clause 15807 "@15807" "c27957d2b7c52690" [
    express .provider .ban .user [.«削减政策权利»] { excluded := [.«取得明确同意»] },
    express .provider .duty .user [.«在主页消息公告栏等适当方式发布»] { required := [.«变更隐私政策»] }]

-- 通知 · 变更削减权利或变更增加义务或发生重大变更时，平台应更显著通知
def paragraph_15879 : Clause :=
  clause 15879 "@15879" "7bb0d735e79a20d7" [
    express .provider .duty .user [.«更显著通知»] { alternatives := [.«变更削减权利», .«变更增加义务», .«发生重大变更»] },
    express .user .effect .provider [.«视为同意修订»] { required := [.«修订后继续使用»] }]

-- 重大 · 以下情形非穷尽
def paragraph_16000 : Clause :=
  clause 16000 "@16000" "184ee70294e63202" [] (reason := "以下情形非穷尽")

-- 业务 · 业务模式重大变化含处理目的类型方式等时，平台对应的效果为属重大变更
def paragraph_16018 : Clause :=
  clause 16018 "1@16018" "48e58a27676d918b" [
    express .provider .effect .user [.«属重大变更»]
      { required := [.«业务模式重大变化含处理目的类型方式等»] }] (sources := [16000])

-- 主体 · 业务或交易并购变主体且接收方变更处理目的方式时，平台对应的效果为属重大变更
def paragraph_16066 : Clause :=
  clause 16066 "2@16066" "50645d0d4570e3d2" [
    express .provider .effect .user [.«属重大变更»]
      { required := [.«业务或交易并购变主体», .«接收方变更处理目的方式»] }] (sources := [16000])

-- 对象 · 共享或公开主要对象变化时，平台对应的效果为属重大变更
def paragraph_16113 : Clause :=
  clause 16113 "3@16113" "dd052ed4ae2f31a6" [
    express .provider .effect .user [.«属重大变更»]
      { required := [.«共享或公开主要对象变化»] }] (sources := [16000])

-- 权利 · 个人信息权利或行使方式重大变化时，平台对应的效果为属重大变更
def paragraph_16137 : Clause :=
  clause 16137 "4@16137" "43ae61ca91521569" [
    express .provider .effect .user [.«属重大变更»]
      { required := [.«个人信息权利或行使方式重大变化»] }] (sources := [16000])

-- 联系 · 联络方式及投诉渠道变化时，平台对应的效果为属重大变更
def paragraph_16161 : Clause :=
  clause 16161 "5@16161" "1e57906ac25a1fd5" [
    express .provider .effect .user [.«属重大变更»]
      { required := [.«联络方式及投诉渠道变化»] }] (sources := [16000])

-- 评估 · 影响评估显示重大影响时，平台对应的效果为属重大变更
def paragraph_16182 : Clause :=
  clause 16182 "6@16182" "464d079b69db2aa9" [
    express .provider .effect .user [.«属重大变更»] { required := [.«影响评估显示重大影响»] }] (sources := [16000])

-- 未成年 · 未成年人保护引言
def paragraph_16224 : Clause :=
  clause 16224 "八.(一)" "9554b7b2a06baef6" [] (reason := "未成年人保护引言")

-- 能力 · 平台对应的效果为推定有相应民事行为能力
def paragraph_16245 : Clause :=
  clause 16245 "@16245" "4d2745dfc0e13a62" [
    express .provider .effect .user [.«推定有相应民事行为能力»],
    express .user .duty .provider [.«监护人指导陪同共读同意»]
      { alternatives := [.«十四至未满十八岁», .«因智力精神健康不具完全行为能力»] },
    express .minor .duty .provider [.«监护人同意本政策及儿童规则后才使用»] { required := [.«未满十四周岁»] },
    express .guardian .duty .provider [.«细读儿童规则»]
      { required := [.«被监护人未满十四岁»] }]
    (needs := ["儿童个人信息保护规则和监护人须知"])

-- 关注 · 监护人被建议关注未成年人是否经授权使用
def paragraph_16448 : Clause :=
  clause 16448 "@16448" "c6426f665b4ce27d" [
    express .guardian .advice .provider [.«关注未成年人是否经授权使用»]]

-- 停用 · 排除获监护人同意时，未成年人应立即停用并及时联系
def paragraph_16504 : Clause :=
  clause 16504 "1@16504" "da344d90484018e1" [
    express .minor .duty .provider [.«立即停用并及时联系»] { excluded := [.«获监护人同意»] },
    express .guardian .duty .provider [.«使被监护人立即停用并及时联系»] { excluded := [.«已同意使用及提供信息»] }]

-- 停收 · 书面通知获悉事先未获监护人同意时，平台应立即停止相关收用
def paragraph_16577 : Clause :=
  clause 16577 "2@16577" "1a739ab36f4157e9" [
    express .provider .duty .user [.«立即停止相关收用»] { required := [.«书面通知获悉事先未获监护人同意»] }]

-- 联系 · 对政策信息处理有疑问意见可经以下渠道联系
def paragraph_16655 : Clause :=
  clause 16655 "@16655" "aa8c246d57c76073" [] (reason := "对政策信息处理有疑问意见可经以下渠道联系")

-- 电话 · 用户可致电客服
def paragraph_16744 : Clause :=
  clause 16744 "1@16744" "040603beaf14e7d6" [
    express .user .permission .provider [.«致电客服»]] (sources := [16655])

-- 邮箱 · 用户可发客服邮件
def paragraph_16764 : Clause :=
  clause 16764 "2@16764" "c890274e370ac85a" [
    express .user .permission .provider [.«发客服邮件»]] (sources := [16655])

-- 专人 · 个人信息保护问题时，用户可发保护负责人邮件
def paragraph_16797 : Clause :=
  clause 16797 "3@16797" "b940fca606bdd4d3" [
    express .user .permission .provider [.«发保护负责人邮件»]
      { required := [.«个人信息保护问题»] }] (sources := [16655])

-- 沟通 · 反馈涉及个人信息时，用户被建议勿直接在电话邮件透露个人信息
def paragraph_16876 : Clause :=
  clause 16876 "1@16876" "02bf3978301d25af" [
    express .user .advice .provider [.«勿直接在电话邮件透露个人信息»] { required := [.«反馈涉及个人信息»] },
    express .provider .duty .user [.«确保安全后进一步沟通»] { required := [.«反馈涉及个人信息»] }]

-- 查验 · 为保障个人信息安全时，平台可能要求书面或其他身份证明
def paragraph_16955 : Clause :=
  clause 16955 "2@16955" "175e45e5a44fb215" [
    express .provider .possibility .user [.«要求书面或其他身份证明»] { required := [.«为保障个人信息安全»] },
    express .provider .duty .user [.«自收件验身均完成起十五日内答复»] { required := [.«收到反馈», .«完成身份核验»] }]

-- 公告 · 用户可经所列网址查保护公告
def paragraph_17040 : Clause :=
  clause 17040 "1@17040" "afc5de7d68084933" [
    express .user .permission .provider [.«经所列网址查保护公告»]] (needs := ["个人信息保护公告"])

-- 邮寄 · 用户可邮寄权利通知及支持资料至保护负责人
def paragraph_17110 : Clause :=
  clause 17110 "2@17110" "9a82305a3506ad62" [
    express .user .permission .provider [.«邮寄权利通知及支持资料至保护负责人»]]

-- 主体 · 平台对应的效果为北京高德图强科技有限公司提供产品服务
def paragraph_17191 : Clause :=
  clause 17191 "@17191" "a245e84cd802fb1d" [
    express .provider .effect .user [.«北京高德图强科技有限公司提供产品服务»]]

-- 关联 · 相关主体对应的效果为现有未来直接间接控制受控共同控制的公司合法机构及继承人
def paragraph_17220 : Clause :=
  clause 17220 "@17220" "f5d6e39636317905" [
    express .group .effect .provider [.«现有未来直接间接控制受控共同控制的公司合法机构及继承人»]]

-- 投票 · 直接间接持有过半投票权时，相关主体对应的效果为构成控制
def paragraph_17294 : Clause :=
  clause 17294 "附录(1)" "3ad7485c296163fe" [
    express .group .effect .provider [.«构成控制»]
      { required := [.«直接间接持有过半投票权»] }] (sources := [17220])

-- 利润 · 直接间接享有过半可分配利润时，相关主体对应的效果为构成控制
def paragraph_17313 : Clause :=
  clause 17313 "附录(2)" "bdd67c0616163403" [
    express .group .effect .provider [.«构成控制»]
      { required := [.«直接间接享有过半可分配利润»] }] (sources := [17220])

-- 董事 · 直接间接控制董事会半数以上成员组成时，相关主体对应的效果为构成控制
def paragraph_17334 : Clause :=
  clause 17334 "附录(3)" "6ea0228fae618593" [
    express .group .effect .provider [.«构成控制»]
      { required := [.«直接间接控制董事会半数以上成员组成»] }] (sources := [17220])

-- 资本 · 直接间接持有过半注册资本时，相关主体对应的效果为构成控制
def paragraph_17358 : Clause :=
  clause 17358 "附录(4)" "2aa0da67a622c9e4" [
    express .group .effect .provider [.«构成控制»]
      { required := [.«直接间接持有过半注册资本»] }] (sources := [17220])

-- 设备 · 平台适用顺序为含标识应用参数系统网络传感器运营商剪贴板以实际采集为准
def paragraph_17378 : Clause :=
  clause 17378 "@17378" "9b299e1f4ad60ed7" [
    express .provider .priority .user [.«含标识应用参数系统网络传感器运营商剪贴板以实际采集为准»]
      (takesPriority := ["设备信息列举"])]
    (needs := ["设备信息列举"])

-- 日志 · 包括浏览点击搜索收藏交易售后关注分享发布及地址浏览器运营商语言日期时间等
def paragraph_17624 : Clause :=
  clause 17624 "@17624" "e691603433d69bcb" [] (reason := "包括浏览点击搜索收藏交易售后关注分享发布及地址浏览器运营商语言日期时间等")

-- 去标识 · 在没有额外信息时不能识别个人
def paragraph_17706 : Clause :=
  clause 17706 "@17706" "8f19dcfddcc98b50" [] (reason := "在没有额外信息时不能识别个人")

-- 匿名 · 无法识别且不能复原
def paragraph_17749 : Clause :=
  clause 17749 "@17749" "4fcfb4e13509efbc" [] (reason := "无法识别且不能复原")

-- 用车 · 另指用车处理
def paragraph_17798 : Clause :=
  clause 17798 "附录1" "afdd6a3db37d7802" [] (needs := ["用车信息服务个人信息处理规则"]) (reason := "另指用车处理")

-- 足迹 · 另指足迹服务
def paragraph_17818 : Clause :=
  clause 17818 "附录2" "2009890c25a436ba" [] (needs := ["足迹服务协议及个人信息处理规则@AGPZ"]) (reason := "另指足迹服务")

-- 群组 · 另指群组服务
def paragraph_17839 : Clause :=
  clause 17839 "附录3" "d3d51bf20974ecaf" [] (needs := ["群组服务协议及个人信息处理规则@AGQZ"]) (reason := "另指群组服务")

-- 交易 · 另指交易处理
def paragraph_17860 : Clause :=
  clause 17860 "附录4" "8e8e5461affcf1b7" [] (needs := ["高德交易信息服务个人信息处理规则"]) (reason := "另指交易处理")

-- 家人 · 另指家人地图
def paragraph_17881 : Clause :=
  clause 17881 "附录5" "615a6690e000cdd7" [] (needs := ["家人地图服务协议@AGF"]) (reason := "另指家人地图")

-- 工作 · 另指地图小程序
def paragraph_17895 : Clause :=
  clause 17895 "附录6" "3ce36801435c4ec0" [] (needs := ["地图小程序服务协议@AGM"]) (reason := "另指地图小程序")

-- 发布 · 另指内容发布处理
def paragraph_17910 : Clause :=
  clause 17910 "附录7" "fdff999d71b64928" [] (needs := ["内容发布个人信息处理规则"]) (reason := "另指内容发布处理")

-- 咨询 · 另指咨询信息处理
def paragraph_17927 : Clause :=
  clause 17927 "附录8" "1fe96636d187aef2" [] (needs := ["咨询服务个人信息处理规则"]) (reason := "另指咨询信息处理")

-- 交互 · 另指交互信息处理
def paragraph_17944 : Clause :=
  clause 17944 "附录9" "26fc6a9a3b5ef56c" [] (needs := ["信息交互服务个人信息处理规则"]) (reason := "另指交互信息处理")

-- 车辆 · 另指车辆处理
def paragraph_17963 : Clause :=
  clause 17963 "附录10" "2f7562e8dbe12be8" [] (needs := ["车辆信息处理规则"]) (reason := "另指车辆处理")

-- 油耗 · 另指油耗处理
def paragraph_17977 : Clause :=
  clause 17977 "附录11" "ce810de67207c337" [] (needs := ["高德油耗个人信息处理规则"]) (reason := "另指油耗处理")

-- 通行 · 另指通行费处理
def paragraph_17995 : Clause :=
  clause 17995 "附录12" "cb059a089eec8c5a" [] (needs := ["通行费助手个人信息处理规则"]) (reason := "另指通行费处理")

-- 运动 · 另指运动处理
def paragraph_18014 : Clause :=
  clause 18014 "附录13" "231905a0ea9cc8ae" [] (needs := ["高德运动个人信息处理规则"]) (reason := "另指运动处理")

-- 足迹 · 另指记录足迹
def paragraph_18032 : Clause :=
  clause 18032 "附录14" "aee7db3b10ca1270" [] (needs := ["记录足迹个人信息处理规则"]) (reason := "另指记录足迹")

-- 账号 · 另指账号处理
def paragraph_18050 : Clause :=
  clause 18050 "附录15" "59e9f92e3eb46799" [] (needs := ["高德账号服务个人信息处理规则@AGH"]) (reason := "另指账号处理")

-- 顺风 · 另指顺风车信息处理
def paragraph_18070 : Clause :=
  clause 18070 "附录16" "2abc2ea431ab6b4f" [] (needs := ["顺风车信息服务平台个人信息处理规则"]) (reason := "另指顺风车信息处理")

-- 借钱 · 另指借钱信息处理
def paragraph_18094 : Clause :=
  clause 18094 "附录17" "b59989f34e8860a3" [] (needs := ["借钱技术服务个人信息处理规则"]) (reason := "另指借钱信息处理")

def agreement : Agreement where
  version := "alibaba-amap-privacy-cn-3e237054aaaf6c25"
  operator := "北京高德图强科技有限公司"
  clauses := [
    paragraph_89, paragraph_300, paragraph_624, paragraph_779,
    paragraph_932, paragraph_1176, paragraph_1306, paragraph_1503,
    paragraph_1669, paragraph_1714, paragraph_1873, paragraph_1995,
    paragraph_2047, paragraph_2231, paragraph_2344, paragraph_2434,
    paragraph_2544, paragraph_2697, paragraph_2994, paragraph_3148,
    paragraph_3613, paragraph_3739, paragraph_3838, paragraph_4203,
    paragraph_4570, paragraph_4658, paragraph_4740, paragraph_4900,
    paragraph_5046, paragraph_5208, paragraph_5322, paragraph_5474,
    paragraph_5962, paragraph_6208, paragraph_6297, paragraph_6338,
    paragraph_6584, paragraph_6780, paragraph_7217, paragraph_7330,
    paragraph_7353, paragraph_7479, paragraph_7599, paragraph_7675,
    paragraph_7736, paragraph_7881, paragraph_7985, paragraph_8141,
    paragraph_8157, paragraph_8296, paragraph_8408, paragraph_8528,
    paragraph_8642, paragraph_8661, paragraph_8714, paragraph_8765,
    paragraph_8861, paragraph_9041, paragraph_9134, paragraph_9296,
    paragraph_9445, paragraph_9591, paragraph_9686, paragraph_9797,
    paragraph_10257, paragraph_10327, paragraph_10422, paragraph_10602,
    paragraph_10777, paragraph_10807, paragraph_10906, paragraph_10941,
    paragraph_11120, paragraph_11143, paragraph_11182, paragraph_11285,
    paragraph_11401, paragraph_11457, paragraph_11551, paragraph_11635,
    paragraph_11677, paragraph_11714, paragraph_11782, paragraph_11804,
    paragraph_11859, paragraph_11937, paragraph_12021, paragraph_12098,
    paragraph_12213, paragraph_12326, paragraph_12387, paragraph_12429,
    paragraph_12453, paragraph_12484, paragraph_12512, paragraph_12547,
    paragraph_12576, paragraph_12654, paragraph_12762, paragraph_12798,
    paragraph_12842, paragraph_12890, paragraph_12924, paragraph_12955,
    paragraph_13021, paragraph_13028, paragraph_13199, paragraph_13228,
    paragraph_13259, paragraph_13276, paragraph_13432, paragraph_13550,
    paragraph_13637, paragraph_13758, paragraph_13839, paragraph_13997,
    paragraph_14116, paragraph_14139, paragraph_14167, paragraph_14187,
    paragraph_14203, paragraph_14218, paragraph_14246, paragraph_14291,
    paragraph_14371, paragraph_14385, paragraph_14397, paragraph_14412,
    paragraph_14460, paragraph_14713, paragraph_14834, paragraph_15107,
    paragraph_15224, paragraph_15322, paragraph_15403, paragraph_15509,
    paragraph_15564, paragraph_15641, paragraph_15688, paragraph_15765,
    paragraph_15807, paragraph_15879, paragraph_16000, paragraph_16018,
    paragraph_16066, paragraph_16113, paragraph_16137, paragraph_16161,
    paragraph_16182, paragraph_16224, paragraph_16245, paragraph_16448,
    paragraph_16504, paragraph_16577, paragraph_16655, paragraph_16744,
    paragraph_16764, paragraph_16797, paragraph_16876, paragraph_16955,
    paragraph_17040, paragraph_17110, paragraph_17191, paragraph_17220,
    paragraph_17294, paragraph_17313, paragraph_17334, paragraph_17358,
    paragraph_17378, paragraph_17624, paragraph_17706, paragraph_17749,
    paragraph_17798, paragraph_17818, paragraph_17839, paragraph_17860,
    paragraph_17881, paragraph_17895, paragraph_17910, paragraph_17927,
    paragraph_17944, paragraph_17963, paragraph_17977, paragraph_17995,
    paragraph_18014, paragraph_18032, paragraph_18050, paragraph_18070,
    paragraph_18094]

end Lean4Terms.Corporations.Alibaba.Amap.CN.Privacy.Effective20261105H3e237054
