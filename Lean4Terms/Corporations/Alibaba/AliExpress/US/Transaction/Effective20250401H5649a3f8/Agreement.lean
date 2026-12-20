import Lean4Terms.Domains.Terms.Agreement

namespace Lean4Terms.Corporations.Alibaba.AliExpress.US.Transaction.Effective20250401H5649a3f8

open Lean4Terms.Agreements

-- 阅读 · 用户被建议注意责任限制争议准据法和管辖
def paragraph_7092 : Clause :=
  clause 7092 "@7092" "79da46780ec2b643" [
    express .user .advice .provider [.«注意责任限制争议准据法和管辖»]]

-- 排除 · 速卖通欧盟消费者时，双方对应的效果为改用欧盟消费者交易协议
def paragraph_7413 : Clause :=
  clause 7413 "@7413" "991eb9ffe66f5052" [
    express .parties .effect .provider [.«改用欧盟消费者交易协议»] { required := [.«速卖通欧盟消费者»] },
    express .parties .effect .provider [.«改用韩国交易协议»]
      { required := [.«速卖通韩国用户»] }]
    (needs := ["欧盟消费者交易协议", "韩国用户交易协议"])

-- 范围 · 排除速卖通欧盟消费者或速卖通韩国用户时，双方对应的效果为规范所列门户在线商品服务交易
def paragraph_7988 : Clause :=
  clause 7988 "@7988" "1c7727ec171788e6" [
    express .parties .effect .provider [.«规范所列门户在线商品服务交易»]
      { excluded := [.«速卖通欧盟消费者», .«速卖通韩国用户»] }]

-- 国际 · 双方对应的效果为包含国际站网站手机及应用交易门户
def paragraph_8420 : Clause :=
  clause 8420 "(a)" "c19be178e5a9fdc3" [
    express .parties .effect .provider [.«包含国际站网站手机及应用交易门户»]] (sources := [7988])

-- 速卖通 · 双方对应的效果为包含速卖通俄站天猫俄站移动应用
def paragraph_8698 : Clause :=
  clause 8698 "(b)" "a14b7d08c3540ac9" [
    express .parties .effect .provider [.«包含速卖通俄站天猫俄站移动应用»],
    express .provider .power .user [.«拒绝或取消在线交易», .«退买方或放款卖方»] { required := [.«在线交易»] },
    express .user .duty .provider [.«细读本约交易条款其他规则政策及适用并入文件»]] (sources := [7988])

-- 支付 · 双方对应的效果为适用时包括支付宝新加坡服务协议
def paragraph_9776 : Clause :=
  clause 9776 "(i)" "b41b172aecee50c8" [
    express .parties .effect .provider [.«适用时包括支付宝新加坡服务协议»]] (sources := [8698])
    (needs := ["支付宝服务协议"])

-- 补充 · 双方对应的效果为以援引纳入前列文件含补充服务协议
def paragraph_9953 : Clause :=
  clause 9953 "(ii)" "5e4a3cd35e6be260" [
    express .parties .effect .provider [.«以援引纳入前列文件含补充服务协议»]] (sources := [8698])
    (needs := ["阿里巴巴补充服务协议"])

-- 对方 · 本段自指1.1，按会员来源列交易服务主体
def paragraph_10229 : Clause :=
  clause 10229 "1" "1d9a6b2a65d3cc66" [] (reason := "本段自指1.1，按会员来源列交易服务主体")

-- 境外 · 来自大陆境外，排除俄等指定地区用户时，双方对应的效果为阿里新加坡电商签约
def paragraph_10549 : Clause :=
  clause 10549 "@10549" "b7b66f71e1e590e1" [
    express .parties .effect .provider [.«阿里新加坡电商签约»]
      { required := [.«来自大陆境外»],
        excluded := [.«俄等指定地区用户»] }] (sources := [10229])

-- 大陆 · 来自中国大陆，排除俄等指定地区用户时，双方对应的效果为新加坡电商与中国技术共同签约、中国技术支持
def paragraph_10780 : Clause :=
  clause 10780 "@10780" "18bae07c90c80c74" [
    express .parties .effect .provider [.«新加坡电商与中国技术共同签约», .«中国技术支持»]
      { required := [.«来自中国大陆»],
        excluded := [.«俄等指定地区用户»] }] (sources := [10229])

-- 地域 · 俄等指定地区用户时，双方适用顺序为新加坡电商签约优先
def paragraph_11087 : Clause :=
  clause 11087 "1@11087" "055fd250baa54bff" [
    express .parties .priority .provider [.«新加坡电商签约优先»]
      { required := [.«俄等指定地区用户»] }
      (takesPriority := ["交易协议1.1地域例外"]),
    express .parties .effect .provider [.«阿里新加坡电商签约»] { required := [.«俄等指定地区用户»] },
    express .provider .effect .user [.«为指定区域销售会员及俄罗斯控股提供服务»]] (sources := [10229])
    (needs := ["交易协议1.1地域例外"])

-- 交易 · 注册会员时，用户可依约达成在线交易
def paragraph_11854 : Clause :=
  clause 11854 "1.2" "6440d5a746503712" [
    express .user .permission .provider [.«依约达成在线交易»] { required := [.«注册会员»] },
    express .provider .power .user [.«发布变更交易争议等规则政策»],
    express .parties .effect .provider [.«交易条款援引并入并约束»]]

-- 并入 · 用户应遵守并入的网站通用规则政策
def paragraph_12550 : Clause :=
  clause 12550 "1.3" "ab8a0ed7240b883c" [
    express .user .duty .provider [.«遵守并入的网站通用规则政策»]]

-- 国际 · 国际站访问使用时以下文件在列
def paragraph_12790 : Clause :=
  clause 12790 "1.3@12790" "53010001349202be" [] (sources := [12550]) (reason := "国际站访问使用时以下文件在列")

-- 使用 · 使用国际站时，用户应遵守使用条款
def paragraph_12841 : Clause :=
  clause 12841 "@12841" "b824b5033c5e8ebd" [
    express .user .duty .provider [.«遵守使用条款»]
      { required := [.«使用国际站»] }] (sources := [12790])
    (needs := ["国际站使用条款@AIU"])

-- 会员 · 使用国际站时，用户应遵守免费会员协议
def paragraph_12856 : Clause :=
  clause 12856 "@12856" "d1d1ff6382f8bc2c" [
    express .user .duty .provider [.«遵守免费会员协议»]
      { required := [.«使用国际站»] }] (sources := [12790])
    (needs := ["国际站免费会员资格协议@AIF"])

-- 上架 · 使用国际站时，用户应遵守产品上架政策
def paragraph_12884 : Clause :=
  clause 12884 "@12884" "5957f1e7afe1cf57" [
    express .user .duty .provider [.«遵守产品上架政策»]
      { required := [.«使用国际站»] }] (sources := [12790])
    (needs := ["国际站产品上架政策"])

-- 隐私 · 使用国际站时，用户应遵守隐私政策
def paragraph_12909 : Clause :=
  clause 12909 "@12909" "a651c3e0c951762f" [
    express .user .duty .provider [.«遵守隐私政策»]
      { required := [.«使用国际站»] }] (sources := [12790])
    (needs := ["阿里巴巴隐私政策"])

