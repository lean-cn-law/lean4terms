import Lean4Terms.Domains.Terms.Agreement

namespace Lean4Terms.Corporations.Alibaba.AlibabaCloud.US.DataProcessing.Updated20231129He0c0c574

open Lean4Terms.Agreements

-- 条件 · 数据保护法要求且平台作为处理者且个人数据在会员内容中或由其产生时，双方对应的效果为处理附录适用
def paragraph_276 : Clause :=
  clause 276 "@276" "8a40487132831972" [
    express .parties .effect .provider [.«处理附录适用»]
      { required := [.«数据保护法要求», .«平台作为处理者», .«个人数据在会员内容中或由其产生»] }]

-- 构成 · 处理附录适用时，双方对应的效果为处理附录纳入会员或同等协议且未定义术语沿用
def paragraph_569 : Clause :=
  clause 569 "@569" "295ae18418c1a9a9" [
    express .parties .effect .provider [.«处理附录纳入会员或同等协议且未定义术语沿用»] { required := [.«处理附录适用»] },
    express .parties .priority .provider [.«处理附录仅冲突范围优先»]
      { required := [.«处理附录适用», .«其他协议及附录或双方有关数据协议冲突»] }
      (takesPriority := ["会员协议及附录", "其他双方数据协议"])]
    (needs := ["会员协议及附录", "其他双方数据协议", "国际站会员协议@ACU"])

-- 导读 · 本附录用语
def paragraph_1113 : Clause :=
  clause 1113 "@1113" "7e99766865e99441" [] (reason := "本附录用语")

-- 主体 · 双方对应的效果为控制者处理者数据主体处理及监管机关依GDPR或适用立法等同用语
def paragraph_1131 : Clause :=
  clause 1131 "@1131" "80654758e8f897ae" [
    express .parties .effect .provider [.«控制者处理者数据主体处理及监管机关依GDPR或适用立法等同用语»]]

-- 法律 · 双方对应的效果为数据保护立法含约束会员或平台处理数据的适用法规
def paragraph_1317 : Clause :=
  clause 1317 "@1317" "9393dc6ad5ba862d" [
    express .parties .effect .provider [.«数据保护立法含约束会员或平台处理数据的适用法规»]]

-- 欧盟 · 双方对应的效果为包括适用的欧盟GDPR
def paragraph_1504 : Clause :=
  clause 1504 "2.(i)" "512fea74be780687" [
    express .parties .effect .provider [.«包括适用的欧盟GDPR»]] (sources := [1317])

-- 英国 · 双方对应的效果为含适用的英国GDPR及相关国家规则与修订替代等
def paragraph_1514 : Clause :=
  clause 1514 "2.(ii)" "3acef9fe3309289f" [
    express .parties .effect .provider [.«含适用的英国GDPR及相关国家规则与修订替代等»]] (sources := [1317])

-- 定义 · GDPR为欧盟2016年第679号条例
def paragraph_2042 : Clause :=
  clause 2042 "@2042" "9baf09c0cf33fc93" [] (reason := "GDPR为欧盟2016年第679号条例")

-- 个资 · 双方对应的效果为包含适用法定义的个人数据个人信息可识别信息及等同术语
def paragraph_2081 : Clause :=
  clause 2081 "@2081" "3a416be837328261" [
    express .parties .effect .provider [.«包含适用法定义的个人数据个人信息可识别信息及等同术语»]]

-- 限制 · 限制性传输分法域
def paragraph_2251 : Clause :=
  clause 2251 "@2251" "47b0b4e9f8c7ed5c" [] (reason := "限制性传输分法域")

-- 欧洲 · 欧盟GDPR适用且欧洲经济区向区外传输，排除欧委会充分性认定时，双方对应的效果为属限制性传输
def paragraph_2279 : Clause :=
  clause 2279 "2.(i)@2279" "5161484984d1c795" [
    express .parties .effect .provider [.«属限制性传输»]
      { required := [.«欧盟GDPR适用», .«欧洲经济区向区外传输»],
        excluded := [.«欧委会充分性认定»] }] (sources := [2251])

-- 英国 · 英国GDPR适用且英国向境外传输，排除基于英国充分性法规时，双方对应的效果为属限制性传输
def paragraph_2527 : Clause :=
  clause 2527 "2.(ii)@2527" "cd35d625115e06dd" [
    express .parties .effect .provider [.«属限制性传输»]
      { required := [.«英国GDPR适用», .«英国向境外传输»],
        excluded := [.«基于英国充分性法规»] }] (sources := [2251])

-- 标准 · 标准合同条款按保护范围区分
def paragraph_2774 : Clause :=
  clause 2774 "@2774" "287abbaa5d2fd83c" [] (reason := "标准合同条款按保护范围区分")

-- 欧洲 · 欧盟GDPR保护时，双方对应的效果为指欧委会二〇二一年九一四号决定所附条款
def paragraph_2811 : Clause :=
  clause 2811 "2.(i)@2811" "93ffe9578e62ea0a" [
    express .parties .effect .provider [.«指欧委会二〇二一年九一四号决定所附条款»]
      { required := [.«欧盟GDPR保护»] }] (sources := [2774])
    (needs := ["欧盟标准合同条款"])

-- 英国 · 英国GDPR保护时，双方对应的效果为指英国监管机构国际数据传输附录
def paragraph_3159 : Clause :=
  clause 3159 "2.(ii)@3159" "c4fb79d1ed443b07" [
    express .parties .effect .provider [.«指英国监管机构国际数据传输附录»] { required := [.«英国GDPR保护»] },
    express .user .permission .provider [.«经网页或合规联系取得标准条款副本»]] (sources := [2774])
    (needs := ["英国国际传输附录"])

