import Lean4Terms.Domains.Terms.Agreement

namespace Lean4Terms.Corporations.Alibaba.Quark.CN.PCPrivacy.Effective20250101He9e2d559

open Lean4Terms.Agreements

-- 更新 · 说明十二月二十五日细化功能及相应处理信息
def paragraph_64 : Clause :=
  clause 64 "@64" "5825649a6967308a" [] (reason := "说明十二月二十五日细化功能及相应处理信息")

-- 目的 · 平台应依法采取安全保护措施
def paragraph_147 : Clause :=
  clause 147 "@147" "1589a62bc1145a52" [
    express .provider .duty .user [.«依法采取安全保护措施»]]

-- 阅读 · 用户应先细读理解重点条款并同意后使用
def paragraph_357 : Clause :=
  clause 357 "@357" "dc6f4fbb7bf2a285" [
    express .user .duty .provider [.«先细读理解重点条款并同意后使用»],
    express .provider .effort .user [.«通俗解释术语»],
    express .provider .duty .user [.«即时告知及更新说明收集范围目的和授权方式»] { required := [.«特定场景»] },
    express .parties .effect .provider [.«即时告知和更新说明并入同效»],
    express .user .permission .provider [.«联系咨询建议»]]

-- 范围 · 双方对应的效果为适用于电脑客户端浏览器插件网页及未来形态
def paragraph_735 : Clause :=
  clause 735 "@735" "dd5bf5c099c40da6" [
    express .parties .effect .provider [.«适用于电脑客户端浏览器插件网页及未来形态»],
    express .provider .priority .user [.«专门隐私政策优先»]
      { required := [.«功能另有单独隐私政策»] }
      (takesPriority := ["单独隐私政策"]),
    express .parties .effect .provider [.«未尽事项适用本政策»] { required := [.«功能另有单独隐私政策»] },
    express .parties .effect .provider [.«其他第三方服务适用另行说明规则»]
      { excluded := [.«本政策已说明活动»] }]
    (needs := ["单独隐私政策", "第三方个人信息规则"])

-- 分类 · 收集分基本必要和附加可选两类
def paragraph_946 : Clause :=
  clause 946 "@946" "0fc8d9b5352f63e4" [] (reason := "收集分基本必要和附加可选两类")

-- 必要 · 提供基本功能或履行法定义务时，用户应授权收集使用必要信息
def paragraph_991 : Clause :=
  clause 991 "1" "fae54812b9251550" [
    express .user .duty .provider [.«授权收集使用必要信息»] { alternatives := [.«提供基本功能», .«履行法定义务»] },
    express .user .effect .provider [.«无法正常使用相应服务»] { required := [.«拒供必要信息»] }] (sources := [946])

-- 可选 · 用户可单独选择是否同意附加功能信息收集使用
def paragraph_1077 : Clause :=
  clause 1077 "2" "aa941d3b80febc7a" [
    express .user .permission .provider [.«单独选择是否同意附加功能信息收集使用»],
    express .user .effect .provider [.«无法正常使用或达到预期效果且基本功能不受影响»]
      { required := [.«拒供附加信息»] }] (sources := [946])

-- 差异 · 双方对应的效果为功能与收集类型范围依具体产品功能
def paragraph_1177 : Clause :=
  clause 1177 "2@1177" "d8b0a6a3eb3d02ae" [
    express .parties .effect .provider [.«功能与收集类型范围依具体产品功能»]]

-- 引入 · 下列为具体服务场景
def paragraph_1309 : Clause :=
  clause 1309 "2@1309" "a7519d2fe8f88c6e" [] (reason := "下列为具体服务场景")

-- 登录 · 用户可短信验证或夸克应用扫码登录
def paragraph_1346 : Clause :=
  clause 1346 "@1346" "fd9b05ab46509314" [
    express .user .permission .provider [.«短信验证或夸克应用扫码登录»],
    express .user .duty .provider [.«提供手机号»] { required := [.«手机号注册登录»] },
    express .user .effect .provider [.«不能使用依账号功能仍能浏览搜索»] { required := [.«拒供手机号»] },
    express .provider .effect .user [.«云同步网盘AI工具等需夸克账号»]]

-- 核验 · 使用特定需验身功能时，平台对应的效果为收集相关信息验身
def paragraph_1488 : Clause :=
  clause 1488 "@1488" "99589cf91adc7e91" [
    express .provider .effect .user [.«收集相关信息验身»] { required := [.«使用特定需验身功能»] },
    express .provider .possibility .user [.«收集姓名证件号等核验找回夸克号»] { required := [.«使用找回夸克账号功能»] }]

-- 搜索 · 使用夸克AI搜索时，平台对应的效果为收集搜索词浏览记录时间次数部分本地暂存并展示结果历史
def paragraph_1655 : Clause :=
  clause 1655 "@1655" "8a025d6c70ff6ae6" [
    express .provider .effect .user [.«收集搜索词浏览记录时间次数部分本地暂存并展示结果历史»] { required := [.«使用夸克AI搜索»] }]

-- 问答 · 用户可通过搜索框输入文本指令
def paragraph_1765 : Clause :=
  clause 1765 "@1765" "3c06b824e5a05e31" [
    express .user .permission .provider [.«通过搜索框输入文本指令»],
    express .provider .effect .user [.«自动接收输入供智能问答会话»] { required := [.«输入搜索信息»] }]

-- 网页 · 使用网页浏览时，平台对应的效果为收集网址时间点击记录和设备服务日志
def paragraph_1855 : Clause :=
  clause 1855 "@1855" "3421db11b70cb769" [
    express .provider .effect .user [.«收集网址时间点击记录和设备服务日志»] { required := [.«使用网页浏览»] }]

-- 无痕 · 使用无痕模式时，平台不得本地记录搜索浏览历史Cookie网站缓存和表单
def paragraph_1989 : Clause :=
  clause 1989 "@1989" "728c2ee3045c2c6f" [
    express .provider .ban .user [.«本地记录搜索浏览历史Cookie网站缓存和表单»] { required := [.«使用无痕模式»] },
    express .provider .effect .user [.«服务器仍收集服务日志»] { required := [.«使用无痕模式»] },
    express .external .possibility .provider [.«目标网站或服务商仍看到活动记录»] { required := [.«使用无痕模式»] },
    express .provider .effect .user [.«以相关信息优化浏览搜索»],
    express .provider .ban .user [.«用于搜索浏览无关目的»] { excluded := [.«用户授权»] }]

-- 快捷 · 应用后台运行时，用户可快捷键调用桌面工具栏
def paragraph_2196 : Clause :=
  clause 2196 "1@2196" "e837b2c685cdc1c4" [
    express .user .permission .provider [.«快捷键调用桌面工具栏»] { required := [.«应用后台运行»] },
    express .provider .ban .user [.«读取隐私信息»] { required := [.«快捷键调用桌面工具栏»] },
    express .user .permission .provider [.«经AI搜索和工具设置开关»]]

