import Lean4Terms.Domains.Terms.Agreement

namespace Lean4Terms.Corporations.Alibaba.Taobao.CN.VipAnnual.Effective20221220H51b9a703

open Lean4Terms.Agreements

-- 版本 · 年卡入口所指会员服务版本生效日期
def paragraph_24 : Clause :=
  clause 24 "@24" "7e848d39ed3fef5f" [] (reason := "年卡入口所指会员服务版本生效日期")

-- 索引 · 平台对应的效果为索引不限制条款解释
def paragraph_48 : Clause :=
  clause 48 "@48" "b4a558db03a8f9ff" [
    express .provider .effect .user [.«索引不限制条款解释»],
    express .user .advice .provider [.«细读条文»]]

-- 审阅 · 用户应同意前理解全文重点阅读限责法律争议
def paragraph_122 : Clause :=
  clause 122 "@122" "cadcd3bcffdb2c2e" [
    express .user .duty .provider [.«同意前理解全文重点阅读限责法律争议»],
    express .provider .duty .user [.«以加粗下划线标明免责限责»],
    express .user .permission .provider [.«咨询客服»] { required := [.«疑问»] }]

-- 成立 · 按页面阅读同意且完成全部开通程序时，双方对应的效果为接受协议并成为会员
def paragraph_259 : Clause :=
  clause 259 "@259" "f1bdd431352e92ec" [
    express .parties .effect .provider [.«接受协议并成为会员»] { required := [.«按页面阅读同意», .«完成全部开通程序»] },
    express .user .duty .provider [.«立即停止开通»] { required := [.«不同意协议或其中任何约定»] }]

-- 纳入 · 双方对应的效果为与淘宝共签并补充平台协议构成整体、已公布适用全体会员规则等效纳入
def paragraph_392 : Clause :=
  clause 392 "@392" "6786ffb6f6f47962" [
    express .parties .effect .provider [.«与淘宝共签并补充平台协议构成整体», .«已公布适用全体会员规则等效纳入»],
    express .parties .effect .provider [.«后续规则同效纳入»]
      { required := [.«依法定程序公布生效»] }]
    (needs := ["淘宝平台服务协议@T", "适用会员的条款和规则"])

-- 淘宝会员 · 依约守规则且完全民事行为能力时，用户对应的效果为属淘宝会员
def paragraph_570 : Clause :=
  clause 570 "1.1" "14be6eda58da3bc0" [
    express .user .effect .provider [.«属淘宝会员»] { required := [.«依约守规则», .«完全民事行为能力»] },
    express .group .effect .provider [.«淘宝及天猫四家公司共同提供会员服务»]]
    (needs := ["淘宝平台服务协议@T", "淘宝网规则", "天猫规则"])

-- 特殊会员 · 属淘宝会员且交易及使用记录良好且满足开通条件且自主签署且按页面标准付费时，用户对应的效果为取得特殊身份
def paragraph_766 : Clause :=
  clause 766 "1.2" "77eb666064724c0d" [
    express .user .effect .provider [.«取得特殊身份»]
      { required := [.«属淘宝会员», .«交易及使用记录良好», .«满足开通条件», .«自主签署», .«按页面标准付费»] },
    express .provider .effect .user [.«名称依开通流程和前台页面»]] (sources := [570])

-- 权益 · 开通会员时，用户对应的效果为包括平台内标识折扣红包积分赠礼客服等及联名权益资格
def paragraph_892 : Clause :=
  clause 892 "1.3" "3c78d6f5e0839763" [
    express .user .effect .provider [.«包括平台内标识折扣红包积分赠礼客服等及联名权益资格»] { required := [.«开通会员»] },
    express .user .permission .provider [.«经会员中心查阅»],
    express .provider .effect .user [.«按业务更新增减权益»],
    express .provider .effect .user [.«新增更新适用本协议»] { excluded := [.«特殊说明»] },
    express .provider .duty .user [.«经服务页通知公告»] { required := [.«权益调整»] }] (needs := ["会员中心权益展示"])

