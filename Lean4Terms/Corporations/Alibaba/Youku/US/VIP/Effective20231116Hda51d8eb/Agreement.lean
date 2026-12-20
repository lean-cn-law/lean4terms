import Lean4Terms.Domains.Terms.Agreement

namespace Lean4Terms.Corporations.Alibaba.Youku.US.VIP.Effective20231116Hda51d8eb

open Lean4Terms.Agreements

-- 范围 · 双方对应的效果为适用国际移动网页电视端会员订阅
def paragraph_87 : Clause :=
  clause 87 "@87" "e81f808b66c62ead" [
    express .parties .effect .provider [.«适用国际移动网页电视端会员订阅»]] (needs := ["会员权益页"])

-- 主体 · 服务由香港公司Jet Brilliant Limited及子公司关联方提供
def paragraph_417 : Clause :=
  clause 417 "@417" "d49cbc248b8bbe57" [] (reason := "服务由香港公司Jet Brilliant Limited及子公司关联方提供")

-- 成立 · 用户应使用前审慎阅读并理解尤其加粗条款
def paragraph_607 : Clause :=
  clause 607 "@607" "c962897187923cdc" [
    express .user .duty .provider [.«使用前审慎阅读并理解尤其加粗条款»],
    express .user .effect .provider [.«表示接受»] { alternatives := [.«注册会员服务», .«购买会员服务»] },
    express .user .ban .provider [.«表示接受或购买会员»] { required := [.«不同意任一条款»] },
    express .user .duty .provider [.«立即停用»] { required := [.«不同意任一条款»] }]

-- 年龄 · 未满十八岁时，用户不得使用会员
def paragraph_1164 : Clause :=
  clause 1164 "@1164" "5970fa14e0841b1b" [
    express .user .ban .provider [.«使用会员»] { required := [.«未满十八岁»] },
    express .minor .duty .provider [.«由家长监护人指导阅读并取得明确同意后再用»] { required := [.«已满十八岁», .«当地仍属未成年»] }]

-- 隐私 · 用户可查个人信息处理说明
def paragraph_1595 : Clause :=
  clause 1595 "@1595" "7e2e7ea3371f3535" [
    express .user .permission .provider [.«查个人信息处理说明»]] (needs := ["国际隐私政策"])

-- 补充 · 双方对应的效果为补充国际主协议
def paragraph_1749 : Clause :=
  clause 1749 "@1749" "a491e9d38d17c778" [
    express .parties .effect .provider [.«补充国际主协议»],
    express .parties .priority .provider [.«国际会员服务»]
      { required := [.«与国际主协议冲突»],
        excluded := [.«另有规定»] }
      (takesPriority := ["本国际会员协议"])]
    (needs := ["本国际会员协议", "国际用户服务协议@AYU"])

-- 补充 · 平台有权纳入明示适用且有约束力的补充规则公告提示和问答等
def paragraph_2071 : Clause :=
  clause 2071 "@2071" "b4099d8b47e0895e" [
    express .provider .power .user [.«纳入明示适用且有约束力的补充规则公告提示和问答等»]] (needs := ["补充协议"])

-- 开通 · 支付会员费或其他认可方式时，用户可订阅成为会员
def paragraph_2573 : Clause :=
  clause 2573 "@2573" "0e9bfb76c714f77d" [
    express .user .permission .provider [.«订阅成为会员»] { alternatives := [.«支付会员费», .«其他认可方式»] },
    express .user .permission .provider [.«享受会员服务»] { required := [.«完成指定手续», .«登录国际会员账号»] }]

-- 查询 · 登录会员中心时，用户可查订阅内容期限
def paragraph_3008 : Clause :=
  clause 3008 "@3008" "65ae29d065ab750c" [
    express .user .permission .provider [.«查订阅内容期限»] { required := [.«登录会员中心»] }]

-- 终端 · 平台对应的效果为经国际移动网页电视应用提供
def paragraph_3186 : Clause :=
  clause 3186 "@3186" "484fba5de85288e2" [
    express .provider .effect .user [.«经国际移动网页电视应用提供»]]

