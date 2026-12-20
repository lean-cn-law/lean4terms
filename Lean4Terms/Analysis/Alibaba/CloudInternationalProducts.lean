import Lean4Terms.Corporations.Alibaba.AlibabaCloud.US.ProductTerms.Updated20261216Hde6bfc30.Agreement

namespace Lean4Terms.Analysis.Alibaba.CloudInternationalProducts
open Lean4Terms.Agreements Lean4Terms.Corporations.Alibaba.AlibabaCloud.US.ProductTerms.Updated20261216Hde6bfc30

set_option maxHeartbeats 14000000
set_option maxRecDepth 16000

theorem witnesses : agreement.checked = true := by decide +kernel

theorem everyRuleHasWitness (r : Rule) (hr : r ∈ agreement.rules) :
    ∃ s : Evidence, r.gate.eval s = .yes := by
  have ok : agreement.rules.all (fun x ↦ decide (x.gate.eval x.gate.exampleState = .yes)) = true := by
    decide +kernel
  exact ⟨_, of_decide_eq_true (List.all_eq_true.mp ok r hr)⟩

theorem scope :
    let s0 := observe [.«购买云产品», .«另有附加协议», .«附加协议与产品条款冲突»] [.«争议部分受该附加协议调整»]
    let s1 := observe [.«条款冲突», .«预览产品», .«请求提供预览产品»] [.«使用云产品»]
    paragraph_1268.scope .user .effect .«接受并受本条款约束» s0 = .yes ∧
    paragraph_1268.scope .parties .priority .«附加协议仅在所管产品部分优先» s0 = .no ∧
    paragraph_2077.scope .user .effect .«接受修订重述» s0 = .unknown ∧
    paragraph_10958.scope .user .effect .«受不时修订的预览条款约束» s1 = .yes ∧
    paragraph_10958.scope .parties .priority .«预览条款仅就预览产品优先» s1 = .yes := by
  decide +kernel

theorem reseller :
    let s0 := observe [.«授权经销分销客户或终端用户», .«处理客户雇员个资», .«条款更替»] [.«属于定价计费等或服务维护»]
    paragraph_2410.scope .parties .effect .«不适用三点七和三点十» s0 .channelListed = .yes ∧
    paragraph_2410.scope .parties .effect .«不适用三点七和三点十» s0 .channelTopic = .no ∧
    paragraph_7365.scope .user .duty .«独自确保处理客户雇员数据法律依据及必要告知同意» s0 .channelListed = .no ∧
    paragraph_7365.scope .user .duty .«独自确保处理客户雇员数据法律依据及必要告知同意» s0 .channelTopic = .yes ∧
    paragraph_8908.scope .provider .effect .«免除义务及更替前索赔请求等» s0 .channelListed = .no ∧
    paragraph_8908.scope .provider .effect .«免除义务及更替前索赔请求等» s0 .channelTopic = .yes ∧
    paragraph_9719.scope .provider .possibility .«某些产品另有付款条件» s0 = .no := by
  decide +kernel

theorem sla :
    let s0 := observe [.«购买使用付费产品», .«试用产品»] [.«免费产品», .«授权经销分销客户或终端用户», .«迪拜中心初始期»]
    let s1 := observe [.«授权经销分销商», .«终客付费产品使用问题»] [.«最终确定完全归因于平台»]
    paragraph_9933.scope .parties .effect .«服务保证不适用» s0 = .yes ∧
    paragraph_9933.scope .user .effect .«服务保证为唯一排他救济» s0 = .no ∧
    paragraph_2912.scope .provider .duty .«向经销分销商提供SLA服务保证» s1 (toward := some .external) = .no := by
  decide +kernel

theorem maintenance :
    let s0 := observe [.«计划维护», .«数据中心迁移暂停或终止»] [.«已合理提前通知», .«授权经销分销客户或终端用户»]
    paragraph_4803.scope .provider .power .«无需预告推出修改升级设限暂停停供产品功能登录及访问方式» s0 = .yes ∧
    paragraph_4803.scope .provider .power .«迁移暂停终止数据中心运营» s0 = .no ∧
    paragraph_4803.scope .user .liability .«未及时改配置的后果» s0 = .unknown ∧
    paragraph_8524.scope .provider .effort .«商业合理提前通知» s0 = .yes ∧
    paragraph_8524.scope .provider .duty .«商业合理提前通知» s0 = .unknown := by
  decide +kernel

theorem software :
    let s0 := observe [.«选择微软软件», .«RDS», .«使用微软软件», .«选择EnterpriseDB软件», .«适用法明示允许», .«违反三点十五»] []
    paragraph_24130.scope .parties .effect .«适用三点十五条» s0 = .yes ∧
    paragraph_13544.scope .user .ban .«逆向工程反编译或反汇编» s0 = .no ∧
    paragraph_24584.scope .user .ban .«逆向反汇编反编译或尝试发现源码» s0 = .yes ∧
    paragraph_14539.scope .provider .power .«终止微软软件使用权» s0 = .yes ∧
    paragraph_14539.scope .provider .effect .«终止微软软件使用权» s0 = .unknown ∧
    paragraph_14539.scope .external .power .«执行三点十五条» s0 (toward := some .user) = .yes := by
  decide +kernel

