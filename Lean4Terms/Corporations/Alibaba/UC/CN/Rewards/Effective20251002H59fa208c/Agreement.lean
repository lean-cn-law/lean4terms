import Lean4Terms.Domains.Terms.Agreement

namespace Lean4Terms.Corporations.Alibaba.UC.CN.Rewards.Effective20251002H59fa208c

open Lean4Terms.Agreements

-- 范围 · 与浏览器协议的公司名称相差市字，主办方以具体规则所列为准
def paragraph_93 : Clause :=
  clause 93 "@93" "22d70ebe318e32db" [
    express .parties .effect .provider [.«适用活动总则»] { alternatives := [.«公司主办», .«关联公司主办»] },
    express .parties .effect .provider [.«适用活动总则»]
      { required := [.«第三方主办», .«经公司或关联方许可», .«具体规则声明适用»] },
    express .user .duty .provider [.«参与时遵守总则»] { required := [.«适用总则的活动»] },
    express .organizer .power .user [.«设定奖品取得及发放条件»],
    express .provider .priority .user [.«活动规则冲突»]
      { required := [.«具体规则冲突»] }
      (takesPriority := ["具体活动规则"])]
    (needs := ["具体活动规则"])

-- 阅读 · 用户应参与前读懂并同意总则具体规则及相关条款
def paragraph_329 : Clause :=
  clause 329 "@329" "f1bcbe10386d0fe5" [
    express .user .duty .provider [.«参与前读懂并同意总则具体规则及相关条款»],
    express .user .effect .provider [.«视为读懂接受全部规则声明»] { required := [.«参与活动»] }]

-- 调整 · 平台有权根据实际调整规则
def paragraph_435 : Clause :=
  clause 435 "@435" "858dd4cfc089a345" [
    express .provider .power .user [.«根据实际调整规则»],
    express .provider .effect .user [.«公布之日起七日后生效»] { required := [.«总则已更新公布»] },
    express .user .effect .provider [.«视为同意总则及变更»] { required := [.«更新后继续参与»] }]

-- 主体 · 平台适用顺序为主办方
def paragraph_536 : Clause :=
  clause 536 "2.1" "a8a9559e3cf96dca" [
    express .provider .priority .user [.«主办方»] (takesPriority := ["具体活动规则"])] (needs := ["具体活动规则"])

-- 奖品 · 参与具体活动且满足总则及具体规则条件时，活动主办方对应的效果为按承诺提供虚拟物品权益或现金奖励
def paragraph_573 : Clause :=
  clause 573 "2.2" "6c7a103065f4b9a3" [
    express .organizer .effect .user [.«按承诺提供虚拟物品权益或现金奖励»]
      { required := [.«参与具体活动», .«满足总则及具体规则条件»] },
    express .provider .priority .user [.«奖品»]
      (takesPriority := ["具体活动规则及页面"])]
    (needs := ["具体活动规则及页面"])

-- 资格 · 部分限账号活动时，用户应持有效注册UC账号
def paragraph_676 : Clause :=
  clause 676 "3.1" "fe0edaaae2e451f2" [
    express .user .duty .provider [.«持有效注册UC账号»] { required := [.«部分限账号活动»] },
    express .user .duty .provider [.«保证账号符合活动浏览器和账号规则»]
      { alternatives := [.«参与相应活动», .«领取奖品»] }]
    (needs := ["UC浏览器协议@AUN", "UC账号协议@AUG", "具体活动规则"])

-- 新人 · 平台对应的效果为部分活动要求本人或受邀好友为新用户
def paragraph_761 : Clause :=
  clause 761 "3.2" "bea0708111cf3f25" [
    express .provider .effect .user [.«部分活动要求本人或受邀好友为新用户»],
    express .user .effect .provider [.«新用户»] { excluded := [.«同一用户曾安装», .«同一用户曾使用», .«同一用户曾登录»] },
    express .user .effect .provider [.«视为同一用户»]
      { alternatives := [.«任一身份相关信息相同或相似», .«特定标记形成批量信息», .«其他非真实有效信息»] }]
    (needs := ["具体活动规则"])

-- 异常 · 不正当或舞弊参与时，平台应撤销参与资格
def paragraph_940 : Clause :=
  clause 940 "3.3" "3e706c24c5fc2282" [
    express .provider .duty .user [.«撤销参与资格»] { required := [.«不正当或舞弊参与»] },
    express .provider .power .user [.«撤销违规交易或冻结账号»] { required := [.«不正当或舞弊参与»] },
    express .provider .duty .user [.«追究法律责任»] { required := [.«不正当或舞弊参与», .«必要时»] },
    express .provider .effect .user [.«视为敏感行为»]
      { alternatives := [.«同设备多账号», .«同账号多设备»] } (reading := .countMany),
    express .provider .effect .user [.«视为敏感行为»]
      { alternatives := [.«同设备账号超量», .«同账号设备超量»] } (reading := .countExcess),
    express .user .advice .provider [.«谨慎操作»]] (needs := ["第七部分"])

