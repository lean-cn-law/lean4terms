import Lean4Terms.Domains.Terms.Agreement

namespace Lean4Terms.Corporations.Alibaba.Ali1688.CN.Services.Updated20261212H583f9e7e

open Lean4Terms.Agreements

-- 引言 · 进入1688的欢迎提示
def paragraph_47 : Clause :=
  clause 47 "@47" "219c141cc05929de" [] (reason := "进入1688的欢迎提示")

-- 境内签约 · 排除香港、澳门、台湾，覆盖网站客户端及新形态
def paragraph_58 : Clause :=
  clause 58 "@58" "028ad48f8d439a7e" [
    express .parties .effect .provider [.«适用境内服务条款», .«与杭州阿里巴巴广告公司签约»] { required := [.«用户来自大陆»] }]

-- 境外分流 · 不用本协议推断境外用户交易权利
def paragraph_251 : Clause :=
  clause 251 "@251" "f76e9e2e8e18dd1b" [
    express .provider .effect .user [.«由新加坡主体独立提供服务»] { required := [.«用户来自大陆以外»] },
    express .provider .priority .user [.«境外使用条款取代本协议»]
      { required := [.«用户来自大陆以外»] }
      (takesPriority := ["境外1688使用条款"]),
    express .user .duty .provider [.«阅读境外条款»] { required := [.«用户来自大陆以外»] },
    express .user .effect .provider [.«视为同意境外条款»]
      { required := [.«用户来自大陆以外», .«完成注册»] }]
    (needs := ["境外1688使用条款"])

-- 旧称 · 修订版发布时，平台对应的效果为旧称指向修订版
def paragraph_485 : Clause :=
  clause 485 "@485" "6475a4360a517af1" [
    express .provider .effect .user [.«旧称指向修订版»] { required := [.«修订版发布»] }]

-- 效力 · 已发布或以后发布且合理通知时，平台对应的效果为规则并入与正文同效
def paragraph_548 : Clause :=
  clause 548 "1.1" "9cd009649d82c8fd" [
    express .provider .effect .user [.«规则并入与正文同效»]
      { alternatives := [.«已发布», .«以后发布且合理通知»] }]
    (needs := ["1688平台规则"])

-- 审慎阅读 · 点击同意前时，用户应审慎理解全文重点读免责法律争议条款
def paragraph_626 : Clause :=
  clause 626 "1.2" "5b0d7fd5f98fb6b4" [
    express .user .duty .provider [.«审慎理解全文重点读免责法律争议条款»] { required := [.«点击同意前»] },
    express .provider .duty .user [.«粗体下划线标识免责限责»],
    express .user .permission .provider [.«咨询客服»] { required := [.«有疑问»] }]

-- 接受 · 使用也可能构成接受
def paragraph_783 : Clause :=
  clause 783 "1.3" "bd9d2b6cf5193a89" [
    express .user .effect .provider [.«视为接受条款»] { required := [.«按提示填写», .«已阅读并同意», .«完成全部注册程序»] },
    express .user .effect .provider [.«视为接受条款»] { required := [.«进入平台并使用服务»] },
    express .user .duty .provider [.«立即停止注册与使用»] { required := [.«不同意任一条款»] }]

-- 平台定位 · 平台对应的效果为线上发布交易平台面向企业间贸易
def paragraph_918 : Clause :=
  clause 918 "2.1" "970038641b7b2c31" [
    express .provider .effect .user [.«线上发布交易平台面向企业间贸易»]]

-- 经营者 · 平台对应的效果为经营者为杭州阿里巴巴广告公司
def paragraph_999 : Clause :=
  clause 999 "2.2" "ad818997462c06b1" [
    express .provider .effect .user [.«经营者为杭州阿里巴巴广告公司»]]

-- 服务范围 · 平台对应的效果为服务涵盖网站客户端及未来网络形态
def paragraph_1037 : Clause :=
  clause 1037 "2.3" "bd8a8310082e4a5b" [
    express .provider .effect .user [.«服务涵盖网站客户端及未来网络形态»]]

-- 规则 · 平台对应的效果为包括规则频道及论坛帮助中心等前后发布的规则说明公告
def paragraph_1118 : Clause :=
  clause 1118 "2.4" "7fe567cf666c0708" [
    express .provider .effect .user [.«包括规则频道及论坛帮助中心等前后发布的规则说明公告»]]

-- 阿里平台 · 另列一淘、聚划算、阿里妈妈、阿里旅行、国际站和速卖通等
def paragraph_1226 : Clause :=
  clause 1226 "2.5" "c111085a29648a9f" [
    express .provider .effect .user [.«覆盖1688淘宝网天猫等列明网站客户端»]]

-- 支付宝 · 保留该版本原主体称呼
def paragraph_1415 : Clause :=
  clause 1415 "2.6" "c4658ae5c42904a0" [
    express .provider .effect .user [.«支付宝指支付宝中国网络技术公司»]]

-- 关联方 · 平台对应的效果为其他阿里平台经营者列作关联公司
def paragraph_1455 : Clause :=
  clause 1455 "2.7" "d7481bd7e03d4a41" [
    express .provider .effect .user [.«其他阿里平台经营者列作关联公司»]] (needs := ["最新上市公司年报"])

-- 签约效力 · 双方对应的效果为协议对用户和经营者均有效
def paragraph_1580 : Clause :=
  clause 1580 "@1580" "9d5534fc37fede99" [
    express .parties .effect .provider [.«协议对用户和经营者均有效»]]

-- 补充文件 · 平台对应的效果为法律声明隐私政策与规则同等有效不可分割
def paragraph_1624 : Clause :=
  clause 1624 "@1624" "7a0501b5d22efb49" [
    express .provider .effect .user [.«法律声明隐私政策与规则同等有效不可分割»],
    express .user .effect .provider [.«同意补充协议»]
      { required := [.«使用1688服务»] }]
    (needs := ["法律声明", "1688隐私政策", "1688平台规则"])

-- 能力与代表 · 代表他人注册时另须具备使主体受约束的授权
def paragraph_1794 : Clause :=
  clause 1794 "4.1.1" "eb2ba2fd2744908c" [
    express .user .duty .provider [.«具有相应行为能力»] { alternatives := [.«完成注册», .«实际以允许方式使用»] },
    express .user .liability .provider [.«承担相应法定后果»] { excluded := [.«具备相应行为能力»] },
    express .guardian .liability .provider [.«承担相应法定后果»] { excluded := [.«具备相应行为能力»] },
    express .provider .power .user [.«终止服务并注销账户»] { excluded := [.«具备相应行为能力»] },
    express .user .duty .provider [.«保证有权约束被代表主体»] { required := [.«代表公司或其他法律主体注册»] }]

-- 贸易资格 · 用户应保证不属制裁及其他限制对象
def paragraph_1992 : Clause :=
  clause 1992 "4.1.2" "773c73ca36d1e3ea" [
    express .user .duty .provider [.«保证不属制裁及其他限制对象»],
    express .provider .possibility .user [.«不能正常注册或使用»] { required := [.«受贸易制裁等限制»] }]

-- 开通 · 按页填写同意并注册完成或按页填写同意并激活完成或实际以允许方式使用时，用户对应的效果为受本协议约束
def paragraph_2072 : Clause :=
  clause 2072 "4.2.1" "1a91f6015de42612" [
    express .user .effect .provider [.«受本协议约束»]
      { alternatives := [.«按页填写同意并注册完成», .«按页填写同意并激活完成», .«实际以允许方式使用»] },
    express .user .permission .provider [.«使用确认邮箱手机或其他认可方式登录»]]

-- 登录名开通 · 登录名取得与默认立即开通分别判断，旧注册保留例外
def paragraph_2231 : Clause :=
  clause 2231 "4.2.2" "e8fac78600dc862f" [
    express .user .permission .provider [.«取得支付宝登录名»] { required := [.«在1688注册成功»] },
    express .user .effect .provider [.«登录功能不默认立即开通»]
      { required := [.«在1688注册成功»],
        alternatives := [.«早于2013年3月18日注册», .«邮箱或手机号已在其他阿里平台注册使用»] },
    express .user .permission .provider [.«无需另设账户直登支付宝及支持平台»] { required := [.«支付宝登录名功能已开通»] }]

-- 账户安全 · 用户不得让他人使用本人账号
def paragraph_2421 : Clause :=
  clause 2421 "4.2.3" "07cd7417497c2034" [
    express .user .ban .provider [.«让他人使用本人账号»],
    express .user .effect .provider [.«第三方使用或取信息授权无效»]
      { required := [.«直接或间接授权»],
        excluded := [.«平台同意»] },
    express .provider .power .user [.«拒绝相应服务», .«终止协议»] { required := [.«判断账户使用可能危及账户或平台信息安全»] }]

-- 账户转让 · 依据与流程都要核对
def paragraph_2585 : Clause :=
  clause 2585 "@2585" "67c64321d16ae85c" [
    express .user .permission .provider [.«转让账户»]
      { required := [.«符合转让流程»],
        alternatives := [.«法律明文允许», .«司法裁定», .«阿里巴巴同意»] },
    express .user .ban .provider [.«转让账户»] { excluded := [.«符合转让流程»] },
    express .user .ban .provider [.«转让账户»] { excluded := [.«法律明文允许», .«司法裁定», .«阿里巴巴同意»] },
    express .user .effect .provider [.«权利义务随账户转移»] { required := [.«已完成转让»] },
    express .provider .power .user [.«追究违约责任»] { required := [.«违规转让»] },
    express .user .liability .provider [.«承担违规转让责任与后果»]
      { required := [.«违规转让»] }]
    (needs := ["1688平台账户转让流程"])

