import Lean4Terms.Domains.Terms.Agreement

namespace Lean4Terms.Corporations.Alibaba.Cainiao.CN.BasicPrivacy.Effective20240612H74164545

open Lean4Terms.Agreements

-- 日期 · 列明更新日
def paragraph_54 : Clause :=
  clause 54 "@54" "99e5467b905c597b" [] (reason := "列明更新日")

-- 日期 · 列明生效日
def paragraph_72 : Clause :=
  clause 72 "@72" "d3f0a55fb077b8ec" [] (reason := "列明生效日")

-- 历史 · 可回查旧版
def paragraph_90 : Clause :=
  clause 90 "@90" "e0eed1f5b3e183fb" [] (needs := ["历史版本"]) (reason := "可回查旧版")

-- 原则 · 平台应依法依正当最小必要原则并采取安全措施
def paragraph_106 : Clause :=
  clause 106 "@106" "7463d74e7cf672f2" [
    express .provider .duty .user [.«依法依正当最小必要原则并采取安全措施»],
    express .provider .effort .user [.«保护个人信息安全可控»]]

-- 阅读 · 用户应用前仔细理解同意并重点阅读标识条款
def paragraph_333 : Clause :=
  clause 333 "@333" "350b9b045b860aa4" [
    express .user .duty .provider [.«用前仔细理解同意并重点阅读标识条款»],
    express .provider .effort .user [.«简明解释专业词汇»],
    express .user .permission .provider [.«按政策联系»] { required := [.«有疑问意见或建议»] }]

-- 基本 · 同意隐私政策时，用户对应的效果为知悉基本功能及必要信息并授权收用、未单独同意附加功能
def paragraph_468 : Clause :=
  clause 468 "@468" "b65c79c5cd13a52a" [
    express .user .effect .provider [.«知悉基本功能及必要信息并授权收用», .«未单独同意附加功能»] { required := [.«同意隐私政策»] },
    express .provider .duty .user [.«结合使用单独征求同意»] { required := [.«开启附加功能»] },
    express .provider .effect .user [.«不影响基本功能»] { required := [.«拒绝附加功能及非必要收集»] }]

-- 咨询 · 有疑问意见或建议时，用户可用下列方式联系
def paragraph_615 : Clause :=
  clause 615 "@615" "f1a03fc095618ec5" [
    express .user .permission .provider [.«用下列方式联系»] { required := [.«有疑问意见或建议»] }]

-- 电话 · 用户可致电所列号码
def paragraph_668 : Clause :=
  clause 668 "@668" "65d4ee19a3913578" [
    express .user .permission .provider [.«致电所列号码»]] (sources := [615])

-- 邮件 · 用户可向所列邮箱发送咨询
def paragraph_680 : Clause :=
  clause 680 "@680" "0d702d71832f7c54" [
    express .user .permission .provider [.«向所列邮箱发送咨询»]] (sources := [615])

-- 地址 · 所列常用办公地址
def paragraph_718 : Clause :=
  clause 718 "@718" "bf1867650676cc98" [] (sources := [615]) (reason := "所列常用办公地址")

-- 适用 · 双方对应的效果为适用网站设备应用小程序等基本功能
def paragraph_921 : Clause :=
  clause 921 "1.1" "1d8d555b9a17ea74" [
    express .parties .effect .provider [.«适用网站设备应用小程序等基本功能»],
    express .provider .priority .user [.«产品单独隐私政策优先»]
      { required := [.«有产品单独政策», .«已同意产品单独政策»] }
      (takesPriority := ["本基本功能政策"]),
    express .user .permission .provider [.«参考基本功能政策»] { required := [.«产品单独政策未涵盖»] },
    express .parties .effect .provider [.«适用关联产品中的菜鸟服务»]
      { required := [.«关联产品内使用菜鸟服务»],
        excluded := [.«另设独立隐私政策»] }]
    (needs := ["本基本功能政策", "具体产品隐私政策"])

-- 境外 · 处理适用大陆外法律时，平台应按国际政策处理个人信息
def paragraph_1154 : Clause :=
  clause 1154 "1.2" "6a18d11682c2438f" [
    express .provider .duty .user [.«按国际政策处理个人信息»]
      { required := [.«处理适用大陆外法律»] }]
    (needs := ["国际隐私政策@ACUE"])

-- 提供 · 下列为用户主动提交的类别和用途
def paragraph_1258 : Clause :=
  clause 1258 "2.1" "894c2fff5f209234" [] (reason := "下列为用户主动提交的类别和用途")

-- 创建 · 创建账号时，用户可依创建方式选填姓名头像用户名邮箱手机号密码等
def paragraph_1279 : Clause :=
  clause 1279 "2.1.1" "3abe2a3039ff130c" [
    express .user .permission .provider [.«依创建方式选填姓名头像用户名邮箱手机号密码等»]
      { required := [.«创建账号»] }] (sources := [1258])

-- 登录 · 第三方账号登录时，用户无须另行按标准流程设置菜鸟账号
def paragraph_1360 : Clause :=
  clause 1360 "2.1.2" "270bb47f3b9565ac" [
    express .user .noDuty .provider [.«另行按标准流程设置菜鸟账号»] { required := [.«第三方账号登录»] },
    express .user .duty .provider [.«依页面提供账号身份信息»] { required := [.«第三方账号登录»] },
    express .user .possibility .provider [.«需手机号核验»]
      { required := [.«第三方账号登录»],
        excluded := [.«关联方账号»] },
    express .provider .effect .user [.«向支付宝收集证件号和电话匹配已有账号用于绑定»]
      { required := [.«支付宝直接登录»] }] (sources := [1258])

-- 绑定 · 所用客户端支持绑定时，用户可自主绑定支付宝
def paragraph_1666 : Clause :=
  clause 1666 "2.1.3" "fedb46cc72fb6e77" [
    express .user .permission .provider [.«自主绑定支付宝»] { required := [.«所用客户端支持绑定»] },
    express .user .duty .provider [.«提供支付宝账号标识姓名证件号»]
      { required := [.«选择绑定支付宝»] }] (sources := [1258])

-- 认证 · 选支付宝实名时，用户应提供支付宝账号标识姓名证件号
def paragraph_1780 : Clause :=
  clause 1780 "2.1.4" "b39358d7df6ab0c7" [
    express .user .duty .provider [.«提供支付宝账号标识姓名证件号»] { required := [.«选支付宝实名»] },
    express .user .duty .provider [.«提供银行卡姓名证件号手机号»]
      { alternatives := [.«选银行卡实名», .«使用需要银行卡的其他服务»] },
    express .user .duty .provider [.«提交身份证副本及姓名人像证件号»]
      { required := [.«选身份证实名»] }] (sources := [1258])

-- 核验 · 为准入做身份核验或实人认证时，平台对应的效果为提交范围含面部照片音视频对话持证照和证件副本等
def paragraph_2050 : Clause :=
  clause 2050 "2.1.5" "ec0d5c7dd188e27a" [
    express .provider .effect .user [.«提交范围含面部照片音视频对话持证照和证件副本等»]
      { required := [.«为准入做身份核验或实人认证»] }] (sources := [1258])

-- 资质 · 为准入做资质认证时，平台对应的效果为提交范围含单位工作邮箱职位资质及证件副本等
def paragraph_2198 : Clause :=
  clause 2198 "2.1.6" "54f5803af05c8d51" [
    express .provider .effect .user [.«提交范围含单位工作邮箱职位资质及证件副本等»] { required := [.«为准入做资质认证»] },
    express .provider .permission .user [.«为接单从合法持有方获取背景调查信息»]
      { required := [.«属运输揽派物流人员»] }] (sources := [1258])

