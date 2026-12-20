import Lean4Terms.Domains.Terms.Agreement

namespace Lean4Terms.Corporations.Alibaba.Qwen.US.PreviousServices.Effective20260206H5070d066

open Lean4Terms.Agreements

-- 引言 · 感谢使用
def paragraph_75 : Clause :=
  clause 75 "@75" "0ca3fd876688cbdf" [] (reason := "感谢使用")

-- 服务 · 个人用户的Qwen等应用网站
def paragraph_101 : Clause :=
  clause 101 "@101" "9cb51864b67d9979" [] (reason := "个人用户的Qwen等应用网站")

-- 主体 · 双方对应的效果为与新加坡Nth公司订约并具约束力
def paragraph_313 : Clause :=
  clause 313 "@313" "17ffb5c20b1979a0" [
    express .parties .effect .provider [.«与新加坡Nth公司订约并具约束力»],
    express .user .effect .provider [.«视为同意受约束»] { required := [.«使用服务»] }]

-- 隐私 · 双方对应的效果为隐私政策不组成协议
def paragraph_706 : Clause :=
  clause 706 "@706" "524be575af78b259" [
    express .parties .effect .provider [.«隐私政策不组成协议»],
    express .user .advice .provider [.«阅读隐私政策»]] (needs := ["当版隐私政策"])

-- 目标 · 全球易用体验愿景
def paragraph_895 : Clause :=
  clause 895 "@895" "0030a13eb828bddc" [] (reason := "全球易用体验愿景")

-- 年龄 · 用户应注册使用满十八岁
def paragraph_1185 : Clause :=
  clause 1185 "@1185" "8e69ff0697276f33" [
    express .user .duty .provider [.«注册使用满十八岁»]]

-- 注册 · 用户应注册使用时提供准确完整信息
def paragraph_1281 : Clause :=
  clause 1281 "@1281" "31ae94a06f687854" [
    express .user .duty .provider [.«注册使用时提供准确完整信息»],
    express .user .ban .provider [.«分享凭证或开放账号»],
    express .user .liability .provider [.«账号全部活动责任»],
    express .user .duty .provider [.«有权代为接受协议»] { required := [.«为他人或实体建号使用»] }]

-- 登录 · 第三方登录且第三方服务允许时，平台可访问使用存储第三方信息含凭证令牌
def paragraph_1721 : Clause :=
  clause 1721 "@1721" "51845e2b6a4cd58d" [
    express .provider .permission .user [.«访问使用存储第三方信息含凭证令牌»]
      { required := [.«第三方登录», .«第三方服务允许»] }]

-- 登录 · 排除已登录时，用户对应的效果为部分功能不可用
def paragraph_2036 : Clause :=
  clause 2036 "@2036" "328a0e40693ee359" [
    express .user .effect .provider [.«部分功能不可用»] { excluded := [.«已登录»] }]

-- 账户 · 用户可在线申请删除账号
def paragraph_2113 : Clause :=
  clause 2113 "@2113" "badb3ec225fa863e" [
    express .user .permission .provider [.«在线申请删除账号»]]

-- 使用 · 遵守本协议时，用户可访问使用服务
def paragraph_2301 : Clause :=
  clause 2301 "@2301" "1382575bd85c3345" [
    express .user .permission .provider [.«访问使用服务»] { required := [.«遵守本协议»] },
    express .user .duty .provider [.«遵守适用法律使用政策及所给指引文件»]] (needs := ["当版使用政策", "其他指引"])

-- 禁止 · 用户不得非法有害滥用
def paragraph_2579 : Clause :=
  clause 2579 "@2579" "a31e44f3e6fcf28f" [
    express .user .ban .provider [.«非法有害滥用»]]

-- 逆向 · 排除适用法律禁止此限制时，用户不得尝试逆向反编译或查找源代码组件
def paragraph_2704 : Clause :=
  clause 2704 "@2704" "ab74372907da8f30" [
    express .user .ban .provider [.«尝试逆向反编译或查找源代码组件»]
      { excluded := [.«适用法律禁止此限制»] } (ways := [.direct, .assist])] (sources := [2579])

-- 完整 · 用户不得改变破坏完整性、妨碍源页面显示、绕限速准入安全措施
def paragraph_2945 : Clause :=
  clause 2945 "@2945" "c441d3e473d64445" [
    express .user .ban .provider [.«改变破坏完整性», .«妨碍源页面显示», .«绕限速准入安全措施»]] (sources := [2579])