-- 安全 · 用户应安全保管维护会员账号密码
def paragraph_3366 : Clause :=
  clause 3366 "@3366" "a098c962d94fe618" [
    express .user .duty .provider [.«安全保管维护会员账号密码»],
    express .user .liability .provider [.«泄露遗失被盗等全部损失»]
      { required := [.«账号受损»],
        excluded := [.«优酷过错»] }]

-- 使用 · 用户应按法及会员协议使用
def paragraph_3697 : Clause :=
  clause 3697 "@3697" "dd7d38421ca956ae" [
    express .user .duty .provider [.«按法及会员协议使用»]]

-- 许可 · 遵约守法合政策公序良俗时，用户可个人非商业限期可撤销非排他且不可转让使用
def paragraph_3828 : Clause :=
  clause 3828 "@3828" "df26800ce9314d5e" [
    express .user .permission .provider [.«个人非商业限期可撤销非排他且不可转让使用»] { required := [.«遵约守法合政策公序良俗»] },
    express .user .duty .provider [.«仅限个人非商业观看»]]

-- 约定 · 同意下列使用限制
def paragraph_4221 : Clause :=
  clause 4221 "@4221" "ae4ce239702953c9" [] (reason := "同意下列使用限制")

-- 借号 · 用户不得向第三方提供会员账号作直播录制观看等
def paragraph_4266 : Clause :=
  clause 4266 "@4266" "573e882c29d8f046" [
    express .user .ban .provider [.«向第三方提供会员账号作直播录制观看等»]] (sources := [4221])

-- 分离 · 用户应仅在优酷应用使用会员
def paragraph_4538 : Clause :=
  clause 4538 "@4538" "5fd170ae0b43a93d" [
    express .user .duty .provider [.«仅在优酷应用使用会员»],
    express .user .ban .provider [.«非法不当分离或企图分离»]] (sources := [4221])

-- 不当 · 用户不得非法不当获取会员服务含盗窃漏洞借号及滥用促销
def paragraph_4728 : Clause :=
  clause 4728 "@4728" "1b18bcabb929a144" [
    express .user .ban .provider [.«非法不当获取会员服务含盗窃漏洞借号及滥用促销»],
    express .provider .effect .user [.«排除会员保护»] { required := [.«非法不当获取»] }] (sources := [4221])

-- 损害 · 用户不得损害平台或第三方利益
def paragraph_5280 : Clause :=
  clause 5280 "@5280" "14f4ea53252a755b" [
    express .user .ban .provider [.«损害平台或第三方利益»]] (sources := [4221])

-- 处置 · 非法或不当行为时，平台有权调查追责索赔
def paragraph_5387 : Clause :=
  clause 5387 "@5387" "2851f45283c299e4" [
    express .provider .power .user [.«调查追责索赔»] { required := [.«非法或不当行为»] },
    express .provider .power .user [.«立即停止服务或暂停终止会员账号»]
      { alternatives := [.«涉嫌违反使用条款», .«实际违反使用条款»] },
    express .anyone .liability .provider [.«行为人或促成人承担损失和责任»]
      { required := [.«非法不当行为致损»] }] (sources := [4221])

-- 销售 · 排除指定授权联合销售时，平台对应的效果为不授权第三方销售转让
def paragraph_5913 : Clause :=
  clause 5913 "@5913" "e1c0fd2d98549bd2" [
    express .provider .effect .user [.«不授权第三方销售转让»] { excluded := [.«指定授权联合销售»] },
    express .anyone .effect .provider [.«销售转让视为非法»] { required := [.«未经授权销售或转让»] },
    express .provider .power .user [.«调查并采取法律行动»] { required := [.«未经授权销售或转让»] }]

-- 权属 · 用户可使用会员产品及服务
def paragraph_6369 : Clause :=
  clause 6369 "@6369" "fb256c3420b048bc" [
    express .user .permission .provider [.«使用会员产品及服务»],
    express .provider .effect .user [.«产品服务及衍生物权利归平台»] { excluded := [.«另授权取得实体产品所有权»] }]

-- 终端 · 用户应最多三设备使用、同时播放最多两台
def paragraph_6789 : Clause :=
  clause 6789 "@6789" "5c792eb84c18bdd5" [
    express .user .duty .provider [.«最多三设备使用», .«同时播放最多两台»],
    express .user .effect .provider [.«会员权益暂时不可用»] { required := [.«第三台同时播放»] },
    express .user .permission .provider [.«恢复权益»]
      { required := [.«第三台同时播放», .«已关闭第三台视频», .«改密码并重登»] }]