theorem firewall :
    let s0 := observe [.«ECS», .«轻量应用服务器», .«已购或订阅», .«无需抗攻击服务», .«不兼容未能解决»] []
    paragraph_16222.scope .provider .effect .«随购订提供抗攻击服务» s0 = .yes ∧
    paragraph_60977.scope .provider .effect .«随购订提供抗攻击服务» s0 = .yes ∧
    paragraph_16222.scope .user .permission .«依指示退订或卸载防护» s0 = .yes ∧
    paragraph_60977.scope .user .permission .«依指示退订或卸载防护» s0 = .unknown ∧
    paragraph_16222.scope .user .permission .«停用抗攻击服务» s0 = .yes ∧
    paragraph_60977.scope .user .permission .«停用抗攻击服务» s0 = .unknown := by
  decide +kernel

theorem images :
    let s0 := observe
      [.«容器服务», .«使用部署第三方镜像», .«使用部署由用户许可或授权», .«其他客户投诉», .«违反产品条款»]
      [.«因违反产品条款引起», .«因使用部署镜像引起»]
    paragraph_215449.scope .user .effect .«使用部署含代表代理服务商客户及其他获准者» s0 = .yes ∧
    paragraph_213389.scope .provider .power .«随时筛查删除禁用移除镜像及功能» s0 = .yes ∧
    paragraph_213262.scope .user .liability .«购买使用镜像全部风险» s0 = .yes ∧
    paragraph_214654.scope .user .duty .«赔偿保障平台关联方董高职员各项损失请求罚款责任» s0 (toward := some .group) = .no := by
  decide +kernel

theorem addons :
    let s0 := observe [.«ECS», .«必需第三方软件或服务», .«另附便利软件», .«条款冲突»] [.«同意遵守相应许可»]
    let s1 := observe [.«轻量应用服务器», .«条款冲突», .«另附便利软件»] [.«必需第三方软件或服务»]
    paragraph_22246.scope .parties .priority .«本条款优先» s0 = .yes ∧
    paragraph_22711.scope .user .ban .«安装或使用便利软件» s0 = .yes ∧
    paragraph_23294.scope .parties .effect .«本节不授经反编译逆向等访问使用源码权» s0 = .yes ∧
    paragraph_62692.scope .parties .priority .«本条款优先» s1 = .no ∧
    paragraph_63202.scope .user .ban .«安装或使用便利软件» s1 = .unknown ∧
    paragraph_64516.scope .user .permission .«使用独立第三方镜像» s1 = .yes := by
  decide +kernel

theorem database :
    let s0 := observe [.«KVStore», .«拟启用或使用», .«分布式关系数据库», .«免费试用»] []
    paragraph_26180.scope .user .duty .«先订至少一个ECS» s0 = .yes ∧
    paragraph_33974.scope .user .duty .«先订RDS» s0 = .yes ∧
    paragraph_26320.scope .parties .effect .«从通知认定订阅成功日起算不按收到口令日» s0 = .yes ∧
    paragraph_34106.scope .parties .effect .«从认定订阅成功日起算不按收到口令日» s0 = .yes ∧
    paragraph_34942.scope .user .effect .«无服务水平保证» s0 = .yes := by
  decide +kernel

theorem messages :
    let s0 := observe [.«消息服务», .«保留期届满», .«对象存储OSS»] [.«已删除消息或通知», .«授权经销分销客户或终端用户»]
    paragraph_26848.scope .parties .effect .«消息最长十五日» s0 = .yes ∧
    paragraph_26848.scope .parties .effect .«通知最长一日» s0 = .yes ∧
    paragraph_26848.scope .provider .effect .«到保留期限自动移除» s0 = .yes ∧
    paragraph_26848.scope .provider .disclaimer .«删除消息通知所生后果» s0 = .no ∧
    paragraph_26589.scope .provider .effect .«依实际存储用量逐小时计量» s0 = .yes := by
  decide +kernel

theorem traffic :
    let s0 := observe [.«CDN», .«ESA», .«视频直播», .«存储超过限制», .«API网关», .«超过请求限额»] [.«流量超过限制»]
    paragraph_28895.scope .provider .power .«限制或暂停服务» s0 = .no ∧
    paragraph_87584.scope .provider .power .«限制或暂停服务» s0 = .no ∧
    paragraph_43465.scope .provider .power .«限制或暂停服务» s0 = .yes ∧
    paragraph_43465.scope .user .duty .«订购CDN和OSS» s0 = .yes ∧
    paragraph_41397.scope .provider .effect .«拒绝请求» s0 = .yes := by
  decide +kernel

