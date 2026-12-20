import Lean4Terms.Domains.Terms.Agreement

namespace Lean4Terms.Corporations.Alibaba.Amap.CN.Cancellation.Observed20261220H9b5b3d57

open Lean4Terms.Agreements

-- 阅读 · 拟注销高德账号时，用户应注销前充分阅读理解并同意
def paragraph_33 : Clause :=
  clause 33 "@33" "34e838624c4ebaa7" [
    express .user .duty .provider [.«注销前充分阅读理解并同意»] { required := [.«拟注销高德账号»] }]

-- 不可逆 · 高德账号注销完成时，用户对应的效果为操作不可恢复且不能再登录使用或找回信息和权益
def paragraph_63 : Clause :=
  clause 63 "@63" "b471e29f6026dbd4" [
    express .user .effect .provider [.«操作不可恢复且不能再登录使用或找回信息和权益»] { required := [.«高德账号注销完成»] }]

-- 资格 · 拟注销高德账号时，用户应限本人依约创建并由高德提供本人的账号、遵循应用提示
def paragraph_120 : Clause :=
  clause 120 "@120" "54970542f9085444" [
    express .user .duty .provider [.«限本人依约创建并由高德提供本人的账号», .«遵循应用提示»]
      { required := [.«拟注销高德账号»] }]
    (needs := ["高德服务条款@AGD"])

-- 备份 · 拟注销高德账号时，用户被建议自行事先备份
def paragraph_195 : Clause :=
  clause 195 "@195" "ff29be1812ff5493" [
    express .user .advice .provider [.«自行事先备份»] { required := [.«拟注销高德账号»] },
    express .user .duty .provider [.«确认所有关联服务妥善处理»] { required := [.«拟注销高德账号»] },
    express .provider .duty .user [.«删除或匿名化个人信息»]
      { required := [.«高德账号注销完成»],
        excluded := [.«注销须知另有说明», .«法规另有规定»] }]

-- 并合 · 七组必要条件合取，过条件仍须核对管理规定和后续流程
def paragraph_301 : Clause :=
  clause 301 "@301" "e577e8b2da3ef093" [
    express .user .effect .provider [.«满足须知第一部分所列注销条件»]
      { required := [.«通过账号安全验证», .«交易已完成», .«关联资产权益均已结清退款清空或自愿放弃», .«打车订单全部完结», .«未绑定任何车企账号», .«未开通或已关闭智慧停车», .«两处均未绑定商户», .«账号无任何纠纷», .«全部服务完成或已自愿放弃», .«从未开通或已先取消自动续费»] }]

-- 验证 · 继续注销高德账号时，用户应先通过账号安全验证
def paragraph_330 : Clause :=
  clause 330 "1" "12521e7304150371" [
    express .user .duty .provider [.«先通过账号安全验证»] { required := [.«继续注销高德账号»] }] (sources := [301])

-- 财产 · 继续注销高德账号时，用户应结清或自愿放弃财产、完成交易
def paragraph_356 : Clause :=
  clause 356 "2" "4f74dd4e6c9904db" [
    express .user .duty .provider [.«结清或自愿放弃财产», .«完成交易»]
      { required := [.«继续注销高德账号»] }] (sources := [301])

-- 全部 · 继续注销高德账号时，用户应对全部关联资产权益结清退款清空或自愿放弃
def paragraph_379 : Clause :=
  clause 379 "2.1" "66f2296af20923c1" [
    express .user .duty .provider [.«对全部关联资产权益结清退款清空或自愿放弃»]
      { required := [.«继续注销高德账号»] }] (sources := [356])

-- 打车 · 继续注销高德账号时，用户应完结全部打车订单
def paragraph_438 : Clause :=
  clause 438 "2.2" "91555f1dd6b763de" [
    express .user .duty .provider [.«完结全部打车订单»] { required := [.«继续注销高德账号»] }] (sources := [356])

-- 车企 · 继续注销高德账号时，用户应解除并确保不再绑定车企账号
def paragraph_457 : Clause :=
  clause 457 "3" "d857dadfe552294c" [
    express .user .duty .provider [.«解除并确保不再绑定车企账号»]
      { required := [.«继续注销高德账号»] }] (sources := [301])