-- 停播 · 拟按指引恢复权益时，用户应关闭第三台视频
def paragraph_7173 : Clause :=
  clause 7173 "(1)" "7ebca68aba34537e" [
    express .user .duty .provider [.«关闭第三台视频»] { required := [.«拟按指引恢复权益»] }] (sources := [6789])

-- 密码 · 拟按指引恢复权益时，用户应修改密码并重登
def paragraph_7221 : Clause :=
  clause 7221 "(2)" "82e147099ddc6b3b" [
    express .user .duty .provider [.«修改密码并重登»] { required := [.«拟按指引恢复权益»] }] (sources := [6789])

-- 登出 · 用户可在设置退出
def paragraph_7279 : Clause :=
  clause 7279 "@7279" "c2972b8b1522073a" [
    express .user .permission .provider [.«在设置退出»],
    express .user .permission .provider [.«据历史续播和看缓存下载»] { required := [.«重登»] },
    express .user .possibility .provider [.«无法再看»] { required := [.«版权已到期»] }]

-- 平台取消 · 依国际会员条款及适用法时，平台有权取消会员服务或终止会员账号
def paragraph_7750 : Clause :=
  clause 7750 "@7750" "6533093f3c4ded70" [
    express .provider .power .user [.«取消会员服务或终止会员账号»] { required := [.«依国际会员条款及适用法»] }]

-- 用户取消 · 用户可依主协议取消会员
def paragraph_7888 : Clause :=
  clause 7888 "@7888" "bffdcb5e115ae47d" [
    express .user .permission .provider [.«依主协议取消会员»],
    express .user .effect .provider [.«不能继续使用会员»]
      { required := [.«会员账号注销»] }]
    (needs := ["国际用户服务协议@AYU"])

-- 特权 · 按权益页或实际提供时，用户可观看会员剧集及高清内容
def paragraph_8151 : Clause :=
  clause 8151 "@8151" "b4b7f969e5f1ee95" [
    express .user .permission .provider [.«观看会员剧集及高清内容»] { required := [.«按权益页或实际提供»] }]

-- 类型 · 平台对应的效果为订阅类型决定不同权益
def paragraph_8313 : Clause :=
  clause 8313 "@8313" "58a8515705dcac98" [
    express .provider .effect .user [.«订阅类型决定不同权益»]] (needs := ["会员权益页或实际提供"])

-- 调整 · 法律政策变化或版权状态或业务需要或酌情因素时，平台有权随时调整或下线内容
def paragraph_8552 : Clause :=
  clause 8552 "@8552" "b1beae018a8cf3ba" [
    express .provider .power .user [.«随时调整或下线内容»]
      { alternatives := [.«法律政策变化», .«版权状态», .«业务需要或酌情因素»] },
    express .user .possibility .provider [.«缓存下载仍无法观看»] { required := [.«内容下线»] }]

-- 期限 · 平台适用顺序为订阅期限
def paragraph_9083 : Clause :=
  clause 9083 "@9083" "ed1116e2142825e9" [
    express .provider .priority .user [.«订阅期限»] (takesPriority := ["接受的套餐"]),
    express .user .permission .provider [.«查订阅期»],
    express .provider .effect .user [.«从订阅日起算»] { excluded := [.«双方另有约定»] },
    express .provider .effect .user [.«不延长订阅»] { alternatives := [.«未使用», .«平台暂停或下架部分内容»] },
    express .user .power .provider [.«单方停止续订»] { required := [.«当前周期届满前»] },
    express .provider .power .user [.«单方停止续订»] { required := [.«运营需要»] },
    express .provider .effect .user [.«订阅期满终止服务»] { required := [.«已停续费»] }] (needs := ["接受的套餐"])

-- 故障 · 平台可能维护升级或因不可抗力受影响
def paragraph_10047 : Clause :=
  clause 10047 "@10047" "1f380930b6df7cac" [
    express .provider .possibility .user [.«维护升级或因不可抗力受影响»],
    express .provider .effort .user [.«尽力降低影响»],
    express .provider .disclaimer .user [.«保证不中断»]]

