import Lean4Terms.Domains.Terms.Agreement

namespace Lean4Terms.Corporations.Alibaba.AlibabaCom.CN.SellerPrivacy.Effective20251027Hd6888925

open Lean4Terms.Agreements

-- 版本 · 用户可经链接查看旧版
def paragraph_2382 : Clause :=
  clause 2382 "@2382" "cd855e2c57e48b92" [
    express .user .permission .provider [.«经链接查看旧版»]] (needs := ["往期版本"])

-- 提示 · 业务承载者迁移与适用地域
def paragraph_2397 : Clause :=
  clause 2397 "@2397" "955b70a45d55df9c" [] (reason := "业务承载者迁移与适用地域")

-- 迁移 · 平台对应的效果为阿里中国网络业务逐步移至杭州海外数字商业、杭州广告业务逐步移至杭州海外信息技术、替代后依本政策继续处理
def paragraph_2402 : Clause :=
  clause 2402 "1" "a4279e29fb4cc836" [
    express .provider .effect .user [.«阿里中国网络业务逐步移至杭州海外数字商业», .«杭州广告业务逐步移至杭州海外信息技术», .«替代后依本政策继续处理»]]

-- 范围 · 注册地中国大陆时，双方对应的效果为适用境内注册产品服务含网站客户端等
def paragraph_2635 : Clause :=
  clause 2635 "2" "d1670715958f72ab" [
    express .parties .effect .provider [.«适用境内注册产品服务含网站客户端等»] { required := [.«注册地中国大陆»] },
    express .parties .effect .provider [.«本政策不适用»]
      { required := [.«注册地大陆以外»] }]
    (needs := ["国际站海外隐私政策@ADXC"])

-- 说明 · 平台应依法参照行业实践提供安全保障
def paragraph_2854 : Clause :=
  clause 2854 "2@2854" "cbaf3e3b748999d0" [
    express .provider .duty .user [.«依法参照行业实践提供安全保障»],
    express .user .advice .provider [.«与使用及免费会员条款合读»]] (needs := ["国际站使用条款@AIC", "免费会员资格协议@AICF"])

-- 定位 · 双方对应的效果为企业间交易平台仅供企业
def paragraph_3112 : Clause :=
  clause 3112 "2@3112" "3ce7348aa5b05ee0" [
    express .parties .effect .provider [.«企业间交易平台仅供企业»],
    express .user .ban .provider [.«个人使用国际站»]]

-- 说明 · 用户被建议使用前细读理解尤其加粗标注并同意
def paragraph_3207 : Clause :=
  clause 3207 "2@3207" "a9eae29d980be725" [
    express .user .advice .provider [.«使用前细读理解尤其加粗标注并同意»],
    express .provider .effort .user [.«尽量简明解释»],
    express .user .permission .provider [.«经政策所列方式联系»]]

-- 同意 · 同意隐私政策时，用户对应的效果为知悉必要信息并授权收用
def paragraph_3350 : Clause :=
  clause 3350 "2@3350" "2ec04be9a93fed12" [
    express .user .effect .provider [.«知悉必要信息并授权收用»] { required := [.«同意隐私政策»] },
    express .parties .effect .provider [.«非单独同意扩展功能和非必要处理»] { required := [.«同意隐私政策»] },
    express .provider .duty .user [.«依实际使用单独征求同意»]
      { alternatives := [.«开启额外功能», .«处理非必要信息», .«处理敏感信息»] }]

-- 范围 · 注册地中国大陆时，双方对应的效果为覆盖网站客户端及未来形态产品服务
def paragraph_3680 : Clause :=
  clause 3680 "@3680" "369842c9ff72813c" [
    express .parties .effect .provider [.«覆盖网站客户端及未来形态产品服务»] { required := [.«注册地中国大陆»] },
    express .parties .effect .provider [.«单独服务另适用相应政策»] { required := [.«另有独立政策»] }]

-- 排除 · 注册地大陆以外时，双方对应的效果为本政策不适用
def paragraph_3860 : Clause :=
  clause 3860 "@3860" "984ded8576fb48da" [
    express .parties .effect .provider [.«本政策不适用»]
      { required := [.«注册地大陆以外»] }]
    (needs := ["国际站海外隐私政策@ADXC"])

-- 他方 · 双方对应的效果为第三方服务或向其提供信息另适用其规则
def paragraph_3955 : Clause :=
  clause 3955 "@3955" "400ce85047a1ed12" [
    express .parties .effect .provider [.«第三方服务或向其提供信息另适用其规则»]]

-- 分类 · 收用信息区分基本与扩展两类
def paragraph_4052 : Clause :=
  clause 4052 "@4052" "397fa3f02fbd3f22" [] (reason := "收用信息区分基本与扩展两类")

-- 必要 · 使用基本功能时，用户应授权收用必要信息
def paragraph_4095 : Clause :=
  clause 4095 "1@4095" "453d2e63325b04ed" [
    express .user .duty .provider [.«授权收用必要信息»] { required := [.«使用基本功能»] },
    express .user .effect .provider [.«无法正常使用产品»] { required := [.«拒绝提供必要信息»] }] (sources := [4052])

-- 范围 · 双方对应的效果为基本业务含购物电商功能
def paragraph_4171 : Clause :=
  clause 4171 "1@4171" "c782a8a86cff3874" [
    express .parties .effect .provider [.«基本业务含购物电商功能»]]

-- 可选 · 用户可单独选择是否同意扩展收用
def paragraph_4207 : Clause :=
  clause 4207 "2@4207" "42c99ba3cf5c25e3" [
    express .user .permission .provider [.«单独选择是否同意扩展收用»],
    express .user .effect .provider [.«无法正常使用或实现扩展但基本功能不受影响»]
      { required := [.«拒绝扩展信息»] }] (sources := [4052])

-- 差异 · 双方对应的效果为基本扩展及信息类型范围以具体功能为准
def paragraph_4314 : Clause :=
  clause 4314 "2@4314" "e8f1f25f504e98c9" [
    express .parties .effect .provider [.«基本扩展及信息类型范围以具体功能为准»]]

-- 场景 · 以下分别列示基本业务功能所需信息
def paragraph_4438 : Clause :=
  clause 4438 "2@4438" "95c344cd3452f3d8" [] (reason := "以下分别列示基本业务功能所需信息")

-- 注册 · 开户时，用户应提供姓名公司名称地址境内手机邮箱设置确认密码
def paragraph_4497 : Clause :=
  clause 4497 "@4497" "08bc2849ef148e68" [
    express .user .duty .provider [.«提供姓名公司名称地址境内手机邮箱设置确认密码»] { required := [.«开户»] },
    express .provider .effect .user [.«手机用于注册登录绑定找回验证码及指定业务通知»],
    express .provider .permission .user [.«经手机号营销推广通知业务沟通»]]

-- 补充 · 完成注册时，用户可网页账户中心店铺或阿里卖家国际站客户端填改商户个人资料
def paragraph_4686 : Clause :=
  clause 4686 "@4686" "3d4407d0d9d9d1ff" [
    express .user .permission .provider [.«网页账户中心店铺或阿里卖家国际站客户端填改商户个人资料»] { required := [.«完成注册»] }]

-- 企业 · 双方对应的效果为包含企业分类地址注册员工法人网址业务采购等
def paragraph_4836 : Clause :=
  clause 4836 "1(1)" "d96c6b44354e0f29" [
    express .parties .effect .provider [.«包含企业分类地址注册员工法人网址业务采购等»]] (sources := [4686])

-- 个人 · 双方对应的效果为另含照片性别职位、未提供不影响首页资讯浏览
def paragraph_4907 : Clause :=
  clause 4907 "1(2)" "48b9678134c97dd9" [
    express .parties .effect .provider [.«另含照片性别职位», .«未提供不影响首页资讯浏览»],
    express .provider .effect .user [.«所供公司信息支持针对性推介»]] (sources := [4686])

-- 等级 · 平台对应的效果为依使用和等级规则定级
def paragraph_5002 : Clause :=
  clause 5002 "@5002" "7d8b639a095e7a62" [
    express .provider .effect .user [.«依使用和等级规则定级»],
    express .provider .duty .user [.«提供相应基本权益»] { required := [.«已定等级»] }]

-- 会员 · 用户对应的效果为补充执照经营场地证明照片等有助匹配服务以页面为准
def paragraph_5071 : Clause :=
  clause 5071 "@5071" "572209ea6fe9717e" [
    express .user .effect .provider [.«补充执照经营场地证明照片等有助匹配服务以页面为准»]]