-- 订单 · 物流需求方或其雇员代理人且为履约时，平台对应的效果为需求方或其受托提供物件运单寄收人及企业合作信息
def paragraph_2430 : Clause :=
  clause 2430 "2.1.7" "8041f9bc2095c15e" [
    express .provider .effect .user [.«需求方或其受托提供物件运单寄收人及企业合作信息»]
      { required := [.«物流需求方或其雇员代理人», .«为履约»] }] (sources := [1258])

-- 配送 · 揽派方或其雇员代理人且为履约时，平台对应的效果为揽派方提交包裹与寄收人信息及实时位置供追踪留证
def paragraph_2598 : Clause :=
  clause 2598 "2.1.8" "56d3affa15f4698a" [
    express .provider .effect .user [.«揽派方提交包裹与寄收人信息及实时位置供追踪留证»]
      { required := [.«揽派方或其雇员代理人», .«为履约»] }] (sources := [1258])

-- 运输 · 运输方或其雇员代理人且为履约时，平台对应的效果为运输方提交驾照及实时位置供追踪留证
def paragraph_2765 : Clause :=
  clause 2765 "2.1.9" "8060c732bce827f0" [
    express .provider .effect .user [.«运输方提交驾照及实时位置供追踪留证»]
      { required := [.«运输方或其雇员代理人», .«为履约»] }] (sources := [1258])

-- 支付 · 为订单支付时，用户应提供支付宝账号并选择付款方式
def paragraph_2899 : Clause :=
  clause 2899 "2.1.10" "b957fab220c40349" [
    express .user .duty .provider [.«提供支付宝账号并选择付款方式»] { required := [.«为订单支付»] },
    express .provider .effect .user [.«经支付宝组件等共享双方会员名订单交易及安全设备等必要信息»] { required := [.«为订单支付»] },
    express .provider .permission .user [.«从支付宝收取进度并展示购买历史»]
      { required := [.«为确认支付及售后争议解决»] }] (sources := [1258])

-- 自动 · 记录使用服务时所收信息
def paragraph_3127 : Clause :=
  clause 3127 "2.2" "f71ef31cd6df3351" [] (reason := "记录使用服务时所收信息")

-- 设备 · 使用服务或访问客户端时，平台对应的效果为自动记录浏览器计算机地址语言访问时间软硬件特征网页记录
def paragraph_3155 : Clause :=
  clause 3155 "2.2.1" "3b5f90154a8ceba7" [
    express .provider .effect .user [.«自动记录浏览器计算机地址语言访问时间软硬件特征网页记录»]
      { alternatives := [.«使用服务», .«访问客户端»] },
    express .provider .effect .user [.«自动收设备位置标识系统运营商应用列表日志等»]
      { alternatives := [.«下载或使用客户端», .«访问移动网页使用服务»] }] (sources := [3127])

-- 互动 · 合理服务改进需要时，平台可能收集客服问卷及与关联方物流伙伴互动信息
def paragraph_3434 : Clause :=
  clause 3434 "2.2.2" "1327375852a38ae4" [
    express .provider .possibility .user [.«收集客服问卷及与关联方物流伙伴互动信息»] { required := [.«合理服务改进需要»] },
    express .provider .possibility .user [.«利用上网习惯常用软件等判断风险及记录风险网址»]
      { required := [.«为安全和防诈»] }] (sources := [3127])

-- 小程序 · 使用菜鸟小程序时，相关主体对应的效果为菜鸟及技术平台均需收用设备和必要日志提供技术支持
def paragraph_3662 : Clause :=
  clause 3662 "2.2.3" "ca0b4924d1558215" [
    express .group .effect .provider [.«菜鸟及技术平台均需收用设备和必要日志提供技术支持»]
      { required := [.«使用菜鸟小程序»] }] (sources := [3127])

-- 第三方 · 法律规定或用户约定或获得用户同意时，第三方对应的效果为第三方为服务协作优化或防欺诈共享个人信息
def paragraph_3786 : Clause :=
  clause 3786 "2.3" "684c268a19d2deb7" [
    express .external .effect .provider [.«第三方为服务协作优化或防欺诈共享个人信息»]
      { alternatives := [.«法律规定», .«用户约定», .«获得用户同意»] }]

-- 交易 · 为完成服务或交易，法律规定或用户约定或获得用户同意时，第三方对应的效果为关联方或物流伙伴传包裹商品价格及寄收人信息
def paragraph_3905 : Clause :=
  clause 3905 "2.3.1" "0ca30a0b13f0f8b4" [
    express .external .effect .provider [.«关联方或物流伙伴传包裹商品价格及寄收人信息»]
      { required := [.«为完成服务或交易»],
        alternatives := [.«法律规定», .«用户约定», .«获得用户同意»] }] (sources := [3786])

-- 雇佣 · 为完成服务或交易且受物流伙伴雇佣或委托，法律规定或用户约定或获得用户同意时，第三方对应的效果为物流伙伴传工作资质身份及履职实时位置
def paragraph_4048 : Clause :=
  clause 4048 "2.3.2" "1f25e0a468a01445" [
    express .external .effect .provider [.«物流伙伴传工作资质身份及履职实时位置»]
      { required := [.«为完成服务或交易», .«受物流伙伴雇佣或委托»],
        alternatives := [.«法律规定», .«用户约定», .«获得用户同意»] }] (sources := [3786])

-- 他人 · 其他用户可能共享信息中含本人信息
def paragraph_4201 : Clause :=
  clause 4201 "2.3.3" "39fd82bbf25a938f" [
    express .otherUser .possibility .user [.«共享信息中含本人信息»],
    express .otherUser .effect .user [.«寄件人提交收件人姓名电话地址»]
      { required := [.«用户为收件人»] }] (sources := [3786])

-- 权限 · 安装或使用客户端时，平台可能申请相应权限
def paragraph_4311 : Clause :=
  clause 4311 "@4311" "718db9a5838f27bc" [
    express .provider .possibility .user [.«申请相应权限»] { required := [.«安装或使用客户端»] },
    express .user .effect .provider [.«不能用关联功能但不影响其他服务»] { alternatives := [.«禁止权限», .«关闭权限»] }]

-- 通话 · 负责揽派时，用户应开通电话状态和通话记录以核实联系作提示考核
def paragraph_4398 : Clause :=
  clause 4398 "2.4.1" "4d44c65f3d8860c8" [
    express .user .duty .provider [.«开通电话状态和通话记录以核实联系作提示考核»]
      { required := [.«负责揽派»] }] (sources := [4311])

-- 定位 · 已开位置权限时，平台可获取位置作物流规划追踪和争议留证
def paragraph_4510 : Clause :=
  clause 4510 "2.4.2" "2678c35e8534b115" [
    express .provider .permission .user [.«获取位置作物流规划追踪和争议留证»] { required := [.«已开位置权限»] },
    express .provider .effect .user [.«获取地理位置辅助填址»]
      { required := [.«新建寄收地址», .«点击定位», .«已开位置权限»] }] (sources := [4311])

