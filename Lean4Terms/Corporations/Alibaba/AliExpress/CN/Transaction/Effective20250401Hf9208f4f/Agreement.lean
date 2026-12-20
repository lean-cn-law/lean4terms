import Lean4Terms.Domains.Terms.Agreement

namespace Lean4Terms.Corporations.Alibaba.AliExpress.CN.Transaction.Effective20250401Hf9208f4f

open Lean4Terms.Agreements

-- 阅读 · 用户被建议注意责任限制争议准据法和管辖
def paragraph_2381 : Clause :=
  clause 2381 "@2381" "8f5a3fbfd84e9c98" [
    express .user .advice .provider [.«注意责任限制争议准据法和管辖»]]

-- 排除 · 速卖通欧盟消费者时，双方对应的效果为改用欧盟消费者交易协议
def paragraph_2509 : Clause :=
  clause 2509 "@2509" "618e794b88149ea3" [
    express .parties .effect .provider [.«改用欧盟消费者交易协议»] { required := [.«速卖通欧盟消费者»] },
    express .parties .effect .provider [.«改用韩国交易协议»]
      { required := [.«速卖通韩国用户»] }]
    (needs := ["欧盟消费者交易协议", "韩国用户交易协议"])

-- 范围 · 排除速卖通欧盟消费者或速卖通韩国用户时，双方对应的效果为规范所列门户在线商品服务交易
def paragraph_2661 : Clause :=
  clause 2661 "@2661" "e6d656d8125bc336" [
    express .parties .effect .provider [.«规范所列门户在线商品服务交易»]
      { excluded := [.«速卖通欧盟消费者», .«速卖通韩国用户»] }]

-- 国际 · 双方对应的效果为包含国际站网站手机及应用交易门户
def paragraph_2805 : Clause :=
  clause 2805 "第一部分.(a)" "bed8f44b4269d24c" [
    express .parties .effect .provider [.«包含国际站网站手机及应用交易门户»]] (sources := [2661])

-- 速卖通 · 双方对应的效果为包含速卖通俄站天猫俄站移动应用
def paragraph_2915 : Clause :=
  clause 2915 "第一部分.(b)" "e105f8ef644f9853" [
    express .parties .effect .provider [.«包含速卖通俄站天猫俄站移动应用»],
    express .provider .power .user [.«拒绝或取消在线交易», .«退买方或放款卖方»] { required := [.«在线交易»] },
    express .user .duty .provider [.«细读本约交易条款其他规则政策及适用并入文件»]] (sources := [2661])

-- 支付 · 双方对应的效果为适用时包括支付宝新加坡服务协议
def paragraph_3272 : Clause :=
  clause 3272 "第一部分.(i)" "022f603e02d1dd5f" [
    express .parties .effect .provider [.«适用时包括支付宝新加坡服务协议»]] (sources := [2915])
    (needs := ["支付宝服务协议"])

-- 补充 · 双方对应的效果为以援引纳入前列文件含补充服务协议
def paragraph_3364 : Clause :=
  clause 3364 "第一部分.(ii)" "3d698578231d7203" [
    express .parties .effect .provider [.«以援引纳入前列文件含补充服务协议»]] (sources := [2915])
    (needs := ["阿里巴巴补充服务协议"])

-- 对方 · 本段自指1.1，按会员来源列交易服务主体
def paragraph_3447 : Clause :=
  clause 3447 "1" "f2463950ae761505" [] (reason := "本段自指1.1，按会员来源列交易服务主体")

-- 境外 · 来自大陆境外，排除俄等指定地区用户时，双方对应的效果为阿里新加坡电商签约
def paragraph_3538 : Clause :=
  clause 3538 "@3538" "eaa8de6fa828477f" [
    express .parties .effect .provider [.«阿里新加坡电商签约»]
      { required := [.«来自大陆境外»],
        excluded := [.«俄等指定地区用户»] }] (sources := [3447])

-- 大陆 · 来自中国大陆，排除俄等指定地区用户时，双方对应的效果为新加坡电商与中国技术共同签约、中国技术支持
def paragraph_3653 : Clause :=
  clause 3653 "@3653" "902c63284245cc83" [
    express .parties .effect .provider [.«新加坡电商与中国技术共同签约», .«中国技术支持»]
      { required := [.«来自中国大陆»],
        excluded := [.«俄等指定地区用户»] }] (sources := [3447])

-- 地域 · 俄等指定地区用户时，双方适用顺序为新加坡电商签约优先
def paragraph_3822 : Clause :=
  clause 3822 "1@3822" "f9b2edded6fbcc72" [
    express .parties .priority .provider [.«新加坡电商签约优先»]
      { required := [.«俄等指定地区用户»] }
      (takesPriority := ["交易协议1.1地域例外"]),
    express .parties .effect .provider [.«阿里新加坡电商签约»] { required := [.«俄等指定地区用户»] },
    express .provider .effect .user [.«为指定区域销售会员及俄罗斯控股提供服务»]] (sources := [3447])
    (needs := ["交易协议1.1地域例外"])

-- 交易 · 注册会员时，用户可依约达成在线交易
def paragraph_4169 : Clause :=
  clause 4169 "1.2" "1dbf8215a4df5557" [
    express .user .permission .provider [.«依约达成在线交易»] { required := [.«注册会员»] },
    express .provider .power .user [.«发布变更交易争议等规则政策»],
    express .parties .effect .provider [.«交易条款援引并入并约束»]]

-- 并入 · 用户应遵守并入的网站通用规则政策
def paragraph_4356 : Clause :=
  clause 4356 "1.3" "5306e4c437d143ea" [
    express .user .duty .provider [.«遵守并入的网站通用规则政策»]]

-- 国际 · 国际站访问使用时以下文件在列
def paragraph_4428 : Clause :=
  clause 4428 "1.3@4428" "398f26f840dbe084" [] (sources := [4356]) (reason := "国际站访问使用时以下文件在列")

-- 使用 · 使用国际站时，用户应遵守使用条款
def paragraph_4448 : Clause :=
  clause 4448 "@4448" "09bfb9e951f101e4" [
    express .user .duty .provider [.«遵守使用条款»]
      { required := [.«使用国际站»] }] (sources := [4428])
    (needs := ["国际站使用条款@AIC"])

-- 会员 · 使用国际站时，用户应遵守免费会员协议
def paragraph_4456 : Clause :=
  clause 4456 "@4456" "2ea3dc8add717f09" [
    express .user .duty .provider [.«遵守免费会员协议»]
      { required := [.«使用国际站»] }] (sources := [4428])
    (needs := ["国际站免费会员资格协议@AICF"])