-- 开户 · 拟开店铺资金账户时，组织应满足支付方识客反洗钱等法定要求并网页提供开户资料
def paragraph_5173 : Clause :=
  clause 5173 "@5173" "8b278141fa10627b" [
    express .organization .duty .provider [.«满足支付方识客反洗钱等法定要求并网页提供开户资料»]
      { required := [.«拟开店铺资金账户»] },
    express .provider .effect .user [.«共享开户信息供支付方法定义务及风控»] { required := [.«拟开店铺资金账户»] }]

-- 信息 · 双方对应的效果为含企业法人运营联系及法人权益人证件影像住址生日国籍持股百分之二十五以上财富来源
def paragraph_5288 : Clause :=
  clause 5288 "@5288" "e608f8fd60be37a9" [
    express .parties .effect .provider [.«含企业法人运营联系及法人权益人证件影像住址生日国籍持股百分之二十五以上财富来源»]] (sources := [5173])

-- 登录 · 单独同意时，平台可能从第三方取头像昵称等账户信息绑定直接登录
def paragraph_5409 : Clause :=
  clause 5409 "@5409" "f5928b62850dfe3e" [
    express .provider .possibility .user [.«从第三方取头像昵称等账户信息绑定直接登录»] { required := [.«单独同意»] },
    express .provider .duty .user [.«按单独同意范围使用»] { required := [.«第三方登录»] }]

-- 实名 · 使用指定功能时，平台对应的效果为为监管安全反欺诈收集身份验证信息
def paragraph_5530 : Clause :=
  clause 5530 "@5530" "763b5614d5bb7d3f" [
    express .provider .effect .user [.«为监管安全反欺诈收集身份验证信息»] { required := [.«使用指定功能»] },
    express .user .possibility .provider [.«需提交姓名证件号或面部信息»] { required := [.«实名认证»] },
    express .provider .possibility .user [.«自动推荐先前基本身份信息»] { required := [.«实名认证»] }]

-- 推荐 · 境内卖家且国际站网页或国际站客户端时，平台对应的效果为收用浏览搜索设备日志推荐内容
def paragraph_5730 : Clause :=
  clause 5730 "1@5730" "90c439eb6d98ce04" [
    express .provider .effect .user [.«收用浏览搜索设备日志推荐内容»] { required := [.«境内卖家», .«国际站网页或国际站客户端»] },
    express .user .permission .provider [.«经国际站客户端隐私偏好管理推荐»] { required := [.«境内卖家»] },
    express .provider .ban .user [.«使用个人信息个性化推送»] { required := [.«阿里卖家客户端»] }]

-- 商品 · 使用服务时，平台对应的效果为收集展示在售产品及国际站交易记录
def paragraph_5991 : Clause :=
  clause 5991 "2@5991" "4224b49960ff2b3a" [
    express .provider .effect .user [.«收集展示在售产品及国际站交易记录»] { required := [.«使用服务»] }]

-- 物流 · 使用物流服务时，平台对应的效果为收集行业主要销售国提供线路推荐更新优惠
def paragraph_6057 : Clause :=
  clause 6057 "3" "4862720f414515f1" [
    express .provider .effect .user [.«收集行业主要销售国提供线路推荐更新优惠»] { required := [.«使用物流服务»] },
    express .user .permission .provider [.«通过邮件或网页订阅中心退订»]]

-- 订单 · 买方下单时，平台对应的效果为生成订单载明标的编号时间优惠金额备注及商家联系等
def paragraph_6237 : Clause :=
  clause 6237 "@6237" "f34905db6c2d7605" [
    express .provider .effect .user [.«生成订单载明标的编号时间优惠金额备注及商家联系等»] { required := [.«买方下单»] },
    express .provider .effect .user [.«收订单用于交易安全查询售后对账必要税报及明示其他目的»]]

-- 管理 · 平台对应的效果为收订单信息用于展示管理
def paragraph_6453 : Clause :=
  clause 6453 "@6453" "4e71536ddedd04e5" [
    express .provider .effect .user [.«收订单信息用于展示管理»]]

-- 配送 · 完成交付时，平台可能收用传递发收件人名称联系方式地址等必要配送信息
def paragraph_6526 : Clause :=
  clause 6526 "@6526" "1cf49ef2adcde833" [
    express .provider .possibility .user [.«收用传递发收件人名称联系方式地址等必要配送信息»] { required := [.«完成交付»] },
    express .provider .permission .user [.«收存传递必要配送信息给物流商实际承运人等»] { required := [.«完成交付»] },
    express .provider .permission .user [.«从物流方获取进度用于确认交付售后争议»]]

-- 金融 · 用户可经系统向第三方机构申请金融服务
def paragraph_6780 : Clause :=
  clause 6780 "@6780" "198c0de5f5648c12" [
    express .user .permission .provider [.«经系统向第三方机构申请金融服务»],
    express .provider .effect .user [.«收集基本身份订单及界面列明信息含按类别可能需银行账号卡号支付宝等»]
      { required := [.«申请金融服务»] },
    express .provider .permission .user [.«向实际服务机构提供»] { required := [.«申请金融服务», .«已取得同意»] }]

-- 客服 · 联系平台或申请售中售后或争议处理时，用户应提供必要个人信息验证身份
def paragraph_7021 : Clause :=
  clause 7021 "@7021" "9d2639bde32e90b7" [
    express .user .duty .provider [.«提供必要个人信息验证身份»] { alternatives := [.«联系平台», .«申请售中售后或争议处理»] }]

-- 记录 · 为客服处理联络记录时，平台可能保存沟通通话联系账户订单及所供证据
def paragraph_7109 : Clause :=
  clause 7109 "@7109" "e6e48be95415ed3f" [
    express .provider .possibility .user [.«保存沟通通话联系账户订单及所供证据»] { required := [.«为客服处理联络记录»] }]

-- 其他 · 提供改进服务合理需要时，平台可能使用基本身份订单客服及问卷信息
def paragraph_7220 : Clause :=
  clause 7220 "@7220" "9aec4ed3352f979e" [
    express .provider .possibility .user [.«使用基本身份订单客服及问卷信息»] { required := [.«提供改进服务合理需要»] }]

-- 智服 · 平台对应的效果为使用深度学习问答语音服务且据记录改进
def paragraph_7308 : Clause :=
  clause 7308 "@7308" "bfddc79100926410" [
    express .provider .effect .user [.«使用深度学习问答语音服务且据记录改进»],
    express .provider .effect .user [.«用沟通记录训练智能客服»] { required := [.«已去标识化», .«无法识别用户»] },
    express .provider .duty .user [.«显著提示»] { required := [.«使用智能客服»] }]

-- 发布 · 商家发布信息时，平台对应的效果为收头像昵称文字图片视频链接评论并按功能请求剪贴板相机相册麦克风或位置权限
def paragraph_7469 : Clause :=
  clause 7469 "1@7469" "0000c5e6db3343e2" [
    express .provider .effect .user [.«收头像昵称文字图片视频链接评论并按功能请求剪贴板相机相册麦克风或位置权限»]
      { required := [.«商家发布信息»] },
    express .parties .effect .provider [.«权限对应功能不可用但不影响文字发布»]
      { alternatives := [.«拒绝权限», .«取消权限»] }]

-- 提醒 · 用户被建议谨慎决定是否共享公开本人或他人敏感等信息
def paragraph_7645 : Clause :=
  clause 7645 "1@7645" "6ce4dd0181a897d3" [
    express .user .advice .provider [.«谨慎决定是否共享公开本人或他人敏感等信息»]]

-- 通知 · 平台可能经联系信息发送服务身份安全调研通知、短信电话展示弹窗推送业务商业信息
def paragraph_7754 : Clause :=
  clause 7754 "@7754" "dfa0b017a8467e84" [
    express .provider .possibility .user [.«经联系信息发送服务身份安全调研通知», .«短信电话展示弹窗推送业务商业信息»],
    express .user .permission .provider [.«通过短信电邮或客服退订关闭»] { required := [.«不愿接收商业信息»] },
    express .user .permission .provider [.«弹窗跳过等关闭»]]

-- 消息 · 平台对应的效果为两客户端消息推送交易物流优惠互动服务等
def paragraph_8008 : Clause :=
  clause 8008 "@8008" "2f590245f0415282" [
    express .provider .effect .user [.«两客户端消息推送交易物流优惠互动服务等»],
    express .user .permission .provider [.«设备通知或客户端消息设置开关»]]