-- 委托 · 处理附录适用时，用户对应的效果为以控制者或处理者身份指定平台为处理者
def paragraph_3682 : Clause :=
  clause 3682 "@3682" "7179f94a49ac825f" [
    express .user .effect .provider [.«以控制者或处理者身份指定平台为处理者»] { required := [.«处理附录适用»] },
    express .provider .ban .user [.«超出协议期间或非仅为提供服务而处理数据»] { required := [.«在约定委托范围»] }]

-- 范围 · 下列义务限平台占有或控制范围
def paragraph_3963 : Clause :=
  clause 3963 "@3963" "367a9bbbc39bb654" [] (reason := "下列义务限平台占有或控制范围")

-- 指示 · 平台占有或控制数据，排除适用法另有要求时，平台应仅按书面记录指示处理
def paragraph_4107 : Clause :=
  clause 4107 "4.(a)" "70b0bfb31e1c2713" [
    express .provider .duty .user [.«仅按书面记录指示处理»]
      { required := [.«平台占有或控制数据»],
        excluded := [.«适用法另有要求»] }] (sources := [3963])

-- 保密 · 平台占有或控制数据时，平台应确保所有获准人员受适当保密约束
def paragraph_4210 : Clause :=
  clause 4210 "4.(b)" "10be0f825fd08080" [
    express .provider .duty .user [.«确保所有获准人员受适当保密约束»]
      { required := [.«平台占有或控制数据»] }] (sources := [3963])

-- 措施 · 平台占有或控制数据时，平台应实施维护含访问控制等适当组织技术措施或合理安全安排
def paragraph_4341 : Clause :=
  clause 4341 "4.(c)" "35f0eec9d6ef3c45" [
    express .provider .duty .user [.«实施维护含访问控制等适当组织技术措施或合理安全安排»]
      { required := [.«平台占有或控制数据»] }] (sources := [3963])
    (needs := ["信任中心"])

-- 事件 · 平台占有或控制数据时，平台应保护数据免遭安全破坏所致未授权意外访问处理删除损失使用
def paragraph_4572 : Clause :=
  clause 4572 "4.(i)" "5430750d0783d5e5" [
    express .provider .duty .user [.«保护数据免遭安全破坏所致未授权意外访问处理删除损失使用»] { required := [.«平台占有或控制数据»] },
    express .provider .power .user [.«调整保护措施»]
      { required := [.«平台占有或控制数据»],
        excluded := [.«降至强制底线以下»] }] (sources := [3963, 4341])

-- 通知 · 平台占有或控制数据且已确认安全事件且数据保护法要求时，平台应无不当延迟通知并合理提供信息协作以按期报告
def paragraph_5092 : Clause :=
  clause 5092 "4(1)" "c0c7cacdc08fa1cd" [
    express .provider .duty .user [.«无不当延迟通知并合理提供信息协作以按期报告»]
      { required := [.«平台占有或控制数据», .«已确认安全事件», .«数据保护法要求»] }] (sources := [3963, 4341, 4572])

-- 补救 · 平台占有或控制数据且已确认安全事件且数据保护法要求时，平台应采取合理必要补救减损并持续告知重大进展
def paragraph_5386 : Clause :=
  clause 5386 "4(2)" "e373c70c6d36bb4d" [
    express .provider .duty .user [.«采取合理必要补救减损并持续告知重大进展»]
      { required := [.«平台占有或控制数据», .«已确认安全事件», .«数据保护法要求»] },
    express .parties .effect .provider [.«安全事件含适用法个人数据泄露等»]] (sources := [3963, 4341, 4572])

-- 分包 · 平台占有或控制数据且限许可目的且满足分包全部条件时，平台可依一般授权聘第三方分包处理
def paragraph_5797 : Clause :=
  clause 5797 "4(2).(d)" "f3f8d8e6314934a1" [
    express .provider .permission .user [.«依一般授权聘第三方分包处理»]
      { required := [.«平台占有或控制数据», .«限许可目的», .«满足分包全部条件»] }] (sources := [3963])

-- 责任 · 聘用分包方且用户遵守第五条时，平台承担的责任为分包方全部责任
def paragraph_5958 : Clause :=
  clause 5958 "4(2).(i)" "b45eeb82f6e78208" [
    express .provider .liability .user [.«分包方全部责任»]
      { required := [.«聘用分包方», .«用户遵守第五条»] }] (sources := [3963, 5797])

-- 名单 · 聘用分包方时，平台应维护登录可查的最新名单
def paragraph_6068 : Clause :=
  clause 6068 "4(2).(ii)" "08fce9de385b8326" [
    express .provider .duty .user [.«维护登录可查的最新名单»] { required := [.«聘用分包方»] },
    express .provider .duty .user [.«至少提前十个工作日更新变更详情»]
      { required := [.«分包方将变更»] }] (sources := [3963, 5797])
    (needs := ["账户内分包名单"])

-- 异议 · 聘用分包方时，平台应要求分包方达到适用法与附录中保护更高标准
def paragraph_6318 : Clause :=
  clause 6318 "4(2).(iii)" "54f96752517d7425" [
    express .provider .duty .user [.«要求分包方达到适用法与附录中保护更高标准»] { required := [.«聘用分包方»] },
    express .user .permission .provider [.«对聘任或更换提出异议»] { required := [.«聘任或更换前», .«有合理数据保护理由»] },
    express .provider .duty .user [.«不聘任或更换»] { required := [.«提出合格异议», .«可放弃相应安排»] },
    express .user .power .provider [.«终止有关服务及相应附录部分»]
      { required := [.«提出合格异议»],
        excluded := [.«可放弃相应安排»] },
    express .parties .effect .provider [.«不影响此前费用及主协议其他服务和费用»]
      { required := [.«依分包异议终止»] }] (sources := [3963, 5797])