-- 划词 · 后台运行且已选文本时，用户可使用搜索翻译解读润色改写扩写工具
def paragraph_2303 : Clause :=
  clause 2303 "2@2303" "0fff7d4ad9b064a7" [
    express .user .permission .provider [.«使用搜索翻译解读润色改写扩写工具»] { required := [.«后台运行», .«已选文本»] },
    express .provider .effect .user [.«收集所选文本»] { required := [.«主动用划词工具»] },
    express .provider .ban .user [.«收集所选文本»] { excluded := [.«主动用划词工具»] },
    express .user .permission .provider [.«通过设置或工具栏停用划词»]]

-- 文件 · 已登录时，用户可总结翻译文档文本
def paragraph_2489 : Clause :=
  clause 2489 "3" "fb7747a3140b14d7" [
    express .user .permission .provider [.«总结翻译文档文本»] { required := [.«已登录»] },
    express .user .duty .provider [.«输入文本链接指令上传文档到服务端»] { required := [.«使用AI文件总结»] },
    express .user .permission .provider [.«最近记录删除文件总结记录»]]

-- 演示 · 已登录时，用户可创建演示文稿
def paragraph_2646 : Clause :=
  clause 2646 "4" "9bfe32ab75588e8f" [
    express .user .permission .provider [.«创建演示文稿»] { required := [.«已登录»] },
    express .user .duty .provider [.«输入文本风格指令上传文档到服务端»] { required := [.«使用AI演示»] },
    express .user .permission .provider [.«我的演示文稿删除创建内容»]]

-- 简历 · 已登录时，用户可创建AI简历
def paragraph_2774 : Clause :=
  clause 2774 "5" "fa554f7d18fd9144" [
    express .user .permission .provider [.«创建AI简历»] { required := [.«已登录»] },
    express .user .permission .provider [.«按提示输入意向教育实习工作联系方式等»] { required := [.«使用AI简历»] },
    express .provider .ban .user [.«将简历资料用于无关用途»] { required := [.«使用AI简历»] }]

-- 视频 · 已登录时，用户可总结视频生成字幕摘要导出文稿课件
def paragraph_2930 : Clause :=
  clause 2930 "6" "fc027a3ce69c4151" [
    express .user .permission .provider [.«总结视频生成字幕摘要导出文稿课件»] { required := [.«已登录»] },
    express .user .duty .provider [.«上传本地或导入网盘视频»] { required := [.«使用AI视频总结»] },
    express .user .effect .provider [.«视频由本人控制管理»] { required := [.«使用AI视频总结»] }]

-- 文件 · 使用转换去水印提取文字等工具时，用户应上传文件
def paragraph_3065 : Clause :=
  clause 3065 "7" "31ae2e71277af303" [
    express .user .duty .provider [.«上传文件»] { required := [.«使用转换去水印提取文字等工具»] },
    express .provider .ban .user [.«文件用于无关目的»] { required := [.«使用转换去水印提取文字等工具»] },
    express .user .permission .provider [.«查上传记录改名删除并可改名下载删除转换文件»] { required := [.«完成功能»] }]

-- 插件 · 用户可从插件商店安装
def paragraph_3258 : Clause :=
  clause 3258 "8" "74b87e129c0cd11d" [
    express .user .permission .provider [.«从插件商店安装»],
    express .provider .possibility .user [.«收集浏览器版本点击等必要信息适配改进»] { required := [.«使用插件»] }]

-- 网盘 · 用户可选文件或文件夹上传并备份同步下载预览分享
def paragraph_3357 : Clause :=
  clause 3357 "1@3357" "5dc53ebf19e5eed5" [
    express .user .permission .provider [.«选文件或文件夹上传并备份同步下载预览分享»]]

-- 备份 · 用户可按文件夹设置开关自动备份
def paragraph_3463 : Clause :=
  clause 3463 "2@3463" "c84f0242cf3683e8" [
    express .user .permission .provider [.«按文件夹设置开关自动备份»],
    express .provider .effect .user [.«随网络和文件夹变化前后台合理频率自动上传»] { required := [.«开启自动备份»] },
    express .provider .ban .user [.«继续读取同步对应信息»] { required := [.«关闭自动备份»], excluded := [.«手动备份»] }]

-- 分享 · 用户可链接分享文件或文件夹并设期限密码、建群入群分享文件、查看历史取消分享
def paragraph_3697 : Clause :=
  clause 3697 "3@3697" "e5799589dfd365e6" [
    express .user .permission .provider [.«链接分享文件或文件夹并设期限密码», .«建群入群分享文件», .«查看历史取消分享»],
    express .provider .effect .user [.«展示文件信息头像昵称»] { required := [.«他人打开链接»] },
    express .provider .effect .user [.«保存群名简介成员昵称群设置并展示头像昵称»] { required := [.«使用群组»] }]

-- 对接 · 使用插件时，平台对应的效果为向插件开发者及技术方获取必要个人设备日志信息
def paragraph_3978 : Clause :=
  clause 3978 "1@3978" "0c694a59a88f2354" [
    express .provider .effect .user [.«向插件开发者及技术方获取必要个人设备日志信息»] { required := [.«使用插件»] }]

-- 活动 · 参加运营活动时，平台可能按页面收集身份联系信息供联系核验发奖
def paragraph_4065 : Clause :=
  clause 4065 "2@4065" "d4a4c8fd01547ea5" [
    express .provider .possibility .user [.«按页面收集身份联系信息供联系核验发奖»] { required := [.«参加运营活动»] },
    express .user .noDuty .provider [.«提供活动资料»] { excluded := [.«参加运营活动»] }]

-- 会员 · 购买会员服务时，平台对应的效果为平台或支付服务商收集订单完成支付
def paragraph_4219 : Clause :=
  clause 4219 "@4219" "194b14deba3b7312" [
    express .provider .effect .user [.«平台或支付服务商收集订单完成支付»]
      { required := [.«购买会员服务»] }]
    (needs := ["第三条支付"])

-- 受理 · 联系平台或申请售中售后或争议处理时，平台对应的效果为需要必要身份信息验身
def paragraph_4354 : Clause :=
  clause 4354 "@4354" "746cc5cf2da53808" [
    express .provider .effect .user [.«需要必要身份信息验身»] { alternatives := [.«联系平台», .«申请售中售后或争议处理»] },
    express .provider .possibility .user [.«保存沟通记录及材料»],
    express .provider .effect .user [.«使用账号和订单信息»]
      { alternatives := [.«咨询具体订单», .«投诉具体订单», .«建议具体订单»] }]

-- 质量 · 合理服务及改进需要时，平台可能使用客服及调查等其他信息
def paragraph_4562 : Clause :=
  clause 4562 "@4562" "c61e4182d0271807" [
    express .provider .possibility .user [.«使用客服及调查等其他信息»] { required := [.«合理服务及改进需要»] }]

-- 智能 · 平台对应的效果为深度学习问答语音并将沟通资料去标识、按记录改进智能客服
def paragraph_4635 : Clause :=
  clause 4635 "@4635" "dc29223d85cd8e60" [
    express .provider .effect .user [.«深度学习问答语音并将沟通资料去标识», .«按记录改进智能客服»],
    express .provider .effect .user [.«用沟通资料训练智能客服»] { required := [.«已去标识化», .«无法识别身份»] },
    express .provider .duty .user [.«显著提示»] { required := [.«使用智能客服»] }]