-- 活动 · 参与营销活动时，平台可能收用昵称头像联系发货订单浏览等级用于报名抽奖兑奖
def paragraph_8171 : Clause :=
  clause 8171 "@8171" "15f72a52b2f235a9" [
    express .provider .possibility .user [.«收用昵称头像联系发货订单浏览等级用于报名抽奖兑奖»] { required := [.«参与营销活动»] },
    express .provider .duty .user [.«另行告知范围并征得同意»] { required := [.«参与营销活动»] }]

-- 联办 · 联合举办活动且已取得同意时，平台对应的效果为共享必要信息或绑定或多端同步账号进度
def paragraph_8281 : Clause :=
  clause 8281 "@8281" "49b78e5da2e4d0bc" [
    express .provider .effect .user [.«共享必要信息或绑定或多端同步账号进度»] { required := [.«联合举办活动», .«已取得同意»] }]

-- 研发 · 平台可能用活动昵称头像联系发货订单浏览等级资料研发改进统计分析加工
def paragraph_8409 : Clause :=
  clause 8409 "@8409" "29068f4e3ee26285" [
    express .provider .possibility .user [.«用活动昵称头像联系发货订单浏览等级资料研发改进统计分析加工»],
    express .provider .possibility .user [.«用于其他目的»] { required := [.«同意其他用途»] }]

-- 直播 · 境内卖家且阿里卖家客户端且准备直播时，平台对应的效果为收主播身份或人脸实名
def paragraph_8505 : Clause :=
  clause 8505 "@8505" "e8cbaae8cf938592" [
    express .provider .effect .user [.«收主播身份或人脸实名»] { required := [.«境内卖家», .«阿里卖家客户端», .«准备直播»] },
    express .provider .effect .user [.«公开展示昵称评论点赞»] { required := [.«境内卖家», .«阿里卖家客户端», .«直播互动»] }]

-- 即时 · 双方对应的效果为与买家即时通信由钉钉两公司提供
def paragraph_8638 : Clause :=
  clause 8638 "@8638" "13762aa90717d640" [
    express .parties .effect .provider [.«与买家即时通信由钉钉两公司提供»],
    express .provider .permission .user [.«从钉钉收集聊天副本»] { required := [.«与买家即时通信»] },
    express .provider .ban .user [.«处理聊天信息»]
      { excluded := [.«安全风控合规管控», .«法规或国际站规则要求», .«司法协查», .«投诉处理», .«数据统计», .«提供服务», .«分析改进»] }]

-- 音视频 · 双方对应的效果为与买家音视频由阿里云独立收集处理
def paragraph_8789 : Clause :=
  clause 8789 "@8789" "20e6f2b559bd015f" [
    express .parties .effect .provider [.«与买家音视频由阿里云独立收集处理»],
    express .provider .ban .user [.«从阿里云获取用户信息»] { required := [.«与买家音视频通信»] }]

-- 安全 · 平台对应的效果为收设备标识及服务日志供身份验证风险识别防范
def paragraph_8865 : Clause :=
  clause 8865 "@8865" "1379de4f91eba4a4" [
    express .provider .effect .user [.«收设备标识及服务日志供身份验证风险识别防范»],
    express .provider .possibility .user [.«整合会员订单设备日志及伙伴经授权或依法共享信息»],
    express .provider .duty .user [.«依法记录审计分析处置»] { required := [.«安全必要»] }]

-- 权限 · 附加服务时，平台可能经系统权限收用个人信息
def paragraph_9180 : Clause :=
  clause 9180 "@9180" "d4dd202233e31de4" [
    express .provider .possibility .user [.«经系统权限收用个人信息»] { required := [.«附加服务»] },
    express .parties .effect .provider [.«基本功能不受影响»] { required := [.«拒绝开启相关权限»] },
    express .user .possibility .provider [.«扩展不可用或效果受影响»] { required := [.«拒绝开启相关权限»] }]

-- 系统 · 用户可从设备设置或两客户端系统权限管理随时查看开关
def paragraph_9319 : Clause :=
  clause 9319 "@9319" "30d12ed967d04468" [
    express .user .permission .provider [.«从设备设置或两客户端系统权限管理随时查看开关»]]

-- 关闭 · 开启权限时，用户对应的效果为授权对应收用
def paragraph_9429 : Clause :=
  clause 9429 "@9429" "c17b2b01ebb2d99e" [
    express .user .effect .provider [.«授权对应收用»] { required := [.«开启权限»] },
    express .user .effect .provider [.«取消对应授权»] { required := [.«关闭权限»] },
    express .provider .ban .user [.«继续基于该权限收用»] { required := [.«关闭权限»] },
    express .parties .effect .provider [.«对应服务无法继续且既往收用不受影响»] { required := [.«关闭权限»] }]

-- 说明 · 用户可查阅权限申请使用说明
def paragraph_9568 : Clause :=
  clause 9568 "@9568" "b814eeb46d99a6ec" [
    express .user .permission .provider [.«查阅权限申请使用说明»]] (needs := ["应用权限说明"])

-- 技术 · 平台可能用Cookie与标识收存访问信息保障安全效率排错免重填
def paragraph_9608 : Clause :=
  clause 9608 "@9608" "4538356987bf71d8" [
    express .provider .possibility .user [.«用Cookie与标识收存访问信息保障安全效率排错免重填»],
    express .provider .ban .user [.«用于未列目的»]]

-- 营销 · 平台可能用Cookie推荐及优化广告选择
def paragraph_9848 : Clause :=
  clause 9848 "@9848" "37a235dce745cb26" [
    express .provider .possibility .user [.«用Cookie推荐及优化广告选择»],
    express .user .permission .provider [.«清理或调整拒绝Cookie»],
    express .user .possibility .provider [.«依赖功能不可用»] { required := [.«调整Cookie»] }]

-- 追踪 · 平台对应的效果为用信标像素获悉开启
def paragraph_9993 : Clause :=
  clause 9993 "@9993" "8456cecd5c39490a" [
    express .provider .effect .user [.«用信标像素获悉开启»],
    express .provider .effect .user [.«追踪邮件链接点击改善服务»] { required := [.«点击邮件链接»] },
    express .user .permission .provider [.«随时退订邮件»]]

-- 他人 · 提供他人信息时，用户应事先获得合法授权
def paragraph_10226 : Clause :=
  clause 10226 "1@10226" "2cbcef23b24752a6" [
    express .user .duty .provider [.«事先获得合法授权»] { required := [.«提供他人信息»] }]

-- 变更 · 未列明的其他用途或变更原目的时，平台应事先获得同意
def paragraph_10284 : Clause :=
  clause 10284 "2@10284" "a9dc57cadd15fecb" [
    express .provider .duty .user [.«事先获得同意»] { alternatives := [.«未列明的其他用途», .«变更原目的»] }]

-- 例外 · 下列收用不要求同意
def paragraph_10341 : Clause :=
  clause 10341 "3@10341" "911623deea7017e0" [] (reason := "下列收用不要求同意")

-- 合同 · 个人合同订立履行必要或合法劳动制度集体合同人力管理必要时，平台无须征得同意
def paragraph_10378 : Clause :=
  clause 10378 "1)" "8266488875683408" [
    express .provider .noDuty .user [.«征得同意»]
      { alternatives := [.«个人合同订立履行必要», .«合法劳动制度集体合同人力管理必要»] }] (sources := [10341])

-- 法定 · 履行法定职责义务必要时，平台无须征得同意
def paragraph_10441 : Clause :=
  clause 10441 "2)" "d83e9ad6874b522a" [
    express .provider .noDuty .user [.«征得同意»] { required := [.«履行法定职责义务必要»] }] (sources := [10341])

-- 紧急 · 突发公共卫生必要或紧急保护生命健康财产必要时，平台无须征得同意
def paragraph_10462 : Clause :=
  clause 10462 "3)" "ecf7a0d3915f01e0" [
    express .provider .noDuty .user [.«征得同意»]
      { alternatives := [.«突发公共卫生必要», .«紧急保护生命健康财产必要»] }] (sources := [10341])

-- 公开 · 合理范围依法处理自行或合法公开信息时，平台无须征得同意
def paragraph_10505 : Clause :=
  clause 10505 "4)" "6b446a31a1a3d8e4" [
    express .provider .noDuty .user [.«征得同意»]
      { required := [.«合理范围依法处理自行或合法公开信息»] }] (sources := [10341])
    (needs := ["个人信息保护法"])

