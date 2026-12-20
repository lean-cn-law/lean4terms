import Lean4Terms.Corporations.Alibaba.AlibabaCloud.CN.ProductServices.Effective20261203He3ba8c85.Agreement

namespace Lean4Terms.Analysis.Alibaba.CloudProducts
open Lean4Terms.Agreements Lean4Terms.Corporations.Alibaba.AlibabaCloud.CN.ProductServices.Effective20261203He3ba8c85

set_option maxHeartbeats 14000000
set_option maxRecDepth 16000

theorem witnesses : agreement.checked = true := by decide +kernel

theorem everyRuleHasWitness (r : Rule) (hr : r ∈ agreement.rules) :
    ∃ s : Evidence, r.gate.eval s = .yes := by
  have ok : agreement.rules.all (fun x ↦ decide (x.gate.eval x.gate.exampleState = .yes)) = true := by
    decide +kernel
  exact ⟨_, of_decide_eq_true (List.all_eq_true.mp ok r hr)⟩

theorem creation :
    let s0 := observe [.«先付费», .«已付款», .«已开通», .«经API或类似集成开通»] [.«已获登录凭据», .«另有约定»]
    let s1 := observe [.«先付费», .«下单未立即付费», .«七日内售罄»] [.«七日届满仍未付费»]
    paragraph_499.scope .user .duty .«遵守本协议» s0 = .yes ∧
    paragraph_1554.scope .user .duty .«定期或购买前查阅更新并确保知晓含义» s0 = .yes ∧
    paragraph_2090.scope .user .effect .«取得密钥口令即可使用» s0 = .no ∧
    paragraph_2090.scope .parties .effect .«期限自开通而非收到凭据起算» s0 = .yes ∧
    paragraph_3688.scope .parties .effect .«订单及服务合意失效» s1 = .yes := by
  decide +kernel

theorem renewal :
    let s0 := observe [.«先付费», .«双方愿意续期», .«图形工作站», .«包年包月», .«需继续使用», .«自动续费扣款»] [.«另有明确约定»]
    paragraph_3788.scope .user .duty .«至少提前七日支付续费» s0 .renewBySeventh = .yes ∧
    paragraph_3788.scope .user .duty .«到期前七日内支付续费» s0 .renewWithinSeven = .yes ∧
    paragraph_20741.scope .user .advice .«到期七日前续费» s0 = .yes ∧
    paragraph_5020.scope .parties .effect .«自动续费按扣费时价格» s0 = .yes := by
  decide +kernel

theorem serious :
    let s0 := observe [.«严重违反协议»] [.«已决定提前终止»]
    paragraph_2856.scope .provider .power .«提前终止服务直至清除全部数据» s0 = .yes ∧
    paragraph_2856.scope .parties .effect .«服务期限提前终止» s0 .cloudTrigger = .yes ∧
    paragraph_2856.scope .parties .effect .«服务期限提前终止» s0 .cloudExercise = .no ∧
    paragraph_3278.scope .provider .duty .«未消费预付款退回云账号» s0 = .unknown := by
  decide +kernel

theorem refund :
    let s0 := observe
      [.«先付费», .«期满前无理由擅自退订», .«时长或用量承诺优惠», .«无理由擅自退订», .«开放搜索», .«支付成功后五日内»]
      [.«支付成功超过五日»]
    let s1 := observe [.«先付费», .«开放搜索», .«支付成功超过五日»] [.«支付成功后五日内»]
    paragraph_2175.scope .provider .power .«依页面订单恢复官网价或收违约金或退订退款手续费» s0 = .yes ∧
    paragraph_4103.scope .provider .power .«依展示或订单恢复原价收违约金手续费或已用券等值款可并用» s0 = .yes ∧
    paragraph_17395.scope .user .permission .«无理由退款» s0 = .yes ∧
    paragraph_17395.scope .provider .effect .«不支持退款» s0 = .no ∧
    paragraph_17395.scope .user .permission .«无理由退款» s1 = .no ∧
    paragraph_17395.scope .provider .effect .«不支持退款» s1 = .yes := by
  decide +kernel

theorem payments :
    let s0 := observe [.«对账单有异议», .«按期异议», .«账单协商期间», .«账单协商不成», .«用户有充分依据»] [.«另有约定»]
    let s1 := observe [.«逾期未提出», .«电子书面通知», .«发送成功»] [.«另有约定»]
    paragraph_4844.scope .user .duty .«收到账单后五工作日内提出异议» s0 = .yes ∧
    paragraph_4844.scope .user .duty .«先付无异议部分» s0 = .yes ∧
    paragraph_4844.scope .parties .effect .«以平台系统数据为准» s0 = .no ∧
    paragraph_13896.scope .provider .effect .«成功发送即视为送达» s1 = .yes ∧
    paragraph_4844.scope .user .effect .«视为无异议» s1 = .yes ∧
    paragraph_4844.scope .parties .effect .«以平台系统数据为准» s1 = .unknown := by
  decide +kernel