theorem alarm :
    let s0 := observe [.«抗攻击服务», .«接近流量上限», .«有该功能», .«云监控», .«启用告警», .«已配置告警规则», .«提交第三人个资»] []
    let s1 := observe [.«云监控», .«启用告警»] [.«已配置告警规则»]
    paragraph_30451.scope .provider .noDuty .«通知接近上限» s0 = .yes ∧
    paragraph_30451.scope .user .permission .«配置自定阈值通知» s0 = .yes ∧
    paragraph_32994.scope .provider .duty .«依配置邮件消息等告警» s0 = .yes ∧
    paragraph_32994.scope .user .duty .«保证获第三人同意向平台提供并收用其信息» s0 = .yes ∧
    paragraph_29797.scope .user .liability .«相关产品暂停中断风险» s0 = .unknown ∧
    paragraph_32994.scope .provider .duty .«依配置邮件消息等告警» s1 = .no := by
  decide +kernel

theorem backup :
    let s0 := observe [.«加密服务», .«遗失损坏设备», .«媒体处理MPS»] []
    paragraph_35100.scope .provider .power .«拒绝提供替换设备» s0 = .yes ∧
    paragraph_35899.scope .provider .possibility .«不为用户备份文件» s0 .backupPossible = .yes ∧
    paragraph_35899.scope .provider .ban .«为用户备份文件» s0 .backupPossible = .unknown ∧
    paragraph_35899.scope .provider .ban .«为用户备份文件» s0 .backupExcluded = .yes ∧
    paragraph_35899.scope .user .duty .«独自负责备份配置» s0 = .yes ∧
    paragraph_59400.scope .provider .effect .«不提供文件存储» s0 = .yes ∧
    paragraph_59400.scope .user .duty .«独自负责存储备份转码文件» s0 = .yes := by
  decide +kernel

theorem credentials :
    let s0 := observe [.«访问控制RAM», .«平台更改权限», .«使用第三方身份认证», .«分析型数据库»] [.«平台合理认定必要», .«第三方基于授权操作»]
    paragraph_36733.scope .user .effect .«视为本人行为» s0 = .no ∧
    paragraph_37283.scope .provider .power .«更改安全及访问权限» s0 = .no ∧
    paragraph_37283.scope .provider .effort .«商业合理尽快通知» s0 = .yes ∧
    paragraph_38168.scope .user .liability .«所建凭据下的全部活动» s0 = .yes ∧
    paragraph_38344.scope .provider .power .«因任何理由不通知更改或停止支持身份认证提供者» s0 = .yes := by
  decide +kernel

theorem tasks :
    let s0 := observe
      [.«自动伸缩», .«EMapReduce», .«MaxCompute», .«DataIDE», .«资源编排», .«已配置», .«认定作业影响本项或其他产品组件性能»]
      [.«另订OSS», .«授权经销分销客户或终端用户»]
    paragraph_38920.scope .user .duty .«不论结果支付使用所生全部费用» s0 = .yes ∧
    paragraph_39554.scope .user .duty .«另付ECS费用» s0 = .yes ∧
    paragraph_39554.scope .user .duty .«另付OSS费用» s0 = .no ∧
    paragraph_40420.scope .provider .power .«暂停或终止计算任务» s0 = .yes ∧
    paragraph_39920.scope .user .duty .«不论结果支付使用所生全部费用» s0 = .yes ∧
    paragraph_42131.scope .user .duty .«不论编排整体结果付所生全部资源费» s0 = .yes ∧
    paragraph_42446.scope .user .duty .«不论结果支付使用所生全部费用» s0 = .yes ∧
    paragraph_43207.scope .user .duty .«另付MaxCompute费用» s0 = .yes := by
  decide +kernel

theorem streams :
    let s0 := observe [.«网站托管», .«超过一路»] [.«超过两路»]
    paragraph_47470.scope .user .ban .«含商业音频流» s0 .moreThanOneStream = .yes ∧
    paragraph_47470.scope .user .ban .«含商业音频流» s0 .moreThanTwoStreams = .no ∧
    paragraph_47677.scope .user .ban .«含其他电脑或网站内容备份» s0 = .yes ∧
    paragraph_48058.scope .user .duty .«独立保留网站服务器内容档案和副本» s0 = .yes ∧
    paragraph_48617.scope .provider .power .«限制移除或暂停服务» s0 = .unknown := by
  decide +kernel

theorem directMail :
    let s0 := observe
      [.«ECS», .«轻量应用服务器», .«DirectMail», .«用户指示发送», .«平台认为可能滥用或低质»]
      [.«授权经销分销客户或终端用户», .«平台事先书面批准»]
    paragraph_17710.scope .user .ban .«用作邮件服务器或提供SMTP» s0 = .yes ∧
    paragraph_62476.scope .user .ban .«用作邮件服务器或提供SMTP» s0 = .yes ∧
    paragraph_49608.scope .provider .power .«拒发邮件» s0 = .yes ∧
    paragraph_50295.scope .parties .effect .«依指令代发邮件并就相关收用披露充当数据中介» s0 = .yes ∧
    paragraph_51826.scope .user .duty .«不论阻止延迟拦截仍付费» s0 = .yes := by
  decide +kernel