-- 存储 · 平台对应的效果为供扫码上传等读取本地文件
def paragraph_4660 : Clause :=
  clause 4660 "2.4.3" "1015e1841aa03d23" [
    express .provider .effect .user [.«供扫码上传等读取本地文件»],
    express .provider .duty .user [.«仅读取或缓存必要信息»] { required := [.«读写存储器»] }] (sources := [4311])

-- 影像 · 使用扫码反馈拍摄上传相关功能时，用户应按实际功能开相机或相册或两者
def paragraph_4732 : Clause :=
  clause 4732 "2.4.4" "3453ed72253da905" [
    express .user .duty .provider [.«按实际功能开相机或相册或两者»]
      { required := [.«使用扫码反馈拍摄上传相关功能»] }] (sources := [4311])

-- 语音 · 语音录入地址电话面单或与客服语音沟通时，用户应开启并使用麦克风
def paragraph_4828 : Clause :=
  clause 4828 "2.4.5" "2da565843efa737d" [
    express .user .duty .provider [.«开启并使用麦克风»]
      { alternatives := [.«语音录入地址电话面单», .«与客服语音沟通»] }] (sources := [4311])

-- 日历 · 日历编辑权限时，平台可写入权益提醒
def paragraph_4896 : Clause :=
  clause 4896 "2.4.6" "c6e999f5a974e452" [
    express .provider .permission .user [.«写入权益提醒»] { required := [.«日历编辑权限»] },
    express .provider .permission .user [.«读日历供权益提醒»] { required := [.«日历读取权限»] },
    express .user .possibility .provider [.«错过权益或其他提醒»] { excluded := [.«开启日历权限»] },
    express .user .effect .provider [.«不影响其他服务»] { excluded := [.«开启日历权限»] }] (sources := [4311])

-- 电话 · 负责揽派且联系消费者履约时，用户可开权限使用小号等发起电话
def paragraph_5005 : Clause :=
  clause 5005 "2.4.7" "08612074b6889199" [
    express .user .permission .provider [.«开权限使用小号等发起电话»]
      { required := [.«负责揽派», .«联系消费者履约»] }] (sources := [4311])

-- 计步 · 使用计步时，平台对应的效果为需收集步数楼层测算送货上门履行
def paragraph_5112 : Clause :=
  clause 5112 "2.4.8" "e7a76f89c54f5ca2" [
    express .provider .effect .user [.«需收集步数楼层测算送货上门履行»]
      { required := [.«使用计步»] }] (sources := [4311])

-- 通讯录 · 新建寄收地址且点击通讯录且已开通讯录权限时，平台对应的效果为读并展示联系人姓名电话辅助填址
def paragraph_5175 : Clause :=
  clause 5175 "2.4.9" "8b269679748b4316" [
    express .provider .effect .user [.«读并展示联系人姓名电话辅助填址»]
      { required := [.«新建寄收地址», .«点击通讯录», .«已开通讯录权限»] }] (sources := [4311])

-- 管理 · 用户可查各客户端权限说明并管理授权
def paragraph_5284 : Clause :=
  clause 5284 "2.4.9@5284" "9a2ba14197c47c93" [
    express .user .permission .provider [.«查各客户端权限说明并管理授权»]] (needs := ["各客户端独立政策权限说明"])

-- 目的 · 平台对应的效果为用于提供所用服务
def paragraph_5366 : Clause :=
  clause 5366 "3.1" "31d9504d79c7d5b5" [
    express .provider .effect .user [.«用于提供所用服务»]]

-- 安全 · 为安全防诈合规时，平台对应的效果为用关联方安全组件收集个人服务设备及日志信息
def paragraph_5384 : Clause :=
  clause 5384 "3.2" "dd52a1706df562f4" [
    express .provider .effect .user [.«用关联方安全组件收集个人服务设备及日志信息»] { required := [.«为安全防诈合规»] },
    express .provider .possibility .user [.«整合账号交易设备日志与获授权或依法共享信息用于风控验证审计处置»]
      { required := [.«为安全防诈合规»] }]

-- 改进 · 平台可能去标识研究统计预测供改进和商业决策
def paragraph_5696 : Clause :=
  clause 5696 "3.3" "ffa4422ac996cff8" [
    express .provider .possibility .user [.«去标识研究统计预测供改进和商业决策»],
    express .provider .possibility .user [.«匿名数据用于机器学习或模型训练»] { required := [.«使用匿名数据»] }]

-- 期限 · 排除法律强制留存要求时，平台应限于实现政策目的所需期限保存
def paragraph_5797 : Clause :=
  clause 5797 "3.4" "40c0b6008477fe28" [
    express .provider .duty .user [.«限于实现政策目的所需期限保存»] { excluded := [.«法律强制留存要求»] }]

-- 改用 · 用于政策未列用途或改变收集目的时，平台应事先征求同意
def paragraph_5846 : Clause :=
  clause 5846 "3.5" "951968f3f2c033ad" [
    express .provider .duty .user [.«事先征求同意»] { alternatives := [.«用于政策未列用途», .«改变收集目的»] }]

-- 保密 · 平台应对个人信息保密
def paragraph_5923 : Clause :=
  clause 5923 "4.1" "f0110db23f95b64c" [
    express .provider .duty .user [.«对个人信息保密»],
    express .provider .ban .user [.«出售出租个人信息»] { required := [.«为第三方营销»] },
    express .provider .ban .user [.«与第三方共享»] { excluded := [.«符合第四点一所列情形»] }]

-- 同意 · 事先同意或授权时，平台可共享个人信息
def paragraph_5998 : Clause :=
  clause 5998 "4.1.1" "a2420206ec470fe7" [
    express .provider .permission .user [.«共享个人信息»]
      { required := [.«事先同意或授权»] }] (sources := [5923])

-- 法定 · 法律法规规定或行政或司法机关要求时，平台可共享个人信息
def paragraph_6028 : Clause :=
  clause 6028 "4.1.2" "e84abda78515c8f2" [
    express .provider .permission .user [.«共享个人信息»]
      { alternatives := [.«法律法规规定», .«行政或司法机关要求»] }] (sources := [5923])

-- 关联 · 按账号提供服务或识别异常或支付宝核实身份或保护关联方用户或公众人身财产时，平台可能与菜鸟关联方共享
def paragraph_6064 : Clause :=
  clause 6064 "4.1.3" "a2270406d1a00f41" [
    express .provider .possibility .user [.«与菜鸟关联方共享»]
      { alternatives := [.«按账号提供服务», .«识别异常», .«支付宝核实身份», .«保护关联方用户或公众人身财产»] },
    express .provider .duty .user [.«仅共享必要信息并限声明目的»] { required := [.«与关联方共享»] },
    express .provider .duty .user [.«再次征求授权同意»]
      { alternatives := [.«菜鸟共享个人信息», .«关联方改变使用处理目的»] }] (sources := [5923])

-- 委托 · 为改进物流服务时，平台可能委托物流伙伴提供或代履行物流服务
def paragraph_6258 : Clause :=
  clause 6258 "4.1.4" "a49c36b4998cdcf9" [
    express .provider .possibility .user [.«委托物流伙伴提供或代履行物流服务»] { required := [.«为改进物流服务»] },
    express .provider .duty .user [.«仅委托可信伙伴并限于指示政策保密安全措施»]
      { required := [.«委托物流伙伴处理»] }] (sources := [5923])