-- 消息 · 平台可能发送多类通知及短信电话弹窗页面商业推送
def paragraph_4794 : Clause :=
  clause 4794 "@4794" "0a088293c49fc613" [
    express .provider .possibility .user [.«发送多类通知及短信电话弹窗页面商业推送»],
    express .user .permission .provider [.«短信邮件客服退订关闭商业信息», .«跳过等关闭弹窗», .«设置插件网页智能推荐开关»]]

-- 营销 · 参加营销活动时，平台可能收集昵称头像联系收货订单浏览等级等供报名抽奖兑奖
def paragraph_5091 : Clause :=
  clause 5091 "@5091" "3028dcb201810407" [
    express .provider .possibility .user [.«收集昵称头像联系收货订单浏览等级等供报名抽奖兑奖»] { required := [.«参加营销活动»] },
    express .provider .duty .user [.«另告具体范围并征得同意»] { required := [.«参加营销活动»] }]

-- 联合 · 联合活动且已获同意时，平台对应的效果为与合办方共享必要信息或绑账号或同步进度
def paragraph_5216 : Clause :=
  clause 5216 "@5216" "5283eab08ff75cb2" [
    express .provider .effect .user [.«与合办方共享必要信息或绑账号或同步进度»] { required := [.«联合活动», .«已获同意»] }]

-- 剪贴 · 分享信息或接收分享或参加活动时，平台对应的效果为读取剪贴板判断口令分享码链接
def paragraph_5356 : Clause :=
  clause 5356 "@5356" "2461cb1904624d9d" [
    express .provider .effect .user [.«读取剪贴板判断口令分享码链接»]
      { alternatives := [.«分享信息», .«接收分享», .«参加活动»] },
    express .provider .ban .user [.«上传剪贴板内容»] { excluded := [.«本地识别出夸克相关指令»] },
    express .provider .ban .user [.«收集存储剪贴板其他信息»]]

-- 风险 · 平台对应的效果为收集设备服务日志
def paragraph_5527 : Clause :=
  clause 5527 "@5527" "5d8db8c4c83c9a1f" [
    express .provider .effect .user [.«收集设备服务日志»],
    express .group .effect .provider [.«收集设备服务日志»],
    express .provider .possibility .user [.«结合会员交易和合法共享必要资料风控核验»],
    express .provider .duty .user [.«依法采取必要记录审计分析处置措施»]]

-- 标识 · 平台可能发送Cookie等识别存储访问情况用于安全效率等
def paragraph_5823 : Clause :=
  clause 5823 "@5823" "623bb1d9184291d8" [
    express .provider .possibility .user [.«发送Cookie等识别存储访问情况用于安全效率等»],
    express .provider .ban .user [.«用Cookie作政策外目的»]]

-- 偏好 · 平台可能用Cookie展示内容或优化广告
def paragraph_6064 : Clause :=
  clause 6064 "@6064" "81588b29a5cd9d13" [
    express .provider .possibility .user [.«用Cookie展示内容或优化广告»],
    express .user .permission .provider [.«清缓存调整或拒收Cookie»] { required := [.«有相应浏览器功能»] },
    express .user .possibility .provider [.«依赖功能不可用»] { required := [.«修改Cookie设置»] },
    express .user .permission .provider [.«隐私设置开关第三方Cookie»]]

-- 他人 · 提供其他用户个人信息时，用户应事先获得合法授权
def paragraph_6278 : Clause :=
  clause 6278 "1@6278" "5a93e3ff3e6918da" [
    express .user .duty .provider [.«事先获得合法授权»] { required := [.«提供其他用户个人信息»] }]

-- 新用 · 改作政策未列用途或改变收集特定目的时，平台应事先获同意
def paragraph_6331 : Clause :=
  clause 6331 "2@6331" "a56e6ad4cd17db1c" [
    express .provider .duty .user [.«事先获同意»] { alternatives := [.«改作政策未列用途», .«改变收集特定目的»] }]

-- 训练 · 安全加密且严格去标识化且无法重新识别特定个人时，平台对应的效果为数据用于机器学习模型训练或分析挖掘保障体验辅助决策
def paragraph_6388 : Clause :=
  clause 6388 "3@6388" "1c51827d47a68f23" [
    express .provider .effect .user [.«数据用于机器学习模型训练或分析挖掘保障体验辅助决策»]
      { required := [.«安全加密», .«严格去标识化», .«无法重新识别特定个人»] }]

-- 合作 · 与合作方合作时，平台应遵守下列数据合作原则
def paragraph_6534 : Clause :=
  clause 6534 "@6534" "82e0e25d711f1a5a" [
    express .provider .duty .user [.«遵守下列数据合作原则»] { required := [.«与合作方合作»] }]

-- 必要 · 与合作方合作时，平台应合法基础目的正当并最小处理
def paragraph_6553 : Clause :=
  clause 6553 "1)" "7aa553b00d38a192" [
    express .provider .duty .user [.«合法基础目的正当并最小处理»]
      { required := [.«与合作方合作»] }] (sources := [6534])

-- 决定 · 与合作方合作时，平台应尊重用户知情与决定权
def paragraph_6606 : Clause :=
  clause 6606 "2)" "032cec4dfd1355d4" [
    express .provider .duty .user [.«尊重用户知情与决定权»] { required := [.«与合作方合作»] }] (sources := [6534])

-- 评估 · 与合作方合作时，平台应保障安全审查目的和能力要求遵约
def paragraph_6657 : Clause :=
  clause 6657 "3)" "d80adf539a5f4c98" [
    express .provider .duty .user [.«保障安全审查目的和能力要求遵约»]
      { required := [.«与合作方合作»] }] (sources := [6534])

-- 主体 · 合作方包含提供相应服务的关联方和第三方
def paragraph_6755 : Clause :=
  clause 6755 "@6755" "6d34cbdf12d38eb5" [] (reason := "合作方包含提供相应服务的关联方和第三方")

-- 委托 · 平台可能委托授权方代表服务或履职
def paragraph_6809 : Clause :=
  clause 6809 "@6809" "569ee21db1d7de10" [
    express .provider .possibility .user [.«委托授权方代表服务或履职»],
    express .provider .duty .user [.«仅限定目的委托且约束不得超范围»] { required := [.«委托处理»] },
    express .external .ban .provider [.«接触超出履职所需信息»] { required := [.«受托处理»] },
    express .external .duty .user [.«另获用户同意»] { required := [.«用于非委托目的»] }]

-- 共同 · 共同处理时，平台应签约定责合规保障安全
def paragraph_6989 : Clause :=
  clause 6989 "@6989" "b2c3f2ddd5250b6e" [
    express .provider .duty .user [.«签约定责合规保障安全»] { required := [.«共同处理»] }]