theorem dns :
    let s0 := observe
      [.«已购并开通公共DNS», .«公共DNS欠费», .«欠费满二十四小时», .«已购流量包»]
      [.«授权经销分销客户或终端用户», .«流量包到期», .«欠费满三百六十小时»]
    paragraph_54082.scope .provider .effect .«每月给定量免费解析流量» s0 = .no ∧
    paragraph_54082.scope .provider .effect .«停给免费额» s0 = .yes ∧
    paragraph_54082.scope .provider .effect .«到期清空流量包额度» s0 = .no ∧
    paragraph_54082.scope .provider .effect .«暂停服务» s0 = .yes ∧
    paragraph_54082.scope .provider .effect .«清空公共DNS全部业务数据» s0 = .no := by
  decide +kernel

theorem workbook :
    let s0 := observe [.«QuickBI», .«启用公开或共享区域功能», .«获分享»] []
    let s1 := observe [.«QuickBI», .«启用公开或共享区域功能»] [.«获分享»]
    paragraph_57046.scope .external .permission .«自由使用保存复制分发展示传输共享数据» s0 (toward := some .user) = .yes ∧
    paragraph_57832.scope .parties .effect .«保留会员内容权属前提下分析模型可视化工作簿等成果知识产权归平台» s0 = .yes ∧
    paragraph_59249.scope .user .duty .«仅限内部业务经营使用成果» s0 = .yes ∧
    paragraph_57046.scope .external .permission .«自由使用保存复制分发展示传输共享数据» s1 (toward := some .user) = .no := by
  decide +kernel

theorem security :
    let s0 := observe [.«托管等安全服务», .«仅为取得账号详情实施本安全服务», .«已知系统受损», .«未更新»] [.«已修复», .«妨碍监控»]
    paragraph_67905.scope .provider .permission .«以用户名义访问第三方并取得必要资料使用账号服务器及转委托再委托» s0 = .yes ∧
    paragraph_72370.scope .provider .power .«抑制相关系统告警» s0 = .yes ∧
    paragraph_72699.scope .provider .noDuty .«对应系统提供安全服务» s0 .obstructionLast = .yes ∧
    paragraph_72699.scope .provider .noDuty .«对应系统提供安全服务» s0 .obstructionAll = .no ∧
    paragraph_76852.scope .provider .possibility .«删除获准访问的本方或第三方服务器上未指定删除的文件数据» s0 = .yes := by
  decide +kernel

theorem sms :
    let s0 := observe [.«短信或语音», .«指示发送短信或拨打语音», .«未获必要同意», .«平台认为可能滥用或低质»] [.«未作必要登记核对»]
    paragraph_78029.scope .user .ban .«发送短信或拨打语音» s0 = .yes ∧
    paragraph_78925.scope .user .ban .«暗示平台共同发送或误导» s0 .senderContext = .yes ∧
    paragraph_78925.scope .user .ban .«暗示平台共同发送或误导» s0 .senderLiteral = .unknown ∧
    paragraph_79528.scope .provider .power .«拒绝语音呼叫» s0 .voiceRefuseBoth = .yes ∧
    paragraph_79528.scope .provider .power .«准许语音呼叫» s0 .voicePermit = .yes := by
  decide +kernel

theorem sender :
    let s0 := observe [.«带发送者ID发往新加坡号码», .«标识已登记», .«登记组织的第三方代表», .«已确认仅用参与登记的持牌者»] [.«同一登记组织»]
    let s1 := observe [.«带发送者ID发往新加坡号码», .«标识已登记», .«符合要求的第三方代表», .«前手未经认证或授权»] [.«同一登记组织»]
    paragraph_81873.scope .parties .effect .«符合要求的第三方代表» s0 = .yes ∧
    paragraph_81563.scope .parties .effect .«具备所列处理条件» s0 = .unknown ∧
    paragraph_81563.scope .parties .effect .«具备所列处理条件» s1 = .yes ∧
    paragraph_80929.scope .provider .noDuty .«发送标识短信» s1 = .yes := by
  decide +kernel

theorem inspection :
    let s0 := observe [.«网站威胁检查», .«安全中心», .«法律允许», .«异常登录»] [.«AVDS», .«产品条款及附加协议另规»]
    paragraph_88591.scope .provider .disclaimer .«使用所指产品引致的全部责任损害» s0 .namedAVDS = .no ∧
    paragraph_88591.scope .provider .disclaimer .«使用所指产品引致的全部责任损害» s0 .websiteInspection = .yes ∧
    paragraph_89594.scope .provider .disclaimer .«使用所指产品引致的全部责任损害» s0 = .yes ∧
    paragraph_89877.scope .provider .possibility .«通知用户» s0 = .yes ∧
    paragraph_89877.scope .provider .noDuty .«通知用户» s0 = .yes := by
  decide +kernel

theorem consortium :
    let s0 := observe [.«区块链服务», .«Fabric组织实例», .«加入联盟», .«联盟服务终止»] [.«服务到期», .«授权经销分销客户或终端用户»]
    let s1 := observe [.«区块链服务», .«Fabric联盟实例», .«有活跃组织», .«未按时续费»] [.«授权经销分销客户或终端用户»]
    paragraph_90400.scope .provider .power .«期满后立即终止» s0 = .no ∧
    paragraph_91015.scope .organization .effect .«组织实例仍受影响含只读» s0 = .yes ∧
    paragraph_91630.scope .provider .effect .«终止服务且所加入组织受影响含只读» s1 (toward := some .organization) = .yes ∧
    paragraph_91630.scope .organization .duty .«全额赔偿平台及受影响实例购买者损失费用索赔等» s1 (toward := some .group) = .unknown := by
  decide +kernel