-- 干预 · 用户不得干预或试图干预任何人访问
def paragraph_3282 : Clause :=
  clause 3282 "@3282" "0b4847efa2d092e0" [
    express .user .ban .provider [.«干预或试图干预任何人访问»]] (sources := [2579])

-- 软件 · 用户不得修改复制出租销售分发操纵服务、机器人接入
def paragraph_3388 : Clause :=
  clause 3388 "@3388" "dac2f33308541f79" [
    express .user .ban .provider [.«修改复制出租销售分发操纵服务», .«机器人接入»]] (sources := [2579])

-- 自动 · 用户不得自动程序提取数据或输出内容
def paragraph_3505 : Clause :=
  clause 3505 "@3505" "2a298b38c14c8893" [
    express .user .ban .provider [.«自动程序提取数据或输出内容»]] (sources := [2579])

-- 网络 · 用户不得探测试扫或危害网络安全
def paragraph_3586 : Clause :=
  clause 3586 "@3586" "17884e22115d5903" [
    express .user .ban .provider [.«探测试扫或危害网络安全»]] (sources := [2579])

-- 竞争 · 用户不得利用服务与生成内容研发竞争产品和模型
def paragraph_3742 : Clause :=
  clause 3742 "@3742" "cf5f064882cb1ac4" [
    express .user .ban .provider [.«利用服务与生成内容研发竞争产品和模型»]] (sources := [2579])

-- 权益 · 用户不得滥用侵犯知识产权隐私肖像名誉等权利及儿童剥削
def paragraph_3979 : Clause :=
  clause 3979 "@3979" "ab156a4a28d5e1f6" [
    express .user .ban .provider [.«滥用侵犯知识产权隐私肖像名誉等权利及儿童剥削»]] (sources := [2579])

-- 披露 · 旧版举例字面为把非AI输出假称人工，不以新版回填
def paragraph_4295 : Clause :=
  clause 4295 "@4295" "71ac4dcd820477d8" [
    express .user .ban .provider [.«误导或不透明使用AI含将非AI生成物假称人工»]] (sources := [2579])

-- 决策 · 涉及个人的输出，排除人工审核时，用户不得用于对该人有潜在法律或实质影响的决策
def paragraph_4430 : Clause :=
  clause 4430 "@4430" "aff0eabce1fa4737" [
    express .user .ban .provider [.«用于对该人有潜在法律或实质影响的决策»]
      { required := [.«涉及个人的输出»],
        excluded := [.«人工审核»] }] (sources := [2579])

-- 专业 · 排除对应职业资格或服务资质时，用户不得提供需专业人士给出的建议
def paragraph_4694 : Clause :=
  clause 4694 "@4694" "8da7513290d8475a" [
    express .user .ban .provider [.«提供需专业人士给出的建议»]
      { excluded := [.«对应职业资格或服务资质»] }] (sources := [2579])

-- 政策 · 用户应遵守使用政策
def paragraph_4879 : Clause :=
  clause 4879 "@4879" "aed72574845a3533" [
    express .user .duty .provider [.«遵守使用政策»]] (needs := ["当版使用政策"])

-- 外部 · 平台可能集成第三方软件产品服务或开源软件
def paragraph_5026 : Clause :=
  clause 5026 "@5026" "3a3200502b6d06f8" [
    express .provider .possibility .user [.«集成第三方软件产品服务或开源软件»],
    express .external .effect .provider [.«第三方与开源各按自身条款»],
    express .provider .disclaimer .user [.«第三方服务责任»]] (needs := ["第三方条款", "开源许可"])

-- 局限 · 平台可能输出含未指定或漏指定信息及错误不当内容
def paragraph_5313 : Clause :=
  clause 5313 "@5313" "c32e2f9cb86acd5a" [
    express .provider .possibility .user [.«输出含未指定或漏指定信息及错误不当内容»],
    express .provider .effect .user [.«不代表公司观点»],
    express .provider .disclaimer .user [.«真实性准确性可靠性保证»],
    express .user .advice .provider [.«甄别核实重要信息»]]

-- 搜索 · 识别联网意图或主动选联网搜索时，平台对应的效果为自动检索第三方公开信息供回复、显示参考来源及相关内容
def paragraph_6062 : Clause :=
  clause 6062 "@6062" "e346704c8ff5743c" [
    express .provider .effect .user [.«自动检索第三方公开信息供回复», .«显示参考来源及相关内容»]
      { alternatives := [.«识别联网意图», .«主动选联网搜索»] },
    express .provider .effect .user [.«不代表公司赞成来源或回复立场»],
    express .provider .possibility .user [.«回复有误»] { required := [.«已标来源»] }]

