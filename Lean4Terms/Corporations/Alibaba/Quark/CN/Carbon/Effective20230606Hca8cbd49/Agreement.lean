import Lean4Terms.Domains.Terms.Agreement

namespace Lean4Terms.Corporations.Alibaba.Quark.CN.Carbon.Effective20230606Hca8cbd49

open Lean4Terms.Agreements

-- 提示 · 用户应接受前细读理解全部尤其免责限责管辖并选择
def paragraph_10 : Clause :=
  clause 10 "@10" "d4886d594c528a0c" [
    express .user .duty .provider [.«接受前细读理解全部尤其免责限责管辖并选择»],
    express .user .ban .provider [.«同意协议»] { alternatives := [.«不同意任一内容», .«无法准确理解解释»] },
    express .user .effect .provider [.«接受全部约束»] { required := [.«确认同意»] }]

-- 主体 · 约定使用服务的法律实体与动悦订约，第3.4条明列自然人
def paragraph_220 : Clause :=
  clause 220 "@220" "7e31ec9efec1a235" [] (reason := "约定使用服务的法律实体与动悦订约，第3.4条明列自然人")

-- 生效 · 点击确认或实际使用服务时，双方对应的效果为接受并承诺履行且当日生效
def paragraph_300 : Clause :=
  clause 300 "2.1" "348221fea95ed4fa" [
    express .parties .effect .provider [.«接受并承诺履行且当日生效»] { alternatives := [.«点击确认», .«实际使用服务»] }]

-- 补充 · 双方对应的效果为碳账户隐私政策相关规则并入同效
def paragraph_386 : Clause :=
  clause 386 "2.2" "cce13984d5ce9a9d" [
    express .parties .effect .provider [.«碳账户隐私政策相关规则并入同效»],
    express .user .effect .provider [.«视为同意补充协议»]
      { required := [.«使用碳账户»] }]
    (needs := ["夸克碳账户隐私权政策@AKCP", "夸克碳账户相关规则"])

-- 修改 · 平台有权按需修改协议
def paragraph_537 : Clause :=
  clause 537 "2.3" "21481d94f5e0d518" [
    express .provider .power .user [.«按需修改协议»],
    express .provider .duty .user [.«至少提前七天公告等合理通知»] { required := [.«实质影响权利义务»] },
    express .parties .effect .provider [.«修订并入协议»] { required := [.«修订生效»] },
    express .user .duty .provider [.«立即通知并停用»] { required := [.«不同意修订»] },
    express .user .effect .provider [.«视为接受修订»] { required := [.«未按要求通知并停用»] },
    express .parties .effect .provider [.«新增扩展增强内容受协议约束»] { excluded := [.«另行明确声明»] }]

-- 载体 · 夸克应用小程序及网页提供减碳平台
def paragraph_718 : Clause :=
  clause 718 "3.1" "ebe93cd03127a090" [] (reason := "夸克应用小程序及网页提供减碳平台")

-- 运营 · 由广州市动悦信息技术有限公司运营
def paragraph_783 : Clause :=
  clause 783 "3.2" "ae2bf9f024d5e3a9" [] (reason := "由广州市动悦信息技术有限公司运营")

-- 服务 · 含测算统计转换兑换交易及新增服务
def paragraph_811 : Clause :=
  clause 811 "3.3" "3e1c668780d671ba" [] (reason := "含测算统计转换兑换交易及新增服务")

-- 用户 · 注册使用服务的自然人法人或其他组织
def paragraph_907 : Clause :=
  clause 907 "3.4" "17984d679e3a979e" [] (reason := "注册使用服务的自然人法人或其他组织")

-- 积分 · 用户可以积分兑换权益
def paragraph_948 : Clause :=
  clause 948 "3.5" "c45befffcb09d210" [
    express .user .permission .provider [.«以积分兑换权益»]]

-- 开通 · 开通服务时，用户应具备相应民事行为能力
def paragraph_1011 : Clause :=
  clause 1011 "@1011" "398f75224fd653f0" [
    express .user .duty .provider [.«具备相应民事行为能力»] { required := [.«开通服务»] },
    express .minor .duty .provider [.«请监护人细读并事先获同意»]]

-- 开户 · 按提示签约时，用户可开通碳账户
def paragraph_1133 : Clause :=
  clause 1133 "4.2(1)" "bd8e6e7a4674afa3" [
    express .user .permission .provider [.«开通碳账户»] { required := [.«按提示签约»] },
    express .user .effect .provider [.«获得专属账号用于识别»] { required := [.«首次开通碳账户»] }]

