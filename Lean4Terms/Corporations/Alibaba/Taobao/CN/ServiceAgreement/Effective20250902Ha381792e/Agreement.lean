import Lean4Terms.Domains.Terms.Agreement

namespace Lean4Terms.Corporations.Alibaba.Taobao.CN.ServiceAgreement.Effective20250902Ha381792e

open Lean4Terms.Agreements

-- 页面题名 · 网页标题，正文另列
def paragraph_0 : Clause :=
  clause 0 "@0" "05e15b35dd694af3" [] (reason := "网页标题，正文另列")

-- 协议名称 · 本版统一平台服务协议
def paragraph_9 : Clause :=
  clause 9 "@9" "05e15b35dd694af3" [] (reason := "本版统一平台服务协议")

-- 提示 · 引出签约与审阅要求
def paragraph_35 : Clause :=
  clause 35 "@35" "cd270dc5669bdc0f" [] (reason := "引出签约与审阅要求")

-- 共同签署 · 交易相对人另由订单确定
def paragraph_40 : Clause :=
  clause 40 "@40" "b5e0c6fa81507c11" [
    express .parties .effect .provider [.«用户与各淘宝平台经营者共同签约»]]

-- 旧称引述 · 从实际发布日算起
def paragraph_95 : Clause :=
  clause 95 "@95" "8e982dcca4f6bd34" [
    express .provider .effect .user [.«旧称指向修订版»] { required := [.«修订版发布»] }]

-- 索引 · 索引不控制解释
def paragraph_145 : Clause :=
  clause 145 "@145" "b4a558db03a8f9ff" [
    express .provider .effect .user [.«关键词不限制解释»],
    express .user .advice .provider [.«阅读各条表述»]]

-- 审慎阅读 · 注意识别粗体下划线
def paragraph_219 : Clause :=
  clause 219 "@219" "6c2646c112493538" [
    express .user .duty .provider [.«先读懂全文», .«重点读免责限责与法律争议条款»] { required := [.«注册点击同意前»] },
    express .provider .duty .user [.«粗体下划线标识免责限责»],
    express .user .permission .provider [.«咨询客服»] { required := [.«疑问»] }]

-- 接受 · 以完成全部程序为节点
def paragraph_351 : Clause :=
  clause 351 "@351" "f37a993004630df1" [
    express .user .effect .provider [.«接受全部内容», .«成为淘宝用户»]
      { required := [.«按提示填写», .«已阅读并同意», .«完成全部注册程序»] },
    express .user .duty .provider [.«立即停止注册»] { required := [.«不同意任一条款»] }]

-- 平台外延 · 区分狭义淘宝和扩展的阿里平台
def paragraph_481 : Clause :=
  clause 481 "@481" "fe5b9c476693d1f2" [
    express .provider .effect .user [.«淘宝平台包括淘宝网天猫飞猪闲鱼网站及客户端»]]

-- 经营主体 · 淘宝可指一家或多家经营者
def paragraph_625 : Clause :=
  clause 625 "@625" "cec5fd4dec261133" [
    express .provider .effect .user [.«列明四站相应经营者»]] (sources := [481])

-- 服务形态 · 网络服务含未来形态
def paragraph_719 : Clause :=
  clause 719 "@719" "610b65452352f3ba" [
    express .provider .effect .user [.«网站客户端与新形态均在范围»] { required := [.«通过网络向用户提供服务»] }]

-- 规则外延 · 涵盖后续发布及帮助中心等渠道
def paragraph_785 : Clause :=
  clause 785 "@785" "d5f1ca6ad37ac9dc" [
    express .provider .effect .user [.«规则频道与社区渠道所列规则解读公告等纳入平台规则»]]

-- 淘宝网规则 · 以站内规则频道为入口
def paragraph_871 : Clause :=
  clause 871 "@871" "4e42bd2ce3113bcf" [] (needs := ["淘宝网规则"]) (reason := "以站内规则频道为入口")

-- 天猫规则 · 引用天猫独立规则频道
def paragraph_898 : Clause :=
  clause 898 "@898" "31a7adf0cbd6c6ba" [] (needs := ["天猫规则"]) (reason := "引用天猫独立规则频道")

-- 飞猪规则 · 引用飞猪独立规则频道
def paragraph_923 : Clause :=
  clause 923 "@923" "213fc8cf702de4d4" [] (needs := ["飞猪规则"]) (reason := "引用飞猪独立规则频道")

-- 闲鱼规则 · 从闲鱼应用内公约查询规则
def paragraph_948 : Clause :=
  clause 948 "@948" "33dbda2178edb6c7" [] (needs := ["闲鱼公约"]) (reason := "从闲鱼应用内公约查询规则")

-- 阿里平台 · 定义还包括1688、天猫国际、一淘、阿里妈妈、菜鸟、良心大药房、盒马和淘宝闪购等
def paragraph_988 : Clause :=
  clause 988 "@988" "3245e09c2b2702a4" [
    express .provider .effect .user [.«阿里平台外延覆盖淘宝及列举的其他网站与客户端»]] (sources := [481])

-- 支付主体 · 识别止付等措施的实施方
def paragraph_1173 : Clause :=
  clause 1173 "@1173" "2374b0235219c001" [
    express .provider .effect .user [.«支付宝公司指支付宝支付科技有限公司»]]

-- 关联公司 · 依最新上市公司年报识别，不能只看品牌
def paragraph_1203 : Clause :=
  clause 1203 "@1203" "3c0aefe4f9e4c4e5" [
    express .provider .effect .user [.«年报所披露关联方属于本协议关联公司»]] (needs := ["最新上市公司年报"])

-- 签约主体 · 条款分题，以下区分签约与履约
def paragraph_1286 : Clause :=
  clause 1286 "2.1" "c009c68a5a7937ae" [] (reason := "条款分题，以下区分签约与履约")

-- 相互约束 · 双方对应的效果为协议对用户和经营者均有效
def paragraph_1295 : Clause :=
  clause 1295 "2.1@1295" "cd841f6feadc40f1" [
    express .parties .effect .provider [.«协议对用户和经营者均有效»]]

-- 动态主体 · 主体变更保留权益，新增服务以使用为条件
def paragraph_1341 : Clause :=
  clause 1341 "2.1@1341" "0fd4ae9b8c2f0078" [
    express .user .permission .provider [.«随时查首页证照»],
    express .provider .possibility .user [.«因业务调整更换经营者», .«随新增服务增加经营者»],
    express .provider .effect .user [.«新经营者履约并保留原权益»] { required := [.«经营者变更»] },
    express .user .effect .provider [.«同意新增经营者共同履约»] { required := [.«使用新增服务»] },
    express .user .permission .provider [.«按服务和具体行为识别争议相对方»]
      { required := [.«发生争议»] }] (sources := [625])

-- 补充协议 · 引出规则和隐私文件
def paragraph_1608 : Clause :=
  clause 1608 "2.2" "e8835180badec0a6" [] (reason := "引出规则和隐私文件")

-- 纳入补充 · 同等效力自身不构成优先顺序
def paragraph_1617 : Clause :=
  clause 1617 "2.2@1617" "1b7ae4e803e9ae20" [
    express .provider .effect .user [.«法律声明隐私政策与规则同等有效不可分割»],
    express .user .effect .provider [.«同意补充协议»]
      { required := [.«使用淘宝平台服务»] }]
    (needs := ["平台法律声明", "平台隐私政策", "淘宝平台规则"])

-- 注册资格 · 分列行为能力和贸易限制
def paragraph_1772 : Clause :=
  clause 1772 "3.1" "72eefc4a5a68b5f3" [] (reason := "分列行为能力和贸易限制")

-- 行为能力 · 监护人责任仍受法律限制
def paragraph_1781 : Clause :=
  clause 1781 "3.1@1781" "e9ea64314976b602" [
    express .user .duty .provider [.«具有相应行为能力»] { required := [.«开始注册前»] },
    express .user .liability .provider [.«承担相应法定后果»] { excluded := [.«具备相应行为能力»] },
    express .guardian .liability .provider [.«承担相应法定后果»] { excluded := [.«具备相应行为能力»] }]

-- 贸易限制 · 直接或间接提供资金、商品或服务均纳入
def paragraph_1886 : Clause :=
  clause 1886 "3.1@1886" "fa5bcc34ee5b0b3e" [
    express .user .duty .provider [.«保证未受限制且未支持受限对象»],
    express .user .duty .provider [.«停止使用淘宝平台»] { alternatives := [.«受贸易制裁等限制», .«为受限对象提供支持»] },
    express .provider .possibility .user [.«不能正常注册或使用»]
      { alternatives := [.«受贸易制裁等限制», .«为受限对象提供支持»] }]

-- 账户说明 · 依次说明取得、使用、转让与回收
def paragraph_2008 : Clause :=
  clause 2008 "3.2" "dc1e1c346344b676" [] (reason := "依次说明取得、使用、转让与回收")

-- 账户获得 · 按提示填写且已阅读并同意且完成全部注册程序时，用户可取得账户
def paragraph_2017 : Clause :=
  clause 2017 "3.2@2017" "ae3032ccce1ba506" [
    express .user .permission .provider [.«取得账户»]
      { required := [.«按提示填写», .«已阅读并同意», .«完成全部注册程序»] }] (sources := [351])