-- 支付 · 完成订单支付时，用户应使用支付宝或微信账号
def paragraph_7084 : Clause :=
  clause 7084 "1).A" "747e99c18d84588c" [
    express .user .duty .provider [.«使用支付宝或微信账号»] { required := [.«完成订单支付»] },
    express .provider .effect .user [.«通过SDK等安全方式与支付宝微信使用账号支付设备反洗钱必要信息»]
      { required := [.«完成订单支付»] }]

-- 工具 · 只列AI工具服务，不补合作方名称或数据范围
def paragraph_7208 : Clause :=
  clause 7208 "1).B" "0ff49f6a2bdf5c0b" [] (reason := "只列AI工具服务，不补合作方名称或数据范围")

-- 广告 · 采用行业通用安全技术时，平台对应的效果为委托投放覆盖效果数据处理
def paragraph_7228 : Clause :=
  clause 7228 "@7228" "250537161522c1c7" [
    express .provider .effect .user [.«委托投放覆盖效果数据处理»] { required := [.«采用行业通用安全技术»] },
    express .provider .ban .user [.«委托处理身份信息»] { required := [.«广告合作»] }]

-- 安全 · 保障用户安全时，第三方可能使用必要设备账号日志
def paragraph_7305 : Clause :=
  clause 7305 "3).A" "7742876ecd2c2a09" [
    express .external .possibility .provider [.«使用必要设备账号日志»] { required := [.«保障用户安全»] }]

-- 稳定 · 分析服务稳定性时，第三方可能使用服务和设备标识与应用安装使用信息
def paragraph_7379 : Clause :=
  clause 7379 "3).B" "4b8fafd474831da9" [
    express .external .possibility .provider [.«使用服务和设备标识与应用安装使用信息»] { required := [.«分析服务稳定性»] }]

-- 其他 · 平台可能委托基础设施分析客服商家会员等合作方
def paragraph_7455 : Clause :=
  clause 7455 "@7455" "65096c8c7ec8c16d" [
    express .provider .possibility .user [.«委托基础设施分析客服商家会员等合作方»]]

-- 接入 · 平台对应的效果为嵌入授权组件
def paragraph_7539 : Clause :=
  clause 7539 "@7539" "be44f604af894c4b" [
    express .provider .effect .user [.«嵌入授权组件»],
    express .provider .duty .user [.«严查接口和SDK并约定严格数据保护»]
      { required := [.«接入授权合作程序»],
        excluded := [.«合作方单独获同意»] }]

-- 详情 · 用户可查接入SDK详情
def paragraph_7713 : Clause :=
  clause 7713 "@7713" "fe64a6f69542e6ce" [
    express .user .permission .provider [.«查接入SDK详情»]] (needs := ["SDK详情"])

-- 转移 · 合并分立解散破产需转移时，平台应告知接收人名及联系信息
def paragraph_7739 : Clause :=
  clause 7739 "@7739" "d6751f5bcdd06116" [
    express .provider .duty .user [.«告知接收人名及联系信息»] { required := [.«合并分立解散破产需转移»] },
    express .external .duty .user [.«延续政策法定义务»] { required := [.«接收转移信息»] },
    express .external .duty .user [.«重新获同意»]
      { required := [.«接收转移信息»],
        alternatives := [.«改变处理目的», .«改变处理方式»] }]

-- 披露 · 排除满足主动选择及单独同意条件或确定违法或严重违约违规或为保护用户公众人身财产安全时，平台不得公开披露个人信息
def paragraph_7851 : Clause :=
  clause 7851 "@7851" "b65aca31ffb9ce5c" [
    express .provider .ban .user [.«公开披露个人信息»]
      { excluded := [.«满足主动选择及单独同意条件», .«确定违法或严重违约违规», .«为保护用户公众人身财产安全»] }]
    (needs := ["本节披露条件与无需同意情形"])

-- 选择 · 满足主动选择及单独同意条件时，平台可能公开披露个人信息
def paragraph_7874 : Clause :=
  clause 7874 "1@7874" "e7534fa61f236708" [
    express .provider .possibility .user [.«公开披露个人信息»]
      { required := [.«满足主动选择及单独同意条件»] }] (sources := [7851])

-- 安全 · 确定违法或严重违约违规或为保护用户公众人身财产安全时，平台可能公开披露个人信息
def paragraph_7913 : Clause :=
  clause 7913 "2@7913" "12dee53ed792238e" [
    express .provider .possibility .user [.«公开披露个人信息»]
      { alternatives := [.«确定违法或严重违约违规», .«为保护用户公众人身财产安全»] }] (sources := [7851])

-- 关停 · 停止运营时，平台应及时停止收集、通知或公告停运、删除或匿名化个人信息
def paragraph_8014 : Clause :=
  clause 8014 "@8014" "c34e9150dbecfd45" [
    express .provider .duty .user [.«及时停止收集», .«通知或公告停运», .«删除或匿名化个人信息»] { required := [.«停止运营»] }]

-- 免同意 · 法定或标准免同意情形时，平台无须转移公开需授权同意
def paragraph_8132 : Clause :=
  clause 8132 "@8132" "6b9fa730c520f0d8" [
    express .provider .noDuty .user [.«转移公开需授权同意»] { required := [.«法定或标准免同意情形»] },
    express .external .noDuty .user [.«合作方使用需授权同意»] { required := [.«法定或标准免同意情形»] }]

-- 合同 · 按要求缔约履约必要时，平台无须转移公开需授权同意
def paragraph_8188 : Clause :=
  clause 8188 "1@8188" "11973886d06bd31b" [
    express .provider .noDuty .user [.«转移公开需授权同意»] { required := [.«按要求缔约履约必要»] },
    express .external .noDuty .user [.«合作方使用需授权同意»] { required := [.«按要求缔约履约必要»] },
    express .provider .effect .user [.«向相关服务商共享订单交易必要信息»]
      { required := [.«通过夸克购买服务»] }] (sources := [8132])

-- 法定 · 履行法定职责义务必要时，平台无须转移公开需授权同意
def paragraph_8284 : Clause :=
  clause 8284 "2@8284" "fc70501602b8e467" [
    express .provider .noDuty .user [.«转移公开需授权同意»] { required := [.«履行法定职责义务必要»] },
    express .external .noDuty .user [.«合作方使用需授权同意»] { required := [.«履行法定职责义务必要»] },
    express .provider .possibility .user [.«依法向机关披露必要个人信息»]
      { alternatives := [.«法律诉讼争议解决必要», .«机关依法要求», .«其他法定义务必要»] }] (sources := [8132])

-- 紧急 · 应对公共卫生突发或紧急保护必要时，平台无须转移公开需授权同意
def paragraph_8384 : Clause :=
  clause 8384 "3@8384" "f52725f6d13fd9d3" [
    express .provider .noDuty .user [.«转移公开需授权同意»] { required := [.«应对公共卫生突发或紧急保护必要»] },
    express .external .noDuty .user [.«合作方使用需授权同意»]
      { required := [.«应对公共卫生突发或紧急保护必要»] }] (sources := [8132])