-- 核实 · 用户被建议不作唯一事实来源或专业替代
def paragraph_7340 : Clause :=
  clause 7340 "@7340" "f5ec61af343d1536" [
    express .user .advice .provider [.«不作唯一事实来源或专业替代»],
    express .user .duty .provider [.«人工审查监督评估准确适当»] { required := [.«使用或分享输出前»] }]

-- 许可 · 用户可依个人不可转让非排他许可用软件
def paragraph_7723 : Clause :=
  clause 7723 "@7723" "1d585872ad46c211" [
    express .user .permission .provider [.«依个人不可转让非排他许可用软件»],
    express .provider .effort .user [.«开发新服务并定期提供更新»]]

-- 保留 · 平台对应的效果为未明授权仍保留、不行使不等于放弃
def paragraph_8160 : Clause :=
  clause 8160 "@8160" "37a89e983db3ee2b" [
    express .provider .effect .user [.«未明授权仍保留», .«不行使不等于放弃»],
    express .user .duty .provider [.«另取公司事先书面许可»] { required := [.«行使未明授权利»] }]

-- 卸载 · 不再需要或需安装新版时，用户可卸载
def paragraph_8486 : Clause :=
  clause 8486 "@8486" "25c6d5e6d6bc2da0" [
    express .user .permission .provider [.«卸载»] { alternatives := [.«不再需要», .«需安装新版»] },
    express .user .advice .provider [.«说明卸载原因»] { required := [.«愿助改进»] }]

-- 产权 · 平台对应的效果为公司提供内容及软件知识产权归公司
def paragraph_8800 : Clause :=
  clause 8800 "@8800" "6f22127645596186" [
    express .provider .effect .user [.«公司提供内容及软件知识产权归公司»],
    express .anyone .ban .provider [.«擅用转让含自动监视复制展示等»] { excluded := [.«公司许可»] }]

-- 输入 · 用户可提交输入接收输出
def paragraph_9545 : Clause :=
  clause 9545 "@9545" "d67ba9cdaa88e8de" [
    express .user .permission .provider [.«提交输入接收输出»],
    express .user .duty .provider [.«保证输入原创或合法授权含转授权并不侵害合法权益»]]

-- 权利 · 用户对应的效果为输入权益归用户或原权利人
def paragraph_10147 : Clause :=
  clause 10147 "@10147" "d2ade6d3f2316e63" [
    express .user .effect .provider [.«输入权益归用户或原权利人»],
    express .user .effect .provider [.«双方间归用户»] { required := [.«输出存在相应权益»] },
    express .provider .permission .user [.«为提供维护开发改进服务使用内容», .«为合规履约执行规则安全使用内容»]
      { required := [.«安全加密处理», .«严格去标识», .«无法重新识别特定个人»] },
    express .provider .ban .user [.«输入或输出用于模型训练»]]

-- 类似 · 平台可能向不同用户给相似结果
def paragraph_11045 : Clause :=
  clause 11045 "@11045" "043814643d3224a5" [
    express .provider .possibility .user [.«向不同用户给相似结果»],
    express .user .effect .provider [.«输出权利不延及他人权利»]]

-- 商标 · 用户不得未授权使用含千问商标等品牌
def paragraph_11287 : Clause :=
  clause 11287 "@11287" "69297f210a0fb017" [
    express .user .ban .provider [.«未授权使用含千问商标等品牌»],
    express .user .ban .provider [.«单独结合展示使用或处理品牌»] { excluded := [.«公司事先书面同意»] }]

-- 反馈 · 提供反馈时，用户对应的效果为转让全部反馈权益
def paragraph_11705 : Clause :=
  clause 11705 "@11705" "e3180e5b98ca0992" [
    express .user .effect .provider [.«转让全部反馈权益»] { required := [.«提供反馈»] },
    express .provider .permission .user [.«任意目的使用反馈及所含权利无需署名补偿»] { required := [.«提供反馈»] },
    express .provider .noDuty .user [.«使用反馈»]]

-- 终止 · 用户可随时停用删除账户
def paragraph_12335 : Clause :=
  clause 12335 "@12335" "38809953112149cc" [
    express .user .permission .provider [.«随时停用删除账户»]]

-- 违约 · 自行认定违反协议或使用政策时，平台有权无须预告暂停终止访问或删号
def paragraph_12621 : Clause :=
  clause 12621 "@12621" "88b1bb8de8782cac" [
    express .provider .power .user [.«无须预告暂停终止访问或删号»]
      { required := [.«自行认定违反协议或使用政策»] }] (sources := [12335])