-- 单一账户 · 证据或平台依规则判断均可触发，赔偿另需损失
def paragraph_2078 : Clause :=
  clause 2078 "3.2@2078" "08e0218aaa98f08c" [
    express .user .ban .provider [.«使用多个淘宝平台账户»],
    express .provider .power .user [.«冻结账户», .«关闭账户», .«取消订单», .«拒绝服务»]
      { alternatives := [.«证据证明不当注册或多号不当使用», .«依规则判断不当注册或多号不当使用»] },
    express .user .liability .provider [.«赔偿平台及相关方损失»]
      { required := [.«不当注册或不当使用多号», .«造成相关损失»] }]
    (needs := ["淘宝平台规则"])

-- 登录凭证 · 已设定密码且使用已设或确认的会员名邮箱或手机号时，用户可登录淘宝平台
def paragraph_2200 : Clause :=
  clause 2200 "3.2@2200" "06d10c20de54df0f" [
    express .user .permission .provider [.«登录淘宝平台»]
      { required := [.«已设定密码», .«使用已设或确认的会员名邮箱或手机号»] }]

-- 本人使用 · 危及安全的判断需依约定程序与标准
def paragraph_2273 : Clause :=
  clause 2273 "3.2@2273" "a4bb1d66fc27138d" [
    express .user .ban .provider [.«让他人使用本人账号»],
    express .user .effect .provider [.«第三方使用或取信息授权无效»]
      { required := [.«直接或间接授权»],
        excluded := [.«平台同意»] },
    express .provider .power .user [.«拒绝相应服务», .«终止协议»]
      { required := [.«依规则程序标准判断», .«账户使用可能危及账户或平台信息安全»] }]
    (needs := ["淘宝平台规则"])

-- 账户转让 · 合法依据和平台流程须同时具备
def paragraph_2442 : Clause :=
  clause 2442 "3.2@2442" "681e6355ed57ff63" [
    express .user .permission .provider [.«转让账户»]
      { required := [.«符合转让流程»],
        alternatives := [.«法律明文允许», .«司法裁定», .«淘宝同意»] },
    express .user .ban .provider [.«转让账户»] { excluded := [.«符合转让流程»] },
    express .user .ban .provider [.«转让账户»] { excluded := [.«法律明文允许», .«司法裁定», .«淘宝同意»] },
    express .user .effect .provider [.«权利义务随账户转移»] { required := [.«已完成转让»] },
    express .provider .power .user [.«追究违约责任»] { required := [.«违规转让»] },
    express .user .liability .provider [.«承担违规转让责任与后果»]
      { required := [.«违规转让»] }]
    (needs := ["账户转让流程"])

-- 实名要求 · 平台有权要求依支付方及法律完成实名认证
def paragraph_2597 : Clause :=
  clause 2597 "3.2@2597" "3f0e260e63d2e360" [
    express .provider .power .user [.«要求依支付方及法律完成实名认证»]] (needs := ["支付宝实名认证要求"])

-- 不活跃回收 · 三项缺一不可，实际回收才产生跨站后果
def paragraph_2671 : Clause :=
  clause 2671 "3.2@2671" "0470abad4271d1e3" [
    express .provider .power .user [.«回收账户»]
      { required := [.«未绑定实名支付宝», .«连续六个月未登录任一阿里平台», .«无未到期有效业务»] },
    express .provider .effect .user [.«不能再登录任一阿里平台», .«相应服务终止»]
      { required := [.«实际回收账户»] }] (sources := [988])

-- 支付绑定 · 仅检查已通过实名的绑定
def paragraph_2732 : Clause :=
  clause 2732 "3.2.(一)" "ec64aa6d672f495a" [
    express .provider .effect .user [.«满足回收的支付条件»]
      { required := [.«未绑定实名支付宝»] }] (sources := [2671])

-- 跨站登录 · 非单站闲置
def paragraph_2752 : Clause :=
  clause 2752 "3.2.(二)" "d636355770185c43" [
    express .provider .effect .user [.«满足回收的时间条件»]
      { required := [.«连续六个月未登录任一阿里平台»] }] (sources := [2671])

-- 存续业务 · 有未到期有效业务则该条件不满足
def paragraph_2773 : Clause :=
  clause 2773 "3.2.(三)" "5359f77b472a34e3" [
    express .provider .effect .user [.«满足回收的业务条件»]
      { required := [.«无未到期有效业务»] }] (sources := [2671])

-- 信息管理 · 分列真实提供与持续维护
def paragraph_2789 : Clause :=
  clause 2789 "3.3" "e291adb6c659deda" [] (reason := "分列真实提供与持续维护")

-- 信息质量 · 引出真实性与会员名规范
def paragraph_2800 : Clause :=
  clause 2800 "3.3.1" "938a005355fc242e" [] (reason := "引出真实性与会员名规范")

-- 联系资料 · 使用淘宝平台服务时，用户应按页面准确完整提供信息、保持信息真实有效
def paragraph_2811 : Clause :=
  clause 2811 "3.3.1@2811" "a1e80a9b0e88431a" [
    express .user .duty .provider [.«按页面准确完整提供信息», .«保持信息真实有效»] { required := [.«使用淘宝平台服务»] }]

-- 名称回收 · 名称与账号的后果不同
def paragraph_2921 : Clause :=
  clause 2921 "3.3.1@2921" "9f0ef1ce3ac34e76" [
    express .user .ban .provider [.«设置违法违规会员名»],
    express .provider .power .user [.«回收会员名»] { required := [.«会员名违法违规»] },
    express .provider .effect .user [.«保留邮箱手机号登录与服务使用»]
      { required := [.«会员名被回收»] }]
    (needs := ["会员名管理规则"])

-- 维护 · 引出更新和核实
def paragraph_3021 : Clause :=
  clause 3021 "3.3.2" "2dbbb97973f753f2" [] (reason := "引出更新和核实")

-- 协助核实 · 用户应及时更新资料
def paragraph_3032 : Clause :=
  clause 3032 "3.3.2@3032" "429643a470887714" [
    express .user .duty .provider [.«及时更新资料»],
    express .provider .duty .user [.«依法不时核实信息»] { required := [.«法律明确要求核实该用户»] },
    express .user .duty .provider [.«配合提供最新真实完整有效信息»] { required := [.«依法核实信息»] }]

-- 信息异常 · 四种替代事由，处置有多种程度
def paragraph_3137 : Clause :=
  clause 3137 "3.3.2@3137" "ab4741036e5ba18e" [
    express .user .liability .provider [.«自负及承担他人和平台相应损失后果»]
      { alternatives := [.«按最后资料联系未果», .«未按要求及时供信息», .«信息明显不实», .«有权机关核实信息无效»] },
    express .provider .power .user [.«询问或要求整改», .«要求重认证», .«中止或终止部分或全部服务»]
      { alternatives := [.«按最后资料联系未果», .«未按要求及时供信息», .«信息明显不实», .«有权机关核实信息无效»] },
    express .provider .disclaimer .user [.«信息异常处置责任»] { required := [.«因信息异常采取所列处置»] }]

-- 安全规范 · 区分日常保管与异常处理
def paragraph_3296 : Clause :=
  clause 3296 "3.4" "b129511cf0acf820" [] (reason := "区分日常保管与异常处理")

-- 保管 · 平台承诺不主动索要密码
def paragraph_3307 : Clause :=
  clause 3307 "3.4@3307" "224b4d2d81d8c83d" [
    express .user .duty .provider [.«自设并保管账户»],
    express .provider .ban .user [.«主动索要密码»],
    express .user .advice .provider [.«妥善保管并于每次结束正确退出»]]

-- 外部侵害 · 用户主动泄露致损或遭他人攻击诈骗等致损时，平台声明免于承担主动泄露或受攻击诈骗所致损失
def paragraph_3404 : Clause :=
  clause 3404 "3.4@3404" "06de7c3980587cf2" [
    express .provider .disclaimer .user [.«主动泄露或受攻击诈骗所致损失»]
      { alternatives := [.«用户主动泄露致损», .«遭他人攻击诈骗等致损»] },
    express .user .duty .external [.«通过司法行政等途径向侵权者追偿»] { required := [.«遭侵害致损»] }]

-- 账户归责 · 平台过错是例外
def paragraph_3469 : Clause :=
  clause 3469 "3.4@3469" "156177d66d107607" [
    express .user .liability .provider [.«负责账号下所有行为结果»]
      { required := [.«账户下有行为»],
        excluded := [.«淘宝存在过错»] }]

-- 异常响应 · 通知和同步授权是建议，免责保留法定过错
def paragraph_3542 : Clause :=
  clause 3542 "3.4@3542" "94750a706b3ca5d6" [
    express .user .advice .provider [.«立即通知淘宝», .«授权同步支付宝及阿里平台»]
      { alternatives := [.«发现未授权登录», .«发现被盗或遗失风险»] },
    express .provider .effect .user [.«响应需合理时间»] { required := [.«收到用户请求»] },
    express .provider .possibility .user [.«无法防止损害形成或扩大»] { required := [.«应请求采取行动»] },
    express .provider .disclaimer .user [.«应请求处理未避免的损害»]
      { required := [.«应请求采取行动»],
        excluded := [.«淘宝存在法定过错»] }]