-- 服务 · 平台对应的效果为为获取使用会员权益提供服务
def paragraph_1362 : Clause :=
  clause 1362 "1.4" "8a751852f02ee4e4" [
    express .provider .effect .user [.«为获取使用会员权益提供服务»]] (sources := [892])

-- 选择 · 用户对应的效果为开放获取资格须交易及使用记录良好
def paragraph_1425 : Clause :=
  clause 1425 "2.1" "80f6fb39292eb416" [
    express .user .effect .provider [.«开放获取资格须交易及使用记录良好»],
    express .user .permission .provider [.«会员中心查条件»],
    express .user .power .provider [.«决定是否开通»] { required := [.«仍在申请含续费重开»] },
    express .provider .power .user [.«接受或拒绝申请»] { required := [.«仍在申请含续费重开»] }]

-- 能力 · 用户应开通使用始终保持完全民事权利能力行为能力及履约能力
def paragraph_1545 : Clause :=
  clause 1545 "2.2" "42806779725c57b5" [
    express .user .duty .provider [.«开通使用始终保持完全民事权利能力行为能力及履约能力»]]

-- 账号 · 开通会员前时，用户应先注册或登录淘宝并绑定实名支付宝
def paragraph_1621 : Clause :=
  clause 1621 "2.3" "cf91f8d8a4cca48a" [
    express .user .duty .provider [.«先注册或登录淘宝并绑定实名支付宝»] { required := [.«开通会员前»] }]

-- 费用 · 申请开通时，用户应按页面提示支付方可开通
def paragraph_1687 : Clause :=
  clause 1687 "2.4" "f3576b598698afc9" [
    express .user .duty .provider [.«按页面提示支付方可开通»] { required := [.«申请开通»] },
    express .provider .power .external [.«指示收取服务费»] { required := [.«申请开通»] },
    express .external .permission .user [.«依指示自支付账户扣至指定账户»]
      { required := [.«获得本次授权», .«收到淘宝扣款指令»] },
    express .provider .possibility .user [.«调整服务费», .«提供收费增值服务»] { required := [.«权益市场业务发展»] },
    express .provider .effect .user [.«调费自公布日起生效»] { required := [.«已公布费用调整»] },
    express .provider .effect .user [.«不影响本期开通»] { required := [.«调费生效前已开通»] },
    express .user .duty .provider [.«按生效新价付费»] { required := [.«到期续费», .«新价已生效»] },
    express .provider .duty .user [.«收费前适当通知标准»] { required := [.«增值服务拟收费»] },
    express .user .power .provider [.«拒绝收费增值项目»]]

-- 续费 · 当期届满前提前完成续费且下一周期未正式生效时，用户可随时申请续费部分退款
def paragraph_1985 : Clause :=
  clause 1985 "2.5" "2cece1549a42035e" [
    express .user .permission .provider [.«随时申请续费部分退款»]
      { required := [.«当期届满前提前完成续费», .«下一周期未正式生效»] }]

-- 公开 · 成功开通且服务有效期内时，平台应在评价问答消息等页以标识公开会员身份
def paragraph_2053 : Clause :=
  clause 2053 "2.6" "55f7d8261a7d12a4" [
    express .provider .duty .user [.«在评价问答消息等页以标识公开会员身份»] { required := [.«成功开通», .«服务有效期内»] }]

-- 期间 · 已开通时，平台对应的效果为开通当日起算三百六十五天
def paragraph_2165 : Clause :=
  clause 2165 "3.1" "4859b111b76e9d9b" [
    express .provider .effect .user [.«开通当日起算三百六十五天»] { required := [.«已开通»] },
    express .user .duty .provider [.«续费或重新申请»] { required := [.«期满想继续»] },
    express .provider .possibility .user [.«单项权益设特殊效期»],
    express .provider .priority .user [.«按权益规则确定特殊效期»]
      { required := [.«有权益特殊效期规则»] }
      (takesPriority := ["会员通用期间"])]
    (needs := ["会员通用期间", "权益使用规则"])