-- 公益 · 公益新闻监督等合理范围时，平台无须转移公开需授权同意
def paragraph_8426 : Clause :=
  clause 8426 "4@8426" "a012f03b77d7681a" [
    express .provider .noDuty .user [.«转移公开需授权同意»] { required := [.«公益新闻监督等合理范围»] },
    express .external .noDuty .user [.«合作方使用需授权同意»]
      { required := [.«公益新闻监督等合理范围»] }] (sources := [8132])

-- 公开 · 合法公开信息合理范围时，平台无须转移公开需授权同意
def paragraph_8463 : Clause :=
  clause 8463 "5@8463" "db363787d0db4048" [
    express .provider .noDuty .user [.«转移公开需授权同意»] { required := [.«合法公开信息合理范围»] },
    express .external .noDuty .user [.«合作方使用需授权同意»]
      { required := [.«合法公开信息合理范围»] }] (sources := [8132])

-- 其他 · 其他法定免同意情形时，平台无须转移公开需授权同意
def paragraph_8531 : Clause :=
  clause 8531 "6@8531" "ac1ed490c9ad0480" [
    express .provider .noDuty .user [.«转移公开需授权同意»] { required := [.«其他法定免同意情形»] },
    express .external .noDuty .user [.«合作方使用需授权同意»]
      { required := [.«其他法定免同意情形»] }] (sources := [8132])

-- 权利 · 用户可查管信息
def paragraph_8554 : Clause :=
  clause 8554 "@8554" "6fb448475d733323" [
    express .user .permission .provider [.«查管信息»],
    express .provider .duty .user [.«响应请求»] { required := [.«符合法规要求的管理请求»] }]

-- 查改 · 用户可查阅更正补充
def paragraph_8609 : Clause :=
  clause 8609 "@8609" "7c0c72f94745719e" [
    express .user .permission .provider [.«查阅更正补充»]]

-- 查看 · 用户可工具栏头像查看设备登录加入时间会员云同步状态
def paragraph_8632 : Clause :=
  clause 8632 "1@8632" "dec62aeecdca5683" [
    express .user .permission .provider [.«工具栏头像查看设备登录加入时间会员云同步状态»]] (sources := [8609])

-- 本地 · 用户可清除浏览数据及Cookie并设置关闭时自动清除历史
def paragraph_8694 : Clause :=
  clause 8694 "2@8694" "7bf207ea5b38dccb" [
    express .user .permission .provider [.«清除浏览数据及Cookie并设置关闭时自动清除历史»]] (sources := [8609])

-- 云端 · 已登录时，用户可查云同步书签书架导航壁纸等
def paragraph_8752 : Clause :=
  clause 8752 "3@8752" "968bf79d68b4f97d" [
    express .user .permission .provider [.«查云同步书签书架导航壁纸等»]
      { required := [.«已登录»] }] (sources := [8609])

-- 复制 · 用户可按查改路径查询复制
def paragraph_8814 : Clause :=
  clause 8814 "1@8814" "009542402eea73a6" [
    express .user .permission .provider [.«按查改路径查询复制»]] (sources := [8609])

-- 删除 · 用户可按查改路径删除部分信息、申请注销删除全部信息
def paragraph_8859 : Clause :=
  clause 8859 "@8859" "91e009cb05ab46a0" [
    express .user .permission .provider [.«按查改路径删除部分信息», .«申请注销删除全部信息»],
    express .user .permission .provider [.«客服请求删除»]
      { required := [.«具备下列请求事由»] }] (sources := [8609])

-- 违法 · 违法处理时，用户可客服请求删除
def paragraph_8940 : Clause :=
  clause 8940 "1@8940" "eb04d8832fd68271" [
    express .user .permission .provider [.«客服请求删除»] { required := [.«违法处理»] }] (sources := [8859])

-- 未同意 · 未经明确同意收集使用时，用户可客服请求删除
def paragraph_8963 : Clause :=
  clause 8963 "2@8963" "6182d99840aeb5b5" [
    express .user .permission .provider [.«客服请求删除»]
      { required := [.«未经明确同意收集使用»] }] (sources := [8859])

-- 违约 · 严重违反约定处理时，用户可客服请求删除
def paragraph_8993 : Clause :=
  clause 8993 "3@8993" "f9d4dddfdc305728" [
    express .user .permission .provider [.«客服请求删除»]
      { required := [.«严重违反约定处理»] }] (sources := [8859])

-- 目的 · 处理目的已实现或处理目的无法实现或处理不再必要时，用户可客服请求删除
def paragraph_9020 : Clause :=
  clause 9020 "4@9020" "379bf105f6038849" [
    express .user .permission .provider [.«客服请求删除»]
      { alternatives := [.«处理目的已实现», .«处理目的无法实现», .«处理不再必要»] }] (sources := [8859])

-- 到期 · 停止提供产品服务或保存期限已满时，用户可客服请求删除
def paragraph_9054 : Clause :=
  clause 9054 "5@9054" "4b262eb5bb7bf316" [
    express .user .permission .provider [.«客服请求删除»]
      { alternatives := [.«停止提供产品服务», .«保存期限已满»] }] (sources := [8859])

-- 通知 · 决定响应删除请求，排除法规另定或接收方独立获授权时，平台尽力同时通知接收主体要求及时删除
def paragraph_9083 : Clause :=
  clause 9083 "5@9083" "fa3022300518fb06" [
    express .provider .effort .user [.«同时通知接收主体要求及时删除»]
      { required := [.«决定响应删除请求»],
        excluded := [.«法规另定», .«接收方独立获授权»] }]

-- 备份 · 已删相关信息且法律和技术限制时，平台可能无法立即删备份
def paragraph_9161 : Clause :=
  clause 9161 "5@9161" "c60890dc18eba5c4" [
    express .provider .possibility .user [.«无法立即删备份»] { required := [.«已删相关信息», .«法律和技术限制»] },
    express .provider .duty .user [.«安全存储限制其他处理至备份可清或匿名化»] { required := [.«已删相关信息», .«暂不能清除备份»] }]

-- 授权 · 用户可改变或撤回授权范围
def paragraph_9269 : Clause :=
  clause 9269 "@9269" "7d930ac2c42c153c" [
    express .user .permission .provider [.«改变或撤回授权范围»]]

-- 本地 · 用户可清除浏览数据及Cookie并设置关闭时自动清除历史
def paragraph_9302 : Clause :=
  clause 9302 "1@9302" "ca063ea35c1c96f4" [
    express .user .permission .provider [.«清除浏览数据及Cookie并设置关闭时自动清除历史»]] (sources := [9269])

-- 搜索 · 用户可设置搜索联想及搜索历史提示
def paragraph_9354 : Clause :=
  clause 9354 "2@9354" "b3d964599fcef45e" [
    express .user .permission .provider [.«设置搜索联想及搜索历史提示»]] (sources := [9269])

-- 后台 · 用户可设置关闭后继续运行后台应用
def paragraph_9392 : Clause :=
  clause 9392 "3@9392" "75228fbeb288df83" [
    express .user .permission .provider [.«设置关闭后继续运行后台应用»]] (sources := [9269])