-- 停车 · 继续注销高德账号时，用户应确保未开通或已关闭智慧停车
def paragraph_487 : Clause :=
  clause 487 "4" "f7c14694187927a0" [
    express .user .duty .provider [.«确保未开通或已关闭智慧停车»]
      { required := [.«继续注销高德账号»] }] (sources := [301])

-- 商户 · 继续注销高德账号时，用户应确保阿里本地通与高德商家平台均未绑商户
def paragraph_512 : Clause :=
  clause 512 "5" "bdee0e862b61dbf8" [
    express .user .duty .provider [.«确保阿里本地通与高德商家平台均未绑商户»]
      { required := [.«继续注销高德账号»] }] (sources := [301])

-- 纠纷 · 继续注销高德账号时，用户应确保无争议包括双向投诉举报、完成或自愿放弃全部服务
def paragraph_538 : Clause :=
  clause 538 "6" "24b63878e020bd3d" [
    express .user .duty .provider [.«确保无争议包括双向投诉举报», .«完成或自愿放弃全部服务»]
      { required := [.«继续注销高德账号»] }] (sources := [301])

-- 续费 · 继续注销高德账号且曾开通自动续费时，用户应先取消自动续费
def paragraph_578 : Clause :=
  clause 578 "7" "889ca66c67324edc" [
    express .user .duty .provider [.«先取消自动续费»]
      { required := [.«继续注销高德账号», .«曾开通自动续费»] }] (sources := [301])

-- 范围 · 高德账号注销完成时，用户对应的效果为不能以本号登录使用地图开放平台车差事淘金公交拍拍商家平台等及第三方服务、账号内及相关信息无法找回
def paragraph_635 : Clause :=
  clause 635 "@635" "fdd067e31e38d4fa" [
    express .user .effect .provider [.«不能以本号登录使用地图开放平台车差事淘金公交拍拍商家平台等及第三方服务», .«账号内及相关信息无法找回»]
      { required := [.«高德账号注销完成»] }]

-- 身份 · 高德账号注销完成时，用户对应的效果为无法找回所交身份及账号信息
def paragraph_749 : Clause :=
  clause 749 "1@749" "f38af640b7b26c43" [
    express .user .effect .provider [.«无法找回所交身份及账号信息»]
      { required := [.«高德账号注销完成»] }] (sources := [635])

-- 内容 · 高德账号注销完成时，用户对应的效果为无法找回地点路线行程导航等历史
def paragraph_772 : Clause :=
  clause 772 "2@772" "98b925a233692db5" [
    express .user .effect .provider [.«无法找回地点路线行程导航等历史»]
      { required := [.«高德账号注销完成»] }] (sources := [635])

-- 会员 · 高德账号注销完成时，用户对应的效果为无法找回认证会员身份及权益
def paragraph_801 : Clause :=
  clause 801 "3@801" "52256c9e44b80644" [
    express .user .effect .provider [.«无法找回认证会员身份及权益»]
      { required := [.«高德账号注销完成»] }] (sources := [635])

-- 钱包 · 高德账号注销完成时，平台对应的效果为作废并删除余额奖励收益实名交易记录银行卡绑定等信息
def paragraph_824 : Clause :=
  clause 824 "4@824" "9c60eff322c0e838" [
    express .provider .effect .user [.«作废并删除余额奖励收益实名交易记录银行卡绑定等信息»]
      { required := [.«高德账号注销完成»] }] (sources := [635])

-- 打车 · 高德账号注销完成时，平台对应的效果为清除打车历史数据
def paragraph_874 : Clause :=
  clause 874 "5@874" "6434463e43791ada" [
    express .provider .effect .user [.«清除打车历史数据»] { required := [.«高德账号注销完成»] }] (sources := [635])

-- 关联 · 高德账号注销完成且经本号使用授权登录或绑定后用相关服务时，用户对应的效果为无法再使用关联或第三方服务及找回相关记录、视为放弃相关资产虚拟权益且不可继续使用
def paragraph_896 : Clause :=
  clause 896 "6@896" "3320be33b3d9e8ea" [
    express .user .effect .provider [.«无法再使用关联或第三方服务及找回相关记录», .«视为放弃相关资产虚拟权益且不可继续使用»]
      { required := [.«高德账号注销完成», .«经本号使用授权登录或绑定后用相关服务»] },
    express .provider .effect .user [.«不能协助恢复相关服务»]
      { required := [.«高德账号注销完成»] }] (sources := [635])