-- 特则 · 平台可能对发放获取使用消耗设具体规则
def paragraph_2292 : Clause :=
  clause 2292 "3.2" "642a3daad74a85f7" [
    express .provider .possibility .user [.«对发放获取使用消耗设具体规则»],
    express .parties .effect .provider [.«具体权益规则纳入»],
    express .provider .priority .user [.«对应具体权益使用规则优先»]
      { required := [.«适用该类具体权益规则», .«与本协议不一致»] }
      (takesPriority := ["会员服务协议"])]
    (needs := ["会员服务协议", "权益使用规则"])

-- 联名 · 第三方对应的效果为三方实际提供权益商品功能服务
def paragraph_2431 : Clause :=
  clause 2431 "3.3" "8a68f77338133c2b" [
    express .external .effect .user [.«三方实际提供权益商品功能服务»],
    express .provider .permission .user [.«在会员中心展示联名权益说明»] { required := [.«获三方合法授权»] }]

-- 账户 · 该权益须激活或绑定时，用户应先激活或绑定三方账号
def paragraph_2518 : Clause :=
  clause 2518 "3.3.1" "f0246e19846a1acf" [
    express .user .duty .provider [.«先激活或绑定三方账号»] { required := [.«该权益须激活或绑定»] },
    express .provider .effect .user [.«未操作致不能享受不视为淘宝违约»]
      { required := [.«该权益须激活或绑定», .«未操作导致无法使用»] },
    express .provider .noDuty .user [.«退费或服务补偿»]
      { required := [.«该权益须激活或绑定», .«未操作导致无法使用»] }] (sources := [2431])

-- 分工 · 平台对应的效果为仅提供联名权益获取资格、实际服务另与三方约定、无权在此作三方使用授权保证支持
def paragraph_2637 : Clause :=
  clause 2637 "3.3.2" "9239082f64c24fbc" [
    express .provider .effect .user [.«仅提供联名权益获取资格», .«实际服务另与三方约定», .«无权在此作三方使用授权保证支持»],
    express .provider .disclaimer .user [.«三方服务稳定持续有效保证»],
    express .user .permission .provider [.«联系淘宝咨询»] { required := [.«获取资格有疑问或需求»] },
    express .provider .effort .user [.«积极协调解决»] { required := [.«获取资格有疑问或需求», .«已联系淘宝»] },
    express .user .permission .external [.«联系三方»] { required := [.«取得资格后实际使用有疑问或需求»] },
    express .user .permission .external [.«与三方协商»]
      { required := [.«使用第三方内容争议»] }] (sources := [2431])
    (needs := ["第三方协议规则"])

-- 数据 · 后列三项分为资格判断、服务传递与使用反馈
def paragraph_2955 : Clause :=
  clause 2955 "3.3.3" "53097baf1fd91771" [] (sources := [2431]) (reason := "后列三项分为资格判断、服务传递与使用反馈")

-- 状态 · 用于联名资格判断提醒或发放时，平台应向页面所列伙伴提供开通状态和时间
def paragraph_2997 : Clause :=
  clause 2997 "3.3.3(1)" "fad6183382d575c2" [
    express .provider .duty .external [.«向页面所列伙伴提供开通状态和时间»]
      { required := [.«用于联名资格判断提醒或发放»] }] (sources := [2955])

-- 传递 · 三方协议具体授权且符合隐私政策且服务必要且最小时，平台应向第三方提供有限相关信息
def paragraph_3109 : Clause :=
  clause 3109 "3.3.3(2)" "94b9f232936dca10" [
    express .provider .duty .external [.«向第三方提供有限相关信息»]
      { required := [.«三方协议具体授权», .«符合隐私政策», .«服务必要且最小»] },
    express .user .permission .provider [.«停用第三方服务»] { required := [.«不愿三方取得资料»] },
    express .provider .duty .user [.«停止向第三方传递信息»]
      { required := [.«收到三方停传通知»] }] (sources := [2955])
    (needs := ["第三方协议", "隐私政策"])