-- 使用 · 用户不得非本人使用账号
def paragraph_1227 : Clause :=
  clause 1227 "4.2(2)" "5cf2216f3a4d8d2a" [
    express .user .ban .provider [.«非本人使用账号»],
    express .user .effect .provider [.«直接间接授权使用账号或获取信息无效»] { excluded := [.«平台同意»] },
    express .provider .power .user [.«拒绝服务», .«终止协议»] { required := [.«判断有危及账号或平台安全可能»] }]

-- 信息 · 用户应按提示准确完整提供并及时更新信息
def paragraph_1370 : Clause :=
  clause 1370 "4.3(1)" "1ec927a9c7772921" [
    express .user .duty .provider [.«按提示准确完整提供并及时更新信息»],
    express .provider .duty .user [.«不时依法核验信息»] { required := [.«法律法规明确要求核验»] },
    express .user .duty .provider [.«配合提供最新真实完整有效信息»] { required := [.«法律法规明确要求核验»] }]

-- 不实 · 末次联系未果或逾期未提供信息或明显不实或机关核实无效时，用户承担的责任为因此对自身他人平台全部损失与不利后果
def paragraph_1504 : Clause :=
  clause 1504 "4.3(2)" "66962ed7ff6d237e" [
    express .user .liability .provider [.«因此对自身他人平台全部损失与不利后果»]
      { alternatives := [.«末次联系未果», .«逾期未提供信息», .«明显不实», .«机关核实无效»] },
    express .provider .power .user [.«询问整改要求重新认证», .«中止或终止部分或全部服务»]
      { alternatives := [.«末次联系未果», .«逾期未提供信息», .«明显不实», .«机关核实无效»] },
    express .provider .disclaimer .user [.«信息问题处置责任»]
      { excluded := [.«法律明确规定»],
        alternatives := [.«末次联系未果», .«逾期未提供信息», .«明显不实», .«机关核实无效»] }]

-- 保管 · 用户应自行设置保管账号
def paragraph_1680 : Clause :=
  clause 1680 "4.4(1)" "ece0f493c7e2eb8e" [
    express .user .duty .provider [.«自行设置保管账号»],
    express .user .advice .provider [.«妥善保管按步骤退出»],
    express .provider .disclaimer .user [.«账号损失及后果»] { alternatives := [.«用户主动泄露», .«用户受攻击诈骗»] },
    express .user .duty .provider [.«经司法行政等向侵权人追偿»] { alternatives := [.«用户主动泄露», .«用户受攻击诈骗»] }]

-- 后果 · 排除平台有过错时，用户承担的责任为账号下全部行为结果
def paragraph_1804 : Clause :=
  clause 1804 "4.4(2)" "1585aafab084b9b2" [
    express .user .liability .provider [.«账号下全部行为结果»] { excluded := [.«平台有过错»] }]

-- 关闭 · 另分有余额和未确认两种清零读法，关闭完成的后果单列
def paragraph_1844 : Clause :=
  clause 1844 "4.5(1)" "277a6cdab893c50d" [
    express .user .permission .provider [.«按提示申请关闭碳账户»],
    express .user .duty .provider [.«提交前确认无未用积分»] { required := [.«拟申请关闭»] },
    express .provider .effect .user [.«清零减碳量和碳积分»]
      { required := [.«提交关闭申请», .«仍有未用积分»] } (reading := .positiveBalance),
    express .provider .effect .user [.«清零减碳量和碳积分»]
      { required := [.«提交关闭申请»],
        excluded := [.«已确认无未用积分»] } (reading := .unconfirmedBalance),
    express .user .effect .provider [.«碳账户同步注销»] { required := [.«已关闭碳账户服务»] },
    express .provider .duty .user [.«停收停用相关信息», .«清空碳账户信息»] { required := [.«已关闭碳账户服务»] }]

-- 概况 · 用户可享测算统计转换兑换交易等服务、登录浏览具体服务
def paragraph_1985 : Clause :=
  clause 1985 "@1985" "877eec40bf0b5f2e" [
    express .user .permission .provider [.«享测算统计转换兑换交易等服务», .«登录浏览具体服务»],
    express .provider .possibility .user [.«部分尚未提供日后陆续提供»],
    express .provider .noDuty .user [.«另行通知后续上线»]]

-- 测算 · 用户可输入信息测算年度减排量及中和情况
def paragraph_2097 : Clause :=
  clause 2097 "5.1" "3aaa8c72ee2bef46" [
    express .user .permission .provider [.«输入信息测算年度减排量及中和情况»],
    express .provider .effect .user [.«依用户输入和系数数据测算仅供参考»]]
    (needs := ["中国产品全生命周期温室气体排放系数集2022", "国际能源署数据"])