-- 独立 · 平台对应的效果为同名不影响独立且不重合不相互累积
def paragraph_1103 : Clause :=
  clause 1103 "4.1" "3b61083d69917508" [
    express .provider .effect .user [.«同名不影响独立且不重合不相互累积»]]

-- 使用 · 平台适用顺序为奖品使用规则
def paragraph_1226 : Clause :=
  clause 1226 "4.2" "c31f1699ee05455e" [
    express .provider .priority .user [.«奖品使用规则»] (takesPriority := ["奖品说明页"])] (needs := ["奖品说明页"])

-- 账户 · 完成兑换或提现时，用户应绑定支付宝
def paragraph_1271 : Clause :=
  clause 1271 "5.1" "b9f7e1570cbcff94" [
    express .user .duty .provider [.«绑定支付宝»] { required := [.«完成兑换或提现»] },
    express .provider .effect .user [.«一支付宝限绑一个UC账号»],
    express .user .ban .provider [.«提现至其他支付宝»] { required := [.«此前已绑支付宝»] },
    express .user .duty .provider [.«重新登录两个账号再绑»] { alternatives := [.«绑定失败», .«绑定错误»] }]

-- 门槛 · 有门槛奖励且税前金额达要求且已按指示向好友分享链接且提现有效期内且已绑支付宝时，用户可一次性提至支付宝
def paragraph_1389 : Clause :=
  clause 1389 "5.2" "8635a71c18cb7138" [
    express .user .permission .provider [.«一次性提至支付宝»]
      { required := [.«有门槛奖励», .«税前金额达要求», .«已按指示向好友分享链接», .«提现有效期内», .«已绑支付宝»] },
    express .provider .effect .user [.«作为推广服务报酬»] { required := [.«有门槛提现»] },
    express .provider .priority .user [.«具体门槛金额»]
      (takesPriority := ["应用内公示"])] (sources := [1271])
    (needs := ["应用内公示"])

-- 无门槛 · 对照开头不需额外条件与后句仍写分享，保留仅免金额和免分享两读
def paragraph_1540 : Clause :=
  clause 1540 "5.3" "b57f9f16269563c7" [
    express .user .permission .provider [.«在申请时间内申请提现»] { required := [.«无门槛奖励»] },
    express .user .permission .provider [.«一次性提至支付宝»]
      { required := [.«无门槛奖励», .«在可申请时间已申请», .«已按指示向好友分享链接», .«提现有效期内», .«已绑支付宝»] } (reading := .noThresholdAmount),
    express .user .permission .provider [.«一次性提至支付宝»]
      { required := [.«无门槛奖励», .«在可申请时间已申请», .«提现有效期内», .«已绑支付宝»] } (reading := .noExtraSteps),
    express .provider .effect .user [.«作为推广服务报酬»] { required := [.«无门槛提现»] },
    express .provider .possibility .user [.«场次间申请时间不同»]] (sources := [1271]) (needs := ["具体活动规则"])

-- 到账 · 已发起提现申请时，平台对应的效果为通常三十分钟内到账
def paragraph_1705 : Clause :=
  clause 1705 "5.4" "5d30fe1b1d110aa7" [
    express .provider .effect .user [.«通常三十分钟内到账»] { required := [.«已发起提现申请»] },
    express .provider .duty .user [.«两至七工作日内到账周末法定假日顺延»] { required := [.«已发起提现申请», .«发生特殊延迟»] }]

-- 税务 · 平台可办理临时税务登记代开发票扣缴申报等
def paragraph_1778 : Clause :=
  clause 1778 "5.5" "801aa14805cf8567" [
    express .provider .permission .user [.«办理临时税务登记代开发票扣缴申报等»],
    express .provider .duty .authority [.«向税务机关提供必要信息并依法预扣预缴»],
    express .user .duty .provider [.«提供合法有效身份资料»],
    express .user .duty .provider [.«提供身份证正反面复印件等»] { required := [.«大额提现»] },
    express .user .duty .provider [.«依法年度汇缴多退少补»] { required := [.«需要汇算»] },
    express .provider .disclaimer .user [.«相关责任»]
      { alternatives := [.«信息错误不完整致无法扣缴或扣缴错误», .«未按规定汇缴致处罚»] }]