-- 回传 · 联名权益获取状态协调或安全验证时，平台对应的效果为收集联名手机号账号激活绑定状态及使用核销金额等
def paragraph_3241 : Clause :=
  clause 3241 "3.3.3(3)" "e5c57c5732f5f10a" [
    express .provider .effect .user [.«收集联名手机号账号激活绑定状态及使用核销金额等»]
      { required := [.«联名权益获取状态协调或安全验证»] }] (sources := [2955])

-- 更新 · 平台对应的效果为更新服务功能界面含增删功能
def paragraph_3410 : Clause :=
  clause 3410 "3.4" "a98cf42a222139fa" [
    express .provider .effect .user [.«更新服务功能界面含增删功能»],
    express .provider .effect .user [.«变更后适用本协议»] { excluded := [.«特殊说明»] }]

-- 验证 · 用户不得非本人使用服务或权益
def paragraph_3501 : Clause :=
  clause 3501 "3.5" "b1769ec3273591f3" [
    express .user .ban .provider [.«非本人使用服务或权益»],
    express .provider .possibility .user [.«要求用开通淘宝账号或绑定三方账号»],
    express .provider .duty .user [.«启动安全验证并不定期发送流程»] { required := [.«获取联名权益»] },
    express .user .duty .provider [.«按提示用开通账号登录会员中心验证»] { required := [.«收到验证流程»] },
    express .user .effect .provider [.«可正常使用相应联名权益»] { required := [.«已按流程通过安全验证»] },
    express .user .duty .provider [.«自设保管用户名密码和已有生物特征»]]

-- 交付 · 用户被建议不将账户给他人使用
def paragraph_3798 : Clause :=
  clause 3798 "3.6" "f345b373f2b14bb5" [
    express .user .advice .provider [.«不将账户给他人使用»],
    express .provider .effect .user [.«默认操作为本人行为»],
    express .userOrThird .liability .provider [.«本人及实际使用人自担后果»] { required := [.«账户经他人使用产生后果»] }]

-- 不当 · 用户应合理使用会员服务
def paragraph_3949 : Clause :=
  clause 3949 "3.7" "e20c659d4d024ff7" [
    express .user .duty .provider [.«合理使用会员服务»],
    express .user .ban .provider [.«营利或非法获利», .«转让转移会员服务或权益», .«出借会员服务或权益»],
    express .provider .effect .user [.«取消资格并回收已发权益»] { required := [.«有合理理由怀疑不当使用»] },
    express .user .ban .provider [.«要求退还会员服务费»] { required := [.«有合理理由怀疑不当使用»] },
    express .user .liability .provider [.«承担不当使用行为及后果»] { required := [.«不当使用»] },
    express .provider .claim .user [.«追偿»] { required := [.«不当使用», .«致淘宝损失»] }]

-- 诚信 · 用户应获取使用遵守诚信
def paragraph_4203 : Clause :=
  clause 4203 "3.8" "8ce147a4b7f70605" [
    express .user .duty .provider [.«获取使用遵守诚信»],
    express .provider .possibility .user [.«拒绝申请», .«终止或中止已开通服务», .«取消或暂停部分全部既得权益»]
      { required := [.«合理怀疑任一所列失信情形»] },
    express .user .ban .provider [.«要求退换已付会员费»] { required := [.«合理怀疑任一所列失信情形», .«已付会员费»] }]

-- 手段 · 不正当或失信开通时，用户对应的效果为列入失信情形
def paragraph_4362 : Clause :=
  clause 4362 "3.8(1)" "d7fbb33e1f3d66f0" [
    express .user .effect .provider [.«列入失信情形»] { required := [.«不正当或失信开通»] }] (sources := [4203])