-- 合规 · 自行认定合规必需时，平台有权无须预告暂停终止访问或删号
def paragraph_12677 : Clause :=
  clause 12677 "@12677" "000a3e66be45614e" [
    express .provider .power .user [.«无须预告暂停终止访问或删号»]
      { required := [.«自行认定合规必需»] }] (sources := [12335])

-- 风险 · 自行认定使用或致己方用户他人风险损害时，平台有权无须预告暂停终止访问或删号
def paragraph_12739 : Clause :=
  clause 12739 "@12739" "2f7d6c65ec1c544e" [
    express .provider .power .user [.«无须预告暂停终止访问或删号»]
      { required := [.«自行认定使用或致己方用户他人风险损害»] }] (sources := [12335])

-- 申诉 · 认为账号误停或误终止时，用户可经客服邮箱申诉
def paragraph_12835 : Clause :=
  clause 12835 "@12835" "ef755ea6967d312b" [
    express .user .permission .provider [.«经客服邮箱申诉»] { required := [.«认为账号误停或误终止»] }]

-- 停服 · 平台有权停止服务
def paragraph_12967 : Clause :=
  clause 12967 "@12967" "4cff87b0583aa4dd" [
    express .provider .power .user [.«停止服务»],
    express .provider .duty .user [.«提供通知»] { required := [.«决定停服»] }]

-- 现状 · 法律允许范围时，平台对应的效果为现状及可用基础提供
def paragraph_13128 : Clause :=
  clause 13128 "@13128" "4ed4dc7af8856f37" [
    express .provider .effect .user [.«现状及可用基础提供»] { required := [.«法律允许范围»] },
    express .user .liability .provider [.«自担服务及输出风险»] { required := [.«法律允许范围»] },
    express .group .disclaimer .user [.«明示默示法定质量适用不侵权等保证», .«连续无误安全修复及内容不失保证»]
      { excluded := [.«法律禁止免责»] },
    express .provider .possibility .user [.«概率输出不全有误冒犯»],
    express .user .ban .provider [.«作为唯一事实来源或专业替代»]]

-- 承诺 · 自动生成输出时，平台对应的效果为自动输出不代表公司真实意图、不构成对用户或第三方有约束力的要约或承诺
def paragraph_14516 : Clause :=
  clause 14516 "@14516" "306c135b277b6b3d" [
    express .provider .effect .user [.«自动输出不代表公司真实意图», .«不构成对用户或第三方有约束力的要约或承诺»]
      { required := [.«自动生成输出»] },
    express .provider .effect .user [.«不兑现»] { required := [.«自动生成非真实承诺»] },
    express .provider .disclaimer .user [.«依赖问题责任»] { required := [.«依赖非官方自动承诺»] }]

-- 限责 · 法律允许范围时，相关主体声明免于承担间接附带特殊后果惩罚及利润数据等损害即使已告知
def paragraph_15416 : Clause :=
  clause 15416 "@15416" "664f378cc35189a3" [
    express .group .disclaimer .user [.«间接附带特殊后果惩罚及利润数据等损害即使已告知»] { required := [.«法律允许范围»] },
    express .provider .effect .user [.«累计责任上限取已付与美元符号标示的一百元较大者»]
      { required := [.«法律允许范围»] }]
    (needs := ["本节法定限制"])

-- 范围 · 双方对应的效果为仅适用至法律所容许程度、保留居住地附加法定权利
def paragraph_16061 : Clause :=
  clause 16061 "@16061" "6cf403aaa4da6778" [
    express .parties .effect .provider [.«仅适用至法律所容许程度», .«保留居住地附加法定权利»]]

-- 补偿 · 下列所涉第三方请求损失责任费用含合理律师费及公司母子关联方雇员
def paragraph_16468 : Clause :=
  clause 16468 "@16468" "4677cc049fb955ce" [] (reason := "下列所涉第三方请求损失责任费用含合理律师费及公司母子关联方雇员")

-- 使用 · 法律允许范围且第三方索赔损失等与服务及输出使用相关时，用户应抗辩补偿使免受损
def paragraph_16796 : Clause :=
  clause 16796 "(i)" "3450ccd818022748" [
    express .user .duty .group [.«抗辩补偿使免受损»]
      { required := [.«法律允许范围», .«第三方索赔损失等与服务及输出使用相关»] }] (sources := [16468])