-- 知产 · 使用国际站时，用户应遵守知识产权保护政策
def paragraph_12938 : Clause :=
  clause 12938 "@12938" "f25186a661422e6f" [
    express .user .duty .provider [.«遵守知识产权保护政策»]
      { required := [.«使用国际站»] }] (sources := [12790])
    (needs := ["知识产权保护政策"])

-- 速卖通 · 速卖通访问使用时以下文件在列
def paragraph_12994 : Clause :=
  clause 12994 "1.3@12994" "92952040d65c63e6" [] (sources := [12550]) (reason := "速卖通访问使用时以下文件在列")

-- 使用 · 使用速卖通时，用户应遵守使用条款
def paragraph_13048 : Clause :=
  clause 13048 "@13048" "4eff2d08168bbba5" [
    express .user .duty .provider [.«遵守使用条款»]
      { required := [.«使用速卖通»] }] (sources := [12994])
    (needs := ["全球速卖通使用条款@AAE"])

-- 会员 · 使用速卖通时，用户应遵守免费会员协议
def paragraph_13079 : Clause :=
  clause 13079 "@13079" "7a9663ba9af2c044" [
    express .user .duty .provider [.«遵守免费会员协议»]
      { required := [.«使用速卖通»] }] (sources := [12994])
    (needs := ["全球速卖通免费会员协议@AAM"])

-- 上架 · 使用速卖通时，用户应遵守产品上架政策
def paragraph_13123 : Clause :=
  clause 13123 "@13123" "a21fcaeaf849de3f" [
    express .user .duty .provider [.«遵守产品上架政策»]
      { required := [.«使用速卖通»] }] (sources := [12994])
    (needs := ["全球速卖通产品上架政策"])

-- 隐私 · 头项显示超链接引用无效，不据后文补入
def paragraph_13160 : Clause :=
  clause 13160 "@13160" "b4d6bd446f60a78c" [
    express .user .duty .provider [.«遵守适用的隐私政策»] { required := [.«使用速卖通»] },
    express .user .duty .provider [.«遵守中国卖家隐私政策»]
      { required := [.«中国卖家», .«使用速卖通»] }] (sources := [12994])
    (needs := ["引用无效的未核文件", "俄站与天猫俄站隐私政策", "中国卖家隐私政策"])

-- 知产 · 使用速卖通时，用户应遵守知识产权保护政策
def paragraph_13539 : Clause :=
  clause 13539 "@13539" "99e16989ba09468c" [
    express .user .duty .provider [.«遵守知识产权保护政策»]
      { required := [.«使用速卖通»] }] (sources := [12994])
    (needs := ["知识产权保护政策"])

-- 约束 · 双方对应的效果为包括交易通用及适用的支付宝与补充服务条款
def paragraph_13597 : Clause :=
  clause 13597 "1.4" "d46566c1a38cc425" [
    express .parties .effect .provider [.«包括交易通用及适用的支付宝与补充服务条款»],
    express .user .effect .provider [.«同意并受协议约束»] { required := [.«访问且使用交易服务»] },
    express .user .ban .provider [.«使用交易服务»] { required := [.«不接受任一条款»] }]

-- 修订 · 排除法律禁止时，平台有权随时公告修订含交易通用补充服务约定
def paragraph_14124 : Clause :=
  clause 14124 "1.5" "848b56a1c1639f19" [
    express .provider .power .user [.«随时公告修订含交易通用补充服务约定»] { excluded := [.«法律禁止»] },
    express .parties .effect .provider [.«公告即生效»] { required := [.«公布修订»], excluded := [.«法律禁止»] },
    express .provider .effort .user [.«事先通知»] { required := [.«重大变更»] },
    express .user .effect .provider [.«视为接受修订»] { required := [.«继续使用交易服务»] },
    express .provider .duty .user [.«其他修改仅授权人员书面作出»] { required := [.«修订协议»] }]

-- 译文 · 提供译文，排除法律禁止时，双方适用顺序为交易及相关约定英文为准
def paragraph_14851 : Clause :=
  clause 14851 "1.6" "1098ac21d429adb6" [
    express .parties .priority .provider [.«交易及相关约定英文为准»]
      { required := [.«提供译文»],
        excluded := [.«法律禁止»] }
      (takesPriority := ["英文交易服务协议"])]
    (needs := ["英文交易服务协议"])

-- 关联 · 相关主体可能支持部分交易服务
def paragraph_15268 : Clause :=
  clause 15268 "1.7" "d6010c950d3894fe" [
    express .group .possibility .user [.«支持部分交易服务»]]

-- 附加 · 用户可能被要求与平台或关联方另签附加协议
def paragraph_15367 : Clause :=
  clause 15367 "1.8" "18bf0f6e4cb49020" [
    express .user .possibility .provider [.«被要求与平台或关联方另签附加协议»],
    express .parties .priority .provider [.«相关类别交易服务或交易适用附加条款»]
      { required := [.«附加条款冲突»] }
      (takesPriority := ["对应交易附加条款"])]
    (needs := ["对应交易附加条款"])

-- 会员 · 排除本协议或相关服务协议另约时，双方对应的效果为不影响与平台或关联方订用会员服务协议
def paragraph_15837 : Clause :=
  clause 15837 "1.9" "7031c70b9568e9d7" [
    express .parties .effect .provider [.«不影响与平台或关联方订用会员服务协议»] { excluded := [.«本协议或相关服务协议另约»] }]

-- 服务 · 双方对应的效果为便利注册会员在线下单接单成交管理履行
def paragraph_16127 : Clause :=
  clause 16127 "2.1" "afa50cdc349cd354" [
    express .parties .effect .provider [.«便利注册会员在线下单接单成交管理履行»]]

-- 支付 · 第三方可能支付宝或关联方提供支持
def paragraph_16462 : Clause :=
  clause 16462 "2.1.(i)" "015c469c0f615392" [
    express .external .possibility .provider [.«支付宝或关联方提供支持»]] (sources := [16127])

-- 平台 · 平台可能自身关联方分包商支持
def paragraph_16495 : Clause :=
  clause 16495 "2.1.(ii)" "afe66852a782d6dc" [
    express .provider .possibility .user [.«自身关联方分包商支持»],
    express .provider .power .user [.«无须预告临时永久更换升级修改限制暂停服务功能应用», .«引入新功能应用»],
    express .provider .disclaimer .user [.«暂停或终止相关损失»],
    express .provider .noDuty .user [.«引入新功能应用»],
    express .parties .effect .provider [.«新功能和调整适用本协议»]
      { excluded := [.«平台另行明示»] }] (sources := [16127])

-- 资格 · 双方对应的效果为仅注册会员可用
def paragraph_17263 : Clause :=
  clause 17263 "2.2" "c2f1b692602aac61" [
    express .parties .effect .provider [.«仅注册会员可用»],
    express .user .effect .provider [.«无交易服务使用资格»] { alternatives := [.«会员到期», .«会员提前终止»] },
    express .provider .power .user [.«酌定全部部分退买方或放款卖方»] { required := [.«会员注册终止», .«仍有有效在线交易»] },
    express .user .duty .provider [.«提供有效银行账户供核验»] { required := [.«卖方»] }]