-- 上架 · 使用国际站时，用户应遵守产品上架政策
def paragraph_4468 : Clause :=
  clause 4468 "@4468" "cddac03d3030ef75" [
    express .user .duty .provider [.«遵守产品上架政策»]
      { required := [.«使用国际站»] }] (sources := [4428])
    (needs := ["国际站产品上架政策"])

-- 隐私 · 使用国际站时，用户应遵守隐私政策
def paragraph_4478 : Clause :=
  clause 4478 "@4478" "818203a72f99b811" [
    express .user .duty .provider [.«遵守隐私政策»]
      { required := [.«使用国际站»] }] (sources := [4428])
    (needs := ["阿里巴巴隐私政策"])

-- 知产 · 使用国际站时，用户应遵守知识产权保护政策
def paragraph_4490 : Clause :=
  clause 4490 "@4490" "569c1630e5c85378" [
    express .user .duty .provider [.«遵守知识产权保护政策»]
      { required := [.«使用国际站»] }] (sources := [4428])
    (needs := ["知识产权保护政策"])

-- 速卖通 · 速卖通访问使用时以下文件在列
def paragraph_4504 : Clause :=
  clause 4504 "1.3@4504" "98251e80e10eee22" [] (sources := [4356]) (reason := "速卖通访问使用时以下文件在列")

-- 使用 · 使用速卖通时，用户应遵守使用条款
def paragraph_4525 : Clause :=
  clause 4525 "@4525" "9acedcfcaa17eb20" [
    express .user .duty .provider [.«遵守使用条款»]
      { required := [.«使用速卖通»] }] (sources := [4504])
    (needs := ["全球速卖通使用条款（英文另见）@AAE"])

-- 会员 · 使用速卖通时，用户应遵守免费会员协议
def paragraph_4538 : Clause :=
  clause 4538 "@4538" "3838598ae2444cd8" [
    express .user .duty .provider [.«遵守免费会员协议»]
      { required := [.«使用速卖通»] }] (sources := [4504])
    (needs := ["全球速卖通免费会员协议@AEC"])

-- 上架 · 使用速卖通时，用户应遵守产品上架政策
def paragraph_4555 : Clause :=
  clause 4555 "@4555" "d1d72fff18582479" [
    express .user .duty .provider [.«遵守产品上架政策»]
      { required := [.«使用速卖通»] }] (sources := [4504])
    (needs := ["全球速卖通产品上架政策"])

-- 隐私 · 头项显示超链接引用无效，不据英文补入
def paragraph_4570 : Clause :=
  clause 4570 "@4570" "2973964b5235934e" [
    express .user .duty .provider [.«遵守适用的隐私政策»] { required := [.«使用速卖通»] },
    express .user .duty .provider [.«遵守中国卖家隐私政策»]
      { required := [.«中国卖家», .«使用速卖通»] }] (sources := [4504])
    (needs := ["引用无效的未核文件", "俄站与天猫俄站隐私政策", "中国卖家隐私政策"])

-- 知产 · 使用速卖通时，用户应遵守知识产权保护政策
def paragraph_4775 : Clause :=
  clause 4775 "@4775" "569c1630e5c85378" [
    express .user .duty .provider [.«遵守知识产权保护政策»]
      { required := [.«使用速卖通»] }] (sources := [4504])
    (needs := ["知识产权保护政策"])

-- 约束 · 双方对应的效果为包括交易通用及适用的支付宝与补充服务条款
def paragraph_4789 : Clause :=
  clause 4789 "1.4" "59be0e7dfab7a018" [
    express .parties .effect .provider [.«包括交易通用及适用的支付宝与补充服务条款»],
    express .user .effect .provider [.«同意并受协议约束»] { required := [.«访问或使用交易服务»] },
    express .user .ban .provider [.«使用交易服务»] { required := [.«不接受任一条款»] }]

-- 修订 · 排除法律禁止时，平台有权随时公告修订含交易通用补充服务约定
def paragraph_4933 : Clause :=
  clause 4933 "1.5" "f63d89dcbfddd6ee" [
    express .provider .power .user [.«随时公告修订含交易通用补充服务约定»] { excluded := [.«法律禁止»] },
    express .parties .effect .provider [.«公告即生效»] { required := [.«公布修订»], excluded := [.«法律禁止»] },
    express .provider .effort .user [.«事先通知»] { required := [.«重大变更»] },
    express .user .effect .provider [.«视为接受修订»] { required := [.«继续使用交易服务»] },
    express .provider .duty .user [.«仅授权管理人员书面修订»] { required := [.«修订协议»] }]

-- 译文 · 提供译文，排除法律禁止时，双方适用顺序为交易及相关约定英文为准
def paragraph_5131 : Clause :=
  clause 5131 "1.6" "3f2f795a0e61820f" [
    express .parties .priority .provider [.«交易及相关约定英文为准»]
      { required := [.«提供译文»],
        excluded := [.«法律禁止»] }
      (takesPriority := ["英文交易服务协议@AAT"])]
    (needs := ["英文交易服务协议@AAT"])

-- 关联 · 相关主体可能支持部分交易服务
def paragraph_5232 : Clause :=
  clause 5232 "1.7" "2c20cfaa9a6c022f" [
    express .group .possibility .user [.«支持部分交易服务»]]

-- 附加 · 用户可能被要求与平台或关联方另签附加协议
def paragraph_5267 : Clause :=
  clause 5267 "1.8" "83828d5c63e8147b" [
    express .user .possibility .provider [.«被要求与平台或关联方另签附加协议»],
    express .parties .priority .provider [.«相关类别交易服务或交易适用附加条款»]
      { required := [.«附加条款冲突»] }
      (takesPriority := ["对应交易附加条款"])]
    (needs := ["对应交易附加条款"])

-- 会员 · 排除本协议或相关服务协议另约时，双方对应的效果为不影响与平台或关联方订用会员服务协议
def paragraph_5391 : Clause :=
  clause 5391 "1.9" "f52e3e43e30dc83f" [
    express .parties .effect .provider [.«不影响与平台或关联方订用会员服务协议»] { excluded := [.«本协议或相关服务协议另约»] }]

-- 服务 · 双方对应的效果为便利注册会员在线下单接单成交管理履行
def paragraph_5475 : Clause :=
  clause 5475 "2.1" "f36bf8845a6ef9a5" [
    express .parties .effect .provider [.«便利注册会员在线下单接单成交管理履行»]]