-- 输入 · 法律允许范围且第三方索赔损失等与输入或提供材料相关时，用户应抗辩补偿使免受损
def paragraph_16844 : Clause :=
  clause 16844 "(ii)" "51fa6d4f08a678e1" [
    express .user .duty .group [.«抗辩补偿使免受损»]
      { required := [.«法律允许范围», .«第三方索赔损失等与输入或提供材料相关»] }] (sources := [16468])

-- 违约 · 法律允许范围且第三方索赔损失等与违约违法相关时，用户应抗辩补偿使免受损
def paragraph_16904 : Clause :=
  clause 16904 "(iii)" "f43939f64f5d20ba" [
    express .user .duty .group [.«抗辩补偿使免受损»]
      { required := [.«法律允许范围», .«第三方索赔损失等与违约违法相关»] }] (sources := [16468])

-- 账号 · 法律允许范围且第三方索赔损失等与归于账号的活动相关时，用户应抗辩补偿使免受损
def paragraph_16963 : Clause :=
  clause 16963 "(iv)" "c7329e3a58f5bc9c" [
    express .user .duty .group [.«抗辩补偿使免受损»]
      { required := [.«法律允许范围», .«第三方索赔损失等与归于账号的活动相关»] }] (sources := [16468])

-- 一般 · 排除地区补充另有明约时，双方对应的效果为适用一般规则
def paragraph_17050 : Clause :=
  clause 17050 "@17050" "84e637e5a61b470d" [
    express .parties .effect .provider [.«适用一般规则»]
      { excluded := [.«地区补充另有明约»] }]
    (needs := ["特定地区补充"])

-- 法律 · 排除地区补充另有明约时，双方对应的效果为新加坡法排除冲突规范
def paragraph_17200 : Clause :=
  clause 17200 "@17200" "81c354723941b0d2" [
    express .parties .effect .provider [.«新加坡法排除冲突规范»]
      { excluded := [.«地区补充另有明约»] }] (sources := [17050])

-- 协商 · 相关争议，排除地区补充另定协商时，双方应经客服渠道送达争议通知起三十日先友好协商
def paragraph_17384 : Clause :=
  clause 17384 "@17384" "17f5ae84ab106141" [
    express .parties .duty .provider [.«经客服渠道送达争议通知起三十日先友好协商»]
      { required := [.«相关争议»],
        excluded := [.«地区补充另定协商»] }] (sources := [17050])

-- 仲裁 · 协商期满未决，排除地区补充另定争议机制时，双方应提交新加坡国际仲裁中心依届时规则终局仲裁
def paragraph_17903 : Clause :=
  clause 17903 "@17903" "8ff53a6e93aa3aeb" [
    express .parties .duty .provider [.«提交新加坡国际仲裁中心依届时规则终局仲裁»]
      { required := [.«协商期满未决»],
        excluded := [.«地区补充另定争议机制»] },
    express .parties .effect .provider [.«纳入届时仲裁规则»]
      { excluded := [.«地区补充另定争议机制»] }] (sources := [17050])
    (needs := ["特定地区补充", "新加坡国际仲裁中心规则", "强制法保留"])

-- 程序 · 适用默认仲裁时，双方对应的效果为新加坡仲裁地独任英语终局约束双方
def paragraph_18301 : Clause :=
  clause 18301 "@18301" "de3192bddc7e577e" [
    express .parties .effect .provider [.«新加坡仲裁地独任英语终局约束双方»]
      { required := [.«适用默认仲裁»] }] (sources := [17903])

-- 消费 · 双方对应的效果为保留惯常居住地或使用地适用的强制消费者权利救济
def paragraph_18560 : Clause :=
  clause 18560 "@18560" "c4d2a7b93bf5a295" [
    express .parties .effect .provider [.«保留惯常居住地或使用地适用的强制消费者权利救济»],
    express .parties .priority .provider [.«冲突范围强制优先且最小调整»]
      { required := [.«与强制消费者保护冲突»] }
      (takesPriority := ["适用强制消费者保护"])]
    (needs := ["适用强制消费者保护"])

-- 选择 · 适用法授予相关选择权等时，用户可依法选择渠道撤回或行使其他权利
def paragraph_19032 : Clause :=
  clause 19032 "@19032" "c4ae52f89b4cb5fb" [
    express .user .permission .provider [.«依法选择渠道撤回或行使其他权利»] { required := [.«适用法授予相关选择权等»] },
    express .parties .effect .provider [.«冲突范围不限制法定权利»]
      { required := [.«适用法授予相关选择权等»] }] (sources := [18560])

-- 行政 · 用户可依法投诉举报及行政救济
def paragraph_19455 : Clause :=
  clause 19455 "@19455" "75401049a73a34c2" [
    express .user .permission .authority [.«依法投诉举报及行政救济»]]