-- 服务范围 · 用户可浏览收藏购买评价、参与争议处理、问答分享、转卖闲置
def paragraph_3709 : Clause :=
  clause 3709 "@3709" "fee9471d878b6514" [
    express .user .permission .provider [.«浏览收藏购买评价», .«参与争议处理», .«问答分享», .«转卖闲置»]]

-- 浏览收藏 · 该节列明筛选与关注功能
def paragraph_3800 : Clause :=
  clause 3800 "4.1" "d774f1d677a3a66d" [] (reason := "该节列明筛选与关注功能")

-- 购物功能 · 浏览期间时，平台对应的效果为提供分类搜索筛选收藏关注
def paragraph_3818 : Clause :=
  clause 3818 "4.1@3818" "8853be94f2a368cf" [
    express .provider .effect .user [.«提供分类搜索筛选收藏关注»] { required := [.«浏览期间»] },
    express .user .permission .provider [.«收藏加购», .«关注品牌店铺»] { required := [.«浏览期间»] }]

-- 购买评价 · 涵盖订单及反馈
def paragraph_3920 : Clause :=
  clause 3920 "4.2" "aeca060ef2748b39" [] (reason := "涵盖订单及反馈")

-- 订单结构 · 平台流程、功能和有效规则补充双方约定
def paragraph_3938 : Clause :=
  clause 3938 "4.2@3938" "b340393950570110" [
    express .user .duty .provider [.«核实交易要素与收件信息»] { required := [.«下单»] },
    express .user .liability .provider [.«承担收货人行为与意思表示的后果»] { required := [.«指定他人收货»] },
    express .provider .effect .user [.«生成订单», .«交易双方为订单相对方», .«平台流程功能与生效规则并入订单且同效»]
      { required := [.«平台达成交易»] },
    express .user .effect .provider [.«同意并入补充约定»]
      { required := [.«平台达成交易»] }]
    (needs := ["交易流程与生效规则"])

-- 关闭订单 · 违反规则等情形与实际关闭共同触发解除，后续返款有例外
def paragraph_4290 : Clause :=
  clause 4290 "4.2@4290" "a5a7c1b44da084db" [
    express .provider .power .user [.«依规则关闭订单»]
      { alternatives := [.«发现交易行为或订单违规», .«发现权义严重不对等等情形»] },
    express .parties .effect .provider [.«订单自动解除与权义终止»]
      { required := [.«平台已关闭订单»],
        alternatives := [.«出现交易行为或订单违规», .«出现权义严重不对等等情形»] },
    express .otherUser .noDuty .user [.«继续提供未供商品或服务»]
      { required := [.«平台已按本条关闭订单», .«尚未提供»],
        excluded := [.«规则另有明确约定»] },
    express .provider .effect .user [.«款项原路退回»]
      { required := [.«平台已按本条关闭订单», .«已支付»],
        excluded := [.«规则另有明确约定»] }]
    (needs := ["交易规则"])

-- 购买秩序 · 用户应基于真实需求购买
def paragraph_4585 : Clause :=
  clause 4585 "4.2@4585" "e0cf448533daba69" [
    express .user .duty .provider [.«基于真实需求购买»],
    express .user .ban .provider [.«恶意购买维权等扰乱秩序»],
    express .provider .power .user [.«主动关闭相关订单»] { required := [.«发现扰乱交易秩序»] }]

-- 出价方式 · 平台拍卖角色限于在线交易场所
def paragraph_4691 : Clause :=
  clause 4691 "4.2@4691" "942d295db89187d0" [
    express .provider .effect .user [.«支持固定价与竞价», .«平台非拍卖法拍卖人»]]

-- 公开评价 · 匿名解决身份呈现，内容仍公开
def paragraph_4791 : Clause :=
  clause 4791 "4.2@4791" "21613bebe2efeb6b" [
    express .user .permission .provider [.«就对方商品服务评价»] { required := [.«与对方达成交易»] },
    express .provider .effect .user [.«评价信息公开»] { required := [.«发表评价»] },
    express .user .permission .provider [.«匿名评价»] { required := [.«与对方达成交易», .«不愿披露身份»] }]

-- 评价规则 · 作出评价时，用户应依规则合法客观真实相关评价
def paragraph_4899 : Clause :=
  clause 4899 "4.2@4899" "33cd2c30da082743" [
    express .user .duty .provider [.«依规则合法客观真实相关评价»] { required := [.«作出评价»] },
    express .user .ban .provider [.«在评价中含低俗广告等禁止信息», .«不当助人刷信用», .«以评价威胁勒索»],
    express .provider .power .user [.«对评价采取必要措施»]
      { required := [.«评价行为违反本条», .«按规则处置»] }]
    (needs := ["淘宝平台规则"])

-- 闲置转卖 · 从平台内一键转卖连接到独立闲鱼规则
def paragraph_5115 : Clause :=
  clause 5115 "4.3" "0ec92df06ae6edd8" [] (reason := "从平台内一键转卖连接到独立闲鱼规则")

-- 集成服务 · 为转卖和追溯引入闲鱼社区
def paragraph_5126 : Clause :=
  clause 5126 "4.3@5126" "acb77f7640fd3204" [
    express .provider .effect .user [.«通过闲鱼提供发布转卖流通和信息交流»]]

-- 转卖入口 · 在淘宝平台购买商品时，用户可一键转卖闲置商品、另登闲鱼管理及使用其他功能
def paragraph_5276 : Clause :=
  clause 5276 "4.3@5276" "89ec531c77d8b99c" [
    express .user .permission .provider [.«一键转卖闲置商品», .«另登闲鱼管理及使用其他功能»]
      { required := [.«在淘宝平台购买商品»] }] (sources := [5126])

-- 闲鱼优先 · 仅就闲鱼服务的冲突条款优先
def paragraph_5338 : Clause :=
  clause 5338 "4.3@5338" "b0c35d670e952cc3" [
    express .user .effect .provider [.«同意闲鱼社区协议»] { alternatives := [.«首次登录闲鱼», .«首次使用闲鱼服务»] },
    express .user .duty .provider [.«遵守闲鱼协议和规则»] { required := [.«使用闲鱼服务»] },
    express .provider .priority .user [.«闲鱼相关约定优先»]
      { required := [.«使用闲鱼服务», .«闲鱼约定与平台协议不一致»] }
      (takesPriority := ["闲鱼社区协议@AXY", "闲鱼社区规则"])] (sources := [5126])
    (needs := ["闲鱼社区协议@AXY", "闲鱼社区规则"])

-- 绑定历史订单 · 区分账号匹配与实际发布
def paragraph_5448 : Clause :=
  clause 5448 "4.3@5448" "ee8d8297b27b5a52" [
    express .provider .permission .user [.«根据淘宝账号信息匹配并绑定闲鱼关联账号»]
      { alternatives := [.«为一键转卖», .«为便捷发布», .«为商品溯源等功能»] },
    express .user .permission .provider [.«调用历史订单发布闲置商品»]] (sources := [5126])

-- 争议处理 · 不同程序的启动与效力另列
def paragraph_5535 : Clause :=
  clause 5535 "4.4" "0c1c6a4ab05172e1" [] (reason := "不同程序的启动与效力另列")

-- 双方选择 · 非平台独占调处
def paragraph_5546 : Clause :=
  clause 5546 "4.4@5546" "dc86c2367a8457aa" [
    express .user .permission .provider [.«选择所列争议途径»] { required := [.«与他人发生平台交易争议»] },
    express .otherUser .permission .user [.«选择所列争议途径»] { required := [.«与他人发生平台交易争议»] }]

-- 协商 · 与他人发生平台交易争议时，双方可自主协商
def paragraph_5602 : Clause :=
  clause 5602 "4.4.(一)" "f43b9fd8b9acb3bf" [
    express .parties .permission .external [.«自主协商»]
      { required := [.«与他人发生平台交易争议»] }] (sources := [5546])

-- 平台调处 · 与他人发生平台交易争议时，双方可申请平台调处
def paragraph_5617 : Clause :=
  clause 5617 "4.4.(二)" "97af2dcc108d5c3d" [
    express .parties .permission .provider [.«申请平台调处»]
      { required := [.«与他人发生平台交易争议»] }] (sources := [5546])

-- 外部调解 · 与他人发生平台交易争议时，双方可请求消协或依法成立的调解组织调解
def paragraph_5637 : Clause :=
  clause 5637 "4.4.(三)" "cd951ab931e697f9" [
    express .parties .permission .external [.«请求消协或依法成立的调解组织调解»]
      { required := [.«与他人发生平台交易争议»] }] (sources := [5546])

-- 投诉 · 与他人发生平台交易争议时，双方可行政投诉
def paragraph_5664 : Clause :=
  clause 5664 "4.4.(四)" "8c76c9954872637e" [
    express .parties .permission .authority [.«行政投诉»]
      { required := [.«与他人发生平台交易争议»] }] (sources := [5546])

-- 仲裁 · 与他人发生平台交易争议且双方达成仲裁协议时，双方可提请仲裁
def paragraph_5678 : Clause :=
  clause 5678 "4.4.(五)" "56237004938788e2" [
    express .parties .permission .external [.«提请仲裁»]
      { required := [.«与他人发生平台交易争议», .«双方达成仲裁协议»] }] (sources := [5546])