-- 绑定 · 用户可管理手机号支付宝淘宝等账号绑定
def paragraph_9424 : Clause :=
  clause 9424 "4@9424" "9e46facb0d711616" [
    express .user .permission .provider [.«管理手机号支付宝淘宝等账号绑定»]] (sources := [9269])

-- 网盘 · 用户可修改手机自动备份文件类型
def paragraph_9469 : Clause :=
  clause 9469 "5@9469" "38529781d61a9dd5" [
    express .user .permission .provider [.«修改手机自动备份文件类型»]] (sources := [9269])

-- 隐私 · 用户可设置网盘最近记录是否显示
def paragraph_9508 : Clause :=
  clause 9508 "6@9508" "91262107f3b27155" [
    express .user .permission .provider [.«设置网盘最近记录是否显示»]] (sources := [9269])

-- 撤回 · 无法直接设置时，用户可客服修改授权
def paragraph_9562 : Clause :=
  clause 9562 "6@9562" "9f366660597d1c36" [
    express .user .permission .provider [.«客服修改授权»] { required := [.«无法直接设置»] },
    express .provider .possibility .user [.«可能无法响应改授权请求»]
      { alternatives := [.«基本功能必要», .«履行法定义务必要»] },
    express .provider .ban .user [.«继续处理对应个人信息»] { required := [.«已撤回授权»] },
    express .user .effect .provider [.«不影响此前获授权处理»] { required := [.«已撤回授权»] }] (sources := [9269])

-- 注销 · 用户可申请注销账号
def paragraph_9736 : Clause :=
  clause 9736 "@9736" "2f4ce7dbcd267d51" [
    express .user .permission .provider [.«申请注销账号»]]

-- 同步 · 平台对应的效果为电脑扫码登录与应用统一账号同步资产
def paragraph_9755 : Clause :=
  clause 9755 "1@9755" "63b3ef8a8f671513" [
    express .provider .effect .user [.«电脑扫码登录与应用统一账号同步资产»],
    express .user .permission .provider [.«应用头像账户申诉注销安全下提交注销申请»]] (sources := [9736])

-- 客服 · 无法自助注销时，用户可联系客服申请注销
def paragraph_9862 : Clause :=
  clause 9862 "2@9862" "f6905d5eb8ad3771" [
    express .user .permission .provider [.«联系客服申请注销»]
      { required := [.«无法自助注销»] }] (sources := [9736])

-- 效果 · 主动注销完成时，平台应停止服务、依法删除或匿名化
def paragraph_9907 : Clause :=
  clause 9907 "2@9907" "3e9b669fb61aee6d" [
    express .provider .duty .user [.«停止服务», .«依法删除或匿名化»] { required := [.«主动注销完成»] },
    express .provider .duty .user [.«匿名化或仅存储保护»]
      { required := [.«主动注销完成», .«技术难以删除»],
        excluded := [.«法规另定»] }] (sources := [9736])

-- 残留 · 平台对应的效果为历史记录仅在电脑本地且注销不能清除
def paragraph_10026 : Clause :=
  clause 10026 "2@10026" "addaeea1562b446d" [
    express .provider .effect .user [.«历史记录仅在电脑本地且注销不能清除»],
    express .user .duty .provider [.«隐私设置清除浏览数据»] { required := [.«需要清理历史»] }] (sources := [9736])

-- 决定 · 特定业务功能时，平台可能仅依自动机制决策
def paragraph_10115 : Clause :=
  clause 10115 "@10115" "06b4119c30a39faf" [
    express .provider .possibility .user [.«仅依自动机制决策»] { required := [.«特定业务功能»] },
    express .user .permission .provider [.«联系客服»] { required := [.«自动决策影响合法权益»] }]

-- 答复 · 用户可经客服或保护专职部门投诉信息权利问题
def paragraph_10190 : Clause :=
  clause 10190 "@10190" "866add264d2f528e" [
    express .user .permission .provider [.«经客服或保护专职部门投诉信息权利问题»],
    express .group .permission .provider [.«经客服或保护专职部门投诉信息权利问题»] { required := [.«属监护近亲等有权主体»] },
    express .provider .duty .user [.«十五天内答复»] { required := [.«信息权利请求或投诉»] }]

-- 身份 · 信息权利请求或投诉时，平台可能先验证身份再处理
def paragraph_10302 : Clause :=
  clause 10302 "@10302" "65610ee63564c6d9" [
    express .provider .possibility .user [.«先验证身份再处理»] { required := [.«信息权利请求或投诉»] }]

-- 费用 · 合理请求时，平台对应的效果为原则免费
def paragraph_10383 : Clause :=
  clause 10383 "@10383" "a1778cf32c76aadb" [
    express .provider .effect .user [.«原则免费»] { required := [.«合理请求»] },
    express .provider .power .user [.«酌收费用»] { required := [.«多次重复超出合理»] },
    express .provider .possibility .user [.«拒绝请求»]
      { alternatives := [.«无身份直接关联», .«无正当理由重复», .«技术手段过多», .«他人权益风险», .«不切实际»] }]

-- 留存 · 排除法律强制留存时，平台不得超目的必要期留存
def paragraph_10542 : Clause :=
  clause 10542 "@10542" "7b07b3ce2fe80ded" [
    express .provider .ban .user [.«超目的必要期留存»] { excluded := [.«法律强制留存»] },
    express .provider .duty .user [.«自交易完成至少保存三年商品服务及交易信息»]
      { required := [.«适用所举电商法义务»] }]
    (needs := ["中华人民共和国电子商务法"])

-- 标准 · 判断期限采用下列主要标准
def paragraph_10633 : Clause :=
  clause 10633 "@10633" "0bce36fb13bfe39c" [] (reason := "判断期限采用下列主要标准")

-- 交易 · 平台对应的效果为考量交易和留档查询投诉所需
def paragraph_10656 : Clause :=
  clause 10656 "1@10656" "d76556c5a1cedbce" [
    express .provider .effect .user [.«考量交易和留档查询投诉所需»]] (sources := [10633])

-- 安全 · 平台对应的效果为考量服务安全质量
def paragraph_10696 : Clause :=
  clause 10696 "2@10696" "e11b1d9aff93594c" [
    express .provider .effect .user [.«考量服务安全质量»]] (sources := [10633])

-- 同意 · 平台对应的效果为考量是否同意更长留存
def paragraph_10716 : Clause :=
  clause 10716 "3@10716" "8a8bd15a9a2a4b68" [
    express .provider .effect .user [.«考量是否同意更长留存»]] (sources := [10633])

-- 特别 · 平台对应的效果为考量特别约定和法规
def paragraph_10732 : Clause :=
  clause 10732 "4@10732" "6463b7cb01f80452" [
    express .provider .effect .user [.«考量特别约定和法规»]] (sources := [10633])

-- 到期 · 已超保留期时，平台应依法删除或匿名化
def paragraph_10760 : Clause :=
  clause 10760 "4@10760" "f818a7e07492a920" [
    express .provider .duty .user [.«依法删除或匿名化»] { required := [.«已超保留期»] }]