-- 补充 · 与一般规则冲突，使用时位于列明地区或通常居住列明地区时，双方适用顺序为地区补充优先
def paragraph_19658 : Clause :=
  clause 19658 "@19658" "0e98ab7dce7f9281" [
    express .parties .priority .provider [.«地区补充优先»]
      { required := [.«与一般规则冲突»],
        alternatives := [.«使用时位于列明地区», .«通常居住列明地区»] }
      (takesPriority := ["一般规则"])]
    (needs := ["一般规则"])

-- 墨西哥 · 在墨西哥使用时，双方对应的效果为适用墨西哥联邦法
def paragraph_19892 : Clause :=
  clause 19892 "@19892" "9f2f03c668ec2882" [
    express .parties .effect .provider [.«适用墨西哥联邦法»] { required := [.«在墨西哥使用»] },
    express .parties .duty .provider [.«提交有管辖权墨西哥法院»]
      { required := [.«在墨西哥使用», .«协商期满未决»] }] (sources := [19658])

-- 语言 · 适用墨西哥补充时，双方适用顺序为西班牙文优先其他仅供参考
def paragraph_20219 : Clause :=
  clause 20219 "@20219" "c061a10c34baee97" [
    express .parties .priority .provider [.«西班牙文优先其他仅供参考»]
      { required := [.«适用墨西哥补充»] }
      (takesPriority := ["其他语本"])] (sources := [19892])
    (needs := ["其他语本"])

-- 巴西 · 在巴西使用时，双方对应的效果为适用巴西法
def paragraph_20406 : Clause :=
  clause 20406 "@20406" "d05c7dcbbad90e35" [
    express .parties .effect .provider [.«适用巴西法»] { required := [.«在巴西使用»] },
    express .parties .duty .provider [.«提交巴西有管辖权法院»] { required := [.«在巴西使用», .«协商期满未决»] },
    express .parties .effect .provider [.«优先对消费者更便利安排»]
      { required := [.«在巴西使用», .«法律允许范围»] }] (sources := [19658])

-- 语言 · 适用巴西补充时，双方适用顺序为葡萄牙文优先其他仅供参考
def paragraph_20901 : Clause :=
  clause 20901 "@20901" "c3204842130d41f0" [
    express .parties .priority .provider [.«葡萄牙文优先其他仅供参考»]
      { required := [.«适用巴西补充»] }
      (takesPriority := ["其他语本"])] (sources := [20406])
    (needs := ["其他语本"])

-- 印尼 · 在印尼使用时，双方对应的效果为适用印尼法
def paragraph_21037 : Clause :=
  clause 21037 "@21037" "1bb6099e99543dd4" [
    express .parties .effect .provider [.«适用印尼法»] { required := [.«在印尼使用»] },
    express .parties .duty .provider [.«提交印尼法院或依法设立的消费者争议机制»]
      { required := [.«在印尼使用», .«协商期满未决»] }] (sources := [19658])

-- 另议 · 适用印尼补充且法律允许范围且另行明确合意时，双方可依现行规则提交印尼仲裁机构雅加达英语仲裁
def paragraph_21449 : Clause :=
  clause 21449 "@21449" "904e965d947dfc6f" [
    express .parties .permission .provider [.«依现行规则提交印尼仲裁机构雅加达英语仲裁»]
      { required := [.«适用印尼补充», .«法律允许范围», .«另行明确合意»] },
    express .parties .duty .provider [.«配合登记执行»]
      { required := [.«需在印尼执行», .«法律允许范围»] }] (sources := [21037])

-- 语言 · 印尼用户时，平台应提供印尼语本
def paragraph_21975 : Clause :=
  clause 21975 "@21975" "66792b9418a40384" [
    express .provider .duty .user [.«提供印尼语本»] { required := [.«印尼用户»] },
    express .parties .priority .provider [.«印尼语优先»]
      { required := [.«印尼语本与其他译本不一致»] }
      (takesPriority := ["其他语本"])] (sources := [21037])
    (needs := ["其他语本"])

-- 侵权 · 认为知识产权被侵且内容可访问时，用户应先通知版权代理或填表
def paragraph_22267 : Clause :=
  clause 22267 "@22267" "f8abe0cdc25b2245" [
    express .user .duty .provider [.«先通知版权代理或填表»] { required := [.«认为知识产权被侵且内容可访问»] },
    express .provider .power .user [.«自行移除或屏蔽»] { required := [.«可行», .«相信违规或涉嫌侵权»] },
    express .provider .power .user [.«终止账号»] { required := [.«可行», .«反复侵权»] }] (needs := ["侵权表格"])