-- 转换 · 用户可参与减碳行为查看积分账单
def paragraph_2230 : Clause :=
  clause 2230 "5.2" "bf973056f97163fb" [
    express .user .permission .provider [.«参与减碳行为查看积分账单»],
    express .provider .possibility .user [.«依方法学计算减碳量»],
    express .provider .duty .user [.«依合意与隐私政策收集第三方日志并统计汇总»] { required := [.«绑定第三方账户»] },
    express .provider .duty .user [.«减碳量一比一转为积分»]
      { required := [.«已统计汇总»] }]
    (needs := ["夸克碳账户隐私政策@AKCP"])

-- 兑换 · 用户可积分兑换相关权益
def paragraph_2421 : Clause :=
  clause 2421 "5.3" "c2333d6035448ce5" [
    express .user .permission .provider [.«积分兑换相关权益»],
    express .provider .possibility .user [.«权益设特殊获取使用规则»],
    express .user .duty .provider [.«兑换前充分关注说明»],
    express .user .effect .provider [.«接受遵守特殊规则»] { required := [.«已兑换»] }] (needs := ["兑换页面规则"])

-- 外部 · 用户可自选更多服务、经链接参与第三方减碳
def paragraph_2528 : Clause :=
  clause 2528 "5.4" "1fde180a7b7b113b" [
    express .user .permission .provider [.«自选更多服务», .«经链接参与第三方减碳»],
    express .user .duty .provider [.«遵循新服务规则»] { required := [.«已选新服务»] },
    express .provider .effect .user [.«仅提供入口»] { required := [.«第三方商品服务链接»] },
    express .external .duty .user [.«实际提供并履约»] { required := [.«第三方商品服务链接»] }]

-- 投诉 · 用户可向客服投诉举报违法不良信息
def paragraph_2704 : Clause :=
  clause 2704 "5.5" "afceb2ea703eb967" [
    express .user .permission .provider [.«向客服投诉举报违法不良信息»],
    express .provider .duty .user [.«及时受理处理»] { required := [.«收到投诉举报»] }]

-- 保障 · 平台应按约提供良好服务并采取技术管理措施保运行
def paragraph_2803 : Clause :=
  clause 2803 "6.1" "d2d1a4df0ce6df9f" [
    express .provider .duty .user [.«按约提供良好服务并采取技术管理措施保运行»],
    express .provider .effort .user [.«事先通告»] { required := [.«维护升级需暂停»] }]

-- 删除 · 违法违规或违反协议或违反公示规则时，平台有权随时删不符内容
def paragraph_2899 : Clause :=
  clause 2899 "6.2" "c77d334644396dd5" [
    express .provider .power .user [.«随时删不符内容»] { alternatives := [.«违法违规», .«违反协议», .«违反公示规则»] }]

-- 核实 · 平台有权查阅用户信息
def paragraph_2956 : Clause :=
  clause 2956 "6.3" "fa86e486c732ea12" [
    express .provider .power .user [.«查阅用户信息»],
    express .provider .power .user [.«要求解释改正»] { required := [.«合理怀疑信息»] },
    express .provider .power .user [.«中止终止服务», .«注销账号»]
      { required := [.«合理怀疑信息»],
        alternatives := [.«不能合理解释», .«拒不修改»] },
    express .provider .claim .user [.«赔偿相应损失»] { required := [.«信息问题致平台损失»] }]

-- 调整 · 业务需要时，平台有权修改中止终止服务
def paragraph_3080 : Clause :=
  clause 3080 "6.4" "b1baa5f635beafcb" [
    express .provider .power .user [.«修改中止终止服务»] { required := [.«业务需要»] },
    express .provider .duty .user [.«依法定程序方式告知»] { required := [.«业务调整服务»] }]

-- 更正 · 展示信息错误时，平台有权更正
def paragraph_3134 : Clause :=
  clause 3134 "6.5" "ea23c79b41355b65" [
    express .provider .power .user [.«更正»] { required := [.«展示信息错误»] }]

-- 费用 · 排除明示收费业务时，平台对应的效果为目前免费
def paragraph_3178 : Clause :=
  clause 3178 "7.1" "43d59c25a23a14c5" [
    express .provider .effect .user [.«目前免费»] { excluded := [.«明示收费业务»] },
    express .provider .duty .user [.«提前依法有效通知保障选择»] { required := [.«将收合理费用»] }]

-- 成本 · 参与活动或取得有偿服务时，用户承担的责任为应纳税费和软硬件通信网络等费用
def paragraph_3296 : Clause :=
  clause 3296 "7.2" "bbdd81883321a5b6" [
    express .user .liability .provider [.«应纳税费和软硬件通信网络等费用»]
      { alternatives := [.«参与活动», .«取得有偿服务»] }]

