import Lean4Terms.Domains.Terms.Agreement

namespace Lean4Terms.Corporations.Alibaba.Cainiao.CN.Account.Effective20231130H133877a1

open Lean4Terms.Agreements

-- 日期 · 本版列明发布日期
def paragraph_32 : Clause :=
  clause 32 "@32" "4928ba8d2d314b0e" [] (reason := "本版列明发布日期")

-- 历史 · 列出历次发布版本索引
def paragraph_52 : Clause :=
  clause 52 "@52" "9fad60edbc03b55c" [] (needs := ["历史版本"]) (reason := "列出历次发布版本索引")

-- 简称 · 合称所供产品与服务
def paragraph_165 : Clause :=
  clause 165 "@165" "785545778fa1cf36" [] (reason := "合称所供产品与服务")

-- 生效 · 双方对应的效果为发布日立即生效、索引关键词不影响解释
def paragraph_190 : Clause :=
  clause 190 "@190" "9a3d6d7dc2234524" [
    express .parties .effect .provider [.«发布日立即生效», .«索引关键词不影响解释»],
    express .user .advice .provider [.«细读各条»]]

-- 阅读 · 完成注册取得账号时，用户对应的效果为接受协议
def paragraph_283 : Clause :=
  clause 283 "@283" "ffb0fcb6f696124d" [
    express .user .effect .provider [.«接受协议»] { required := [.«完成注册取得账号»] },
    express .user .duty .provider [.«注册前审慎阅读尤其免责限责适法管辖»],
    express .provider .effect .user [.«下划线粗体标识重点»],
    express .user .permission .provider [.«咨询客服»] { required := [.«有疑问»] },
    express .provider .duty .user [.«解释条款»] { required := [.«用户就条款咨询»] },
    express .user .ban .provider [.«继续操作»] { required := [.«不接受任一约定»] }]

-- 主体 · 经营者或服务提供者单称或合称，列杭州菜鸟物流信息科技、菜鸟网络科技等
def paragraph_489 : Clause :=
  clause 489 "1.1" "af39a7baec217c88" [] (reason := "经营者或服务提供者单称或合称，列杭州菜鸟物流信息科技、菜鸟网络科技等")

-- 入口 · 包括官网和菜鸟应用、包裹侠、驿站、驿站掌柜、驿站商业、驿发购、乡村或溪鸟、橙运、小哥等不同终端
def paragraph_665 : Clause :=
  clause 665 "1.2" "756b997da17ff96d" [] (reason := "包括官网和菜鸟应用、包裹侠、驿站、驿站掌柜、驿站商业、驿发购、乡村或溪鸟、橙运、小哥等不同终端")

-- 阿里平台 · 包括两个阿里站、天猫国际、阿里云、速卖通、神马及所列其他服务，列举不证明仍在运营
def paragraph_847 : Clause :=
  clause 847 "1.3" "9bea2c3e2d18c7e1" [] (reason := "包括两个阿里站、天猫国际、阿里云、速卖通、神马及所列其他服务，列举不证明仍在运营")

-- 淘宝平台 · 包括淘宝天猫一淘聚划算阿里妈妈和飞猪等
def paragraph_1114 : Clause :=
  clause 1114 "1.4" "f75593efae34fc3b" [] (reason := "包括淘宝天猫一淘聚划算阿里妈妈和飞猪等")

-- 支付宝 · 指支付宝中国网络技术有限公司
def paragraph_1252 : Clause :=
  clause 1252 "1.5" "3a0715764824c238" [] (reason := "指支付宝中国网络技术有限公司")

-- 合同 · 双方对应的效果为用户和菜鸟受合同约束
def paragraph_1297 : Clause :=
  clause 1297 "2.1" "645bd435b14e0f6c" [
    express .parties .effect .provider [.«用户和菜鸟受合同约束»]]

-- 关联 · 相关主体可子公司或关联实体代表菜鸟提供服务
def paragraph_1331 : Clause :=
  clause 1331 "2.2" "83311dec76e492c7" [
    express .group .permission .user [.«子公司或关联实体代表菜鸟提供服务»]]

-- 变更 · 平台可能因业务调整转让权利义务、因新服务增加经营者
def paragraph_1428 : Clause :=
  clause 1428 "2.3" "56177b4efb8c5fc3" [
    express .provider .possibility .user [.«因业务调整转让权利义务», .«因新服务增加经营者»],
    express .external .effect .user [.«受让人履约供服务并不影响用户权益»] { required := [.«转让完成»] },
    express .user .effect .provider [.«同意新增经营者履约»] { required := [.«使用新增服务»] },
    express .user .permission .provider [.«按具体服务与影响权益行为对象确定相对方»] { required := [.«发生争议»] }]

-- 补充 · 使用特定服务时，用户可能需符合准入且另签业务条款
def paragraph_1625 : Clause :=
  clause 1625 "2.4" "47302c3fc8cf4f93" [
    express .user .possibility .provider [.«需符合准入且另签业务条款»] { required := [.«使用特定服务»] },
    express .parties .effect .provider [.«业务条款并入同效»]
      { required := [.«已签业务条款»] }]
    (needs := ["具体业务条款"])

-- 注册 · 完成注册取得账号时，用户对应的效果为已充分理解接受协议成为用户
def paragraph_1870 : Clause :=
  clause 1870 "3.1" "bc7bd3138d0b63ce" [
    express .user .effect .provider [.«已充分理解接受协议成为用户»] { required := [.«完成注册取得账号»] }]

-- 资格 · 组织应大陆合法设立并具相应业务资质且订约履约不受相关地禁止
def paragraph_1934 : Clause :=
  clause 1934 "3.2" "25d1e7991b40067c" [
    express .organization .duty .provider [.«大陆合法设立并具相应业务资质且订约履约不受相关地禁止»],
    express .organization .duty .provider [.«立即停止注册»] { required := [.«非自然人资格不符»] },
    express .organization .liability .provider [.«依法承担不利后果»] { required := [.«非自然人资格不符», .«继续注册»] }]