-- 诉讼 · 与他人发生平台交易争议时，双方可向人民法院起诉
def paragraph_5710 : Clause :=
  clause 5710 "4.4.(六)" "f5bab95c6a3edffd" [
    express .parties .permission .authority [.«向人民法院起诉»]
      { required := [.«与他人发生平台交易争议»] }] (sources := [5546])

-- 调处中止 · 决定前选外部四途径可中止，协商不在此列
def paragraph_5724 : Clause :=
  clause 5724 "4.4@5724" "9f738239e5f56e34" [
    express .user .effect .provider [.«认可并愿履行依已知事实和规则作出的决定»] { required := [.«依规则使用调处»] },
    express .external .power .user [.«独立调处调整订单或判定争议款项支付»]
      { required := [.«依规则使用调处», .«调处方依事实和规则»] },
    express .user .permission .provider [.«中止平台调处»]
      { required := [.«调处决定前»],
        alternatives := [.«选择外部调解», .«选择行政投诉», .«依约选择仲裁», .«选择法院诉讼»] }] (sources := [5637, 5664, 5678, 5710])
    (needs := ["淘宝平台规则"])

-- 先行履行 · 不服后仍可另寻外部途径
def paragraph_5935 : Clause :=
  clause 5935 "4.4@5935" "81467eae57bb23ed" [
    express .user .permission .provider [.«另选所列外部途径»] { required := [.«对调处决定不满»] },
    express .user .duty .provider [.«先履行调处决定»]
      { required := [.«已作调处决定», .«对调处决定不满»],
        excluded := [.«外部途径已获终局决定»] }] (sources := [5724])

-- 信息交流 · 下文同时规定形式与内容
def paragraph_5997 : Clause :=
  clause 5997 "4.5" "4f61fea468c61ee1" [] (reason := "下文同时规定形式与内容")

-- 公开参与 · 用户可多媒体公开发布并互动
def paragraph_6006 : Clause :=
  clause 6006 "4.5@6006" "21a893cf07b4a0eb" [
    express .user .permission .provider [.«多媒体公开发布并互动»],
    express .user .duty .provider [.«保证所有发布信息合法合约»] { required := [.«公开发布»] }]

-- 贸易限制 · 包含使用平台软件技术的合规边界
def paragraph_6148 : Clause :=
  clause 6148 "4.6" "d3356f1ac248ed7a" [] (reason := "包含使用平台软件技术的合规边界")

-- 贸易承诺 · 处置与免责均要求相应事由
def paragraph_6157 : Clause :=
  clause 6157 "4.6@6157" "c5cbb9545e60985e" [
    express .user .duty .provider [.«遵守适用进出口管制贸易限制和制裁规定»] { required := [.«平台取得商品服务软件或技术»] },
    express .user .ban .provider [.«进行违法境内或跨境交易»]
      { required := [.«平台取得商品服务软件或技术»],
        excluded := [.«取得相关许可»] },
    express .provider .power .user [.«主动关闭相关订单», .«处置账户»] { required := [.«发现违反贸易承诺»] },
    express .provider .disclaimer .user [.«贸易违规处置引起的损失»] { required := [.«因贸易违规处置致损»] }]

-- 费用 · 现阶段定价与引入收费的程序
def paragraph_6357 : Clause :=
  clause 6357 "4.7" "b1962a5b8c4d274e" [] (reason := "现阶段定价与引入收费的程序")

-- 收费选择 · 明示收费项目例外
def paragraph_6364 : Clause :=
  clause 6364 "4.7@6364" "9abbd846b41b827f" [
    express .provider .effect .user [.«目前服务免费»] { excluded := [.«明示收费业务»] },
    express .provider .duty .user [.«依法按第八条合理提前通知», .«保障充分选择»] { required := [.«未来收取合理费用»] }]

-- 限责 · 分列原因和例外
def paragraph_6487 : Clause :=
  clause 6487 "4.8" "87ee0071e3582b65" [] (reason := "分列原因和例外")

-- 基础保障 · 免责限于特定原因导致的履行问题
def paragraph_6496 : Clause :=
  clause 6496 "4.8@6496" "6d18e4218cb1b0a5" [
    express .provider .duty .user [.«履行法定基础保障»],
    express .provider .disclaimer .user [.«相应履约违约责任»]
      { required := [.«出现履行障碍瑕疵延期或变更»],
        alternatives := [.«不可抗力所致», .«公共服务或第三方所致», .«善意管理下系统维护故障或数据安全等所致»] }]

-- 不可抗力 · 出现履行障碍瑕疵延期或变更且天灾罢工战争命令等不可抗力所致时，平台声明免于承担相应履约违约责任
def paragraph_6577 : Clause :=
  clause 6577 "4.8.(一)" "566fa207a7180ee0" [
    express .provider .disclaimer .user [.«相应履约违约责任»]
      { required := [.«出现履行障碍瑕疵延期或变更», .«天灾罢工战争命令等不可抗力所致»] }] (sources := [6496])

-- 外部因素 · 出现履行障碍瑕疵延期或变更，公共供应网络等故障所致或第三人所致时，平台声明免于承担相应履约违约责任
def paragraph_6615 : Clause :=
  clause 6615 "4.8.(二)" "de9641e9908f2622" [
    express .provider .disclaimer .user [.«相应履约违约责任»]
      { required := [.«出现履行障碍瑕疵延期或变更»],
        alternatives := [.«公共供应网络等故障所致», .«第三人所致»] }] (sources := [6496])

-- 维护故障 · 本项单独要求已尽善意管理
def paragraph_6647 : Clause :=
  clause 6647 "4.8.(三)" "07ee379296862fec" [
    express .provider .disclaimer .user [.«相应履约违约责任»]
      { required := [.«出现履行障碍瑕疵延期或变更», .«已尽善意管理»],
        alternatives := [.«常规紧急维护所致», .«系统设备故障所致», .«网络信息数据安全等所致»] }] (sources := [6496])

-- 信息审查 · 涵盖模型生成及匹配结果
def paragraph_6701 : Clause :=
  clause 6701 "4.8@6701" "0fc748a88b4307e8" [
    express .provider .possibility .user [.«用户或模型信息有瑕疵风险»],
    express .provider .effort .user [.«依法建立监控机制尽量保障权益体验»],
    express .provider .effect .user [.«无法逐项审查匹配信息及商品服务质量安全等»],
    express .user .duty .provider [.«对信息商品服务谨慎判断»]]

-- 调处方免责 · 按普通人认知判断用户举证
def paragraph_6944 : Clause :=
  clause 6944 "4.8@6944" "1b03e4b582e5b495" [
    express .external .disclaimer .user [.«调处决定责任»]
      { required := [.«作出调处决定»],
        excluded := [.«调处方故意», .«调处方重大过失»] }]

-- 个人信息 · 转入隐私政策
def paragraph_7050 : Clause :=
  clause 7050 "5.1" "bd0057b2debf2a41" [] (reason := "转入隐私政策")

-- 隐私处理 · 包括可结合识别的信息
def paragraph_7062 : Clause :=
  clause 7062 "5.1@7062" "f57987eca67cc479" [
    express .provider .permission .user [.«依公布政策收集存储使用披露保护个人信息»] { required := [.«使用淘宝平台服务»] },
    express .user .advice .provider [.«完整阅读隐私政策»]] (needs := ["平台隐私权政策"])

-- 非个人信息 · 保证、管理与许可的对象须区分
def paragraph_7230 : Clause :=
  clause 7230 "5.2" "7147184aea66f753" [] (reason := "保证、管理与许可的对象须区分")

-- 权利与管理义务 · 提供或发布信息时，用户应保证相应合法权利、确保行为和信息符合法规强标及协议、管理行为及发布信息
def paragraph_7246 : Clause :=
  clause 7246 "5.2@7246" "8374de35db063c8d" [
    express .user .duty .provider [.«保证相应合法权利», .«确保行为和信息符合法规强标及协议», .«管理行为及发布信息»]
      { required := [.«提供或发布信息»] },
    express .user .duty .provider [.«立即删除违规信息»] { required := [.«信息违反法规及约定»] },
    express .provider .power .user [.«依法依约删除或屏蔽信息», .«限制功能»] { required := [.«未履行信息保证或管理义务»] }]

-- 禁止信息 · 适用于提供与发布两种行为
def paragraph_7422 : Clause :=
  clause 7422 "5.2@7422" "0a962aafb7d2db30" [
    express .user .duty .provider [.«保证提供发布信息不含所列内容»] { required := [.«提供或发布信息»] }]

-- 基本原则 · 用户不得提供发布反对宪法基本原则的信息
def paragraph_7452 : Clause :=
  clause 7452 "5.2.(一)" "857485c7c7aef543" [
    express .user .ban .provider [.«提供发布反对宪法基本原则的信息»]] (sources := [7422])

-- 国家利益 · 用户不得提供发布危害国家安全统一泄密或损害国家利益荣誉的信息
def paragraph_7470 : Clause :=
  clause 7470 "5.2.(二)" "f0b0abd5970d88b0" [
    express .user .ban .provider [.«提供发布危害国家安全统一泄密或损害国家利益荣誉的信息»]] (sources := [7422])

-- 恐怖极端 · 用户不得提供发布宣扬或煽动恐怖与极端活动的信息
def paragraph_7513 : Clause :=
  clause 7513 "5.2.(三)" "3be06244f70472c1" [
    express .user .ban .provider [.«提供发布宣扬或煽动恐怖与极端活动的信息»]] (sources := [7422])