-- 现状 · 平台对应的效果为按现状可得提供
def paragraph_3367 : Clause :=
  clause 3367 "8.1" "53cd54427ccd03bd" [
    express .provider .effect .user [.«按现状可得提供»],
    express .provider .disclaimer .user [.«明示默示保证适用无错持续准确可靠或特定用途»]]

-- 免责 · 不能正常使用，排除法律明确规定，列举的系统原因或不可抗力或其他依法免违约责任时，平台声明免于承担中断延时终止违约责任
def paragraph_3483 : Clause :=
  clause 3483 "8.2" "9167d8fef8e289a3" [
    express .provider .disclaimer .user [.«中断延时终止违约责任»]
      { required := [.«不能正常使用»],
        excluded := [.«法律明确规定»],
        alternatives := [.«列举的系统原因», .«不可抗力», .«其他依法免违约责任»] }]

-- 维护 · 不能正常使用且公告维护期所致，排除法律明确规定时，平台声明免于承担中断延时终止违约责任
def paragraph_3588 : Clause :=
  clause 3588 "8.2(1)" "43b759d90d4e9edc" [
    express .provider .disclaimer .user [.«中断延时终止违约责任»]
      { required := [.«不能正常使用», .«公告维护期所致»],
        excluded := [.«法律明确规定»] }] (sources := [3483])

-- 公共 · 不能正常使用，排除法律明确规定，公共服务故障或第三人所致时，平台声明免于承担中断延时终止违约责任
def paragraph_3607 : Clause :=
  clause 3607 "8.2(2)" "9bec8b500ce98dcb" [
    express .provider .disclaimer .user [.«中断延时终止违约责任»]
      { required := [.«不能正常使用»],
        excluded := [.«法律明确规定»],
        alternatives := [.«公共服务故障», .«第三人所致»] }] (sources := [3483])

-- 不可抗 · 不能正常使用且不可抗力致系统故障，排除法律明确规定时，平台声明免于承担中断延时终止违约责任
def paragraph_3650 : Clause :=
  clause 3650 "8.2(3)" "97142b130ec7ee0a" [
    express .provider .disclaimer .user [.«中断延时终止违约责任»]
      { required := [.«不能正常使用», .«不可抗力致系统故障»],
        excluded := [.«法律明确规定»] }] (sources := [3483])

-- 中断 · 不能正常使用且服务中断或延迟，排除法律明确规定，攻击或电信调整故障或网站升级或银行问题时，平台声明免于承担中断延时终止违约责任
def paragraph_3756 : Clause :=
  clause 3756 "8.2(4)" "f5495b6316e63c9f" [
    express .provider .disclaimer .user [.«中断延时终止违约责任»]
      { required := [.«不能正常使用», .«服务中断或延迟»],
        excluded := [.«法律明确规定»],
        alternatives := [.«攻击», .«电信调整故障», .«网站升级», .«银行问题»] }] (sources := [3483])

-- 请求 · 平台对应的效果为应请求行动需合理时间
def paragraph_3807 : Clause :=
  clause 3807 "8.3" "0b97cdbbe8a9ce14" [
    express .provider .effect .user [.«应请求行动需合理时间»],
    express .provider .possibility .user [.«未能避免后果形成扩大»],
    express .provider .disclaimer .user [.«未能制止侵害后果责任»]
      { required := [.«应请求行动»],
        excluded := [.«法律明确规定»] }]

-- 信息 · 平台对应的效果为多渠道信息仅参考建议
def paragraph_3892 : Clause :=
  clause 3892 "8.4" "c146de4f8dfeb173" [
    express .provider .effect .user [.«多渠道信息仅参考建议»],
    express .provider .disclaimer .user [.«信息适用性及特定需求担保»]]

-- 隐私 · 使用碳账户时，用户对应的效果为同意按政策收存用披露保护个人信息
def paragraph_3991 : Clause :=
  clause 3991 "@3991" "445c6fdd09cdf4bf" [
    express .user .effect .provider [.«同意按政策收存用披露保护个人信息»] { required := [.«使用碳账户»] },
    express .user .advice .provider [.«完整阅读隐私权政策»]] (needs := ["夸克碳账户隐私权政策@AKCP"])

-- 权属 · 用户应保证发布信息有合法权利
def paragraph_4171 : Clause :=
  clause 4171 "10.1" "c2cfab4a974e0c77" [
    express .user .duty .provider [.«保证发布信息有合法权利»],
    express .provider .power .user [.«删除或屏蔽信息»] { excluded := [.«有合法权利»] }]

-- 禁止 · 用户不得在发布信息中包含所列内容
def paragraph_4238 : Clause :=
  clause 4238 "10.2" "2988bcf350bba43e" [
    express .user .ban .provider [.«在发布信息中包含所列内容»]]