-- 类型 · 平台对应的效果为只提供获准交易类别
def paragraph_18110 : Clause :=
  clause 18110 "2.3" "46d5831611018049" [
    express .provider .effect .user [.«只提供获准交易类别»],
    express .provider .power .user [.«依交易条款限特定会员»],
    express .provider .possibility .user [.«按地区功能不同»],
    express .provider .disclaimer .user [.«同等范围类别可用担保»]]

-- 合法 · 使用交易服务时，用户应确保标的合法且非本条禁止限制
def paragraph_18776 : Clause :=
  clause 18776 "2.4" "275f70862861a862" [
    express .user .duty .provider [.«确保标的合法且非本条禁止限制»] { required := [.«使用交易服务»] }]

-- 侵权 · 交易可能侵平台或第三方权利时，用户不得使用交易服务
def paragraph_19058 : Clause :=
  clause 19058 "2.4.(a)" "f7f08f6cc759f372" [
    express .user .ban .provider [.«使用交易服务»]
      { required := [.«交易可能侵平台或第三方权利»] }] (sources := [18776])

-- 规则 · 交易可能违反所列上架或知产政策时，用户不得使用交易服务
def paragraph_19246 : Clause :=
  clause 19246 "2.4.(b)" "3f08bf1d48ded65e" [
    express .user .ban .provider [.«使用交易服务»]
      { required := [.«交易可能违反所列上架或知产政策»] }] (sources := [18776])

-- 合同 · 交易可能违反本约含交易通用和补充约定时，用户不得使用交易服务
def paragraph_19486 : Clause :=
  clause 19486 "2.4.(c)" "13bad52dc384a059" [
    express .user .ban .provider [.«使用交易服务»]
      { required := [.«交易可能违反本约含交易通用和补充约定»] }] (sources := [18776])

-- 拒绝 · 自认违反合法商品条款时，平台有权拒绝或取消在线交易
def paragraph_19667 : Clause :=
  clause 19667 "2.4@19667" "e22eaa91a9cfa362" [
    express .provider .power .user [.«拒绝或取消在线交易»]
      { required := [.«自认违反合法商品条款»] }] (sources := [18776])

-- 裁量 · 在线交易时，平台有权以任何理由拒绝取消交易、要求额外验证资料
def paragraph_19824 : Clause :=
  clause 19824 "2.5" "94b4340dae1c5b80" [
    express .provider .power .user [.«以任何理由拒绝取消交易», .«要求额外验证资料»] { required := [.«在线交易»] },
    express .provider .possibility .user [.«因风控问题或有理由相信未授权违法或可能担责拒绝取消»],
    express .provider .disclaimer .user [.«拒绝取消相关损害»],
    express .user .duty .provider [.«依要求提供验证资料»] { required := [.«要求额外验证资料»] }]

-- 支付 · 平台可通过支付宝新加坡及关联方支持收款
def paragraph_20718 : Clause :=
  clause 20718 "2.6.(a)" "0ee10fc4c3ead087" [
    express .provider .permission .user [.«通过支付宝新加坡及关联方支持收款»],
    express .parties .effect .provider [.«适用支付宝服务协议»]
      { required := [.«使用支付宝服务»] }]
    (needs := ["支付宝服务协议"])

-- 补充 · 平台可通过自身关联方分包商支持收款
def paragraph_21152 : Clause :=
  clause 21152 "2.6.(a)@21152" "8c7dc9e8c6772852" [
    express .provider .permission .user [.«通过自身关联方分包商支持收款»],
    express .parties .effect .provider [.«适用补充服务协议»]
      { required := [.«使用补充服务»] }]
    (needs := ["阿里巴巴补充服务协议"])

-- 保护 · 平台可为部分交易提供买方保护
def paragraph_21645 : Clause :=
  clause 21645 "2.6.(b)" "37e2741dc0eda085" [
    express .provider .permission .user [.«为部分交易提供买方保护»],
    express .user .possibility .provider [.«须按要求提供保证金»] { required := [.«卖方受邀并另签»] },
    express .provider .permission .user [.«扣减扣留处理计划保证金»] { required := [.«卖方依计划提供保证金»] },
    express .parties .effect .provider [.«交易适用买方保护»] { required := [.«卖方订购计划», .«购买落入保障范围»] }]

-- 支付 · 卖方订购计划且购买落入保障范围时，双方对应的效果为支付宝服务协议3点4不适用
def paragraph_22557 : Clause :=
  clause 22557 "2.6.(i)" "305dbb9e9fd9b60d" [
    express .parties .effect .provider [.«支付宝服务协议3点4不适用»]
      { required := [.«卖方订购计划», .«购买落入保障范围»] }] (sources := [21645])

-- 担保 · 卖方订购计划且购买落入保障范围时，双方对应的效果为补充服务协议3点4不适用
def paragraph_22630 : Clause :=
  clause 22630 "2.6.(ii)" "68118ea3873a087f" [
    express .parties .effect .provider [.«补充服务协议3点4不适用»] { required := [.«卖方订购计划», .«购买落入保障范围»] },
    express .provider .permission .user [.«与卖方不另通知买方增加担保»] { required := [.«计划内交易»] },
    express .parties .effect .provider [.«担保履行修订中止终止依提供方与卖方协议»]] (sources := [21645])

-- 制裁 · 平台有权通过交易条款加违规限制禁止处罚
def paragraph_23245 : Clause :=
  clause 23245 "2.7" "9f934f6307df9add" [
    express .provider .power .user [.«通过交易条款加违规限制禁止处罚»],
    express .provider .disclaimer .user [.«附加处置损失»],
    express .parties .effect .provider [.«合规处置不解释为控制交易»]]

-- 争议 · 买卖争议时，双方对应的效果为按第十条处理
def paragraph_23793 : Clause :=
  clause 23793 "2.8" "2cce8d014aded07a" [
    express .parties .effect .provider [.«按第十条处理»] { required := [.«买卖争议»] },
    express .provider .power .user [.«自行决定争议或部分全部委托»] { required := [.«买卖争议»] },
    express .provider .power .user [.«要求一方或双方交文件», .«酌定接受驳回支持文件»] { required := [.«已受理买卖争议»] },
    express .provider .effect .user [.«非司法仲裁以普通人判断»],
    express .provider .disclaimer .user [.«提交材料真实完整准确保证»],
    express .user .ban .provider [.«就不实误导材料追责平台或关联方»],
    express .user .duty .provider [.«免除赔偿平台及人员相关请求程序费用损失»] { required := [.«买卖争议»] }]

-- 权力 · 在线交易时，平台有权拒绝或取消在线交易
def paragraph_25105 : Clause :=
  clause 25105 "2.9" "16e33a55f86702d6" [
    express .provider .power .user [.«拒绝或取消在线交易»] { required := [.«在线交易»] },
    express .provider .noDuty .user [.«拒绝或取消在线交易»] { required := [.«在线交易»] },
    express .provider .disclaimer .user [.«拒绝取消相关损害»],
    express .provider .power .user [.«决定争议含依约指示汇出支付宝持款»] { required := [.«买卖争议»] },
    express .provider .noDuty .user [.«决定争议»] { required := [.«买卖争议»] },
    express .provider .power .user [.«随时修改补充交易条款»] { excluded := [.«法律禁止»] },
    express .provider .power .user [.«就未列事项决定争议»]
      { required := [.«已考虑证据惯例及双方权益»],
        excluded := [.«法律禁止»] },
    express .parties .effect .provider [.«合规拒绝取消不解释为控制交易»]]