-- 支付 · 第三方可能支付宝或关联方提供支持
def paragraph_5550 : Clause :=
  clause 5550 "2.1.(i)" "7ddfd6a79ae58ea8" [
    express .external .possibility .provider [.«支付宝或关联方提供支持»]] (sources := [5475])

-- 平台 · 平台可能自身关联方分包商支持
def paragraph_5564 : Clause :=
  clause 5564 "2.1.(ii)" "b44ebf01d69f552d" [
    express .provider .possibility .user [.«自身关联方分包商支持»],
    express .provider .power .user [.«无须预告临时永久更换升级修改限制暂停服务功能应用», .«引入新功能应用»],
    express .provider .disclaimer .user [.«变动相关损失»],
    express .provider .noDuty .user [.«引入新功能应用»],
    express .parties .effect .provider [.«新功能和调整适用本协议»]
      { excluded := [.«平台另行明示»] }] (sources := [5475])

-- 资格 · 双方对应的效果为仅注册会员可用
def paragraph_5770 : Clause :=
  clause 5770 "2.2" "129107dd0639d0d7" [
    express .parties .effect .provider [.«仅注册会员可用»],
    express .user .effect .provider [.«无交易服务使用资格»] { alternatives := [.«会员到期», .«会员提前终止»] },
    express .provider .power .user [.«酌定全部部分退买方或放款卖方»] { required := [.«会员注册终止», .«仍有有效在线交易»] },
    express .user .duty .provider [.«提供有效银行账户供核验»] { required := [.«卖方»] }]

-- 类型 · 平台对应的效果为只提供获准交易类别
def paragraph_6005 : Clause :=
  clause 6005 "2.3" "e468416c15585641" [
    express .provider .effect .user [.«只提供获准交易类别»],
    express .provider .power .user [.«依交易条款限特定会员»],
    express .provider .possibility .user [.«按地区功能不同»],
    express .provider .disclaimer .user [.«同等范围类别可用担保»]]

-- 合法 · 使用交易服务时，用户应确保标的合法且非本条禁止限制
def paragraph_6180 : Clause :=
  clause 6180 "2.4" "77e3cdc1f5f30ed1" [
    express .user .duty .provider [.«确保标的合法且非本条禁止限制»] { required := [.«使用交易服务»] }]

-- 侵权 · 交易可能侵平台或第三方权利时，用户不得使用交易服务
def paragraph_6254 : Clause :=
  clause 6254 "2.4.(a)" "4c7e7735861091bb" [
    express .user .ban .provider [.«使用交易服务»] { required := [.«交易可能侵平台或第三方权利»] }] (sources := [6180])

-- 规则 · 交易可能违反所列上架或知产政策时，用户不得使用交易服务
def paragraph_6306 : Clause :=
  clause 6306 "2.4.(b)" "99f43a86350b1a6f" [
    express .user .ban .provider [.«使用交易服务»]
      { required := [.«交易可能违反所列上架或知产政策»] }] (sources := [6180])

-- 合同 · 交易可能违反本约含交易通用和补充约定时，用户不得使用交易服务
def paragraph_6364 : Clause :=
  clause 6364 "2.4.(c)" "16c7fdcfb286ebd0" [
    express .user .ban .provider [.«使用交易服务»]
      { required := [.«交易可能违反本约含交易通用和补充约定»] }] (sources := [6180])

-- 拒绝 · 自认违反合法商品条款时，平台有权拒绝或取消在线交易
def paragraph_6408 : Clause :=
  clause 6408 "2.4@6408" "2cfb6ad08cb88779" [
    express .provider .power .user [.«拒绝或取消在线交易»]
      { required := [.«自认违反合法商品条款»] }] (sources := [6180])

-- 裁量 · 在线交易时，平台有权以任何理由拒绝取消交易、要求额外验证资料
def paragraph_6448 : Clause :=
  clause 6448 "2.5" "5165d1972a9b225c" [
    express .provider .power .user [.«以任何理由拒绝取消交易», .«要求额外验证资料»] { required := [.«在线交易»] },
    express .provider .possibility .user [.«因风控问题或有理由相信未授权违法或可能担责拒绝取消»],
    express .provider .disclaimer .user [.«拒绝取消相关损害»],
    express .user .duty .provider [.«依要求提供验证资料»] { required := [.«要求额外验证资料»] }]

-- 支付 · 平台可通过支付宝新加坡及关联方支持收款
def paragraph_6700 : Clause :=
  clause 6700 "2.6.(a)" "0bce2dcab409397c" [
    express .provider .permission .user [.«通过支付宝新加坡及关联方支持收款»],
    express .parties .effect .provider [.«适用支付宝服务协议»]
      { required := [.«使用支付宝服务»] }]
    (needs := ["支付宝服务协议"])

-- 补充 · 平台可通过自身关联方分包商支持收款
def paragraph_6852 : Clause :=
  clause 6852 "2.6.(a)@6852" "5193707250376394" [
    express .provider .permission .user [.«通过自身关联方分包商支持收款»],
    express .parties .effect .provider [.«适用补充服务协议»]
      { required := [.«使用补充服务»] }]
    (needs := ["阿里巴巴补充服务协议"])

-- 保护 · 平台可为部分交易提供买方保护
def paragraph_6976 : Clause :=
  clause 6976 "2.6.(b)" "4a8bd9743703527b" [
    express .provider .permission .user [.«为部分交易提供买方保护»],
    express .user .possibility .provider [.«须按要求提供保证金»] { required := [.«卖方受邀并另签»] },
    express .provider .permission .user [.«扣减扣留处理计划保证金»] { required := [.«卖方依计划提供保证金»] },
    express .parties .effect .provider [.«交易适用买方保护»] { required := [.«卖方订购计划», .«购买落入保障范围»] }]

-- 支付 · 卖方订购计划且购买落入保障范围时，双方对应的效果为支付宝服务协议3点4不适用
def paragraph_7244 : Clause :=
  clause 7244 "2.6.(i)" "233cd37502317c8f" [
    express .parties .effect .provider [.«支付宝服务协议3点4不适用»]
      { required := [.«卖方订购计划», .«购买落入保障范围»] }] (sources := [6976])

-- 担保 · 卖方订购计划且购买落入保障范围时，双方对应的效果为补充服务协议3点4不适用
def paragraph_7269 : Clause :=
  clause 7269 "2.6.(ii)" "5c89feb9c18816ea" [
    express .parties .effect .provider [.«补充服务协议3点4不适用»] { required := [.«卖方订购计划», .«购买落入保障范围»] },
    express .provider .permission .user [.«与卖方不另通知买方增加担保»] { required := [.«计划内交易»] },
    express .parties .effect .provider [.«担保履行修订中止终止依提供方与卖方协议»]] (sources := [6976])