-- 民族团结 · 用户不得提供发布民族仇恨歧视或破坏团结的信息
def paragraph_7547 : Clause :=
  clause 7547 "5.2.(四)" "9585afe24cc3cb3b" [
    express .user .ban .provider [.«提供发布民族仇恨歧视或破坏团结的信息»]] (sources := [7422])

-- 地域与群体 · 用户不得提供发布煽动地域歧视仇恨或人群歧视的信息
def paragraph_7571 : Clause :=
  clause 7571 "5.2.(五)" "9e05e1fb0ea0f756" [
    express .user .ban .provider [.«提供发布煽动地域歧视仇恨或人群歧视的信息»]] (sources := [7422])

-- 宗教政策 · 用户不得提供发布破坏宗教政策宣扬邪教迷信的信息
def paragraph_7593 : Clause :=
  clause 7593 "5.2.(六)" "a1f31b7400a9b5da" [
    express .user .ban .provider [.«提供发布破坏宗教政策宣扬邪教迷信的信息»]] (sources := [7422])

-- 英烈权益 · 用户不得提供发布歪曲否定英烈事迹精神或损害其人格权益的信息
def paragraph_7617 : Clause :=
  clause 7617 "5.2.(七)" "7d29eb75e8cb9746" [
    express .user .ban .provider [.«提供发布歪曲否定英烈事迹精神或损害其人格权益的信息»]] (sources := [7422])

-- 淫秽暴力 · 用户不得提供发布色情赌博暴力恐怖及教唆犯罪的信息
def paragraph_7674 : Clause :=
  clause 7674 "5.2.(八)" "db0bf8a8f1da0bc3" [
    express .user .ban .provider [.«提供发布色情赌博暴力恐怖及教唆犯罪的信息»]] (sources := [7422])

-- 侵害他人 · 用户不得提供发布侮辱诽谤侵害人格或知识产权等权益的信息
def paragraph_7705 : Clause :=
  clause 7705 "5.2.(九)" "f019ec3bab569330" [
    express .user .ban .provider [.«提供发布侮辱诽谤侵害人格或知识产权等权益的信息»]] (sources := [7422])

-- 虚假信息 · 用户不得提供发布编造散布谣言虚假信息扰乱秩序破坏稳定的内容
def paragraph_7744 : Clause :=
  clause 7744 "5.2.(十)" "14e2c61d4865d6ba" [
    express .user .ban .provider [.«提供发布编造散布谣言虚假信息扰乱秩序破坏稳定的内容»]] (sources := [7422])

-- 暴力威胁 · 用户不得提供发布暴力威胁恐吓信息
def paragraph_7782 : Clause :=
  clause 7782 "5.2.(十一)" "5e22d884d7f66bec" [
    express .user .ban .provider [.«提供发布暴力威胁恐吓信息»]] (sources := [7422])

-- 未成年人保护 · 用户不得提供发布可能诱导未成年人不良模仿嗜好或损害其权益健康的信息
def paragraph_7801 : Clause :=
  clause 7801 "5.2.(十二)" "e5320d90b44ab228" [
    express .user .ban .provider [.«提供发布可能诱导未成年人不良模仿嗜好或损害其权益健康的信息»]] (sources := [7422])

-- 偷拍隐私 · 用户不得提供发布侵犯隐私或未经允许偷拍偷录侵权的信息
def paragraph_7869 : Clause :=
  clause 7869 "5.2.(十三)" "35d4b3b63c58d851" [
    express .user .ban .provider [.«提供发布侵犯隐私或未经允许偷拍偷录侵权的信息»]] (sources := [7422])

-- 过度营销 · 用户不得提供发布过度营销与垃圾信息
def paragraph_7909 : Clause :=
  clause 7909 "5.2.(十四)" "eb47c6c5c7508298" [
    express .user .ban .provider [.«提供发布过度营销与垃圾信息»]] (sources := [7422])

-- 评论语言 · 用户不得使用网站常用语言文字以外的语言文字评论
def paragraph_7928 : Clause :=
  clause 7928 "5.2.(十五)" "1b4baf7071b67317" [
    express .user .ban .provider [.«使用网站常用语言文字以外的语言文字评论»]] (sources := [7422])

-- 审核规避 · 用户不得发布无意义信息、刻意组合字符逃避审核
def paragraph_7957 : Clause :=
  clause 7957 "5.2.(十六)" "aaadbcf2a84cc1bc" [
    express .user .ban .provider [.«发布无意义信息», .«刻意组合字符逃避审核»]] (sources := [7422])

-- 标题失实 · 用户不得发布夸张且严重不符的标题内容
def paragraph_7992 : Clause :=
  clause 7992 "5.2.(十七)" "5d4eac165f1381d2" [
    express .user .ban .provider [.«发布夸张且严重不符的标题内容»]] (sources := [7422])

-- 绯闻炒作 · 用户不得提供发布炒作绯闻丑闻劣迹的信息
def paragraph_8015 : Clause :=
  clause 8015 "5.2.(十八)" "7383db24520873bf" [
    express .user .ban .provider [.«提供发布炒作绯闻丑闻劣迹的信息»]] (sources := [7422])

-- 灾难评论 · 用户不得提供发布不当评述灾难事故的信息
def paragraph_8033 : Clause :=
  clause 8033 "5.2.(十九)" "766fc3120b325eca" [
    express .user .ban .provider [.«提供发布不当评述灾难事故的信息»]] (sources := [7422])

-- 低俗炫富 · 用户不得提供发布三俗拜金炫富等不良内容
def paragraph_8056 : Clause :=
  clause 8056 "5.2.(二十)" "0afefa02e5af525f" [
    express .user .ban .provider [.«提供发布三俗拜金炫富等不良内容»]] (sources := [7422])

-- 高危内容 · 用户不得提供发布恐怖血腥高危或损害健康的内容、发布自伤暴力或危险表演、诱导危险违法活动
def paragraph_8088 : Clause :=
  clause 8088 "5.2.(二十一)" "257d52c25deabfc9" [
    express .user .ban .provider [.«提供发布恐怖血腥高危或损害健康的内容», .«发布自伤暴力或危险表演», .«诱导危险违法活动»]] (sources := [7422])

-- 冒名 · 用户不得冒名使用服务或传播信息、恶意用账号致其他用户误认
def paragraph_8222 : Clause :=
  clause 8222 "5.2.(二十二)" "76b412990f97b26a" [
    express .user .ban .provider [.«冒名使用服务或传播信息», .«恶意用账号致其他用户误认»]] (sources := [7422])

-- 恶意程序 · 用户不得提供发布可能影响系统运行或擅取数据的恶意程序代码
def paragraph_8274 : Clause :=
  clause 8274 "5.2.(二十三)" "606be874c1f0ba84" [
    express .user .ban .provider [.«提供发布可能影响系统运行或擅取数据的恶意程序代码»]] (sources := [7422])

-- 禁止兜底 · 用户不得提供发布其他不良网络生态或法规禁止内容
def paragraph_8352 : Clause :=
  clause 8352 "5.2.(二十四)" "8c0a030fcbaf1300" [
    express .user .ban .provider [.«提供发布其他不良网络生态或法规禁止内容»]] (sources := [7422])

-- 信息许可 · 非个人信息的广泛许可不等于权利移转，受许人还包括关联公司和支付宝
def paragraph_8391 : Clause :=
  clause 8391 "5.2@8391" "65fd07985b8da99f" [
    express .user .effect .provider [.«信息权利不因上传发布转移»] { required := [.«非个人信息», .«提供发布或服务中形成»] },
    express .provider .permission .user [.«免费非独占不限地域使用非个人信息», .«存储复制修订编辑发布展示翻译分发», .«制作衍生并纳入其他作品», .«再许可第三方», .«以自身名义取证诉讼»]
      { required := [.«非个人信息», .«提供发布或服务中形成», .«法律允许»],
        excluded := [.«另有说明»] },
    express .group .permission .user [.«免费非独占不限地域使用非个人信息», .«存储复制修订编辑发布展示翻译分发», .«制作衍生并纳入其他作品», .«再许可第三方», .«以自身名义取证诉讼»]
      { required := [.«关联公司或支付宝公司», .«非个人信息», .«提供发布或服务中形成», .«法律允许»],
        excluded := [.«另有说明»] }]

-- 双向传递 · 区分源服务和接收方
def paragraph_8640 : Clause :=
  clause 8640 "5.2@8640" "e004526052467731" [
    express .provider .permission .user [.«向相关提供者传递淘宝注册使用中提供形成的信息», .«向相关提供者获取相应注册使用中提供形成的信息»]
      { required := [.«为方便使用阿里平台支付宝等相关服务»] }]

-- 举报 · 提供公示渠道
def paragraph_8761 : Clause :=
  clause 8761 "5.3" "10f5784bfee7fe33" [] (reason := "提供公示渠道")

-- 举报处理 · 发现违法违规或有害信息等时，用户可通过举报中心电话等方式投诉举报
def paragraph_8771 : Clause :=
  clause 8771 "5.3@8771" "bd065643fab9ddf0" [
    express .user .permission .provider [.«通过举报中心电话等方式投诉举报»] { required := [.«发现违法违规或有害信息等»] },
    express .provider .duty .user [.«依法及时处理»] { required := [.«收到投诉举报»] }]