-- 协助 · 协助响应数据主体请求时，平台应在功能及处理者角色范围内提供访问更正删除限制导出技术措施
def paragraph_7255 : Clause :=
  clause 7255 "4(2).(e)" "9bf04c4ca905fb8b" [
    express .provider .duty .user [.«在功能及处理者角色范围内提供访问更正删除限制导出技术措施»] { required := [.«协助响应数据主体请求»] },
    express .provider .duty .user [.«及时告知会员或指引来人找会员»]
      { required := [.«第三方直接请求查询投诉数据»] }] (sources := [3963])

-- 高危 · 认为或知悉处理可能带来高风险时，平台应及时通知并按需合理协作评估事前咨询
def paragraph_8083 : Clause :=
  clause 8083 "4(2).(f)" "2dc09de8c7e1798c" [
    express .provider .duty .user [.«及时通知并按需合理协作评估事前咨询»] { required := [.«认为或知悉处理可能带来高风险»] },
    express .user .liability .provider [.«评估咨询协作费用»]
      { required := [.«平台提供高风险协作»] }] (sources := [3963])

-- 终止 · 平台占有或控制数据且协议终止，排除法律要求留存或法律允许留存或备份归档时，平台应依用户选择删除或返还全部数据
def paragraph_8544 : Clause :=
  clause 8544 "4(2).(g)" "5a1a350501ba121d" [
    express .provider .duty .user [.«依用户选择删除或返还全部数据»]
      { required := [.«平台占有或控制数据», .«协议终止»],
        excluded := [.«法律要求留存», .«法律允许留存», .«备份归档»] },
    express .provider .duty .user [.«安全隔离保护»]
      { required := [.«平台占有或控制数据», .«协议终止»],
        alternatives := [.«法律要求留存», .«法律允许留存», .«备份归档»] },
    express .provider .ban .user [.«进一步处理保留数据»]
      { required := [.«平台占有或控制数据», .«协议终止», .«属于留存例外»],
        excluded := [.«法律要求且尚不能删除», .«不再含个人数据»] }] (sources := [3963])

-- 强制 · 法律要求且尚不能删除且属于留存例外时，平台对应的效果为免于禁止进一步处理的法定必要范围
def paragraph_8966 : Clause :=
  clause 8966 "4(2).(i)@8966" "3619b678d3c632c8" [
    express .provider .effect .user [.«免于禁止进一步处理的法定必要范围»]
      { required := [.«法律要求且尚不能删除», .«属于留存例外»] }] (sources := [3963, 8544])

-- 去除 · 不再含个人数据且属于留存例外时，平台对应的效果为免于禁止进一步处理
def paragraph_9036 : Clause :=
  clause 9036 "4(2).(ii)@9036" "dfae5d7d357664a9" [
    express .provider .effect .user [.«免于禁止进一步处理»]
      { required := [.«不再含个人数据», .«属于留存例外»] }] (sources := [3963, 8544])

-- 审计 · 平台占有或控制数据时，平台应自费选独立合格人员定期查核含数据中心及制报告认证
def paragraph_9094 : Clause :=
  clause 9094 "4(2).(h)" "cbaedb3ef242fbb5" [
    express .provider .duty .user [.«自费选独立合格人员定期查核含数据中心及制报告认证»] { required := [.«平台占有或控制数据»] },
    express .provider .duty .user [.«提供报告与认证摘要副本»]
      { required := [.«书面要求», .«数据保护法特别赋权», .«已签相关保密约定», .«核实不是竞争者»] }] (sources := [3963])
    (needs := ["信任中心"])

-- 底线 · 平台占有或控制数据时，平台不得以不符数据法方式采取减损保护的政策或行动
def paragraph_10150 : Clause :=
  clause 10150 "4(2).(i)@10150" "5e684bf90729a98c" [
    express .provider .ban .user [.«以不符数据法方式采取减损保护的政策或行动»]
      { required := [.«平台占有或控制数据»] }] (sources := [3963])

-- 行权 · 有审计权时，用户应指示平台按本项执行审计
def paragraph_10307 : Clause :=
  clause 10307 "@10307" "dae98e60d2500ede" [
    express .user .duty .provider [.«指示平台按本项执行审计»] { required := [.«有审计权»] },
    express .user .permission .provider [.«书面要求变更审计指示»] { required := [.«有审计权», .«希望更改指示»] },
    express .provider .noDuty .user [.«提供其他客户任何资料»]] (needs := ["标准合同条款"])

-- 例外 · 受法律权利特权豁免义务限制或受职业规范披露限制时，平台无须披露受保护或限制的信息
def paragraph_10916 : Clause :=
  clause 10916 "@10916" "259e5950a86a810f" [
    express .provider .noDuty .user [.«披露受保护或限制的信息»]
      { alternatives := [.«受法律权利特权豁免义务限制», .«受职业规范披露限制»] }]

-- 会员 · 以下由委托用户承担
def paragraph_11346 : Clause :=
  clause 11346 "@11346" "bb2a9580ee2f35fb" [] (reason := "以下由委托用户承担")

-- 遵法 · 会员须遵守全部适用数据保护法规
def paragraph_11357 : Clause :=
  clause 11357 "5.(a)" "9e51b51df4cebdca" [] (sources := [11346]) (reason := "会员须遵守全部适用数据保护法规")