-- 限制 · 属贸易限制制裁等受限对象时，用户应立即停止注册
def paragraph_2084 : Clause :=
  clause 2084 "3.3" "36ed58c50fcee83a" [
    express .user .duty .provider [.«立即停止注册»] { required := [.«属贸易限制制裁等受限对象»] },
    express .user .liability .provider [.«依法承担不利后果»] { required := [.«属贸易限制制裁等受限对象», .«继续注册»] },
    express .provider .power .user [.«停服注销等»] { required := [.«属贸易限制制裁等受限对象», .«继续注册»] }]

-- 账号 · 用户可自建账号
def paragraph_2227 : Clause :=
  clause 2227 "4.1" "0d72ff641f39f5a0" [
    express .user .permission .provider [.«自建账号»],
    express .user .possibility .provider [.«经管理者分配取得账号»],
    express .user .possibility .provider [.«需另守管理者规则»] { required := [.«管理者分配»] },
    express .administrator .possibility .user [.«访问或停用账号»]
      { required := [.«管理者分配»] }]
    (needs := ["管理者附加条款"])

-- 禁止 · 以下八款约束账号注册和使用
def paragraph_2342 : Clause :=
  clause 2342 "4.2" "37f3a004ed7f4d99" [] (reason := "以下八款约束账号注册和使用")

-- 法规 · 用户不得使用违反信息内容生态治理第六或七条的账号信息
def paragraph_2379 : Clause :=
  clause 2379 "4.2.(一)" "bd7e42f9a8cb32a5" [
    express .user .ban .provider [.«使用违反信息内容生态治理第六或七条的账号信息»]] (sources := [2342])
    (needs := ["网络信息内容生态治理规定"])

-- 组织 · 用户不得假冒仿冒捏造政党机关企事业及社会组织等名称标识
def paragraph_2410 : Clause :=
  clause 2410 "4.2.(二)" "f99c8b0800cc3e37" [
    express .user .ban .provider [.«假冒仿冒捏造政党机关企事业及社会组织等名称标识»]] (sources := [2342])

-- 国家 · 用户不得假冒仿冒捏造国家地区或国际组织名称标识
def paragraph_2455 : Clause :=
  clause 2455 "4.2.(三)" "a7830990d717d382" [
    express .user .ban .provider [.«假冒仿冒捏造国家地区或国际组织名称标识»]] (sources := [2342])

-- 新闻 · 用户不得假冒仿冒捏造新闻媒体名称标识或擅用新闻属性名称标识
def paragraph_2487 : Clause :=
  clause 2487 "4.2.(四)" "5220d1d71ad5c872" [
    express .user .ban .provider [.«假冒仿冒捏造新闻媒体名称标识或擅用新闻属性名称标识»]] (sources := [2342])

-- 地名 · 用户不得假冒仿冒或恶意关联重要空间地理名称标识
def paragraph_2562 : Clause :=
  clause 2562 "4.2.(五)" "1e4e29e06a98c59b" [
    express .user .ban .provider [.«假冒仿冒或恶意关联重要空间地理名称标识»]] (sources := [2342])

-- 夹带 · 损害公益目的或谋不正当利益目的时，用户不得故意夹带联系信息等或使用谐音相近符号等
def paragraph_2611 : Clause :=
  clause 2611 "4.2.(六)" "1db755027283bced" [
    express .user .ban .provider [.«故意夹带联系信息等或使用谐音相近符号等»]
      { alternatives := [.«损害公益目的», .«谋不正当利益目的»] }] (sources := [2342])

-- 误导 · 用户不得使用虚有其表夸大等可能使公众受骗误解的内容
def paragraph_2683 : Clause :=
  clause 2683 "4.2.(七)" "b7459a39d555c3e3" [
    express .user .ban .provider [.«使用虚有其表夸大等可能使公众受骗误解的内容»]] (sources := [2342])

-- 兜底 · 用户不得使用法规和国家规定禁止的其他内容
def paragraph_2717 : Clause :=
  clause 2717 "4.2.(八)" "8d19c915008cb3ba" [
    express .user .ban .provider [.«使用法规和国家规定禁止的其他内容»]] (sources := [2342])

-- 用户名 · 用户不得设置违法或违反用户名规定的用户名
def paragraph_2746 : Clause :=
  clause 2746 "4.3" "a41ed7bafc909f05" [
    express .user .ban .provider [.«设置违法或违反用户名规定的用户名»],
    express .provider .power .user [.«回收用户名»]
      { required := [.«用户名违规», .«不损菜鸟任何权益»] }]
    (needs := ["用户名管理规定"])

-- 真实性 · 账号含职业信息时，用户应与真实职业一致
def paragraph_2823 : Clause :=
  clause 2823 "4.4" "532b231aeff2418b" [
    express .user .duty .provider [.«与真实职业一致»] { required := [.«账号含职业信息»] },
    express .user .duty .provider [.«确保机构名称标识性质范围和行业相符»] { required := [.«代表互联网机构»] }]

-- 多号 · 用户对应的效果为通常只准一号
def paragraph_2942 : Clause :=
  clause 2942 "4.5" "14283947754039d2" [
    express .user .effect .provider [.«通常只准一号»],
    express .provider .power .user [.«冻结或关闭账号», .«拒绝服务»]
      { alternatives := [.«有证据不当注册或使用多号», .«有理由相信不当注册或使用多号»] },
    express .user .liability .provider [.«赔偿平台及相关方损失»] { required := [.«不当注册或使用多号致损»] }]