theorem sweep :
    let s0 := observe
      [.«未按时付费», .«平台或关联方负有到期债务», .«同人多云账号», .«部分账号欠费»]
      [.«已书面通知用户», .«合计资金不足抵欠费及其他应付款»]
    paragraph_5695.scope .group .power .«暂停支付到期债务» s0 (toward := some .user) = .yes ∧
    paragraph_5695.scope .group .power .«以到期债务直接抵应付费用» s0 (toward := some .user) = .no ∧
    paragraph_5813.scope .parties .effect .«各账号独立计费» s0 = .yes ∧
    paragraph_5813.scope .provider .power .«合并处置所有账号费用» s0 = .yes ∧
    paragraph_5813.scope .provider .power .«拒绝和终止全部账号服务» s0 = .no := by
  decide +kernel

theorem delinquency :
    let s0 := observe
      [.«欠费», .«有业务数据»]
      [.«服务期届满», .«服务提前终止», .«因欠费终止服务或技术支持», .«法规明确规定», .«主管部门要求», .«双方另约»]
    let s1 := observe [.«有业务数据», .«欠费», .«因欠费终止服务或技术支持», .«缓冲期届满», .«主管部门要求»] []
    paragraph_6012.scope .provider .duty .«仅在产品约定缓冲期存储业务数据» s0 = .no ∧
    paragraph_10418.scope .provider .duty .«仅在产品约定缓冲期存储业务数据» s0 .arrearsOnly = .yes ∧
    paragraph_10418.scope .provider .duty .«仅在产品约定缓冲期存储业务数据» s0 .arrearsTermination = .no ∧
    paragraph_10418.scope .provider .effect .«删除全部业务数据及缓存备份» s0 .arrearsOnly = .unknown ∧
    paragraph_6012.scope .provider .effect .«删除全部业务数据及缓存备份» s1 = .no ∧
    paragraph_10418.scope .provider .effect .«删除全部业务数据及缓存备份» s1 .arrearsTermination = .no := by
  decide +kernel

theorem confidential :
    let s0 := observe
      [.«为资质认定标准认证需要向有关机构披露», .«保密信息», .«发现泄露», .«市场推广», .«案例展示», .«用户享知识产权»]
      [.«用户同意», .«协议另约»]
    paragraph_12447.scope .parties .effect .«保密限制例外» s0 = .yes ∧
    paragraph_12447.scope .parties .duty .«必要最少披露并要求机构按不低于本协议标准保密» s0 = .yes ∧
    paragraph_12583.scope .parties .duty .«合作采取一切合理措施减损» s0 = .yes ∧
    paragraph_15854.scope .provider .permission .«向潜在客户展示用户名称商标等商业标识及项目作案例» s0 = .yes ∧
    paragraph_15854.scope .provider .ban .«违反知识产权与保密约定» s0 = .yes ∧
    paragraph_11105.scope .provider .ban .«使用修改复制传播改变散布发行发表用户成果» s0 = .yes := by
  decide +kernel

theorem outage :
    let s0 := observe [.«平台原因», .«连续七十二小时不能正常使用», .«平台不可控原因», .«网络堵塞», .«法律允许限额»] []
    let s1 := observe [.«平台原因», .«连续七十二小时不能正常使用», .«平台过错致产品服务不可用»] [.«平台不可控原因»]
    paragraph_13118.scope .user .power .«终止接受服务» s0 = .no ∧
    paragraph_13179.scope .provider .duty .«按相应SLA补偿» s0 = .unknown ∧
    paragraph_13242.scope .provider .effect .«赔偿不超违约前该服务十二个月实缴总额» s0 = .yes ∧
    paragraph_14402.scope .parties .effect .«视为不可抗力» s0 = .yes ∧
    paragraph_13118.scope .user .power .«终止接受服务» s1 = .yes ∧
    paragraph_13179.scope .provider .duty .«按相应SLA补偿» s1 = .yes := by
  decide +kernel

theorem maintenance :
    let s0 := observe [.«升级巡检维护», .«短时中断或暂停», .«将有短时中断或暂停», .«配置维护升级需短时中断»] [.«影响正常使用»]
    let s1 := observe [.«升级巡检维护», .«短时中断或暂停», .«影响正常使用», .«配置维护升级需短时中断»] []
    paragraph_2671.scope .provider .disclaimer .«短时中断或暂停责任» s0 = .yes ∧
    paragraph_2671.scope .provider .duty .«合理时间提前通知» s0 = .yes ∧
    paragraph_13048.scope .provider .effect .«不属平台违约» s0 = .yes ∧
    paragraph_2671.scope .provider .disclaimer .«短时中断或暂停责任» s1 = .no ∧
    paragraph_13048.scope .provider .effect .«不属平台违约» s1 = .yes := by
  decide +kernel

theorem stagedRetention :
    let s0 := observe
      [.«日志服务», .«按量付费», .«开放搜索», .«首欠满二十四小时», .«实际欠费满七日»]
      [.«充值足够清欠», .«暂停满七日同刻», .«七日内补清全部欠费»]
    paragraph_17080.scope .provider .effect .«暂停冻结操作并存储计费» s0 = .yes ∧
    paragraph_17180.scope .provider .effect .«终止停供及不可逆清空日志全部数据» s0 = .no ∧
    paragraph_17769.scope .provider .effect .«终止停供及不可逆清空所存全部数据» s0 = .yes := by
  decide +kernel