-- 使用 · 以云服务处理相关个人数据时，用户应遵数据保护义务
def paragraph_11463 : Clause :=
  clause 11463 "5.(i)" "fec3e64a86f7db68" [
    express .user .duty .provider [.«遵数据保护义务»]
      { required := [.«以云服务处理相关个人数据»] }] (sources := [11346, 11357])

-- 委托 · 指定平台为处理者时，用户应遵数据保护义务
def paragraph_11564 : Clause :=
  clause 11564 "5.(ii)" "86c8c69948f34679" [
    express .user .duty .provider [.«遵数据保护义务»]
      { required := [.«指定平台为处理者»] }] (sources := [11346, 11357])

-- 指示 · 双方对应的效果为附录主约其他适用协议配置及使用共同组成完整最终指示
def paragraph_11662 : Clause :=
  clause 11662 "5.(b)" "40cb8a4f42ff1666" [
    express .parties .effect .provider [.«附录主约其他适用协议配置及使用共同组成完整最终指示»]] (sources := [11346])
    (needs := ["主协议@ACU", "其他适用约定"])

-- 禁令 · 用户不得可能违法或致平台关联方违反数据法规的指示及使用
def paragraph_11933 : Clause :=
  clause 11933 "5.(c)" "a577bb1f20595f19" [
    express .user .ban .provider [.«可能违法或致平台关联方违反数据法规的指示及使用»]] (sources := [11346])

-- 同意 · 向平台披露个资且适用法要求同意时，用户应为许可目的取得所需有效未撤同意
def paragraph_12410 : Clause :=
  clause 12410 "5.(i)@12410" "7df9529e9ee629eb" [
    express .user .duty .provider [.«为许可目的取得所需有效未撤同意»]
      { required := [.«向平台披露个资», .«适用法要求同意»] }] (sources := [11346, 11933])

-- 依据 · 向平台披露个资，排除适用法要求同意时，用户应确保披露及许可目的处理有全部必要合法依据
def paragraph_12834 : Clause :=
  clause 12834 "5.(ii)@12834" "2ffa2747b54350d5" [
    express .user .duty .provider [.«确保披露及许可目的处理有全部必要合法依据»]
      { required := [.«向平台披露个资»],
        excluded := [.«适用法要求同意»] }] (sources := [11346, 11933])

-- 准确 · 用户应确保数据正确最新并处理数据主体请求投诉
def paragraph_13135 : Clause :=
  clause 13135 "5.(d)" "da5dfba42f666093" [
    express .user .duty .provider [.«确保数据正确最新并处理数据主体请求投诉»]] (sources := [11346])

-- 地区 · 用户有权决定存储区域
def paragraph_13337 : Clause :=
  clause 13337 "6.1" "f0a1c108f3c8ba9b" [
    express .user .power .provider [.«决定存储区域»],
    express .provider .duty .user [.«作为处理者采取必要措施保障传输合规»] { required := [.«处理涉及转出所选区域»] }]

-- 限传 · 向平台构成限制性传输时，双方对应的效果为视为用户出口平台进口订立并纳入标准条款
def paragraph_13619 : Clause :=
  clause 13619 "6.2" "7cb842d851b2d2c9" [
    express .parties .effect .provider [.«视为用户出口平台进口订立并纳入标准条款»]
      { required := [.«向平台构成限制性传输»] }]
    (needs := ["标准合同条款"])

-- 欧盟 · 向平台构成限制性传输且欧盟GDPR保护时，双方对应的效果为按下列补足欧盟标准条款
def paragraph_13931 : Clause :=
  clause 13931 "6.2.1" "006c382c2f66d9f4" [
    express .parties .effect .provider [.«按下列补足欧盟标准条款»]
      { required := [.«向平台构成限制性传输», .«欧盟GDPR保护»] }] (sources := [13619])

-- 模块 · 欧盟标准条款适用且用户是控制者时，双方对应的效果为适用模块二
def paragraph_14033 : Clause :=
  clause 14033 "6.2.1.(a)" "5fa067e8cf6aefb5" [
    express .parties .effect .provider [.«适用模块二»] { required := [.«欧盟标准条款适用», .«用户是控制者»] },
    express .parties .effect .provider [.«适用模块三»]
      { required := [.«欧盟标准条款适用», .«用户是处理者»] }] (sources := [13619, 13931])

-- 加入 · 欧盟标准条款适用时，双方对应的效果为第七条加入机制适用且新方须平台事先书面同意
def paragraph_14223 : Clause :=
  clause 14223 "6.2.1.(i)" "722782e4bb09d4f3" [
    express .parties .effect .provider [.«第七条加入机制适用且新方须平台事先书面同意»]
      { required := [.«欧盟标准条款适用»] }] (sources := [13931, 14033])

-- 分包 · 欧盟标准条款适用时，双方对应的效果为第九条选项二预告期依本附录分包规定
def paragraph_14385 : Clause :=
  clause 14385 "6.2.1.(ii)" "a648f3273429b0e6" [
    express .parties .effect .provider [.«第九条选项二预告期依本附录分包规定»]
      { required := [.«欧盟标准条款适用»] }] (sources := [13931, 14033])

-- 选项 · 欧盟标准条款适用时，双方对应的效果为第十一条可选文字不适用
def paragraph_14539 : Clause :=
  clause 14539 "6.2.1.(iii)" "21ac1ff67dd2a627" [
    express .parties .effect .provider [.«第十一条可选文字不适用»]
      { required := [.«欧盟标准条款适用»] }] (sources := [13931, 14033])

-- 法律 · 欧盟标准条款适用时，双方对应的效果为第十七条选项一荷兰法
def paragraph_14597 : Clause :=
  clause 14597 "6.2.1.(iv)" "609703c4f610e1b3" [
    express .parties .effect .provider [.«第十七条选项一荷兰法»]
      { required := [.«欧盟标准条款适用»] }] (sources := [13931, 14033])