-- 其他 · 法律行政法规其他情形时，平台无须征得同意
def paragraph_10553 : Clause :=
  clause 10553 "5)" "27cbc78cba8507d2" [
    express .provider .noDuty .user [.«征得同意»] { required := [.«法律行政法规其他情形»] }] (sources := [10341])

-- 共享 · 排除法定情形共享或明确同意共享或合同订立履行必要共享时，平台不得向服务提供者以外共享个人信息
def paragraph_10599 : Clause :=
  clause 10599 "@10599" "8980a2d50a75ba88" [
    express .provider .ban .user [.«向服务提供者以外共享个人信息»]
      { excluded := [.«法定情形共享», .«明确同意共享», .«合同订立履行必要共享»] }]

-- 法定 · 法律诉讼争议解决必要或行政司法机关依法要求时，平台可能依法共享
def paragraph_10645 : Clause :=
  clause 10645 "1@10645" "b16917a11e2c05e3" [
    express .provider .possibility .user [.«依法共享»]
      { alternatives := [.«法律诉讼争议解决必要», .«行政司法机关依法要求»] }] (sources := [10599])

-- 同意 · 以下共享在明确同意情形中列出
def paragraph_10709 : Clause :=
  clause 10709 "2@10709" "ed92087c1b18ee06" [] (sources := [10599]) (reason := "以下共享在明确同意情形中列出")

-- 关联 · 服务提供商修饰语原文为制定
def paragraph_10726 : Clause :=
  clause 10726 "2(1)" "a82cb1bbfec9ac7c" [
    express .provider .possibility .user [.«与关联方及其制定的提供者共享必要信息»]
      { required := [.«明确同意共享»],
        alternatives := [.«关联账户共同服务», .«基于中国卖家会员账户提供服务», .«识别异常», .«保护各方人身财产»] },
    express .provider .ban .user [.«超必要或政策目的共享»],
    express .provider .duty .user [.«再征授权同意»]
      { alternatives := [.«共享敏感信息», .«关联公司变更处理目的»] }] (sources := [10709])

-- 单独 · 单独同意共享时，平台对应的效果为与其他方共享含海外展示及履约必要信息向海外买家
def paragraph_10935 : Clause :=
  clause 10935 "2(2)" "8b59f3fe3c3732c1" [
    express .provider .effect .user [.«与其他方共享含海外展示及履约必要信息向海外买家»]
      { required := [.«单独同意共享»] }] (sources := [10709])

-- 合同 · 合同订立履行必要且经平台销售且依用户选择时，平台对应的效果为按选择向服务方共享交易订单必要信息用于交易付款金融配送售后
def paragraph_11006 : Clause :=
  clause 11006 "3@11006" "c040d55e6bb69f83" [
    express .provider .effect .user [.«按选择向服务方共享交易订单必要信息用于交易付款金融配送售后»]
      { required := [.«合同订立履行必要», .«经平台销售», .«依用户选择»] }] (sources := [10599])

-- 聚合 · 平台可能向第三方提供不可识别的聚合匿名非个人数据
def paragraph_11122 : Clause :=
  clause 11122 "4" "048188a7bc83f96c" [
    express .provider .possibility .user [.«向第三方提供不可识别的聚合匿名非个人数据»]]

-- 清单 · 用户可查看数据共享说明
def paragraph_11173 : Clause :=
  clause 11173 "4@11173" "1855bcea3a416645" [
    express .user .permission .provider [.«查看数据共享说明»]] (needs := ["数据共享说明"])

-- 提醒 · 自愿分享本人或他人个人或敏感信息时，用户被建议谨慎决定
def paragraph_11200 : Clause :=
  clause 11200 "4@11200" "8ecffa6970fc4a5f" [
    express .user .advice .provider [.«谨慎决定»]
      { required := [.«自愿分享本人或他人个人或敏感信息»] }] (sources := [10599])

-- 委托 · 政策声明合法正当必要特定明确目的时，平台可能委托授权伙伴处理以代履职
def paragraph_11274 : Clause :=
  clause 11274 "@11274" "07c955cef3a57d59" [
    express .provider .possibility .user [.«委托授权伙伴处理以代履职»] { required := [.«政策声明合法正当必要特定明确目的»] },
    express .provider .duty .user [.«协议限制不得超委托范围使用»] { required := [.«委托处理»] },
    express .external .ban .user [.«超职责必要范围接触»] { required := [.«委托处理»] },
    express .external .duty .user [.«单独征求同意»] { required := [.«拟超委托用途»] }]

-- 伙伴 · 当前委托类型
def paragraph_11451 : Clause :=
  clause 11451 "@11451" "d998e41afb8ba2c9" [] (sources := [11274]) (reason := "当前委托类型")

-- 广告 · 采用行业安全技术时，平台对应的效果为委托处理投放覆盖有效性信息
def paragraph_11473 : Clause :=
  clause 11473 "1@11473" "1b3b68436ff2873f" [
    express .provider .effect .user [.«委托处理投放覆盖有效性信息»]
      { required := [.«采用行业安全技术»] }] (sources := [11451])

-- 支持 · 平台对应的效果为委托处理供基础设施分析客服支付研究调查
def paragraph_11541 : Clause :=
  clause 11541 "2@11541" "37610eeab5fc776c" [
    express .provider .effect .user [.«委托处理供基础设施分析客服支付研究调查»]] (sources := [11451])

-- 付款 · 平台对应的效果为委托付款商处理结算或卖家提款信息
def paragraph_11662 : Clause :=
  clause 11662 "1)@11662" "3b6b03af9178a5b5" [
    express .provider .effect .user [.«委托付款商处理结算或卖家提款信息»]] (sources := [11541])

-- 风险 · 平台对应的效果为委托信用评估判断是否允许提款
def paragraph_11703 : Clause :=
  clause 11703 "2)@11703" "cdf8201b124b6ec9" [
    express .provider .effect .user [.«委托信用评估判断是否允许提款»]] (sources := [11541])

-- 交付 · 平台对应的效果为委托物流配送履约
def paragraph_11739 : Clause :=
  clause 11739 "3)@11739" "6631c2241919dd56" [
    express .provider .effect .user [.«委托物流配送履约»]] (sources := [11541])

-- 清关 · 平台对应的效果为委托海关代理清关
def paragraph_11768 : Clause :=
  clause 11768 "4)@11768" "6b4e77d6c84ccd09" [
    express .provider .effect .user [.«委托海关代理清关»]] (sources := [11541])

-- 存储 · 平台对应的效果为委托云计算商提供存储
def paragraph_11785 : Clause :=
  clause 11785 "5)@11785" "17c0c289775a31bc" [
    express .provider .effect .user [.«委托云计算商提供存储»]] (sources := [11541])

-- 售后 · 平台对应的效果为委托客服商处理售后
def paragraph_11806 : Clause :=
  clause 11806 "6)" "71295fb06178b391" [
    express .provider .effect .user [.«委托客服商处理售后»]] (sources := [11541])

-- 风控 · 平台对应的效果为委托评估账户安全及交易风险
def paragraph_11825 : Clause :=
  clause 11825 "7)" "e0856dc358950b1a" [
    express .provider .effect .user [.«委托评估账户安全及交易风险»]] (sources := [11541])

-- 金融 · 平台对应的效果为委托金融机构或技术支持方处理
def paragraph_11851 : Clause :=
  clause 11851 "8)" "fd5207819334173b" [
    express .provider .effect .user [.«委托金融机构或技术支持方处理»]] (sources := [11541])

-- 报价 · 平台对应的效果为委托伙伴提供折扣报价等
def paragraph_11880 : Clause :=
  clause 11880 "9)" "000929445fad9628" [
    express .provider .effect .user [.«委托伙伴提供折扣报价等»]] (sources := [11541])

-- 评价 · 用户选择参与审查评级时，平台对应的效果为委托第三方审查评级客服
def paragraph_11917 : Clause :=
  clause 11917 "10)" "915186c64f38e4df" [
    express .provider .effect .user [.«委托第三方审查评级客服»]
      { required := [.«用户选择参与审查评级»] }] (sources := [11541])

-- 伙伴 · 平台对应的效果为嵌入伙伴程序保障运行实现功能
def paragraph_11976 : Clause :=
  clause 11976 "10)@11976" "408b6cb77174253b" [
    express .provider .effect .user [.«嵌入伙伴程序保障运行实现功能»],
    express .provider .duty .user [.«严格检测接口工具包约定保护措施及按政策处理»] { excluded := [.«伙伴单独取得同意»] }]

