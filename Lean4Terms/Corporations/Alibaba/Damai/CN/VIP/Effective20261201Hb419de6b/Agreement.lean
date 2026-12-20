import Lean4Terms.Domains.Terms.Agreement

namespace Lean4Terms.Corporations.Alibaba.Damai.CN.VIP.Effective20261201Hb419de6b

open Lean4Terms.Agreements

-- 索引 · 双方对应的效果为索引不限制解释
def paragraph_63 : Clause :=
  clause 63 "@63" "b4a558db03a8f9ff" [
    express .parties .effect .provider [.«索引不限制解释»],
    express .user .advice .provider [.«阅读条文»]]

-- 提示 · 用户应点击前阅读理解并重点关注免责等
def paragraph_137 : Clause :=
  clause 137 "@137" "c354e89d86e4f379" [
    express .user .duty .provider [.«点击前阅读理解并重点关注免责等»],
    express .provider .duty .user [.«粗体下划线提示免责限制»],
    express .user .permission .provider [.«客服咨询»] { required := [.«有疑问»] }]

-- 签约 · 按提示阅读同意且完成全部开通程序时，用户对应的效果为视为接受并成为会员
def paragraph_284 : Clause :=
  clause 284 "@284" "a7373487ddb2fbf1" [
    express .user .effect .provider [.«视为接受并成为会员»] { required := [.«按提示阅读同意», .«完成全部开通程序»] },
    express .user .duty .provider [.«立即停止开通»] { required := [.«不同意任一项»] }]

-- 范围 · 双方对应的效果为补充大麦淘票票主协议并纳入已公示通用规则与会员规则同效
def paragraph_427 : Clause :=
  clause 427 "@427" "4b21b8dc508e920b" [
    express .parties .effect .provider [.«补充大麦淘票票主协议并纳入已公示通用规则与会员规则同效»],
    express .provider .duty .user [.«新服务规则依法公布»]
      { required := [.«未来新增规则»] }]
    (needs := ["大麦用户服务协议@ADM", "淘票票用户服务协议@ATPP", "会员中心说明"])

-- 定义 · 签署并依流程取得资格时，用户对应的效果为依开通展示规则获得联合会员资格
def paragraph_661 : Clause :=
  clause 661 "1" "69fa37bd22f8eb24" [
    express .user .effect .provider [.«依开通展示规则获得联合会员资格»]
      { required := [.«签署并依流程取得资格»] }]
    (needs := ["开通流程"])

-- 主体 · 两家公司可单独或共同提供服务
def paragraph_772 : Clause :=
  clause 772 "2" "434149221135029c" [] (reason := "两家公司可单独或共同提供服务")

-- 权益 · 用户可双端会员中心查看特定优惠积分服务权益
def paragraph_852 : Clause :=
  clause 852 "3" "f21f3326eb08496a" [
    express .user .permission .provider [.«双端会员中心查看特定优惠积分服务权益»],
    express .provider .possibility .user [.«不定期更新权益»]]

-- 旧权益 · 升级前享有相应权益时，平台应升级时保留或平移原权益至相应有效期结束
def paragraph_1043 : Clause :=
  clause 1043 "1@1043" "876dcf393c1aab6f" [
    express .provider .duty .user [.«升级时保留或平移原权益至相应有效期结束»] { required := [.«升级前享有相应权益»] }]

-- 能力 · 开通大麦VIP或使用大麦VIP时，用户应始终具备完全能力及签约履约实际能力
def paragraph_1121 : Clause :=
  clause 1121 "2@1121" "90346ccf34299fa3" [
    express .user .duty .provider [.«始终具备完全能力及签约履约实际能力»]
      { alternatives := [.«开通大麦VIP», .«使用大麦VIP»] }]

-- 跨端 · 用户应开通前完成任一端注册登录
def paragraph_1196 : Clause :=
  clause 1196 "3@1196" "02a0b968295cc637" [
    express .user .duty .provider [.«开通前完成任一端注册登录»],
    express .user .permission .provider [.«淘票票登录绑定并授权交易信息»] { required := [.«需要共同计算»] },
    express .provider .permission .user [.«共享交易信息»]
      { required := [.«已绑定大麦淘票票», .«已授权交易信息»],
        alternatives := [.«计算会员进度», .«享有兑换积分»] },
    express .provider .ban .user [.«共享数据另用»]
      { required := [.«已绑定大麦淘票票», .«已授权交易信息»],
        excluded := [.«计算会员进度», .«享有兑换积分»] },
    express .user .effect .provider [.«点击不代表即时开通»] { required := [.«点击确认»] },
    express .user .effect .provider [.«取得相应会员等级»]
      { required := [.«符合升级规则», .«完成全部开通程序»] }]
    (needs := ["会员升级规则"])