-- 法院 · 欧盟标准条款适用且标准条款相关争议时，双方应争议交荷兰法院
def paragraph_14683 : Clause :=
  clause 14683 "6.2.1.(v)" "372a8dbc687106a6" [
    express .parties .duty .provider [.«争议交荷兰法院»]
      { required := [.«欧盟标准条款适用», .«标准条款相关争议»] }] (sources := [13931, 14033])

-- 附表 · 欧盟标准条款适用时，双方对应的效果为附件一依本附录及附表一补足主管机关依第十三条
def paragraph_14768 : Clause :=
  clause 14768 "6.2.1.(vi)" "3722778132b0a988" [
    express .parties .effect .provider [.«附件一依本附录及附表一补足主管机关依第十三条»]
      { required := [.«欧盟标准条款适用»] }] (sources := [13931, 14033])

-- 措施 · 欧盟标准条款适用时，双方对应的效果为附件二以本附录安全措施链接文件补足
def paragraph_15040 : Clause :=
  clause 15040 "6.2.1.(vii)" "cab2c22f89e9d488" [
    express .parties .effect .provider [.«附件二以本附录安全措施链接文件补足»]
      { required := [.«欧盟标准条款适用»] }] (sources := [13931, 14033])
    (needs := ["信任中心"])

-- 补充 · 适用欧盟标准条款的补充约定
def paragraph_15184 : Clause :=
  clause 15184 "6.2.1.(b)" "2fb07914d863ae94" [] (sources := [13931]) (reason := "适用欧盟标准条款的补充约定")

-- 审计 · 欧盟标准条款适用时，用户可按本附录审计项行权
def paragraph_15245 : Clause :=
  clause 15245 "6.2.1.(i)@15245" "26564323595b2e3a" [
    express .user .permission .provider [.«按本附录审计项行权»]
      { required := [.«欧盟标准条款适用»] }] (sources := [13931, 15184])

-- 分包 · 欧盟标准条款适用时，平台可按本附录分包
def paragraph_15384 : Clause :=
  clause 15384 "6.2.1.(ii)@15384" "c8fb8911de15ecf9" [
    express .provider .permission .user [.«按本附录分包»] { required := [.«欧盟标准条款适用»] },
    express .user .permission .provider [.«按本附录异议»]
      { required := [.«欧盟标准条款适用»] }] (sources := [13931, 15184])

-- 终止 · 欧盟标准条款适用且协议终止时，双方对应的效果为传输数据删除返还依本附录第四条
def paragraph_15641 : Clause :=
  clause 15641 "6.2.1.(iii)@15641" "66af9973635cb82b" [
    express .parties .effect .provider [.«传输数据删除返还依本附录第四条»]
      { required := [.«欧盟标准条款适用», .«协议终止»] }] (sources := [13931, 15184])

-- 准确 · 欧盟标准条款适用时，用户承担的责任为数据准确及收集合法责任
def paragraph_15766 : Clause :=
  clause 15766 "6.2.1.(iv)@15766" "f43919caa291f2ca" [
    express .user .liability .provider [.«数据准确及收集合法责任»] { required := [.«欧盟标准条款适用»] },
    express .provider .noDuty .user [.«检查传输数据准确性»]
      { required := [.«欧盟标准条款适用»] }] (sources := [13931, 15184])

-- 费用 · 欧盟标准条款适用，就传输数据询问或按标准条款请求协助时，用户应按当时专业标准费率支付及补偿合理成本
def paragraph_16028 : Clause :=
  clause 16028 "6.2.1.(c)" "82258b4de8829f5c" [
    express .user .duty .provider [.«按当时专业标准费率支付及补偿合理成本»]
      { required := [.«欧盟标准条款适用»],
        alternatives := [.«就传输数据询问», .«按标准条款请求协助»] }] (sources := [13931])

-- 英国 · 向平台构成限制性传输且英国GDPR保护时，双方对应的效果为适用英国附录
def paragraph_16539 : Clause :=
  clause 16539 "6.2.2" "7625dbc46fdc6b1e" [
    express .parties .effect .provider [.«适用英国附录»]
      { required := [.«向平台构成限制性传输», .«英国GDPR保护»] }] (sources := [13619])

-- 修订 · 英国附录适用时，双方对应的效果为按前款补足欧盟条款并作英国修订
def paragraph_16640 : Clause :=
  clause 16640 "6.2.2.(a)" "85ba554bb85c0c3f" [
    express .parties .effect .provider [.«按前款补足欧盟条款并作英国修订»]
      { required := [.«英国附录适用»] }] (sources := [16539])

-- 表格 · 英国附录适用时，双方对应的效果为表一至三沿用欧盟信息表四双选起始为本附录日
def paragraph_16801 : Clause :=
  clause 16801 "6.2.2.(b)" "2fc60176a6867a5f" [
    express .parties .effect .provider [.«表一至三沿用欧盟信息表四双选起始为本附录日»]
      { required := [.«英国附录适用»] }] (sources := [16539])

-- 其他 · 在欧英两法规范围外且当地允许使用欧盟标准条款时，双方对应的效果为依法调整适用欧盟标准条款
def paragraph_17112 : Clause :=
  clause 17112 "6.2.3" "e82b3a2aeff7c8f9" [
    express .parties .effect .provider [.«依法调整适用欧盟标准条款»]
      { required := [.«在欧英两法规范围外», .«当地允许使用欧盟标准条款»] }]
    (needs := ["欧盟标准合同条款"])