-- 记录 · 在线交易争议，排除法律禁止时，双方适用顺序为平台记录优先且终局
def paragraph_26674 : Clause :=
  clause 26674 "2.10" "11e3f99797ae77c8" [
    express .parties .priority .provider [.«平台记录优先且终局»]
      { required := [.«在线交易争议»],
        excluded := [.«法律禁止»] }
      (takesPriority := ["交易服务协议2.10"])]
    (needs := ["交易服务协议2.10"])

-- 融资 · 第三方融资事项
def paragraph_26889 : Clause :=
  clause 26889 "2.11" "ff4e0eab4c3d1149" [] (reason := "第三方融资事项")

-- 同意 · 买卖双方同意以下安排
def paragraph_26949 : Clause :=
  clause 26949 "2.11@26949" "d625475e9e21cb4c" [] (sources := [26889]) (reason := "买卖双方同意以下安排")

-- 放款 · 平台声明免于承担保证第三方融资及融资责任
def paragraph_26965 : Clause :=
  clause 26965 "2.11.a" "7152e9996a19ae29" [
    express .provider .disclaimer .user [.«保证第三方融资及融资责任»]] (sources := [26949])

-- 披露 · 为在线交易融资时，平台可向贷款方披露买卖双方及交易信息
def paragraph_27320 : Clause :=
  clause 27320 "2.11.b" "bd1240465da06c93" [
    express .provider .permission .user [.«向贷款方披露买卖双方及交易信息»]
      { required := [.«为在线交易融资»] }] (sources := [26949])

-- 争议 · 贷款争议时，双方对应的效果为买方与贷款方解决
def paragraph_27558 : Clause :=
  clause 27558 "2.11.c" "1a96aeac43cefb81" [
    express .parties .effect .provider [.«买方与贷款方解决»] { required := [.«贷款争议»] },
    express .provider .noDuty .user [.«解决或协助解决»] { required := [.«贷款争议»] }] (sources := [26949])

-- 身份 · 双方对应的效果为在线供应与购买取得标的注册会员分别为卖方买方
def paragraph_27900 : Clause :=
  clause 27900 "3.1" "b58bcb6e1dbd2208" [
    express .parties .effect .provider [.«在线供应与购买取得标的注册会员分别为卖方买方»]]

-- 订单 · 买卖方时，用户应在线填交接受标准订单并自定价格数量规格质量检验发货等
def paragraph_28209 : Clause :=
  clause 28209 "3.2" "295ceb3316e2fae6" [
    express .user .duty .otherUser [.«在线填交接受标准订单并自定价格数量规格质量检验发货等»] { required := [.«买卖方»] }]

-- 进口 · 买方且指定速卖通主站俄站或应用成交，排除买卖另约或法律禁止时，用户对应的效果为为海关税务登记进口人
def paragraph_28803 : Clause :=
  clause 28803 "3.2.a" "ec004228cbb6427d" [
    express .user .effect .provider [.«为海关税务登记进口人»]
      { required := [.«买方», .«指定速卖通主站俄站或应用成交»],
        excluded := [.«买卖另约», .«法律禁止»] }] (sources := [28209])

-- 风险 · 买方且指定天猫俄站交易且已实际送达指定地址，排除法律禁止时，用户承担的责任为毁损丢失风险
def paragraph_29085 : Clause :=
  clause 29085 "3.2.b" "872beb71702e0d59" [
    express .user .liability .provider [.«毁损丢失风险»]
      { required := [.«买方», .«指定天猫俄站交易», .«已实际送达指定地址»],
        excluded := [.«法律禁止»] }] (sources := [28209])

-- 转移 · 指定天猫俄站交易且俄联邦购买，排除法律禁止，依相关协议3点3a确认或相关协议3点3b期限届满时，双方对应的效果为不影响风险但所有权移给买方
def paragraph_29379 : Clause :=
  clause 29379 "3.2.c" "0fc14feaf2fe7eab" [
    express .parties .effect .provider [.«不影响风险但所有权移给买方»]
      { required := [.«指定天猫俄站交易», .«俄联邦购买»],
        excluded := [.«法律禁止»],
        alternatives := [.«依相关协议3点3a确认», .«相关协议3点3b期限届满»] }] (sources := [28209])
    (needs := ["支付宝服务协议3.3", "补充服务协议3.3"])

-- 不足 · 合理认为信息不足以成立有约束力合同时，平台有权无责拒绝处理或取消交易
def paragraph_30015 : Clause :=
  clause 30015 "3.2@30015" "0af9e086ec852574" [
    express .provider .power .user [.«无责拒绝处理或取消交易»] { required := [.«合理认为信息不足以成立有约束力合同»] }]

-- 履行 · 买卖方时，用户应依订单交易条款及本约完成交易
def paragraph_30302 : Clause :=
  clause 30302 "3.3" "684af1c11bf0f580" [
    express .user .duty .otherUser [.«依订单交易条款及本约完成交易»] { required := [.«买卖方»] },
    express .user .ban .otherUser [.«取消交易»] { required := [.«买卖方»], excluded := [.«符合相关交易条款»] }]

-- 关系 · 双方对应的效果为仅买卖双方交易平台非当事人或代理
def paragraph_30757 : Clause :=
  clause 30757 "3.4" "79fbdb82ec3d865b" [
    express .parties .effect .provider [.«仅买卖双方交易平台非当事人或代理»],
    express .provider .permission .user [.«形式审查»] { required := [.«适用形式审查»] },
    express .provider .disclaimer .user [.«标的质量安全合法可用及履约能力»] { excluded := [.«法律禁止»] },
    express .user .ban .provider [.«就交易含违约部分或不履行损失追责平台关联方代理»]]

-- 价款 · 买方，排除站内直接另给选择时，用户应通过支付宝或平台付全部列明价款
def paragraph_31771 : Clause :=
  clause 31771 "3.5" "0731b1e2a6a32488" [
    express .user .duty .otherUser [.«通过支付宝或平台付全部列明价款»]
      { required := [.«买方»],
        excluded := [.«站内直接另给选择»] },
    express .parties .effect .provider [.«经平台支付宝关联方或注册第三方账户代收», .«全额支付构成向卖方最终付款»]
      { required := [.«使用对应渠道»] },
    express .user .effect .provider [.«付款义务完全履行»] { required := [.«买方», .«支付宝或平台账户收到全款»] }]

-- 支付 · 使用支付宝服务时，第三方对应的效果为支付宝支持付款
def paragraph_32982 : Clause :=
  clause 32982 "3.6" "889cbec8e4751265" [
    express .external .effect .user [.«支付宝支持付款»] { required := [.«使用支付宝服务»] },
    express .external .ban .user [.«处置交易资金»]
      { required := [.«使用支付宝服务»],
        excluded := [.«按双方同意本约及支付协议»] },
    express .user .effect .provider [.«同意依约延结算»]
      { required := [.«使用支付宝服务», .«卖方»] }]
    (needs := ["支付宝服务协议"])