-- 积分 · 参与消费或写影评演出评价或签到或其他合规积分活动时，用户可按规则获取积分
def paragraph_1481 : Clause :=
  clause 1481 "3@1481" "22223d3d81f310bf" [
    express .user .permission .provider [.«按规则获取积分»]
      { alternatives := [.«参与消费», .«写影评演出评价», .«签到», .«其他合规积分活动»] },
    express .user .permission .provider [.«使用积分兑换»] { required := [.«大麦VIP会员», .«有效积分»] },
    express .user .effect .provider [.«无法使用积分»] { excluded := [.«大麦VIP会员»] },
    express .provider .priority .user [.«渠道计算时间限额»] (takesPriority := ["会员规则与中心公示"]),
    express .user .effect .provider [.«取得日起十二个月有效»]
      { required := [.«消费评价签到等积分»],
        excluded := [.«平台活动积分»] },
    express .provider .priority .user [.«活动积分有效期»]
      { required := [.«平台活动积分»] }
      (takesPriority := ["活动规则"]),
    express .provider .effect .user [.«自动失效不可恢复»] { required := [.«到期未使用积分»] },
    express .provider .duty .user [.«到期前适当提醒»]
      { required := [.«积分将到期»] }]
    (needs := ["会员规则与中心公示", "活动规则"])

-- 成长 · 票类订单且观影演出已完成且实付为正时，用户可获得成长值
def paragraph_1769 : Clause :=
  clause 1769 "3@1769" "e4572c4be30b08d9" [
    express .user .permission .provider [.«获得成长值»] { required := [.«票类订单», .«观影演出已完成», .«实付为正»] },
    express .user .effect .provider [.«不获得成长值»] { required := [.«非票类商品»] }]

-- 比例 · 演唱会订单且观影演出已完成且实付为正时，平台对应的效果为成长值按实付百分之十五
def paragraph_1869 : Clause :=
  clause 1869 "3@1869" "7d30a5716215206d" [
    express .provider .effect .user [.«成长值按实付百分之十五»]
      { required := [.«演唱会订单», .«观影演出已完成», .«实付为正»] },
    express .provider .effect .user [.«成长值按实付百分之二十»]
      { required := [.«观影演出已完成», .«实付为正»],
        alternatives := [.«音乐节订单», .«Livehouse订单»] },
    express .provider .effect .user [.«成长值按实付百分之四十»]
      { required := [.«观影演出已完成», .«实付为正»],
        alternatives := [.«剧场订单», .«体育比赛订单», .«旅游订单», .«其他未列票务订单»] },
    express .provider .effect .user [.«成长值按实付百分之百»]
      { required := [.«观影演出已完成», .«实付为正»],
        alternatives := [.«展览订单», .«电影订单»] },
    express .provider .effect .user [.«成长值向下取整至个位», .«发放起三百六十五天有效»] { required := [.«计成长值»] },
    express .provider .effect .user [.«不获得成长值»] { required := [.«零元订单»] },
    express .provider .effect .user [.«视为完成观影演出»] { required := [.«购买场次结束»], excluded := [.«已退票»] },
    express .provider .effect .user [.«完成观影演出后发放»]
      { required := [.«观影演出已完成», .«计成长值»],
        excluded := [.«延期计入项目»] }]

-- 等待期 · 延期计入项目且购买场次结束且实付为正，排除计入前已退时，平台应场次结束后第四十六日计入并发放
def paragraph_2214 : Clause :=
  clause 2214 "3@2214" "a25f84ada54b99dc" [
    express .provider .duty .user [.«场次结束后第四十六日计入并发放»]
      { required := [.«延期计入项目», .«购买场次结束», .«实付为正»],
        excluded := [.«计入前已退»] },
    express .provider .effect .user [.«不再计算成长值»]
      { required := [.«延期计入项目», .«计入前已退»] }] (sources := [1869])

-- 随时退 · 演出类且支持随时退时，平台对应的效果为延期计入
def paragraph_2278 : Clause :=
  clause 2278 "3(1)" "f7493de2ae643a4b" [
    express .provider .effect .user [.«延期计入»]
      { required := [.«演出类», .«支持随时退»] }] (sources := [2214])

-- 特定品类 · 演出演艺或景点门票，支持随时退或支持条件退时，平台对应的效果为延期计入
def paragraph_2297 : Clause :=
  clause 2297 "3(2)" "26a03789085d7269" [
    express .provider .effect .user [.«延期计入»]
      { required := [.«演出演艺或景点门票»],
        alternatives := [.«支持随时退», .«支持条件退»] }] (sources := [2214])