-- 投诉 · 适格知识产权投诉人且已投诉且被投诉人要求时，平台对应的效果为向被投诉人披露投诉人个人信息
def paragraph_6440 : Clause :=
  clause 6440 "4.1.5" "a36e293779a79c9a" [
    express .provider .effect .user [.«向被投诉人披露投诉人个人信息»]
      { required := [.«适格知识产权投诉人», .«已投诉», .«被投诉人要求»] }] (sources := [5923])

-- 必要 · 提供所需服务必需共享或处理他人纠纷必需共享时，平台可共享个人信息
def paragraph_6506 : Clause :=
  clause 6506 "4.1.6" "7dd55343b0321e0a" [
    express .provider .permission .user [.«共享个人信息»]
      { alternatives := [.«提供所需服务必需共享», .«处理他人纠纷必需共享»] }] (sources := [5923])

-- 违规 · 需要披露，违反中国法律法规或违反菜鸟协议或规则时，平台可共享个人信息
def paragraph_6549 : Clause :=
  clause 6549 "4.1.7" "dcca97da773504ee" [
    express .provider .permission .user [.«共享个人信息»]
      { required := [.«需要披露»],
        alternatives := [.«违反中国法律法规», .«违反菜鸟协议或规则»] }] (sources := [5923])

-- 保护 · 为维护菜鸟关联方伙伴用户或公众安全时，平台可共享个人信息
def paragraph_6596 : Clause :=
  clause 6596 "4.1.8" "9845d6d6f2c8d23a" [
    express .provider .permission .user [.«共享个人信息»]
      { required := [.«为维护菜鸟关联方伙伴用户或公众安全»] }] (sources := [5923])

-- 转让 · 排除明确同意转让或购并破产清算等涉及转让时，平台不得转让给其他主体
def paragraph_6641 : Clause :=
  clause 6641 "4.2" "2291fe2a459bc547" [
    express .provider .ban .user [.«转让给其他主体»] { excluded := [.«明确同意转让», .«购并破产清算等涉及转让»] }]

-- 同意 · 明确同意转让时，平台对应的效果为向其他方转让个人信息
def paragraph_6679 : Clause :=
  clause 6679 "4.2.1" "29a6ef42316e93d6" [
    express .provider .effect .user [.«向其他方转让个人信息»] { required := [.«明确同意转让»] }] (sources := [6641])

-- 继受 · 购并破产清算等涉及转让时，平台应要求新持有人继续受政策约束
def paragraph_6713 : Clause :=
  clause 6713 "4.2.2" "e1fc2b91f995e92d" [
    express .provider .duty .user [.«要求新持有人继续受政策约束»] { required := [.«购并破产清算等涉及转让»] },
    express .provider .duty .user [.«要求重新征求授权同意»]
      { required := [.«购并破产清算等涉及转让»],
        excluded := [.«新持有人受本政策约束»] }] (sources := [6641])

-- 披露 · 排除满足第四点三披露条件时，平台不得披露个人信息
def paragraph_6830 : Clause :=
  clause 6830 "4.3" "fc998a2cb99ba28a" [
    express .provider .ban .user [.«披露个人信息»] { excluded := [.«满足第四点三披露条件»] }]

-- 选择 · 明确同意披露或本人主动选择时，平台可能披露个人信息
def paragraph_6855 : Clause :=
  clause 6855 "4.3.1" "557b70b07ca23838" [
    express .provider .possibility .user [.«披露个人信息»]
      { alternatives := [.«明确同意披露», .«本人主动选择»] }] (sources := [6830])

-- 处置 · 确定违法或严重违反菜鸟规则，依法披露或获同意披露时，平台可能披露含违规及处理信息
def paragraph_6894 : Clause :=
  clause 6894 "4.3.2" "f80f25497c1d21b5" [
    express .provider .possibility .user [.«披露含违规及处理信息»]
      { required := [.«确定违法或严重违反菜鸟规则»],
        alternatives := [.«依法披露», .«获同意披露»] },
    express .provider .possibility .user [.«披露含违规及处理信息»]
      { required := [.«保护用户或公众人身财产»],
        alternatives := [.«依法披露», .«获同意披露»] }] (sources := [6830])

-- 例外 · 仅排除共享转让披露前同意义务
def paragraph_7009 : Clause :=
  clause 7009 "4.4" "e1203e9f2cc7e8b8" [] (reason := "仅排除共享转让披露前同意义务")

-- 国家 · 涉国家或国防安全时，平台无须共享转让披露前征得同意
def paragraph_7051 : Clause :=
  clause 7051 "4.4.1" "ef859019518c63b0" [
    express .provider .noDuty .user [.«共享转让披露前征得同意»]
      { required := [.«涉国家或国防安全»] }] (sources := [7009])

-- 公共 · 涉公共安全卫生或重大公益时，平台无须共享转让披露前征得同意
def paragraph_7072 : Clause :=
  clause 7072 "4.4.2" "8897d4fcbbaab0f7" [
    express .provider .noDuty .user [.«共享转让披露前征得同意»]
      { required := [.«涉公共安全卫生或重大公益»] }] (sources := [7009])

-- 执法 · 涉司法或行政执法时，平台无须共享转让披露前征得同意
def paragraph_7100 : Clause :=
  clause 7100 "4.4.3" "383cda755196f917" [
    express .provider .noDuty .user [.«共享转让披露前征得同意»]
      { required := [.«涉司法或行政执法»] }] (sources := [7009])

-- 紧急 · 维护本人或他人重大合法权益且很难取得本人同意时，平台无须共享转让披露前征得同意
def paragraph_7135 : Clause :=
  clause 7135 "4.4.4" "5a1c7740b6ded542" [
    express .provider .noDuty .user [.«共享转让披露前征得同意»]
      { required := [.«维护本人或他人重大合法权益», .«很难取得本人同意»] }] (sources := [7009])

-- 自行 · 本人自行向公众披露时，平台无须共享转让披露前征得同意
def paragraph_7177 : Clause :=
  clause 7177 "4.4.5" "18372e44f26923a5" [
    express .provider .noDuty .user [.«共享转让披露前征得同意»]
      { required := [.«本人自行向公众披露»] }] (sources := [7009])

-- 合法 · 来自合法披露渠道时，平台无须共享转让披露前征得同意
def paragraph_7200 : Clause :=
  clause 7200 "4.4.6" "5a38ba09c8b44136" [
    express .provider .noDuty .user [.«共享转让披露前征得同意»]
      { required := [.«来自合法披露渠道»] }] (sources := [7009])

-- 复原 · 接收方无法重识别且不能复原时，平台无须另行通知并征求共享转让披露同意
def paragraph_7243 : Clause :=
  clause 7243 "4.5" "a624a69aa79c914a" [
    express .provider .noDuty .user [.«另行通知并征求共享转让披露同意»] { required := [.«接收方无法重识别», .«不能复原»] }]

-- 境内 · 境内合法收集，排除相关居住使用访问或收集地法明确禁止或明确授权例外或用户主动行为例外时，平台应境内保存
def paragraph_7346 : Clause :=
  clause 7346 "5.1" "88358a63c7868499" [
    express .provider .duty .user [.«境内保存»]
      { required := [.«境内合法收集»],
        excluded := [.«相关居住使用访问或收集地法明确禁止», .«明确授权例外», .«用户主动行为例外»] }]

-- 境外 · 境外使用大陆菜鸟服务时，平台可能传至用户所在使用访问或收集地等以供正常访问
def paragraph_7475 : Clause :=
  clause 7475 "5.2" "6120ba81ec7cdca9" [
    express .provider .possibility .user [.«传至用户所在使用访问或收集地等以供正常访问»] { required := [.«境外使用大陆菜鸟服务»] }]