theorem messages :
    let s0 := observe
      [.«消息队列», .«按量付费», .«持续欠费», .«适用的延停权益已届满», .«暂停服务或技术支持», .«服务暂停», .«有业务数据»]
      [.«法规另规», .«主管部门要求», .«双方另约», .«暂停满七日»]
    paragraph_18646.scope .provider .effect .«暂停服务或技术支持» s0 = .yes ∧
    paragraph_18838.scope .user .effect .«无法经控制台接口或其他途径访问实例消息» s0 = .yes ∧
    paragraph_18909.scope .provider .duty .«暂停后七自然日留存业务数据» s0 = .yes ∧
    paragraph_18909.scope .provider .effect .«释放实例及永久删除关联数据缓存备份» s0 = .no := by
  decide +kernel

theorem timebases :
    let s0 := observe [.«MaxCompute», .«实际欠费满十五日», .«自欠费起十五日内未付清», .«暂停起十五日内»] [.«自暂停起十五日内未付清»]
    paragraph_22372.scope .provider .duty .«暂停起十五日内存储并计算存储费» s0 = .yes ∧
    paragraph_22372.scope .provider .effect .«终止并不可恢复清空所存全部数据» s0 .windowOnDebt = .yes ∧
    paragraph_22372.scope .provider .effect .«终止并不可恢复清空所存全部数据» s0 .windowOnPause = .no := by
  decide +kernel

theorem creative :
    let s0 := observe [.«商品微电影», .«单独使用设计元素»] [.«已付费»]
    paragraph_23661.scope .user .effect .«享有除音乐外微电影著作权» s0 = .yes ∧
    paragraph_23804.scope .user .ban .«单独使用微电影设计元素含音乐» s0 = .yes ∧
    paragraph_23804.scope .provider .power .«要求赔偿» s0 = .unknown ∧
    paragraph_23941.scope .user .permission .«生成微电影» s0 = .yes ∧
    paragraph_23941.scope .user .effect .«付费后方可下载使用» s0 = .yes := by
  decide +kernel

theorem queue :
    let s0 := observe [.«DataLakeAnalytics», .«充值恢复服务», .«欠费时异步排队», .«请求被丢弃»] [.«恢复时仍在队列»]
    paragraph_24481.scope .provider .effect .«丢弃请求» s0 = .yes ∧
    paragraph_24481.scope .provider .effect .«恢复后续执行» s0 .queueAtArrears = .yes ∧
    paragraph_24481.scope .provider .effect .«恢复后续执行» s0 .queueAtRecovery = .no ∧
    paragraph_24481.scope .user .effect .«丢弃后须重交方能续执行» s0 = .yes := by
  decide +kernel

theorem blockchain :
    let s0 := observe [.«区块链服务», .«分布式身份», .«欠费»] [.«组织型Fabric», .«蚂蚁链资源»]
    paragraph_25095.scope .provider .effect .«停接口禁上传查看核验并保留已上传数据» s0 = .yes ∧
    paragraph_24782.scope .provider .effect .«释放实例并不可逆清除业务数据» s0 = .no ∧
    paragraph_25024.scope .provider .effect .«释放实例并不可逆清除业务数据» s0 = .no := by
  decide +kernel

theorem gateways :
    let s0 := observe [.«云存储网关», .«本地部署», .«按量付费», .«首欠满二十四小时», .«首欠满十五日»] [.«充值足够清欠», .«阿里云部署»]
    let s1 := observe
      [.«云存储网关», .«固期或资源包», .«服务到期», .«有后付费服务»]
      [.«续购固期或资源包», .«继续使用», .«双方另约», .«法定例外»]
    paragraph_27424.scope .provider .effect .«停服冻结并保留本地缓存但不可读» s0 = .yes ∧
    paragraph_27599.scope .provider .effect .«停服并不可逆删除缓存» s0 = .no ∧
    paragraph_27821.scope .provider .effect .«视为续订使用按量网关并计费» s1 .gatewayDeemed = .yes ∧
    paragraph_27821.scope .provider .effect .«视为续订使用按量网关并计费» s1 .gatewayContinued = .no := by
  decide +kernel

theorem specifics :
    let s0 := observe [.«全局事务», .«先付费», .«下单满三日», .«下单未立即付费»] [.«已付服务费», .«七日届满仍未付费», .«七日内售罄»]
    let s1 := observe [.«先付费», .«DataWorks»] [.«专属钉钉»]
    paragraph_19096.scope .parties .effect .«订单失效» s0 = .yes ∧
    paragraph_3688.scope .parties .effect .«订单及服务合意失效» s0 = .no ∧
    paragraph_34735.scope .parties .effect .«包年包月先付费到期自动释放» s1 = .yes ∧
    paragraph_34277.scope .parties .effect .«钉钉中国或关联方有所有权知识产权并保留未授权益» s1 = .no := by
  decide +kernel