-- 退票 · 成长值已入账或发放，整单退票或部分退票时，平台对应的效果为相应扣回成长值
def paragraph_2334 : Clause :=
  clause 2334 "3@2334" "409f1e6940e90177" [
    express .provider .effect .user [.«相应扣回成长值»]
      { required := [.«成长值已入账或发放»],
        alternatives := [.«整单退票», .«部分退票»] },
    express .provider .duty .user [.«按规则重算等级调整身份及权益»] { required := [.«扣回后滚动累计变化»] },
    express .provider .effect .user [.«退票扣回及等级变化不属违约»]
      { required := [.«用户自身原因退票»] }]
    (needs := ["第三条第一款"])

-- 定级 · 近三百六十五天成长至少一时，用户对应的效果为可达白银
def paragraph_2482 : Clause :=
  clause 2482 "3@2482" "51b8dd434e935155" [
    express .user .effect .provider [.«可达白银»] { required := [.«近三百六十五天成长至少一»] },
    express .user .effect .provider [.«可达黄金»] { required := [.«近三百六十五天成长至少一百六十»] },
    express .user .effect .provider [.«可达铂金»] { required := [.«近三百六十五天成长至少四百»] },
    express .user .effect .provider [.«可达黑钻»] { required := [.«近三百六十五天成长至少八百»] },
    express .user .effect .provider [.«可达星钻»] { required := [.«近三百六十五天成长至少一千六百»] }]

-- 迁移 · 本次会员体系升级时，平台应重算所有用户成长值并确保原等级不降
def paragraph_2685 : Clause :=
  clause 2685 "3@2685" "82ea9e9e605b128f" [
    express .provider .duty .user [.«重算所有用户成长值并确保原等级不降»] { required := [.«本次会员体系升级»] }]

-- 原普通 · 本次会员体系升级且原普通会员，达黑钻或达星钻时，平台对应的效果为赋相应等级至次年末
def paragraph_2739 : Clause :=
  clause 2739 "3(1)@2739" "71fe14c395256a27" [
    express .provider .effect .user [.«赋相应等级至次年末»]
      { required := [.«本次会员体系升级», .«原普通会员»],
        alternatives := [.«达黑钻», .«达星钻»] },
    express .provider .effect .user [.«赋铂金取次年末与原有效期较长»]
      { required := [.«本次会员体系升级», .«原普通会员», .«重算为铂金»] },
    express .provider .effect .user [.«赋铂金沿用旧期限»]
      { required := [.«本次会员体系升级», .«原普通会员», .«未达铂金»] }] (sources := [2685])

-- 原黑钻 · 本次会员体系升级且原黑钻会员且达星钻时，平台对应的效果为赋星钻至次年末
def paragraph_2876 : Clause :=
  clause 2876 "3(2)@2876" "b9d10176ca05b787" [
    express .provider .effect .user [.«赋星钻至次年末»] { required := [.«本次会员体系升级», .«原黑钻会员», .«达星钻»] },
    express .provider .effect .user [.«赋黑钻取次年末与原有效期较长»]
      { required := [.«本次会员体系升级», .«原黑钻会员», .«重算为黑钻»] },
    express .provider .effect .user [.«赋黑钻沿用旧期限»]
      { required := [.«本次会员体系升级», .«原黑钻会员», .«未达黑钻»] }] (sources := [2685])

-- 解绑 · 交易共享已授权，排除自首次授权起本年已授权并撤回两次时，用户可在大麦账号安全第三方设置撤回
def paragraph_3001 : Clause :=
  clause 3001 "4" "2b5697751e51fbf9" [
    express .user .permission .provider [.«在大麦账号安全第三方设置撤回»]
      { required := [.«交易共享已授权»],
        excluded := [.«自首次授权起本年已授权并撤回两次»] },
    express .provider .duty .user [.«停止共享», .«各端按订单重算身份», .«按原取得渠道划分积分权益»]
      { required := [.«完成撤回»] },
    express .user .effect .provider [.«自首次授权起每年仅可授权并撤回两次»],
    express .user .possibility .provider [.«含保级身份变化或失效»]
      { required := [.«解绑完成»] }] (sources := [1196])