-- 出境 · 境内产生或收集时，平台应境内服务器存储
def paragraph_10804 : Clause :=
  clause 10804 "@10804" "682280676bc60a1b" [
    express .provider .duty .user [.«境内服务器存储»] { required := [.«境内产生或收集»] },
    express .provider .ban .user [.«向境外提供个人信息»]
      { required := [.«境内产生或收集»],
        excluded := [.«单独同意», .«为履行用户合同», .«遵循法定义务»] }]

-- 安全 · 平台对应的效果为说明已采取行业标准措施和重要系统等保三级以上测评
def paragraph_10916 : Clause :=
  clause 10916 "@10916" "412cdf0ecf7b5d13" [
    express .provider .effect .user [.«说明已采取行业标准措施和重要系统等保三级以上测评»],
    express .provider .duty .user [.«采用加密防攻击与访问控制»],
    express .provider .effort .user [.«限授权人员访问»]]

-- 管理 · 平台对应的效果为说明已建全周期体系与专门机构负责人及培训
def paragraph_11150 : Clause :=
  clause 11150 "@11150" "e1ba751716b854a4" [
    express .provider .effect .user [.«说明已建全周期体系与专门机构负责人及培训»]]

-- 事件 · 防护受损致未授权处理等侵害权益时，平台应及时应急处置尽量降低影响
def paragraph_11305 : Clause :=
  clause 11305 "@11305" "9c29096308ccda9e" [
    express .provider .duty .user [.«及时应急处置尽量降低影响»] { required := [.«防护受损致未授权处理等侵害权益»] },
    express .provider .duty .user [.«依法告知安全事件情况影响措施建议补救», .«按监管要求上报»] { required := [.«个人信息安全事件»] },
    express .provider .duty .user [.«合理有效公告»] { required := [.«个人信息安全事件», .«难以逐一告知»] }]

-- 保护 · 浏览交易第三方网站等时，用户对应的效果为可能向第三方披露个人信息
def paragraph_11577 : Clause :=
  clause 11577 "@11577" "598196a2abd4145e" [
    express .user .effect .provider [.«可能向第三方披露个人信息»] { required := [.«浏览交易第三方网站等»] },
    express .user .permission .provider [.«与第三方交流»],
    express .user .advice .provider [.«保护信息仅必要提供并慎用交易工具»]]

-- 泄露 · 担心信息泄露时，用户被建议立即联络客服
def paragraph_11745 : Clause :=
  clause 11745 "@11745" "eca68259623a01e1" [
    express .user .advice .provider [.«立即联络客服»] { required := [.«担心信息泄露»] },
    express .user .permission .provider [.«自助解换绑召回密码申诉投诉举报»]]

-- 修订 · 新服务及流程变化时，平台可能更新政策并适当提醒
def paragraph_11877 : Clause :=
  clause 11877 "@11877" "70cabfecc699972d" [
    express .provider .possibility .user [.«更新政策并适当提醒»] { required := [.«新服务及流程变化»] },
    express .provider .ban .user [.«限制政策权利»] { excluded := [.«明确同意»] }]

-- 重大 · 重大变更时，平台应再次显著通知并依法征同意
def paragraph_12015 : Clause :=
  clause 12015 "@12015" "17756176dd2cb1ef" [
    express .provider .duty .user [.«再次显著通知并依法征同意»] { required := [.«重大变更»] }]

-- 列举 · 重大变更示例开放
def paragraph_12091 : Clause :=
  clause 12091 "@12091" "184ee70294e63202" [] (reason := "重大变更示例开放")

-- 模式 · 业务模式重大变化时，平台对应的效果为构成重大变更
def paragraph_12109 : Clause :=
  clause 12109 "1@12109" "98ccdec1b28f18fc" [
    express .provider .effect .user [.«构成重大变更»] { required := [.«业务模式重大变化»] }] (sources := [12091])

-- 主体 · 业务交易变更主体且目的或方式改变时，平台对应的效果为构成重大变更
def paragraph_12157 : Clause :=
  clause 12157 "2@12157" "ffce654cc67ece2d" [
    express .provider .effect .user [.«构成重大变更»]
      { required := [.«业务交易变更主体且目的或方式改变»] }] (sources := [12091])

-- 对象 · 共享披露主要对象变化时，平台对应的效果为构成重大变更
def paragraph_12203 : Clause :=
  clause 12203 "3@12203" "b536df506907c5df" [
    express .provider .effect .user [.«构成重大变更»]
      { required := [.«共享披露主要对象变化»] }] (sources := [12091])

-- 权利 · 信息权利及行使方式重大变化时，平台对应的效果为构成重大变更
def paragraph_12227 : Clause :=
  clause 12227 "4@12227" "2996e4f553a2628f" [
    express .provider .effect .user [.«构成重大变更»]
      { required := [.«信息权利及行使方式重大变化»] }] (sources := [12091])

-- 渠道 · 保护负责人联络和投诉渠道变化时，平台对应的效果为构成重大变更
def paragraph_12251 : Clause :=
  clause 12251 "5@12251" "31b114345b3b0eaa" [
    express .provider .effect .user [.«构成重大变更»]
      { required := [.«保护负责人联络和投诉渠道变化»] }] (sources := [12091])

-- 评估 · 影响评估表明重大影响时，平台对应的效果为构成重大变更
def paragraph_12281 : Clause :=
  clause 12281 "6@12281" "81f2047ffeb1eb1c" [
    express .provider .effect .user [.«构成重大变更»]
      { required := [.«影响评估表明重大影响»] }] (sources := [12091])

-- 年龄 · 用户可免注册登录使用夸克
def paragraph_12324 : Clause :=
  clause 12324 "@12324" "4a1360104136b163" [
    express .user .permission .provider [.«免注册登录使用夸克»],
    express .provider .effect .user [.«一般无法识别年龄»],
    express .minor .duty .provider [.«请监护人阅读且获同意再使用提供信息»],
    express .minor .duty .provider [.«与监护人先读专门规则获同意并在指导下使用»] { required := [.«未满十四周岁»] },
    express .guardian .duty .provider [.«读专门规则并指导使用»]
      { required := [.«监护未满十四周岁儿童»] }]
    (needs := ["夸克儿童个人信息保护规则及监护人须知"])

-- 监护 · 监护人被建议关注授权情况有疑问联系保护专职部门
def paragraph_12563 : Clause :=
  clause 12563 "@12563" "c449f9707895b7dc" [
    express .guardian .advice .provider [.«关注授权情况有疑问联系保护专职部门»]]

-- 回复 · 通过所列途径提出相关请求时，平台应十五天内答复
def paragraph_12647 : Clause :=
  clause 12647 "@12647" "b815de14dd2ff198" [
    express .provider .duty .user [.«十五天内答复»] { required := [.«通过所列途径提出相关请求»] }]

-- 客服 · 用户可客服咨询建议政策
def paragraph_12678 : Clause :=
  clause 12678 "1@12678" "7924d6ff86fdbaef" [
    express .user .permission .provider [.«客服咨询建议政策»]] (sources := [12647])