-- 再传 · 排除完全符合数据保护立法时，平台不得参与分包再传输
def paragraph_17517 : Clause :=
  clause 17517 "6.3" "240e1c4a725e04bb" [
    express .provider .ban .user [.«参与分包再传输»] { excluded := [.«完全符合数据保护立法»] }]

-- 顺序 · 与本附录直接冲突或与本附录间接冲突时，双方适用顺序为标准合同条款优先
def paragraph_17765 : Clause :=
  clause 17765 "6.4" "88fce5831b051202" [
    express .parties .priority .provider [.«标准合同条款优先»]
      { alternatives := [.«与本附录直接冲突», .«与本附录间接冲突»] }
      (takesPriority := ["本处理附录"])]
    (needs := ["本处理附录"])

-- 责任 · 除本附录明定外下列合规由用户独自负责
def paragraph_17937 : Clause :=
  clause 17937 "6.5" "67b707460cae6ec2" [] (reason := "除本附录明定外下列合规由用户独自负责")

-- 转移 · 用户跨法域传输，排除本附录特别规定时，用户承担的责任为独自承担跨域数据保护合规
def paragraph_18108 : Clause :=
  clause 18108 "6.5.(a)" "87baeab7405f8b10" [
    express .user .liability .provider [.«独自承担跨域数据保护合规»]
      { required := [.«用户跨法域传输»],
        excluded := [.«本附录特别规定»] }] (sources := [17937])

-- 指令 · 指示平台跨法域传输，排除本附录特别规定时，用户承担的责任为独自承担跨域指示合规
def paragraph_18175 : Clause :=
  clause 18175 "6.5.(b)" "95d7f8ca029326a2" [
    express .user .liability .provider [.«独自承担跨域指示合规»]
      { required := [.«指示平台跨法域传输»],
        excluded := [.«本附录特别规定»] },
    express .user .ban .provider [.«指示或导致平台跨境传输个人数据»]
      { excluded := [.«符合含适用同等保护要求的传输规定»] }] (sources := [17937])

-- 限额 · 所指第11.5条之后段落与该编号内部续段分读，不自行确定数字
def paragraph_18840 : Clause :=
  clause 18840 "7.(a)" "3864ee171d717661" [
    express .provider .effect .user [.«各相关主体合计责任按第十一点五条后段所限»]
      { required := [.«协议附录标准条款相关主张»] } (reading := .postCapLiteral),
    express .provider .effect .user [.«各相关主体合计责任按会员协议第十一点五条上限»]
      { required := [.«协议附录标准条款相关主张»] } (reading := .membershipCap)]
    (needs := ["国际站会员协议@ACU"])

-- 修改 · 平台有权为遵法等修改附录
def paragraph_19293 : Clause :=
  clause 19293 "7.(b)" "59a240e65ab72b25" [
    express .provider .power .user [.«为遵法等修改附录»],
    express .provider .ban .user [.«降低至强制底线以下»] { required := [.«修改附录»] },
    express .provider .duty .user [.«平台发布修订重述版»] { required := [.«修改附录»] },
    express .provider .duty .user [.«至少提前十五日书面通知可平台或账号展示»] { required := [.«重大修改附录»] },
    express .user .effect .provider [.«接受修订重述»] { required := [.«收到书面变更通知后继续使用相关产品服务»] }]

-- 出口 · 以下为数据出口方
def paragraph_20397 : Clause :=
  clause 20397 "@20397" "5cb432f0d71c01f3" [] (reason := "以下为数据出口方")

-- 名称 · 出口方名称栏
def paragraph_20415 : Clause :=
  clause 20415 "附录1" "85fb6477d814d1a6" [] (reason := "出口方名称栏")

-- 身份 · 双方对应的效果为出口方为会员协议客户
def paragraph_20424 : Clause :=
  clause 20424 "@20424" "3d2ace38b081ecf7" [
    express .parties .effect .provider [.«出口方为会员协议客户»]] (sources := [20397, 20415])
    (needs := ["会员协议@ACU"])

-- 地址 · 出口方地址栏
def paragraph_20489 : Clause :=
  clause 20489 "@20489" "f3b0bf1cbb4d7130" [] (reason := "出口方地址栏")

-- 识别 · 双方对应的效果为出口方按账户地址或附录会员协议另定
def paragraph_20498 : Clause :=
  clause 20498 "@20498" "5817ab03532ffbb6" [
    express .parties .effect .provider [.«出口方按账户地址或附录会员协议另定»]] (sources := [20397, 20489])

-- 联系 · 出口联系人资料栏
def paragraph_20653 : Clause :=
  clause 20653 "@20653" "845a2b49d3e6123d" [] (reason := "出口联系人资料栏")

-- 识别 · 双方对应的效果为出口联系按账号或附录会员协议另定
def paragraph_20706 : Clause :=
  clause 20706 "@20706" "e57f048847c6d6b7" [
    express .parties .effect .provider [.«出口联系按账号或附录会员协议另定»]] (sources := [20397, 20653])

-- 活动 · 出口活动栏
def paragraph_20850 : Clause :=
  clause 20850 "@20850" "b3fc79a3d87163f5" [] (reason := "出口活动栏")

-- 范围 · 双方对应的效果为相关活动依本附录第三四条
def paragraph_20915 : Clause :=
  clause 20915 "@20915" "40835b2142832235" [
    express .parties .effect .provider [.«相关活动依本附录第三四条»]] (sources := [20397, 20850])

-- 签署 · 出口签字日期栏
def paragraph_20994 : Clause :=
  clause 20994 "@20994" "978fadddb32af576" [] (reason := "出口签字日期栏")