-- 用途 · 用权益所得商品服务非个人消费使用时，用户对应的效果为列入失信情形
def paragraph_4413 : Clause :=
  clause 4413 "3.8(2)" "189928725b3da38b" [
    express .user .effect .provider [.«列入失信情形»]
      { required := [.«用权益所得商品服务非个人消费使用»] }] (sources := [4203])

-- 其他 · 其他违反诚信行为时，用户对应的效果为列入失信情形
def paragraph_4449 : Clause :=
  clause 4449 "3.8(3)" "06afedb17ec663ad" [
    express .user .effect .provider [.«列入失信情形»] { required := [.«其他违反诚信行为»] }] (sources := [4203])

-- 通知 · 平台可能消息通知短信提供会员权益信息
def paragraph_4467 : Clause :=
  clause 4467 "3.9" "3f5b3e1ba4866f16" [
    express .provider .possibility .user [.«消息通知短信提供会员权益信息»]]

-- 提供者 · 业务调整或渠道变化时，平台可能变更服务主体
def paragraph_4540 : Clause :=
  clause 4540 "3.10" "2987b92f8f069d36" [
    express .provider .possibility .user [.«变更服务主体»] { alternatives := [.«业务调整», .«渠道变化»] },
    express .group .duty .user [.«新提供者履行协议供给服务»] { required := [.«提供者变更»] },
    express .provider .effect .user [.«不影响用户协议权益»] { required := [.«提供者变更»] }]

-- 到期 · 服务有效期届满，排除已续费或已重新开通时，平台对应的效果为会员服务终止及对应权益失效
def paragraph_4659 : Clause :=
  clause 4659 "4.1" "b3a8189669851c87" [
    express .provider .effect .user [.«会员服务终止及对应权益失效»]
      { required := [.«服务有效期届满»],
        excluded := [.«已续费», .«已重新开通»] }]

-- 违约 · 用户应按协议和规则使用遵守限制履行义务
def paragraph_4722 : Clause :=
  clause 4722 "4.2" "96fcdcf1163de53e" [
    express .user .duty .provider [.«按协议和规则使用遵守限制履行义务»],
    express .provider .power .user [.«按违约情况中止终止或解除协议»] { required := [.«违反本协议»] }]

-- 当期 · 开通并进入当期有效期时，平台对应的效果为系统即时交付并持续提供权益且整体成本不可分
def paragraph_4834 : Clause :=
  clause 4834 "4.3" "ad7fed181ad6346e" [
    express .provider .effect .user [.«系统即时交付并持续提供权益且整体成本不可分»] { required := [.«开通并进入当期有效期»] },
    express .user .ban .provider [.«要求退还部分或全部会员费»] { required := [.«所列情形导致会员服务终止或中止»] }]

-- 放弃 · 自身原因未及时使用或主动放弃权益时，用户对应的效果为所列不退费事由
def paragraph_5010 : Clause :=
  clause 5010 "4.3(1)" "1cab2e31ffb9aac4" [
    express .user .effect .provider [.«所列不退费事由»]
      { alternatives := [.«自身原因未及时使用», .«主动放弃权益»] }] (sources := [4834])

-- 账号 · 淘宝依约注销账号或淘宝依约终止会员资格时，用户对应的效果为所列不退费事由
def paragraph_5046 : Clause :=
  clause 5046 "4.3(2)" "3e3d5b87cf284484" [
    express .user .effect .provider [.«所列不退费事由»]
      { alternatives := [.«淘宝依约注销账号», .«淘宝依约终止会员资格»] }] (sources := [4834])
    (needs := ["淘宝平台服务协议@T", "平台规则及会员权益规则"])