-- 认证 · 平台有权要求依法实名认证
def paragraph_2742 : Clause :=
  clause 2742 "@2742" "abb0d361ab9e8f3d" [
    express .provider .power .user [.«要求依法实名认证»]]

-- 闲置注销 · 支付宝登录名可能注销，不能把候选条件写成全站退出事实
def paragraph_2809 : Clause :=
  clause 2809 "@2809" "27e1925d45f1e709" [
    express .provider .possibility .user [.«注销支付宝登录名»]
      { required := [.«未按法律及平台要求通过实名», .«连续六个月未以认可方式登录1688», .«连续六个月未登录其他阿里平台», .«无未到期有效业务»] },
    express .provider .effect .user [.«不能再登录任一阿里平台», .«所有阿里平台服务终止»]
      { required := [.«因闲置实际注销支付宝登录名»] }] (sources := [1226, 2231])

-- 认证条件 · 未按法律及平台要求通过实名时，平台对应的效果为满足回收的实名条件
def paragraph_2864 : Clause :=
  clause 2864 "4.5.(一)" "968acedea4390f22" [
    express .provider .effect .user [.«满足回收的实名条件»]
      { required := [.«未按法律及平台要求通过实名»] }] (sources := [2809])

-- 登录条件 · 连续六个月未以认可方式登录1688且连续六个月未登录其他阿里平台时，平台对应的效果为满足回收的时间条件
def paragraph_2894 : Clause :=
  clause 2894 "4.5.(二)" "677af8d2c523c92c" [
    express .provider .effect .user [.«满足回收的时间条件»]
      { required := [.«连续六个月未以认可方式登录1688», .«连续六个月未登录其他阿里平台»] }] (sources := [2809])

-- 业务条件 · 无未到期有效业务时，平台对应的效果为满足回收的业务条件
def paragraph_2952 : Clause :=
  clause 2952 "4.5.(三)" "5359f77b472a34e3" [
    express .provider .effect .user [.«满足回收的业务条件»]
      { required := [.«无未到期有效业务»] }] (sources := [2809])

-- 注册维护 · 注册或激活时，用户应准确完整提供及时更新保持真实
def paragraph_2979 : Clause :=
  clause 2979 "4.6.1" "014c75ea9b7d2978" [
    express .user .duty .provider [.«准确完整提供及时更新保持真实»] { required := [.«注册或激活»] },
    express .provider .duty .user [.«依法不时核实信息»] { required := [.«法律明确要求核实该用户»] },
    express .user .duty .provider [.«配合提供最新真实完整有效信息»] { required := [.«依法核实信息»] }]

-- 信息异常 · 免责保留法定例外
def paragraph_3145 : Clause :=
  clause 3145 "4.6.2" "4e4a241d7536caa5" [
    express .user .liability .provider [.«自负及承担他人和平台相应损失后果»]
      { alternatives := [.«按最后资料联系未果», .«未按要求及时供信息», .«信息明显不实», .«有权机关核实信息无效»] },
    express .provider .power .user [.«询问或要求整改», .«要求重认证», .«中止或终止部分或全部服务»]
      { alternatives := [.«按最后资料联系未果», .«未按要求及时供信息», .«信息明显不实», .«有权机关核实信息无效»] },
    express .provider .disclaimer .user [.«信息异常处置责任»]
      { required := [.«因信息异常采取所列处置»],
        excluded := [.«法律另有明确规定»] }]

-- 名称回收 · 用户不得设置违法违规登录名昵称
def paragraph_3328 : Clause :=
  clause 3328 "4.6.3" "49f31098c1923218" [
    express .user .ban .provider [.«设置违法违规登录名昵称»],
    express .provider .power .user [.«回收登录名及昵称», .«依规则处理»]
      { required := [.«违反命名规定»] }]
    (needs := ["1688平台规则"])

-- 保管 · 用户应自设并保管账户
def paragraph_3418 : Clause :=
  clause 3418 "4.7.1" "ddc34ba6c2724a63" [
    express .user .duty .provider [.«自设并保管账户»],
    express .provider .ban .user [.«主动索要密码»],
    express .user .advice .provider [.«妥善保管并于每次结束正确退出»],
    express .provider .disclaimer .user [.«主动泄露或受攻击诈骗所致损失»]
      { alternatives := [.«用户主动泄露致损», .«遭他人攻击诈骗等致损»] },
    express .user .duty .external [.«通过司法行政等途径向侵权者追偿»] { required := [.«遭侵害致损»] }]

-- 账号归责 · 账户下有行为，排除阿里巴巴存在过错时，用户承担的责任为负责账号下所有行为结果
def paragraph_3581 : Clause :=
  clause 3581 "4.7.2" "35c9d5d8cff5fdfe" [
    express .user .liability .provider [.«负责账号下所有行为结果»]
      { required := [.«账户下有行为»],
        excluded := [.«阿里巴巴存在过错»] }]

-- 异常通知 · 发现未授权登录或发现被盗或遗失风险时，用户被建议立即通知平台、授权同步支付宝及阿里平台
def paragraph_3659 : Clause :=
  clause 3659 "4.7.3" "988e41cf6b02dd15" [
    express .user .advice .provider [.«立即通知平台», .«授权同步支付宝及阿里平台»]
      { alternatives := [.«发现未授权登录», .«发现被盗或遗失风险»] },
    express .provider .effect .user [.«响应需合理时间»] { required := [.«收到用户请求»] },
    express .provider .possibility .user [.«无法防止损害形成或扩大»] { required := [.«应请求采取行动»] },
    express .provider .disclaimer .user [.«应请求处理未避免的损害»]
      { required := [.«应请求采取行动»],
        excluded := [.«平台存在法定过错»] }]

-- 服务列举 · 交易与智能服务并列，不涉及客户端另行授权
def paragraph_3834 : Clause :=
  clause 3834 "@3834" "b4d28062581437b8" [
    express .user .permission .provider [.«管理店铺», .«报价销售推广», .«询价采购评价», .«交易争议处理», .«使用智能导购»]]

-- 开店 · 在平台创建店铺时，用户可发布产品服务信息并达成交易
def paragraph_3940 : Clause :=
  clause 3940 "5.1.1" "5e31af5f69401f2f" [
    express .user .permission .provider [.«发布产品服务信息并达成交易»] { required := [.«在平台创建店铺»] }]

-- 店铺转让 · 转让店铺时，用户对应的效果为店铺转让视同账户转让适用相同限制
def paragraph_3988 : Clause :=
  clause 3988 "5.1.2" "ff93f0bcac8ab4e8" [
    express .user .effect .provider [.«店铺转让视同账户转让适用相同限制»]
      { required := [.«转让店铺»] }] (sources := [2585])

-- 短暂关店 · 下架全部产品暂时关停且关停前达成交易时，用户应继续发货并处理纠纷投诉等
def paragraph_4054 : Clause :=
  clause 4054 "5.1.3" "7dd5d20370b7fd5c" [
    express .user .duty .provider [.«继续发货并处理纠纷投诉等»] { required := [.«下架全部产品暂时关停», .«关停前达成交易»] }]

-- 报价销售 · 引出发布和竞争规范
def paragraph_4119 : Clause :=
  clause 4119 "5.2" "cceb2b81bdff2498" [] (reason := "引出发布和竞争规范")

-- 发布和交易 · 用户可发布报价招揽物色交易对象并成交
def paragraph_4140 : Clause :=
  clause 4140 "5.2.1" "86ea30490ad517cb" [
    express .user .permission .provider [.«发布报价招揽物色交易对象并成交»]]

-- 权利基础 · 发布产品服务时，用户应保证有相应权利
def paragraph_4212 : Clause :=
  clause 4212 "5.2.2" "8184ac0c0d44ed7a" [
    express .user .duty .provider [.«保证有相应权利»] { required := [.«发布产品服务»] },
    express .user .ban .provider [.«销售下列产品或提供下列服务»]]

-- 国家限制 · 用户不得销售或提供国家禁止限制的产品服务
def paragraph_4280 : Clause :=
  clause 4280 "5.2.2.(一)" "ce3eab6fd414c6df" [
    express .user .ban .provider [.«销售或提供国家禁止限制的产品服务»]] (sources := [4212])

-- 侵权产品 · 用户不得销售或提供侵权产品服务
def paragraph_4293 : Clause :=
  clause 4293 "5.2.2.(二)" "28a0c98f8a687664" [
    express .user .ban .provider [.«销售或提供侵权产品服务»]] (sources := [4212])

-- 其他限制 · 规则公告或通知明示或独立协议明示时，用户不得销售或提供明示不适合的产品服务
def paragraph_4314 : Clause :=
  clause 4314 "5.2.2.(三)" "c541c43092247d89" [
    express .user .ban .provider [.«销售或提供明示不适合的产品服务»]
      { alternatives := [.«规则公告或通知明示», .«独立协议明示»] }] (sources := [4212])
    (needs := ["销售相关规则通知与独立协议"])