-- 违法 · 用户不得法规禁止信息
def paragraph_4270 : Clause :=
  clause 4270 "10.2.(一)" "34d93c66ccbe7060" [
    express .user .ban .provider [.«法规禁止信息»] (ways := [.publish])] (sources := [4238])

-- 有害 · 用户不得政治宣传、封建迷信、淫秽色情、赌博、暴力恐怖、教唆犯罪
def paragraph_4289 : Clause :=
  clause 4289 "10.2.(二)" "ad62ea6030f902bb" [
    express .user .ban .provider [.«政治宣传», .«封建迷信», .«淫秽色情», .«赌博», .«暴力恐怖», .«教唆犯罪»] (ways := [.publish])] (sources := [4238])

-- 不实 · 用户不得欺诈、虚假、不准确、误导信息
def paragraph_4325 : Clause :=
  clause 4325 "10.2.(三)" "f1a8da7a3ab3cb3c" [
    express .user .ban .provider [.«欺诈», .«虚假», .«不准确», .«误导信息»] (ways := [.publish])] (sources := [4238])

-- 侵权 · 用户不得侵害知识产权、涉及商业秘密等专有权利
def paragraph_4346 : Clause :=
  clause 4346 "10.2.(四)" "8f29a890c0de37b0" [
    express .user .ban .provider [.«侵害知识产权», .«涉及商业秘密等专有权利»] (ways := [.publish])] (sources := [4238])

-- 人格 · 用户不得侮辱、诽谤、恐吓、侵害隐私等权益
def paragraph_4377 : Clause :=
  clause 4377 "10.2.(五)" "d79d7378ae752a7a" [
    express .user .ban .provider [.«侮辱», .«诽谤», .«恐吓», .«侵害隐私等权益»] (ways := [.publish])] (sources := [4238])

-- 恶意 · 用户不得危及系统或窃取数据的恶意软件代码
def paragraph_4407 : Clause :=
  clause 4407 "10.2.(六)" "3d7b5dc3acaaec7c" [
    express .user .ban .provider [.«危及系统或窃取数据的恶意软件代码»] (ways := [.publish])] (sources := [4238])

-- 其他 · 用户不得违背公共利益道德、按协议规则不宜发布的信息
def paragraph_4487 : Clause :=
  clause 4487 "10.2.(七)" "58c4d1237ff6a0c4" [
    express .user .ban .provider [.«违背公共利益道德», .«按协议规则不宜发布的信息»] (ways := [.publish])] (sources := [4238])

-- 授权 · 提供发布或使用中形成的非个人信息且在法律允许范围，排除另行声明时，平台可免费非排他全球使用、存储复制编辑修订、发布展示翻译分发、制作衍生作品或纳入他作、再许可第三方、以自己名义取证诉讼
def paragraph_4538 : Clause :=
  clause 4538 "10.3" "6b9de24bcf80b745" [
    express .provider .permission .user [.«免费非排他全球使用», .«存储复制编辑修订», .«发布展示翻译分发», .«制作衍生作品或纳入他作», .«再许可第三方», .«以自己名义取证诉讼»]
      { required := [.«提供发布或使用中形成的非个人信息», .«在法律允许范围»],
        excluded := [.«另行声明»] },
    express .group .permission .user [.«免费非排他全球使用», .«存储复制编辑修订», .«发布展示翻译分发», .«制作衍生作品或纳入他作», .«再许可第三方», .«以自己名义取证诉讼»]
      { required := [.«提供发布或使用中形成的非个人信息», .«在法律允许范围»],
        excluded := [.«另行声明»] }]

-- 财产 · 排除另行声明时，平台对应的效果为知识产权等归平台或相关权利人
def paragraph_4765 : Clause :=
  clause 4765 "@4765" "c70bd44f5599f5b4" [
    express .provider .effect .user [.«知识产权等归平台或相关权利人»] { excluded := [.«另行声明»] },
    express .user .ban .provider [.«擅用产品技术软件数据等», .«复制发行传播改编发布翻译展示修改分发上传下载»]
      { excluded := [.«平台或权利人书面授权»] },
    express .user .liability .provider [.«擅用责任»] { required := [.«已擅用»] }]

-- 违约 · 任一列举事由时，用户对应的效果为构成违约
def paragraph_5002 : Clause :=
  clause 5002 "@5002" "0214cfee5ea77f8e" [
    express .user .effect .provider [.«构成违约»] { required := [.«任一列举事由»] }]

-- 违法 · 使用服务时违法违规时，用户对应的效果为构成违约
def paragraph_5019 : Clause :=
  clause 5019 "12.1(1)" "01005b6b4369899e" [
    express .user .effect .provider [.«构成违约»] { required := [.«使用服务时违法违规»] }] (sources := [5002])