-- 代理 · 用户可发法务邮箱联系版权代理
def paragraph_22692 : Clause :=
  clause 22692 "@22692" "2b814947a697edc8" [
    express .user .permission .provider [.«发法务邮箱联系版权代理»]]

-- 主张 · 书面版权主张须含下列全部
def paragraph_22795 : Clause :=
  clause 22795 "@22795" "51b4cc09318d55d2" [] (reason := "书面版权主张须含下列全部")

-- 签署 · 书面版权主张时，用户应提供授权代理人手写或电子签名
def paragraph_22883 : Clause :=
  clause 22883 "@22883" "b208d42f0804343a" [
    express .user .duty .provider [.«提供授权代理人手写或电子签名»]
      { required := [.«书面版权主张»] }] (sources := [22795])

-- 作品 · 书面版权主张时，用户应描述受侵作品
def paragraph_22969 : Clause :=
  clause 22969 "@22969" "413c16a793f02042" [
    express .user .duty .provider [.«描述受侵作品»] { required := [.«书面版权主张»] }] (sources := [22795])

-- 定位 · 书面版权主张时，用户应描述材料网站具体位置
def paragraph_23037 : Clause :=
  clause 23037 "@23037" "fa447a564631dc70" [
    express .user .duty .provider [.«描述材料网站具体位置»] { required := [.«书面版权主张»] }] (sources := [22795])

-- 联系 · 书面版权主张时，用户应提供地址电话邮箱
def paragraph_23159 : Clause :=
  clause 23159 "@23159" "65b32d11d97ca89c" [
    express .user .duty .provider [.«提供地址电话邮箱»] { required := [.«书面版权主张»] }] (sources := [22795])

-- 善意 · 书面版权主张时，用户应声明善意认为无权利人代理或法律授权
def paragraph_23208 : Clause :=
  clause 23208 "@23208" "8f737bff4cc3b4e4" [
    express .user .duty .provider [.«声明善意认为无权利人代理或法律授权»]
      { required := [.«书面版权主张»] }] (sources := [22795])

-- 准确 · 书面版权主张时，用户应声明准确及权利人或代理资格并知虚假或受伪证处罚
def paragraph_23355 : Clause :=
  clause 23355 "@23355" "f4b315066587be1d" [
    express .user .duty .provider [.«声明准确及权利人或代理资格并知虚假或受伪证处罚»]
      { required := [.«书面版权主张»] }] (sources := [22795])

-- 转让 · 用户不得转让协议权利义务
def paragraph_23656 : Clause :=
  clause 23656 "@23656" "9ca107db05a0259c" [
    express .user .ban .provider [.«转让协议权利义务»],
    express .user .effect .provider [.«尝试无效»] { required := [.«尝试转让»] },
    express .provider .permission .user [.«向关联子公司或相关业务继受方转让权利义务»]]

-- 更新 · 法律监管变化或消费者保护或经营或服务优化时，平台有权修约
def paragraph_23951 : Clause :=
  clause 23951 "@23951" "f6c800669b3369b1" [
    express .provider .power .user [.«修约»] { alternatives := [.«法律监管变化», .«消费者保护», .«经营或服务优化»] },
    express .provider .duty .user [.«更新生效日期»] { required := [.«重大变更»] },
    express .user .effect .provider [.«视为同意变更»] { required := [.«修约后继续使用»] },
    express .user .duty .provider [.«停止访问使用»] { required := [.«不同意任何部分或将来条款»] }]

-- 组成 · 双方对应的效果为使用政策模块条款及单独规则组成协议并同效
def paragraph_24611 : Clause :=
  clause 24611 "@24611" "4122c9f5d58095bb" [
    express .parties .effect .provider [.«使用政策模块条款及单独规则组成协议并同效»],
    express .user .effect .provider [.«视为同意全部协议»]
      { required := [.«使用千问或相关服务»] }]
    (needs := ["当版使用政策", "模块及单独规则"])

-- 分割 · 条款废止或条款无效或条款不可执行时，双方对应的效果为不影响其余效力与可执行性
def paragraph_25313 : Clause :=
  clause 25313 "@25313" "0718bd83c1129334" [
    express .parties .effect .provider [.«不影响其余效力与可执行性»]
      { alternatives := [.«条款废止», .«条款无效», .«条款不可执行»] }]