-- 属性 · 使用支付宝服务时，双方对应的效果为支付宝非银行非受信托管且不控制标的、双方无利息收益
def paragraph_33483 : Clause :=
  clause 33483 "3.6@33483" "f77e7718539f3f6c" [
    express .parties .effect .provider [.«支付宝非银行非受信托管且不控制标的», .«双方无利息收益»]
      { required := [.«使用支付宝服务»] },
    express .external .disclaimer .user [.«标的责任身份及交易完成保证»]
      { required := [.«使用支付宝服务»] }] (sources := [32982])

-- 补充 · 使用补充服务时，平台对应的效果为支持付款
def paragraph_34111 : Clause :=
  clause 34111 "3.6@34111" "5ba3d0bdbf6b1f0f" [
    express .provider .effect .user [.«支持付款»] { required := [.«使用补充服务»] },
    express .provider .ban .user [.«处置交易资金»]
      { required := [.«使用补充服务»],
        excluded := [.«按双方同意本约及补充协议»] },
    express .user .effect .provider [.«同意依约延结算»]
      { required := [.«使用补充服务», .«卖方»] }]
    (needs := ["补充服务协议"])

-- 属性 · 使用补充服务时，双方对应的效果为平台非银行非受信托管且不控制标的、双方无利息收益
def paragraph_34677 : Clause :=
  clause 34677 "3.6@34677" "7ae9477319aa1199" [
    express .parties .effect .provider [.«平台非银行非受信托管且不控制标的», .«双方无利息收益»]
      { required := [.«使用补充服务»] },
    express .provider .disclaimer .user [.«标的责任身份及交易完成保证»]
      { required := [.«使用补充服务»] }] (sources := [34111])

-- 拒付 · 平台可能合作伙伴提供支付方式
def paragraph_35392 : Clause :=
  clause 35392 "3.7" "950f8f0b7b563bd8" [
    express .provider .possibility .user [.«合作伙伴提供支付方式»],
    express .provider .power .user [.«退合作方要求款且对卖方无责»] { required := [.«支付合作方要求拒付或退款»] },
    express .provider .effort .user [.«协助参与合作方争议程序»],
    express .user .liability .provider [.«参与额外费用»] { required := [.«参与需另付费»] }]

-- 供应 · 用户可自费自选一个或多个仓储物流验货保险等供应商
def paragraph_36028 : Clause :=
  clause 36028 "3.8" "6cfa004cc6cf906a" [
    express .user .permission .provider [.«自费自选一个或多个仓储物流验货保险等供应商»],
    express .user .possibility .provider [.«须在线接受指定伙伴条件»],
    express .user .duty .otherUser [.«双方独立安排运送»] { excluded := [.«平台另行安排»] },
    express .user .duty .otherUser [.«负责最后一公里配送»]
      { required := [.«买方», .«使用国际站», .«按约定贸易术语交付»],
        excluded := [.«买卖另约»] },
    express .user .ban .provider [.«就供应商服务追责平台关联方代理»],
    express .user .duty .provider [.«确保供应商遵守两站使用及隐私条款»]] (needs := ["两站使用条款及隐私政策"])

-- 指令 · 卖方，买方经平台使用服务或支付宝在线结算交易涉及服务时，用户对应的效果为视为指示平台传支付指令由支付宝从买方款支付第三方
def paragraph_37623 : Clause :=
  clause 37623 "3.8@37623" "4293f803ecdc5e5c" [
    express .user .effect .provider [.«视为指示平台传支付指令由支付宝从买方款支付第三方»]
      { required := [.«卖方»],
        alternatives := [.«买方经平台使用服务», .«支付宝在线结算交易涉及服务»] }] (sources := [36028])

-- 代理 · 双方对应的效果为必须聘请者仅为聘用方代理
def paragraph_38185 : Clause :=
  clause 38185 "3.9" "61cdf12eb0e86e43" [
    express .parties .effect .provider [.«必须聘请者仅为聘用方代理»],
    express .user .liability .otherUser [.«对方所受代理不履行或违约全责»] { required := [.«代理违约或不履行»] }]

-- 收费 · 平台对应的效果为按公布标准收服务费、不控制标的
def paragraph_38640 : Clause :=
  clause 38640 "4.1" "9578eb1d690e4a52" [
    express .provider .effect .user [.«按公布标准收服务费», .«不控制标的»],
    express .provider .power .user [.«为其他类型交易收费»] { required := [.«已提前站内通知»] },
    express .provider .permission .user [.«指示支付宝放款时扣到期服务费»]
      { required := [.«使用支付宝服务»],
        excluded := [.«款项来自指定地区»] },
    express .provider .permission .user [.«指示俄罗斯控股扣到期服务费»]
      { required := [.«使用支付宝服务», .«款项来自指定地区»] },
    express .provider .disclaimer .user [.«所支付标的及交易必成»],
    express .external .disclaimer .user [.«所支付标的责任»]]

-- 外费 · 双方对应的效果为平台费不含第三方费用及税费
def paragraph_39610 : Clause :=
  clause 39610 "4.2" "8dcbb67fe6f6c27e" [
    express .parties .effect .provider [.«平台费不含第三方费用及税费»],
    express .user .duty .external [.«自行与第三方结费»]]

-- 税费 · 双方对应的效果为平台费不含税关税政府征费财务费
def paragraph_39943 : Clause :=
  clause 39943 "4.3" "2b90dea519bdb51a" [
    express .parties .effect .provider [.«平台费不含税关税政府征费财务费»],
    express .user .duty .provider [.«承担支付额外税费和适用交易税及汇款财务费»],
    express .user .duty .provider [.«赔平台»] { required := [.«未付适用税»] },
    express .user .duty .provider [.«向平台支付税费关税»] { required := [.«平台依法须收扣»] },
    express .provider .permission .user [.«从汇款支付财务费», .«扣交易财务费»],
    express .external .permission .user [.«支付宝扣交易财务费»],
    express .user .liability .provider [.«银行手续费»] { required := [.«收款方»] }]

-- 协助 · 用户应发通知提供必要资料批准及合理协助
def paragraph_41103 : Clause :=
  clause 41103 "5.1" "656c19cd24ad99bf" [
    express .user .duty .provider [.«发通知提供必要资料批准及合理协助»],
    express .provider .disclaimer .user [.«迟延取消资金处理等损害»] { required := [.«未协助导致延误取消或处理资金»] }]

-- 保证 · 以下各项交易承诺
def paragraph_41677 : Clause :=
  clause 41677 "5.2" "277939d17c9d6c15" [] (reason := "以下各项交易承诺")

-- 合法 · 用户应善意使用并守法含反洗钱反恐融资
def paragraph_41745 : Clause :=
  clause 41745 "5.2.a" "dcc5f3499ea6fba3" [
    express .user .duty .provider [.«善意使用并守法含反洗钱反恐融资»]] (sources := [41677])

-- 信息 · 用户应所供信息真实合法准确不虚假欺骗误导
def paragraph_41940 : Clause :=
  clause 41940 "5.2.b" "3129aa320a0fb5cf" [
    express .user .duty .provider [.«所供信息真实合法准确不虚假欺骗误导»]] (sources := [41677])