-- 第三方 · 第三方账号登录时，用户可能仍需标准注册菜鸟号
def paragraph_3062 : Clause :=
  clause 3062 "4.6" "e2339ededdd321da" [
    express .user .possibility .provider [.«仍需标准注册菜鸟号»] { required := [.«第三方账号登录»] },
    express .user .duty .provider [.«细读登录页协议»] { required := [.«第三方账号登录»] },
    express .provider .power .user [.«取得并使用第三方账号相关信息»]
      { required := [.«第三方账号登录»],
        excluded := [.«需另行标准注册»] }]
    (needs := ["登录页面协议"])

-- 准入 · 用户对应的效果为取得账号不保证能用全部服务
def paragraph_3297 : Clause :=
  clause 3297 "4.7" "ba43c0727453c1ba" [
    express .user .effect .provider [.«取得账号不保证能用全部服务»],
    express .user .duty .provider [.«满足准入条件», .«签署业务条款»]
      { required := [.«使用对应产品服务»] }]
    (needs := ["准入条件和业务条款"])

-- 号码 · 用户应绑定手机号
def paragraph_3421 : Clause :=
  clause 3421 "4.8" "67294e36cbe45d3e" [
    express .user .duty .provider [.«绑定手机号»],
    express .user .effect .provider [.«通常一号码限一号»],
    express .user .duty .provider [.«及时登录更换绑定»] { required := [.«手机号变化»] },
    express .user .advice .provider [.«妥管通讯设备»]]

-- 限用 · 两处同号第五点一的第一处
def paragraph_3619 : Clause :=
  clause 3619 "5.1" "b9508704ee40a5d5" [
    express .user .ban .provider [.«将账号交他人用»],
    express .provider .power .user [.«拒绝相应服务», .«终止协议»] { required := [.«判断使用可能危及账号或客户端信息安全»] }]

-- 保管 · 同号第五点一的第二处
def paragraph_3735 : Clause :=
  clause 3735 "5.1@3735" "0b8238df49bc5889" [
    express .user .duty .provider [.«妥管账号密码登录信息», .«会话结束登出并正确离开»],
    express .user .liability .provider [.«自行承担损失后果»] { alternatives := [.«主动泄露致损», .«攻击诈骗等致损»] },
    express .user .liability .provider [.«对账号全部行为负责»] { excluded := [.«菜鸟有过错»] }]

-- 异常 · 发现未授权登录或有被盗遗失风险时，用户被建议立即通知并授权同步阿里和淘宝平台经营者
def paragraph_3893 : Clause :=
  clause 3893 "5.2" "96a6fddee26e57e4" [
    express .user .advice .provider [.«立即通知并授权同步阿里和淘宝平台经营者»]
      { alternatives := [.«发现未授权登录», .«有被盗遗失风险»] },
    express .provider .effect .user [.«采取行动需要合理时间»],
    express .provider .disclaimer .user [.«未授权登录或失窃遗失风险所致后果»] { excluded := [.«菜鸟有过错»] }]

-- 不活跃 · 未按约实名认证或资质认证且连续六个月未登录任何菜鸟用户端，排除有未到期有效业务时，平台有权回收账号
def paragraph_4064 : Clause :=
  clause 4064 "5.3" "ccaa2eaea7d35267" [
    express .provider .power .user [.«回收账号»]
      { required := [.«未按约实名认证或资质认证», .«连续六个月未登录任何菜鸟用户端»],
        excluded := [.«有未到期有效业务»] },
    express .user .effect .provider [.«无法登录且相关服务同步终止»] { required := [.«依不活跃规则已回收»] }]

-- 认证 · 未按约实名认证或资质认证时，平台对应的效果为回收所需认证条件满足
def paragraph_4129 : Clause :=
  clause 4129 "5.3.(一)" "2841c6f1fb93bd10" [
    express .provider .effect .user [.«回收所需认证条件满足»]
      { required := [.«未按约实名认证或资质认证»] }] (sources := [4064])

-- 闲置 · 连续六个月未登录任何菜鸟用户端时，平台对应的效果为回收所需登录条件满足
def paragraph_4154 : Clause :=
  clause 4154 "5.3.(二)" "8d5d8fd1767239c5" [
    express .provider .effect .user [.«回收所需登录条件满足»]
      { required := [.«连续六个月未登录任何菜鸟用户端»] }] (sources := [4064])

-- 业务 · 排除有未到期有效业务时，平台对应的效果为回收所需业务条件满足
def paragraph_4177 : Clause :=
  clause 4177 "5.3.(三)" "c3aaa4c72b4a4881" [
    express .provider .effect .user [.«回收所需业务条件满足»]
      { excluded := [.«有未到期有效业务»] }] (sources := [4064])

-- 注销 · 用户可联系菜鸟按流程注销账号
def paragraph_4194 : Clause :=
  clause 4194 "5.4" "9661ac8ac9e4d8bd" [
    express .user .permission .provider [.«联系菜鸟按流程注销账号»],
    express .user .effect .provider [.«账号操作不可恢复»] { required := [.«注销完成»] },
    express .provider .duty .user [.«进行账号核查及身份核验»] { required := [.«申请注销»] }] (needs := ["账号注销流程"])

-- 服务 · 平台对应的效果为获取账号不必然获得服务
def paragraph_4363 : Clause :=
  clause 4363 "6.1" "527733125b90d712" [
    express .provider .effect .user [.«获取账号不必然获得服务»],
    express .user .effect .provider [.«依具体要求准入或签署条款或兼需两者»],
    express .user .permission .provider [.«登录查看»]] (needs := ["具体业务条款"])

-- 生成 · 平台可能包含生成内容
def paragraph_4467 : Clause :=
  clause 4467 "6.2" "dd8c28ab3596c074" [
    express .provider .possibility .user [.«包含生成内容»],
    express .provider .disclaimer .user [.«生成内容准确真实保证»],
    express .user .duty .provider [.«自行审查生成内容»],
    express .user .ban .provider [.«利用生成服务制作复制发布传播违法信息», .«利用生成服务从事危害国家公共利益和侵权等禁止活动»]]