-- 支付 · 用户应支付订阅费
def paragraph_10667 : Clause :=
  clause 10667 "@10667" "6f61b3afea50bdc2" [
    express .user .duty .provider [.«支付订阅费»],
    express .user .permission .provider [.«经本人第三方账户银行或其他页面认可方式支付»],
    express .user .duty .external [.«受支付服务条款约束»] { required := [.«第三方支付»] },
    express .external .possibility .provider [.«另收跨境处理费等»] { required := [.«使用相应付款方式»] },
    express .external .priority .provider [.«第三方费用日期金额»] (takesPriority := ["账单"]),
    express .provider .effect .user [.«第三方费用独立于平台收费»],
    express .user .advice .external [.«咨询银行支付机构»]
      { required := [.«对额外费用有疑问»] }]
    (needs := ["账单", "支付指示", "第三方支付协议"])

-- 区域 · 平台可能随法域设备差别定价
def paragraph_11901 : Clause :=
  clause 11901 "@11901" "e58119993b57066f" [
    express .provider .possibility .user [.«随法域设备差别定价»],
    express .provider .duty .user [.«付款页显示费用»],
    express .user .effect .provider [.«视为同意按法域和设备标准付费»] { required := [.«订阅会员»] }]

-- 促销 · 平台有权按经营需要促销
def paragraph_12319 : Clause :=
  clause 12319 "@12319" "704741440506b112" [
    express .provider .power .user [.«按经营需要促销»],
    express .provider .effect .user [.«优惠价仅限活动期»],
    express .provider .priority .user [.«促销期后价格»]
      (takesPriority := ["会员中心订阅价"])]
    (needs := ["会员中心订阅价", "活动约定或通知"])

-- 调价 · 经营需要时，平台有权改支付机制金额含续费和额外费用
def paragraph_12808 : Clause :=
  clause 12808 "@12808" "ab6ad11c6ab3edef" [
    express .provider .power .user [.«改支付机制金额含续费和额外费用»] { required := [.«经营需要»] },
    express .provider .duty .user [.«事先页面等合理通知»] { required := [.«调整支付机制金额»] },
    express .provider .priority .user [.«订阅费»]
      { required := [.«已调价»],
        excluded := [.«双方另有约定»] }
      (takesPriority := ["购买时页面有效价格"])]
    (needs := ["购买时页面有效价格"])

-- 性质 · 平台对应的效果为对应网络虚拟商品而非预付存款定金储值卡等
def paragraph_13457 : Clause :=
  clause 13457 "@13457" "5dc35d4f9b30c314" [
    express .provider .effect .user [.«对应网络虚拟商品而非预付存款定金储值卡等»]]

-- 退款 · 已付订阅费，排除平台重大违约或双方另有约定或法律要求退款时，平台对应的效果为不退款
def paragraph_13727 : Clause :=
  clause 13727 "@13727" "5a22f8d08bf9991d" [
    express .provider .effect .user [.«不退款»]
      { required := [.«已付订阅费»],
        excluded := [.«平台重大违约», .«双方另有约定», .«法律要求退款»] },
    express .user .duty .provider [.«确认前核对账号套餐费用期限续订等»] { required := [.«购买会员前»] }]

-- 地域 · 用户应仅在运营范围内所选法域使用会员
def paragraph_14393 : Clause :=
  clause 14393 "@14393" "d0cd3ef8bf5e2b8d" [
    express .user .duty .provider [.«仅在运营范围内所选法域使用会员»],
    express .user .possibility .provider [.«部分或全部不可用»] { required := [.«异地登录»] },
    express .provider .effect .user [.«内容依当地授权清单动态变化», .«排除中国大陆订阅服务»]]

-- 离线 · 支持设备且支持离线内容时，用户可下载离线观看
def paragraph_15211 : Clause :=
  clause 15211 "@15211" "e8562ebf3ba4b43e" [
    express .user .permission .provider [.«下载离线观看»] { required := [.«支持设备», .«支持离线内容»] },
    express .provider .possibility .user [.«数量设备及时限受限»] { required := [.«离线视频»] },
    express .user .possibility .provider [.«无法播放离线视频»] { required := [.«当地不支持离线»] }]