theorem cluster :
    let s0 := observe [.«CDDC», .«服务到期», .«到期前未续费», .«到期前书面通知不再使用»] [.«DataWorks»]
    paragraph_35202.scope .provider .effect .«释放实例» s0 = .no ∧
    paragraph_36421.scope .parties .effect .«预付到期自动释放» s0 = .yes ∧
    paragraph_36526.scope .provider .effect .«暂停冻结仍存储计费» s0 .clusterParallel = .yes ∧
    paragraph_36526.scope .provider .effect .«暂停冻结仍存储计费» s0 .writtenSwitch = .no ∧
    paragraph_36673.scope .provider .effect .«到期后不存不计费并终止不可逆清空数据» s0 = .yes := by
  decide +kernel

theorem providerLoss :
    let s0 := observe [.«容器镜像», .«违反同步用途约定致损», .«违反同步用途约定»] [.«VR成像仪»]
    paragraph_31197.scope .provider .power .«立即终止使用» s0 = .yes ∧
    paragraph_31197.scope .provider .liability .«承担平台或第三方全部损失» s0 .lossBySubject = .yes ∧
    paragraph_31197.scope .user .liability .«承担平台或第三方全部损失» s0 .lossBySubject = .unknown ∧
    paragraph_31197.scope .user .liability .«承担平台或第三方全部损失» s0 .lossByBreach = .yes ∧
    paragraph_37235.scope .user .liability .«承担平台或第三方全部损失» s0 .lossByBreach = .no := by
  decide +kernel

theorem assurance :
    let s0 := observe [.«机器学习PAI», .«使用第三方模型», .«开发应用向公众提供服务», .«涉及用户备案», .«商业考虑»] [.«第三方模型备案完成»]
    paragraph_32297.scope .user .effect .«仅可调用作内部研究及测试» s0 = .yes ∧
    paragraph_32297.scope .user .duty .«依法另行履行监管备案» s0 = .no ∧
    paragraph_32766.scope .provider .power .«无需事前通知中止关停下架三方服务» s0 = .yes ∧
    paragraph_32766.scope .provider .duty .«合理时间事后通知» s0 = .unknown ∧
    paragraph_32913.scope .user .ban .«以任何方式使用AGPL许可代码模型等内容» s0 = .yes := by
  decide +kernel

theorem communications :
    let s0 := observe [.«伶鹊», .«使用智能催收», .«使用录音», .«模板审核通过»] []
    paragraph_40240.scope .user .duty .«确保录音合规并获相关方合法授权» s0 = .yes ∧
    paragraph_40530.scope .provider .power .«审核外发模板及单方判断是否违约» s0 = .yes ∧
    paragraph_40530.scope .provider .noDuty .«审核外发模板» s0 = .yes ∧
    paragraph_40530.scope .provider .effect .«不表示认可» s0 = .yes ∧
    paragraph_40770.scope .user .ban .«将输出作为信贷审批授信信用评估等依据» s0 = .yes := by
  decide +kernel

theorem mirrors :
    let s0 := observe
      [.«适用法明示允许», .«无影云电脑或云应用», .«微软产品», .«所列四版RDS», .«云服务器或其他产品所供微软镜像»]
      [.«适用法律允许»]
    paragraph_43497.scope .user .ban .«制作微软产品副本» s0 = .yes ∧
    paragraph_43521.scope .user .ban .«反向工程反向编译反汇编微软产品» s0 = .no ∧
    paragraph_51436.scope .user .ban .«反向工程反向编译反汇编微软产品» s0 = .no ∧
    paragraph_103327.scope .user .ban .«反向工程反向编译反汇编微软产品» s0 = .no ∧
    paragraph_103461.scope .group .disclaimer .«微软或供应商及平台直接间接后果赔偿补偿责任» s0 .mirrorCapWhole (toward := some .user) = .no ∧
    paragraph_103461.scope .group .disclaimer .«微软或供应商及平台直接间接后果赔偿补偿责任» s0 .mirrorCapWarranty (toward := some .user) = .yes := by
  decide +kernel

theorem trigger :
    let s0 := observe
      [.«开通并使用云电脑AI», .«使用Agent», .«可能产生重大影响的操作», .«提供本服务所必需», .«专业事项»]
      [.«无影AgenticComputer»]
    paragraph_44268.scope .provider .ban .«用业务数据训练模型» s0 = .no ∧
    paragraph_44268.scope .provider .permission .«用业务数据训练模型» s0 = .unknown ∧
    paragraph_44903.scope .user .ban .«仅凭输出决策或执行» s0 = .yes ∧
    paragraph_45022.scope .user .duty .«执行前完成人工核验确认» s0 = .yes ∧
    paragraph_83056.scope .organization .duty .«执行前完成人工核验确认» s0 = .no := by
  decide +kernel