-- 依据 · 双方对应的效果为签字日期见会员协议
def paragraph_21014 : Clause :=
  clause 21014 "@21014" "9fde726b332d6c64" [
    express .parties .effect .provider [.«签字日期见会员协议»]] (sources := [20397, 20994])

-- 角色 · 出口方角色栏
def paragraph_21073 : Clause :=
  clause 21073 "@21073" "179e26e6fadd7c62" [] (reason := "出口方角色栏")

-- 主体 · 双方对应的效果为客户可为控制者或处理者
def paragraph_21102 : Clause :=
  clause 21102 "@21102" "5443310a241fb225" [
    express .parties .effect .provider [.«客户可为控制者或处理者»]] (sources := [20397, 21073])

-- 进口 · 以下为数据进口方
def paragraph_21171 : Clause :=
  clause 21171 "@21171" "8ed484a4817206f8" [] (reason := "以下为数据进口方")

-- 名称 · 进口方名称栏
def paragraph_21189 : Clause :=
  clause 21189 "附录1@21189" "85fb6477d814d1a6" [] (reason := "进口方名称栏")

-- 身份 · 双方对应的效果为进口方为会员协议所称阿里云
def paragraph_21198 : Clause :=
  clause 21198 "@21198" "a8ccb8902521914a" [
    express .parties .effect .provider [.«进口方为会员协议所称阿里云»]] (sources := [21171, 21189])
    (needs := ["会员协议@ACU"])

-- 地址 · 进口方地址栏
def paragraph_21257 : Clause :=
  clause 21257 "@21257" "f3b0bf1cbb4d7130" [] (reason := "进口方地址栏")

-- 识别 · 双方对应的效果为地址依会员协议
def paragraph_21266 : Clause :=
  clause 21266 "@21266" "292530818d5150be" [
    express .parties .effect .provider [.«地址依会员协议»]] (sources := [21171, 21257])

-- 联系 · 进口联系人资料栏
def paragraph_21335 : Clause :=
  clause 21335 "@21335" "845a2b49d3e6123d" [] (reason := "进口联系人资料栏")

-- 识别 · 双方对应的效果为联系资料依附录或会员协议
def paragraph_21388 : Clause :=
  clause 21388 "@21388" "74e8f4830412ae8d" [
    express .parties .effect .provider [.«联系资料依附录或会员协议»]] (sources := [21171, 21335])

-- 活动 · 进口活动栏
def paragraph_21481 : Clause :=
  clause 21481 "@21481" "b3fc79a3d87163f5" [] (reason := "进口活动栏")

-- 范围 · 双方对应的效果为相关活动依本附录第三四条
def paragraph_21546 : Clause :=
  clause 21546 "@21546" "40835b2142832235" [
    express .parties .effect .provider [.«相关活动依本附录第三四条»]] (sources := [21171, 21481])

-- 签署 · 进口签字日期栏
def paragraph_21625 : Clause :=
  clause 21625 "@21625" "978fadddb32af576" [] (reason := "进口签字日期栏")

-- 依据 · 双方对应的效果为签字日期见会员协议
def paragraph_21645 : Clause :=
  clause 21645 "@21645" "9fde726b332d6c64" [
    express .parties .effect .provider [.«签字日期见会员协议»]] (sources := [21171, 21625])

-- 角色 · 进口方角色栏
def paragraph_21704 : Clause :=
  clause 21704 "@21704" "179e26e6fadd7c62" [] (reason := "进口方角色栏")

-- 主体 · 双方对应的效果为进口方为处理者
def paragraph_21733 : Clause :=
  clause 21733 "@21733" "36c68a2b3ce554a9" [
    express .parties .effect .provider [.«进口方为处理者»]] (sources := [21171, 21704])

-- 范围 · 数据主体类别栏
def paragraph_21770 : Clause :=
  clause 21770 "@21770" "f277a067361dc0bc" [] (reason := "数据主体类别栏")

-- 主体 · 双方对应的效果为可含客户雇员供应商及最终用户
def paragraph_21834 : Clause :=
  clause 21834 "@21834" "071eb55dc96cc783" [
    express .parties .effect .provider [.«可含客户雇员供应商及最终用户»]] (sources := [21770])

-- 范围 · 传输个人数据类别栏
def paragraph_21915 : Clause :=
  clause 21915 "@21915" "8df5dfc249d76549" [] (reason := "传输个人数据类别栏")

-- 数据 · 双方对应的效果为未定义用语沿用会员协议且含会员内容内及相关产生的电子数据
def paragraph_21956 : Clause :=
  clause 21956 "@21956" "f9a15cbc5d662c2a" [
    express .parties .effect .provider [.«未定义用语沿用会员协议且含会员内容内及相关产生的电子数据»]] (sources := [21915])

-- 敏感 · 敏感信息限制及保护措施栏，列目的访问记录再传输等例示
def paragraph_22229 : Clause :=
  clause 22229 "@22229" "8acd23d8fa4e782b" [] (reason := "敏感信息限制及保护措施栏，列目的访问记录再传输等例示")

-- 评估 · 用户可自选上传种族政治宗教遗传生物识别健康性取向刑事等特殊类别
def paragraph_22640 : Clause :=
  clause 22640 "@22640" "0740d9f1b7e97eb5" [
    express .user .permission .provider [.«自选上传种族政治宗教遗传生物识别健康性取向刑事等特殊类别»],
    express .user .duty .provider [.«上传前评估确认技术组织保障充分»]
      { required := [.«上传敏感数据»] }] (sources := [22229])

-- 频率 · 一次性或持续传输频率栏
def paragraph_23409 : Clause :=
  clause 23409 "@23409" "20bfd8d5ab0129b2" [] (reason := "一次性或持续传输频率栏")