-- 诚信竞争 · 用户应如实发布并与实物服务相符、履行承诺维护竞争秩序
def paragraph_4371 : Clause :=
  clause 4371 "5.2.3" "ec0c86d273f9e66d" [
    express .user .duty .provider [.«如实发布并与实物服务相符», .«履行承诺维护竞争秩序»],
    express .user .ban .provider [.«诋毁竞争者», .«干扰交易活动», .«不当提升或尝试提升信用», .«干扰或试图干扰平台»]]

-- 推广工具 · 用户可自选促销推广方式
def paragraph_4553 : Clause :=
  clause 4553 "5.2.4" "dd0786a979bebbc9" [
    express .user .permission .provider [.«自选促销推广方式»],
    express .provider .effect .user [.«提供推广工具»],
    express .user .duty .provider [.«遵守法规及平台要求»] { required := [.«促销推广»] }]

-- 纳税 · 销售或营业额超过法定免征额时，用户应对超过免征部分及时足额申报纳税
def paragraph_4636 : Clause :=
  clause 4636 "5.2.5" "e737735e42055924" [
    express .user .duty .authority [.«对超过免征部分及时足额申报纳税»] { required := [.«销售或营业额超过法定免征额»] }]

-- 询价采购 · 引出需求和评价义务
def paragraph_4699 : Clause :=
  clause 4699 "5.3" "470ebd28a12204cf" [] (reason := "引出需求和评价义务")

-- 采购核实 · 询价或采购时，用户应核实采购内容价格规格服务条件等
def paragraph_4720 : Clause :=
  clause 4720 "5.3.1" "a1e8d4d73983bfbb" [
    express .user .duty .provider [.«核实采购内容价格规格服务条件等»] { alternatives := [.«询价», .«采购»] },
    express .user .duty .provider [.«核实联系与收货人资料»] { required := [.«采购下单»] },
    express .user .liability .provider [.«承担收货人行为与意思表示的后果»] { required := [.«指定他人收货»] }]

-- 贸易需求 · 约束采购目的，未直接指定软件使用方式
def paragraph_4866 : Clause :=
  clause 4866 "5.3.2" "253b6502b7ef7b58" [
    express .provider .effect .user [.«平台面向贸易采购而非消费购买»],
    express .user .duty .provider [.«基于真实贸易需求»] { alternatives := [.«询价», .«采购»] },
    express .user .ban .provider [.«恶意询价采购维权等扰乱秩序»],
    express .provider .power .user [.«主动关闭相关订单»] { required := [.«发现扰乱交易秩序»] }]

-- 评价规则 · 与对方达成交易时，用户可对交易商品或服务评价
def paragraph_5034 : Clause :=
  clause 5034 "5.3.3" "b1a7f2b52fc28666" [
    express .user .permission .provider [.«对交易商品或服务评价»] { required := [.«与对方达成交易»] },
    express .user .duty .provider [.«依规则客观真实评价»] { required := [.«作出评价»] },
    express .user .ban .provider [.«在评价中含低俗广告等禁止信息», .«不当助人刷信用», .«以评价威胁勒索»],
    express .provider .power .user [.«依规则删除或屏蔽评价»]
      { required := [.«评价行为违反本条»] }]
    (needs := ["1688平台规则"])

-- 出口范围 · 以下两款专指询价采购标的用于出口
def paragraph_5242 : Clause :=
  clause 5242 "5.3.4" "4f6ef688064624f9" [] (reason := "以下两款专指询价采购标的用于出口")

-- 出口合规 · 询价采购标的用于出口时，用户应遵守适用进出口管制贸易限制和制裁规定
def paragraph_5287 : Clause :=
  clause 5287 "5.3.4.1" "60ff39af900968cb" [
    express .user .duty .provider [.«遵守适用进出口管制贸易限制和制裁规定»] { required := [.«询价采购标的用于出口»] },
    express .provider .power .user [.«停止相关服务»]
      { required := [.«询价采购标的用于出口», .«发现违反贸易承诺»] }] (sources := [5242])

-- 出口对象 · 询价采购标的用于出口时，用户应保证未受限制且未支持受限对象
def paragraph_5360 : Clause :=
  clause 5360 "5.3.4.2" "fb63080d98b17dd8" [
    express .user .duty .provider [.«保证未受限制且未支持受限对象»] { required := [.«询价采购标的用于出口»] },
    express .user .duty .provider [.«停止使用1688服务»]
      { required := [.«询价采购标的用于出口»],
        alternatives := [.«受贸易制裁等限制», .«为受限对象提供支持»] },
    express .provider .possibility .user [.«不能正常注册或使用»]
      { required := [.«询价采购标的用于出口»],
        alternatives := [.«受贸易制裁等限制», .«为受限对象提供支持»] }] (sources := [5242])

-- 一般贸易 · 平台取得商品服务软件或技术时，用户应遵守适用进出口管制贸易限制和制裁规定
def paragraph_5488 : Clause :=
  clause 5488 "5.3.5" "a54fe87e8d5fa677" [
    express .user .duty .provider [.«遵守适用进出口管制贸易限制和制裁规定»] { required := [.«平台取得商品服务软件或技术»] },
    express .provider .power .user [.«终止服务», .«主动关闭相关订单», .«处置账户»] { required := [.«发现违反一般贸易承诺»] }]

-- 交易地位 · 用户可按支持方式与用户成交
def paragraph_5670 : Clause :=
  clause 5670 "5.4.1" "0f59cff8127802f1" [
    express .user .permission .provider [.«按支持方式与用户成交»],
    express .user .duty .provider [.«遵守交易支付规则»] { required := [.«进行交易»] },
    express .provider .effect .user [.«平台为贸易场所不参与双方交易及法律关系纠纷»]] (needs := ["交易支付规则"])

-- 途径选择 · 与他人发生平台交易争议时，用户可选择所列争议途径
def paragraph_5815 : Clause :=
  clause 5815 "5.4.2" "a3a5b6274cd555d7" [
    express .user .permission .provider [.«选择所列争议途径»] { required := [.«与他人发生平台交易争议»] },
    express .otherUser .permission .user [.«选择所列争议途径»] { required := [.«与他人发生平台交易争议»] }]

-- 协商 · 与他人发生平台交易争议时，双方可自主协商
def paragraph_5869 : Clause :=
  clause 5869 "5.4.2.(一)" "f43b9fd8b9acb3bf" [
    express .parties .permission .external [.«自主协商»]
      { required := [.«与他人发生平台交易争议»] }] (sources := [5815])

-- 平台调处 · 与他人发生平台交易争议时，双方可申请平台调处
def paragraph_5884 : Clause :=
  clause 5884 "5.4.2.(二)" "dd4f887d934e6204" [
    express .parties .permission .provider [.«申请平台调处»]
      { required := [.«与他人发生平台交易争议»] }] (sources := [5815])

-- 投诉 · 与他人发生平台交易争议时，双方可行政投诉
def paragraph_5906 : Clause :=
  clause 5906 "5.4.2.(三)" "b8b214b7a689da35" [
    express .parties .permission .authority [.«行政投诉»]
      { required := [.«与他人发生平台交易争议»] }] (sources := [5815])

-- 仲裁 · 与他人发生平台交易争议且双方达成仲裁协议时，双方可提请仲裁
def paragraph_5920 : Clause :=
  clause 5920 "5.4.2.(四)" "f7fb429795f76120" [
    express .parties .permission .external [.«提请仲裁»]
      { required := [.«与他人发生平台交易争议», .«双方达成仲裁协议»] }] (sources := [5815])

-- 诉讼 · 与他人发生平台交易争议时，双方可向人民法院起诉
def paragraph_5952 : Clause :=
  clause 5952 "5.4.2.(五)" "07e0ae3b7e8a415f" [
    express .parties .permission .authority [.«向人民法院起诉»]
      { required := [.«与他人发生平台交易争议»] }] (sources := [5815])

-- 先履行 · 决定前中止未像淘宝条款那样限于外部四项，调处包括保证金赔付
def paragraph_5966 : Clause :=
  clause 5966 "5.4.3" "5957b1ace517f212" [
    express .user .effect .provider [.«认可并愿履行依已知事实和规则作出的决定»] { required := [.«依规则使用调处»] },
    express .external .power .user [.«客服调处调整订单判定款项或执行保证金赔付»]
      { required := [.«依规则使用调处», .«调处方依事实和规则»] },
    express .user .permission .provider [.«中止平台调处»]
      { required := [.«调处决定前»],
        alternatives := [.«选择自主协商», .«选择行政投诉», .«依约选择仲裁», .«选择法院诉讼»] },
    express .user .permission .provider [.«另选所列其他途径»] { required := [.«对调处决定不满»] },
    express .user .duty .provider [.«先履行调处决定»]
      { required := [.«已作调处决定», .«对调处决定不满»],
        excluded := [.«外部途径已获终局决定»] }] (sources := [5869, 5906, 5920, 5952])
    (needs := ["1688平台规则"])