-- 违约认定 · 下列为可独立成立的事由
def paragraph_8910 : Clause :=
  clause 8910 "6.1" "7c4a6e464e057332" [] (reason := "下列为可独立成立的事由")

-- 替代条件 · 服务使用中违法或违反主协议或违反补充协议时，用户对应的效果为视为违约
def paragraph_8919 : Clause :=
  clause 8919 "6.1@8919" "0214cfee5ea77f8e" [
    express .user .effect .provider [.«视为违约»] { alternatives := [.«服务使用中违法», .«违反主协议», .«违反补充协议»] }]

-- 使用违法 · 服务使用中违法时，用户对应的效果为视为违约
def paragraph_8936 : Clause :=
  clause 8936 "6.1.(一)" "1295fa411bbe89f4" [
    express .user .effect .provider [.«视为违约»] { required := [.«服务使用中违法»] }] (sources := [8919])

-- 协议违反 · 违反主协议或违反补充协议时，用户对应的效果为视为违约
def paragraph_8961 : Clause :=
  clause 8961 "6.1.(二)" "dc125a0a5f78d184" [
    express .user .effect .provider [.«视为违约»]
      { alternatives := [.«违反主协议», .«违反补充协议»] }] (sources := [1617, 8919])

-- 数据异常 · 平台可作比较，异常本身未自动等同违约。“否则”分别按任一项欠缺或两项均欠缺读，群体比对规则仍须另查
def paragraph_8993 : Clause :=
  clause 8993 "6.1@8993" "f00a8e52cb4afe9f" [
    express .provider .power .user [.«依规则约定认定程序标准», .«比对用户与群体数据认定违约»],
    express .user .duty .provider [.«充分举证», .«合理解释»] { required := [.«用户数据异常»] },
    express .user .effect .provider [.«被认定违约»]
      { required := [.«用户数据异常»],
        excluded := [.«充分举证»] } (reading := .eitherResponseMissing),
    express .user .effect .provider [.«被认定违约»]
      { required := [.«用户数据异常»],
        excluded := [.«合理解释»] } (reading := .eitherResponseMissing),
    express .user .effect .provider [.«被认定违约»]
      { required := [.«用户数据异常»],
        excluded := [.«充分举证», .«合理解释»] } (reading := .bothResponsesMissing)]
    (needs := ["淘宝平台规则"])

-- 违约处理 · 下文区分信息、行为、资金和公示
def paragraph_9121 : Clause :=
  clause 9121 "6.2" "9c722e69fa237904" [] (reason := "下文区分信息、行为、资金和公示")

-- 违规信息 · 平台提供发布的信息构成违约时，平台有权依规则立即删除或屏蔽相关信息
def paragraph_9132 : Clause :=
  clause 9132 "6.2@9132" "fb79cd4f01619559" [
    express .provider .power .user [.«依规则立即删除或屏蔽相关信息»]
      { required := [.«平台提供发布的信息构成违约»] }]
    (needs := ["信息处置规则"])

-- 行为处置 · 站外行为须对平台和用户有影响，根本违约另有后果
def paragraph_9186 : Clause :=
  clause 9186 "6.2@9186" "4b1d9380280b653d" [
    express .provider .power .user [.«扣分», .«中止部分或全部服务», .«划扣违约金»]
      { required := [.«行为构成违约»],
        alternatives := [.«平台内实施», .«站外影响平台及用户»] },
    express .provider .power .user [.«查封账户», .«终止提供服务»]
      { required := [.«构成根本违约»] }]
    (needs := ["行为处置规则"])

-- 支付措施 · 风险路径与违约并特定行为路径分开
def paragraph_9315 : Clause :=
  clause 9315 "6.2@9315" "cda08fabc83a6cdc" [
    express .provider .duty .external [.«按风险程度指示取消收款止付等»]
      { required := [.«发生违约»],
        alternatives := [.«欺诈», .«售假», .«盗用账号等特定情形»] },
    express .provider .duty .external [.«按风险程度指示取消收款止付等»]
      { alternatives := [.«危及他人交易安全风险», .«危及他人账户安全风险»] }]

-- 结果公示 · 已采取违约措施时，平台有权公示违约处理措施
def paragraph_9417 : Clause :=
  clause 9417 "6.2@9417" "744407c7e8af81bb" [
    express .provider .power .user [.«公示违约处理措施»] { required := [.«已采取违约措施»] },
    express .provider .power .user [.«公示其他违法信息»] { required := [.«行政或司法机关生效文书确认违法»] }]

-- 赔偿责任 · 受偿与追偿主体包括列举关联方
def paragraph_9482 : Clause :=
  clause 9482 "6.3" "e196cd3c0a5f3d8b" [] (reason := "受偿与追偿主体包括列举关联方")

-- 损失范围 · 自身行为使平台关联公司或支付宝受损时，用户承担的责任为赔偿全部直接商誉和间接损失
def paragraph_9491 : Clause :=
  clause 9491 "6.3@9491" "d80841d67ad20bf1" [
    express .user .liability .provider [.«赔偿全部直接商誉和间接损失»] { required := [.«自身行为使平台关联公司或支付宝受损»] }]

-- 追偿时点 · 因用户行为受第三人主张且已对第三人承担给付等义务时，平台可请求追偿全部损失
def paragraph_9593 : Clause :=
  clause 9593 "6.3@9593" "9450365c6c62cc4d" [
    express .provider .claim .user [.«追偿全部损失»] { required := [.«因用户行为受第三人主张», .«已对第三人承担给付等义务»] },
    express .group .claim .user [.«追偿全部损失»]
      { required := [.«关联公司或支付宝公司», .«因用户行为受第三人主张», .«已对第三人承担给付等义务»] }]

-- 划扣与垫付 · 保留公益保护是独立事由或前两项共同目的两种读法
def paragraph_9668 : Clause :=
  clause 9668 "6.3@9668" "95dce687d2015404" [
    express .provider .power .user [.«指示支付宝划扣相应款项»]
      { alternatives := [.«用户行为致第三方损失», .«怠于履行调处决定», .«为保护社会公共利益»] } (reading := .independentGrounds),
    express .provider .power .user [.«指示支付宝划扣相应款项»]
      { required := [.«为保护社会公共利益»],
        alternatives := [.«用户行为致第三方损失», .«怠于履行调处决定»] } (reading := .publicInterestRequired),
    express .group .power .user [.«指示支付宝划扣相应款项»]
      { required := [.«属相应关联公司»],
        alternatives := [.«用户行为致第三方损失», .«怠于履行调处决定», .«为保护社会公共利益»] } (reading := .independentGrounds),
    express .group .power .user [.«指示支付宝划扣相应款项»]
      { required := [.«属相应关联公司», .«为保护社会公共利益»],
        alternatives := [.«用户行为致第三方损失», .«怠于履行调处决定»] } (reading := .publicInterestRequired),
    express .provider .permission .user [.«代付相应款项»] { required := [.«符合本项支付条件», .«余额或保证金不足»] },
    express .user .duty .provider [.«返还垫款并赔偿平台全部损失»] { required := [.«平台已垫付»] }]

-- 跨协议抵减 · 先有赔偿及支付不足，抵减不消灭追偿可能
def paragraph_9816 : Clause :=
  clause 9816 "6.3@9816" "febff1079629eb48" [
    express .provider .power .user [.«指示支付宝划扣赔偿款»] { required := [.«应支付所述赔偿»] },
    express .provider .power .user [.«抵减本方或关联方其他协议权益», .«继续追偿»]
      { required := [.«应支付所述赔偿», .«支付宝款项不足»] },
    express .group .power .user [.«抵减其他协议权益», .«继续追偿»]
      { required := [.«属相应关联公司», .«应支付所述赔偿», .«支付宝款项不足»] }]
    (needs := ["其他协议"])

-- 特别约定 · 补充商业贿赂与关联后果
def paragraph_9920 : Clause :=
  clause 9920 "6.4" "064d12f53329b013" [] (reason := "补充商业贿赂与关联后果")

-- 商业贿赂 · 向平台或关联方雇员顾问等提供明显超出正常洽谈利益时，平台有权认定商业贿赂、立即终止全部合作、依经济及商誉损失计收违约金或赔偿金
def paragraph_9929 : Clause :=
  clause 9929 "6.4@9929" "c7d518fc734f427f" [
    express .provider .power .user [.«认定商业贿赂», .«立即终止全部合作», .«依经济及商誉损失计收违约金或赔偿金»]
      { required := [.«向平台或关联方雇员顾问等提供明显超出正常洽谈利益»] }]

-- 向外关联 · 严重违约致终止且有秩序和消费者保护目的
def paragraph_10079 : Clause :=
  clause 10079 "6.4@10079" "80c66188723010ed" [
    express .provider .power .user [.«中止或终止其他协议合作»]
      { required := [.«因严重违约淘宝已终止本协议», .«保护平台秩序和消费者权益»] },
    express .group .power .user [.«中止或终止其他协议合作»]
      { required := [.«属相应关联公司», .«因严重违约淘宝已终止本协议», .«保护平台秩序和消费者权益»] },
    express .provider .duty .user [.«依第八条通知»] { required := [.«已采取关联处理»] }] (needs := ["其他合作协议"])