-- 制裁 · 平台有权通过交易条款加违规限制禁止处罚
def paragraph_7406 : Clause :=
  clause 7406 "2.7" "31e8d360c05acea3" [
    express .provider .power .user [.«通过交易条款加违规限制禁止处罚»],
    express .provider .disclaimer .user [.«附加处置损失»],
    express .parties .effect .provider [.«合规处置不解释为控制交易»]]

-- 争议 · 买卖争议时，双方对应的效果为按第十条处理
def paragraph_7555 : Clause :=
  clause 7555 "2.8" "332d36da2cb53f5f" [
    express .parties .effect .provider [.«按第十条处理»] { required := [.«买卖争议»] },
    express .provider .power .user [.«自行决定争议或部分全部委托»] { required := [.«买卖争议»] },
    express .provider .power .user [.«要求一方或双方交文件», .«酌定接受驳回支持文件»] { required := [.«已受理买卖争议»] },
    express .provider .effect .user [.«非司法仲裁以普通人判断»],
    express .provider .disclaimer .user [.«提交材料真实完整准确保证»],
    express .user .ban .provider [.«就不实误导材料追责平台或关联方»],
    express .user .duty .provider [.«免除赔偿平台及人员相关请求程序费用损失»] { required := [.«买卖争议»] }]