theorem feedback :
    let s0 := observe [.«DMS智能数据助手», .«已去标识化», .«用户已评价反馈»] [.«无法重新识别特定个人»]
    let s1 := observe [.«DMS智能数据助手», .«已去标识化», .«用户已评价反馈», .«无法重新识别特定个人»] []
    paragraph_49301.scope .provider .effect .«收集评价反馈改进对话与体验» s0 = .no ∧
    paragraph_49301.scope .provider .effect .«收集评价反馈改进对话与体验» s1 = .yes := by
  decide +kernel

theorem exam :
    let s0 := observe [.«阿里云认证», .«发现与真实身份不符»] [.«发生第五十七点四任一违规», .«数字证书管理»]
    let s1 := observe [.«数字证书管理», .«购买起三十日内»] [.«提交审核申请»]
    let s2 := observe [.«数字证书管理», .«购买起三十日内», .«提交审核申请»] []
    paragraph_49532.scope .provider .power .«取消认证资格» s0 = .yes ∧
    paragraph_49532.scope .provider .effect .«不退考试费» s0 .certificateFinding = .yes ∧
    paragraph_49532.scope .provider .effect .«不退考试费» s0 .certificateDecision = .unknown ∧
    paragraph_49659.scope .provider .effect .«不提供分数明细查询及复核» s0 = .yes ∧
    paragraph_50101.scope .provider .power .«作废全部关联未用考券且无补偿» s0 = .no ∧
    paragraph_50205.scope .user .permission .«退款» s0 = .no ∧
    paragraph_50205.scope .user .permission .«退款» s1 = .yes ∧
    paragraph_50205.scope .user .permission .«退款» s2 = .no := by
  decide +kernel

theorem advisor :
    let s0 := observe
      [.«支持计划», .«已用顾问», .«不再希望继续», .«智能顾问», .«订阅支持计划期间», .«特定场景»]
      [.«退订支持计划», .«已授权代巡检»]
    paragraph_56717.scope .user .power .«取消勾选终止顾问服务» s0 .separateAdvisor = .yes ∧
    paragraph_56717.scope .user .power .«取消勾选终止顾问服务» s0 .planRequired = .no ∧
    paragraph_57064.scope .user .permission .«另授平台及专家代巡检权» s0 = .yes ∧
    paragraph_57359.scope .provider .permission .«代巡检查询分析给风险指导» s0 = .no ∧
    paragraph_57359.scope .user .power .«随时在权限页调整代巡检授权» s0 = .yes := by
  decide +kernel

theorem business :
    let s0 := observe [.«信息核验», .«核实授权情况», .«未经书面同意转让», .«平台已发书面通知»] [.«平台事先书面同意», .«违约金不足补损»]
    paragraph_60961.scope .parties .effect .«江苏智能科技公司提供以实际订购为准的核验且商户含个人团队组织» s0 = .yes ∧
    paragraph_61394.scope .user .duty .«必要协助含提供页面合同截图» s0 = .yes ∧
    paragraph_61394.scope .user .effect .«不因检查或结论免除保证义务责任» s0 = .yes ∧
    paragraph_62174.scope .user .duty .«发书面通知后五工作日内支付五十万元违约金» s0 = .yes ∧
    paragraph_62174.scope .user .duty .«补足损失» s0 = .no ∧
    paragraph_62174.scope .provider .power .«中止或提前终止协议» s0 = .yes := by
  decide +kernel

theorem dataV :
    let s0 := observe [.«DataV», .«勾选自动续费», .«云账号余额不足致自动续费失败»] [.«绑定云账号余额足»]
    let s1 := observe [.«DataV», .«服务期内», .«注册方限制登录», .«因登录限制暂停或终止»] []
    paragraph_65426.scope .user .duty .«到期前三十日内确保支付宝余额足» s0 = .yes ∧
    paragraph_65426.scope .provider .effect .«自动扣绑定云账号余额作新期费用» s0 = .no ∧
    paragraph_65426.scope .user .liability .«自动续费失败后果» s0 = .yes ∧
    paragraph_65817.scope .provider .effect .«限用且服务期不中断» s1 = .yes ∧
    paragraph_66028.scope .provider .effect .«不退已收服务费» s1 = .yes := by
  decide +kernel

theorem automation :
    let s0 := observe [.«机器人流程自动化», .«许可期内», .«约定内部目的», .«使用其中开源软件», .«协议期内», .«本协议另约»] []
    paragraph_67885.scope .user .permission .«使用软件可用功能» s0 = .yes ∧
    paragraph_67978.scope .user .duty .«仅在自身办公场所且自控服务器上使用存储» s0 = .yes ∧
    paragraph_68096.scope .user .ban .«反编译反汇编工程拆卸或其他试图获得源码» s0 = .no ∧
    paragraph_68188.scope .parties .priority .«开源协议优先» s0 = .yes ∧
    paragraph_68251.scope .user .ban .«使非开源部分面临强制开源风险» s0 = .yes := by
  decide +kernel