-- 变动 · 因正常变动主张主动退出时，用户对应的效果为所列不退费事由
def paragraph_5106 : Clause :=
  clause 5106 "4.3(3)" "25afb76367910f6c" [
    express .user .effect .provider [.«所列不退费事由»]
      { required := [.«因正常变动主张主动退出»] }] (sources := [4834])

-- 三方 · 用户与第三方规则致无法享受联名权益时，用户对应的效果为所列不退费事由
def paragraph_5159 : Clause :=
  clause 5159 "4.3(4)" "cc1f2a6edf5ccb88" [
    express .user .effect .provider [.«所列不退费事由»]
      { required := [.«用户与第三方规则致无法享受联名权益»] }] (sources := [4834])

-- 根本违约 · 违法违约欺诈滥用或损害等构成根本违约且导致不能继续履约而终止时，用户对应的效果为所列不退费事由
def paragraph_5205 : Clause :=
  clause 5205 "4.3(5)" "3a2d4349876046bd" [
    express .user .effect .provider [.«所列不退费事由»]
      { required := [.«违法违约欺诈滥用或损害等构成根本违约», .«导致不能继续履约而终止»] }] (sources := [4834])

-- 停服 · 业务调整等无法继续供给时，平台应至少提前三十天通知终止
def paragraph_5290 : Clause :=
  clause 5290 "4.4" "8c08bc77dbd3a054" [
    express .provider .duty .user [.«至少提前三十天通知终止»] { required := [.«业务调整等无法继续供给»] },
    express .provider .duty .user [.«按剩余整月比例退款»] { required := [.«淘宝自身原因无法继续服务»] }]

-- 存续 · 协议终止时，双方对应的效果为不影响终止前权利义务
def paragraph_5389 : Clause :=
  clause 5389 "4.5" "b81df9ff907b3ac0" [
    express .parties .effect .provider [.«不影响终止前权利义务»] { required := [.«协议终止»] },
    express .user .liability .provider [.«赔偿损失及合理律师取证等费用»]
      { required := [.«用户原因导致第三方索赔行政处罚等», .«产生损失或费用»] },
    express .provider .power .user [.«要求公开媒体声明消除影响»] { required := [.«个人行为损害淘宝商誉»] }]

-- 尽力 · 平台尽力尽最大努力保障技术信息安全有效准确可靠
def paragraph_5543 : Clause :=
  clause 5543 "5.1" "cec2aeafa1073637" [
    express .provider .effort .user [.«尽最大努力保障技术信息安全有效准确可靠»],
    express .provider .disclaimer .user [.«直接或间接损失»]
      { required := [.«所列原因导致履行障碍瑕疵延迟或变更», .«因此致损»] }]

-- 不可抗力 · 灾害罢工战争命令等不可抗力时，平台对应的效果为属所列免责原因
def paragraph_5660 : Clause :=
  clause 5660 "5.1.1" "be624314bcb33686" [
    express .provider .effect .user [.«属所列免责原因»]
      { required := [.«灾害罢工战争命令等不可抗力»] }] (sources := [5543])

-- 公共服务 · 电信调整故障通讯网络等公共服务因素时，平台对应的效果为属所列免责原因
def paragraph_5706 : Clause :=
  clause 5706 "5.1.2" "c914468107b12c0d" [
    express .provider .effect .user [.«属所列免责原因»]
      { required := [.«电信调整故障通讯网络等公共服务因素»] }] (sources := [5543])

-- 用户原因 · 用户设备软件系统硬件线路故障或未依约使用时，平台对应的效果为属所列免责原因
def paragraph_5740 : Clause :=
  clause 5740 "5.1.3" "be01415860dfff42" [
    express .provider .effect .user [.«属所列免责原因»]
      { alternatives := [.«用户设备软件系统硬件线路故障», .«未依约使用»] }] (sources := [5543])