-- 舞弊 · 用户不得以不正当手段或舞弊参与活动
def paragraph_2113 : Clause :=
  clause 2113 "6.1" "0e6409ec4960dfea" [
    express .user .ban .provider [.«以不正当手段或舞弊参与活动»],
    express .provider .power .user [.«依轻重采取单项或多项惩罚»] { required := [.«发现不正当或舞弊参与»] }]

-- 内容 · 用户应保证言行及发布内容合法
def paragraph_2218 : Clause :=
  clause 2218 "6.2" "ec8317e3a60306c6" [
    express .user .duty .provider [.«保证言行及发布内容合法»]]

-- 原则 · 用户不得言行含反宪法原则内容
def paragraph_2256 : Clause :=
  clause 2256 "6.2(1)" "6bb5336d209c597e" [
    express .user .ban .provider [.«言行含反宪法原则内容»]] (sources := [2218])

-- 安全 · 用户不得言行含危害国安泄密颠覆破坏统一信息
def paragraph_2275 : Clause :=
  clause 2275 "6.2(2)" "5640322dfd988edc" [
    express .user .ban .provider [.«言行含危害国安泄密颠覆破坏统一信息»]] (sources := [2218])

-- 荣誉 · 用户不得言行损害国家荣誉利益
def paragraph_2309 : Clause :=
  clause 2309 "6.2(3)" "d87f4cc527795c81" [
    express .user .ban .provider [.«言行损害国家荣誉利益»]] (sources := [2218])

-- 英烈 · 用户不得言行歪曲英烈事迹或侵害英烈权益
def paragraph_2325 : Clause :=
  clause 2325 "6.2(4)" "dd80c2053710357a" [
    express .user .ban .provider [.«言行歪曲英烈事迹或侵害英烈权益»]] (sources := [2218])

-- 恐怖 · 用户不得言行宣扬煽动恐怖极端活动
def paragraph_2382 : Clause :=
  clause 2382 "6.2(5)" "6409924f7ae8e4ba" [
    express .user .ban .provider [.«言行宣扬煽动恐怖极端活动»]] (sources := [2218])

-- 民族 · 用户不得言行宣扬民族仇恨歧视破坏团结
def paragraph_2415 : Clause :=
  clause 2415 "6.2(6)" "d572db0553bc3905" [
    express .user .ban .provider [.«言行宣扬民族仇恨歧视破坏团结»]] (sources := [2218])

-- 宗教 · 用户不得言行破坏宗教政策宣扬邪教封建迷信
def paragraph_2439 : Clause :=
  clause 2439 "6.2(7)" "d7131c2139c52fda" [
    express .user .ban .provider [.«言行破坏宗教政策宣扬邪教封建迷信»]] (sources := [2218])

-- 谣言 · 用户不得言行编传谣言扰乱经济社会秩序破坏稳定
def paragraph_2464 : Clause :=
  clause 2464 "6.2(8)" "881cf2ac94fa7746" [
    express .user .ban .provider [.«言行编传谣言扰乱经济社会秩序破坏稳定»]] (sources := [2218])

-- 暴力 · 用户不得言行散布淫秽色情赌博暴力凶杀恐怖教唆犯罪内容
def paragraph_2497 : Clause :=
  clause 2497 "6.2(9)" "a5f7fce2b03ae7f5" [
    express .user .ban .provider [.«言行散布淫秽色情赌博暴力凶杀恐怖教唆犯罪内容»]] (sources := [2218])

-- 人格 · 用户不得言行侮辱诽谤侵害权益
def paragraph_2532 : Clause :=
  clause 2532 "6.2(10)" "81a357807e3a8bf3" [
    express .user .ban .provider [.«言行侮辱诽谤侵害权益»]] (sources := [2218])

-- 广告 · 用户不得违法商业广告
def paragraph_2556 : Clause :=
  clause 2556 "6.2(11)" "52231192b49d3b5c" [
    express .user .ban .provider [.«违法商业广告»]] (sources := [2218])

-- 其他 · 用户不得其他法律及政策禁发内容
def paragraph_2580 : Clause :=
  clause 2580 "6.2(12)" "3c01830abe889376" [
    express .user .ban .provider [.«其他法律及政策禁发内容»]] (sources := [2218])

-- 不良 · 限制作复制上传发布传播
def paragraph_2603 : Clause :=
  clause 2603 "6.3" "8b1d60e570098cd1" [] (reason := "限制作复制上传发布传播")