theorem mail :
    let s0 := observe [.«企业邮箱», .«使用权争议», .«服务到期», .«关闭日起十日内未续»] [.«及时续费»]
    paragraph_68773.scope .provider .power .«自行判断采取适当措施» s0 = .yes ∧
    paragraph_68773.scope .provider .noDuty .«自行判断采取适当措施» s0 = .yes ∧
    paragraph_69518.scope .provider .effect .«到期终止并关闭账号» s0 = .yes ∧
    paragraph_69518.scope .provider .power .«删除账号全部数据» s0 = .yes ∧
    paragraph_69518.scope .provider .effect .«删除账号全部数据» s0 = .unknown ∧
    paragraph_69518.scope .parties .effect .«删除不可恢复» s0 = .unknown := by
  decide +kernel

theorem agentBay :
    let s0 := observe [.«无影AgentBay», .«拟向境外传个人或业务数据», .«提供本服务所必需»] []
    let s1 := observe [.«无影AgentBay», .«拟向境外传个人或业务数据», .«依用户配置», .«已采取法定措施»] [.«提供本服务所必需»]
    paragraph_74370.scope .provider .duty .«传输前采取法定措施» s0 .necessaryTransfer = .no ∧
    paragraph_74370.scope .provider .duty .«传输前采取法定措施» s0 .allSafeguards = .yes ∧
    paragraph_74370.scope .provider .permission .«依同意或配置选择传输» s0 = .unknown ∧
    paragraph_74370.scope .provider .effect .«依同意或配置选择传输» s1 = .yes ∧
    paragraph_74370.scope .provider .duty .«传输前采取法定措施» s1 .necessaryTransfer = .yes := by
  decide +kernel

theorem cloudLinux :
    let s0 := observe [.«AlibabaCloudLinux», .«首次部署», .«法律允许», .«使用更新丢失损坏数据所致»] [.«首次安装»]
    let s1 := observe [.«AlibabaCloudLinux», .«双方另约», .«使用更新丢失损坏数据所致»] [.«法律允许»]
    paragraph_75844.scope .user .effect .«视为接受且许可立即生效» s0 = .yes ∧
    paragraph_76042.scope .provider .effect .«按现状提供» s0 = .unknown ∧
    paragraph_76418.scope .provider .disclaimer .«服务中断受阻» s0 = .yes ∧
    paragraph_76042.scope .provider .noDuty .«提供明示默示法定等担保» s1 = .no ∧
    paragraph_76418.scope .provider .disclaimer .«服务中断受阻» s1 = .no ∧
    paragraph_76097.scope .provider .noDuty .«保证不中断无错误或纠正全部瑕疵» s1 = .yes := by
  decide +kernel

theorem twoConsents :
    let s0 := observe [.«睿呼宝», .«训练含客户或终端用户个人信息或生成内容», .«控制台上传外呼数据», .«对方已有效明确拒绝»] []
    paragraph_78356.scope .user .duty .«获明确有效授权并履行必要告知» s0 = .yes ∧
    paragraph_78356.scope .user .duty .«上传前就外呼获单独明示同意且合规» s0 = .yes ∧
    paragraph_78692.scope .user .ban .«再次外呼» s0 = .yes ∧
    paragraph_78553.scope .provider .effect .«取得基于所供语料训练模型全部知识产权含权重参数衍生版本» s0 = .yes := by
  decide +kernel

theorem regions :
    let s0 := observe [.«开析», .«协商选Global版», .«传输仍含重要数据», .«睿译宝», .«极致版»] []
    paragraph_87153.scope .user .duty .«提交前自行匿名化» s0 = .yes ∧
    paragraph_87153.scope .user .duty .«自行履行告知同意影响评估申报等并承担合规责任» s0 = .yes ∧
    paragraph_98903.scope .user .advice .«提交前自行匿名化» s0 = .yes ∧
    paragraph_98903.scope .user .duty .«提交前自行匿名化» s0 = .unknown := by
  decide +kernel

theorem training :
    let s0 := observe [.«开析», .«应要求排障协助», .«万相数字人»] [.«明确授权训练», .«执行用户服务要求»]
    paragraph_86176.scope .provider .ban .«未经授权使用或披露业务数据» s0 = .no ∧
    paragraph_86176.scope .provider .ban .«用于训练平台模型» s0 .trainExpress = .yes ∧
    paragraph_86176.scope .provider .ban .«用于训练平台模型» s0 .trainCarveout = .no ∧
    paragraph_86176.scope .provider .permission .«用于训练平台模型» s0 .trainCarveout = .unknown ∧
    paragraph_79712.scope .provider .ban .«用于训练平台模型» s0 = .yes := by
  decide +kernel

theorem innovation :
    let s0 := observe
      [.«Aidge», .«适用法律允许», .«符合隐私政策», .«用于本服务Agent创新», .«上传或产生的业务数据»]
      [.«输入内容», .«明确授权训练»]
    paragraph_90570.scope .provider .permission .«全球非独占免费可转授使用复制处理修改分析存储展示» s0 .innovationInput = .no ∧
    paragraph_90570.scope .provider .permission .«全球非独占免费可转授使用复制处理修改分析存储展示» s0 .innovationData = .yes ∧
    paragraph_90570.scope .provider .ban .«用于训练平台模型» s0 = .yes ∧
    paragraph_90570.scope .provider .permission .«用于训练平台模型» s0 = .unknown := by
  decide +kernel