-- 画质 · 用户可能分辨率及加载速度受设备地点网络内容影响
def paragraph_15810 : Clause :=
  clause 15810 "@15810" "2aaf249c53c1f379" [
    express .user .possibility .provider [.«分辨率及加载速度受设备地点网络内容影响»]]

-- 扣款 · 已开自动续费，排除另有指明时，平台可委托渠道到期日或紧接期后扣下期费
def paragraph_16124 : Clause :=
  clause 16124 "@16124" "b1639237f956adb9" [
    express .provider .permission .user [.«委托渠道到期日或紧接期后扣下期费»]
      { required := [.«已开自动续费»],
        excluded := [.«另有指明»] },
    express .provider .effect .user [.«未开启则无自动续费服务»] { excluded := [.«已开自动续费»] }]

-- 周期 · 用户可选择页面展示的月季年或连续周期
def paragraph_16497 : Clause :=
  clause 16497 "@16497" "cee10f20158157fc" [
    express .user .permission .provider [.«选择页面展示的月季年或连续周期»]]

-- 退订 · 用户有权关闭自动续费退订
def paragraph_16680 : Clause :=
  clause 16680 "@16680" "6602eadd882f6511" [
    express .user .power .provider [.«关闭自动续费退订»]]

-- 苹果 · 苹果用户时，用户可在苹果订阅设置取消
def paragraph_16811 : Clause :=
  clause 16811 "@16811" "c6c649aae47e9eab" [
    express .user .permission .provider [.«在苹果订阅设置取消»]
      { required := [.«苹果用户»] }] (sources := [16680])

-- 安卓 · 安卓用户时，用户可在谷歌商店订阅设置取消
def paragraph_16967 : Clause :=
  clause 16967 "@16967" "06240c2f98d898a5" [
    express .user .permission .provider [.«在谷歌商店订阅设置取消»]
      { required := [.«安卓用户»] }] (sources := [16680])

-- 通知 · 平台可站内文书通信私信系统弹窗推送等通知
def paragraph_17188 : Clause :=
  clause 17188 "@17188" "463ab6aef8f55e18" [
    express .provider .permission .user [.«站内文书通信私信系统弹窗推送等通知»],
    express .user .duty .provider [.«定期查看通知»]]

-- 更新 · 用户应确保联系资料准确最新
def paragraph_17459 : Clause :=
  clause 17459 "@17459" "171177981e9a8c03" [
    express .user .duty .provider [.«确保联系资料准确最新»],
    express .user .liability .provider [.«损失与法律后果»] { required := [.«联系资料不准或过时致迟收»] }]

-- 更新 · 平台有权不损法定权利下修订补充
def paragraph_17785 : Clause :=
  clause 17785 "@17785" "4885556cb1ea8c4e" [
    express .provider .power .user [.«不损法定权利下修订补充»],
    express .provider .duty .user [.«更新文首生效日»] { required := [.«修订协议»] },
    express .parties .effect .provider [.«新版在指定日立即生效»] { required := [.«修订协议»] },
    express .user .effect .provider [.«视为阅读认可同意»] { required := [.«修订生效后继续使用»] }]

-- 通知 · 权益实质变化时，平台应弹窗通知
def paragraph_18450 : Clause :=
  clause 18450 "@18450" "5d5ab40b0ac68a85" [
    express .provider .duty .user [.«弹窗通知»] { required := [.«权益实质变化»] },
    express .user .permission .provider [.«点击接受继续使用»] { required := [.«权益实质变化»] },
    express .user .duty .provider [.«停用», .«立即退订»] { required := [.«不同意修订»] }]

-- 法律 · 排除当地强行法另定时，双方对应的效果为适用香港法律
def paragraph_18818 : Clause :=
  clause 18818 "@18818" "603eb330b6f9e0e4" [
    express .parties .effect .provider [.«适用香港法律»] { excluded := [.«当地强行法另定»] },
    express .parties .priority .provider [.«全部或特定权义依据»]
      { required := [.«当地强行法另定»] }
      (takesPriority := ["通常居所地法"])]
    (needs := ["通常居所地法"])

-- 协商 · 服务争议时，双方应首先尝试协商
def paragraph_19147 : Clause :=
  clause 19147 "@19147" "58785bc6029f6201" [
    express .parties .duty .provider [.«首先尝试协商»] { required := [.«服务争议»] }]