-- 导购授权 · 用户可使用智能导购
def paragraph_6234 : Clause :=
  clause 6234 "5.5.1" "609164ab3180ba3c" [
    express .user .permission .provider [.«使用智能导购»],
    express .provider .permission .user [.«使用已收集的个人信息生成匹配内容商品服务»]
      { required := [.«使用智能导购», .«隐私政策授权», .«用户单独授权», .«使用合法»] }]
    (needs := ["1688隐私政策", "单独授权"])

-- 输出边界 · 平台可能生成不实信息
def paragraph_6366 : Clause :=
  clause 6366 "5.5.2" "38a5da32d62f3ed8" [
    express .provider .possibility .user [.«生成不实信息»],
    express .provider .disclaimer .user [.«输出真实准确保证»],
    express .provider .effect .user [.«输出仅供采购参考不代表平台立场或推荐»],
    express .user .duty .provider [.«审慎甄别»],
    express .user .liability .provider [.«自担使用输出风险»] { required := [.«依赖智能输出»] },
    express .user .duty .provider [.«咨询专业人士»] { required := [.«涉及专业领域»] }]

-- 内容标识 · 提供生成合成内容时，平台应依法添加显式标识
def paragraph_6634 : Clause :=
  clause 6634 "5.5.3" "2a85af1a489d2b92" [
    express .provider .duty .user [.«依法添加显式标识»] { required := [.«提供生成合成内容»] },
    express .provider .duty .user [.«依法添加隐式标识»]
      { required := [.«提供生成合成内容»],
        alternatives := [.«提供下载», .«提供导出», .«提供复制等功能»] },
    express .user .duty .provider [.«保留生成合成标识»]
      { required := [.«使用所提供生成合成内容»],
        excluded := [.«另有特别约定»] },
    express .user .ban .provider [.«恶意删除篡改伪造隐匿标识»]
      { required := [.«使用所提供生成合成内容»],
        excluded := [.«另有特别约定»] }]
    (needs := ["标识特别约定"])

-- 训练限制 · 自行及准许第三方均含间接利用及蒸馏
def paragraph_6806 : Clause :=
  clause 6806 "5.5.4" "c9d862273b9d4cbe" [
    express .user .ban .provider [.«利用输出开发改进大模型», .«利用输出训练算法»]
      { required := [.«直接或间接使用平台智能生成合成内容»] } (ways := [.direct, .allow])]

-- 收费 · 排除明示收费业务时，平台对应的效果为目前服务免费
def paragraph_6888 : Clause :=
  clause 6888 "6.1" "0823b2826948c1e7" [
    express .provider .effect .user [.«目前服务免费»] { excluded := [.«明示收费业务»] },
    express .provider .duty .user [.«依法按约提前通知», .«保障充分选择»] { required := [.«未来收取合理费用»] }]

-- 成本 · 交易或取得收费服务或接触服务器时，用户承担的责任为自负应纳税费及软硬件通信网络等费用
def paragraph_7017 : Clause :=
  clause 7017 "6.2" "4443ef9dfe60bb38" [
    express .user .liability .provider [.«自负应纳税费及软硬件通信网络等费用»]
      { alternatives := [.«交易», .«取得收费服务», .«接触服务器»] }]

-- 基础保障 · 平台应履行法定基础保障
def paragraph_7101 : Clause :=
  clause 7101 "7.1" "c11bda754d069b5a" [
    express .provider .duty .user [.«履行法定基础保障»],
    express .provider .disclaimer .user [.«相应履约违约责任»]
      { required := [.«出现履行障碍瑕疵延期或变更»],
        alternatives := [.«不可抗力所致», .«公共服务或第三方所致», .«善意管理下系统维护故障或数据安全等所致»] }]

-- 不可抗力 · 出现履行障碍瑕疵延期或变更且天灾罢工战争命令等不可抗力所致时，平台声明免于承担相应履约违约责任
def paragraph_7190 : Clause :=
  clause 7190 "7.1.(一)" "566fa207a7180ee0" [
    express .provider .disclaimer .user [.«相应履约违约责任»]
      { required := [.«出现履行障碍瑕疵延期或变更», .«天灾罢工战争命令等不可抗力所致»] }] (sources := [7101])

-- 外部因素 · 出现履行障碍瑕疵延期或变更，公共供应网络等故障所致或第三人所致时，平台声明免于承担相应履约违约责任
def paragraph_7228 : Clause :=
  clause 7228 "7.1.(二)" "de9641e9908f2622" [
    express .provider .disclaimer .user [.«相应履约违约责任»]
      { required := [.«出现履行障碍瑕疵延期或变更»],
        alternatives := [.«公共供应网络等故障所致», .«第三人所致»] }] (sources := [7101])

-- 善意管理 · 出现履行障碍瑕疵延期或变更且已尽善意管理，常规紧急维护所致或系统设备故障所致或网络信息数据安全等所致时，平台声明免于承担相应履约违约责任
def paragraph_7260 : Clause :=
  clause 7260 "7.1.(三)" "a9d7f963d191bdea" [
    express .provider .disclaimer .user [.«相应履约违约责任»]
      { required := [.«出现履行障碍瑕疵延期或变更», .«已尽善意管理»],
        alternatives := [.«常规紧急维护所致», .«系统设备故障所致», .«网络信息数据安全等所致»] }] (sources := [7101])

-- 信息监控 · 平台可能用户信息存在瑕疵风险
def paragraph_7316 : Clause :=
  clause 7316 "7.2" "73936cca23117e8b" [
    express .provider .possibility .user [.«用户信息存在瑕疵风险»],
    express .provider .effort .user [.«依法建立监控机制尽量保障权益体验»],
    express .provider .effect .user [.«无法逐项审查物品信息与质量安全等»],
    express .user .duty .provider [.«对信息商品服务谨慎判断»],
    express .user .duty .provider [.«及时联系并投诉»] { required := [.«发现有害信息或行为»] },
    express .provider .duty .user [.«处理有害信息行为»] { required := [.«发现有害信息或行为»] }]

-- 调处免责 · 法律明确规定独立排除免责
def paragraph_7582 : Clause :=
  clause 7582 "7.3" "d2c0b9afee1c03a6" [
    express .provider .disclaimer .user [.«调处结果符合期待的保证»],
    express .provider .disclaimer .user [.«调处决定责任»]
      { required := [.«作出调处决定»],
        excluded := [.«法律另有明确规定», .«调处方故意», .«调处方重大过失»] }]

-- 隐私处理 · 使用1688服务时，平台可依公布政策收集存储使用披露保护个人信息
def paragraph_7731 : Clause :=
  clause 7731 "@7731" "2e4ada28218d44e1" [
    express .provider .permission .user [.«依公布政策收集存储使用披露保护个人信息»] { required := [.«使用1688服务»] },
    express .user .advice .provider [.«完整阅读隐私政策»]] (needs := ["1688隐私政策"])

-- 非个人信息 · 引出禁止性信息与使用授权
def paragraph_7925 : Clause :=
  clause 7925 "8.2" "26fc7783716ac1b0" [] (reason := "引出禁止性信息与使用授权")

-- 发布责任 · 本项没有复述账户安全条款的过错例外
def paragraph_7945 : Clause :=
  clause 7945 "8.2.1" "5f19caa0acd2751f" [
    express .user .liability .provider [.«负责账号下所有行为结果»] { required := [.«账户下有行为»] },
    express .user .liability .provider [.«承担使用或依赖内容的风险»] { required := [.«使用内容»] },
    express .user .duty .provider [.«遵守法律法规»] { required := [.«使用1688服务»] },
    express .user .ban .provider [.«制作复制发布传播评论或实施所列行为», .«为所列信息活动或相关行为提供便利»]]

-- 禁止规定 · 用户不得制作传播等违法禁止性信息
def paragraph_8131 : Clause :=
  clause 8131 "8.2.1.(一)" "34d93c66ccbe7060" [
    express .user .ban .provider [.«制作传播等违法禁止性信息»] (ways := [.direct, .assist])] (sources := [7945])

-- 国家安全 · 用户不得制作传播等危害国家安全统一或泄密信息
def paragraph_8150 : Clause :=
  clause 8150 "8.2.1.(二)" "7ce06026e414b0c2" [
    express .user .ban .provider [.«制作传播等危害国家安全统一或泄密信息»] (ways := [.direct, .assist])] (sources := [7945])

-- 国家荣誉 · 用户不得制作传播等损害国家荣誉利益信息
def paragraph_8183 : Clause :=
  clause 8183 "8.2.1.(三)" "968326131a7b33db" [
    express .user .ban .provider [.«制作传播等损害国家荣誉利益信息»] (ways := [.direct, .assist])] (sources := [7945])

-- 民族团结 · 用户不得制作传播等民族仇恨歧视信息
def paragraph_8198 : Clause :=
  clause 8198 "8.2.1.(四)" "9585afe24cc3cb3b" [
    express .user .ban .provider [.«制作传播等民族仇恨歧视信息»] (ways := [.direct, .assist])] (sources := [7945])

-- 宗教政策 · 用户不得制作传播等破坏宗教政策宣扬邪教迷信信息
def paragraph_8222 : Clause :=
  clause 8222 "8.2.1.(五)" "66233d042f20460f" [
    express .user .ban .provider [.«制作传播等破坏宗教政策宣扬邪教迷信信息»] (ways := [.direct, .assist])] (sources := [7945])