-- 权力 · 在线交易时，平台有权拒绝或取消在线交易
def paragraph_7936 : Clause :=
  clause 7936 "2.9" "5b071b16971e745d" [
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
def paragraph_8315 : Clause :=
  clause 8315 "2.10" "546b256b6b37d5f2" [
    express .parties .priority .provider [.«平台记录优先且终局»]
      { required := [.«在线交易争议»],
        excluded := [.«法律禁止»] }
      (takesPriority := ["交易服务协议2.10"])]
    (needs := ["交易服务协议2.10"])

-- 融资 · 以下限第三方融资
def paragraph_8397 : Clause :=
  clause 8397 "@8397" "5d92b4c276e24b8d" [] (reason := "以下限第三方融资")

-- 放款 · 平台声明免于承担保证第三方融资及融资责任
def paragraph_8402 : Clause :=
  clause 8402 "2.11.a" "df170897aff5c35d" [
    express .provider .disclaimer .user [.«保证第三方融资及融资责任»]] (sources := [8397])

-- 披露 · 为在线交易融资时，平台可向贷款方披露买卖双方及交易信息
def paragraph_8499 : Clause :=
  clause 8499 "2.11.b" "7b5d8ee20edebfe1" [
    express .provider .permission .user [.«向贷款方披露买卖双方及交易信息»]
      { required := [.«为在线交易融资»] }] (sources := [8397])

-- 争议 · 贷款争议时，双方对应的效果为买方与贷款方解决
def paragraph_8556 : Clause :=
  clause 8556 "2.11.c" "edd4d349b5a808a9" [
    express .parties .effect .provider [.«买方与贷款方解决»] { required := [.«贷款争议»] },
    express .provider .noDuty .user [.«解决或协助解决»] { required := [.«贷款争议»] }] (sources := [8397])

-- 身份 · 双方对应的效果为在线供应与购买取得标的注册会员分别为卖方买方
def paragraph_8647 : Clause :=
  clause 8647 "3.1" "fac9ddc328270737" [
    express .parties .effect .provider [.«在线供应与购买取得标的注册会员分别为卖方买方»]]

-- 订单 · 买卖方时，用户应在线填交接受标准订单并自定价格数量规格质量检验发货等
def paragraph_8725 : Clause :=
  clause 8725 "3.2" "e3ee92cd2fcb92f0" [
    express .user .duty .otherUser [.«在线填交接受标准订单并自定价格数量规格质量检验发货等»] { required := [.«买卖方»] }]

-- 进口 · 买方且指定速卖通主站俄站或应用成交，排除买卖另约或法律禁止时，用户对应的效果为为海关税务登记进口人
def paragraph_8873 : Clause :=
  clause 8873 "3.2.a" "e639aedcfe3b12e5" [
    express .user .effect .provider [.«为海关税务登记进口人»]
      { required := [.«买方», .«指定速卖通主站俄站或应用成交»],
        excluded := [.«买卖另约», .«法律禁止»] }] (sources := [8725])

-- 风险 · 买方且指定天猫俄站交易且已实际送达指定地址，排除法律禁止时，用户承担的责任为毁损丢失风险
def paragraph_8988 : Clause :=
  clause 8988 "3.2.b" "bc5b2185d083d07b" [
    express .user .liability .provider [.«毁损丢失风险»]
      { required := [.«买方», .«指定天猫俄站交易», .«已实际送达指定地址»],
        excluded := [.«法律禁止»] }] (sources := [8725])

-- 转移 · 指定天猫俄站交易且俄联邦购买，排除法律禁止，依相关协议3点3a确认或相关协议3点3b期限届满时，双方对应的效果为不影响风险但所有权移给买方
def paragraph_9106 : Clause :=
  clause 9106 "3.2.c" "a6bdcd51bc0ca559" [
    express .parties .effect .provider [.«不影响风险但所有权移给买方»]
      { required := [.«指定天猫俄站交易», .«俄联邦购买»],
        excluded := [.«法律禁止»],
        alternatives := [.«依相关协议3点3a确认», .«相关协议3点3b期限届满»] }] (sources := [8725])
    (needs := ["支付宝服务协议3.3", "补充服务协议3.3"])

-- 不足 · 合理认为信息不足以成立有约束力合同时，平台有权无责拒绝处理或取消交易
def paragraph_9328 : Clause :=
  clause 9328 "3.2@9328" "2772cc989b9e3579" [
    express .provider .power .user [.«无责拒绝处理或取消交易»] { required := [.«合理认为信息不足以成立有约束力合同»] }]

-- 履行 · 买卖方时，用户应依订单交易条款及本约完成交易
def paragraph_9402 : Clause :=
  clause 9402 "3.3" "3cf41a3ee009e6fb" [
    express .user .duty .otherUser [.«依订单交易条款及本约完成交易»] { required := [.«买卖方»] },
    express .user .ban .otherUser [.«取消交易»] { required := [.«买卖方»], excluded := [.«符合相关交易条款»] }]

-- 关系 · 双方对应的效果为仅买卖双方交易平台非当事人或代理
def paragraph_9502 : Clause :=
  clause 9502 "3.4" "d573d9b58b6364b8" [
    express .parties .effect .provider [.«仅买卖双方交易平台非当事人或代理»],
    express .provider .permission .user [.«形式审查»] { required := [.«适用形式审查»] },
    express .provider .disclaimer .user [.«标的质量安全合法可用及履约能力»] { excluded := [.«法律禁止»] },
    express .user .ban .provider [.«就交易含违约部分或不履行损失追责平台关联方代理»]]

-- 价款 · 买方，排除站内直接另给选择时，用户应通过支付宝或平台付全部列明价款
def paragraph_9773 : Clause :=
  clause 9773 "3.5" "1a590a2ede53defe" [
    express .user .duty .otherUser [.«通过支付宝或平台付全部列明价款»]
      { required := [.«买方»],
        excluded := [.«站内直接另给选择»] },
    express .parties .effect .provider [.«经平台支付宝关联方或注册第三方账户代收», .«全额支付构成向卖方最终付款»]
      { required := [.«使用对应渠道»] },
    express .user .effect .provider [.«付款义务完全履行»] { required := [.«买方», .«支付宝或平台账户收到全款»] }]

-- 支付 · 使用支付宝服务时，第三方对应的效果为支付宝支持付款
def paragraph_10127 : Clause :=
  clause 10127 "3.6" "692373d2480412cc" [
    express .external .effect .user [.«支付宝支持付款»] { required := [.«使用支付宝服务»] },
    express .external .ban .user [.«处置交易资金»]
      { required := [.«使用支付宝服务»],
        excluded := [.«按双方同意本约及支付协议»] },
    express .user .effect .provider [.«同意依约延结算»]
      { required := [.«使用支付宝服务», .«卖方»] }]
    (needs := ["支付宝服务协议"])

-- 属性 · 使用支付宝服务时，双方对应的效果为支付宝非银行非受信托管且不控制标的、双方无利息收益
def paragraph_10262 : Clause :=
  clause 10262 "3.6@10262" "5ad5323e0546a0c5" [
    express .parties .effect .provider [.«支付宝非银行非受信托管且不控制标的», .«双方无利息收益»]
      { required := [.«使用支付宝服务»] },
    express .external .disclaimer .user [.«标的责任身份及交易完成保证»]
      { required := [.«使用支付宝服务»] }] (sources := [10127])

-- 补充 · 使用补充服务时，平台对应的效果为支持付款
def paragraph_10445 : Clause :=
  clause 10445 "3.6@10445" "a151988369b19675" [
    express .provider .effect .user [.«支持付款»] { required := [.«使用补充服务»] },
    express .provider .ban .user [.«处置交易资金»]
      { required := [.«使用补充服务»],
        excluded := [.«按双方同意本约及补充协议»] },
    express .user .effect .provider [.«同意依约延结算»]
      { required := [.«使用补充服务», .«卖方»] }]
    (needs := ["补充服务协议"])

-- 属性 · 使用补充服务时，双方对应的效果为平台非银行非受信托管且不控制标的、双方无利息收益
def paragraph_10587 : Clause :=
  clause 10587 "3.6@10587" "f7e6562981075cf3" [
    express .parties .effect .provider [.«平台非银行非受信托管且不控制标的», .«双方无利息收益»]
      { required := [.«使用补充服务»] },
    express .provider .disclaimer .user [.«标的责任身份及交易完成保证»]
      { required := [.«使用补充服务»] }] (sources := [10445])

-- 拒付 · 平台可能合作伙伴提供支付方式
def paragraph_10785 : Clause :=
  clause 10785 "3.7" "ffe5418d49e2e700" [
    express .provider .possibility .user [.«合作伙伴提供支付方式»],
    express .provider .power .user [.«退合作方要求款且对卖方无责»] { required := [.«支付合作方要求拒付或退款»] },
    express .provider .effort .user [.«协助参与合作方争议程序»],
    express .user .liability .provider [.«参与额外费用»] { required := [.«参与需另付费»] }]

-- 供应 · 用户可自费自选一个或多个仓储物流验货保险等供应商
def paragraph_10957 : Clause :=
  clause 10957 "3.8" "da1ce3cae34e72b1" [
    express .user .permission .provider [.«自费自选一个或多个仓储物流验货保险等供应商»],
    express .user .possibility .provider [.«须在线接受指定伙伴条件»],
    express .user .duty .otherUser [.«双方独立安排运送»] { excluded := [.«平台另行安排»] },
    express .user .duty .otherUser [.«负责最后一公里配送»]
      { required := [.«买方», .«使用国际站», .«按约定贸易术语交付»],
        excluded := [.«买卖另约»] },
    express .user .ban .provider [.«就供应商服务追责平台关联方代理»],
    express .user .duty .provider [.«确保供应商遵守两站使用及隐私条款»]] (needs := ["两站使用条款及隐私政策"])

-- 指令 · 卖方，买方经平台使用服务或支付宝在线结算交易涉及服务时，用户对应的效果为视为指示平台传支付指令由支付宝从买方款支付第三方
def paragraph_11426 : Clause :=
  clause 11426 "3.8@11426" "09da3d8b9286c528" [
    express .user .effect .provider [.«视为指示平台传支付指令由支付宝从买方款支付第三方»]
      { required := [.«卖方»],
        alternatives := [.«买方经平台使用服务», .«支付宝在线结算交易涉及服务»] }] (sources := [10957])

-- 代理 · 双方对应的效果为必须聘请者仅为聘用方代理
def paragraph_11572 : Clause :=
  clause 11572 "3.9" "2c28849f20c503b8" [
    express .parties .effect .provider [.«必须聘请者仅为聘用方代理»],
    express .user .liability .otherUser [.«对方所受代理不履行或违约全责»] { required := [.«代理违约或不履行»] }]

-- 收费 · 平台对应的效果为按公布标准收服务费、不控制标的
def paragraph_11704 : Clause :=
  clause 11704 "4.1" "74502c6501632bc5" [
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
def paragraph_11995 : Clause :=
  clause 11995 "4.2" "03ab2e81144d200c" [
    express .parties .effect .provider [.«平台费不含第三方费用及税费»],
    express .user .duty .external [.«自行与第三方结费»]]

-- 税费 · 双方对应的效果为平台费不含税关税政府征费财务费
def paragraph_12085 : Clause :=
  clause 12085 "4.3" "17816036d8286559" [
    express .parties .effect .provider [.«平台费不含税关税政府征费财务费»],
    express .user .duty .provider [.«承担支付额外税费和适用交易税及汇款财务费»],
    express .user .duty .provider [.«赔平台»] { required := [.«未付适用税»] },
    express .user .duty .provider [.«向平台支付税费关税»] { required := [.«平台依法须收扣»] },
    express .provider .permission .user [.«从汇款支付财务费», .«扣交易财务费»],
    express .external .permission .user [.«支付宝扣交易财务费»],
    express .user .liability .provider [.«银行手续费»] { required := [.«收款方»] }]

-- 协助 · 用户应发通知提供必要资料批准及合理协助
def paragraph_12413 : Clause :=
  clause 12413 "5.1" "a1c92875d6429e6b" [
    express .user .duty .provider [.«发通知提供必要资料批准及合理协助»],
    express .provider .disclaimer .user [.«迟延取消资金处理等损害»] { required := [.«未协助导致延误取消或处理资金»] }]

-- 保证 · 以下各项交易承诺
def paragraph_12571 : Clause :=
  clause 12571 "5.2" "c944a144e10661f1" [] (reason := "以下各项交易承诺")

-- 合法 · 用户应善意使用并守法含反洗钱反恐融资
def paragraph_12591 : Clause :=
  clause 12591 "5.2.a" "e007e6029ee8e2f2" [
    express .user .duty .provider [.«善意使用并守法含反洗钱反恐融资»]] (sources := [12571])

-- 信息 · 用户应所供信息真实合法准确不虚假欺骗误导
def paragraph_12639 : Clause :=
  clause 12639 "5.2.b" "3190dfa55aa68f53" [
    express .user .duty .provider [.«所供信息真实合法准确不虚假欺骗误导»]] (sources := [12571])

-- 欺诈 · 用户不得欺诈平台关联方用户或参与非法活动含禁品交易
def paragraph_12692 : Clause :=
  clause 12692 "5.2.c" "7b94a8a254989ae4" [
    express .user .ban .provider [.«欺诈平台关联方用户或参与非法活动含禁品交易»]] (sources := [12571])

-- 权源 · 产品卖方时，用户应保证有权出售经销出口且不侵权
def paragraph_12767 : Clause :=
  clause 12767 "5.2.d" "515eedfcb2c5bd4d" [
    express .user .duty .provider [.«保证有权出售经销出口且不侵权»]
      { required := [.«产品卖方»] }] (sources := [12571])

-- 所有 · 产品卖方时，用户应保证合法所有权且产品符合描述要求
def paragraph_12828 : Clause :=
  clause 12828 "5.2.e" "8d6f80ae3792356e" [
    express .user .duty .provider [.«保证合法所有权且产品符合描述要求»]
      { required := [.«产品卖方»] }] (sources := [12571])

-- 技能 · 服务卖方时，用户应以合理技能谨慎提供服务
def paragraph_12880 : Clause :=
  clause 12880 "5.2.f" "f17dbdaae5b35236" [
    express .user .duty .otherUser [.«以合理技能谨慎提供服务»] { required := [.«服务卖方»] }] (sources := [12571])

-- 加州 · 仅限适用警示的产品卖方
def paragraph_12914 : Clause :=
  clause 12914 "5.2.g" "537556782bcf549b" [] (sources := [12571]) (reason := "仅限适用警示的产品卖方")

-- 展示 · 需加州65号警示卖家时，用户应及时在详情页依法展示65号警示
def paragraph_12968 : Clause :=
  clause 12968 "5.2.(a)" "fe4058053d78d618" [
    express .user .duty .provider [.«及时在详情页依法展示65号警示»]
      { required := [.«需加州65号警示卖家»] }] (sources := [12914])

-- 代示 · 需加州65号警示卖家时，平台可代为展示65号警示
def paragraph_13000 : Clause :=
  clause 13000 "5.2.(b)" "be36a8403064a5d4" [
    express .provider .permission .user [.«代为展示65号警示»]
      { required := [.«需加州65号警示卖家»] }] (sources := [12914])

-- 变更 · 需加州65号警示卖家，排除需修改或不再法定要求时，用户不得修订移除警示
def paragraph_13025 : Clause :=
  clause 13025 "5.2.(c)" "3a98ef4df5d7da6b" [
    express .user .ban .provider [.«修订移除警示»]
      { required := [.«需加州65号警示卖家»],
        excluded := [.«需修改», .«不再法定要求»] }] (sources := [12914])

-- 违约 · 平台认为非善意滥用或违约，排除法律禁止时，平台有权随时无责要求取消交易、惩罚暂停终止交易服务及直接间接停终会员资格
def paragraph_13087 : Clause :=
  clause 13087 "5.3" "4e894a7a293d4bea" [
    express .provider .power .user [.«随时无责要求取消交易», .«惩罚暂停终止交易服务及直接间接停终会员资格»]
      { required := [.«平台认为非善意滥用或违约»],
        excluded := [.«法律禁止»] }]

-- 账户 · 平台认为非善意滥用或违约，排除法律禁止时，平台有权限期暂停阿里交易功能或永久终止账户使用权
def paragraph_13291 : Clause :=
  clause 13291 "5.3.(i)" "33937a717f5c90a1" [
    express .provider .power .user [.«限期暂停阿里交易功能或永久终止账户使用权»]
      { required := [.«平台认为非善意滥用或违约»],
        excluded := [.«法律禁止»] }] (sources := [13087])

-- 支付 · 平台认为非善意滥用或违约，排除法律禁止时，平台有权无责授权支付宝限期暂停交易功能或永久终止账户使用权
def paragraph_13345 : Clause :=
  clause 13345 "5.3.(ii)" "bc2365c17bc7613f" [
    express .provider .power .user [.«无责授权支付宝限期暂停交易功能或永久终止账户使用权»]
      { required := [.«平台认为非善意滥用或违约»],
        excluded := [.«法律禁止»] },
    express .provider .permission .user [.«公布违约调查结果处罚记录»]] (sources := [13087])

-- 税款 · 排除平台依法计算征收或缴纳时，用户应自缴交易标的相关税关税征费等
def paragraph_13463 : Clause :=
  clause 13463 "5.4" "7181a80e5dcb9087" [
    express .user .duty .provider [.«自缴交易标的相关税关税征费等»] { excluded := [.«平台依法计算征收或缴纳»] },
    express .provider .power .user [.«单方增减相关税费附加费用含自身应缴»]]

-- 反馈 · 用户不得损害评价系统包括小号刷好评和无据差评
def paragraph_13695 : Clause :=
  clause 13695 "5.5" "adaf321c68e0913a" [
    express .user .ban .provider [.«损害评价系统包括小号刷好评和无据差评»]]

-- 赔偿 · 使用交易服务引起或违反协议引起时，用户应赔平台及关联方人员代理使免直接间接损失含全额法律费用
def paragraph_13786 : Clause :=
  clause 13786 "5.6" "9b768ba328d82e6b" [
    express .user .duty .provider [.«赔平台及关联方人员代理使免直接间接损失含全额法律费用»]
      { alternatives := [.«使用交易服务引起», .«违反协议引起»] },
    express .provider .power .user [.«独占抗辩控制»] { required := [.«用户应赔事项»] },
    express .user .duty .provider [.«配合主张可用抗辩»] { required := [.«平台接管抗辩»] }]

-- 信息 · 申请交易服务或使用交易服务时，平台可为管理处理运营使用信用业务个人财务等交易资料、按已同意政策或收集声明方式使用
def paragraph_13967 : Clause :=
  clause 13967 "5.7" "7b692c697cb9a139" [
    express .provider .permission .user [.«为管理处理运营使用信用业务个人财务等交易资料», .«按已同意政策或收集声明方式使用»]
      { alternatives := [.«申请交易服务», .«使用交易服务»] }]
    (needs := ["交易隐私政策或个人信息收集声明"])

-- 保密 · 用户应保密并取合理保护措施
def paragraph_14198 : Clause :=
  clause 14198 "6.1" "55de207ff18016e6" [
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
def paragraph_14515 : Clause :=
  clause 14515 "6.2" "20785ee6be587195" [
    express .parties .effect .provider [.«其他会员平台及关联方所供资料视为保密»]
      { excluded := [.«已公开», .«后非因违反保密而公开»] }]

-- 隐私 · 用户应阅读适用的买卖方信息政策
def paragraph_14602 : Clause :=
  clause 14602 "6.3" "b198cf0775125cd9" [
    express .user .duty .provider [.«阅读适用的买卖方信息政策»],
    express .parties .effect .provider [.«区分国际站和速卖通或俄站隐私文件»]]
    (needs := ["阿里巴巴隐私政策", "全球速卖通隐私政策", "俄站隐私政策"])

-- 卖家 · 卖方时，用户应持续独立合规含直销与响应个人权利请求
def paragraph_14911 : Clause :=
  clause 14911 "6.4" "7cc1d63ff50c7c68" [
    express .user .duty .provider [.«持续独立合规含直销与响应个人权利请求»] { required := [.«卖方»] },
    express .user .duty .provider [.«独立留记录»] { required := [.«卖方», .«法律要求»] },
    express .provider .disclaimer .user [.«卖方履责及向卖方承担己方关联方法定义务合规责任»],
    express .parties .effect .provider [.«平台与卖方各负独立义务»]]

-- 担保 · 用户承担的责任为使用风险及自行信赖会员资料后果
def paragraph_15318 : Clause :=
  clause 15318 "7.1" "c30938f8af3a3c5e" [
    express .user .liability .provider [.«使用风险及自行信赖会员资料后果»],
    express .provider .effect .user [.«按现状可用含瑕疵提供»] { required := [.«法律允许»] },
    express .provider .disclaimer .user [.«及时无中断无错信息真实性质量适用不侵权等担保含已知可预见»] { required := [.«法律允许»] },
    express .group .disclaimer .user [.«所列明示默示担保»] { required := [.«法律允许»] }]

-- 限责 · 法律允许，使用交易服务或不能使用交易服务时，平台声明免于承担直接损害、衍生附带特殊惩罚损害含利润数据
def paragraph_15651 : Clause :=
  clause 15651 "7.2" "5885689833a0947f" [
    express .provider .disclaimer .user [.«直接损害», .«衍生附带特殊惩罚损害含利润数据»]
      { required := [.«法律允许»],
        alternatives := [.«使用交易服务», .«不能使用交易服务»] },
    express .provider .effect .user [.«有关交易服务总责至服务费与一千美元较高者含关联方代理»] { required := [.«在线交易服务索赔»] }]

-- 地域 · 当地禁止限制附带或衍生责任时，平台可能前述排除限制部分全部不适用
def paragraph_15873 : Clause :=
  clause 15873 "7.3" "f653fda27f8ae35d" [
    express .provider .possibility .user [.«前述排除限制部分全部不适用»] { required := [.«当地禁止限制附带或衍生责任»] },
    express .parties .effect .provider [.«无意影响当地其他权利»]]

-- 不可抗 · 超合理控制含设备天灾战争政府第三人疫情等时，平台声明免于承担交易服务延迟故障中断
def paragraph_16014 : Clause :=
  clause 16014 "@16014" "032e9b2edf9fe277" [
    express .provider .disclaimer .user [.«交易服务延迟故障中断»] { required := [.«超合理控制含设备天灾战争政府第三人疫情等»] },
    express .group .disclaimer .user [.«交易服务延迟故障中断»] { required := [.«超合理控制含设备天灾战争政府第三人疫情等»] }]

-- 通知 · 对用户法律通知，排除另有明文或改用邮寄时，平台应发最新会员资料电邮
def paragraph_16256 : Clause :=
  clause 16256 "@16256" "f993cc6921c41be6" [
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
        excluded := [.«另有明文», .«俄罗斯控股收件»] },
    express .user .duty .provider [.«面交快递挂号寄新加坡指定法务»]
      { required := [.«向平台法律通知», .«俄罗斯控股收件»],
        excluded := [.«另有明文»] }]

-- 法律 · 排除适用法另有规定时，双方对应的效果为香港法排除冲突规则
def paragraph_16648 : Clause :=
  clause 16648 "10.1" "8cd399b48edd4eed" [
    express .parties .effect .provider [.«香港法排除冲突规则»] { excluded := [.«适用法另有规定»] }]

-- 谈判 · 协议交易或服务争议时，双方应友好谈判解决
def paragraph_16708 : Clause :=
  clause 16708 "10.2" "3a6e7909607fd9f8" [
    express .parties .duty .provider [.«友好谈判解决»] { required := [.«协议交易或服务争议»] }]

-- 买卖 · 未申请的后果分别按至少一方和双方均逾期读取
def paragraph_16787 : Clause :=
  clause 16787 "10.3" "743c015fe1640224" [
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
def paragraph_17160 : Clause :=
  clause 17160 "10.4" "33262f8c66918773" [
    express .parties .duty .provider [.«提交HKIAC终局仲裁»]
      { required := [.«与平台争议», .«协商未解»],
        excluded := [.«适用法另有规定»] }]

-- 仲裁 · HKIAC受理时，双方对应的效果为依申请时规则及本条修订独任仲裁、申请方指定电话网络或纯书面
def paragraph_17258 : Clause :=
  clause 17258 "10.5" "0f5a925eac12b67a" [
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
def paragraph_17488 : Clause :=
  clause 17488 "10.6" "1ee51433af3b76f8" [
    express .user .duty .provider [.«赔偿使平台关联方代理人员免损»] { required := [.«违反第十条对平台或关联方起诉»] }]

-- 期限 · 事由发生超过一年时，用户不得按本协议向平台或关联方提主张
def paragraph_17629 : Clause :=
  clause 17629 "10.7" "6844e0d7435c6663" [
    express .user .ban .provider [.«按本协议向平台或关联方提主张»] { required := [.«事由发生超过一年»] }]

-- 衡平 · 仲裁前或仲裁中时，双方可向有管辖权法院寻求禁令或其他衡平救济
def paragraph_17693 : Clause :=
  clause 17693 "10.8" "6086e9dbc96c2f6b" [
    express .parties .permission .provider [.«向有管辖权法院寻求禁令或其他衡平救济»]
      { alternatives := [.«仲裁前», .«仲裁中»] },
    express .parties .priority .provider [.«仲裁前中衡平例外优先»]
      { alternatives := [.«仲裁前», .«仲裁中»] }
      (takesPriority := ["交易协议10.8"])]
    (needs := ["交易协议10.8"])

-- 完整 · 双方对应的效果为构成完整约定替代同事项先前口头书面约定
def paragraph_17768 : Clause :=
  clause 17768 "11.1" "02671acda110e131" [
    express .parties .effect .provider [.«构成完整约定替代同事项先前口头书面约定»]]

-- 分割 · 条款被认定无效或不可执行时，双方对应的效果为删除该项其余继续有效执行
def paragraph_17847 : Clause :=
  clause 17847 "11.2" "bde406a8362c79de" [
    express .parties .effect .provider [.«删除该项其余继续有效执行»] { required := [.«条款被认定无效或不可执行»] }]

-- 标题 · 双方对应的效果为标题仅参考不界定解释范围
def paragraph_17907 : Clause :=
  clause 17907 "11.3" "aae1ced18aa18716" [
    express .parties .effect .provider [.«标题仅参考不界定解释范围»]]

-- 关系 · 双方对应的效果为独立缔约不成立代理合伙合资雇佣特许
def paragraph_17954 : Clause :=
  clause 17954 "11.4" "8209f274de7ee290" [
    express .parties .effect .provider [.«独立缔约不成立代理合伙合资雇佣特许»]]

-- 放弃 · 双方对应的效果为未行权不构成放弃及于后续类似违约、仅书面放弃生效
def paragraph_18000 : Clause :=
  clause 18000 "11.5" "c47173e2294c19bb" [
    express .parties .effect .provider [.«未行权不构成放弃及于后续类似违约», .«仅书面放弃生效»]]

-- 转让 · 平台有权向关联方或权益继承人转让协议
def paragraph_18083 : Clause :=
  clause 18083 "11.6" "7c06a99738ed86aa" [
    express .provider .power .user [.«向关联方或权益继承人转让协议»],
    express .provider .permission .user [.«分派部分权责给承包商或其他第三方»],
    express .user .ban .provider [.«全部或部分转让协议»]]

-- 互链 · 另指英文交易服务协议
def paragraph_18212 : Clause :=
  clause 18212 "11.6@18212" "5ca36fdbc3cd5ce1" [] (needs := ["交易服务协议英文版@AAT"]) (reason := "另指英文交易服务协议")

def agreement : Agreement where
  version := "alibaba-aliexpress-transaction-cn-f9208f4ffa1ee608"
  operator := "Alibaba.com Singapore E-Commerce Private Limited 与大陆交易的 Alibaba (China) Technology Co Ltd 等按 1.1 分配"
  clauses := [
    paragraph_2381, paragraph_2509, paragraph_2661, paragraph_2805,
    paragraph_2915, paragraph_3272, paragraph_3364, paragraph_3447,
    paragraph_3538, paragraph_3653, paragraph_3822, paragraph_4169,
    paragraph_4356, paragraph_4428, paragraph_4448, paragraph_4456,
    paragraph_4468, paragraph_4478, paragraph_4490, paragraph_4504,
    paragraph_4525, paragraph_4538, paragraph_4555, paragraph_4570,
    paragraph_4775, paragraph_4789, paragraph_4933, paragraph_5131,
    paragraph_5232, paragraph_5267, paragraph_5391, paragraph_5475,
    paragraph_5550, paragraph_5564, paragraph_5770, paragraph_6005,
    paragraph_6180, paragraph_6254, paragraph_6306, paragraph_6364,
    paragraph_6408, paragraph_6448, paragraph_6700, paragraph_6852,
    paragraph_6976, paragraph_7244, paragraph_7269, paragraph_7406,
    paragraph_7555, paragraph_7936, paragraph_8315, paragraph_8397,
    paragraph_8402, paragraph_8499, paragraph_8556, paragraph_8647,
    paragraph_8725, paragraph_8873, paragraph_8988, paragraph_9106,
    paragraph_9328, paragraph_9402, paragraph_9502, paragraph_9773,
    paragraph_10127, paragraph_10262, paragraph_10445, paragraph_10587,
    paragraph_10785, paragraph_10957, paragraph_11426, paragraph_11572,
    paragraph_11704, paragraph_11995, paragraph_12085, paragraph_12413,
    paragraph_12571, paragraph_12591, paragraph_12639, paragraph_12692,
    paragraph_12767, paragraph_12828, paragraph_12880, paragraph_12914,
    paragraph_12968, paragraph_13000, paragraph_13025, paragraph_13087,
    paragraph_13291, paragraph_13345, paragraph_13463, paragraph_13695,
    paragraph_13786, paragraph_13967, paragraph_14198, paragraph_14515,
    paragraph_14602, paragraph_14911, paragraph_15318, paragraph_15651,
    paragraph_15873, paragraph_16014, paragraph_16256, paragraph_16648,
    paragraph_16708, paragraph_16787, paragraph_17160, paragraph_17258,
    paragraph_17488, paragraph_17629, paragraph_17693, paragraph_17768,
    paragraph_17847, paragraph_17907, paragraph_17954, paragraph_18000,
    paragraph_18083, paragraph_18212]

end Lean4Terms.Corporations.Alibaba.AliExpress.CN.Transaction.Effective20250401Hf9208f4f