-- 放弃 · 拟注销高德账号时，用户应确认无资产或虚拟权益
def paragraph_1032 : Clause :=
  clause 1032 "6@1032" "dcdcb643a922f593" [
    express .user .duty .provider [.«确认无资产或虚拟权益»] { required := [.«拟注销高德账号»] },
    express .user .effect .provider [.«视为放弃且不得继续提现使用处分»]
      { required := [.«高德账号注销完成», .«注销完成前取得财产性利益»] },
    express .user .effect .provider [.«放弃全部资产权益含未用和未来预期收益»] { required := [.«高德账号注销完成»] },
    express .provider .effect .user [.«无法恢复服务及找回内容信息»] { required := [.«高德账号注销完成»] }]

-- 违规 · 账号违反法规或平台规则时，平台有权拒绝注销申请
def paragraph_1184 : Clause :=
  clause 1184 "1@1184" "f534cdb0c2f412a6" [
    express .provider .power .user [.«拒绝注销申请»] { required := [.«账号违反法规或平台规则»] },
    express .provider .power .user [.«依法依约审核注销申请»] { required := [.«违规经过一定期间», .«认为账号风险降低»] }]

-- 频率 · 合理怀疑或发现反复注册注销以谋活动非法利益时，平台有权限制注销申请频率
def paragraph_1249 : Clause :=
  clause 1249 "2@1249" "e4fa68283329e8c7" [
    express .provider .power .user [.«限制注销申请频率»] { required := [.«合理怀疑或发现反复注册注销以谋活动非法利益»] }]

-- 保存 · 允许注销的违规账号且高德账号注销完成且注销后合理期限内时，平台应依法依约保留手机号及处罚记录
def paragraph_1317 : Clause :=
  clause 1317 "3@1317" "f2f6d5e196dee366" [
    express .provider .duty .user [.«依法依约保留手机号及处罚记录»]
      { required := [.«允许注销的违规账号», .«高德账号注销完成», .«注销后合理期限内»] },
    express .provider .permission .user [.«用于同号再注册管理包括限频»]
      { required := [.«允许注销的违规账号», .«高德账号注销完成», .«注销后合理期限内», .«安全风控需要»] }]

-- 商家 · 高德账号注销完成且曾绑高德商家平台账户且绑定关系存续时，平台应为商家账户找回保留绑定手机号及校验关系
def paragraph_1416 : Clause :=
  clause 1416 "4@1416" "3164c676474fe92c" [
    express .provider .duty .user [.«为商家账户找回保留绑定手机号及校验关系»]
      { required := [.«高德账号注销完成», .«曾绑高德商家平台账户», .«绑定关系存续»] },
    express .provider .duty .user [.«随即删除或匿名化绑定信息»]
      { required := [.«高德账号注销完成», .«曾绑高德商家平台账户»],
        alternatives := [.«改绑新高德号», .«商家账户申请删除商户全部信息»] }]

-- 延续 · 允许注销的违规账号且高德账号注销完成且保留期内同号重新注册时，用户对应的效果为原账号违规或处置延续至新号
def paragraph_1566 : Clause :=
  clause 1566 "5@1566" "7ba07af6404df74f" [
    express .user .effect .provider [.«原账号违规或处置延续至新号»]
      { required := [.«允许注销的违规账号», .«高德账号注销完成», .«保留期内同号重新注册»] },
    express .provider .effect .user [.«未完成处置在新号生效»]
      { required := [.«允许注销的违规账号», .«高德账号注销完成», .«保留期内同号重新注册», .«原号处置尚未完成»] },
    express .group .power .user [.«合并行为归为同一人»]
      { required := [.«允许注销的违规账号», .«高德账号注销完成», .«保留期内同号重新注册»] },
    express .group .power .user [.«依法依规限制部分全部功能等»]
      { required := [.«允许注销的违规账号», .«高德账号注销完成», .«保留期内同号重新注册», .«新号违法违规»] }] (sources := [1317])
    (needs := ["平台规则"])