theorem messaging :
    let s0 := observe [.«ChatApp», .«提供相关第三方产品», .«平台请求», .«终端服务商直接间接访问使用第三方产品»] [.«平台明示书面同意»]
    paragraph_98113.scope .user .duty .«应要求及时且七日内通知各终端服务商登记名地址服务性质» s0 = .yes ∧
    paragraph_99484.scope .user .ban .«分销出售转售出租集成访问或使用本服务及三方产品含消息» s0 .common .allow = .yes ∧
    paragraph_99484.scope .user .ban .«分销出售转售出租集成访问或使用本服务及三方产品含消息» s0 = .yes ∧
    paragraph_100341.scope .user .duty .«提供第一至五项履行的完整准确书证含适用同意副本» s0 = .yes := by
  decide +kernel

theorem viber :
    let s0 := observe
      [.«ChatApp», .«法律允许», .«Viber网络», .«收件人同意», .«指示向未选择接收的应用终端用户发送», .«发现已指示传输非请求流量»]
      [.«主动选择接收», .«平台酌定要求支付»]
    paragraph_110094.scope .user .ban .«指示向未同意者传输» s0 = .no ∧
    paragraph_110143.scope .user .ban .«指示向未主动选择者传输» s0 = .yes ∧
    paragraph_112383.scope .user .duty .«立即且发现后二十四小时内通知平台» s0 = .yes ∧
    paragraph_112731.scope .provider .power .«立即终止全部ChatApp使用或访问含其他网络» s0 = .yes ∧
    paragraph_112947.scope .parties .effect .«构成垃圾事件» s0 = .yes ∧
    paragraph_112947.scope .user .duty .«每次按请求支付不退五千欧元约定赔偿» s0 = .no := by
  decide +kernel

theorem disclosure :
    let s0 := observe [.«ChatApp», .«平台就产品条款披露非公开信息», .«依情况合理认为保密专有», .«平台披露前已知», .«符合法律及保密约定»] []
    let s1 := observe [.«ChatApp», .«平台就产品条款披露非公开信息», .«依情况合理认为保密专有», .«符合保密排除»] []
    paragraph_115601.scope .parties .effect .«符合保密排除» s0 = .yes ∧
    paragraph_114954.scope .parties .effect .«属保密资料» s0 = .unknown ∧
    paragraph_115601.scope .provider .permission .«酌情向第三方披露关于用户的任何信息» s0 = .yes ∧
    paragraph_114954.scope .parties .effect .«属保密资料» s1 = .no := by
  decide +kernel

theorem lapse :
    let s0 := observe [.«VMware云服务», .«到期未续»] [.«授权经销分销客户或终端用户», .«已暂停访问»]
    paragraph_117312.scope .provider .power .«暂停实例访问» s0 = .yes ∧
    paragraph_117312.scope .provider .duty .«再保留实例数据七日» s0 .holdOnLapse = .yes ∧
    paragraph_117312.scope .provider .duty .«再保留实例数据七日» s0 .holdOnSuspension = .no ∧
    paragraph_117312.scope .provider .power .«终止使用并释放实例» s0 = .unknown ∧
    paragraph_118191.scope .user .duty .«独自采取适当备份措施» s0 = .yes := by
  decide +kernel

theorem node :
    let s0 := observe [.«区块链节点服务», .«自动缓存为增强显示», .«符合下列例外»] [.«条款另规», .«附加条件另规»]
    paragraph_123742.scope .user .permission .«存储自动缓存文件» s0 = .yes ∧
    paragraph_122986.scope .user .ban .«复制分发修改衍生展示表演再发布下载存储传输等» s0 = .no ∧
    paragraph_124046.scope .user .ban .«制作内容副本» s0 .allNodeCopies = .yes ∧
    paragraph_124046.scope .user .ban .«制作内容副本» s0 .exceptIncidental = .no ∧
    paragraph_124046.scope .user .ban .«修改内容副本» s0 .exceptIncidental = .yes := by
  decide +kernel

theorem vendor :
    let s0 := observe [.«区块链节点服务», .«非本协议当事人»] [.«平台或关联方»]
    let s1 := observe [.«区块链节点服务», .«平台重大过失导致»] []
    paragraph_226602.scope .external .effect .«无权依所指法执行条款» s0 (toward := some .user) = .yes ∧
    paragraph_127105.scope .external .power .«同平台范围援引执行本节» s0 (toward := some .user) = .yes ∧
    paragraph_126089.scope .user .ban .«就安全事件追究平台或供应商» s0 (toward := some .group) = .unknown ∧
    paragraph_126089.scope .user .ban .«就安全事件追究平台或供应商» s1 (toward := some .group) = .no := by
  decide +kernel