-- 散布谣言 · 用户不得制作传播等扰序谣言信息
def paragraph_8246 : Clause :=
  clause 8246 "8.2.1.(六)" "8d13002934b549f8" [
    express .user .ban .provider [.«制作传播等扰序谣言信息»] (ways := [.direct, .assist])] (sources := [7945])

-- 色情暴力 · 用户不得制作传播等色情赌博暴力恐怖教唆犯罪信息
def paragraph_8270 : Clause :=
  clause 8270 "8.2.1.(七)" "576dc41338b342ff" [
    express .user .ban .provider [.«制作传播等色情赌博暴力恐怖教唆犯罪信息»] (ways := [.direct, .assist])] (sources := [7945])

-- 误导信息 · 用户不得制作传播等虚假欺诈错误误导信息
def paragraph_8298 : Clause :=
  clause 8298 "8.2.1.(八)" "6a4c876ab5dc4ed6" [
    express .user .ban .provider [.«制作传播等虚假欺诈错误误导信息»] (ways := [.direct, .assist])] (sources := [7945])

-- 商业秘密 · 用户不得制作传播等侵害知识产权涉及秘密专有权信息
def paragraph_8319 : Clause :=
  clause 8319 "8.2.1.(九)" "6c607bf92eb23945" [
    express .user .ban .provider [.«制作传播等侵害知识产权涉及秘密专有权信息»] (ways := [.direct, .assist])] (sources := [7945])

-- 人格权益 · 用户不得制作传播等侮辱诽谤恐吓侵犯隐私等信息
def paragraph_8350 : Clause :=
  clause 8350 "8.2.1.(十)" "1133d2804eb72b9e" [
    express .user .ban .provider [.«制作传播等侮辱诽谤恐吓侵犯隐私等信息»] (ways := [.direct, .assist])] (sources := [7945])

-- 恶意程序 · 用户不得制作传播等可能破坏系统或擅取信息的程序代码
def paragraph_8380 : Clause :=
  clause 8380 "8.2.1.(十一)" "70bded9759f67c8b" [
    express .user .ban .provider [.«制作传播等可能破坏系统或擅取信息的程序代码»] (ways := [.direct, .assist])] (sources := [7945])

-- 七项底线 · 用户不得制作传播等违反法律制度国家利益公民权利公共秩序道德真实性底线信息
def paragraph_8463 : Clause :=
  clause 8463 "8.2.1.(十二)" "ab1b612392cb02bd" [
    express .user .ban .provider [.«制作传播等违反法律制度国家利益公民权利公共秩序道德真实性底线信息»] (ways := [.direct, .assist])] (sources := [7945])

-- 其他不适 · 用户不得制作传播等违背公益公德法律或依约不适合发布的信息
def paragraph_8527 : Clause :=
  clause 8527 "8.2.1.(十三)" "67abf89acea67127" [
    express .user .ban .provider [.«制作传播等违背公益公德法律或依约不适合发布的信息»] (ways := [.direct, .assist])] (sources := [7945])
    (needs := ["平台相关协议规则"])

-- 发布保证 · 发布信息时，用户应保证发布信息有合法权利
def paragraph_8586 : Clause :=
  clause 8586 "8.2.2" "6a7717664b683e85" [
    express .user .duty .provider [.«保证发布信息有合法权利»] { required := [.«发布信息»] },
    express .provider .power .user [.«依法依约删除或屏蔽»]
      { required := [.«发布信息»],
        excluded := [.«拥有相应合法权利»] }]

-- 非个人信息许可 · 法定保护期明确限制再授权范围
def paragraph_8650 : Clause :=
  clause 8650 "8.2.3" "7c57bcf54ffe51b8" [
    express .user .effect .provider [.«信息权利不因上传发布转移»] { required := [.«非个人信息», .«提供发布或服务中形成»] },
    express .provider .permission .user [.«免费非独占不限地域使用非个人信息», .«存储复制修订编辑发布展示翻译分发», .«制作衍生并纳入其他作品», .«再许可第三方», .«以自身名义取证诉讼»]
      { required := [.«非个人信息», .«提供发布或服务中形成», .«法律允许», .«法定保护期内»],
        excluded := [.«另有明确说明»] },
    express .group .permission .user [.«免费非独占不限地域使用非个人信息», .«存储复制修订编辑发布展示翻译分发», .«制作衍生并纳入其他作品», .«再许可第三方», .«以自身名义取证诉讼»]
      { required := [.«关联公司或支付宝公司», .«非个人信息», .«提供发布或服务中形成», .«法律允许», .«法定保护期内»],
        excluded := [.«另有明确说明»] }]

-- 双向传输 · 为方便使用阿里平台支付宝等相关服务时，平台可向相关提供者传递本服务注册使用中提供形成的信息、向相关提供者获取相应注册使用中提供形成的信息
def paragraph_8929 : Clause :=
  clause 8929 "8.2.4" "32386925a1288832" [
    express .provider .permission .user [.«向相关提供者传递本服务注册使用中提供形成的信息», .«向相关提供者获取相应注册使用中提供形成的信息»]
      { required := [.«为方便使用阿里平台支付宝等相关服务»] }]

-- 违约 · 服务使用中违法或违反主协议或违反补充协议时，用户对应的效果为视为违约
def paragraph_9078 : Clause :=
  clause 9078 "@9078" "0214cfee5ea77f8e" [
    express .user .effect .provider [.«视为违约»] { alternatives := [.«服务使用中违法», .«违反主协议», .«违反补充协议»] }]

-- 违法 · 服务使用中违法时，用户对应的效果为视为违约
def paragraph_9095 : Clause :=
  clause 9095 "9.1.(一)" "9eb6244de3dd6bb3" [
    express .user .effect .provider [.«视为违约»] { required := [.«服务使用中违法»] }] (sources := [9078])

-- 违约 · 违反主协议或违反补充协议时，用户对应的效果为视为违约
def paragraph_9120 : Clause :=
  clause 9120 "9.1.(二)" "3696d5a3c98aefae" [
    express .user .effect .provider [.«视为违约»]
      { alternatives := [.«违反主协议», .«违反补充协议»] }] (sources := [1624, 9078])