-- 进口 · 通过国内平台或商家网站购买进口商品且平台或商家委托菜鸟跨境物流时，平台对应的效果为跨境传给境外物流伙伴必要姓名电话地址等
def paragraph_7632 : Clause :=
  clause 7632 "6.1" "31bfdac8974ae786" [
    express .provider .effect .user [.«跨境传给境外物流伙伴必要姓名电话地址等»]
      { required := [.«通过国内平台或商家网站购买进口商品», .«平台或商家委托菜鸟跨境物流»] },
    express .user .effect .provider [.«出境问题需向下单平台或商家咨询»]
      { required := [.«通过国内平台或商家网站购买进口商品», .«平台或商家委托菜鸟跨境物流»] }]

-- 出口 · 物流需求方或其雇员代理人且选择菜鸟为物品出口跨境物流时，平台对应的效果为为履约向境外伙伴传必要姓名电话地址等
def paragraph_7842 : Clause :=
  clause 7842 "6.2" "61c1ba2f167d7c7e" [
    express .provider .effect .user [.«为履约向境外伙伴传必要姓名电话地址等»]
      { required := [.«物流需求方或其雇员代理人», .«选择菜鸟为物品出口跨境物流»] },
    express .user .permission .provider [.«依政策联系咨询»]
      { required := [.«物流需求方或其雇员代理人», .«选择菜鸟为物品出口跨境物流»] }]

-- 防护 · 平台尽力采用合理物理电子管理措施防止泄漏毁损丢失
def paragraph_8046 : Clause :=
  clause 8046 "7.1" "9d8c03e80fdc532c" [
    express .provider .effort .user [.«采用合理物理电子管理措施防止泄漏毁损丢失»],
    express .provider .duty .user [.«按现有技术提供合理安全保障»],
    express .provider .effect .user [.«员工外包权限保密监控培训及重要系统测评管理体系陈述»]]

-- 保管 · 用户应妥管账号及密码
def paragraph_8352 : Clause :=
  clause 8352 "7.2" "1ebb68b175dca406" [
    express .user .duty .provider [.«妥管账号及密码»],
    express .provider .duty .user [.«备份加密等方式保护»],
    express .user .advice .provider [.«使用强密码定期修改且不透露个人信息»]]

-- 提供 · 用户应妥善保护并只在必要时提供给寄递参与方
def paragraph_8522 : Clause :=
  clause 8522 "7.3" "3cd93d8f0097ccf4" [
    express .user .duty .provider [.«妥善保护并只在必要时提供给寄递参与方»],
    express .user .duty .provider [.«立即联系菜鸟»] { required := [.«发现个人信息泄露»] }]

-- 事件 · 获悉个人信息安全事件时，平台应依法告知情况影响处置防范建议和补救措施
def paragraph_8676 : Clause :=
  clause 8676 "7.4" "2126fdab7c069f6d" [
    express .provider .duty .user [.«依法告知情况影响处置防范建议和补救措施»] { required := [.«获悉个人信息安全事件»] },
    express .provider .duty .user [.«合理有效公告»] { required := [.«获悉个人信息安全事件», .«难以逐一告知»] },
    express .provider .duty .authority [.«按要求报告处置情况»] { required := [.«获悉个人信息安全事件», .«监管要求»] }]

-- 存储 · 平台对应的效果为信息专库保存且多维度管理安全
def paragraph_8865 : Clause :=
  clause 8865 "7.5" "4424b6582faa5618" [
    express .provider .effect .user [.«信息专库保存且多维度管理安全»]]

-- 查阅 · 需查阅且客户端有自助查阅时，用户可登录自助查阅账号个人信息
def paragraph_8989 : Clause :=
  clause 8989 "8.1.1" "81938495a5a8ac13" [
    express .user .permission .provider [.«登录自助查阅账号个人信息»] { required := [.«需查阅», .«客户端有自助查阅»] },
    express .user .permission .provider [.«依所列第十三条联系申请查阅»]
      { required := [.«需查阅»],
        excluded := [.«客户端有自助查阅»] }]
    (needs := ["第十三条联系方式未定位"])

-- 复制 · 需复制且客户端有自助复制时，用户可登录自助复制
def paragraph_9132 : Clause :=
  clause 9132 "8.1.2" "ef47d91841bb54b1" [
    express .user .permission .provider [.«登录自助复制»] { required := [.«需复制», .«客户端有自助复制»] },
    express .user .permission .provider [.«依所列第十三条联系申请复制»]
      { required := [.«需复制»],
        excluded := [.«客户端有自助复制»] }]
    (needs := ["第十三条联系方式未定位"])

-- 转移 · 需转移时，用户可依所列第十三条联系申请转移至指定第三方
def paragraph_9274 : Clause :=
  clause 9274 "8.1.3" "cc61711dc1c29d81" [
    express .user .permission .provider [.«依所列第十三条联系申请转移至指定第三方»]
      { required := [.«需转移»] }]
    (needs := ["第十三条联系方式未定位"])

-- 更正 · 客户端有自助修改，信息变化或希望补充时，用户可登录自助更正补充
def paragraph_9349 : Clause :=
  clause 9349 "8.2.1" "5f02e7744b1408a9" [
    express .user .permission .provider [.«登录自助更正补充»]
      { required := [.«客户端有自助修改»],
        alternatives := [.«信息变化», .«希望补充»] },
    express .user .permission .provider [.«依所列第十三条联系申请更正补充»]
      { excluded := [.«客户端有自助修改»],
        alternatives := [.«信息变化», .«希望补充»] }]
    (needs := ["第十三条联系方式未定位"])

-- 删除 · 符合个保法第四十七条情形或下列任一事由时，用户可依所列第十三条联系申请删除
def paragraph_9541 : Clause :=
  clause 9541 "8.3.1" "63e2e0e6068d5561" [
    express .user .permission .provider [.«依所列第十三条联系申请删除»]
      { alternatives := [.«符合个保法第四十七条情形», .«下列任一事由»] }]
    (needs := ["第十三条联系方式未定位", "个人信息保护法第四十七条"])

-- 违法 · 处理违法时，用户可依所列第十三条联系申请删除
def paragraph_9617 : Clause :=
  clause 9617 "8.3.1.1" "2d1cdfa959e72c1e" [
    express .user .permission .provider [.«依所列第十三条联系申请删除»]
      { required := [.«处理违法»] }] (sources := [9541])

-- 同意 · 收集使用未获明确同意时，用户可依所列第十三条联系申请删除
def paragraph_9646 : Clause :=
  clause 9646 "8.3.1.2" "f9f6ed3a826a0ce1" [
    express .user .permission .provider [.«依所列第十三条联系申请删除»]
      { required := [.«收集使用未获明确同意»] }] (sources := [9541])

-- 违反 · 处理严重违反约定时，用户可依所列第十三条联系申请删除
def paragraph_9682 : Clause :=
  clause 9682 "8.3.1.3" "e957bc32a4524641" [
    express .user .permission .provider [.«依所列第十三条联系申请删除»]
      { required := [.«处理严重违反约定»] }] (sources := [9541])