theorem training :
    let s0 := observe
      [.«ModelStudio», .«符合适用法律», .«符合协议», .«符合平台规则», .«输出含平台基础知产»]
      [.«另行同意模型改进», .«平台明确授权»]
    paragraph_131695.scope .provider .effect .«不主张输出知识产权所有权» s0 = .yes ∧
    paragraph_131695.scope .user .permission .«使用输入输出» s0 = .yes ∧
    paragraph_131695.scope .parties .effect .«所含基础知产仍归平台或关联方» s0 = .yes ∧
    paragraph_131695.scope .provider .ban .«用会员内容开发或改进本服务模型» s0 = .yes ∧
    paragraph_131371.scope .user .ban .«用服务模型或输出开发训练与平台或关联方竞争的产品服务» s0 = .yes ∧
    paragraph_137827.scope .user .ban .«用作专业医疗法律商业财务决策依据» s0 = .yes := by
  decide +kernel

theorem models :
    let s0 := observe [.«ModelStudio», .«购买市场第三方推理», .«首用所列服务», .«属会员内容», .«相反条款»] []
    paragraph_142301.scope .parties .priority .«会员市场增补优先» s0 = .yes ∧
    paragraph_142711.scope .provider .permission .«代建市场角色并查找使用服务» s0 = .yes ∧
    paragraph_142711.scope .provider .permission .«向相应供应商分享使用信息» s0 = .no ∧
    paragraph_142711.scope .external .duty .«提供其服务技术支持» s0 (toward := some .user) = .yes ∧
    paragraph_143168.scope .parties .effect .«对第三方推理处理的个资平台不担任处理者或控制者» s0 = .yes := by
  decide +kernel

theorem mail :
    let s0 := observe [.«阿里邮箱», .«服务到期»] [.«授权经销分销客户或终端用户», .«续订», .«邮箱数据已删»]
    paragraph_146528.scope .parties .effect .«到期终止服务» s0 = .yes ∧
    paragraph_146528.scope .provider .power .«不再征询即关闭账号» s0 = .yes ∧
    paragraph_146528.scope .provider .power .«酌情删除账号全部数据» s0 = .unknown ∧
    paragraph_146528.scope .provider .possibility .«删除可能不可逆» s0 = .no ∧
    paragraph_145814.scope .user .duty .«定期备份数据» s0 = .yes := by
  decide +kernel

theorem consulting :
    let s0 := observe [.«数据库专家服务», .«与本节冲突», .«提供内容访问», .«性能测试»] []
    paragraph_149816.scope .parties .priority .«工作说明或服务附录优先» s0 = .yes ∧
    paragraph_149532.scope .user .duty .«保证权限充足» s0 = .yes ∧
    paragraph_150492.scope .provider .noDuty .«与第三方签协议» s0 = .yes ∧
    paragraph_150492.scope .user .duty .«确保完全拥有对象或取得相关第三方必要同意授权» s0 = .yes := by
  decide +kernel

theorem workspace :
    let s0 := observe [.«云工作区», .«更新工作区», .«使用微软软件», .«选择微软软件»] []
    paragraph_152482.scope .parties .effect .«适用三点十五条» s0 = .yes ∧
    paragraph_12513.scope .user .ban .«允许第三方访问使用任一功能» s0 = .yes ∧
    paragraph_153941.scope .provider .duty .«邮件等通知用户或终端用户内容预计时间及必要操作» s0 = .yes ∧
    paragraph_154787.scope .group .permission .«为终端隐私告知所列目的收用披露终端数据» s0 (toward := some .user) = .yes := by
  decide +kernel

theorem agentRegion :
    let s0 := observe [.«DataWorks数据代理», .«选美国»] [.«选其余区域», .«选中国大陆», .«提供服务必要», .«事先同意»]
    paragraph_161960.scope .provider .effect .«传至美国并在美处理» s0 = .yes ∧
    paragraph_162092.scope .provider .effect .«传至中国大陆并在大陆处理» s0 = .no ∧
    paragraph_162221.scope .provider .ban .«将额外留存数据另作他用» s0 .allAgentRegions = .yes ∧
    paragraph_162221.scope .provider .ban .«将额外留存数据另作他用» s0 .residualAgentRegions = .no ∧
    paragraph_158279.scope .provider .ban .«为模型训练等其他目的使用内容» s0 = .yes ∧
    paragraph_159527.scope .user .duty .«决定使用前独立审核» s0 = .yes := by
  decide +kernel

theorem rights :
    let s0 := observe [.«DataWorks数据代理», .«享有上传内容合法知产», .«生成内容基于所传内容»] [.«另有约定», .«法规另有要求»]
    let s1 := observe [.«小程序营销图生成», .«法律允许», .«受条款义务和第三方权利限制»] []
    paragraph_162749.scope .parties .effect .«生成内容知产仍归用户» s0 = .yes ∧
    paragraph_162749.scope .user .duty .«自行确定管理知产存在及权属» s0 = .yes ∧
    paragraph_164778.scope .parties .effect .«所创会员内容归用户» s1 = .yes := by
  decide +kernel