-- 清单 · 用户可查看SDK详情
def paragraph_12163 : Clause :=
  clause 12163 "10)@12163" "fe64a6f69542e6ce" [
    express .user .permission .provider [.«查看SDK详情»]] (needs := ["接入SDK清单"])

-- 转移 · 合并分立解散破产需转移时，平台应告知接收方名称联系
def paragraph_12189 : Clause :=
  clause 12189 "@12189" "d6751f5bcdd06116" [
    express .provider .duty .user [.«告知接收方名称联系»] { required := [.«合并分立解散破产需转移»] },
    express .external .duty .user [.«继续履行政策法定义务»] { required := [.«接收转移»] },
    express .external .duty .user [.«重新取得同意»] { required := [.«接收后更改目的或方式»] }]

-- 公开 · 排除主动选择及另行同意或强制披露要求或认定违法或认定严重违约或保护用户公众人身财产时，平台不得无关第三方披露或公开
def paragraph_12299 : Clause :=
  clause 12299 "@12299" "929aa20f0a087e23" [
    express .provider .ban .user [.«无关第三方披露或公开»]
      { excluded := [.«主动选择及另行同意», .«强制披露要求», .«认定违法», .«认定严重违约», .«保护用户公众人身财产»] }]

-- 主动 · 主动选择及另行同意时，平台可能公开披露
def paragraph_12363 : Clause :=
  clause 12363 "1@12363" "c4a409936ad1d64e" [
    express .provider .possibility .user [.«公开披露»]
      { required := [.«主动选择及另行同意»] }] (sources := [12299])

-- 强制 · 法规或强制执法司法要求必须提供时，平台可能按要求类型方式公开
def paragraph_12403 : Clause :=
  clause 12403 "2@12403" "8b45a1ec28b0205f" [
    express .provider .possibility .user [.«按要求类型方式公开»]
      { required := [.«法规或强制执法司法要求必须提供»] }] (sources := [12299])

-- 安全 · 认定违法或认定严重违约或保护用户公众人身财产时，平台可能披露信息含违规及措施
def paragraph_12478 : Clause :=
  clause 12478 "3@12478" "fd6c4761914993d5" [
    express .provider .possibility .user [.«披露信息含违规及措施»]
      { alternatives := [.«认定违法», .«认定严重违约», .«保护用户公众人身财产»] }] (sources := [12299])

-- 权利 · 符合法律要求时，平台应响应信息管理请求
def paragraph_12600 : Clause :=
  clause 12600 "@12600" "6fb448475d733323" [
    express .provider .duty .user [.«响应信息管理请求»] { required := [.«符合法律要求»] }]

-- 查阅 · 用户可查阅更正补充信息
def paragraph_12655 : Clause :=
  clause 12655 "@12655" "7c0c72f94745719e" [
    express .user .permission .provider [.«查阅更正补充信息»]]

-- 查阅 · 已同意收集时，用户可网页账户中心或两客户端资料页查阅
def paragraph_12678 : Clause :=
  clause 12678 "1@12678" "7544286511ce8537" [
    express .user .permission .provider [.«网页账户中心或两客户端资料页查阅»]
      { required := [.«已同意收集»] }] (sources := [12655])

-- 更正 · 已同意收集时，用户可网页账户中心或两客户端资料页更正补充
def paragraph_12781 : Clause :=
  clause 12781 "2@12781" "80fe11e00e02fe1a" [
    express .user .permission .provider [.«网页账户中心或两客户端资料页更正补充»]
      { required := [.«已同意收集»] }] (sources := [12655])

-- 联系 · 不能经上列路径访问时，用户可随时经保护邮箱联系
def paragraph_12887 : Clause :=
  clause 12887 "2@12887" "9ea1b48ebc6d3874" [
    express .user .permission .provider [.«随时经保护邮箱联系»] { required := [.«不能经上列路径访问»] },
    express .provider .duty .user [.«十五天内完成身份核验和处理响应»] { required := [.«不能经上列路径访问», .«经保护邮箱联系»] }]

-- 其他 · 使用中产生其他个人信息时，平台应依本节第七项提供
def paragraph_12979 : Clause :=
  clause 12979 "2@12979" "85d5753d800ef641" [
    express .provider .duty .user [.«依本节第七项提供»] { required := [.«使用中产生其他个人信息»] }]

-- 复制 · 下列渠道可复制
def paragraph_13044 : Clause :=
  clause 13044 "@13044" "52fd8ba5e4739237" [] (reason := "下列渠道可复制")

-- 自助 · 用户可网页账户中心或两客户端查询复制
def paragraph_13061 : Clause :=
  clause 13061 "1@13061" "d4bb5ed418c1cfca" [
    express .user .permission .provider [.«网页账户中心或两客户端查询复制»]] (sources := [13044])

-- 申请 · 用户可联系保护邮箱申请复制用户信息
def paragraph_13153 : Clause :=
  clause 13153 "2@13153" "99addf9006f1c089" [
    express .user .permission .provider [.«联系保护邮箱申请复制用户信息»]] (sources := [13044])

-- 删除 · 用户可通过网页账户中心删部分、申请注销删除全部信息
def paragraph_13225 : Clause :=
  clause 13225 "@13225" "65544030892ed5bd" [
    express .user .permission .provider [.«通过网页账户中心删部分», .«申请注销删除全部信息»]]

-- 请求 · 以下分别可向客服或保护邮箱请求删除
def paragraph_13281 : Clause :=
  clause 13281 "@13281" "37ee8e8f1dd43b33" [] (reason := "以下分别可向客服或保护邮箱请求删除")

-- 违法 · 平台处理违法时，用户可向客服或保护邮箱请求删除信息
def paragraph_13346 : Clause :=
  clause 13346 "1@13346" "d30a1e877c437797" [
    express .user .permission .provider [.«向客服或保护邮箱请求删除信息»]
      { required := [.«平台处理违法»] }] (sources := [13281])

-- 同意 · 收集使用，排除明确同意收用时，用户可向客服或保护邮箱请求删除信息
def paragraph_13369 : Clause :=
  clause 13369 "2@13369" "288d953b5ee871ce" [
    express .user .permission .provider [.«向客服或保护邮箱请求删除信息»]
      { required := [.«收集使用»],
        excluded := [.«明确同意收用»] }] (sources := [13281])

-- 违约 · 处理严重违约时，用户可向客服或保护邮箱请求删除信息
def paragraph_13399 : Clause :=
  clause 13399 "3@13399" "5aa5fdec493ab172" [
    express .user .permission .provider [.«向客服或保护邮箱请求删除信息»]
      { required := [.«处理严重违约»] }] (sources := [13281])

-- 目的 · 目的实现或目的无法实现或不再必要时，用户可向客服或保护邮箱请求删除信息
def paragraph_13426 : Clause :=
  clause 13426 "4@13426" "1e6d64780b33c99f" [
    express .user .permission .provider [.«向客服或保护邮箱请求删除信息»]
      { alternatives := [.«目的实现», .«目的无法实现», .«不再必要»] }] (sources := [13281])

-- 期限 · 停止提供产品服务或保存期限届满时，用户可向客服或保护邮箱请求删除信息
def paragraph_13460 : Clause :=
  clause 13460 "5" "35985d9700ac5ce5" [
    express .user .permission .provider [.«向客服或保护邮箱请求删除信息»]
      { alternatives := [.«停止提供产品服务», .«保存期限届满»] }] (sources := [13281])

-- 核实 · 请求删除时，用户可能需书面或其他身份证明
def paragraph_13489 : Clause :=
  clause 13489 "5@13489" "c139727d9a055b6d" [
    express .user .possibility .provider [.«需书面或其他身份证明»] { required := [.«请求删除»] },
    express .provider .power .user [.«先核实身份后处理»] { required := [.«请求删除»] }]

-- 通知 · 决定响应删除请求，排除法律另有规定或接收方独立获授权时，平台尽力同时通知接收方并要求及时删除
def paragraph_13548 : Clause :=
  clause 13548 "5@13548" "fa3022300518fb06" [
    express .provider .effort .user [.«同时通知接收方并要求及时删除»]
      { required := [.«决定响应删除请求»],
        excluded := [.«法律另有规定», .«接收方独立获授权»] }]