-- 仲裁 · 服务争议时，双方可提交香港国际仲裁中心按其规则仲裁
def paragraph_19300 : Clause :=
  clause 19300 "@19300" "48d629cf101df6f3" [
    express .parties .permission .provider [.«提交香港国际仲裁中心按其规则仲裁»] { required := [.«服务争议»] },
    express .parties .noDuty .provider [.«将友好协商作为仲裁先决条件»],
    express .parties .effect .provider [.«香港仲裁中文程序裁决终局有约束»]
      { required := [.«依约仲裁»] }]
    (needs := ["香港国际仲裁中心仲裁规则"])

-- 联系 · 用户可邮件或公布渠道咨询投诉
def paragraph_19782 : Clause :=
  clause 19782 "@19782" "458cdec7cc323173" [
    express .user .permission .provider [.«邮件或公布渠道咨询投诉»],
    express .provider .duty .user [.«尽快回复»] { required := [.«收到咨询投诉»] }]

-- 可分 · 条款废止或条款无效或条款不可执行时，双方对应的效果为单条可分不影响余条
def paragraph_20163 : Clause :=
  clause 20163 "@20163" "cc21f91102ac58e7" [
    express .parties .effect .provider [.«单条可分不影响余条»]
      { alternatives := [.«条款废止», .«条款无效», .«条款不可执行»] }]

-- 让与 · 平台有权向关联方转让全部部分权利及请求权
def paragraph_20373 : Clause :=
  clause 20373 "@20373" "6b791323d5a5966f" [
    express .provider .power .user [.«向关联方转让全部部分权利及请求权»],
    express .group .claim .user [.«依约请求赔偿»] { required := [.«请求权转给关联方», .«请求符合法规»] },
    express .provider .effect .user [.«排除其他第三方受益人»],
    express .provider .noDuty .user [.«向用户发书面通知»] { required := [.«权利转让»] },
    express .provider .duty .user [.«保证关联方继续履行且不损用户权益»] { required := [.«权利转让»] }]

-- 标题 · 双方对应的效果为标题不影响解释
def paragraph_21205 : Clause :=
  clause 21205 "@21205" "554b468bf404dd94" [
    express .parties .effect .provider [.«标题不影响解释»]]

-- 名称 · 名称不同实质同一时，双方对应的效果为名称互补理解
def paragraph_21374 : Clause :=
  clause 21374 "@21374" "82e164c3b91ea498" [
    express .parties .effect .provider [.«名称互补理解»] { required := [.«名称不同实质同一»] },
    express .parties .priority .provider [.«权益描述»]
      { required := [.«不一致»] }
      (takesPriority := ["对应会员服务页"])]
    (needs := ["对应会员服务页"])

def agreement : Agreement where
  version := "alibaba-youku-vip-us-da51d8ebc0d6f161"
  operator := "Jet Brilliant Limited（香港，含子公司及关联方）"
  clauses := [
    paragraph_87, paragraph_417, paragraph_607, paragraph_1164,
    paragraph_1595, paragraph_1749, paragraph_2071, paragraph_2573,
    paragraph_3008, paragraph_3186, paragraph_3366, paragraph_3697,
    paragraph_3828, paragraph_4221, paragraph_4266, paragraph_4538,
    paragraph_4728, paragraph_5280, paragraph_5387, paragraph_5913,
    paragraph_6369, paragraph_6789, paragraph_7173, paragraph_7221,
    paragraph_7279, paragraph_7750, paragraph_7888, paragraph_8151,
    paragraph_8313, paragraph_8552, paragraph_9083, paragraph_10047,
    paragraph_10667, paragraph_11901, paragraph_12319, paragraph_12808,
    paragraph_13457, paragraph_13727, paragraph_14393, paragraph_15211,
    paragraph_15810, paragraph_16124, paragraph_16497, paragraph_16680,
    paragraph_16811, paragraph_16967, paragraph_17188, paragraph_17459,
    paragraph_17785, paragraph_18450, paragraph_18818, paragraph_19147,
    paragraph_19300, paragraph_19782, paragraph_20163, paragraph_20373,
    paragraph_21205, paragraph_21374]

end Lean4Terms.Corporations.Alibaba.Youku.US.VIP.Effective20231116Hda51d8eb