theorem qoder :
    let s0 := observe [.«购买或使用灵码»] [.«购买或使用Qoder中国版»]
    let s1 := observe [.«第四点五十六节适用», .«拒绝提供反馈信息»] [.«另行同意收集反馈»]
    paragraph_165381.scope .user .effect .«接受本节条件» s0 .namedQoder = .no ∧
    paragraph_165381.scope .user .effect .«接受本节条件» s0 .titleLingma = .yes ∧
    paragraph_169959.scope .user .permission .«评价反馈» s0 = .unknown ∧
    paragraph_169959.scope .provider .permission .«为改进体验收集用户或终端用户评价反馈» s1 = .no ∧
    paragraph_169959.scope .user .possibility .«无法用某些增值服务» s1 = .yes ∧
    paragraph_169959.scope .user .effect .«仍可用核心功能» s1 = .yes := by
  decide +kernel

theorem aidge :
    let s0 := observe
      [.«Aidge», .«符合产品条款», .«合法活动», .«所示预期用途», .«符合条款», .«应本人请求针对其输入生成并交付»]
      [.«平台明示书面许可», .«平台有相应输出权益»]
    paragraph_171894.scope .user .permission .«集成下游系统应用功能向内外终端用户供给» s0 = .yes ∧
    paragraph_172756.scope .user .ban .«向第三方让与转租转授权或提供该使用权» s0 = .yes ∧
    paragraph_177225.scope .provider .effect .«不主张输出知识产权所有权» s0 = .yes ∧
    paragraph_179690.scope .provider .effect .«让与所持输出全部权益» s0 = .no ∧
    paragraph_183893.scope .parties .effect .«他人请求所得不属本用户输出且前述让与不及他人输出» s0 = .yes := by
  decide +kernel

theorem aidgeData :
    let s0 := observe
      [.«Aidge», .«终止服务», .«为完成备份灾备删除所需», .«正当法律程序需要», .«因法律监管或程序要求保留»]
      [.«另行明确同意训练»]
    paragraph_180059.scope .provider .ban .«用会员内容开发训练改进本服务模型» s0 = .yes ∧
    paragraph_180391.scope .provider .duty .«依指令删除相应会员内容» s0 = .yes ∧
    paragraph_180549.scope .provider .possibility .«为执行删除请求在备份灾备保留合理必要期间» s0 = .yes ∧
    paragraph_180731.scope .provider .permission .«必要范围继续保留全部或部分数据» s0 = .yes ∧
    paragraph_180731.scope .provider .duty .«安全存储并限制访问» s0 = .yes := by
  decide +kernel

theorem personal :
    let s0 := observe
      [.«万小智», .«遵守协议», .«已付全部适用费用», .«订阅期内», .«本人合法个人目的», .«应用所有者», .«使用平台子域名»]
      [.«自有合法经营目的», .«适用订单明许», .«附加协议明许»]
    paragraph_189189.scope .user .permission .«经平台界面有限非独占不可转让再许可访问使用» s0 = .yes ∧
    paragraph_189189.scope .parties .effect .«未授转售出租转许可白标或供第三方使用服务本身的权利» s0 = .yes ∧
    paragraph_197726.scope .user .duty .«公开前迁至合法享有或控制的自有域名并核验迁移配置安全» s0 = .yes ∧
    paragraph_197726.scope .user .duty .«为平台关联方抗辩赔偿含合理法律费用» s0 (toward := some .group) = .unknown ∧
    paragraph_193348.scope .user .ban .«借服务或输出编造传播虚假误导信息» s0 .common .assist = .yes := by
  decide +kernel

theorem hosting :
    let s0 := observe [.«万小智», .«提供用户内容», .«相应功能终止», .«平台书面明约»] [.«法规另有要求», .«终止服务», .«服务期届满»]
    paragraph_201214.scope .provider .effect .«传往中国香港并在香港处理» s0 = .yes ∧
    paragraph_202646.scope .provider .noDuty .«继续保存用户内容» s0 = .no ∧
    paragraph_202646.scope .provider .power .«删除用户内容» s0 = .no ∧
    paragraph_204963.scope .provider .power .«可删除所存用户内容» s0 = .yes ∧
    paragraph_204963.scope .user .effect .«相应使用权自动终止» s0 = .yes := by
  decide +kernel

theorem qualifications :
    let s0 := observe [.«阿里云认证», .«发现与真实身份不符»] [.«授权经销分销客户或终端用户», .«已取消资格», .«终端用户违反认证禁令»]
    paragraph_206450.scope .provider .power .«取消终端认证资格» s0 (toward := some .otherUser) = .yes ∧
    paragraph_206450.scope .provider .effect .«不退款» s0 .certificateFinding = .yes ∧
    paragraph_206450.scope .provider .effect .«不退款» s0 .certificateDecision = .no ∧
    paragraph_209071.scope .provider .power .«拒退授权码或其他相关费用» s0 = .no ∧
    paragraph_209169.scope .provider .power .«作废关联全部未用考试券» s0 (toward := some .otherUser) = .no := by
  decide +kernel