-- 停用 · 不再使用菜鸟服务或按流程完成注销时，用户可依所列第十三条联系申请删除
def paragraph_9715 : Clause :=
  clause 9715 "8.3.1.4" "cd970097f0e5e67c" [
    express .user .permission .provider [.«依所列第十三条联系申请删除»]
      { alternatives := [.«不再使用菜鸟服务», .«按流程完成注销»] }] (sources := [9541])

-- 终止 · 永久不再供产品或服务时，用户可依所列第十三条联系申请删除
def paragraph_9758 : Clause :=
  clause 9758 "8.3.1.5" "1093788e5178bd32" [
    express .user .permission .provider [.«依所列第十三条联系申请删除»]
      { required := [.«永久不再供产品或服务»] }] (sources := [9541])

-- 下游 · 决定响应删除，排除法律法规另有规定或接收者独立获得授权时，平台尽力通知接收主体并要求及时删除
def paragraph_9785 : Clause :=
  clause 9785 "8.3.2" "507576d0e0360137" [
    express .provider .effort .user [.«通知接收主体并要求及时删除»]
      { required := [.«决定响应删除»],
        excluded := [.«法律法规另有规定», .«接收者独立获得授权»] }]

-- 备份 · 相关信息已删除时，平台可能无法立即清除备份因法律和安全技术
def paragraph_9870 : Clause :=
  clause 9870 "8.3.3" "12210f4c491c9356" [
    express .provider .possibility .user [.«无法立即清除备份因法律和安全技术»] { required := [.«相关信息已删除»] },
    express .provider .duty .user [.«安全存储隔离后续处理直至可清除或匿名»] { required := [.«备份不能立即清除»] },
    express .provider .duty .user [.«仅存储和必要安全保护»] { required := [.«技术上难以删除»] }]

-- 撤回 · 客户端有自助权限管理时，用户可自助开关定位相机等权限
def paragraph_10025 : Clause :=
  clause 10025 "8.4.1" "30cc1ac201166f40" [
    express .user .permission .provider [.«自助开关定位相机等权限»] { required := [.«客户端有自助权限管理»] },
    express .user .permission .provider [.«依所列第十三条联系申请管理权限»] { excluded := [.«客户端有自助权限管理»] },
    express .provider .effect .user [.«不能继续供对应服务且不影响此前处理»] { required := [.«撤回同意或授权»] },
    express .provider .duty .user [.«不再处理相应个人信息»]
      { required := [.«撤回同意或授权»] }]
    (needs := ["第十三条联系方式未定位"])

-- 注销 · 客户端有自助注销时，用户可自助注销
def paragraph_10291 : Clause :=
  clause 10291 "8.5.1" "bf3e9c785a496fc6" [
    express .user .permission .provider [.«自助注销»] { required := [.«客户端有自助注销»] },
    express .user .permission .provider [.«直接向所列邮箱申请注销»] { excluded := [.«客户端有自助注销»] },
    express .provider .duty .user [.«停供产品服务并依法删除或匿名化»]
      { required := [.«注销完成»] }]
    (needs := ["第十二条列示的同一邮箱"])

-- 解释 · 政策有疑问时，用户可依所列第十三条联系要求解释
def paragraph_10493 : Clause :=
  clause 10493 "8.6.1" "dd07c2a5880db50e" [
    express .user .permission .provider [.«依所列第十三条联系要求解释»]
      { required := [.«政策有疑问»] }]
    (needs := ["第十三条联系方式未定位"])

-- 死者 · 认为平台处理已故近亲属信息且为本人合法正当利益，排除生前另有安排时，用户可依所列第十三条联系主张查阅复制更正删除等
def paragraph_10570 : Clause :=
  clause 10570 "8.7.1" "679726566f898616" [
    express .user .permission .provider [.«依所列第十三条联系主张查阅复制更正删除等»]
      { required := [.«认为平台处理已故近亲属信息», .«为本人合法正当利益»],
        excluded := [.«生前另有安排»] }]
    (needs := ["第十三条联系方式未定位"])

-- 材料 · 行使去世用户信息权利时，用户可能需依流程提供双方身份证明死亡关系证明及权利类型目的
def paragraph_10687 : Clause :=
  clause 10687 "8.7.2" "4328ed9883cb7719" [
    express .user .possibility .provider [.«需依流程提供双方身份证明死亡关系证明及权利类型目的»]
      { required := [.«行使去世用户信息权利»] }] (sources := [10570])
    (needs := ["指定流程或客服提示"])

-- 答复 · 编号读与按联系主题定位分读
def paragraph_10846 : Clause :=
  clause 10846 "8.8.1" "06ec0fde9a432e1e" [
    express .provider .duty .user [.«十五工作日内答复»]
      { required := [.«有权主体提出个人信息要求», .«经所列第十三条直接联系»] } (reading := .printedReference),
    express .provider .duty .user [.«十五工作日内答复»]
      { required := [.«有权主体提出个人信息要求», .«经第十二条直接联系»] } (reading := .currentParagraph)]
    (needs := ["第十三条联系方式未定位", "第十二条联系菜鸟"])

-- 核验 · 提出个人信息请求时，平台可能先验证身份再处理含要求书面请求
def paragraph_10967 : Clause :=
  clause 10967 "8.8.2" "9b6dcb53d5e1fc7e" [
    express .provider .possibility .user [.«先验证身份再处理含要求书面请求»] { required := [.«提出个人信息请求»] }]

-- 成本 · 请求合理时，平台对应的效果为原则上不收费
def paragraph_11053 : Clause :=
  clause 11053 "8.8.3" "fef89432014d5366" [
    express .provider .effect .user [.«原则上不收费»] { required := [.«请求合理»] },
    express .provider .power .user [.«酌情收费»] { required := [.«多次重复», .«超出合理限度»] },
    express .provider .possibility .user [.«拒绝请求»]
      { alternatives := [.«与身份无直接关联», .«无理重复», .«过多技术», .«危及他人合法权益», .«不切实际», .«法规允许不处理»] }]

-- 标识 · 访问客户端或使用服务时，平台可能以浏览器或应用本地存储等识别以免重复输入和判断安全
def paragraph_11266 : Clause :=
  clause 11266 "9.1.1" "18cb0c4674388306" [
    express .provider .possibility .user [.«以浏览器或应用本地存储等识别以免重复输入和判断安全»]
      { alternatives := [.«访问客户端», .«使用服务»] }]

-- 拒绝 · 平台对应的效果为部分服务依赖Cookie
def paragraph_11418 : Clause :=
  clause 11418 "9.1.2" "5cd25aea3cdceaf6" [
    express .provider .effect .user [.«部分服务依赖Cookie»],
    express .user .permission .provider [.«调整或拒绝存储»] { required := [.«浏览器或附加服务支持»] },
    express .provider .possibility .user [.«影响安全访问使用»]
      { required := [.«调整或拒绝Cookie»] }]
    (needs := ["所列Cookie说明"])

-- 信标 · 平台对应的效果为收集浏览地址来源停留时间环境及显示设定等
def paragraph_11581 : Clause :=
  clause 11581 "@11581" "da8888bc91775f88" [
    express .provider .effect .user [.«收集浏览地址来源停留时间环境及显示设定等»]]

-- 同类 · 平台对应的效果为另用信标像素标签及ETag等
def paragraph_11749 : Clause :=
  clause 11749 "@11749" "e82b1415bac5eac4" [
    express .provider .effect .user [.«另用信标像素标签及ETag等»]]