-- 数据异常 · “否则”分别按任一项欠缺或两项均欠缺读，群体比对规则仍须另查
def paragraph_9141 : Clause :=
  clause 9141 "@9141" "3a272d3ab83d75b4" [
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
    (needs := ["1688平台规则"])

-- 信息处置 · 平台发布信息构成违约时，平台有权独立判断、依规则立即删除或屏蔽相关信息、下架删除监管产品、视情况中止或终止服务
def paragraph_9286 : Clause :=
  clause 9286 "9.2.1" "2bf36ac80dfe6474" [
    express .provider .power .user [.«独立判断», .«依规则立即删除或屏蔽相关信息», .«下架删除监管产品», .«视情况中止或终止服务»]
      { required := [.«平台发布信息构成违约»] }]
    (needs := ["平台相关规则"])

-- 行为后果 · 行为构成违约，平台内实施或站外影响平台及用户时，平台有权扣分、限制营销参与、中止部分或全部服务、划扣违约金
def paragraph_9393 : Clause :=
  clause 9393 "9.2.2" "dd17f73e04008429" [
    express .provider .power .user [.«扣分», .«限制营销参与», .«中止部分或全部服务», .«划扣违约金»]
      { required := [.«行为构成违约»],
        alternatives := [.«平台内实施», .«站外影响平台及用户»] },
    express .provider .power .user [.«关闭账户», .«终止提供服务»]
      { required := [.«构成根本违约»] }]
    (needs := ["行为处置规则"])

-- 止付指示 · 含所绑定的支付宝账户
def paragraph_9541 : Clause :=
  clause 9541 "9.2.3" "cb6263132df160c0" [
    express .provider .duty .external [.«按风险程度指示取消收款止付等»]
      { required := [.«发生违约»],
        alternatives := [.«欺诈», .«售假», .«盗用账号等特定情形»] },
    express .provider .duty .external [.«按风险程度指示取消收款止付等»]
      { alternatives := [.«危及他人交易安全风险», .«危及他人账户安全风险»] }]

-- 结果公示 · 已采取违约措施时，平台有权公示违约处理措施
def paragraph_9654 : Clause :=
  clause 9654 "9.2.4" "694bddffbc697d7b" [
    express .provider .power .user [.«公示违约处理措施»] { required := [.«已采取违约措施»] },
    express .provider .power .user [.«公示其他违法信息»] { required := [.«行政或司法机关生效文书确认违法»] }]

-- 赔偿对象 · 自身行为使平台关联公司或支付宝受损时，用户承担的责任为赔偿平台及相关方损失
def paragraph_9730 : Clause :=
  clause 9730 "9.3.1" "d1c3e5e74c1f63a2" [
    express .user .liability .provider [.«赔偿平台及相关方损失»] { required := [.«自身行为使平台关联公司或支付宝受损»] }]

-- 必要费用 · 自身行为使平台关联公司或支付宝受损且发生此类费用时，用户承担的责任为赔偿合理律师诉讼消除影响必要费用
def paragraph_9817 : Clause :=
  clause 9817 "9.3.1.(一)" "6651d2a83e071f42" [
    express .user .liability .provider [.«赔偿合理律师诉讼消除影响必要费用»]
      { required := [.«自身行为使平台关联公司或支付宝受损», .«发生此类费用»] }] (sources := [9730])

-- 对外支付 · 自身行为使平台关联公司或支付宝受损且发生此类支出时，用户承担的责任为赔偿因行政处罚裁判法定范围调解等支出的罚款违约金赔偿金
def paragraph_9847 : Clause :=
  clause 9847 "9.3.1.(二)" "d20d72051f993a74" [
    express .user .liability .provider [.«赔偿因行政处罚裁判法定范围调解等支出的罚款违约金赔偿金»]
      { required := [.«自身行为使平台关联公司或支付宝受损», .«发生此类支出»] }] (sources := [9730])

-- 利益估算 · 自身行为使平台关联公司或支付宝受损且发生商誉或预期利益损失时，用户承担的责任为赔偿商誉和合理预期利益损失
def paragraph_9889 : Clause :=
  clause 9889 "9.3.1.(三)" "3e4219aa63239655" [
    express .user .liability .provider [.«赔偿商誉和合理预期利益损失»]
      { required := [.«自身行为使平台关联公司或支付宝受损», .«发生商誉或预期利益损失»] },
    express .provider .permission .user [.«依独立第三方或大数据等合理方法估算损失»]
      { required := [.«发生商誉或预期利益损失»] }] (sources := [9730])

-- 其他损失 · 自身行为使平台关联公司或支付宝受损且有其他损失时，用户承担的责任为赔偿其他因果范围内损失
def paragraph_9999 : Clause :=
  clause 9999 "9.3.1.(四)" "3c6ff90fbdd7d332" [
    express .user .liability .provider [.«赔偿其他因果范围内损失»]
      { required := [.«自身行为使平台关联公司或支付宝受损», .«有其他损失»] }] (sources := [9730])

-- 给付后追偿 · 因用户行为受第三人主张且已对第三人承担给付等义务时，平台可请求追偿全部损失
def paragraph_10013 : Clause :=
  clause 10013 "9.3.2" "d018baeb9c54e4ec" [
    express .provider .claim .user [.«追偿全部损失»] { required := [.«因用户行为受第三人主张», .«已对第三人承担给付等义务»] },
    express .group .claim .user [.«追偿全部损失»]
      { required := [.«关联公司或支付宝公司», .«因用户行为受第三人主张», .«已对第三人承担给付等义务»] }]

-- 扣款与垫付 · 触发事实、保护目的共同成立，垫付明确无义务
def paragraph_10098 : Clause :=
  clause 10098 "9.3.3" "9935c2dde33ff6ae" [
    express .provider .power .user [.«指示支付宝划扣相应款项»]
      { required := [.«用户行为致第三方损失»],
        alternatives := [.«为保护社会公共利益», .«为保护其他用户合法权益»] },
    express .provider .power .user [.«指示支付宝划扣相应款项»]
      { required := [.«怠于履行调处决定»],
        alternatives := [.«为保护社会公共利益», .«为保护其他用户合法权益»] },
    express .group .power .user [.«指示支付宝划扣相应款项»]
      { required := [.«属相应关联公司», .«用户行为致第三方损失»],
        alternatives := [.«为保护社会公共利益», .«为保护其他用户合法权益»] },
    express .group .power .user [.«指示支付宝划扣相应款项»]
      { required := [.«属相应关联公司», .«怠于履行调处决定»],
        alternatives := [.«为保护社会公共利益», .«为保护其他用户合法权益»] },
    express .provider .permission .user [.«代付相应款项»] { required := [.«符合本项支付条件», .«余额或保证金不足»] },
    express .provider .noDuty .user [.«代付相应款项»] { required := [.«符合本项支付条件», .«余额或保证金不足»] },
    express .user .duty .provider [.«返还垫款并赔偿平台全部损失»] { required := [.«平台已垫付»] }]

-- 跨约抵减 · 应支付所述赔偿时，平台有权指示支付宝划扣赔偿款
def paragraph_10287 : Clause :=
  clause 10287 "9.3.4" "aee5f3682445e18b" [
    express .provider .power .user [.«指示支付宝划扣赔偿款»] { required := [.«应支付所述赔偿»] },
    express .provider .power .user [.«抵减其他协议款项及权益», .«继续追偿»]
      { required := [.«应支付所述赔偿», .«支付宝款项不足»] },
    express .group .power .user [.«抵减其他协议款项及权益», .«继续追偿»]
      { required := [.«属相应关联公司», .«应支付所述赔偿», .«支付宝款项不足»] }]
    (needs := ["其他协议"])

-- 平台赔偿 · 平台违约致用户受损，平台故意或平台重大过失时，平台承担的责任为以直接实际损失计算赔偿
def paragraph_10408 : Clause :=
  clause 10408 "9.3.5" "aff4d5a621da58c7" [
    express .provider .liability .user [.«以直接实际损失计算赔偿»]
      { required := [.«平台违约致用户受损»],
        alternatives := [.«平台故意», .«平台重大过失»] }]

-- 商业贿赂 · 提前通知单列
def paragraph_10478 : Clause :=
  clause 10478 "9.4.1" "a57bb52785418aae" [
    express .provider .power .user [.«认定商业贿赂», .«依规则处理»]
      { required := [.«向平台或关联方雇员顾问等提供明显超出正常洽谈利益»] },
    express .provider .power .user [.«终止所有合作», .«依经济商誉损失计收违约金或赔偿金»]
      { required := [.«构成商业贿赂», .«已提前通知»] }]
    (needs := ["1688平台规则"])

-- 向外关联 · 因严重违约已终止本协议且维护平台秩序及保护其他用户权益时，平台有权中止或终止其他协议合作
def paragraph_10656 : Clause :=
  clause 10656 "9.4.2" "fb964a9e7d2cfda0" [
    express .provider .power .user [.«中止或终止其他协议合作»]
      { required := [.«因严重违约已终止本协议», .«维护平台秩序及保护其他用户权益»] },
    express .group .power .user [.«中止或终止其他协议合作»]
      { required := [.«属相应关联公司», .«因严重违约已终止本协议», .«维护平台秩序及保护其他用户权益»] },
    express .provider .duty .user [.«按约有效通知»] { required := [.«已采取关联处理»] }] (needs := ["其他合作协议"])

-- 向内关联 · 相关协议明确关联约定且收到指令且维护平台秩序及保护其他用户权益时，平台有权中止或终止本协议
def paragraph_10762 : Clause :=
  clause 10762 "9.4.3" "828f3fe72a4f4f2f" [
    express .provider .power .user [.«中止或终止本协议»]
      { required := [.«相关协议明确关联约定», .«收到指令», .«维护平台秩序及保护其他用户权益»] },
    express .provider .duty .user [.«按约有效通知»]
      { required := [.«依外部指令进行关联处理»] }]
    (needs := ["与平台关联公司支付宝等所签协议"])

-- 系统与内容 · 排除服务方或关联方许可时，任何人不得扫描探测平台系统、擅自获取使用平台内容
def paragraph_10895 : Clause :=
  clause 10895 "9.4.4" "39962c98cb888a8e" [
    express .anyone .ban .provider [.«扫描探测平台系统», .«擅自获取使用平台内容»]
      { excluded := [.«服务方或关联方许可»] } (ways := [.direct, .authorize, .assist])]

-- 软件限制 · 用户不得逆向反编译反汇编篡改提取底层组件、绕过平台安全措施
def paragraph_11066 : Clause :=
  clause 11066 "9.4.5" "20b83d39d83613a7" [
    express .user .ban .provider [.«逆向反编译反汇编篡改提取底层组件», .«绕过平台安全措施»]]

-- 自动化使用 · 许可和完成评估对接缺一均在禁令内，工具方另有身份和核验要求
def paragraph_11160 : Clause :=
  clause 11160 "9.4.6" "ddce3e156f624235" [
    express .user .ban .provider [.«第三方智能体或自动化程序访问调用操作产品服务»]
      { excluded := [.«事先明确书面许可»] } (ways := [.direct, .allow]),
    express .user .ban .provider [.«第三方智能体或自动化程序访问调用操作产品服务»]
      { excluded := [.«完成必要安全合规评估»] } (ways := [.direct, .allow]),
    express .user .ban .provider [.«第三方智能体或自动化程序访问调用操作产品服务»]
      { excluded := [.«完成技术对接»] } (ways := [.direct, .allow]),
    express .external .ban .provider [.«隐匿或伪装身份及授权状态», .«规避突破校验或安全措施»]
      { required := [.«第三方智能体或自动化程序»] },
    express .external .duty .provider [.«如实配合响应»] { required := [.«第三方智能体或自动化程序», .«触发安全校验»] },
    express .provider .power .user [.«依法依约采取必要技术限制及风险处置», .«追责并主张损失»]
      { required := [.«漠视并违反自动化要求»] }]
    (needs := ["平台协议及规则"])

-- 修订 · 法规变化或维护秩序及用户权益需要时，平台有权不时修改主协议或补充协议
def paragraph_11521 : Clause :=
  clause 11521 "10.1" "ae146128f924befe" [
    express .provider .power .user [.«不时修改主协议或补充协议»] { alternatives := [.«法规变化», .«维护秩序及用户权益需要»] },
    express .provider .duty .user [.«依法按约有效通知»] { required := [.«已变更协议»] }]

-- 异议处理 · 不同意变更且变更生效前时，用户可反馈意见
def paragraph_11620 : Clause :=
  clause 11620 "10.2" "cfeee50794afdbf7" [
    express .user .permission .provider [.«反馈意见»] { required := [.«不同意变更», .«变更生效前»] },
    express .provider .power .user [.«酌情调整变更»] { required := [.«已采纳反馈»] },
    express .user .duty .provider [.«停止使用1688服务»] { required := [.«变更已生效», .«仍不同意变更»] },
    express .user .effect .provider [.«变更对本人不生效»] { required := [.«变更已生效», .«仍不同意变更»] },
    express .user .effect .provider [.«视为同意变更»] { required := [.«变更已生效», .«继续使用»] }]

-- 联系方式 · 注册并接受服务时，用户应提供真实有效联系方式
def paragraph_11799 : Clause :=
  clause 11799 "@11799" "bfb86500a3c60761" [
    express .user .duty .provider [.«提供真实有效联系方式»] { required := [.«注册并接受服务»] },
    express .user .duty .provider [.«及时更新联系方式»] { required := [.«联系方式变化»] },
    express .user .duty .provider [.«保持可联系»]]

-- 账号通知 · 生成接收消息账号时，平台对应的效果为会员及子账号是有效联系方式
def paragraph_11907 : Clause :=
  clause 11907 "@11907" "6415c97d7a2d3447" [
    express .provider .effect .user [.«会员及子账号是有效联系方式»] { required := [.«生成接收消息账号»] }]

-- 通知送达 · 发出通知时，平台应向一个或多个所列联系方式送达
def paragraph_11979 : Clause :=
  clause 11979 "@11979" "7cbef87867e09367" [
    express .provider .duty .user [.«向一个或多个所列联系方式送达»] { required := [.«发出通知»] },
    express .user .duty .provider [.«及时关注通知»]]

-- 营销退订 · 用户可以注册手机邮箱获取促销广告
def paragraph_12052 : Clause :=
  clause 12052 "@12052" "92c76ddf1dd3bb7b" [
    express .user .permission .provider [.«以注册手机邮箱获取促销广告»],
    express .user .permission .provider [.«使用退订功能»] { required := [.«不愿接收商业信息»] }]

-- 平台通知 · 依约电子书面通知且发送成功时，平台对应的效果为视为平台通知送达
def paragraph_12151 : Clause :=
  clause 12151 "11.2.1" "2d025eb990888aa1" [
    express .provider .effect .user [.«视为平台通知送达»] { required := [.«依约电子书面通知», .«发送成功»] },
    express .provider .effect .user [.«视为平台通知送达»]
      { required := [.«按提供地址交邮», .«交邮后满五个自然日»] }] (sources := [11907])

-- 司法送达 · 限于文本约定
def paragraph_12317 : Clause :=
  clause 12317 "11.2.2" "a69adba0d53d1ff1" [
    express .authority .permission .user [.«按登记更新联系方式电子送达或邮寄»] { required := [.«平台交易纠纷»] },
    express .user .effect .provider [.«指定注册更新联系方式和旺旺号及法定或提供的有效地址»] { required := [.«平台交易纠纷»] },
    express .authority .effect .user [.«按约发出视为送达»] { required := [.«平台交易纠纷», .«向指定联系方式发出法律文书»] }]

-- 多路送达 · 平台交易纠纷时，有权机关可采用一种或多种约定方式
def paragraph_12553 : Clause :=
  clause 12553 "11.2.2@12553" "5076e1ccded5e1fd" [
    express .authority .permission .user [.«采用一种或多种约定方式»] { required := [.«平台交易纠纷»] },
    express .authority .effect .user [.«多路取最早送达时间»]
      { required := [.«平台交易纠纷», .«已采用多路送达»] }] (sources := [12317])

-- 适用阶段 · 平台交易纠纷时，用户对应的效果为送达约定适用于各司法阶段
def paragraph_12622 : Clause :=
  clause 12622 "11.2.2@12622" "14f847e72dd85150" [
    express .user .effect .provider [.«送达约定适用于各司法阶段»]
      { required := [.«平台交易纠纷»] }] (sources := [12317])

-- 实时维护 · 用户应保证法律文书联系方式准确有效实时更新
def paragraph_12678 : Clause :=
  clause 12678 "11.2.2@12678" "d5e27841a65b6a86" [
    express .user .duty .provider [.«保证法律文书联系方式准确有效实时更新»],
    express .user .liability .provider [.«承担法律文书迟延或无法送达的相应后果»]
      { required := [.«未能及时或有效送达»],
        alternatives := [.«因联系方式不确切», .«因未及时告知变更»] }] (sources := [12317])

-- 用户终止 · 分三项独立路径
def paragraph_12792 : Clause :=
  clause 12792 "12.1.1" "a3379e3fa05bb117" [] (reason := "分三项独立路径")

-- 注销 · 满足平台注销条件且自助注销账户时，用户有权终止协议
def paragraph_12817 : Clause :=
  clause 12817 "12.1.1.(一)" "d234c3c58c7621ab" [
    express .user .power .provider [.«终止协议»]
      { required := [.«满足平台注销条件», .«自助注销账户»] }] (sources := [12792])
    (needs := ["1688账户注销条件"])

-- 拒绝修订 · 变更生效前且停止使用且明示拒绝变更时，用户有权终止协议
def paragraph_12857 : Clause :=
  clause 12857 "12.1.1.(二)" "f98c5ba31d4d0255" [
    express .user .power .provider [.«终止协议»]
      { required := [.«变更生效前», .«停止使用», .«明示拒绝变更»] }] (sources := [12792])

-- 明示退出 · 明示不愿继续使用且符合平台终止条件时，用户有权终止协议
def paragraph_12892 : Clause :=
  clause 12892 "12.1.1.(三)" "30eb88bc6d922fdc" [
    express .user .power .provider [.«终止协议»]
      { required := [.«明示不愿继续使用», .«符合平台终止条件»] }] (sources := [12792])
    (needs := ["1688终止条件"])

-- 平台终止 · 按约定有效方式通知
def paragraph_12930 : Clause :=
  clause 12930 "12.1.2" "08dcbcc9741a4381" [] (reason := "按约定有效方式通知")

-- 实名失效 · 实名身份无效或实名主体不再合法存续或无法有效核实实名时，平台有权通知终止协议
def paragraph_12971 : Clause :=
  clause 12971 "12.1.2.(一)" "1d56a7beb8fffeaa" [
    express .provider .power .user [.«通知终止协议»]
      { alternatives := [.«实名身份无效», .«实名主体不再合法存续», .«无法有效核实实名»] }] (sources := [12930])

-- 违约 · 用户违约且依违约条款终止时，平台有权通知终止协议
def paragraph_13000 : Clause :=
  clause 13000 "12.1.2.(二)" "9aff16a17f88dc8c" [
    express .provider .power .user [.«通知终止协议»]
      { required := [.«用户违约», .«依违约条款终止»] }] (sources := [12930])

-- 违规关闭 · 盗号违禁欺诈售假扰序或不当牟利等且因此依规则关闭账户时，平台有权通知终止协议
def paragraph_13030 : Clause :=
  clause 13030 "12.1.2.(三)" "3222be3bc7267810" [
    express .provider .power .user [.«通知终止协议»]
      { required := [.«盗号违禁欺诈售假扰序或不当牟利等», .«因此依规则关闭账户»] }] (sources := [12930])
    (needs := ["1688平台规则"])

-- 再犯关闭 · 其他多次违规且情节严重且因此依规则关闭账户时，平台有权通知终止协议
def paragraph_13100 : Clause :=
  clause 13100 "12.1.2.(四)" "08e10278044f9d4a" [
    express .provider .power .user [.«通知终止协议»]
      { required := [.«其他多次违规», .«情节严重», .«因此依规则关闭账户»] }] (sources := [12930])
    (needs := ["1688平台规则"])

-- 回收 · 依协议实际回收账户时，平台有权通知终止协议
def paragraph_13160 : Clause :=
  clause 13160 "12.1.2.(五)" "2db0374d14d99b68" [
    express .provider .power .user [.«通知终止协议»] { required := [.«依协议实际回收账户»] }] (sources := [12930])

-- 跨平台行为 · 支付宝或阿里平台内，欺诈或发布或销售假冒伪劣侵权商品或侵害他人合法权益或其他严重违法违约时，平台有权通知终止协议
def paragraph_13182 : Clause :=
  clause 13182 "12.1.2.(六)" "18e6583366dd18a4" [
    express .provider .power .user [.«通知终止协议»]
      { required := [.«支付宝或阿里平台内»],
        alternatives := [.«欺诈», .«发布或销售假冒伪劣侵权商品», .«侵害他人合法权益», .«其他严重违法违约»] }] (sources := [1226, 12930])

-- 严重风险 · 平台有合理理由相信可能致相关方严重损害或法律责任时，平台有权通知终止协议
def paragraph_13236 : Clause :=
  clause 13236 "12.1.2.(七)" "723652d145a2db3d" [
    express .provider .power .user [.«通知终止协议»]
      { required := [.«平台有合理理由相信可能致相关方严重损害或法律责任»] }] (sources := [12930])

-- 其他情形 · 其他应当终止服务的情况时，平台有权通知终止协议
def paragraph_13293 : Clause :=
  clause 13293 "12.1.2.(八)" "73cd401de3754f3a" [
    express .provider .power .user [.«通知终止协议»]
      { required := [.«其他应当终止服务的情况»] }] (sources := [12930])

-- 信息披露 · 协议终止，排除法律另有明确规定时，平台无须向用户或其指定方披露账户信息
def paragraph_13323 : Clause :=
  clause 13323 "12.2.1" "5cab3253847a7e51" [
    express .provider .noDuty .user [.«向用户或其指定方披露账户信息»]
      { required := [.«协议终止»],
        excluded := [.«法律另有明确规定»] }]

-- 存续权限 · 列举终止后仍有的权利
def paragraph_13377 : Clause :=
  clause 13377 "12.2.2" "95f5c9c43dc0e190" [] (reason := "列举终止后仍有的权利")

-- 信息留存 · 协议终止且信息留存平台时，平台可继续保存第八条信息
def paragraph_13404 : Clause :=
  clause 13404 "12.2.2.(一)" "66add8f23195069d" [
    express .provider .permission .user [.«继续保存第八条信息»]
      { required := [.«协议终止», .«信息留存平台»] }] (sources := [13377])

-- 过往追责 · 协议终止且存在过往违约时，平台有权继续追究违约责任
def paragraph_13437 : Clause :=
  clause 13437 "12.2.2.(二)" "6167264d602de414" [
    express .provider .power .user [.«继续追究违约责任»]
      { required := [.«协议终止», .«存在过往违约»] }] (sources := [13377])

-- 订单存续 · 协议终止且存续期间订单时，平台有权通知交易相对方、依相对方意愿决定是否关闭订单
def paragraph_13472 : Clause :=
  clause 13472 "12.2.3" "5db61419b449b52d" [
    express .provider .power .user [.«通知交易相对方», .«依相对方意愿决定是否关闭订单»]
      { required := [.«协议终止», .«存续期间订单»] },
    express .user .duty .otherUser [.«继续履行协议及订单»]
      { required := [.«协议终止», .«存续期间订单», .«相对方要求继续履行»] },
    express .user .liability .provider [.«承担由此损失或额外费用»]
      { required := [.«协议终止», .«存续期间订单», .«相对方要求继续履行»] }]

-- 外链 · 平台可提供其他网站资源链接
def paragraph_13609 : Clause :=
  clause 13609 "@13609" "3705665a241eb4d3" [
    express .provider .permission .user [.«提供其他网站资源链接»],
    express .external .permission .user [.«提供其他网站资源链接»],
    express .provider .disclaimer .user [.«外站可用性与内容产品责任»],
    express .provider .effect .user [.«外链不表示认可»],
    express .provider .disclaimer .user [.«依赖外站所致直接间接损失»]
      { required := [.«因使用或信赖外在资源致损或主张致损»],
        excluded := [.«法律明确平台应担责»] }]

-- 适用法 · 双方对应的效果为适用中国大陆法律
def paragraph_13864 : Clause :=
  clause 13864 "14.1" "74895272b2fa1832" [
    express .parties .effect .provider [.«适用中国大陆法律»],
    express .parties .effect .provider [.«参照商业或行业惯例»] { excluded := [.«法律有相关规定»] }]

-- 独立关系 · 双方对应的效果为独立订约不创设代理合伙合营雇佣等关系
def paragraph_13934 : Clause :=
  clause 13934 "14.2" "0c3bf9111d25efaa" [
    express .parties .effect .provider [.«独立订约不创设代理合伙合营雇佣等关系»]]

-- 权义转让 · 经营需要，排除双方另有约定时，平台有权转让部分或全部权利义务
def paragraph_13995 : Clause :=
  clause 13995 "14.3" "9324605934e0bab6" [
    express .provider .power .user [.«转让部分或全部权利义务»]
      { required := [.«经营需要»],
        excluded := [.«双方另有约定»] },
    express .provider .duty .user [.«依法按约合理提前通知»]
      { required := [.«经营需要», .«拟转让协议权义»],
        excluded := [.«双方另有约定»] }]
    (needs := ["双方另行约定"])

-- 争议管辖 · 协议或服务相关争议时，双方对应的效果为双方协商
def paragraph_14078 : Clause :=
  clause 14078 "14.4" "dd9cf0cd578aac07" [
    express .parties .effect .provider [.«双方协商»] { required := [.«协议或服务相关争议»] },
    express .parties .permission .authority [.«向被告住所地法院起诉»] { required := [.«协议或服务相关争议», .«协商不成»] }]

-- 可分与弃权 · 被裁无效或被裁不可强制执行时，双方对应的效果为撤销涉案条款
def paragraph_14148 : Clause :=
  clause 14148 "14.5" "a4f64fc818aaac30" [
    express .parties .effect .provider [.«撤销涉案条款»] { alternatives := [.«被裁无效», .«被裁不可强制执行»] },
    express .parties .duty .provider [.«遵守执行其余条款»] { alternatives := [.«被裁无效», .«被裁不可强制执行»] },
    express .provider .effect .user [.«标题不影响解释», .«未行动不放弃追究后续类似违约权»]]

-- 竞争规范 · 双方应遵守竞争法规自愿公平诚信维护秩序
def paragraph_14295 : Clause :=
  clause 14295 "14.6" "cfbf66f06a2a28da" [
    express .parties .duty .provider [.«遵守竞争法规自愿公平诚信维护秩序»],
    express .user .permission .provider [.«通过监督邮箱反映问题»] { required := [.«发现平台员工涉嫌违反竞争法»] },
    express .provider .duty .user [.«保密客观调查处理»] { required := [.«收到竞争问题举报»] }]

def agreement : Agreement where
  version := "alibaba-ali1688-services-cn-583f9e7e6c7ae460"
  operator := "杭州阿里巴巴广告有限公司，境外另由新加坡主体独立签约"
  clauses := [
    paragraph_47, paragraph_58, paragraph_251, paragraph_485,
    paragraph_548, paragraph_626, paragraph_783, paragraph_918,
    paragraph_999, paragraph_1037, paragraph_1118, paragraph_1226,
    paragraph_1415, paragraph_1455, paragraph_1580, paragraph_1624,
    paragraph_1794, paragraph_1992, paragraph_2072, paragraph_2231,
    paragraph_2421, paragraph_2585, paragraph_2742, paragraph_2809,
    paragraph_2864, paragraph_2894, paragraph_2952, paragraph_2979,
    paragraph_3145, paragraph_3328, paragraph_3418, paragraph_3581,
    paragraph_3659, paragraph_3834, paragraph_3940, paragraph_3988,
    paragraph_4054, paragraph_4119, paragraph_4140, paragraph_4212,
    paragraph_4280, paragraph_4293, paragraph_4314, paragraph_4371,
    paragraph_4553, paragraph_4636, paragraph_4699, paragraph_4720,
    paragraph_4866, paragraph_5034, paragraph_5242, paragraph_5287,
    paragraph_5360, paragraph_5488, paragraph_5670, paragraph_5815,
    paragraph_5869, paragraph_5884, paragraph_5906, paragraph_5920,
    paragraph_5952, paragraph_5966, paragraph_6234, paragraph_6366,
    paragraph_6634, paragraph_6806, paragraph_6888, paragraph_7017,
    paragraph_7101, paragraph_7190, paragraph_7228, paragraph_7260,
    paragraph_7316, paragraph_7582, paragraph_7731, paragraph_7925,
    paragraph_7945, paragraph_8131, paragraph_8150, paragraph_8183,
    paragraph_8198, paragraph_8222, paragraph_8246, paragraph_8270,
    paragraph_8298, paragraph_8319, paragraph_8350, paragraph_8380,
    paragraph_8463, paragraph_8527, paragraph_8586, paragraph_8650,
    paragraph_8929, paragraph_9078, paragraph_9095, paragraph_9120,
    paragraph_9141, paragraph_9286, paragraph_9393, paragraph_9541,
    paragraph_9654, paragraph_9730, paragraph_9817, paragraph_9847,
    paragraph_9889, paragraph_9999, paragraph_10013, paragraph_10098,
    paragraph_10287, paragraph_10408, paragraph_10478, paragraph_10656,
    paragraph_10762, paragraph_10895, paragraph_11066, paragraph_11160,
    paragraph_11521, paragraph_11620, paragraph_11799, paragraph_11907,
    paragraph_11979, paragraph_12052, paragraph_12151, paragraph_12317,
    paragraph_12553, paragraph_12622, paragraph_12678, paragraph_12792,
    paragraph_12817, paragraph_12857, paragraph_12892, paragraph_12930,
    paragraph_12971, paragraph_13000, paragraph_13030, paragraph_13100,
    paragraph_13160, paragraph_13182, paragraph_13236, paragraph_13293,
    paragraph_13323, paragraph_13377, paragraph_13404, paragraph_13437,
    paragraph_13472, paragraph_13609, paragraph_13864, paragraph_13934,
    paragraph_13995, paragraph_14078, paragraph_14148, paragraph_14295]

end Lean4Terms.Corporations.Alibaba.Ali1688.CN.Services.Updated20261212H583f9e7e