-- 备份 · 已删除相关信息时，平台可能受法律与技术限制不能立即清备份
def paragraph_13626 : Clause :=
  clause 13626 "5@13626" "a078fc044c8b36aa" [
    express .provider .possibility .user [.«受法律与技术限制不能立即清备份»] { required := [.«已删除相关信息»] },
    express .provider .ban .user [.«存储必要安全措施以外处理»] { required := [.«已删除相关信息», .«备份待清除或匿名»] }]

-- 撤回 · 用户可变更撤回收集处理授权
def paragraph_13731 : Clause :=
  clause 13731 "@13731" "38479fa01ca7c312" [
    express .user .permission .provider [.«变更撤回收集处理授权»]]

-- 变更 · 用户可网页账户中心管理授权
def paragraph_13766 : Clause :=
  clause 13766 "1@13766" "7616888a1301b36a" [
    express .user .permission .provider [.«网页账户中心管理授权»]] (sources := [13731])

-- 系统 · 用户可两客户端系统权限管理应用授权
def paragraph_13802 : Clause :=
  clause 13802 "2@13802" "d0e3e90212bcb343" [
    express .user .permission .provider [.«两客户端系统权限管理应用授权»]] (sources := [13731])

-- 撤销 · 无法直接设置时，用户可经保护邮箱修改
def paragraph_13894 : Clause :=
  clause 13894 "2@13894" "c34a931c4ad3cd48" [
    express .user .permission .provider [.«经保护邮箱修改»] { required := [.«无法直接设置»] },
    express .provider .ban .user [.«相应处理»] { required := [.«授权已撤回»] },
    express .parties .effect .provider [.«先前经授权处理不受影响»] { required := [.«授权已撤回»] }]

-- 注销 · 下述渠道申请注销
def paragraph_14026 : Clause :=
  clause 14026 "@14026" "2f4ce7dbcd267d51" [] (reason := "下述渠道申请注销")

-- 网站 · 用户可网页账户中心账号安全页申请注销
def paragraph_14045 : Clause :=
  clause 14045 "1@14045" "6a4cadf3a6dc14a4" [
    express .user .permission .provider [.«网页账户中心账号安全页申请注销»]] (sources := [14026])

-- 应用 · 用户可阿里卖家个人资料或国际站设置删除账户
def paragraph_14094 : Clause :=
  clause 14094 "2@14094" "93c448a6e7dff6de" [
    express .user .permission .provider [.«阿里卖家个人资料或国际站设置删除账户»]] (sources := [14026])

-- 客服 · 用户可联系客服申请注销
def paragraph_14167 : Clause :=
  clause 14167 "3@14167" "2703b110fe81fadc" [
    express .user .permission .provider [.«联系客服申请注销»]] (sources := [14026])

-- 后果 · 用户已注销账户时，平台应停止服务、依法删除或匿名化个人信息
def paragraph_14187 : Clause :=
  clause 14187 "3@14187" "84b05e4e6a175af7" [
    express .provider .duty .user [.«停止服务», .«依法删除或匿名化个人信息»] { required := [.«用户已注销账户»] }]

-- 联系 · 用户可随时依第八部分行使下列权利
def paragraph_14251 : Clause :=
  clause 14251 "3@14251" "f68ac8bf48a48046" [
    express .user .permission .provider [.«随时依第八部分行使下列权利»]]

-- 访问 · 用户可访问纠正更新信息
def paragraph_14297 : Clause :=
  clause 14297 "1@14297" "8bed0ead52d4063e" [
    express .user .permission .provider [.«访问纠正更新信息»]] (sources := [14251])

-- 拒绝 · 用户可拒绝基于合法权益的处理、拒绝直接营销
def paragraph_14319 : Clause :=
  clause 14319 "2@14319" "4f7292ef58acd1bb" [
    express .user .permission .provider [.«拒绝基于合法权益的处理», .«拒绝直接营销»]] (sources := [14251])

-- 转移 · 符合特定情形时，用户可请求限制处理或转移至指定处理者
def paragraph_14365 : Clause :=
  clause 14365 "3@14365" "6a796711f43f6eef" [
    express .user .claim .provider [.«限制处理或转移至指定处理者»] { required := [.«符合特定情形»] },
    express .provider .duty .user [.«提供转移途径»] { required := [.«符合网信部门条件»] }] (sources := [14251])

-- 营销 · 用户可随时停收营销、通过邮件退订链接退出
def paragraph_14449 : Clause :=
  clause 14449 "4@14449" "1ec3584962ea6061" [
    express .user .permission .provider [.«随时停收营销», .«通过邮件退订链接退出»],
    express .user .advice .provider [.«其他营销经第八部分联系停收»]] (sources := [14251])

-- 撤回 · 此前同意收集处理时，用户可随时撤回同意
def paragraph_14576 : Clause :=
  clause 14576 "5@14576" "e0b39579433c19f6" [
    express .user .permission .provider [.«随时撤回同意»] { required := [.«此前同意收集处理»] },
    express .parties .effect .provider [.«不影响此前处理及基于其他合法依据处理»]
      { required := [.«已撤回同意»] }] (sources := [14251])

-- 逝者 · 平台对应的效果为依法制定逝者信息制度
def paragraph_14689 : Clause :=
  clause 14689 "@14689" "b0c82cb91e1315c6" [
    express .provider .effect .user [.«依法制定逝者信息制度»],
    express .external .permission .provider [.«查阅复制更正删除逝者信息等»]
      { required := [.«用户已故», .«近亲属为自身合法正当利益»],
        excluded := [.«逝者另有安排»] }]
    (needs := ["个人信息保护法"])

-- 材料 · 近亲属申请行权时，第三方应依流程提交双方身份证明死亡关系证明权利类型目的
def paragraph_14829 : Clause :=
  clause 14829 "@14829" "5eeaec20aefbcde2" [
    express .external .duty .provider [.«依流程提交双方身份证明死亡关系证明权利类型目的»]
      { required := [.«近亲属申请行权»] }] (sources := [14689])

-- 响应 · 属本人监护近亲属或其他有权主体且个人信息权利申请时，任何人可经保护邮箱联系
def paragraph_14963 : Clause :=
  clause 14963 "@14963" "b81dc220351370c5" [
    express .anyone .permission .provider [.«经保护邮箱联系»]
      { required := [.«属本人监护近亲属或其他有权主体», .«个人信息权利申请»] },
    express .provider .duty .user [.«十五天内完成身份核验和处理响应»] { required := [.«经保护邮箱联系», .«个人信息权利申请»] }]

-- 核验 · 收到权利请求时，平台有权先验证身份含账户核验书面请求再处理
def paragraph_15095 : Clause :=
  clause 15095 "@15095" "65610ee63564c6d9" [
    express .provider .power .user [.«先验证身份含账户核验书面请求再处理»] { required := [.«收到权利请求»] }]

-- 费用 · 请求合理时，平台对应的效果为原则免费
def paragraph_15176 : Clause :=
  clause 15176 "@15176" "a1778cf32c76aadb" [
    express .provider .effect .user [.«原则免费»] { required := [.«请求合理»] },
    express .provider .power .user [.«酌情收费»] { required := [.«重复多次且超合理限度»] },
    express .provider .power .user [.«拒绝请求»]
      { alternatives := [.«信息与身份无直接关联», .«无合理理由重复», .«技术负担过重», .«危及他人合法权益», .«请求不切实际»] }]

-- 留存 · 排除法定强制留存时，平台不得超目的必要期限留存
def paragraph_15337 : Clause :=
  clause 15337 "@15337" "0e11289dd7f1dbd6" [
    express .provider .ban .user [.«超目的必要期限留存»] { excluded := [.«法定强制留存»] },
    express .parties .effect .provider [.«所引商品服务及交易信息自交易完成至少三年»]] (needs := ["文列电子商务法"])

-- 记录 · 确定存期时，平台对应的效果为参考完成交易和维护业务记录供后续查询投诉
def paragraph_15450 : Clause :=
  clause 15450 "1@15450" "f253ec6e14aa8aeb" [
    express .provider .effect .user [.«参考完成交易和维护业务记录供后续查询投诉»]
      { required := [.«确定存期»] }] (sources := [15337])

-- 质量 · 确定存期时，平台对应的效果为参考服务安全质量
def paragraph_15490 : Clause :=
  clause 15490 "2@15490" "6370028cb3a49df8" [
    express .provider .effect .user [.«参考服务安全质量»] { required := [.«确定存期»] }] (sources := [15337])