-- 邮箱 · 用户可联系个人信息保护专职部门
def paragraph_12717 : Clause :=
  clause 12717 "2@12717" "daafea8c04a900a2" [
    express .user .permission .provider [.«联系个人信息保护专职部门»],
    express .user .duty .provider [.«注明与夸克有关并说明具体事实»] { required := [.«联系个人信息保护专职部门»] },
    express .provider .effect .user [.«不回复»] { required := [.«与政策或个人信息权利无关»] }] (sources := [12647])

-- 诉讼 · 不满意回复时，用户可向广州互联网法院起诉
def paragraph_12859 : Clause :=
  clause 12859 "3@12859" "3c987eb8b504cb31" [
    express .user .permission .provider [.«向广州互联网法院起诉»]
      { required := [.«不满意回复»] }] (sources := [12647])

-- 电脑 · 指夸克相关域名下Windows与Mac运行的软件及网页
def paragraph_12936 : Clause :=
  clause 12936 "@12936" "24dd7edd91550b11" [] (reason := "指夸克相关域名下Windows与Mac运行的软件及网页")

-- 提供者 · 广州市动悦信息技术有限公司
def paragraph_13007 : Clause :=
  clause 13007 "@13007" "3e44248ef7be9861" [] (reason := "广州市动悦信息技术有限公司")

-- 关联 · 按阿里巴巴集团控股有限公司最新上市年报披露，包含广州市动景计算机科技有限公司
def paragraph_13054 : Clause :=
  clause 13054 "@13054" "793c8bdb3c04decd" [] (reason := "按阿里巴巴集团控股有限公司最新上市年报披露，包含广州市动景计算机科技有限公司")

-- 范围 · 可识别自然人信息排除匿名化
def paragraph_13145 : Clause :=
  clause 13145 "@13145" "a320eff9a647cc7a" [] (reason := "可识别自然人信息排除匿名化")

-- 敏感 · 依泄露非法使用风险及类别含不满十四岁者个人信息
def paragraph_13197 : Clause :=
  clause 13197 "@13197" "5623ad95c633e347" [] (reason := "依泄露非法使用风险及类别含不满十四岁者个人信息")

-- 儿童 · 未满十四周岁
def paragraph_13311 : Clause :=
  clause 13311 "@13311" "7b959f786b5a8b76" [] (reason := "未满十四周岁")

-- 设备 · 含主板设备序列号崩溃通知设备硬件网络和剪贴板等以实际为准
def paragraph_13328 : Clause :=
  clause 13328 "@13328" "87e938edd082851c" [] (reason := "含主板设备序列号崩溃通知设备硬件网络和剪贴板等以实际为准")

-- 日志 · 使用产品服务时，平台对应的效果为自动收集保存浏览点击搜索收藏支付分享发布性能网络环境等使用情况
def paragraph_13503 : Clause :=
  clause 13503 "@13503" "18c716b1cbfc8acb" [
    express .provider .effect .user [.«自动收集保存浏览点击搜索收藏支付分享发布性能网络环境等使用情况»]
      { required := [.«使用产品服务»] }]

-- 标识 · 本地保存偏好等的小文件及信标脚本像素等同类技术
def paragraph_13629 : Clause :=
  clause 13629 "@13629" "9c18b6a9d3fcf63c" [] (reason := "本地保存偏好等的小文件及信标脚本像素等同类技术")

-- 去标识 · 无额外信息时无法识别
def paragraph_13751 : Clause :=
  clause 13751 "@13751" "8f19dcfddcc98b50" [] (reason := "无额外信息时无法识别")

-- 匿名化 · 无法识别且不能复原
def paragraph_13794 : Clause :=
  clause 13794 "@13794" "26da07f0cdf4a49f" [] (reason := "无法识别且不能复原")

def agreement : Agreement where
  version := "alibaba-quark-pcprivacy-cn-e9e2d559161fdeeb"
  operator := "广州市动悦信息技术有限公司"
  clauses := [
    paragraph_64, paragraph_147, paragraph_357, paragraph_735,
    paragraph_946, paragraph_991, paragraph_1077, paragraph_1177,
    paragraph_1309, paragraph_1346, paragraph_1488, paragraph_1655,
    paragraph_1765, paragraph_1855, paragraph_1989, paragraph_2196,
    paragraph_2303, paragraph_2489, paragraph_2646, paragraph_2774,
    paragraph_2930, paragraph_3065, paragraph_3258, paragraph_3357,
    paragraph_3463, paragraph_3697, paragraph_3978, paragraph_4065,
    paragraph_4219, paragraph_4354, paragraph_4562, paragraph_4635,
    paragraph_4794, paragraph_5091, paragraph_5216, paragraph_5356,
    paragraph_5527, paragraph_5823, paragraph_6064, paragraph_6278,
    paragraph_6331, paragraph_6388, paragraph_6534, paragraph_6553,
    paragraph_6606, paragraph_6657, paragraph_6755, paragraph_6809,
    paragraph_6989, paragraph_7084, paragraph_7208, paragraph_7228,
    paragraph_7305, paragraph_7379, paragraph_7455, paragraph_7539,
    paragraph_7713, paragraph_7739, paragraph_7851, paragraph_7874,
    paragraph_7913, paragraph_8014, paragraph_8132, paragraph_8188,
    paragraph_8284, paragraph_8384, paragraph_8426, paragraph_8463,
    paragraph_8531, paragraph_8554, paragraph_8609, paragraph_8632,
    paragraph_8694, paragraph_8752, paragraph_8814, paragraph_8859,
    paragraph_8940, paragraph_8963, paragraph_8993, paragraph_9020,
    paragraph_9054, paragraph_9083, paragraph_9161, paragraph_9269,
    paragraph_9302, paragraph_9354, paragraph_9392, paragraph_9424,
    paragraph_9469, paragraph_9508, paragraph_9562, paragraph_9736,
    paragraph_9755, paragraph_9862, paragraph_9907, paragraph_10026,
    paragraph_10115, paragraph_10190, paragraph_10302, paragraph_10383,
    paragraph_10542, paragraph_10633, paragraph_10656, paragraph_10696,
    paragraph_10716, paragraph_10732, paragraph_10760, paragraph_10804,
    paragraph_10916, paragraph_11150, paragraph_11305, paragraph_11577,
    paragraph_11745, paragraph_11877, paragraph_12015, paragraph_12091,
    paragraph_12109, paragraph_12157, paragraph_12203, paragraph_12227,
    paragraph_12251, paragraph_12281, paragraph_12324, paragraph_12563,
    paragraph_12647, paragraph_12678, paragraph_12717, paragraph_12859,
    paragraph_12936, paragraph_13007, paragraph_13054, paragraph_13145,
    paragraph_13197, paragraph_13311, paragraph_13328, paragraph_13503,
    paragraph_13629, paragraph_13751, paragraph_13794]

end Lean4Terms.Corporations.Alibaba.Quark.CN.PCPrivacy.Effective20250101He9e2d559