-- 色情 · 用户不得色情暗示或低俗信息
def paragraph_2659 : Clause :=
  clause 2659 "6.3(1)" "af95ef81e6fa0720" [
    express .user .ban .provider [.«色情暗示或低俗信息»] (ways := [.make, .copy, .upload, .publish, .distribute])] (sources := [2603])

-- 未成年 · 用户不得诱发未成年人模仿危险违德行为或不良嗜好
def paragraph_2689 : Clause :=
  clause 2689 "6.3(2)" "4757208e045a797c" [
    express .user .ban .provider [.«诱发未成年人模仿危险违德行为或不良嗜好»] (ways := [.make, .copy, .upload, .publish, .distribute])] (sources := [2603])

-- 隐私 · 用户不得涉他人隐私个人信息资料
def paragraph_2732 : Clause :=
  clause 2732 "6.3(3)" "f8b223aaa53c34de" [
    express .user .ban .provider [.«涉他人隐私个人信息资料»] (ways := [.make, .copy, .upload, .publish, .distribute])] (sources := [2603])

-- 侵权 · 用户不得侵害名誉肖像知识产权商业秘密等内容
def paragraph_2756 : Clause :=
  clause 2756 "6.3(4)" "1a99510386325114" [
    express .user .ban .provider [.«侵害名誉肖像知识产权商业秘密等内容»] (ways := [.make, .copy, .upload, .publish, .distribute])] (sources := [2603])

-- 其他 · 用户不得其他违背公序良俗或可能干扰运营侵犯权益的内容
def paragraph_2792 : Clause :=
  clause 2792 "6.3(5)" "90987d2c6a75d43c" [
    express .user .ban .provider [.«其他违背公序良俗或可能干扰运营侵犯权益的内容»] (ways := [.make, .copy, .upload, .publish, .distribute])] (sources := [2603])

-- 作品 · 用户应保证享合法权益守法合规不侵权
def paragraph_2840 : Clause :=
  clause 2840 "6.4" "144b5e92b79d3979" [
    express .user .duty .provider [.«保证享合法权益守法合规不侵权»] (ways := [.make, .copy, .upload, .publish, .distribute]),
    express .organizer .power .user [.«删除作品»] { required := [.«发现活动作品违法违策或侵权»] },
    express .user .duty .organizer [.«解决纠纷并承担主办方及相关方损失»] { required := [.«违规上传致纠纷损失»] },
    express .organizer .power .user [.«封禁冻结清空全部相关收益»] { required := [.«活动中违法或侵权所得»] }]

-- 授权 · 参与活动作品时，用户对应的效果为有权并同意授予主办方和关联方全球永久不可撤销免费可转授权使用存储发布传播表演展示等
def paragraph_3089 : Clause :=
  clause 3089 "6.5" "0e44df8f0bae6359" [
    express .user .effect .provider [.«有权并同意授予主办方和关联方全球永久不可撤销免费可转授权使用存储发布传播表演展示等»]
      { required := [.«参与活动作品»] } (ways := [.upload, .publish, .transmit])]

-- 小视频 · 须上传小视频活动时，用户对应的效果为审核通过须符合基础要求
def paragraph_3200 : Clause :=
  clause 3200 "6.6" "1db2b831ad6f14e9" [
    express .user .effect .provider [.«审核通过须符合基础要求»] { required := [.«须上传小视频活动»] },
    express .user .effect .provider [.«获奖还须符合具体内容要求»]
      { required := [.«须上传小视频活动»] }]
    (needs := ["具体活动规则"])

-- 处置 · 处罚条件成立时，活动主办方有权取消资格不发奖禁提现或封号
def paragraph_3314 : Clause :=
  clause 3314 "7.1" "002a8cebf2ebf4af" [
    express .organizer .power .user [.«取消资格不发奖禁提现或封号»] { required := [.«处罚条件成立»] },
    express .organizer .disclaimer .user [.«处罚责任和补偿»] { required := [.«采取处罚措施»] },
    express .provider .duty .user [.«追究法律责任»] { required := [.«处罚条件成立», .«必要时»] }]

-- 事由 · 虚假交易作弊或恶意套现或非官方入口或非法工具参与或伪造参与或既往活动认定重大违规后又参与或多号多设备恶意搬运或刷量或其他认定的不当或作弊时，用户对应的效果为属不正当或舞弊
def paragraph_3426 : Clause :=
  clause 3426 "7.2" "00c3e6d562718e57" [
    express .user .effect .provider [.«属不正当或舞弊»]
      { alternatives := [.«虚假交易作弊或恶意套现», .«非官方入口或非法工具参与», .«伪造参与», .«既往活动认定重大违规后又参与», .«多号多设备恶意搬运或刷量», .«其他认定的不当或作弊»] }]