-- 意愿 · 确定存期时，平台对应的效果为参考是否同意较长留存
def paragraph_15510 : Clause :=
  clause 15510 "3@15510" "5f2f246cfd36f8ad" [
    express .provider .effect .user [.«参考是否同意较长留存»] { required := [.«确定存期»] }] (sources := [15337])

-- 时效 · 确定存期时，平台对应的效果为参考诉讼时效需求
def paragraph_15526 : Clause :=
  clause 15526 "4@15526" "6a47ce11369881c1" [
    express .provider .effect .user [.«参考诉讼时效需求»] { required := [.«确定存期»] }] (sources := [15337])

-- 特别 · 确定存期时，平台对应的效果为参考特别约定与法规
def paragraph_15541 : Clause :=
  clause 15541 "5@15541" "2a73d599dd8138ca" [
    express .provider .effect .user [.«参考特别约定与法规»] { required := [.«确定存期»] }] (sources := [15337])

-- 期满 · 超出保留期时，平台应依法删除或匿名化个人信息
def paragraph_15569 : Clause :=
  clause 15569 "5@15569" "51e04f4d5a98e34b" [
    express .provider .duty .user [.«依法删除或匿名化个人信息»] { required := [.«超出保留期»] }]

-- 地点 · 境内运营收集产生时，平台应境内存储
def paragraph_15617 : Clause :=
  clause 15617 "@15617" "d9ec49a31ced86f9" [
    express .provider .duty .user [.«境内存储»] { required := [.«境内运营收集产生»] },
    express .provider .duty .user [.«单独同意履行义务采取措施确保接收方合规»] { required := [.«需向境外提供»] }]

-- 技术 · 平台对应的效果为声明采取行业合理措施加密安全浏览与访问控制且重要系统等保三级以上
def paragraph_15737 : Clause :=
  clause 15737 "@15737" "412cdf0ecf7b5d13" [
    express .provider .effect .user [.«声明采取行业合理措施加密安全浏览与访问控制且重要系统等保三级以上»],
    express .provider .effort .user [.«确保仅授权者访问»]]

-- 组织 · 平台对应的效果为声明建生命周期安全体系及专职部门确定负责人并员工培训考试
def paragraph_15971 : Clause :=
  clause 15971 "@15971" "af1858d328986714" [
    express .provider .effect .user [.«声明建生命周期安全体系及专职部门确定负责人并员工培训考试»]]

-- 事件 · 防护设施破坏致违规访问披露篡毁且损害合法权益时，平台应及时启动预案采取合理必要措施
def paragraph_16123 : Clause :=
  clause 16123 "@16123" "9c29096308ccda9e" [
    express .provider .duty .user [.«及时启动预案采取合理必要措施»]
      { required := [.«防护设施破坏致违规访问披露篡毁», .«损害合法权益»] },
    express .provider .duty .user [.«依法合理渠道告知情况影响处置建议和补救», .«按监管要求上报»]
      { required := [.«发生个人信息安全事件»] },
    express .provider .duty .user [.«合理有效公告»] { required := [.«难以逐一告知», .«发生个人信息安全事件»] }]

-- 风险 · 网上交易时，用户对应的效果为向潜在交易对手等披露个人信息
def paragraph_16396 : Clause :=
  clause 16396 "@16396" "af89188782abc75a" [
    express .user .effect .provider [.«向潜在交易对手等披露个人信息»] { required := [.«网上交易»] },
    express .user .advice .provider [.«保护信息仅必要提供谨慎第三方交易»]]

-- 泄露 · 担心信息泄露时，用户被建议立即联系客服或保护邮箱
def paragraph_16555 : Clause :=
  clause 16555 "@16555" "e4a772cacbbe9431" [
    express .user .advice .provider [.«立即联系客服或保护邮箱»] { required := [.«担心信息泄露»] }]

-- 更新 · 平台有权按新服务流程调整更新政策
def paragraph_16657 : Clause :=
  clause 16657 "@16657" "2daf03edb1d702da" [
    express .provider .power .user [.«按新服务流程调整更新政策»],
    express .provider .ban .user [.«限制现有权利»] { excluded := [.«明确同意»] }]

-- 显著 · 重大变更时，平台应公示或弹窗等更显著通知
def paragraph_16760 : Clause :=
  clause 16760 "@16760" "633e165eca62dca4" [
    express .provider .duty .user [.«公示或弹窗等更显著通知»] { required := [.«重大变更»] }]

-- 重大 · 所列非穷尽
def paragraph_16816 : Clause :=
  clause 16816 "@16816" "184ee70294e63202" [] (reason := "所列非穷尽")

-- 模式 · 业务模式目的种类方式重大变化时，双方对应的效果为属重大变更
def paragraph_16834 : Clause :=
  clause 16834 "1@16834" "8ed3bcdcfffa175d" [
    express .parties .effect .provider [.«属重大变更»]
      { required := [.«业务模式目的种类方式重大变化»] }] (sources := [16816])

-- 主体 · 业务或并购更换主体且改变原目的方式时，双方对应的效果为属重大变更
def paragraph_16883 : Clause :=
  clause 16883 "2@16883" "1c3f42b5c9d42e73" [
    express .parties .effect .provider [.«属重大变更»]
      { required := [.«业务或并购更换主体且改变原目的方式»] }] (sources := [16816])

-- 对象 · 共享或披露主要对象变化时，双方对应的效果为属重大变更
def paragraph_16930 : Clause :=
  clause 16930 "3@16930" "f40a1d3589d45130" [
    express .parties .effect .provider [.«属重大变更»]
      { required := [.«共享或披露主要对象变化»] }] (sources := [16816])

-- 权利 · 权利行使重大变化时，双方对应的效果为属重大变更
def paragraph_16955 : Clause :=
  clause 16955 "4@16955" "bf4f35ba0086333a" [
    express .parties .effect .provider [.«属重大变更»]
      { required := [.«权利行使重大变化»] }] (sources := [16816])

-- 联系 · 负责人联系方式及投诉渠道变化时，双方对应的效果为属重大变更
def paragraph_16980 : Clause :=
  clause 16980 "5@16980" "f74f777e7b7e14d8" [
    express .parties .effect .provider [.«属重大变更»]
      { required := [.«负责人联系方式及投诉渠道变化»] }] (sources := [16816])

-- 影响 · 评估表明重大权益影响时，双方对应的效果为属重大变更
def paragraph_17011 : Clause :=
  clause 17011 "6" "cc675475aa000186" [
    express .parties .effect .provider [.«属重大变更»]
      { required := [.«评估表明重大权益影响»] }] (sources := [16816])

-- 存档 · 平台应专页留存旧版本供查阅
def paragraph_17045 : Clause :=
  clause 17045 "6@17045" "5acf9c928311b89f" [
    express .provider .duty .user [.«专页留存旧版本供查阅»]]

-- 年龄 · 平台对应的效果为不面向未满十八无意出售
def paragraph_17087 : Clause :=
  clause 17087 "@17087" "db5114561ad774f5" [
    express .provider .effect .user [.«不面向未满十八无意出售»],
    express .guardian .duty .provider [.«联系保护邮箱删除»] { required := [.«未成年人未经监护同意提供信息»] }]

-- 回复 · 用户可经以下方式联系
def paragraph_17226 : Clause :=
  clause 17226 "@17226" "423b1da86123eb54" [
    express .user .permission .provider [.«经以下方式联系»],
    express .provider .duty .user [.«十五天内完成身份核验和处理响应»] { required := [.«经第八部分渠道联系», .«属政策或权利相关»] }]

-- 咨询 · 用户可经链接行权
def paragraph_17264 : Clause :=
  clause 17264 "1@17264" "901c18ccdb8361f8" [
    express .user .permission .provider [.«经链接行权»],
    express .user .permission .provider [.«经平台客服或服务中心在线客服联系»]
      { required := [.«政策疑问意见建议»] }] (sources := [17226])

-- 联系 · 平台对应的效果为保护部门办公地杭州余杭
def paragraph_17332 : Clause :=
  clause 17332 "2@17332" "3be587ebc46663c5" [
    express .provider .effect .user [.«保护部门办公地杭州余杭»],
    express .user .permission .provider [.«经保护邮箱联系负责人»],
    express .user .advice .provider [.«注明国际站及事实»],
    express .provider .possibility .user [.«不予回复»]
      { excluded := [.«属政策或权利相关»] }] (sources := [17226])