-- 违约 · 违反主协议或违反补充协议时，用户对应的效果为构成违约
def paragraph_5045 : Clause :=
  clause 5045 "12.1(2)" "acc94d64cee2c621" [
    express .user .effect .provider [.«构成违约»]
      { alternatives := [.«违反主协议», .«违反补充协议»] }] (sources := [5002])

-- 认定 · 平台有权以规则约定违约认定程序标准
def paragraph_5066 : Clause :=
  clause 5066 "@5066" "c57339f49eadcf5e" [
    express .provider .power .user [.«以规则约定违约认定程序标准»]] (needs := ["夸克碳账户规则"])

-- 信息 · 发布信息违约时，平台有权按规则立即删除屏蔽
def paragraph_5138 : Clause :=
  clause 5138 "12.2(1)" "befb1b6bc0b85c01" [
    express .provider .power .user [.«按规则立即删除屏蔽»] { required := [.«发布信息违约»] }]

-- 限制 · 构成违约，站内行为或影响平台及用户的站外行为时，平台有权中止部分或全部服务
def paragraph_5193 : Clause :=
  clause 5193 "12.2(2)" "35547d60ab7bde83" [
    express .provider .power .user [.«中止部分或全部服务»]
      { required := [.«构成违约»],
        alternatives := [.«站内行为», .«影响平台及用户的站外行为»] },
    express .provider .power .user [.«查封账户», .«终止服务»] { required := [.«根本违约»] }]

-- 公示 · 严重违约时，平台有权公示严重违约措施
def paragraph_5302 : Clause :=
  clause 5302 "12.2(3)" "7b86ddfc01c10e41" [
    express .provider .power .user [.«公示严重违约措施»] { required := [.«严重违约»] },
    express .provider .power .user [.«公示违法信息»] { required := [.«行政司法生效文书确认»] }]

-- 赔偿 · 用户行为使平台或关联公司受损时，用户承担的责任为赔偿含商誉赔款和解款律师诉讼费等全部损失
def paragraph_5380 : Clause :=
  clause 5380 "12.3(1)" "86fa81d4d360c6b0" [
    express .user .liability .provider [.«赔偿含商誉赔款和解款律师诉讼费等全部损失»]
      { required := [.«用户行为使平台或关联公司受损»] }]

-- 追偿 · 用户行为引起第三方主张且已承担给付等义务时，平台可请求追偿全部损失
def paragraph_5477 : Clause :=
  clause 5477 "12.3(2)" "35a4a9fcc4809a6f" [
    express .provider .claim .user [.«追偿全部损失»] { required := [.«用户行为引起第三方主张», .«已承担给付等义务»] },
    express .group .claim .user [.«追偿全部损失»] { required := [.«用户行为引起第三方主张», .«已承担给付等义务»] }]

-- 联系 · 用户应提供真实有效联系方式并及时更新保持有效、及时关注通知
def paragraph_5563 : Clause :=
  clause 5563 "@5563" "ad8e2b060ad5f3f4" [
    express .user .duty .provider [.«提供真实有效联系方式并及时更新保持有效», .«及时关注通知»],
    express .user .effect .provider [.«登录账号作为有效联系方式»],
    express .provider .effect .user [.«通过一种或数种联系方式送达»]]

-- 通知 · 发送成功时，平台对应的效果为电子书面通知视为送达
def paragraph_5795 : Clause :=
  clause 5795 "13.2(1)" "862c9345a980d2da" [
    express .provider .effect .user [.«电子书面通知视为送达»] { required := [.«发送成功»] },
    express .provider .effect .user [.«纸质书面通知视为送达»] { required := [.«按所给地址交邮后第五自然日»] }]

-- 司法 · 碳账户纠纷时，有权机关可短信邮件或邮寄送达法律文书
def paragraph_5925 : Clause :=
  clause 5925 "13.2(2)" "1966dc7a2661cbd3" [
    express .authority .permission .user [.«短信邮件或邮寄送达法律文书»] { required := [.«碳账户纠纷»] },
    express .user .effect .provider [.«法律文书视为送达»] { required := [.«司法机关发至指定联系方式»] },
    express .user .effect .provider [.«以注册更新手机邮箱及法定或有效联系地址为准»]]

-- 竞合 · 有权机关可选一种或多种方式送达
def paragraph_6122 : Clause :=
  clause 6122 "13.3" "faf0a6a139218110" [
    express .authority .permission .user [.«选一种或多种方式送达»],
    express .user .effect .provider [.«最先送达为准»] { required := [.«司法多方式送达»] }] (sources := [5925])

-- 阶段 · 用户对应的效果为适用于包括审判执行在内所有阶段
def paragraph_6196 : Clause :=
  clause 6196 "13.4" "85b335d15c28dc1c" [
    express .user .effect .provider [.«适用于包括审判执行在内所有阶段»]] (sources := [5925])