-- 费用 · 权益调整或市场业务发展时，平台可能调整开通费、提供可能收费的增值服务
def paragraph_3213 : Clause :=
  clause 3213 "5" "3b9b64b625211d06" [
    express .provider .possibility .user [.«调整开通费», .«提供可能收费的增值服务»]
      { alternatives := [.«权益调整», .«市场业务发展»] },
    express .provider .effect .user [.«调整公布日起生效»] { required := [.«调整开通费»] },
    express .provider .effect .user [.«已开通服务不受影响»]
      { required := [.«调整前已开通»],
        excluded := [.«到期后重开»] },
    express .user .duty .provider [.«按调整后标准付费»] { required := [.«到期后重开», .«调整已生效»] },
    express .provider .duty .user [.«适当通知»] { required := [.«费用调整或推出增值»] },
    express .user .permission .provider [.«拒绝收费增值»]]

-- 公开 · 开通成功且会员有效期内时，平台对应的效果为平台内向公众展示会员标识
def paragraph_3403 : Clause :=
  clause 3403 "6" "958d61fdf3aee058" [
    express .provider .effect .user [.«平台内向公众展示会员标识»] { required := [.«开通成功», .«会员有效期内»] }]

-- 定级途径 · 平台对应的效果为五档可自然或购卡定级
def paragraph_3507 : Clause :=
  clause 3507 "1@3507" "fd35902ed3c5acd4" [
    express .provider .effect .user [.«五档可自然或购卡定级»]]

-- 自然 · 平台对应的效果为逐日滚动累计三百六十五天并排除退票扣回
def paragraph_3566 : Clause :=
  clause 3566 "1.(一)" "5f6dcbfbe6cd6f0a" [
    express .provider .effect .user [.«逐日滚动累计三百六十五天并排除退票扣回»],
    express .provider .effect .user [.«符合条件当日升级»] { required := [.«当日达到更高等级»] },
    express .provider .effect .user [.«取得或升级起保级至次年末»] { required := [.«自然定级»] },
    express .provider .duty .user [.«按实际成长值重新定级»]
      { required := [.«十二月三十一日二十四时», .«保级期届满», .«不再符合原等级或以上»] }] (sources := [2482, 2334])

-- 购卡 · 速通卡已生效时，用户对应的效果为速通卡生效日起取得页面等级和周期
def paragraph_3774 : Clause :=
  clause 3774 "1.(二)" "642de06b6605e3dc" [
    express .user .effect .provider [.«速通卡生效日起取得页面等级和周期»] { required := [.«速通卡已生效»] },
    express .provider .effect .user [.«年度重定不影响卡内身份权益»]
      { required := [.«速通卡周期内»] }]
    (needs := ["售卖页面"])

-- 并存 · 自然购卡身份并存且两者等级不同时，平台对应的效果为享较高等级及期限并顺延较低等级至高等级到期起续算
def paragraph_3868 : Clause :=
  clause 3868 "1.(三)" "ac90f07867534b99" [
    express .provider .effect .user [.«享较高等级及期限并顺延较低等级至高等级到期起续算»]
      { required := [.«自然购卡身份并存», .«两者等级不同»] }]

-- 购卡更高 · 购卡等级更高且卡面周期届满时，平台对应的效果为回落至顺延后的自然身份继续享有
def paragraph_3950 : Clause :=
  clause 3950 "@3950" "d654fa79ea0514e9" [
    express .provider .effect .user [.«回落至顺延后的自然身份继续享有»]
      { required := [.«购卡等级更高», .«卡面周期届满»] }] (sources := [3868])

-- 自然更高 · 自然等级更高且保级期届满时，平台应重新定级与购卡取高
def paragraph_4009 : Clause :=
  clause 4009 "@4009" "c1637eeea8c71a57" [
    express .provider .duty .user [.«重新定级与购卡取高»] { required := [.«自然等级更高», .«保级期届满»] },
    express .provider .effect .user [.«保持至下个次年末且购卡继续顺延»]
      { required := [.«自然等级更高», .«保级期届满», .«仍达原等级»] },
    express .provider .effect .user [.«恢复购卡权益和期限»]
      { required := [.«自然等级更高», .«保级期届满», .«重定级低于购卡»] }] (sources := [3868])

-- 同级 · 自然购卡身份并存且两者同级且先购卡后自然时，平台对应的效果为同级有效至次年末
def paragraph_4168 : Clause :=
  clause 4168 "@4168" "b46534bd70a496e6" [
    express .provider .effect .user [.«同级有效至次年末»] { required := [.«自然购卡身份并存», .«两者同级», .«先购卡后自然»] },
    express .provider .effect .user [.«同级有效至次年末并加卡期»]
      { required := [.«自然购卡身份并存», .«两者同级», .«先自然后购卡»] }] (sources := [3868])