-- 邮件 · 点击相应链接时，平台对应的效果为跟踪邮件内链接点击用于了解偏好并改善服务
def paragraph_11792 : Clause :=
  clause 11792 "@11792" "a3307728a26ef4df" [
    express .provider .effect .user [.«跟踪邮件内链接点击用于了解偏好并改善服务»] { required := [.«点击相应链接»] },
    express .provider .possibility .user [.«通过像素知悉是否打开»],
    express .user .permission .provider [.«随时退订寄信名单»] { required := [.«不愿被追踪»] }]

-- 标签 · 平台可能以ETag记录身份并了解改善服务
def paragraph_11972 : Clause :=
  clause 11972 "@11972" "5fd0cb72a6326ad7" [
    express .provider .possibility .user [.«以ETag记录身份并了解改善服务»],
    express .user .permission .provider [.«通过浏览器设置清缓存»] { required := [.«浏览器支持»] },
    express .user .possibility .provider [.«体验受影响»] { required := [.«停用ETag»] }]

-- 组件 · 平台对应的效果为为推送分享地图等嵌入合作方组件
def paragraph_12201 : Clause :=
  clause 12201 "@12201" "ce576c9775b9c7a4" [
    express .provider .effect .user [.«为推送分享地图等嵌入合作方组件»],
    express .provider .duty .user [.«严格安全检测并约定数据保护措施»]] (needs := ["授权合作伙伴SDK详情"])

-- 未成年 · 未成年人被建议不建议使用
def paragraph_12406 : Clause :=
  clause 12406 "10.1" "db3eebc5c7c9ee66" [
    express .minor .advice .provider [.«不建议使用»],
    express .minor .ban .provider [.«注册或发送个人信息»] { excluded := [.«所在地法允许»] },
    express .minor .ban .provider [.«注册或发送个人信息»] { excluded := [.«监护人同意»] },
    express .user .advice .provider [.«联系菜鸟»] { required := [.«认为不当持有未成年人信息»] }]

-- 监护 · 未成年人应请父母或监护人阅读、使用或提供前征得家长或监护人同意
def paragraph_12518 : Clause :=
  clause 12518 "10.2" "0ebe0c578a2cf888" [
    express .minor .duty .provider [.«请父母或监护人阅读», .«使用或提供前征得家长或监护人同意»],
    express .provider .ban .user [.«使用共享转让披露未成年信息»]
      { required := [.«监护同意使用所收»],
        excluded := [.«法律允许», .«家长或监护人明确同意», .«保护未成年人必要»] }]

-- 变更 · 平台可能不时变更政策
def paragraph_12681 : Clause :=
  clause 12681 "11.1" "dddf23ced5ef663c" [
    express .provider .possibility .user [.«不时变更政策»],
    express .provider .duty .user [.«在客户端公告或适用服务公布»] { required := [.«政策变更»] },
    express .provider .duty .user [.«更显著通知含推送弹窗»] { required := [.«政策重大变更»] }]

-- 范围 · 以下重大变更为非穷尽列举
def paragraph_12811 : Clause :=
  clause 12811 "11.1@12811" "08fee8a320d01a29" [] (sources := [12681]) (reason := "以下重大变更为非穷尽列举")

-- 模式 · 服务模式重大变化含目的类型方式时，平台应更显著通知含推送弹窗
def paragraph_12825 : Clause :=
  clause 12825 "11.1.1" "a09f4c5f96534c91" [
    express .provider .duty .user [.«更显著通知含推送弹窗»]
      { required := [.«服务模式重大变化含目的类型方式»] }] (sources := [12681])

-- 控制 · 控制权重大变化时，平台应更显著通知含推送弹窗
def paragraph_12880 : Clause :=
  clause 12880 "11.1.2" "4390b8c2c6f4725c" [
    express .provider .duty .user [.«更显著通知含推送弹窗»] { required := [.«控制权重大变化»] }] (sources := [12681])

-- 对象 · 共享转让公开披露主要对象改变时，平台应更显著通知含推送弹窗
def paragraph_12922 : Clause :=
  clause 12922 "11.1.3" "128a1e6a48e217c2" [
    express .provider .duty .user [.«更显著通知含推送弹窗»]
      { required := [.«共享转让公开披露主要对象改变»] }] (sources := [12681])

-- 权利 · 权利及行使方式重大变化时，平台应更显著通知含推送弹窗
def paragraph_12954 : Clause :=
  clause 12954 "11.1.4" "82df766e16eaad4f" [
    express .provider .duty .user [.«更显著通知含推送弹窗»]
      { required := [.«权利及行使方式重大变化»] }] (sources := [12681])

-- 部门 · 安全部门联络或投诉渠道改变时，平台应更显著通知含推送弹窗
def paragraph_12989 : Clause :=
  clause 12989 "11.1.5" "1bcd00707ac1569e" [
    express .provider .duty .user [.«更显著通知含推送弹窗»]
      { required := [.«安全部门联络或投诉渠道改变»] }] (sources := [12681])

-- 其他 · 可能重大影响个人信息权益的其他变化时，平台应更显著通知含推送弹窗
def paragraph_13029 : Clause :=
  clause 13029 "11.1.6" "cbfdc4d8467901ae" [
    express .provider .duty .user [.«更显著通知含推送弹窗»]
      { required := [.«可能重大影响个人信息权益的其他变化»] }] (sources := [12681])

-- 历史 · 用户可首页查阅旧版本
def paragraph_13060 : Clause :=
  clause 13060 "11.1.6@13060" "dc4a7ebcd08ae38a" [
    express .user .permission .provider [.«首页查阅旧版本»]] (needs := ["历史版本"])

-- 联系 · 用户可通过本条方式联系
def paragraph_13097 : Clause :=
  clause 13097 "12.1" "82174c9f4a602612" [
    express .user .permission .provider [.«通过本条方式联系»],
    express .provider .duty .user [.«十五工作日内答复»] { required := [.«依所列方式提出请求»] }]

-- 咨询 · 有疑问意见或建议时，用户可官方客服或官网方式联系
def paragraph_13135 : Clause :=
  clause 13135 "12.1.(一)" "ed5bf684c5968141" [
    express .user .permission .provider [.«官方客服或官网方式联系»]
      { required := [.«有疑问意见或建议»] }] (sources := [13097])
    (needs := ["官网联系页"])

-- 权利 · 用户可向个人信息保护负责人发权利通知及材料
def paragraph_13203 : Clause :=
  clause 13203 "12.1.(二)" "6ecae61b0dea0c30" [
    express .user .permission .provider [.«向个人信息保护负责人发权利通知及材料»]] (sources := [13097])

-- 邮寄 · 用户可按列明地址发送权利材料
def paragraph_13246 : Clause :=
  clause 13246 "12.1.a" "dbb81e835aa7f8c0" [
    express .user .permission .provider [.«按列明地址发送权利材料»]] (sources := [13203])

-- 邮箱 · 用户可按列明邮箱发送权利材料
def paragraph_13292 : Clause :=
  clause 13292 "12.1.b" "597908799b6576de" [
    express .user .permission .provider [.«按列明邮箱发送权利材料»]] (sources := [13203])

-- 提交 · 用户被建议尽量表明身份并说明事实
def paragraph_13338 : Clause :=
  clause 13338 "12.1@13338" "06c0c81c4312baee" [
    express .user .advice .provider [.«尽量表明身份并说明事实»],
    express .user .permission .provider [.«通过所列链接提交个人信息请求»],
    express .provider .possibility .user [.«不回复»]
      { required := [.«与政策或个人信息权利无关»] }] (sources := [13097])
    (needs := ["个人信息请求链接"])