-- 更新 · 用户应确保联系准确有效实时更新
def paragraph_6253 : Clause :=
  clause 6253 "13.5" "9dd38797d471d8d1" [
    express .user .duty .provider [.«确保联系准确有效实时更新»],
    express .user .liability .provider [.«未送达或迟延的可能法律后果»] { required := [.«联系错误或迟报致未及时送达»] }]

-- 检修 · 平台可能定期或不定期检修
def paragraph_6361 : Clause :=
  clause 6361 "14.1" "e787da9162ee1c6b" [
    express .provider .possibility .user [.«定期或不定期检修»],
    express .provider .disclaimer .user [.«检修合理时间中止责任»] { required := [.«检修致合理时间中止»] },
    express .provider .effort .user [.«尽可能事先通告»] { required := [.«维护检修»] }]

-- 终止 · 符合任一用户终止方式时，用户有权终止协议
def paragraph_6453 : Clause :=
  clause 6453 "14.2" "1056cf4d63821d1e" [
    express .user .power .provider [.«终止协议»] { required := [.«符合任一用户终止方式»] }]

-- 注销 · 满足注销条件且自助注销碳账户时，用户有权终止协议
def paragraph_6476 : Clause :=
  clause 6476 "14.2(1)" "dc8d3e7bfe17e973" [
    express .user .power .provider [.«终止协议»]
      { required := [.«满足注销条件», .«自助注销碳账户»] }] (sources := [6453])

-- 变更 · 变更生效前停用且明示拒绝变更时，用户有权终止协议
def paragraph_6519 : Clause :=
  clause 6519 "14.2(2)" "5613d1c63eba1de8" [
    express .user .power .provider [.«终止协议»]
      { required := [.«变更生效前停用», .«明示拒绝变更»] }] (sources := [6453])

-- 意愿 · 明示不愿继续且符合终止条件时，用户有权终止协议
def paragraph_6555 : Clause :=
  clause 6555 "14.2(3)" "0ed568a20be50b37" [
    express .user .power .provider [.«终止协议»]
      { required := [.«明示不愿继续», .«符合终止条件»] }] (sources := [6453])

-- 平台 · 任一平台终止情形时，平台有权按约有效通知终止
def paragraph_6593 : Clause :=
  clause 6593 "14.3" "c07050c3595a9a4c" [
    express .provider .power .user [.«按约有效通知终止»] { required := [.«任一平台终止情形»] }]

-- 违约 · 用户违约且依违约条款终止时，平台有权按约有效通知终止
def paragraph_6630 : Clause :=
  clause 6630 "14.3(1)" "57a5222c1ea2529a" [
    express .provider .power .user [.«按约有效通知终止»]
      { required := [.«用户违约», .«依违约条款终止»] }] (sources := [6593])

-- 查封 · 盗号违禁信息欺诈扰序等且依规则查封时，平台有权按约有效通知终止
def paragraph_6658 : Clause :=
  clause 6658 "14.3(2)" "b7842fe43d81111b" [
    express .provider .power .user [.«按约有效通知终止»]
      { required := [.«盗号违禁信息欺诈扰序等», .«依规则查封»] }] (sources := [6593])

-- 反复 · 多次严重违反主或补充协议且据此查封，排除前项情形时，平台有权按约有效通知终止
def paragraph_6722 : Clause :=
  clause 6722 "14.3(3)" "8c40419fab36d726" [
    express .provider .power .user [.«按约有效通知终止»]
      { required := [.«多次严重违反主或补充协议», .«据此查封»],
        excluded := [.«前项情形»] }] (sources := [6593])

-- 严重 · 侵权或其他严重违法违约时，平台有权按约有效通知终止
def paragraph_6791 : Clause :=
  clause 6791 "14.3(4)" "45ebd4e445ac57c5" [
    express .provider .power .user [.«按约有效通知终止»]
      { alternatives := [.«侵权», .«其他严重违法违约»] }] (sources := [6593])

-- 其他 · 其他应终止情形时，平台有权按约有效通知终止
def paragraph_6824 : Clause :=
  clause 6824 "14.3(5)" "fb7c1073f9f3f25f" [
    express .provider .power .user [.«按约有效通知终止»] { required := [.«其他应终止情形»] }] (sources := [6593])

-- 既有 · 协议终止时，双方对应的效果为不影响终止前权利义务
def paragraph_6855 : Clause :=
  clause 6855 "14.4(1)" "33e4dcd86264e2bc" [
    express .parties .effect .provider [.«不影响终止前权利义务»] { required := [.«协议终止»] },
    express .provider .noDuty .user [.«向用户或指定第三人披露账号信息»]
      { required := [.«协议终止»],
        excluded := [.«法律明确规定»] }]