-- 承诺 · 平台应商业合理技能注意
def paragraph_4644 : Clause :=
  clause 4644 "6.3" "e42fc6bbc7f9782e" [
    express .provider .duty .user [.«商业合理技能注意»],
    express .provider .effect .user [.«公布信息不构成服务承诺»],
    express .provider .priority .user [.«实签协议决定服务内容»] (takesPriority := ["用户端公布信息"]),
    express .group .effect .provider [.«供应商和菜鸟不作具体承诺»]
      { excluded := [.«协议或补充协议明示»] }]
    (needs := ["用户端公布信息", "实际签署的服务协议"])

-- 供应 · 平台应按现状和可获得状态供服务并依法尽基础保障
def paragraph_4771 : Clause :=
  clause 4771 "6.4" "ca13ced04cea1c74" [
    express .provider .duty .user [.«按现状和可获得状态供服务并依法尽基础保障»],
    express .provider .disclaimer .user [.«相关损害»]
      { alternatives := [.«设备网络维护连接系统电力故障致损», .«罢工暴乱火灾洪水风暴爆炸战争致损», .«政府行为司法行政命令或第三方致损»] }]

-- 第三方 · 是发布实体时，第三方承担的责任为承担第三方内容全部责任
def paragraph_4921 : Clause :=
  clause 4921 "6.5" "c84155010c8478bb" [
    express .external .liability .user [.«承担第三方内容全部责任»] { required := [.«是发布实体»] },
    express .provider .possibility .user [.«审查是否违规违法»],
    express .provider .power .user [.«删除或拒展»] { required := [.«有理由相信内容违法或违反政策»] },
    express .provider .noDuty .user [.«必然审查第三方内容»]]

-- 默示 · 法律允许排除时，平台声明免于承担适销特定用途及不侵权等保证
def paragraph_5063 : Clause :=
  clause 5063 "6.6" "baee3dafe1e5629d" [
    express .provider .disclaimer .user [.«适销特定用途及不侵权等保证»] { required := [.«法律允许排除»] }]

-- 展示 · 平台对应的效果为展示不表示赞同或确认真实
def paragraph_5134 : Clause :=
  clause 5134 "6.7" "71750f709f90cbd8" [
    express .provider .effect .user [.«展示不表示赞同或确认真实»]]

-- 费用 · 排除用户端明示收费或另有单独协议约定时，平台对应的效果为目前免费
def paragraph_5187 : Clause :=
  clause 5187 "6.8" "afa3a0f316e896b2" [
    express .provider .effect .user [.«目前免费»] { excluded := [.«用户端明示收费», .«另有单独协议约定»] },
    express .provider .duty .user [.«依第十一条提前合理时间通知确保选择权»]
      { required := [.«未来收取合理费用»] }]
    (needs := ["收费单独协议"])

-- 权属 · 排除另行书面声明时，平台对应的效果为享有展示和服务中资料全球所有权利
def paragraph_5325 : Clause :=
  clause 5325 "7.1" "bd577fbbce2999a6" [
    express .provider .effect .user [.«享有展示和服务中资料全球所有权利»] { excluded := [.«另行书面声明»] },
    express .anyone .ban .provider [.«擅用含机器监视复制传播展示镜像上传下载»] { excluded := [.«菜鸟明确书面授权»] },
    express .user .effect .provider [.«访问使用不取得内容权利»],
    express .user .ban .provider [.«使用服务信息内容资料»] { excluded := [.«权利人许可», .«法律许可»] }]

-- 商标 · 平台对应的效果为所示标识及服务名称等为菜鸟商标
def paragraph_5690 : Clause :=
  clause 5690 "7.2" "6b9db052cff916ea" [
    express .provider .effect .user [.«所示标识及服务名称等为菜鸟商标»],
    express .anyone .ban .provider [.«展示使用申请注册或处理标识及宣称有权»] { excluded := [.«菜鸟明确书面授权»] },
    express .user .effect .provider [.«协议未授商标权»]]

-- 侵权 · 认为涉嫌侵权时，用户可联系菜鸟
def paragraph_5930 : Clause :=
  clause 5930 "7.3" "403ec45d1232d89b" [
    express .user .permission .provider [.«联系菜鸟»] { required := [.«认为涉嫌侵权»] },
    express .provider .duty .user [.«及时处理»] { required := [.«收到侵权反映»] }]

-- 隐私 · 使用服务时，平台可按适用隐私规则收用共享存储保护个人信息
def paragraph_6056 : Clause :=
  clause 6056 "8.1" "22fd91c7f2d0689a" [
    express .provider .permission .user [.«按适用隐私规则收用共享存储保护个人信息»] { required := [.«使用服务»] },
    express .user .advice .provider [.«完整阅读隐私政策»]]
    (needs := ["菜鸟网络基本功能隐私权政策@ACH", "菜鸟隐私保护指引", "各客户端单独隐私政策"])

-- 许可 · 注册或使用中提供形成且属于非个人信息且在法律保护期内且属于菜鸟阿里淘宝经营者或支付宝时，相关主体可取得免费全球排他使用许可、再授权第三方、自行取证起诉侵权、存用复制修订编辑发布展示翻译分发及制作衍生作品、以现有或后续形式媒体技术编入其他作品
def paragraph_6362 : Clause :=
  clause 6362 "8.2" "3ae1f04ad3996223" [
    express .group .permission .user [.«取得免费全球排他使用许可», .«再授权第三方», .«自行取证起诉侵权», .«存用复制修订编辑发布展示翻译分发及制作衍生作品», .«以现有或后续形式媒体技术编入其他作品»]
      { required := [.«注册或使用中提供形成», .«属于非个人信息», .«在法律保护期内», .«属于菜鸟阿里淘宝经营者或支付宝»] }]