theorem containers :
    let s0 := observe [.«容器服务», .«ACK或ACS», .«平台依指令操作», .«已删除集群», .«条款冲突», .«必需第三方软件或服务»] []
    paragraph_216035.scope .user .effect .«依指示执行视为用户授权» s0 = .yes ∧
    paragraph_216479.scope .provider .effect .«停止供给» s0 = .yes ∧
    paragraph_209969.scope .parties .priority .«本条款优先» s0 = .yes ∧
    paragraph_211045.scope .parties .effect .«本节不授经反编译逆向等访问使用源码权» s0 = .yes := by
  decide +kernel

theorem recording :
    let s0 := observe [.«RealCallBuddy», .«使用录音», .«拟录音», .«录音地只要求一方»] [.«录音地要求全体同意»]
    paragraph_219093.scope .user .duty .«依法定形式取得全部当事人有效知情同意» s0 .recordAll = .yes ∧
    paragraph_219093.scope .user .duty .«依法定形式取得全部当事人有效知情同意» s0 .recordLocal = .no ∧
    paragraph_219093.scope .user .duty .«依法定形式取得所需一方有效知情同意» s0 .recordLocal = .yes ∧
    paragraph_219769.scope .user .duty .«录音开始前通知并取得所有当事人授权» s0 = .yes ∧
    paragraph_219864.scope .user .duty .«建立记录存储同意的机制» s0 = .yes := by
  decide +kernel

theorem calls :
    let s0 := observe [.«RealCallBuddy», .«用于模型改进微调测试基准等»] [.«不必要联系», .«非请求联系», .«另行明确事先书面同意»]
    paragraph_221657.scope .user .ban .«自动外呼» s0 .allAutoCalls = .yes ∧
    paragraph_221657.scope .user .ban .«自动外呼» s0 .intrusiveAutoCalls = .no ∧
    paragraph_223415.scope .provider .ban .«用于模型改进微调测试基准等» s0 = .yes ∧
    paragraph_223415.scope .provider .duty .«去标识或匿名化并最小必要依法使用» s0 = .yes ∧
    paragraph_220523.scope .provider .power .«自动或人工检测阻止禁用内容» s0 = .yes ∧
    paragraph_220523.scope .provider .noDuty .«审查所交内容» s0 = .yes := by
  decide +kernel

theorem recovery :
    let s0 := observe
      [.«购买使用付费产品», .«行使权利或救济», .«明示排他»]
      [.«免费产品», .«试用产品», .«授权经销分销客户或终端用户», .«迪拜中心初始期»]
    paragraph_9933.scope .user .effect .«服务保证为唯一排他救济» s0 = .yes ∧
    paragraph_226188.scope .parties .effect .«行使不影响其他法律衡平救济» s0 = .no := by
  decide +kernel

theorem addenda :
    let s0 := observe [.«美国公司签约», .«购用四项指定产品», .«购买云产品»] []
    let s1 := observe
      [.«新加坡附录适用», .«属会员第六点二条事项», .«认为本人或终端可补救违约且收书面通知三十日未改»]
      [.«至少三十日书面告知拟处置理由与避免方式», .«授权经销分销客户或终端用户»]
    let s2 := observe [.«欧洲附录适用», .«条款冲突»] []
    let s3 := observe [.«澳洲附录适用»] [.«澳消保法不公平条款项下小企业合同»]
    paragraph_227943.scope .parties .effect .«新加坡附录适用» s0 = .no ∧
    paragraph_234028.scope .parties .effect .«欧洲附录满足主体条件» s0 = .no ∧
    paragraph_236745.scope .parties .effect .«澳洲附录满足区域主体条件» s0 = .no ∧
    paragraph_227684.scope .parties .effect .«新加坡法院专属管辖» s0 = .yes ∧
    paragraph_231974.scope .provider .power .«停终指定产品或限账号权利» s1 = .no ∧
    paragraph_230015.scope .user .noDuty .«争议解决前支付合理异议金额» s1 = .unknown ∧
    paragraph_234612.scope .parties .priority .«欧洲附录仅冲突部分优先» s2 = .yes ∧
    paragraph_236082.scope .parties .priority .«替代原管辖准据法» s2 = .yes ∧
    paragraph_238325.scope .parties .priority .«替代原管辖准据法» s3 = .no ∧
    paragraph_237991.scope .parties .effect .«不限制排除依法不得免限的双方及董雇代理责任» s3 = .yes := by
  decide +kernel

theorem everyInputMatters (r : Rule) (hr : r ∈ agreement.rules)
    (input : Fact × Bool) (hi : input ∈ r.gate.inputs) (value : Truth) :
    r.gate.response input value := by
  have all : agreement.rules.all (fun x ↦ x.gate.sensitive) = true := by decide +kernel
  have keys : r.gate.sensitive = true := List.all_eq_true.mp all r hr
  have values := List.all_eq_true.mp keys input hi
  have hv : value ∈ [Truth.yes, .no, .unknown] := by cases value <;> simp
  exact of_decide_eq_true (List.all_eq_true.mp values value hv)

end Lean4Terms.Analysis.Alibaba.CloudInternationalProducts