-- 向内关联 · 不能仅因其他产品违约推得此处终止
def paragraph_10179 : Clause :=
  clause 10179 "6.4@10179" "7741051c7a882abd" [
    express .provider .power .user [.«中止或终止本协议»]
      { required := [.«相关协议明确关联约定», .«收到指令», .«维护平台秩序»] },
    express .provider .duty .user [.«依第八条通知»]
      { required := [.«依外部指令进行关联处理»] }]
    (needs := ["与淘宝及关联公司支付宝等所签协议"])

-- 修改及通知 · 法规变化或维护秩序及消费者权益需要时，平台有权不时修改主协议或补充协议
def paragraph_10298 : Clause :=
  clause 10298 "@10298" "59e9a6a214fbc6be" [
    express .provider .power .user [.«不时修改主协议或补充协议»] { alternatives := [.«法规变化», .«维护秩序及消费者权益需要»] },
    express .provider .duty .user [.«依法按第八条通知»] { required := [.«已变更协议»] }]

-- 反馈意见 · 生效前可提出意见，是否采纳保留裁量
def paragraph_10388 : Clause :=
  clause 10388 "@10388" "7918536cd059d8d5" [
    express .user .permission .provider [.«向淘宝反馈意见»] { required := [.«不同意变更», .«变更生效前»] },
    express .provider .power .user [.«酌情调整变更»] { required := [.«已采纳反馈»] }]

-- 生效后行为 · 明示异议与后续继续使用可能并存，保留两条效果
def paragraph_10445 : Clause :=
  clause 10445 "@10445" "ca17f93fdb7ed0dd" [
    express .user .duty .provider [.«停止使用淘宝平台»] { required := [.«变更已生效», .«仍不同意变更»] },
    express .user .effect .provider [.«变更对本人不生效»] { required := [.«变更已生效», .«仍不同意变更»] },
    express .user .effect .provider [.«视为同意变更»] { required := [.«变更已生效», .«继续使用»] }]

-- 有效联系 · 送达前提与商业退订
def paragraph_10544 : Clause :=
  clause 10544 "8.1" "ef3ed30e2c9ead01" [] (reason := "送达前提与商业退订")

-- 联系更新 · 注册并接受服务时，用户应提供真实有效联系方式
def paragraph_10555 : Clause :=
  clause 10555 "8.1@10555" "30113bc565a3b90d" [
    express .user .duty .provider [.«提供真实有效联系方式»] { required := [.«注册并接受服务»] },
    express .user .duty .provider [.«及时更新联系方式»] { required := [.«联系方式变化»] },
    express .user .duty .provider [.«保持可联系»]]

-- 账号通知 · 登录接收站内消息的子账号也计入
def paragraph_10657 : Clause :=
  clause 10657 "8.1@10657" "aab39e7286926880" [
    express .provider .effect .user [.«会员及子账号是有效联系方式»] { required := [.«生成接收消息账号»] }]

-- 送达选路 · 发出通知时，平台应向一个或多个所列联系方式送达
def paragraph_10724 : Clause :=
  clause 10724 "8.1@10724" "7e8da6e6c26053d0" [
    express .provider .duty .user [.«向一个或多个所列联系方式送达»] { required := [.«发出通知»] },
    express .user .duty .provider [.«及时关注通知»]]

-- 商业信息 · 用户可以注册手机邮箱获取促销广告
def paragraph_10795 : Clause :=
  clause 10795 "8.1@10795" "4edd9e8258a451d8" [
    express .user .permission .provider [.«以注册手机邮箱获取促销广告»],
    express .user .permission .provider [.«使用退订功能»] { required := [.«不愿接收商业信息»] }]

-- 送达时间 · 区分平台通知和法律文书
def paragraph_10878 : Clause :=
  clause 10878 "8.2" "de7c03058bc61008" [] (reason := "区分平台通知和法律文书")

-- 平台拟制送达 · 发送成功与实际读到分开，纸质采用自然日
def paragraph_10888 : Clause :=
  clause 10888 "8.2@10888" "f9ecdeba7c1146d4" [
    express .provider .effect .user [.«视为平台通知送达»] { required := [.«依约电子书面通知», .«发送成功»] },
    express .provider .effect .user [.«视为平台通知送达»]
      { required := [.«按提供地址交邮», .«交邮后满五个自然日»] }] (sources := [10657])

-- 法律文书 · 交易纠纷的合同送达约定，未裁判程序效力
def paragraph_11043 : Clause :=
  clause 11043 "8.2@11043" "844aba69cc863d42" [
    express .authority .permission .user [.«按登记更新联系方式电子送达或邮寄»] { required := [.«平台交易纠纷»] },
    express .user .effect .provider [.«指定注册更新联系方式和旺旺号及法定或提供的有效地址»] { required := [.«平台交易纠纷»] },
    express .authority .effect .user [.«按约发出视为送达»] { required := [.«平台交易纠纷», .«向指定联系方式发出法律文书»] }]

-- 多路送达 · 平台交易纠纷时，有权机关可采用一种或多种约定方式
def paragraph_11266 : Clause :=
  clause 11266 "8.2@11266" "5076e1ccded5e1fd" [
    express .authority .permission .user [.«采用一种或多种约定方式»] { required := [.«平台交易纠纷»] },
    express .authority .effect .user [.«多路取最早送达时间»]
      { required := [.«平台交易纠纷», .«已采用多路送达»] }] (sources := [11043])

-- 司法阶段 · 含审理、执行与督促等程序
def paragraph_11335 : Clause :=
  clause 11335 "8.2@11335" "14f847e72dd85150" [
    express .user .effect .provider [.«送达约定适用于各司法阶段»]
      { required := [.«平台交易纠纷»] }] (sources := [11043])

-- 实时更新 · 用户应保证法律文书联系方式准确有效实时更新
def paragraph_11391 : Clause :=
  clause 11391 "8.2@11391" "d5e27841a65b6a86" [
    express .user .duty .provider [.«保证法律文书联系方式准确有效实时更新»],
    express .user .liability .provider [.«承担法律文书迟延或无法送达的相应后果»]
      { required := [.«未能及时或有效送达»],
        alternatives := [.«因联系方式不确切», .«因未及时告知变更»] }] (sources := [11043])

-- 终止事由 · 分用户和平台两方
def paragraph_11492 : Clause :=
  clause 11492 "9.1" "7e7aa550cec2c87b" [] (reason := "分用户和平台两方")

-- 用户退出 · 引出三条可选路径
def paragraph_11502 : Clause :=
  clause 11502 "9.1@11502" "34b7dc9bfc9fb2aa" [] (reason := "引出三条可选路径")

-- 自助注销 · 满足公示注销条件且自助注销账户时，用户有权终止协议
def paragraph_11529 : Clause :=
  clause 11529 "9.1.(一)" "a343e9aec4c87080" [
    express .user .power .provider [.«终止协议»]
      { required := [.«满足公示注销条件», .«自助注销账户»] }] (sources := [11502])
    (needs := ["淘宝平台公示注销条件"])

-- 变更前退出 · 须同时停用和明确拒绝
def paragraph_11609 : Clause :=
  clause 11609 "9.1.(二)" "5c25137500f93e10" [
    express .user .power .provider [.«终止协议»]
      { required := [.«变更生效前», .«停止使用», .«明示拒绝变更»] }] (sources := [11502])

-- 明示停用 · 明示不愿继续使用且符合平台终止条件时，用户有权终止协议
def paragraph_11638 : Clause :=
  clause 11638 "9.1.(三)" "80d8710f472a9ca9" [
    express .user .power .provider [.«终止协议»]
      { required := [.«明示不愿继续使用», .«符合平台终止条件»] }] (sources := [11502])
    (needs := ["平台终止条件"])

-- 平台终止 · 后列情形可按第八条通知终止
def paragraph_11671 : Clause :=
  clause 11671 "9.1@11671" "ea457ac9a6c1f4d4" [] (reason := "后列情形可按第八条通知终止")

-- 违约条款 · 用户违约且依违约条款终止时，平台有权通知终止协议
def paragraph_11714 : Clause :=
  clause 11714 "9.1.(一)@11714" "fa3c13715fe22d74" [
    express .provider .power .user [.«通知终止协议»]
      { required := [.«用户违约», .«依违约条款终止»] }] (sources := [11671])

-- 严重行为 · 因盗号违禁欺诈售假扰序或不当牟利等被依规则查封时，平台有权通知终止协议
def paragraph_11742 : Clause :=
  clause 11742 "9.1.(二)@11742" "20aeac2c2a1cd89b" [
    express .provider .power .user [.«通知终止协议»]
      { required := [.«因盗号违禁欺诈售假扰序或不当牟利等被依规则查封»] }] (sources := [11671])
    (needs := ["淘宝平台规则"])

-- 反复违规 · 其他多次违规且情节严重且因此依规则查封时，平台有权通知终止协议
def paragraph_11812 : Clause :=
  clause 11812 "9.1.(三)@11812" "a2c81d44b8226365" [
    express .provider .power .user [.«通知终止协议»]
      { required := [.«其他多次违规», .«情节严重», .«因此依规则查封»] }] (sources := [11671])
    (needs := ["淘宝平台规则"])

-- 账户回收 · 账户实际被回收后另有通知终止权
def paragraph_11866 : Clause :=
  clause 11866 "9.1.(四)" "88d4e3a297599ee6" [
    express .provider .power .user [.«通知终止协议»]
      { required := [.«依协议实际回收账户»] }] (sources := [2671, 11671])