-- 管制 · 用户可能受服务模型服务器所在地及使用接收地等贸易管制约束
def paragraph_25539 : Clause :=
  clause 25539 "@25539" "a5d84e947e0b4d30" [
    express .user .possibility .provider [.«受服务模型服务器所在地及使用接收地等贸易管制约束»],
    express .user .duty .provider [.«独立遵守适用出口管制及经济制裁»]]

-- 地区 · 用户不得直接间接在全面制裁禁运地区使用或提供利益
def paragraph_26509 : Clause :=
  clause 26509 "@26509" "cbe19e8dc72d9f1b" [
    express .user .ban .provider [.«直接间接在全面制裁禁运地区使用或提供利益»]] (sources := [25539])

-- 主体 · 用户不得直接间接向受限对象提供利益服务或允许访问使用
def paragraph_26720 : Clause :=
  clause 26720 "@26720" "c22c12ef13a65beb" [
    express .user .ban .provider [.«直接间接向受限对象提供利益服务或允许访问使用»]] (sources := [25539])

-- 用途 · 用户不得直接间接用于受限用途或规避违反协助违规
def paragraph_26937 : Clause :=
  clause 26937 "@26937" "b5ef61d7876979d7" [
    express .user .ban .provider [.«直接间接用于受限用途或规避违反协助违规»]] (sources := [25539])

-- 转移 · 需政府许可，排除已获事前许可时，用户不得向受限地区主体或用途出口转移提供技术材料衍生物等
def paragraph_27158 : Clause :=
  clause 27158 "@27158" "fe23366bcb20acf9" [
    express .user .ban .provider [.«向受限地区主体或用途出口转移提供技术材料衍生物等»]
      { required := [.«需政府许可»],
        excluded := [.«已获事前许可»] }] (sources := [25539])

-- 执行 · 法律允许范围，合理认定管制合规必要或有权机关要求时，平台有权限制暂停终止使用访问
def paragraph_27578 : Clause :=
  clause 27578 "@27578" "b2e1cd3f3b583064" [
    express .provider .power .user [.«限制暂停终止使用访问»]
      { required := [.«法律允许范围»],
        alternatives := [.«合理认定管制合规必要», .«有权机关要求»] },
    express .provider .power .user [.«要求合理合规资料声明»]]

-- 联系 · 用户可法务邮箱询协议客服邮箱询服务
def paragraph_27967 : Clause :=
  clause 27967 "@27967" "ce3bd82636b08503" [
    express .user .permission .provider [.«法务邮箱询协议客服邮箱询服务»]]

def agreement : Agreement where
  version := "alibaba-qwen-previousservices-us-5070d0668e3d4009"
  operator := "Nth Power Global Tech Singapore Pte. Ltd."
  clauses := [
    paragraph_75, paragraph_101, paragraph_313, paragraph_706,
    paragraph_895, paragraph_1185, paragraph_1281, paragraph_1721,
    paragraph_2036, paragraph_2113, paragraph_2301, paragraph_2579,
    paragraph_2704, paragraph_2945, paragraph_3282, paragraph_3388,
    paragraph_3505, paragraph_3586, paragraph_3742, paragraph_3979,
    paragraph_4295, paragraph_4430, paragraph_4694, paragraph_4879,
    paragraph_5026, paragraph_5313, paragraph_6062, paragraph_7340,
    paragraph_7723, paragraph_8160, paragraph_8486, paragraph_8800,
    paragraph_9545, paragraph_10147, paragraph_11045, paragraph_11287,
    paragraph_11705, paragraph_12335, paragraph_12621, paragraph_12677,
    paragraph_12739, paragraph_12835, paragraph_12967, paragraph_13128,
    paragraph_14516, paragraph_15416, paragraph_16061, paragraph_16468,
    paragraph_16796, paragraph_16844, paragraph_16904, paragraph_16963,
    paragraph_17050, paragraph_17200, paragraph_17384, paragraph_17903,
    paragraph_18301, paragraph_18560, paragraph_19032, paragraph_19455,
    paragraph_19658, paragraph_19892, paragraph_20219, paragraph_20406,
    paragraph_20901, paragraph_21037, paragraph_21449, paragraph_21975,
    paragraph_22267, paragraph_22692, paragraph_22795, paragraph_22883,
    paragraph_22969, paragraph_23037, paragraph_23159, paragraph_23208,
    paragraph_23355, paragraph_23656, paragraph_23951, paragraph_24611,
    paragraph_25313, paragraph_25539, paragraph_26509, paragraph_26720,
    paragraph_26937, paragraph_27158, paragraph_27578, paragraph_27967]

end Lean4Terms.Corporations.Alibaba.Qwen.US.PreviousServices.Effective20260206H5070d066