-- 速通 · 平台适用顺序为速通卡生效等级周期及积分
def paragraph_4264 : Clause :=
  clause 4264 "1@4264" "4b968e9c55a752a0" [
    express .provider .priority .user [.«速通卡生效等级周期及积分»]
      (takesPriority := ["售卖页面", "会员规则公示"])]
    (needs := ["售卖页面", "会员规则公示"])

-- 权益变化 · 平台适用顺序为权益渠道次数
def paragraph_4309 : Clause :=
  clause 4309 "2@4309" "2883460c66b0c3b5" [
    express .provider .priority .user [.«权益渠道次数»]
      (takesPriority := ["会员规则与中心公示"])]
    (needs := ["会员规则与中心公示"])

-- 优惠 · 平台可能特定商品优惠券等
def paragraph_4386 : Clause :=
  clause 4386 "1)" "687ffb8d488a1d7b" [
    express .provider .possibility .user [.«特定商品优惠券等»]] (sources := [4309])

-- 服务 · 平台可能分级提供特定服务
def paragraph_4442 : Clause :=
  clause 4442 "2)" "0efecf40a375f3f3" [
    express .provider .possibility .user [.«分级提供特定服务»]] (sources := [4309])

-- 其他 · 平台可能专属身份标识等
def paragraph_4488 : Clause :=
  clause 4488 "3)" "f6becf3efefd3a89" [
    express .provider .possibility .user [.«专属身份标识等»]] (sources := [4309])

-- 第三方 · 平台可能含有经授权第三方权益
def paragraph_4505 : Clause :=
  clause 4505 "3@4505" "ddfc7939719f160a" [
    express .provider .possibility .user [.«含有经授权第三方权益»]]

-- 资格 · 第三方服务时，平台对应的效果为仅提供获取第三方服务资格
def paragraph_4598 : Clause :=
  clause 4598 "1)@4598" "2662552269e734f4" [
    express .provider .effect .user [.«仅提供获取第三方服务资格»] { required := [.«第三方服务»] },
    express .external .effect .user [.«第三方与用户约定并实际提供»] { required := [.«第三方服务»] },
    express .provider .effect .user [.«无权在本协议提供授权保证支持»] { required := [.«第三方服务»] },
    express .user .permission .external [.«直接联系协商»]
      { required := [.«第三方服务疑问或争议»] }] (sources := [4505])
    (needs := ["第三方服务规则"])

-- 更迭 · 平台可能调整第三方权益
def paragraph_4816 : Clause :=
  clause 4816 "2)@4816" "4d4482d4a6cabf39" [
    express .provider .possibility .user [.«调整第三方权益»],
    express .provider .effect .user [.«调后仍适用本条»] { required := [.«第三方服务调整»] }] (sources := [4505])

-- 信息 · 已向第三方具体授权且服务必要最小且用户同意时，平台可向第三方提供有限信息
def paragraph_4886 : Clause :=
  clause 4886 "3)@4886" "c0fbed6ec088b7ac" [
    express .provider .permission .user [.«向第三方提供有限信息»]
      { required := [.«已向第三方具体授权», .«服务必要最小», .«用户同意»] },
    express .user .permission .provider [.«停用第三方服务»] { required := [.«不希望对方获取信息»] },
    express .provider .duty .user [.«停止向第三方传信息»] { required := [.«停用第三方服务»] }] (sources := [4505])

-- 更新 · 平台对应的效果为修改服务权益功能界面增删权益
def paragraph_5044 : Clause :=
  clause 5044 "4@5044" "67095abee2cf9663" [
    express .provider .effect .user [.«修改服务权益功能界面增删权益»],
    express .user .permission .provider [.«按变化后实际情况继续使用»]]

-- 本人 · 用户不得非本人使用会员服务权益
def paragraph_5189 : Clause :=
  clause 5189 "5@5189" "21c772fea5c447e5" [
    express .user .ban .provider [.«非本人使用会员服务权益»],
    express .user .duty .provider [.«自行设置保管标识账号用户名密码»]]

-- 账号 · 用户不得给他人用账号
def paragraph_5298 : Clause :=
  clause 5298 "6@5298" "3140b94c82903c31" [
    express .user .ban .provider [.«给他人用账号»],
    express .user .effect .provider [.«账号操作默认本人»],
    express .user .liability .provider [.«与实际使用者承担后果»] { required := [.«账号操作»] }]