-- 保证 · 用户应保证享有合法权利、保证所供或形成信息无下列内容
def paragraph_6620 : Clause :=
  clause 6620 "8.3" "06de33b636c54a45" [
    express .user .duty .provider [.«保证享有合法权利», .«保证所供或形成信息无下列内容»],
    express .provider .power .user [.«依法依约删除或屏蔽»] { required := [.«违反信息保证»] }]

-- 违法 · 用户不得提供形成法令禁止信息
def paragraph_6762 : Clause :=
  clause 6762 "8.3.(一)" "de42546c1d035216" [
    express .user .ban .provider [.«提供形成法令禁止信息»]] (sources := [6620])

-- 宣传 · 用户不得提供形成政治宣传迷信淫秽色情赌博暴恐教唆等信息
def paragraph_6782 : Clause :=
  clause 6782 "8.3.(二)" "998b2cb6b49adfff" [
    express .user .ban .provider [.«提供形成政治宣传迷信淫秽色情赌博暴恐教唆等信息»]] (sources := [6620])

-- 虚假 · 用户不得提供形成欺诈虚假不准确或误导信息
def paragraph_6819 : Clause :=
  clause 6819 "8.3.(三)" "71cc2f7a0073ceb4" [
    express .user .ban .provider [.«提供形成欺诈虚假不准确或误导信息»]] (sources := [6620])

-- 权利 · 用户不得提供形成侵害知识产权或涉及第三方秘密专有权信息
def paragraph_6841 : Clause :=
  clause 6841 "8.3.(四)" "dbd3ed7cdf0eb1c3" [
    express .user .ban .provider [.«提供形成侵害知识产权或涉及第三方秘密专有权信息»]] (sources := [6620])

-- 侵害 · 用户不得提供形成侮辱诽谤恐吓侵犯隐私等侵权信息
def paragraph_6873 : Clause :=
  clause 6873 "8.3.(五)" "eb24ec788491fad9" [
    express .user .ban .provider [.«提供形成侮辱诽谤恐吓侵犯隐私等侵权信息»]] (sources := [6620])

-- 有害 · 用户不得提供形成含可能破坏系统或越权获取数据的恶意程序信息
def paragraph_6904 : Clause :=
  clause 6904 "8.3.(六)" "5dc3201b45a05ee6" [
    express .user .ban .provider [.«提供形成含可能破坏系统或越权获取数据的恶意程序信息»]] (sources := [6620])

-- 其他 · 用户不得提供形成违背公益公德或依约不宜发布的信息
def paragraph_6983 : Clause :=
  clause 6983 "8.3.(七)" "d32f05a0222f1a97" [
    express .user .ban .provider [.«提供形成违背公益公德或依约不宜发布的信息»]] (sources := [6620])
    (needs := ["客户端协议规则"])

-- 互通 · 为方便使用相关服务时，平台可向阿里淘宝支付宝等相关服务商传递注册使用信息、从相关服务商获取其注册使用形成信息
def paragraph_7035 : Clause :=
  clause 7035 "8.4" "c16e182eaad4366d" [
    express .provider .permission .user [.«向阿里淘宝支付宝等相关服务商传递注册使用信息», .«从相关服务商获取其注册使用形成信息»]
      { required := [.«为方便使用相关服务»] }]

-- 查改 · 需要查询时，用户可登录或联系查询信息
def paragraph_7204 : Clause :=
  clause 7204 "8.5" "760e89ec03ee7f43" [
    express .user .permission .provider [.«登录或联系查询信息»] { required := [.«需要查询»] },
    express .user .permission .provider [.«登录或联系更新信息»] { required := [.«信息变化»] },
    express .user .permission .provider [.«联系菜鸟删除信息»] { required := [.«需要删除»] },
    express .user .advice .provider [.«修改删除前先联系»],
    express .provider .duty .user [.«不时检查核实»] { required := [.«法律明确要求核实»] },
    express .user .duty .provider [.«配合提供最新真实完整信息»] { required := [.«法律明确要求核实»] },
    express .user .liability .provider [.«承担因此对各方全部损失及不利后果»]
      { alternatives := [.«按末次信息联系未果», .«未依要求及时提供», .«信息明显不实»] }]

-- 用户终止 · 下列三项为任选途径
def paragraph_7571 : Clause :=
  clause 7571 "9.1" "f63466a6399b10ba" [] (reason := "下列三项为任选途径")

-- 停用 · 依约或公示方式停止使用账号时，用户有权终止协议
def paragraph_7593 : Clause :=
  clause 7593 "9.1.(一)" "b2172395bee6d9bb" [
    express .user .power .provider [.«终止协议»]
      { required := [.«依约或公示方式停止使用账号»] }] (sources := [7571])
    (needs := ["用户端公示方式"])

-- 变更 · 变更生效前且停止使用且明确拒绝变更时，用户有权终止协议
def paragraph_7623 : Clause :=
  clause 7623 "9.1.(二)" "442dbeff26973d76" [
    express .user .power .provider [.«终止协议»]
      { required := [.«变更生效前», .«停止使用», .«明确拒绝变更»] }] (sources := [7571])

-- 明示 · 明示不愿继续使用且符合菜鸟终止条件时，用户有权终止协议
def paragraph_7677 : Clause :=
  clause 7677 "9.1.(三)" "5989f401b3879e00" [
    express .user .power .provider [.«终止协议»]
      { required := [.«明示不愿继续使用», .«符合菜鸟终止条件»] }] (sources := [7571])
    (needs := ["菜鸟终止条件"])

-- 平台终止 · 第十一条通知，以下事由单独检验
def paragraph_7707 : Clause :=
  clause 7707 "9.2" "eb61e986983584aa" [
    express .provider .power .user [.«通知终止协议»] { required := [.«第九点二所列情况»] }] (needs := ["第十一条"])

-- 违反 · 服务使用中违反法律或违反协议含补充协议时，平台有权通知终止协议
def paragraph_7754 : Clause :=
  clause 7754 "9.2.(一)" "6f80eafc4d5a2b87" [
    express .provider .power .user [.«通知终止协议»]
      { alternatives := [.«服务使用中违反法律», .«违反协议含补充协议»] }] (sources := [7707])
    (needs := ["补充协议"])