-- 频率 · 双方对应的效果为为提供服务等协议目的可偶尔或持续传输
def paragraph_23512 : Clause :=
  clause 23512 "@23512" "5e44df6559102230" [
    express .parties .effect .provider [.«为提供服务等协议目的可偶尔或持续传输»]] (sources := [23409])

-- 性质 · 处理性质栏
def paragraph_23675 : Clause :=
  clause 23675 "@23675" "e0d5b898f532ad03" [] (reason := "处理性质栏")

-- 处理 · 双方对应的效果为为提供服务及协议规定处理传输
def paragraph_23701 : Clause :=
  clause 23701 "@23701" "050ce0ade2a4fd63" [
    express .parties .effect .provider [.«为提供服务及协议规定处理传输»]] (sources := [23675])

-- 目的 · 传输及后续处理目的栏
def paragraph_23848 : Clause :=
  clause 23848 "@23848" "19f3b9dc96b6274a" [] (reason := "传输及后续处理目的栏")

-- 目的 · 双方对应的效果为为提供服务及协议规定处理传输
def paragraph_23904 : Clause :=
  clause 23904 "@23904" "050ce0ade2a4fd63" [
    express .parties .effect .provider [.«为提供服务及协议规定处理传输»]] (sources := [23848])

-- 期限 · 保留期及确定标准栏
def paragraph_24051 : Clause :=
  clause 24051 "@24051" "f12f8c37bea6d5f0" [] (reason := "保留期及确定标准栏")

-- 期限 · 原栏询问保留期限，答复给出处理传输期
def paragraph_24181 : Clause :=
  clause 24181 "@24181" "f35d7465db990315" [
    express .parties .effect .provider [.«协议期间处理传输»]] (sources := [24051])

-- 分包 · 再委托传输事项性质期限栏
def paragraph_24255 : Clause :=
  clause 24255 "@24255" "4808a3c3d631631b" [] (reason := "再委托传输事项性质期限栏")

-- 引用 · 双方对应的效果为向分包处理者传输沿用上述条件
def paragraph_24359 : Clause :=
  clause 24359 "@24359" "f136244eb0b2ad98" [
    express .parties .effect .provider [.«向分包处理者传输沿用上述条件»]] (sources := [24255])

-- 监管 · 欧盟GDPR适用时，双方对应的效果为欧盟监管依标准条款第十三条
def paragraph_24453 : Clause :=
  clause 24453 "@24453" "e64fae152410cf18" [
    express .parties .effect .provider [.«欧盟监管依标准条款第十三条»] { required := [.«欧盟GDPR适用»] },
    express .parties .effect .provider [.«由英国信息专员办公室监管»] { required := [.«英国GDPR适用»] }]

def agreement : Agreement where
  version := "alibaba-alibabacloud-dataprocessing-us-e0c0c574fe54f1b6"
  operator := "会员或同等协议指明的阿里云实体（限适用法律要求且充任处理者的会员内容相关个人数据）"
  clauses := [
    paragraph_276, paragraph_569, paragraph_1113, paragraph_1131,
    paragraph_1317, paragraph_1504, paragraph_1514, paragraph_2042,
    paragraph_2081, paragraph_2251, paragraph_2279, paragraph_2527,
    paragraph_2774, paragraph_2811, paragraph_3159, paragraph_3682,
    paragraph_3963, paragraph_4107, paragraph_4210, paragraph_4341,
    paragraph_4572, paragraph_5092, paragraph_5386, paragraph_5797,
    paragraph_5958, paragraph_6068, paragraph_6318, paragraph_7255,
    paragraph_8083, paragraph_8544, paragraph_8966, paragraph_9036,
    paragraph_9094, paragraph_10150, paragraph_10307, paragraph_10916,
    paragraph_11346, paragraph_11357, paragraph_11463, paragraph_11564,
    paragraph_11662, paragraph_11933, paragraph_12410, paragraph_12834,
    paragraph_13135, paragraph_13337, paragraph_13619, paragraph_13931,
    paragraph_14033, paragraph_14223, paragraph_14385, paragraph_14539,
    paragraph_14597, paragraph_14683, paragraph_14768, paragraph_15040,
    paragraph_15184, paragraph_15245, paragraph_15384, paragraph_15641,
    paragraph_15766, paragraph_16028, paragraph_16539, paragraph_16640,
    paragraph_16801, paragraph_17112, paragraph_17517, paragraph_17765,
    paragraph_17937, paragraph_18108, paragraph_18175, paragraph_18840,
    paragraph_19293, paragraph_20397, paragraph_20415, paragraph_20424,
    paragraph_20489, paragraph_20498, paragraph_20653, paragraph_20706,
    paragraph_20850, paragraph_20915, paragraph_20994, paragraph_21014,
    paragraph_21073, paragraph_21102, paragraph_21171, paragraph_21189,
    paragraph_21198, paragraph_21257, paragraph_21266, paragraph_21335,
    paragraph_21388, paragraph_21481, paragraph_21546, paragraph_21625,
    paragraph_21645, paragraph_21704, paragraph_21733, paragraph_21770,
    paragraph_21834, paragraph_21915, paragraph_21956, paragraph_22229,
    paragraph_22640, paragraph_23409, paragraph_23512, paragraph_23675,
    paragraph_23701, paragraph_23848, paragraph_23904, paragraph_24051,
    paragraph_24181, paragraph_24255, paragraph_24359, paragraph_24453]

end Lean4Terms.Corporations.Alibaba.AlibabaCloud.US.DataProcessing.Updated20231129He0c0c574