-- 不当使用 · 用户应合理使用
def paragraph_5435 : Clause :=
  clause 5435 "7" "127af0904e333024" [
    express .user .duty .provider [.«合理使用»],
    express .user .ban .provider [.«营利或非法获利», .«转移或出借会员及权益»],
    express .provider .effect .user [.«取消会员资格作废权益»] { required := [.«合理怀疑不当使用»] },
    express .user .liability .provider [.«不当使用后果»] { required := [.«不当使用»] },
    express .user .duty .provider [.«赔偿损失»] { required := [.«不当使用致平台损失»] }]

-- 诚信 · 用户应诚信获取使用
def paragraph_5679 : Clause :=
  clause 5679 "8" "f6e84d3ae9eaae53" [
    express .user .duty .provider [.«诚信获取使用»],
    express .provider .possibility .user [.«拒绝开通中止终止服务或部分全部取消暂停权益»] { required := [.«合理怀疑不诚信情形»] },
    express .user .ban .provider [.«要求退换已付会员费»] { required := [.«合理怀疑不诚信情形»] }]

-- 开通 · 不当开通时，用户对应的效果为属不诚信情形
def paragraph_5847 : Clause :=
  clause 5847 "1)@5847" "4f754ffab5d24066" [
    express .user .effect .provider [.«属不诚信情形»] { required := [.«不当开通»] }] (sources := [5679])

-- 消费 · 取得商品服务非个人消费使用时，用户对应的效果为属不诚信情形
def paragraph_5898 : Clause :=
  clause 5898 "2)@5898" "e19290b36917083d" [
    express .user .effect .provider [.«属不诚信情形»]
      { required := [.«取得商品服务非个人消费使用»] }] (sources := [5679])

-- 其他 · 其他违反诚信原则时，用户对应的效果为属不诚信情形
def paragraph_5934 : Clause :=
  clause 5934 "3)@5934" "dc4eb71daf1ffd05" [
    express .user .effect .provider [.«属不诚信情形»] { required := [.«其他违反诚信原则»] }] (sources := [5679])

-- 消息 · 平台可能消息通知短信提供会员权益信息
def paragraph_5952 : Clause :=
  clause 5952 "9" "65e02ec73fa5cb6e" [
    express .provider .possibility .user [.«消息通知短信提供会员权益信息»]]

-- 违规 · 用户应优惠活动遵守法律规则与协议
def paragraph_6034 : Clause :=
  clause 6034 "10" "f85a67257c94e04c" [
    express .user .duty .provider [.«优惠活动遵守法律规则与协议»],
    express .provider .power .user [.«降级风验扣分冻结关号取消订单停服», .«取消兑换参与资格»] { required := [.«第三条第十项违规»] },
    express .provider .disclaimer .user [.«赔偿或补偿»] { required := [.«第三条第十项违规»] },
    express .user .liability .provider [.«给平台或相关方损失»] { required := [.«第三条第十项违规», .«造成相应损失»] }]

-- 异常 · 多次异常刷退票或异常异地登录或模拟客户端或网络攻击或非正常交易获取使用积分时，用户对应的效果为属会员活动违规
def paragraph_6258 : Clause :=
  clause 6258 "1)@6258" "f550bc5004b14a4c" [
    express .user .effect .provider [.«属会员活动违规»]
      { alternatives := [.«多次异常刷退票», .«异常异地登录», .«模拟客户端或网络攻击», .«非正常交易获取使用积分»] }] (sources := [6034])

-- 不正当利益 · 为不正当利益利用平台或合作方系统问题下单或获积分时，用户对应的效果为属会员活动违规
def paragraph_6317 : Clause :=
  clause 6317 "2)@6317" "58a5002b89e5487d" [
    express .user .effect .provider [.«属会员活动违规»]
      { required := [.«为不正当利益利用平台或合作方系统问题下单或获积分»] }] (sources := [6034])

-- 身份 · 虚假身份账号等不当参与时，用户对应的效果为属会员活动违规
def paragraph_6374 : Clause :=
  clause 6374 "3)@6374" "11b726707cd5eb27" [
    express .user .effect .provider [.«属会员活动违规»]
      { required := [.«虚假身份账号等不当参与»] }] (sources := [6034])

-- 其他 · 作弊恶意套现虚假交易或批量注册刷单扰乱系统或侵害第三方权益时，用户对应的效果为属会员活动违规
def paragraph_6405 : Clause :=
  clause 6405 "4)" "6739d48a8d0dcbec" [
    express .user .effect .provider [.«属会员活动违规»]
      { alternatives := [.«作弊恶意套现虚假交易», .«批量注册刷单扰乱系统», .«侵害第三方权益»] }] (sources := [6034])