-- 裁量 · 平台对应的效果为依监控数据独立判断、未罚不代表放弃追责
def paragraph_3622 : Clause :=
  clause 3622 "7.3" "7f0038e408534b68" [
    express .provider .effect .user [.«依监控数据独立判断», .«未罚不代表放弃追责»],
    express .provider .power .user [.«按判断采取惩罚措施»] { required := [.«判为不当或舞弊»] }]

-- 中断 · 不可抗力或情势变更致无法进行或暂停或公司及活动调整时，活动主办方有权随时改停取消或提前终止活动并依法依规则主张免责
def paragraph_3713 : Clause :=
  clause 3713 "8.1" "7cba4c82b64b01cb" [
    express .organizer .power .user [.«随时改停取消或提前终止活动并依法依规则主张免责»]
      { alternatives := [.«不可抗力或情势变更致无法进行或暂停», .«公司及活动调整»] },
    express .organizer .disclaimer .user [.«活动变动责任及补偿»]
      { alternatives := [.«不可抗力或情势变更致无法进行或暂停», .«公司及活动调整»] }]

-- 外因 · 活动主办方声明免于承担非主办方可控致参与失败责任
def paragraph_3877 : Clause :=
  clause 3877 "8.2" "f8b14ffc7e90251b" [
    express .organizer .disclaimer .user [.«非主办方可控致参与失败责任»]]

-- 官方 · 用户应在官方活动页面参与
def paragraph_3961 : Clause :=
  clause 3961 "8.3" "caf03e30873f5836" [
    express .user .duty .provider [.«在官方活动页面参与»],
    express .user .liability .provider [.«冒名活动或恶意中奖通知损失»]]

-- 修改 · 法律允许时，活动主办方有权按举办情况调整具体活动规则
def paragraph_4027 : Clause :=
  clause 4027 "8.4" "2619138ce2383f70" [
    express .organizer .power .user [.«按举办情况调整具体活动规则»] { required := [.«法律允许»] },
    express .organizer .duty .user [.«在规则页公布»] { required := [.«修改具体规则»] },
    express .organizer .effect .user [.«公布后生效»] { required := [.«公布具体规则调整»] },
    express .user .effect .provider [.«视为接受调整»] { required := [.«具体规则调整后继续参与»] },
    express .user .duty .provider [.«立即停止参与»] { alternatives := [.«不同意活动规则», .«对过程页面信息有异议»] }]

-- 联系 · 规则或活动问题时，用户可通过设置反馈在线客服咨询
def paragraph_4169 : Clause :=
  clause 4169 "8.5" "a0104578f4f28afd" [
    express .user .permission .provider [.«通过设置反馈在线客服咨询»] { required := [.«规则或活动问题»] }]

-- 苹果 · 排除特殊声明时，平台对应的效果为活动与苹果无关
def paragraph_4238 : Clause :=
  clause 4238 "8.6" "dd080d1b3a2ca959" [
    express .provider .effect .user [.«活动与苹果无关»] { excluded := [.«特殊声明»] }]

-- 解释 · 法律允许时，平台有权解释活动
def paragraph_4266 : Clause :=
  clause 4266 "8.7" "48e36eeef064b8ac" [
    express .provider .power .user [.«解释活动»] { required := [.«法律允许»] }]

def agreement : Agreement where
  version := "alibaba-uc-rewards-cn-59fa208c061b0180"
  operator := "广州动景计算机科技有限公司及相关活动主办方"
  clauses := [
    paragraph_93, paragraph_329, paragraph_435, paragraph_536,
    paragraph_573, paragraph_676, paragraph_761, paragraph_940,
    paragraph_1103, paragraph_1226, paragraph_1271, paragraph_1389,
    paragraph_1540, paragraph_1705, paragraph_1778, paragraph_2113,
    paragraph_2218, paragraph_2256, paragraph_2275, paragraph_2309,
    paragraph_2325, paragraph_2382, paragraph_2415, paragraph_2439,
    paragraph_2464, paragraph_2497, paragraph_2532, paragraph_2556,
    paragraph_2580, paragraph_2603, paragraph_2659, paragraph_2689,
    paragraph_2732, paragraph_2756, paragraph_2792, paragraph_2840,
    paragraph_3089, paragraph_3200, paragraph_3314, paragraph_3426,
    paragraph_3622, paragraph_3713, paragraph_3877, paragraph_3961,
    paragraph_4027, paragraph_4169, paragraph_4238, paragraph_4266]

end Lean4Terms.Corporations.Alibaba.UC.CN.Rewards.Effective20251002H59fa208c