-- 欺诈 · 用户不得欺诈平台关联方用户或参与非法活动含禁品交易
def paragraph_42112 : Clause :=
  clause 42112 "5.2.c" "dcfce692ffaa7233" [
    express .user .ban .provider [.«欺诈平台关联方用户或参与非法活动含禁品交易»]] (sources := [41677])

-- 权源 · 产品卖方时，用户应保证有权出售经销出口且不侵权
def paragraph_42349 : Clause :=
  clause 42349 "5.2.d" "ec1123d317faadd0" [
    express .user .duty .provider [.«保证有权出售经销出口且不侵权»]
      { required := [.«产品卖方»] }] (sources := [41677])

-- 所有 · 产品卖方时，用户应保证合法所有权且产品符合描述要求
def paragraph_42581 : Clause :=
  clause 42581 "5.2.e" "a29e96c1bbce132c" [
    express .user .duty .provider [.«保证合法所有权且产品符合描述要求»]
      { required := [.«产品卖方»] }] (sources := [41677])

-- 技能 · 服务卖方时，用户应以合理技能谨慎提供服务
def paragraph_42765 : Clause :=
  clause 42765 "5.2.f" "f7c08abe5433782c" [
    express .user .duty .otherUser [.«以合理技能谨慎提供服务»] { required := [.«服务卖方»] }] (sources := [41677])

-- 加州 · 仅限适用警示的产品卖方
def paragraph_42886 : Clause :=
  clause 42886 "5.2.g" "0d65198121ff0463" [] (sources := [41677]) (reason := "仅限适用警示的产品卖方")

-- 展示 · 需加州65号警示卖家时，用户应及时在详情页依法展示65号警示
def paragraph_43041 : Clause :=
  clause 43041 "5.2.(a)" "e841b9b75101cf83" [
    express .user .duty .provider [.«及时在详情页依法展示65号警示»]
      { required := [.«需加州65号警示卖家»] }] (sources := [42886])

-- 代示 · 需加州65号警示卖家时，平台可代为展示65号警示
def paragraph_43155 : Clause :=
  clause 43155 "5.2.(b)" "d59a43bcaf774131" [
    express .provider .permission .user [.«代为展示65号警示»]
      { required := [.«需加州65号警示卖家»] }] (sources := [42886])

-- 变更 · 需加州65号警示卖家，排除需修改或不再法定要求时，用户不得修订移除警示
def paragraph_43237 : Clause :=
  clause 43237 "5.2.(c)" "9938a6062377e1aa" [
    express .user .ban .provider [.«修订移除警示»]
      { required := [.«需加州65号警示卖家»],
        excluded := [.«需修改», .«不再法定要求»] }] (sources := [42886])

-- 违约 · 平台认为非善意滥用或违约，排除法律禁止时，平台有权随时无责取消交易、惩罚暂停终止交易服务及直接间接停终会员资格
def paragraph_43407 : Clause :=
  clause 43407 "5.3" "c2ef7f9d3579cffe" [
    express .provider .power .user [.«随时无责取消交易», .«惩罚暂停终止交易服务及直接间接停终会员资格»]
      { required := [.«平台认为非善意滥用或违约»],
        excluded := [.«法律禁止»] }]

-- 账户 · 平台认为非善意滥用或违约，排除法律禁止时，平台有权限期暂停阿里交易功能或永久终止账户使用权
def paragraph_44241 : Clause :=
  clause 44241 "5.3.(i)" "892c77de692c8bfc" [
    express .provider .power .user [.«限期暂停阿里交易功能或永久终止账户使用权»]
      { required := [.«平台认为非善意滥用或违约»],
        excluded := [.«法律禁止»] }] (sources := [43407])

-- 支付 · 平台认为非善意滥用或违约，排除法律禁止时，平台有权无责授权支付宝限期暂停交易功能或永久终止账户使用权
def paragraph_44449 : Clause :=
  clause 44449 "5.3.(ii)" "a823f08172075d1f" [
    express .provider .power .user [.«无责授权支付宝限期暂停交易功能或永久终止账户使用权»]
      { required := [.«平台认为非善意滥用或违约»],
        excluded := [.«法律禁止»] },
    express .provider .permission .user [.«公布违约调查结果处罚记录»]] (sources := [43407])

-- 税款 · 排除税款应由平台支付或平台依法计算征收或缴纳时，用户应自缴交易标的相关税关税征费等
def paragraph_44882 : Clause :=
  clause 44882 "5.4" "c712a0a3c566d91d" [
    express .user .duty .provider [.«自缴交易标的相关税关税征费等»] { excluded := [.«税款应由平台支付», .«平台依法计算征收或缴纳»] },
    express .provider .power .user [.«单方增减相关税费附加费用含自身应缴»]]

-- 反馈 · 用户不得损害评价系统包括小号刷好评和无据差评
def paragraph_45907 : Clause :=
  clause 45907 "5.5" "8a1cc8fc2a797292" [
    express .user .ban .provider [.«损害评价系统包括小号刷好评和无据差评»]]

-- 赔偿 · 排除法律禁止，使用交易服务引起或违反协议引起时，用户应赔平台及关联方人员代理使免直接间接损失含全额法律费用
def paragraph_46222 : Clause :=
  clause 46222 "5.6" "eaee48767d6e341f" [
    express .user .duty .provider [.«赔平台及关联方人员代理使免直接间接损失含全额法律费用»]
      { excluded := [.«法律禁止»],
        alternatives := [.«使用交易服务引起», .«违反协议引起»] },
    express .provider .power .user [.«独占抗辩控制»] { required := [.«用户应赔事项»] },
    express .user .duty .provider [.«配合主张可用抗辩»] { required := [.«平台接管抗辩»] }]

-- 信息 · 申请交易服务或使用交易服务时，平台可为管理处理运营使用信用业务个人财务等交易资料、按已同意政策或收集声明方式使用
def paragraph_46931 : Clause :=
  clause 46931 "5.7" "017c402742ccd30e" [
    express .provider .permission .user [.«为管理处理运营使用信用业务个人财务等交易资料», .«按已同意政策或收集声明方式使用»]
      { alternatives := [.«申请交易服务», .«使用交易服务»] }]
    (needs := ["交易隐私政策或个人信息收集声明"])

-- 保密 · 用户应保密并取合理保护措施
def paragraph_47848 : Clause :=
  clause 47848 "6.1" "f201e8f6302d14f5" [
    express .user .duty .provider [.«保密并取合理保护措施»],
    express .user .duty .provider [.«促关联方不直接间接泄露»] { excluded := [.«依法必须披露»] },
    express .user .ban .provider [.«使用保密信息»] { excluded := [.«交易相关且合理必要»] },
    express .group .ban .provider [.«使用保密信息»] { excluded := [.«交易相关且合理必要»] },
    express .user .ban .provider [.«直接间接泄露保密信息»] { excluded := [.«依法必须披露»] },
    express .user .ban .provider [.«保留保密信息»] { excluded := [.«交易必要», .«法定义务必要»] },
    express .user .duty .provider [.«立即删除保密信息»]
      { alternatives := [.«交易或服务终止», .«不再需满足法定义务»] } (reading := .anyEnd),
    express .user .duty .provider [.«立即删除保密信息»]
      { excluded := [.«交易必要», .«法定义务必要»] } (reading := .continuedNeed)]