-- 判断 · 平台判断不公平或有违诚信时，用户对应的效果为属会员活动违规
def paragraph_6447 : Clause :=
  clause 6447 "5)" "4add076ff79ef3f5" [
    express .user .effect .provider [.«属会员活动违规»]
      { required := [.«平台判断不公平或有违诚信»] }] (sources := [6034])

-- 并用 · 第三条第十项违规时，平台对应的效果为可采取单项或多项措施
def paragraph_6482 : Clause :=
  clause 6482 "11" "64893b31fc830816" [
    express .provider .effect .user [.«可采取单项或多项措施»]
      { required := [.«第三条第十项违规»] }] (sources := [6034])

-- 回收 · 第三条第十项违规且违规取得时，平台有权收回作废禁限票券赠品奖品
def paragraph_6535 : Clause :=
  clause 6535 "1)@6535" "988ecc32ea4486f7" [
    express .provider .power .user [.«收回作废禁限票券赠品奖品»]
      { required := [.«第三条第十项违规», .«违规取得»] }] (sources := [6482])

-- 限制 · 第三条第十项违规时，平台有权限制补贴活动积分兑换
def paragraph_6593 : Clause :=
  clause 6593 "2)@6593" "ab7eb938dcdb4f6a" [
    express .provider .power .user [.«限制补贴活动积分兑换»]
      { required := [.«第三条第十项违规»] }] (sources := [6482])

-- 服务 · 第三条第十项违规时，平台有权暂停停止服务
def paragraph_6626 : Clause :=
  clause 6626 "3)@6626" "be352af0d4c3c210" [
    express .provider .power .user [.«暂停停止服务»] { required := [.«第三条第十项违规»] }] (sources := [6482])

-- 移交 · 第三条第十项违规且涉嫌违法犯罪时，平台有权移交监管或公安
def paragraph_6637 : Clause :=
  clause 6637 "4)@6637" "e9328bb74af89194" [
    express .provider .power .user [.«移交监管或公安»]
      { required := [.«第三条第十项违规», .«涉嫌违法犯罪»] }] (sources := [6482])

-- 其他 · 第三条第十项违规且平台认为必要时，平台有权其他必要管控
def paragraph_6661 : Clause :=
  clause 6661 "5)@6661" "ae1014b6840f7afd" [
    express .provider .power .user [.«其他必要管控»]
      { required := [.«第三条第十项违规», .«平台认为必要»] }] (sources := [6482])

-- 届满 · 有效期届满，排除满足当前会员条件时，平台对应的效果为会员服务终止未领权益失效
def paragraph_6698 : Clause :=
  clause 6698 "1@6698" "1b6538d359055b71" [
    express .provider .effect .user [.«会员服务终止未领权益失效»]
      { required := [.«有效期届满»],
        excluded := [.«满足当前会员条件»] }]

-- 违约 · 平台对应的效果为使用以守约为前提
def paragraph_6772 : Clause :=
  clause 6772 "2@6772" "f8140e9db20ec52c" [
    express .provider .effect .user [.«使用以守约为前提»],
    express .provider .power .user [.«视违约选择中止终止解除协议»] { required := [.«违反协议»] }]

-- 终止 · 协议终止时，双方对应的效果为既有权利义务不受影响
def paragraph_6892 : Clause :=
  clause 6892 "3@6892" "66ba62132839fd32" [
    express .parties .effect .provider [.«既有权利义务不受影响»] { required := [.«协议终止»] },
    express .user .duty .provider [.«赔偿损失费用含合理律师调查取证费»] { required := [.«用户原因致平台受索赔处罚等»] },
    express .provider .claim .user [.«公开媒体声明消除影响»] { required := [.«个人行为损害平台商誉»] }]

-- 保证 · 平台尽力最大努力保障服务技术信息安全有效准确可靠
def paragraph_7067 : Clause :=
  clause 7067 "1@7067" "e0d9a81d037236f9" [
    express .provider .effort .user [.«最大努力保障服务技术信息安全有效准确可靠»]]

-- 不可抗力 · 不可抗力致履行异常时，平台声明免于承担履行障碍等直接间接损失
def paragraph_7200 : Clause :=
  clause 7200 "1)@7200" "da37a3f0b021edbd" [
    express .provider .disclaimer .user [.«履行障碍等直接间接损失»]
      { required := [.«不可抗力致履行异常»] }] (sources := [7067])

-- 公共服务 · 公共服务因素致履行异常时，平台声明免于承担履行障碍等直接间接损失
def paragraph_7243 : Clause :=
  clause 7243 "2)@7243" "b146ebe8a9a57ec0" [
    express .provider .disclaimer .user [.«履行障碍等直接间接损失»]
      { required := [.«公共服务因素致履行异常»] }] (sources := [7067])