-- 不当 · 欺诈盗号骗财售假扰序或不正当谋利或危及他人交易或账号安全风险时，平台有权通知终止协议
def paragraph_7809 : Clause :=
  clause 7809 "9.2.(二)" "353b43ca2179e7fb" [
    express .provider .power .user [.«通知终止协议»]
      { alternatives := [.«欺诈盗号骗财售假扰序或不正当谋利», .«危及他人交易或账号安全风险»] }] (sources := [7707])

-- 滥用 · 滥用客户端或服务时，平台有权通知终止协议
def paragraph_7883 : Clause :=
  clause 7883 "9.2.(三)" "46e8666cdb509f5e" [
    express .provider .power .user [.«通知终止协议»] { required := [.«滥用客户端或服务»] }] (sources := [7707])

-- 回收 · 原文指向注销，分别测试按编号或按回收事项定位
def paragraph_7939 : Clause :=
  clause 7939 "9.2.(四)" "5865d9884d325383" [
    express .provider .power .user [.«通知终止协议»]
      { required := [.«依据第五点四被回收»] } (reading := .printedReference),
    express .provider .power .user [.«通知终止协议»]
      { required := [.«依不活跃规则已回收»] } (reading := .currentParagraph)] (sources := [7707, 4064, 4194])

-- 跨平台 · 违反阿里淘宝平台或支付宝协议或规则或在这些平台有本款第二项所列行为时，平台有权通知终止协议
def paragraph_7968 : Clause :=
  clause 7968 "9.2.(五)" "ba57783eb0dba393" [
    express .provider .power .user [.«通知终止协议»]
      { alternatives := [.«违反阿里淘宝平台或支付宝协议或规则», .«在这些平台有本款第二项所列行为»] }] (sources := [7707, 7809])
    (needs := ["阿里平台及淘宝平台协议规则", "支付宝协议规则"])

-- 裁量 · 菜鸟认为其他应终止情形时，平台有权通知终止协议
def paragraph_8062 : Clause :=
  clause 8062 "9.2.(六)" "1596d5a21568c51d" [
    express .provider .power .user [.«通知终止协议»] { required := [.«菜鸟认为其他应终止情形»] }] (sources := [7707])

-- 认定 · 平台有权据海量用户信息关系认定事由
def paragraph_8081 : Clause :=
  clause 8081 "9.3" "128b465b5d6c0f46" [
    express .provider .power .user [.«据海量用户信息关系认定事由»],
    express .user .duty .provider [.«配合充分举证并合理解释»] { required := [.«要求解释账号异常»] },
    express .provider .effect .user [.«认定出现第九点二情形»]
      { required := [.«要求解释账号异常»],
        excluded := [.«配合举证解释»] },
    express .provider .power .user [.«通知终止协议»]
      { required := [.«要求解释账号异常»],
        excluded := [.«配合举证解释»] }] (sources := [7707])

-- 交易 · 协议终止且存续期内交易时，平台有权视交易对方意愿决定是否终止交易
def paragraph_8209 : Clause :=
  clause 8209 "9.4" "0b2401eb801cdcb4" [
    express .provider .power .user [.«视交易对方意愿决定是否终止交易»] { required := [.«协议终止», .«存续期内交易»] },
    express .user .duty .otherUser [.«继续履行协议和交易»] { required := [.«协议终止», .«存续期内交易», .«对方要求继续履行»] },
    express .user .liability .otherUser [.«承担额外费用和损失»]
      { required := [.«协议终止», .«存续期内交易», .«对方要求继续履行»] }]

-- 后果 · 按第九点二终止时，平台有权立即查封账号、中止或终止含补充约定服务
def paragraph_8319 : Clause :=
  clause 8319 "9.5" "851ff21d448202d5" [
    express .provider .power .user [.«立即查封账号», .«中止或终止含补充约定服务»] { required := [.«按第九点二终止»] },
    express .provider .noDuty .user [.«向用户或指定方披露账号内信息»]
      { required := [.«协议终止»],
        excluded := [.«法律明确要求»] },
    express .provider .possibility .user [.«继续保存第八条信息»] { required := [.«协议终止», .«法律允许»] },
    express .provider .power .user [.«追究既往责任»] { required := [.«协议终止», .«曾有第九点二事由»] },
    express .provider .power .user [.«公示违约及处理和生效文书确认的违法信息»]] (sources := [7707]) (needs := ["补充协议"])

-- 赔款 · 用户行为致菜鸟损失时，用户承担的责任为赔偿菜鸟直接经济商誉及间接等全部损失
def paragraph_8620 : Clause :=
  clause 8620 "9.6" "ff0275d757ac3b3e" [
    express .user .liability .provider [.«赔偿菜鸟直接经济商誉及间接等全部损失»] { required := [.«用户行为致菜鸟损失»] },
    express .provider .claim .user [.«追偿全部损失»] { required := [.«用户行为致第三方主张», .«已向第三方承担给付等义务»] },
    express .provider .power .user [.«指示支付宝划扣相应款项»]
      { required := [.«用户行为致第三方损失»],
        alternatives := [.«为保护社会公共利益», .«为保护消费者权益»] },
    express .provider .power .user [.«指示支付宝划扣相应款项»]
      { required := [.«怠于履行调处决定»],
        alternatives := [.«为保护社会公共利益», .«为保护消费者权益»] },
    express .provider .permission .user [.«代付相应款项»] { required := [.«符合本项支付条件», .«余额或保证金不足»] },
    express .user .duty .provider [.«返还垫款并赔偿平台全部损失»] { required := [.«平台已垫付»] },
    express .provider .power .user [.«指示支付宝划扣赔偿款»] { required := [.«应支付所述赔偿»] },
    express .provider .power .user [.«抵减在菜鸟其他协议下权益», .«继续追偿»]
      { required := [.«应支付所述赔偿», .«支付宝款项不足»] }]
    (needs := ["菜鸟其他协议"])