-- 定义 · 排除已公开或后非因违反保密而公开时，双方对应的效果为其他会员平台及关联方所供资料视为保密
def paragraph_48983 : Clause :=
  clause 48983 "6.2" "225ec1655a77b825" [
    express .parties .effect .provider [.«其他会员平台及关联方所供资料视为保密»]
      { excluded := [.«已公开», .«后非因违反保密而公开»] }]

-- 隐私 · 用户应阅读适用的买卖方信息政策
def paragraph_49339 : Clause :=
  clause 49339 "6.3" "eaa74d29868cdf5d" [
    express .user .duty .provider [.«阅读适用的买卖方信息政策»],
    express .parties .effect .provider [.«区分国际站和速卖通或俄站隐私文件»]]
    (needs := ["阿里巴巴隐私政策", "全球速卖通隐私政策@AAP", "俄站隐私政策"])

-- 卖家 · 卖方时，用户应持续独立合规含直销与响应个人权利请求
def paragraph_50117 : Clause :=
  clause 50117 "6.4" "b4629e1bffe254cf" [
    express .user .duty .provider [.«持续独立合规含直销与响应个人权利请求»] { required := [.«卖方»] },
    express .user .duty .provider [.«独立留记录»] { required := [.«卖方», .«法律要求»] },
    express .provider .disclaimer .user [.«卖方履责及向卖方承担己方关联方法定义务合规责任»],
    express .parties .effect .provider [.«平台与卖方各负独立义务»]]

-- 担保 · 用户承担的责任为使用风险及自行信赖会员资料后果
def paragraph_51769 : Clause :=
  clause 51769 "7.1" "75a633d4e34649ef" [
    express .user .liability .provider [.«使用风险及自行信赖会员资料后果»],
    express .provider .effect .user [.«按现状可用含瑕疵提供»] { required := [.«法律允许»] },
    express .provider .disclaimer .user [.«及时无中断无错信息真实性质量适用不侵权等担保含已知可预见»] { required := [.«法律允许»] },
    express .group .disclaimer .user [.«所列明示默示担保»] { required := [.«法律允许»] }]

-- 限责 · 法律允许，使用交易服务或不能使用交易服务时，平台声明免于承担间接损害、衍生附带特殊惩罚损害含利润数据
def paragraph_52952 : Clause :=
  clause 52952 "7.2" "f6802a01403f7d01" [
    express .provider .disclaimer .user [.«间接损害», .«衍生附带特殊惩罚损害含利润数据»]
      { required := [.«法律允许»],
        alternatives := [.«使用交易服务», .«不能使用交易服务»] },
    express .provider .effect .user [.«有关交易服务总责至服务费与一千美元较高者含关联方代理»] { required := [.«在线交易服务索赔»] }]

-- 地域 · 当地禁止限制附带或衍生责任时，平台可能前述排除限制部分全部不适用
def paragraph_53681 : Clause :=
  clause 53681 "7.3" "4ec6f501731e142c" [
    express .provider .possibility .user [.«前述排除限制部分全部不适用»] { required := [.«当地禁止限制附带或衍生责任»] },
    express .parties .effect .provider [.«无意影响当地其他权利»]]

-- 不可抗 · 超合理控制含设备天灾战争政府第三人疫情等时，平台声明免于承担交易服务延迟故障中断
def paragraph_54179 : Clause :=
  clause 54179 "@54179" "8b79a426552caf48" [
    express .provider .disclaimer .user [.«交易服务延迟故障中断»] { required := [.«超合理控制含设备天灾战争政府第三人疫情等»] },
    express .group .disclaimer .user [.«交易服务延迟故障中断»] { required := [.«超合理控制含设备天灾战争政府第三人疫情等»] }]

-- 通知 · 对用户法律通知，排除另有明文或改用邮寄时，平台应发最新会员资料电邮
def paragraph_55114 : Clause :=
  clause 55114 "@55114" "46adc0690e2f01bf" [
    express .provider .duty .user [.«发最新会员资料电邮»]
      { required := [.«对用户法律通知»],
        excluded := [.«另有明文», .«改用邮寄»] },
    express .user .effect .provider [.«视为收到通知»]
      { required := [.«最新资料电邮发出满二十四小时»],
        excluded := [.«获知邮箱无效»] },
    express .provider .permission .user [.«邮寄最新资料地址»],
    express .user .effect .provider [.«视为收到通知»] { required := [.«邮寄后第五天»] },
    express .user .duty .provider [.«面交快递或挂号寄香港26楼法务»]
      { required := [.«向平台法律通知»],
        excluded := [.«另有明文», .«俄罗斯控股收件»] }]

-- 特例 · 向平台法律通知且俄罗斯控股收件，排除另有明文时，用户应面交快递挂号寄新加坡指定法务
def paragraph_55927 : Clause :=
  clause 55927 "@55927" "9d71e52b6f17378c" [
    express .user .duty .provider [.«面交快递挂号寄新加坡指定法务»]
      { required := [.«向平台法律通知», .«俄罗斯控股收件»],
        excluded := [.«另有明文»] }] (sources := [55114])

-- 法律 · 排除适用法另有规定时，双方对应的效果为香港法排除冲突规则
def paragraph_56155 : Clause :=
  clause 56155 "10.1" "fbf7b4154362af99" [
    express .parties .effect .provider [.«香港法排除冲突规则»] { excluded := [.«适用法另有规定»] }]

-- 谈判 · 协议交易或服务争议时，双方应友好谈判解决
def paragraph_56382 : Clause :=
  clause 56382 "10.2" "e0343251003ea0aa" [
    express .parties .duty .provider [.«友好谈判解决»] { required := [.«协议交易或服务争议»] }]

-- 买卖 · 英文 each 分别校验双方均未申请和非双方都申请的读法
def paragraph_56652 : Clause :=
  clause 56652 "10.3" "3d4220407365c9c3" [
    express .user .duty .provider [.«提交平台决定»] { required := [.«买卖争议», .«未在交易条款期限谈妥»] },
    express .user .duty .provider [.«收决定后二十日内提请HKIAC并通知平台»]
      { required := [.«买卖争议», .«不服平台决定»],
        excluded := [.«适用法另有规定»] },
    express .parties .effect .provider [.«视为同意平台决定终局且有约束»]
      { required := [.«买卖争议»],
        alternatives := [.«买方二十日未申请», .«卖方二十日未申请»] } (reading := .onePartyLate),
    express .parties .effect .provider [.«视为同意平台决定终局且有约束»]
      { required := [.«买卖争议», .«买方二十日未申请», .«卖方二十日未申请»] } (reading := .bothPartiesLate),
    express .provider .power .user [.«指示支付宝按决定处理所持款»] { required := [.«终局决定», .«使用支付宝服务»] },
    express .provider .power .user [.«按决定处理平台持款»] { required := [.«终局决定», .«使用补充服务»] },
    express .user .effect .provider [.«视为放弃针对平台支付宝及关联方代理请求»] { required := [.«终局决定», .«买卖方»] }]

-- 平台 · 与平台争议且协商未解，排除适用法另有规定时，双方应提交HKIAC终局仲裁
def paragraph_58002 : Clause :=
  clause 58002 "10.4" "8140b0b0669b65ac" [
    express .parties .duty .provider [.«提交HKIAC终局仲裁»]
      { required := [.«与平台争议», .«协商未解»],
        excluded := [.«适用法另有规定»] }]