-- 用户 · 用户设备线路故障致履行异常或非约定方式使用致履行异常时，平台声明免于承担履行障碍等直接间接损失
def paragraph_7274 : Clause :=
  clause 7274 "3)@7274" "28211abfe25c1669" [
    express .provider .disclaimer .user [.«履行障碍等直接间接损失»]
      { alternatives := [.«用户设备线路故障致履行异常», .«非约定方式使用致履行异常»] }] (sources := [7067])

-- 紧急 · 已善意管理且紧急故障维护或数据安全事项致履行异常时，平台声明免于承担履行障碍等直接间接损失
def paragraph_7326 : Clause :=
  clause 7326 "4)@7326" "75893864c1d7b409" [
    express .provider .disclaimer .user [.«履行障碍等直接间接损失»]
      { required := [.«已善意管理», .«紧急故障维护或数据安全事项致履行异常»] }] (sources := [7067])

-- 修复 · 平台原因非正常中断或不可用时，平台尽力最大努力修复恢复稳定
def paragraph_7378 : Clause :=
  clause 7378 "2@7378" "fd51fe2b6fd3db0e" [
    express .provider .effort .user [.«最大努力修复恢复稳定»] { required := [.«平台原因非正常中断或不可用»] }]

-- 变更 · 法律变化或维护秩序或保护用户时，平台有权修订协议
def paragraph_7478 : Clause :=
  clause 7478 "1@7478" "3aa7e4f12efcbae2" [
    express .provider .power .user [.«修订协议»] { alternatives := [.«法律变化», .«维护秩序», .«保护用户»] },
    express .provider .duty .user [.«法定或约定程序通知»] { required := [.«修订协议»] },
    express .provider .effect .user [.«依法生效»] { required := [.«修订协议»] }]

-- 管辖 · 双方对应的效果为中国法不含港澳台
def paragraph_7647 : Clause :=
  clause 7647 "2@7647" "7eacd6e7090c2bde" [
    express .parties .effect .provider [.«中国法不含港澳台»],
    express .parties .duty .provider [.«先友好协商»] { required := [.«会员服务或协议争议»] },
    express .parties .permission .provider [.«向大麦住所地有管辖权法院起诉»] { required := [.«协商不成»] }]

-- 答疑 · 有疑问时，用户可电影或演出客服咨询
def paragraph_7773 : Clause :=
  clause 7773 "3@7773" "a5aa26875377dbb0" [
    express .user .permission .provider [.«电影或演出客服咨询»] { required := [.«有疑问»] },
    express .provider .duty .user [.«解释条款»] { required := [.«收到用户咨询»] }]

def agreement : Agreement where
  version := "alibaba-damai-vip-cn-b419de6b87a13687"
  operator := "北京大麦文化传媒发展有限公司、上海淘票票影视文化有限公司单独或共同"
  clauses := [
    paragraph_63, paragraph_137, paragraph_284, paragraph_427,
    paragraph_661, paragraph_772, paragraph_852, paragraph_1043,
    paragraph_1121, paragraph_1196, paragraph_1481, paragraph_1769,
    paragraph_1869, paragraph_2214, paragraph_2278, paragraph_2297,
    paragraph_2334, paragraph_2482, paragraph_2685, paragraph_2739,
    paragraph_2876, paragraph_3001, paragraph_3213, paragraph_3403,
    paragraph_3507, paragraph_3566, paragraph_3774, paragraph_3868,
    paragraph_3950, paragraph_4009, paragraph_4168, paragraph_4264,
    paragraph_4309, paragraph_4386, paragraph_4442, paragraph_4488,
    paragraph_4505, paragraph_4598, paragraph_4816, paragraph_4886,
    paragraph_5044, paragraph_5189, paragraph_5298, paragraph_5435,
    paragraph_5679, paragraph_5847, paragraph_5898, paragraph_5934,
    paragraph_5952, paragraph_6034, paragraph_6258, paragraph_6317,
    paragraph_6374, paragraph_6405, paragraph_6447, paragraph_6482,
    paragraph_6535, paragraph_6593, paragraph_6626, paragraph_6637,
    paragraph_6661, paragraph_6698, paragraph_6772, paragraph_6892,
    paragraph_7067, paragraph_7200, paragraph_7243, paragraph_7274,
    paragraph_7326, paragraph_7378, paragraph_7478, paragraph_7647,
    paragraph_7773]

end Lean4Terms.Corporations.Alibaba.Damai.CN.VIP.Effective20261201Hb419de6b