-- 跨站行为 · 支付宝或阿里平台内，欺诈或发布或销售假冒伪劣侵权商品或侵害他人合法权益或其他严重违法违约时，平台有权通知终止协议
def paragraph_11886 : Clause :=
  clause 11886 "9.1.(五)" "457503f4f643c8cb" [
    express .provider .power .user [.«通知终止协议»]
      { required := [.«支付宝或阿里平台内»],
        alternatives := [.«欺诈», .«发布或销售假冒伪劣侵权商品», .«侵害他人合法权益», .«其他严重违法违约»] }] (sources := [988, 11671])

-- 其他事由 · 其他应当终止服务的情况时，平台有权通知终止协议
def paragraph_11940 : Clause :=
  clause 11940 "9.1.(六)" "d67c329090096da0" [
    express .provider .power .user [.«通知终止协议»]
      { required := [.«其他应当终止服务的情况»] }] (sources := [11671])

-- 终止后果 · 信息、追责与订单分别处理
def paragraph_11956 : Clause :=
  clause 11956 "9.2" "193b68c667bb0e16" [] (reason := "信息、追责与订单分别处理")

-- 信息披露 · 无义务不推出禁止披露
def paragraph_11969 : Clause :=
  clause 11969 "9.2@11969" "59d204e3f79d3a3c" [
    express .provider .noDuty .user [.«向用户或其指定方披露账户信息»]
      { required := [.«协议终止»],
        excluded := [.«法律另有明确规定»] }]

-- 权利存续 · 引出保留信息和追究违约两项
def paragraph_12022 : Clause :=
  clause 12022 "9.2@12022" "f8053edfa07bbc1c" [] (reason := "引出保留信息和追究违约两项")

-- 信息留存 · 协议终止且信息留存平台时，平台可继续保存第五条信息
def paragraph_12046 : Clause :=
  clause 12046 "9.2.(一)" "28a9a4e81a3b9f6d" [
    express .provider .permission .user [.«继续保存第五条信息»]
      { required := [.«协议终止», .«信息留存平台»] }] (sources := [12022])

-- 过往违约 · 协议终止且存在过往违约时，平台有权继续追究违约责任
def paragraph_12077 : Clause :=
  clause 12077 "9.2.(二)" "a0e676c2b076015f" [
    express .provider .power .user [.«继续追究违约责任»]
      { required := [.«协议终止», .«存在过往违约»] }] (sources := [12022])

-- 交易延续 · 协议终止仍须考虑相对方意愿
def paragraph_12110 : Clause :=
  clause 12110 "9.2@12110" "dd400a8d35451cd4" [
    express .provider .power .user [.«通知交易相对方», .«依相对方意愿决定是否关闭订单»]
      { required := [.«协议终止», .«存续期间订单»] },
    express .user .duty .otherUser [.«继续履行协议及订单»]
      { required := [.«协议终止», .«存续期间订单», .«相对方要求继续履行»] },
    express .user .liability .provider [.«承担由此损失或额外费用»]
      { required := [.«协议终止», .«存续期间订单», .«相对方要求继续履行»] }]

-- 适用法 · 双方对应的效果为适用中国大陆法律
def paragraph_12252 : Clause :=
  clause 12252 "@12252" "17395d6a4e677217" [
    express .parties .effect .provider [.«适用中国大陆法律»],
    express .parties .effect .provider [.«参照商业或行业惯例»] { excluded := [.«法律有相关规定»] }]

-- 管辖 · 与平台服务有关争议时，双方对应的效果为双方协商
def paragraph_12329 : Clause :=
  clause 12329 "@12329" "34ad1213ca44837b" [
    express .parties .effect .provider [.«双方协商»] { required := [.«与平台服务有关争议»] },
    express .parties .permission .authority [.«向被告所在地有管辖权法院起诉»]
      { required := [.«与平台服务有关争议», .«协商不成»] }]

-- 可分性 · 条款废止或条款无效或条款不可执行时，双方对应的效果为条款可分且其余效力执行力保留
def paragraph_12403 : Clause :=
  clause 12403 "@12403" "e8443ffdbb5828d3" [
    express .parties .effect .provider [.«条款可分且其余效力执行力保留»]
      { alternatives := [.«条款废止», .«条款无效», .«条款不可执行»] }]

-- 境外业务 · 识别有两类例外且以实际认定为准，境外含港澳台
def paragraph_12460 : Clause :=
  clause 12460 "@12460" "195d93d01944336a" [
    express .provider .priority .user [.«境外版取代大陆版»]
      { required := [.«已认定境外用户»] }
      (takesPriority := ["境外版淘宝协议@ATC"]),
    express .provider .effect .user [.«由境外主体独立提供服务»] { required := [.«已认定境外用户»] },
    express .provider .possibility .user [.«无法正常使用»]
      { required := [.«境外用户»],
        excluded := [.«同意境外版»] },
    express .provider .power .user [.«按所列线索识别为境外用户»]
      { excluded := [.«实名境内», .«绑定境内手机号且未认证境外身份»],
        alternatives := [.«实名境外», .«境外手机号注册», .«境外以邮箱或第三方号注册», .«其他合理推断»] }]
    (needs := ["境外版淘宝协议@ATC"])

def agreement : Agreement where
  version := "taobao-cn-a381792eb5d0cab2"
  operator := "浙江淘宝网络有限公司、浙江天猫网络有限公司、杭州淘美航空服务有限公司、浙江阿里巴巴闲鱼网络科技有限公司等，按实际服务与受影响行为识别"
  clauses := [
    paragraph_0, paragraph_9, paragraph_35, paragraph_40,
    paragraph_95, paragraph_145, paragraph_219, paragraph_351,
    paragraph_481, paragraph_625, paragraph_719, paragraph_785,
    paragraph_871, paragraph_898, paragraph_923, paragraph_948,
    paragraph_988, paragraph_1173, paragraph_1203, paragraph_1286,
    paragraph_1295, paragraph_1341, paragraph_1608, paragraph_1617,
    paragraph_1772, paragraph_1781, paragraph_1886, paragraph_2008,
    paragraph_2017, paragraph_2078, paragraph_2200, paragraph_2273,
    paragraph_2442, paragraph_2597, paragraph_2671, paragraph_2732,
    paragraph_2752, paragraph_2773, paragraph_2789, paragraph_2800,
    paragraph_2811, paragraph_2921, paragraph_3021, paragraph_3032,
    paragraph_3137, paragraph_3296, paragraph_3307, paragraph_3404,
    paragraph_3469, paragraph_3542, paragraph_3709, paragraph_3800,
    paragraph_3818, paragraph_3920, paragraph_3938, paragraph_4290,
    paragraph_4585, paragraph_4691, paragraph_4791, paragraph_4899,
    paragraph_5115, paragraph_5126, paragraph_5276, paragraph_5338,
    paragraph_5448, paragraph_5535, paragraph_5546, paragraph_5602,
    paragraph_5617, paragraph_5637, paragraph_5664, paragraph_5678,
    paragraph_5710, paragraph_5724, paragraph_5935, paragraph_5997,
    paragraph_6006, paragraph_6148, paragraph_6157, paragraph_6357,
    paragraph_6364, paragraph_6487, paragraph_6496, paragraph_6577,
    paragraph_6615, paragraph_6647, paragraph_6701, paragraph_6944,
    paragraph_7050, paragraph_7062, paragraph_7230, paragraph_7246,
    paragraph_7422, paragraph_7452, paragraph_7470, paragraph_7513,
    paragraph_7547, paragraph_7571, paragraph_7593, paragraph_7617,
    paragraph_7674, paragraph_7705, paragraph_7744, paragraph_7782,
    paragraph_7801, paragraph_7869, paragraph_7909, paragraph_7928,
    paragraph_7957, paragraph_7992, paragraph_8015, paragraph_8033,
    paragraph_8056, paragraph_8088, paragraph_8222, paragraph_8274,
    paragraph_8352, paragraph_8391, paragraph_8640, paragraph_8761,
    paragraph_8771, paragraph_8910, paragraph_8919, paragraph_8936,
    paragraph_8961, paragraph_8993, paragraph_9121, paragraph_9132,
    paragraph_9186, paragraph_9315, paragraph_9417, paragraph_9482,
    paragraph_9491, paragraph_9593, paragraph_9668, paragraph_9816,
    paragraph_9920, paragraph_9929, paragraph_10079, paragraph_10179,
    paragraph_10298, paragraph_10388, paragraph_10445, paragraph_10544,
    paragraph_10555, paragraph_10657, paragraph_10724, paragraph_10795,
    paragraph_10878, paragraph_10888, paragraph_11043, paragraph_11266,
    paragraph_11335, paragraph_11391, paragraph_11492, paragraph_11502,
    paragraph_11529, paragraph_11609, paragraph_11638, paragraph_11671,
    paragraph_11714, paragraph_11742, paragraph_11812, paragraph_11866,
    paragraph_11886, paragraph_11940, paragraph_11956, paragraph_11969,
    paragraph_12022, paragraph_12046, paragraph_12077, paragraph_12110,
    paragraph_12252, paragraph_12329, paragraph_12403, paragraph_12460]

end Lean4Terms.Corporations.Alibaba.Taobao.CN.ServiceAgreement.Effective20250902Ha381792e