-- 仲裁 · HKIAC受理时，双方对应的效果为依申请时规则及本条修订独任仲裁、申请方指定电话网络或纯书面
def paragraph_58342 : Clause :=
  clause 58342 "10.5" "ee419bc15def2c35" [
    express .parties .effect .provider [.«依申请时规则及本条修订独任仲裁», .«申请方指定电话网络或纯书面»]
      { required := [.«HKIAC受理»] },
    express .parties .effect .provider [.«香港进行英文仲裁»]
      { required := [.«HKIAC受理»],
        excluded := [.«另有约定»] },
    express .parties .ban .provider [.«本人或证人出庭»]
      { required := [.«HKIAC受理»],
        excluded := [.«另有约定»] },
    express .parties .effect .provider [.«裁决终局有拘束力»] { required := [.«HKIAC裁决»] },
    express .parties .effect .provider [.«败方负担仲裁费»]
      { required := [.«HKIAC裁决»],
        excluded := [.«裁决另定»] }]
    (needs := ["HKIAC仲裁规则"])

-- 赔偿 · 违反第十条对平台或关联方起诉时，用户应赔偿使平台关联方代理人员免损
def paragraph_59232 : Clause :=
  clause 59232 "10.6" "875be645d868a07c" [
    express .user .duty .provider [.«赔偿使平台关联方代理人员免损»] { required := [.«违反第十条对平台或关联方起诉»] }]

-- 期限 · 事由发生超过一年时，用户不得按本协议向平台或关联方提主张
def paragraph_59666 : Clause :=
  clause 59666 "10.7" "b0e526dcf3370731" [
    express .user .ban .provider [.«按本协议向平台或关联方提主张»] { required := [.«事由发生超过一年»] }]

-- 衡平 · 仲裁前或仲裁中时，双方可向有管辖权法院寻求禁令或其他衡平救济
def paragraph_59867 : Clause :=
  clause 59867 "10.8" "2d25fc7e57ada86d" [
    express .parties .permission .provider [.«向有管辖权法院寻求禁令或其他衡平救济»]
      { alternatives := [.«仲裁前», .«仲裁中»] },
    express .parties .priority .provider [.«仲裁前中衡平例外优先»]
      { alternatives := [.«仲裁前», .«仲裁中»] }
      (takesPriority := ["交易协议10.8"])]
    (needs := ["交易协议10.8"])

-- 完整 · 双方对应的效果为构成完整约定替代同事项先前口头书面约定
def paragraph_60114 : Clause :=
  clause 60114 "11.1" "4b086f094791b2d2" [
    express .parties .effect .provider [.«构成完整约定替代同事项先前口头书面约定»]]

-- 分割 · 条款被认定无效或不可执行时，双方对应的效果为删除该项其余继续有效执行
def paragraph_60376 : Clause :=
  clause 60376 "11.2" "57046d252995e1f2" [
    express .parties .effect .provider [.«删除该项其余继续有效执行»] { required := [.«条款被认定无效或不可执行»] }]

-- 标题 · 双方对应的效果为标题仅参考不界定解释范围
def paragraph_60566 : Clause :=
  clause 60566 "11.3" "8f3f499c5ce03bec" [
    express .parties .effect .provider [.«标题仅参考不界定解释范围»]]

-- 关系 · 双方对应的效果为独立缔约不成立代理合伙合资雇佣特许
def paragraph_60711 : Clause :=
  clause 60711 "11.4" "9d0bab0a9541ce2b" [
    express .parties .effect .provider [.«独立缔约不成立代理合伙合资雇佣特许»]]

-- 放弃 · 双方对应的效果为未行权不构成放弃及于后续类似违约、仅书面放弃生效
def paragraph_60879 : Clause :=
  clause 60879 "11.5" "f42424e7610be456" [
    express .parties .effect .provider [.«未行权不构成放弃及于后续类似违约», .«仅书面放弃生效»]]

-- 转让 · 平台有权向关联方或权益继承人转让协议
def paragraph_61149 : Clause :=
  clause 61149 "11.6" "30896c6568e9f148" [
    express .provider .power .user [.«向关联方或权益继承人转让协议»],
    express .provider .permission .user [.«分派部分权责给承包商或其他第三方»],
    express .user .ban .provider [.«全部或部分转让协议»]]

def agreement : Agreement where
  version := "alibaba-aliexpress-transaction-us-5649a3f86d4a5176"
  operator := "Alibaba.com Singapore E-Commerce Private Limited 与大陆交易的 Alibaba (China) Technology Co Ltd 等按 1.1 分配"
  clauses := [
    paragraph_7092, paragraph_7413, paragraph_7988, paragraph_8420,
    paragraph_8698, paragraph_9776, paragraph_9953, paragraph_10229,
    paragraph_10549, paragraph_10780, paragraph_11087, paragraph_11854,
    paragraph_12550, paragraph_12790, paragraph_12841, paragraph_12856,
    paragraph_12884, paragraph_12909, paragraph_12938, paragraph_12994,
    paragraph_13048, paragraph_13079, paragraph_13123, paragraph_13160,
    paragraph_13539, paragraph_13597, paragraph_14124, paragraph_14851,
    paragraph_15268, paragraph_15367, paragraph_15837, paragraph_16127,
    paragraph_16462, paragraph_16495, paragraph_17263, paragraph_18110,
    paragraph_18776, paragraph_19058, paragraph_19246, paragraph_19486,
    paragraph_19667, paragraph_19824, paragraph_20718, paragraph_21152,
    paragraph_21645, paragraph_22557, paragraph_22630, paragraph_23245,
    paragraph_23793, paragraph_25105, paragraph_26674, paragraph_26889,
    paragraph_26949, paragraph_26965, paragraph_27320, paragraph_27558,
    paragraph_27900, paragraph_28209, paragraph_28803, paragraph_29085,
    paragraph_29379, paragraph_30015, paragraph_30302, paragraph_30757,
    paragraph_31771, paragraph_32982, paragraph_33483, paragraph_34111,
    paragraph_34677, paragraph_35392, paragraph_36028, paragraph_37623,
    paragraph_38185, paragraph_38640, paragraph_39610, paragraph_39943,
    paragraph_41103, paragraph_41677, paragraph_41745, paragraph_41940,
    paragraph_42112, paragraph_42349, paragraph_42581, paragraph_42765,
    paragraph_42886, paragraph_43041, paragraph_43155, paragraph_43237,
    paragraph_43407, paragraph_44241, paragraph_44449, paragraph_44882,
    paragraph_45907, paragraph_46222, paragraph_46931, paragraph_47848,
    paragraph_48983, paragraph_49339, paragraph_50117, paragraph_51769,
    paragraph_52952, paragraph_53681, paragraph_54179, paragraph_55114,
    paragraph_55927, paragraph_56155, paragraph_56382, paragraph_56652,
    paragraph_58002, paragraph_58342, paragraph_59232, paragraph_59666,
    paragraph_59867, paragraph_60114, paragraph_60376, paragraph_60566,
    paragraph_60711, paragraph_60879, paragraph_61149]

end Lean4Terms.Corporations.Alibaba.AliExpress.US.Transaction.Effective20250401H5649a3f8