-- 终止 · 高德账号注销完成时，平台对应的效果为终止服务
def paragraph_1801 : Clause :=
  clause 1801 "1@1801" "e7f827e2bcf6089a" [
    express .provider .effect .user [.«终止服务»] { required := [.«高德账号注销完成»] },
    express .parties .effect .provider [.«高德服务条款基本隐私等权利义务终止»]
      { required := [.«高德账号注销完成»],
        excluded := [.«法规另有规定», .«注销须知另定不得终止», .«性质不容终止»] }]
    (needs := ["高德服务条款@AGD", "高德基本功能隐私政策@AGP"])

-- 争议 · 注销处理期间且账号发生争议纠纷含投诉举报诉讼仲裁或调查时，平台有权自行决定是否终止注销
def paragraph_1899 : Clause :=
  clause 1899 "2@1899" "4d06afcad4730445" [
    express .provider .power .user [.«自行决定是否终止注销»]
      { required := [.«注销处理期间», .«账号发生争议纠纷含投诉举报诉讼仲裁或调查»] },
    express .provider .noDuty .user [.«另取用户同意»]
      { required := [.«注销处理期间», .«账号发生争议纠纷含投诉举报诉讼仲裁或调查»] }]

-- 责任 · 高德账号注销完成时，用户对应的效果为原行为与责任不因此免减
def paragraph_1995 : Clause :=
  clause 1995 "3@1995" "5109e07ca2922b24" [
    express .user .effect .provider [.«原行为与责任不因此免减»] { required := [.«高德账号注销完成»] }]

-- 时间 · 平台适用顺序为按确认注销弹窗确定处理及信息释放时间
def paragraph_2036 : Clause :=
  clause 2036 "4@2036" "2fa9044f9a2e01be" [
    express .provider .priority .user [.«按确认注销弹窗确定处理及信息释放时间»]
      (takesPriority := ["一般处理及释放时间"])]
    (needs := ["一般处理及释放时间", "实际确认注销弹窗"])

-- 申请 · 拟注销高德账号时，用户应按公示流程注销
def paragraph_2077 : Clause :=
  clause 2077 "1@2077" "ef5fdca0b2822b69" [
    express .user .duty .provider [.«按公示流程注销»] { required := [.«拟注销高德账号»] },
    express .user .ban .provider [.«要求高德撤销申请»]
      { required := [.«已提交高德账号注销申请»] }]
    (needs := ["高德公示注销流程"])

-- 权限 · 拟注销高德账号时，用户应保证有权决定且不侵害第三方合法权益
def paragraph_2135 : Clause :=
  clause 2135 "2@2135" "0e8fbf6fa44c7cc9" [
    express .user .duty .provider [.«保证有权决定且不侵害第三方合法权益»] { required := [.«拟注销高德账号»] },
    express .user .liability .provider [.«自负责任并使高德免责»] { required := [.«因权限或侵权引发投诉争议»] }]

-- 补充 · 本须知未尽事宜时，双方对应的效果为按与用户约定的服务条款执行
def paragraph_2198 : Clause :=
  clause 2198 "3@2198" "afd7e7bc45579946" [
    express .parties .effect .provider [.«按与用户约定的服务条款执行»]
      { required := [.«本须知未尽事宜»] }]
    (needs := ["高德服务条款@AGD"])

def agreement : Agreement where
  version := "alibaba-amap-cancellation-cn-9b5b3d573e775069"
  operator := "高德（依高德服务条款）"
  clauses := [
    paragraph_33, paragraph_63, paragraph_120, paragraph_195,
    paragraph_301, paragraph_330, paragraph_356, paragraph_379,
    paragraph_438, paragraph_457, paragraph_487, paragraph_512,
    paragraph_538, paragraph_578, paragraph_635, paragraph_749,
    paragraph_772, paragraph_801, paragraph_824, paragraph_874,
    paragraph_896, paragraph_1032, paragraph_1184, paragraph_1249,
    paragraph_1317, paragraph_1416, paragraph_1566, paragraph_1801,
    paragraph_1899, paragraph_1995, paragraph_2036, paragraph_2077,
    paragraph_2135, paragraph_2198]

end Lean4Terms.Corporations.Alibaba.Amap.CN.Cancellation.Observed20261220H9b5b3d57