theorem verification :
    let s0 := observe
      [.«Aidge», .«直接发指令并授权执行», .«支付含订阅扣费», .«通过代理执行重要操作», .«暂停要求手动输入点击确认»]
      [.«已手动确认»]
    paragraph_92098.scope .user .effect .«视为本人发起并授权» s0 = .yes ∧
    paragraph_92362.scope .parties .effect .«属重要操作» s0 = .yes ∧
    paragraph_92269.scope .provider .effect .«自动暂停任务» s0 = .yes ∧
    paragraph_92624.scope .user .duty .«核对意图金额范围及风险» s0 = .yes ∧
    paragraph_92624.scope .user .effect .«视为本人真实意思表示» s0 = .no := by
  decide +kernel

theorem spaces :
    let s0 := observe [.«Aidge», .«应邀加入企业空间», .«空间管理员», .«丧失成员资格», .«成员违规»] [.«空间已指示»]
    let s1 := observe [.«Aidge», .«成员违规», .«因成员违规处置»] []
    paragraph_94427.scope .user .liability .«与管理员连带担责» s0 = .yes ∧
    paragraph_94767.scope .provider .power .«依空间指示删除或转移身份相关内容» s0 = .no ∧
    paragraph_94767.scope .administrator .power .«说明用户政策及影响服务数据设置» s0 .spaceNoticePower (toward := some .user) = .yes ∧
    paragraph_94767.scope .administrator .duty .«说明用户政策及影响服务数据设置» s0 .spaceNoticePower (toward := some .user) = .unknown ∧
    paragraph_94767.scope .administrator .duty .«说明用户政策及影响服务数据设置» s0 .spaceNoticeDuty (toward := some .user) = .yes ∧
    paragraph_94956.scope .provider .power .«单独处置或整体限制» s0 = .yes ∧
    paragraph_94956.scope .provider .effort .«合理期内提前通知» s0 = .unknown ∧
    paragraph_94956.scope .provider .effort .«合理期内提前通知» s1 = .yes := by
  decide +kernel

theorem generated :
    let s0 := observe [.«开析», .«Aidge», .«特定场景», .«申请无显式标识内容», .«发布或传播该无显式标识内容»] []
    paragraph_85132.scope .user .permission .«申请无显式标识内容» s0 = .yes ∧
    paragraph_85305.scope .user .duty .«显著标识或提示为人工智能生成合成» s0 = .yes ∧
    paragraph_88701.scope .user .permission .«申请无显式标识内容» s0 = .yes ∧
    paragraph_88875.scope .user .duty .«显著标识或提示为人工智能生成合成» s0 = .yes := by
  decide +kernel

theorem locality :
    let s0 := observe [.«ModelX», .«业务数据含个人信息», .«停止使用», .«收到权利协助请求»] [.«服务终止»]
    paragraph_100952.scope .provider .ban .«将业务数据用于运维分析模型训练或其他自用» s0 = .yes ∧
    paragraph_101520.scope .group .duty .«合理期限配合» s0 (toward := some .user) = .yes ∧
    paragraph_101750.scope .user .duty .«及时删除产品中个人信息» s0 = .yes ∧
    paragraph_101750.scope .provider .duty .«依法定期限保留或删除个人信息» s0 = .no ∧
    paragraph_101828.scope .provider .ban .«全流程传至境外服务器或存储节点» s0 = .yes := by
  decide +kernel

theorem windows :
    let s0 := observe
      [.«云服务器快照», .«对象存储OSS», .«按量付费», .«首欠满十五日», .«首欠满二十四小时»]
      [.«充值足够清欠», .«暂停满十五日同刻», .«十五日内付清欠费»]
    paragraph_102883.scope .provider .effect .«删除快照数据» s0 .windowOnDebt = .yes ∧
    paragraph_104661.scope .provider .effect .«暂停冻结操作并存储计费» s0 = .yes ∧
    paragraph_104767.scope .provider .effect .«终止停供及不可逆清空所存全部数据» s0 .windowOnDebt = .yes ∧
    paragraph_104767.scope .provider .effect .«终止停供及不可逆清空所存全部数据» s0 .windowOnPause = .no := by
  decide +kernel

theorem preempt :
    let s0 := observe [.«抢占式实例», .«出价低于现价», .«已持续使用满一小时», .«待回收满五分钟», .«依低价条款收回», .«服务费用不足»] []
    paragraph_103919.scope .provider .effect .«进入待回收状态» s0 = .yes ∧
    paragraph_103919.scope .provider .effect .«收回并立即释放清数据» s0 = .yes ∧
    paragraph_104212.scope .user .permission .«首欠起续用一小时» s0 = .no ∧
    paragraph_104377.scope .provider .noDuty .«承诺可用性可靠性» s0 = .yes := by
  decide +kernel