-- 存续 · 下列权利在终止后保留
def paragraph_6933 : Clause :=
  clause 6933 "14.4(2)" "8b7c087901812adf" [] (reason := "下列权利在终止后保留")

-- 留存 · 协议终止时，平台有权依法删除或匿名化个人信息、按法定期限方式继续保存其他内容信息
def paragraph_6954 : Clause :=
  clause 6954 "14.4(2).(一)" "bbb5cc8c612a7717" [
    express .provider .power .user [.«依法删除或匿名化个人信息», .«按法定期限方式继续保存其他内容信息»]
      { required := [.«协议终止»] }] (sources := [6933])

-- 追究 · 协议终止且过往违约时，平台有权依约追究既往违约
def paragraph_7022 : Clause :=
  clause 7022 "14.4(2).(二)" "9bdc7b57ed73e088" [
    express .provider .power .user [.«依约追究既往违约»]
      { required := [.«协议终止», .«过往违约»] }] (sources := [6933])

-- 适用 · 双方对应的效果为效力解释变更执行争议适用大陆法
def paragraph_7069 : Clause :=
  clause 7069 "15.1" "35883c0ff9db3538" [
    express .parties .effect .provider [.«效力解释变更执行争议适用大陆法»]]

-- 转让 · 经营需要，排除双方另约时，平台有权转让部分或全部协议权利义务
def paragraph_7112 : Clause :=
  clause 7112 "15.2" "df598064e490b1ea" [
    express .provider .power .user [.«转让部分或全部协议权利义务»]
      { required := [.«经营需要»],
        excluded := [.«双方另约»] },
    express .provider .duty .user [.«依法定程序合理提前通知»]
      { required := [.«转让权利义务»],
        excluded := [.«双方另约»] }]

-- 争议 · 双方应协商解决
def paragraph_7193 : Clause :=
  clause 7193 "15.3" "0d30a3e9252e0949" [
    express .parties .duty .provider [.«协商解决»],
    express .parties .permission .provider [.«向广州互联网人民法院起诉»] { required := [.«协商不成»] }]

-- 独立 · 被裁定无效或不可执行时，双方对应的效果为撤销无效或不可执行条款其余继续
def paragraph_7259 : Clause :=
  clause 7259 "15.4" "f6f9b2e7a1d8e5b1" [
    express .parties .effect .provider [.«撤销无效或不可执行条款其余继续»] { required := [.«被裁定无效或不可执行»] },
    express .parties .effect .provider [.«标题不界定解释限制条款»],
    express .provider .effect .user [.«未行动不撤回就后继类似违约行动权»]]

def agreement : Agreement where
  version := "alibaba-quark-carbon-cn-ca8cbd4905161d8b"
  operator := "广州市动悦信息技术有限公司"
  clauses := [
    paragraph_10, paragraph_220, paragraph_300, paragraph_386,
    paragraph_537, paragraph_718, paragraph_783, paragraph_811,
    paragraph_907, paragraph_948, paragraph_1011, paragraph_1133,
    paragraph_1227, paragraph_1370, paragraph_1504, paragraph_1680,
    paragraph_1804, paragraph_1844, paragraph_1985, paragraph_2097,
    paragraph_2230, paragraph_2421, paragraph_2528, paragraph_2704,
    paragraph_2803, paragraph_2899, paragraph_2956, paragraph_3080,
    paragraph_3134, paragraph_3178, paragraph_3296, paragraph_3367,
    paragraph_3483, paragraph_3588, paragraph_3607, paragraph_3650,
    paragraph_3756, paragraph_3807, paragraph_3892, paragraph_3991,
    paragraph_4171, paragraph_4238, paragraph_4270, paragraph_4289,
    paragraph_4325, paragraph_4346, paragraph_4377, paragraph_4407,
    paragraph_4487, paragraph_4538, paragraph_4765, paragraph_5002,
    paragraph_5019, paragraph_5045, paragraph_5066, paragraph_5138,
    paragraph_5193, paragraph_5302, paragraph_5380, paragraph_5477,
    paragraph_5563, paragraph_5795, paragraph_5925, paragraph_6122,
    paragraph_6196, paragraph_6253, paragraph_6361, paragraph_6453,
    paragraph_6476, paragraph_6519, paragraph_6555, paragraph_6593,
    paragraph_6630, paragraph_6658, paragraph_6722, paragraph_6791,
    paragraph_6824, paragraph_6855, paragraph_6933, paragraph_6954,
    paragraph_7022, paragraph_7069, paragraph_7112, paragraph_7193,
    paragraph_7259]

end Lean4Terms.Corporations.Alibaba.Quark.CN.Carbon.Effective20230606Hca8cbd49