-- 争议 · 双方对应的效果为政策解释争议适用中国法
def paragraph_17502 : Clause :=
  clause 17502 "1@17502" "34d2aee78e0590c2" [
    express .parties .effect .provider [.«政策解释争议适用中国法»],
    express .parties .duty .provider [.«友好协商»] { required := [.«政策争议»] },
    express .user .permission .provider [.«向被告住所地有管辖权法院起诉»] { required := [.«政策争议», .«协商不成»] }]

-- 分割 · 有管辖权法院认定无效时，双方对应的效果为移除无效条款其余有效继续执行
def paragraph_17631 : Clause :=
  clause 17631 "2@17631" "62c02d9040edd672" [
    express .parties .effect .provider [.«移除无效条款其余有效继续执行»] { required := [.«有管辖权法院认定无效»] }]

-- 标题 · 双方对应的效果为仅供阅读不影响解释
def paragraph_17709 : Clause :=
  clause 17709 "3@17709" "2c3f8348e39e8662" [
    express .parties .effect .provider [.«仅供阅读不影响解释»]]

-- 平台 · 双方对应的效果为包括国际站网页与客户端
def paragraph_17753 : Clause :=
  clause 17753 "@17753" "e11a9cfd32af16f3" [
    express .parties .effect .provider [.«包括国际站网页与客户端»]]

-- 提供 · 双方对应的效果为提供者为阿里中国网络杭州广告及杭州海外信息技术与海外数字商业四方
def paragraph_17777 : Clause :=
  clause 17777 "@17777" "c0fdb758726e4d58" [
    express .parties .effect .provider [.«提供者为阿里中国网络杭州广告及杭州海外信息技术与海外数字商业四方»]]

-- 关联 · 双方对应的效果为以集团最新上市年报披露的关联公司为准
def paragraph_17855 : Clause :=
  clause 17855 "@17855" "a0b46f2228136ae5" [
    express .parties .effect .provider [.«以集团最新上市年报披露的关联公司为准»]]

-- 地域 · 双方对应的效果为中国境内限关税制度适用区域排除港澳台
def paragraph_17933 : Clause :=
  clause 17933 "@17933" "938cf964453bbe8c" [
    express .parties .effect .provider [.«中国境内限关税制度适用区域排除港澳台»]]

-- 个人 · 双方对应的效果为可识别自然人记录不含匿名信息
def paragraph_18008 : Clause :=
  clause 18008 "@18008" "a320eff9a647cc7a" [
    express .parties .effect .provider [.«可识别自然人记录不含匿名信息»]]

-- 敏感 · 双方对应的效果为易损尊严人财安全含生物宗教身份医疗金融轨迹及未满十四信息
def paragraph_18060 : Clause :=
  clause 18060 "@18060" "4f368cc3c5295d47" [
    express .parties .effect .provider [.«易损尊严人财安全含生物宗教身份医疗金融轨迹及未满十四信息»]]

-- 用户 · 双方对应的效果为含境内卖家用户员工代表顾问等个人
def paragraph_18166 : Clause :=
  clause 18166 "@18166" "825897b0dc634671" [
    express .parties .effect .provider [.«含境内卖家用户员工代表顾问等个人»],
    express .user .duty .provider [.«确保取得员工代表顾问等的数据处理授权»] { required := [.«境内卖家用户»] }]

-- 设备 · 平台对应的效果为按所赋权限收设备标识应用参数传感器网络信息等以实际为准
def paragraph_18259 : Clause :=
  clause 18259 "@18259" "e274ce06fb25ecdb" [
    express .provider .effect .user [.«按所赋权限收设备标识应用参数传感器网络信息等以实际为准»]]

-- 日志 · 双方对应的效果为含浏览点击搜索收藏购物交易售后关注分享发布及地址浏览器运营商语言时间
def paragraph_18523 : Clause :=
  clause 18523 "@18523" "c5c902549e96e609" [
    express .parties .effect .provider [.«含浏览点击搜索收藏购物交易售后关注分享发布及地址浏览器运营商语言时间»]]

-- 去标识 · 双方对应的效果为不借额外信息无法识别
def paragraph_18612 : Clause :=
  clause 18612 "@18612" "3629a484b066cbab" [
    express .parties .effect .provider [.«不借额外信息无法识别»]]

-- 匿名 · 双方对应的效果为无法识别且不能复原
def paragraph_18654 : Clause :=
  clause 18654 "@18654" "ef6590eb0cca74b8" [
    express .parties .effect .provider [.«无法识别且不能复原»]]

def agreement : Agreement where
  version := "alibaba-alibabacom-sellerprivacy-cn-d6888925a9061ab5"
  operator := "阿里巴巴（中国）网络技术有限公司、杭州阿里巴巴广告有限公司、杭州阿里巴巴海外信息技术有限公司、杭州阿里巴巴海外数字商业有限公司"
  clauses := [
    paragraph_2382, paragraph_2397, paragraph_2402, paragraph_2635,
    paragraph_2854, paragraph_3112, paragraph_3207, paragraph_3350,
    paragraph_3680, paragraph_3860, paragraph_3955, paragraph_4052,
    paragraph_4095, paragraph_4171, paragraph_4207, paragraph_4314,
    paragraph_4438, paragraph_4497, paragraph_4686, paragraph_4836,
    paragraph_4907, paragraph_5002, paragraph_5071, paragraph_5173,
    paragraph_5288, paragraph_5409, paragraph_5530, paragraph_5730,
    paragraph_5991, paragraph_6057, paragraph_6237, paragraph_6453,
    paragraph_6526, paragraph_6780, paragraph_7021, paragraph_7109,
    paragraph_7220, paragraph_7308, paragraph_7469, paragraph_7645,
    paragraph_7754, paragraph_8008, paragraph_8171, paragraph_8281,
    paragraph_8409, paragraph_8505, paragraph_8638, paragraph_8789,
    paragraph_8865, paragraph_9180, paragraph_9319, paragraph_9429,
    paragraph_9568, paragraph_9608, paragraph_9848, paragraph_9993,
    paragraph_10226, paragraph_10284, paragraph_10341, paragraph_10378,
    paragraph_10441, paragraph_10462, paragraph_10505, paragraph_10553,
    paragraph_10599, paragraph_10645, paragraph_10709, paragraph_10726,
    paragraph_10935, paragraph_11006, paragraph_11122, paragraph_11173,
    paragraph_11200, paragraph_11274, paragraph_11451, paragraph_11473,
    paragraph_11541, paragraph_11662, paragraph_11703, paragraph_11739,
    paragraph_11768, paragraph_11785, paragraph_11806, paragraph_11825,
    paragraph_11851, paragraph_11880, paragraph_11917, paragraph_11976,
    paragraph_12163, paragraph_12189, paragraph_12299, paragraph_12363,
    paragraph_12403, paragraph_12478, paragraph_12600, paragraph_12655,
    paragraph_12678, paragraph_12781, paragraph_12887, paragraph_12979,
    paragraph_13044, paragraph_13061, paragraph_13153, paragraph_13225,
    paragraph_13281, paragraph_13346, paragraph_13369, paragraph_13399,
    paragraph_13426, paragraph_13460, paragraph_13489, paragraph_13548,
    paragraph_13626, paragraph_13731, paragraph_13766, paragraph_13802,
    paragraph_13894, paragraph_14026, paragraph_14045, paragraph_14094,
    paragraph_14167, paragraph_14187, paragraph_14251, paragraph_14297,
    paragraph_14319, paragraph_14365, paragraph_14449, paragraph_14576,
    paragraph_14689, paragraph_14829, paragraph_14963, paragraph_15095,
    paragraph_15176, paragraph_15337, paragraph_15450, paragraph_15490,
    paragraph_15510, paragraph_15526, paragraph_15541, paragraph_15569,
    paragraph_15617, paragraph_15737, paragraph_15971, paragraph_16123,
    paragraph_16396, paragraph_16555, paragraph_16657, paragraph_16760,
    paragraph_16816, paragraph_16834, paragraph_16883, paragraph_16930,
    paragraph_16955, paragraph_16980, paragraph_17011, paragraph_17045,
    paragraph_17087, paragraph_17226, paragraph_17264, paragraph_17332,
    paragraph_17502, paragraph_17631, paragraph_17709, paragraph_17753,
    paragraph_17777, paragraph_17855, paragraph_17933, paragraph_18008,
    paragraph_18060, paragraph_18166, paragraph_18259, paragraph_18523,
    paragraph_18612, paragraph_18654]

end Lean4Terms.Corporations.Alibaba.AlibabaCom.CN.SellerPrivacy.Effective20251027Hd6888925