-- 诉讼 · 对回复不满意时，用户可向被告住所地有管辖权法院起诉
def paragraph_13418 : Clause :=
  clause 13418 "12.1.(三)" "4524884f90c362c8" [
    express .user .permission .provider [.«向被告住所地有管辖权法院起诉»]
      { required := [.«对回复不满意»] }] (sources := [13097])

-- 不能响应 · 下列为依法无法响应的情形，区分回复和实质满足
def paragraph_13492 : Clause :=
  clause 13492 "12.2" "d4b268a11b4a3776" [] (reason := "下列为依法无法响应的情形，区分回复和实质满足")

-- 安全 · 涉国家或国防安全时，平台对应的效果为无法响应请求
def paragraph_13529 : Clause :=
  clause 13529 "12.2.1" "663992f9e8db8220" [
    express .provider .effect .user [.«无法响应请求»] { required := [.«涉国家或国防安全»] }] (sources := [13492])

-- 公共 · 涉公共安全卫生或重大公益时，平台对应的效果为无法响应请求
def paragraph_13551 : Clause :=
  clause 13551 "12.2.2" "b30f9c68dd64a289" [
    express .provider .effect .user [.«无法响应请求»]
      { required := [.«涉公共安全卫生或重大公益»] }] (sources := [13492])

-- 司法 · 涉侦查起诉审判执行时，平台对应的效果为无法响应请求
def paragraph_13580 : Clause :=
  clause 13580 "12.2.3" "8f92904937b0b349" [
    express .provider .effect .user [.«无法响应请求»] { required := [.«涉侦查起诉审判执行»] }] (sources := [13492])

-- 滥用 · 充分证据恶意或滥用时，平台对应的效果为无法响应请求
def paragraph_13609 : Clause :=
  clause 13609 "12.2.4" "4f5c3f0ff66dbcfe" [
    express .provider .effect .user [.«无法响应请求»] { required := [.«充分证据恶意或滥用»] }] (sources := [13492])

-- 损害 · 响应会严重损害合法权益时，平台对应的效果为无法响应请求
def paragraph_13643 : Clause :=
  clause 13643 "12.2.5" "bab3882e15a6c7de" [
    express .provider .effect .user [.«无法响应请求»]
      { required := [.«响应会严重损害合法权益»] }] (sources := [13492])

-- 秘密 · 涉及商业秘密时，平台对应的效果为无法响应请求
def paragraph_13682 : Clause :=
  clause 13682 "12.2.6" "bb0301b39c36c0ea" [
    express .provider .effect .user [.«无法响应请求»] { required := [.«涉及商业秘密»] }] (sources := [13492])

-- 主体 · 列举网络用户端运营或服务主体，含杭州菜鸟供应链管理有限公司
def paragraph_13705 : Clause :=
  clause 13705 "1.1@13705" "2747bdebcf6caa3f" [] (reason := "列举网络用户端运营或服务主体，含杭州菜鸟供应链管理有限公司")

-- 入口 · 网站应用小程序等用户端，含菜鸟点我达等
def paragraph_13909 : Clause :=
  clause 13909 "1.2@13909" "1a2660e030078542" [] (reason := "网站应用小程序等用户端，含菜鸟点我达等")

-- 设备 · 平台对应的效果为设备标识应用系统网络等以实际收集为准
def paragraph_14064 : Clause :=
  clause 14064 "1.3" "c8ed1cd770e0946f" [
    express .provider .effect .user [.«设备标识应用系统网络等以实际收集为准»]]

-- 关联 · 参照最新年报，明列阿里和淘宝平台运营主体与支付宝
def paragraph_14255 : Clause :=
  clause 14255 "1.4" "bbe1e252dd1faae7" [] (needs := ["集团最新年报"]) (reason := "参照最新年报，明列阿里和淘宝平台运营主体与支付宝")

-- 定义 · 排除另有约定时，双方对应的效果为术语同服务协议
def paragraph_14360 : Clause :=
  clause 14360 "1.5" "89378dcf7ab963fd" [
    express .parties .effect .provider [.«术语同服务协议»]
      { excluded := [.«另有约定»] }]
    (needs := ["菜鸟网络服务协议@ACM"])

def agreement : Agreement where
  version := "alibaba-cainiao-basicprivacy-cn-74164545a66f6a30"
  operator := "菜鸟网络及其关联公司，按具体基本功能识别"
  clauses := [
    paragraph_54, paragraph_72, paragraph_90, paragraph_106,
    paragraph_333, paragraph_468, paragraph_615, paragraph_668,
    paragraph_680, paragraph_718, paragraph_921, paragraph_1154,
    paragraph_1258, paragraph_1279, paragraph_1360, paragraph_1666,
    paragraph_1780, paragraph_2050, paragraph_2198, paragraph_2430,
    paragraph_2598, paragraph_2765, paragraph_2899, paragraph_3127,
    paragraph_3155, paragraph_3434, paragraph_3662, paragraph_3786,
    paragraph_3905, paragraph_4048, paragraph_4201, paragraph_4311,
    paragraph_4398, paragraph_4510, paragraph_4660, paragraph_4732,
    paragraph_4828, paragraph_4896, paragraph_5005, paragraph_5112,
    paragraph_5175, paragraph_5284, paragraph_5366, paragraph_5384,
    paragraph_5696, paragraph_5797, paragraph_5846, paragraph_5923,
    paragraph_5998, paragraph_6028, paragraph_6064, paragraph_6258,
    paragraph_6440, paragraph_6506, paragraph_6549, paragraph_6596,
    paragraph_6641, paragraph_6679, paragraph_6713, paragraph_6830,
    paragraph_6855, paragraph_6894, paragraph_7009, paragraph_7051,
    paragraph_7072, paragraph_7100, paragraph_7135, paragraph_7177,
    paragraph_7200, paragraph_7243, paragraph_7346, paragraph_7475,
    paragraph_7632, paragraph_7842, paragraph_8046, paragraph_8352,
    paragraph_8522, paragraph_8676, paragraph_8865, paragraph_8989,
    paragraph_9132, paragraph_9274, paragraph_9349, paragraph_9541,
    paragraph_9617, paragraph_9646, paragraph_9682, paragraph_9715,
    paragraph_9758, paragraph_9785, paragraph_9870, paragraph_10025,
    paragraph_10291, paragraph_10493, paragraph_10570, paragraph_10687,
    paragraph_10846, paragraph_10967, paragraph_11053, paragraph_11266,
    paragraph_11418, paragraph_11581, paragraph_11749, paragraph_11792,
    paragraph_11972, paragraph_12201, paragraph_12406, paragraph_12518,
    paragraph_12681, paragraph_12811, paragraph_12825, paragraph_12880,
    paragraph_12922, paragraph_12954, paragraph_12989, paragraph_13029,
    paragraph_13060, paragraph_13097, paragraph_13135, paragraph_13203,
    paragraph_13246, paragraph_13292, paragraph_13338, paragraph_13418,
    paragraph_13492, paragraph_13529, paragraph_13551, paragraph_13580,
    paragraph_13609, paragraph_13643, paragraph_13682, paragraph_13705,
    paragraph_13909, paragraph_14064, paragraph_14255, paragraph_14360]

end Lean4Terms.Corporations.Alibaba.Cainiao.CN.BasicPrivacy.Effective20240612H74164545