-- 修订 · 平台有权不定时修改本协议及补充协议
def paragraph_9001 : Clause :=
  clause 9001 "10.1" "5dcd39edd91b134d" [
    express .provider .power .user [.«不定时修改本协议及补充协议»],
    express .provider .duty .user [.«在客户端或适用服务公布»] { required := [.«变更协议或补充协议»] },
    express .user .duty .provider [.«定期查看协议»],
    express .user .effect .provider [.«充分理解接受修订»] { required := [.«公告变更生效后继续使用»] },
    express .user .permission .provider [.«拒绝使用服务»] { required := [.«不同意变更»] }]

-- 方式 · 平台对应的效果为使用一种或多种有效联系途径通知
def paragraph_9220 : Clause :=
  clause 9220 "11.1" "8deb9424c28d67bd" [
    express .provider .effect .user [.«使用一种或多种有效联系途径通知»],
    express .user .duty .provider [.«及时关注通知»]]

-- 地址 · 用户应按页面准确完整提供联系资料、保持真实有效
def paragraph_9320 : Clause :=
  clause 9320 "11.1.1" "327e753e022feac8" [
    express .user .duty .provider [.«按页面准确完整提供联系资料», .«保持真实有效»],
    express .user .duty .provider [.«及时更新保持可联系»] { required := [.«联系方式变更»] }] (sources := [9220])

-- 账号 · 用户可能获得能收站内信系统弹窗旺旺钉钉等的会员号含子号
def paragraph_9461 : Clause :=
  clause 9461 "11.1.2" "251e63770e77c665" [
    express .user .possibility .provider [.«获得能收站内信系统弹窗旺旺钉钉等的会员号含子号»],
    express .user .effect .provider [.«作为有效联系方式»] { required := [.«会员号含子号»] }] (sources := [9220])

-- 送达 · 电子书面通知且发送成功时，平台对应的效果为视为送达
def paragraph_9558 : Clause :=
  clause 9558 "11.2" "3ebd526b58e891ff" [
    express .provider .effect .user [.«视为送达»] { required := [.«电子书面通知», .«发送成功»] },
    express .provider .effect .user [.«交邮后第五自然日视为送达»]
      { required := [.«纸质通知», .«按提供地址交邮»] }] (sources := [9220, 9320, 9461])

-- 文书 · 客户端纠纷时，有权机关可以短信邮件旺旺邮寄等一或多种方式送达
def paragraph_9732 : Clause :=
  clause 9732 "11.3" "0fcb11e3f5fec698" [
    express .authority .permission .user [.«以短信邮件旺旺邮寄等一或多种方式送达»] { required := [.«客户端纠纷»] },
    express .user .effect .provider [.«注册或更新的联系方式及法定或有效联系地址为指定送达地址»] { required := [.«客户端纠纷»] },
    express .authority .effect .user [.«约定发出即视送达»] { required := [.«客户端纠纷», .«向指定联系方式发出法律文书»] },
    express .authority .effect .user [.«取最早送达时间»] { required := [.«客户端纠纷», .«多种方式送达»] },
    express .parties .effect .provider [.«约定涵盖各司法程序阶段»] { required := [.«客户端纠纷»] }]

-- 更新 · 用户应保证联系方法准确有效并实时更新
def paragraph_10056 : Clause :=
  clause 10056 "11.4" "3019b35764788ee6" [
    express .user .duty .provider [.«保证联系方法准确有效并实时更新»],
    express .user .liability .provider [.«自担相应法律后果»] { required := [.«错误或未及时更新致法律文书未达或迟达»] }]

-- 贿赂 · 向雇员顾问等提供明显超标利益时，平台对应的效果为可视为商业贿赂
def paragraph_10162 : Clause :=
  clause 10162 "12.1" "9462ef6d8a96d522" [
    express .provider .effect .user [.«可视为商业贿赂»] { required := [.«向雇员顾问等提供明显超标利益»] },
    express .provider .power .user [.«立即终止全部合作并按经济与商誉损失收违约或赔偿金»]
      { required := [.«向雇员顾问等提供明显超标利益»] }]

-- 法律 · 双方对应的效果为全程适用中国大陆法律
def paragraph_10318 : Clause :=
  clause 10318 "13.1" "dcb316716696720c" [
    express .parties .effect .provider [.«全程适用中国大陆法律»],
    express .parties .effect .provider [.«参照商业或行业惯例»] { required := [.«法律无相关规定»] }]

-- 管辖 · 服务相关争议时，双方应协商解决
def paragraph_10401 : Clause :=
  clause 10401 "13.2" "84954a7aec1818a2" [
    express .parties .duty .provider [.«协商解决»] { required := [.«服务相关争议»] },
    express .parties .permission .provider [.«向被告所在地法院起诉»] { required := [.«服务相关争议», .«协商不成»] }]

-- 用户纠纷 · 下列途径供用户双方选择，保留单独约定例外
def paragraph_10471 : Clause :=
  clause 10471 "13.3" "892cb3694efbb242" [] (reason := "下列途径供用户双方选择，保留单独约定例外")

-- 协商 · 用户间服务纠纷，排除另有单独约定时，用户可自主协商
def paragraph_10539 : Clause :=
  clause 10539 "13.3.(一)" "c19347b9ed23a13d" [
    express .user .permission .otherUser [.«自主协商»]
      { required := [.«用户间服务纠纷»],
        excluded := [.«另有单独约定»] },
    express .otherUser .permission .user [.«自主协商»]
      { required := [.«用户间服务纠纷»],
        excluded := [.«另有单独约定»] }] (sources := [10471])