theorem pds :
    let s0 := observe [.«网盘与相册PDS», .«CDE额度耗尽», .«使用AI服务»] [.«服务停止超过十五日», .«另行明确同意训练»]
    paragraph_105146.scope .provider .effect .«暂停AI但不影响基础存储访问» s0 = .yes ∧
    paragraph_105146.scope .provider .effect .«不再保留数据且删除不可恢复» s0 = .no ∧
    paragraph_105307.scope .provider .ban .«使用上传存储处理数据训练AI» s0 = .yes := by
  decide +kernel

theorem versions :
    let s0 := observe [.«文件存储», .«按量付费», .«暂停满七日同刻», .«通用型NAS»] [.«极速型NAS», .«CPFS», .«暂停满十五日同刻»]
    let s1 := observe [.«文件存储», .«按量付费», .«暂停满七日同刻», .«极速型NAS»] [.«暂停满十五日同刻»]
    paragraph_105711.scope .provider .effect .«终止停供及不可逆清空所存全部数据» s0 = .no ∧
    paragraph_105835.scope .provider .effect .«终止停供及不可逆清空所存全部数据» s0 = .no ∧
    paragraph_105835.scope .provider .effect .«终止停供及不可逆清空所存全部数据» s1 = .yes := by
  decide +kernel

theorem consistency :
    let s0 := observe [.«AI实人认证», .«人证一致性比对», .«业务数据含用户个资», .«受托第三方模型方»] [.«法律法规要求单独同意»]
    paragraph_106306.scope .external .duty .«仅依指示及约定处理且模型仅用于一致性比对» s0 = .yes ∧
    paragraph_106532.scope .user .duty .«确保合法基础充分告知及必要授权同意含转委托» s0 = .yes ∧
    paragraph_106532.scope .user .duty .«取得单独同意» s0 = .no ∧
    paragraph_106703.scope .provider .permission .«转委托第三方模型方处理相关业务数据» s0 = .yes := by
  decide +kernel


/-- Unpaid, hourly example in a fixed-offset time zone. Negative clock
    observations mean the deadline has yet to arrive, not that payment occurred. -/
private def unpaid (freeze debt suspended : Truth) : Evidence := fun
  | .«对象存储OSS» | .«按量付费» => .yes
  | .«充值足够清欠» | .«十五日内付清欠费» | .«暂停起十五日内付清欠费» => .no
  | .«首欠满二十四小时» => freeze
  | .«首欠满十五日» => debt
  | .«暂停满十五日同刻» => suspended
  | _ => .unknown

private def aged (first pause now : Nat) :=
  unpaid (if first + 24 ≤ now then .yes else .no)
    (if first + 360 ≤ now then .yes else .no)
    (if pause + 360 ≤ now then .yes else .no)

/-- Vary only the origin, with the same unpaid history and reference instant. -/
theorem ossGap (first pause now : Nat) :
    let s := aged first pause now
    (paragraph_104767.scope .provider .effect .«终止停供及不可逆清空所存全部数据»
        s .windowOnDebt = .yes ∧
     paragraph_104767.scope .provider .effect .«终止停供及不可逆清空所存全部数据»
        s .windowOnPause = .no) ↔
      first + 360 ≤ now ∧ now < pause + 360 := by
  have timeline (z x y : Truth) :
      paragraph_104767.scope .provider .effect .«终止停供及不可逆清空所存全部数据»
          (unpaid z x y) .windowOnDebt = x ∧
      paragraph_104767.scope .provider .effect .«终止停供及不可逆清空所存全部数据»
          (unpaid z x y) .windowOnPause = y := by
    cases z <;> cases x <;> cases y <;> decide +kernel
  dsimp only [aged]
  rw [(timeline _ _ _).1, (timeline _ _ _).2]
  simp

theorem ossWitness :
    let s := aged 0 24 360
    paragraph_104661.scope .provider .effect .«暂停冻结操作并存储计费» s = .yes ∧
    paragraph_104767.scope .provider .effect .«终止停供及不可逆清空所存全部数据»
        s .windowOnDebt = .yes ∧
    paragraph_104767.scope .provider .effect .«终止停供及不可逆清空所存全部数据»
        s .windowOnPause = .no ∧
    paragraph_104767.scope .provider .effect .«终止停供及不可逆清空所存全部数据»
        (aged 0 24 384) .windowOnPause = .yes := by
  decide +kernel

theorem everyInputMatters (r : Rule) (hr : r ∈ agreement.rules)
    (input : Fact × Bool) (hi : input ∈ r.gate.inputs) (value : Truth) :
    r.gate.response input value := by
  have all : agreement.rules.all (fun x ↦ x.gate.sensitive) = true := by decide +kernel
  have keys : r.gate.sensitive = true := List.all_eq_true.mp all r hr
  have values := List.all_eq_true.mp keys input hi
  have hv : value ∈ [Truth.yes, .no, .unknown] := by cases value <;> simp
  exact of_decide_eq_true (List.all_eq_true.mp values value hv)

end Lean4Terms.Analysis.Alibaba.CloudProducts