-- 应急 · 已善意管理，紧急设备系统故障维护或网络信息数据安全事件时，平台对应的效果为属所列免责原因
def paragraph_5795 : Clause :=
  clause 5795 "5.1.4" "5ef12b95e6f24dc7" [
    express .provider .effect .user [.«属所列免责原因»]
      { required := [.«已善意管理»],
        alternatives := [.«紧急设备系统故障维护», .«网络信息数据安全事件»] }] (sources := [5543])

-- 封顶 · 淘宝原因，会员服务不正常中断或会员服务不可用时，平台对应的效果为赔偿上限为本约实际收取相关服务费总额
def paragraph_5840 : Clause :=
  clause 5840 "5.2" "f8575a2773805c87" [
    express .provider .effect .user [.«赔偿上限为本约实际收取相关服务费总额»]
      { required := [.«淘宝原因»],
        alternatives := [.«会员服务不正常中断», .«会员服务不可用»] }]

-- 变动 · 法律法规变化或维护服务秩序需要或保护用户权益需要时，平台有权修改协议
def paragraph_5935 : Clause :=
  clause 5935 "6.1" "f1b56b80d487c310" [
    express .provider .power .user [.«修改协议»]
      { alternatives := [.«法律法规变化», .«维护服务秩序需要», .«保护用户权益需要»] },
    express .provider .duty .user [.«经法定或约定程序通知»] { required := [.«协议变更»] },
    express .provider .effect .user [.«依法生效»] { required := [.«协议变更»] }]

-- 试用 · 平台可能对特定用户提供试用或临时会员服务
def paragraph_6087 : Clause :=
  clause 6087 "6.2" "b66916250a8bdf58" [
    express .provider .possibility .user [.«对特定用户提供试用或临时会员服务»],
    express .provider .effect .user [.«试用临时服务适用本协议»]
      { required := [.«试用或临时服务»],
        excluded := [.«具体服务另有说明»] },
    express .user .power .provider [.«随时经账户选择试用期满不入会»] { required := [.«试用用户»] }]

-- 不放弃 · 平台对应的效果为未坚持或强制严格遵守不构成放弃
def paragraph_6195 : Clause :=
  clause 6195 "6.3" "240bb953225535f5" [
    express .provider .effect .user [.«未坚持或强制严格遵守不构成放弃»]]

-- 服务 · 用户可致电会员客服
def paragraph_6233 : Clause :=
  clause 6233 "6.4" "36ff00fa7197b084" [
    express .user .permission .provider [.«致电会员客服»]]

def agreement : Agreement where
  version := "alibaba-taobao-vipannual-cn-51b9a703f3955538"
  operator := "浙江淘宝网络有限公司、淘宝（中国）软件有限公司、浙江天猫网络有限公司和浙江天猫技术有限公司共同提供淘宝会员服务"
  clauses := [
    paragraph_24, paragraph_48, paragraph_122, paragraph_259,
    paragraph_392, paragraph_570, paragraph_766, paragraph_892,
    paragraph_1362, paragraph_1425, paragraph_1545, paragraph_1621,
    paragraph_1687, paragraph_1985, paragraph_2053, paragraph_2165,
    paragraph_2292, paragraph_2431, paragraph_2518, paragraph_2637,
    paragraph_2955, paragraph_2997, paragraph_3109, paragraph_3241,
    paragraph_3410, paragraph_3501, paragraph_3798, paragraph_3949,
    paragraph_4203, paragraph_4362, paragraph_4413, paragraph_4449,
    paragraph_4467, paragraph_4540, paragraph_4659, paragraph_4722,
    paragraph_4834, paragraph_5010, paragraph_5046, paragraph_5106,
    paragraph_5159, paragraph_5205, paragraph_5290, paragraph_5389,
    paragraph_5543, paragraph_5660, paragraph_5706, paragraph_5740,
    paragraph_5795, paragraph_5840, paragraph_5935, paragraph_6087,
    paragraph_6195, paragraph_6233]

end Lean4Terms.Corporations.Alibaba.Taobao.CN.VipAnnual.Effective20221220H51b9a703