-- 调处 · 用户间服务纠纷，排除另有单独约定时，用户可使用菜鸟争议调处
def paragraph_10555 : Clause :=
  clause 10555 "13.3.(二)" "21d516299011dfb8" [
    express .user .permission .provider [.«使用菜鸟争议调处»]
      { required := [.«用户间服务纠纷»],
        excluded := [.«另有单独约定»] },
    express .otherUser .permission .provider [.«使用菜鸟争议调处»]
      { required := [.«用户间服务纠纷»],
        excluded := [.«另有单独约定»] },
    express .provider .effect .user [.«依普通人认知判断凭证»] { required := [.«使用菜鸟调处»] },
    express .provider .disclaimer .user [.«调处决定责任»]
      { required := [.«使用菜鸟调处»],
        excluded := [.«调处方故意»] }] (sources := [10471])

-- 调解 · 用户间服务纠纷，排除另有单独约定时，用户可请求消协等依法调解
def paragraph_10651 : Clause :=
  clause 10651 "13.3.(三)" "c3062b3fbc821506" [
    express .user .permission .external [.«请求消协等依法调解»]
      { required := [.«用户间服务纠纷»],
        excluded := [.«另有单独约定»] },
    express .otherUser .permission .external [.«请求消协等依法调解»]
      { required := [.«用户间服务纠纷»],
        excluded := [.«另有单独约定»] }] (sources := [10471])

-- 投诉 · 用户间服务纠纷，排除另有单独约定时，用户可向有关行政部门投诉
def paragraph_10679 : Clause :=
  clause 10679 "13.3.(四)" "28ef67329b361426" [
    express .user .permission .authority [.«向有关行政部门投诉»]
      { required := [.«用户间服务纠纷»],
        excluded := [.«另有单独约定»] },
    express .otherUser .permission .authority [.«向有关行政部门投诉»]
      { required := [.«用户间服务纠纷»],
        excluded := [.«另有单独约定»] }] (sources := [10471])

-- 仲裁 · 用户间服务纠纷且已达成仲裁协议，排除另有单独约定时，用户可依达成的仲裁协议提请仲裁
def paragraph_10694 : Clause :=
  clause 10694 "13.3.(五)" "5595c5ec9a9be3c7" [
    express .user .permission .external [.«依达成的仲裁协议提请仲裁»]
      { required := [.«用户间服务纠纷», .«已达成仲裁协议»],
        excluded := [.«另有单独约定»] },
    express .otherUser .permission .external [.«依达成的仲裁协议提请仲裁»]
      { required := [.«用户间服务纠纷», .«已达成仲裁协议»],
        excluded := [.«另有单独约定»] }] (sources := [10471])
    (needs := ["争议双方仲裁协议"])

-- 诉讼 · 用户间服务纠纷，排除另有单独约定时，用户可向法院起诉
def paragraph_10727 : Clause :=
  clause 10727 "13.3.(六)" "9a24e0feb926f2f1" [
    express .user .permission .authority [.«向法院起诉»]
      { required := [.«用户间服务纠纷»],
        excluded := [.«另有单独约定»] },
    express .otherUser .permission .authority [.«向法院起诉»]
      { required := [.«用户间服务纠纷»],
        excluded := [.«另有单独约定»] }] (sources := [10471])

-- 分割 · 任一条款废止无效或不可执行时，双方对应的效果为不影响其他条款效力和执行
def paragraph_10742 : Clause :=
  clause 10742 "13.4" "76c2df1bea4a6f2e" [
    express .parties .effect .provider [.«不影响其他条款效力和执行»] { required := [.«任一条款废止无效或不可执行»] }]

def agreement : Agreement where
  version := "alibaba-cainiao-account-cn-133877a1ec0b81fa"
  operator := "菜鸟用户端经营者或服务提供者，按具体服务和影响权益的行为对象确定"
  clauses := [
    paragraph_32, paragraph_52, paragraph_165, paragraph_190,
    paragraph_283, paragraph_489, paragraph_665, paragraph_847,
    paragraph_1114, paragraph_1252, paragraph_1297, paragraph_1331,
    paragraph_1428, paragraph_1625, paragraph_1870, paragraph_1934,
    paragraph_2084, paragraph_2227, paragraph_2342, paragraph_2379,
    paragraph_2410, paragraph_2455, paragraph_2487, paragraph_2562,
    paragraph_2611, paragraph_2683, paragraph_2717, paragraph_2746,
    paragraph_2823, paragraph_2942, paragraph_3062, paragraph_3297,
    paragraph_3421, paragraph_3619, paragraph_3735, paragraph_3893,
    paragraph_4064, paragraph_4129, paragraph_4154, paragraph_4177,
    paragraph_4194, paragraph_4363, paragraph_4467, paragraph_4644,
    paragraph_4771, paragraph_4921, paragraph_5063, paragraph_5134,
    paragraph_5187, paragraph_5325, paragraph_5690, paragraph_5930,
    paragraph_6056, paragraph_6362, paragraph_6620, paragraph_6762,
    paragraph_6782, paragraph_6819, paragraph_6841, paragraph_6873,
    paragraph_6904, paragraph_6983, paragraph_7035, paragraph_7204,
    paragraph_7571, paragraph_7593, paragraph_7623, paragraph_7677,
    paragraph_7707, paragraph_7754, paragraph_7809, paragraph_7883,
    paragraph_7939, paragraph_7968, paragraph_8062, paragraph_8081,
    paragraph_8209, paragraph_8319, paragraph_8620, paragraph_9001,
    paragraph_9220, paragraph_9320, paragraph_9461, paragraph_9558,
    paragraph_9732, paragraph_10056, paragraph_10162, paragraph_10318,
    paragraph_10401, paragraph_10471, paragraph_10539, paragraph_10555,
    paragraph_10651, paragraph_10679, paragraph_10694, paragraph_10727,
    paragraph_10742]

end Lean4Terms.Corporations.Alibaba.Cainiao.CN.Account.Effective20231130H133877a1
