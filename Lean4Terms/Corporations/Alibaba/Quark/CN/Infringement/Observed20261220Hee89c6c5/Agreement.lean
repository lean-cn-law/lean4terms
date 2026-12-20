import Lean4Terms.Domains.Terms.Agreement

namespace Lean4Terms.Corporations.Alibaba.Quark.CN.Infringement.Observed20261220Hee89c6c5

open Lean4Terms.Agreements

-- 投诉 · 以用户为权利人，其他用户为被投诉网络用户
def paragraph_31 : Clause :=
  clause 31 "@31" "af5927bda6fa24e1" [
    express .user .permission .provider [.«依指引发起书面投诉»] { required := [.«认为夸克信息侵犯自身权益»] },
    express .provider .duty .user [.«尽快依法处理»] { required := [.«收到权利投诉»] }]

-- 合规 · 用户被建议投诉前阅读并严格按指引发起
def paragraph_240 : Clause :=
  clause 240 "@240" "804dc960b7939805" [
    express .user .advice .provider [.«投诉前阅读并严格按指引发起»],
    express .user .effect .provider [.«无法通过审核»] { required := [.«投诉不符合指引»] }]

-- 分类 · 平台对应的效果为受理两大类十一种案由
def paragraph_354 : Clause :=
  clause 354 "@354" "7bf049658f1932cb" [
    express .provider .effect .user [.«受理两大类十一种案由»]]

-- 产权 · 著作权商标专利等知识产权侵权时，平台对应的效果为属投诉类型
def paragraph_377 : Clause :=
  clause 377 "1" "b002f427e6d64bf8" [
    express .provider .effect .user [.«属投诉类型»]
      { required := [.«著作权商标专利等知识产权侵权»] }] (sources := [354])

-- 人格 · 名誉商誉姓名名称肖像隐私等人格权益侵权时，平台对应的效果为属投诉类型
def paragraph_415 : Clause :=
  clause 415 "2" "76f7fd23d82ed3ba" [
    express .provider .effect .user [.«属投诉类型»]
      { required := [.«名誉商誉姓名名称肖像隐私等人格权益侵权»] }] (sources := [354])

-- 其他 · 违法违规内容，排除属于上述侵权投诉类型时，用户被建议走其他公示举报路径
def paragraph_476 : Clause :=
  clause 476 "2@476" "11d70d5c6b2230a9" [
    express .user .advice .provider [.«走其他公示举报路径»]
      { required := [.«违法违规内容»],
        excluded := [.«属于上述侵权投诉类型»] }]

-- 线上 · 线上侵权投诉平台投诉时，用户应登录侵权投诉平台发起并依提示填写提交证明
def paragraph_540 : Clause :=
  clause 540 "@540" "795b3b20c4144527" [
    express .user .duty .provider [.«登录侵权投诉平台发起并依提示填写提交证明»] { required := [.«线上侵权投诉平台投诉»] }]

-- 业务 · 夸克网盘或夸克搜索或夸克图片或夸克日报时，平台对应的效果为侵权平台支持投诉
def paragraph_617 : Clause :=
  clause 617 "@617" "e207da208a3cedf3" [
    express .provider .effect .user [.«侵权平台支持投诉»]
      { alternatives := [.«夸克网盘», .«夸克搜索», .«夸克图片», .«夸克日报»] },
    express .user .duty .provider [.«经我的设置客服咨询反馈»] { required := [.«其他业务侵权投诉»] }] (sources := [540])

-- 分流 · 四项指定业务侵权投诉时，用户被建议从侵权投诉平台发起
def paragraph_735 : Clause :=
  clause 735 "@735" "97bbf8a5bacf65d3" [
    express .user .advice .provider [.«从侵权投诉平台发起»] { required := [.«四项指定业务侵权投诉»] },
    express .user .effect .provider [.«影响结果和反馈时长»]
      { required := [.«四项指定业务侵权投诉», .«选择其他渠道»] }] (sources := [617])

-- 线下 · 用户可邮寄合规书面投诉及纸质证明
def paragraph_804 : Clause :=
  clause 804 "@804" "843ba8387b6dbfd0" [
    express .user .permission .provider [.«邮寄合规书面投诉及纸质证明»]]

-- 目的地 · 投递至所列北京朝阳区夸克法务部
def paragraph_850 : Clause :=
  clause 850 "@850" "92e2864c73b94076" [] (sources := [804]) (reason := "投递至所列北京朝阳区夸克法务部")

-- 邮编 · 所列邮编为100102
def paragraph_896 : Clause :=
  clause 896 "@896" "ff150bf2591d356a" [] (sources := [804]) (reason := "所列邮编为100102")

-- 书面 · 认为夸克信息侵犯自身权益时，用户可发起书面投诉
def paragraph_919 : Clause :=
  clause 919 "@919" "d98cc1c9570052c3" [
    express .user .permission .provider [.«发起书面投诉»] { required := [.«认为夸克信息侵犯自身权益»] },
    express .user .duty .provider [.«提供所列投诉内容»] { required := [.«书面侵权投诉»] }]

-- 账号 · 通过侵权平台书面投诉时，用户应手机或邮箱注册登录侵权投诉平台
def paragraph_976 : Clause :=
  clause 976 "@976" "f503b51badb778d3" [
    express .user .duty .provider [.«手机或邮箱注册登录侵权投诉平台»]
      { required := [.«通过侵权平台书面投诉»] }] (sources := [919])

-- 主体 · 书面侵权投诉时，用户应如实填写权利人身份并上传证明
def paragraph_1014 : Clause :=
  clause 1014 "@1014" "f8c04ac75f430214" [
    express .user .duty .provider [.«如实填写权利人身份并上传证明»]
      { required := [.«书面侵权投诉»] }] (sources := [919])

-- 个人 · 个人类投诉时，用户应提供真实姓名电话邮箱证件类型号码及有效扫描件等
def paragraph_1054 : Clause :=
  clause 1054 "@1054" "35fbe44d8e75f15c" [
    express .user .duty .provider [.«提供真实姓名电话邮箱证件类型号码及有效扫描件等»]
      { required := [.«个人类投诉»] }] (sources := [1014])

-- 扫描 · 提供居民身份证时，用户应提供正反两面扫描件
def paragraph_1095 : Clause :=
  clause 1095 "@1095" "9ba872fe81e5eda9" [
    express .user .duty .provider [.«提供正反两面扫描件»] { required := [.«提供居民身份证»] },
    express .user .duty .provider [.«提供首页和个人页扫描件»] { required := [.«提供其他证件»] }] (sources := [1054])

-- 组织 · 组织类投诉时，组织应提供真名统一代码法人联系人电话邮箱有效资质扫描件等
def paragraph_1175 : Clause :=
  clause 1175 "@1175" "0d6ccc396a69f002" [
    express .organization .duty .provider [.«提供真名统一代码法人联系人电话邮箱有效资质扫描件等»]
      { required := [.«组织类投诉»] }] (sources := [1014])

-- 证明 · 境内企事业社团投诉时，组织应提供有效执照登记证等扫描件
def paragraph_1237 : Clause :=
  clause 1237 "@1237" "d06a0be8744189fc" [
    express .organization .duty .provider [.«提供有效执照登记证等扫描件»] { required := [.«境内企事业社团投诉»] },
    express .organization .duty .provider [.«提供有效存续证明扫描件及中文译本»]
      { required := [.«境外公司投诉»] }] (sources := [1175])

-- 代理 · 代他人投诉时，第三方应在权利人资料外加签章授权书及代理身份证明
def paragraph_1349 : Clause :=
  clause 1349 "@1349" "1da3e5b6904bcd0a" [
    express .external .duty .provider [.«在权利人资料外加签章授权书及代理身份证明»] { required := [.«代他人投诉»] },
    express .external .duty .provider [.«加授权书中文译本»]
      { required := [.«境外公司委托境内代理»] }] (sources := [1014])
    (needs := ["第三条第2点1及2点2"])

-- 类型 · 书面侵权投诉时，用户应选择涉嫌侵权类型
def paragraph_1468 : Clause :=
  clause 1468 "3.1" "b298be82fcc711bb" [
    express .user .duty .provider [.«选择涉嫌侵权类型»] { required := [.«书面侵权投诉»] }] (sources := [919])

-- 定位 · 书面侵权投诉时，用户应填标题名称精确地址位置账号等足以定位的信息
def paragraph_1528 : Clause :=
  clause 1528 "3.2" "bb1906f9b87ce615" [
    express .user .duty .provider [.«填标题名称精确地址位置账号等足以定位的信息»]
      { required := [.«书面侵权投诉»] }] (sources := [919])

-- 简述 · 书面侵权投诉时，用户应简述投诉内容
def paragraph_1589 : Clause :=
  clause 1589 "3.3" "aba4e0b4ee0d0cfa" [
    express .user .duty .provider [.«简述投诉内容»] { required := [.«书面侵权投诉»] }] (sources := [919])

-- 著作 · 著作权投诉时，用户可以登记首发手稿时间戳备案等证明权属
def paragraph_1646 : Clause :=
  clause 1646 "4.1.1(1)" "708c69655bee732d" [
    express .user .permission .provider [.«以登记首发手稿时间戳备案等证明权属»] { required := [.«著作权投诉»] },
    express .user .duty .provider [.«提供完整授权链»] { required := [.«著作权投诉», .«授权取得»] },
    express .user .duty .provider [.«提供首发链接与作品登录后台注册信息截图»]
      { required := [.«著作权投诉», .«网络平台首发»] }] (sources := [919])

-- 商标 · 商标权投诉时，用户可以商标权证书等证明权属
def paragraph_1786 : Clause :=
  clause 1786 "4.1.1(2)" "f6b7efaa682c4059" [
    express .user .permission .provider [.«以商标权证书等证明权属»] { required := [.«商标权投诉»] },
    express .user .duty .provider [.«提供完整授权链»]
      { required := [.«商标权投诉», .«授权取得»] }] (sources := [919])

-- 专利 · 专利权投诉时，用户可以专利证书权利要求说明书等证明权属
def paragraph_1826 : Clause :=
  clause 1826 "4.1.1(3)" "4a714023b772836b" [
    express .user .permission .provider [.«以专利证书权利要求说明书等证明权属»] { required := [.«专利权投诉»] },
    express .user .duty .provider [.«提供完整授权链»]
      { required := [.«专利权投诉», .«授权取得»] }] (sources := [919])

-- 其他 · 知识产权投诉时，用户可以其他材料证明知识产权
def paragraph_1877 : Clause :=
  clause 1877 "4.1.1(4)" "16721e0c5b5d5954" [
    express .user .permission .provider [.«以其他材料证明知识产权»]
      { required := [.«知识产权投诉»] }] (sources := [919])

-- 著作 · 著作权投诉时，用户可以复制或无授权说明更早发布等证明侵权
def paragraph_1917 : Clause :=
  clause 1917 "4.1.2(1)" "08dd64f80dd17a59" [
    express .user .permission .provider [.«以复制或无授权说明更早发布等证明侵权»]
      { required := [.«著作权投诉»] }] (sources := [919])

-- 商标 · 商标权投诉时，用户可以擅用商标和无授权等说明证明侵权
def paragraph_1974 : Clause :=
  clause 1974 "4.1.2(2)" "8fb5a9b4f46a8f2b" [
    express .user .permission .provider [.«以擅用商标和无授权等说明证明侵权»]
      { required := [.«商标权投诉»] }] (sources := [919])

-- 专利 · 专利权投诉时，用户可以擅用专利和无授权等说明证明侵权
def paragraph_2013 : Clause :=
  clause 2013 "4.1.2(3)" "07e1771e64fafe6a" [
    express .user .permission .provider [.«以擅用专利和无授权等说明证明侵权»]
      { required := [.«专利权投诉»] }] (sources := [919])

-- 其他 · 知识产权投诉时，用户可提供其他侵权事实证明
def paragraph_2052 : Clause :=
  clause 2052 "4.1.2(4)" "9b7405959045240e" [
    express .user .permission .provider [.«提供其他侵权事实证明»]
      { required := [.«知识产权投诉»] }] (sources := [919])

-- 人格 · 人格权投诉时，用户应按认证标准提供个人或组织及代理人如有身份证明
def paragraph_2097 : Clause :=
  clause 2097 "@2097" "f4472887bf18d096" [
    express .user .duty .provider [.«按认证标准提供个人或组织及代理人如有身份证明»]
      { required := [.«人格权投诉»] }] (sources := [1014])

-- 个人 · 涉嫌侵犯个人人格权益时，用户可分类提供证明
def paragraph_2171 : Clause :=
  clause 2171 "@2171" "a10b111b01fd9ef4" [
    express .user .permission .provider [.«分类提供证明»] { required := [.«涉嫌侵犯个人人格权益»] }]

-- 名誉 · 个人名誉权投诉时，用户可书面陈述恶意中伤侮辱捏造诽谤损害和相反证据
def paragraph_2219 : Clause :=
  clause 2219 "1)" "cb1a7105b3c529fc" [
    express .user .permission .provider [.«书面陈述恶意中伤侮辱捏造诽谤损害和相反证据»]
      { required := [.«个人名誉权投诉»] }] (sources := [2171])

-- 姓名 · 个人姓名权投诉时，用户可书面陈述未经授权使用姓名
def paragraph_2273 : Clause :=
  clause 2273 "2)" "14e7c654b051f03b" [
    express .user .permission .provider [.«书面陈述未经授权使用姓名»]
      { required := [.«个人姓名权投诉»] }] (sources := [2171])

-- 肖像 · 个人肖像权投诉时，用户可书面陈述未经授权使用肖像
def paragraph_2303 : Clause :=
  clause 2303 "3)" "347c7a09278f1467" [
    express .user .permission .provider [.«书面陈述未经授权使用肖像»]
      { required := [.«个人肖像权投诉»] }] (sources := [2171])

-- 隐私 · 个人隐私权投诉时，用户可书面说明侵害泄露隐私原因
def paragraph_2333 : Clause :=
  clause 2333 "4)" "b9857d521fb03b7d" [
    express .user .permission .provider [.«书面说明侵害泄露隐私原因»]
      { required := [.«个人隐私权投诉»] }] (sources := [2171])

-- 机构 · 涉嫌侵害组织商誉名称等时，组织可分类提供证明
def paragraph_2370 : Clause :=
  clause 2370 "@2370" "7eb13bcb55c05d0e" [
    express .organization .permission .provider [.«分类提供证明»] { required := [.«涉嫌侵害组织商誉名称等»] }]

-- 误导 · 误导性信息投诉时，组织可以原稿撤稿函机关文书公示档案公告等证明
def paragraph_2409 : Clause :=
  clause 2409 "1)@2409" "0286ace70d787d4b" [
    express .organization .permission .provider [.«以原稿撤稿函机关文书公示档案公告等证明»]
      { required := [.«误导性信息投诉»] }] (sources := [2370])

-- 谣言 · 谣言投诉时，组织可以权威辟谣机关证明公示资质标准合同等证明
def paragraph_2517 : Clause :=
  clause 2517 "2)@2517" "1a0f1dac5189a61b" [
    express .organization .permission .provider [.«以权威辟谣机关证明公示资质标准合同等证明»]
      { required := [.«谣言投诉»] }] (sources := [2370])

-- 干扰 · 恶意干扰生产经营投诉时，组织可以部门证明职权行为或自收证据等证明
def paragraph_2648 : Clause :=
  clause 2648 "3)@2648" "41d2762219f30888" [
    express .organization .permission .provider [.«以部门证明职权行为或自收证据等证明»]
      { required := [.«恶意干扰生产经营投诉»] }] (sources := [2370])

-- 仿冒 · 仿冒信息投诉时，组织对应的效果为原则上只需机构及代理如有身份证明
def paragraph_2721 : Clause :=
  clause 2721 "4)@2721" "66d3a42e479d777b" [
    express .organization .effect .provider [.«原则上只需机构及代理如有身份证明»] { required := [.«仿冒信息投诉»] },
    express .organization .permission .provider [.«加官网备案账号持有证明权属证书公告等»]
      { required := [.«仿冒信息投诉», .«仅靠身份难以识别»] }] (sources := [2370])

-- 位置 · 人格权投诉时，用户应按第三条第三款定位
def paragraph_2857 : Clause :=
  clause 2857 "4.3" "dda048b2a5cae7b8" [
    express .user .duty .provider [.«按第三条第三款定位»] { required := [.«人格权投诉»] },
    express .user .duty .provider [.«提供直播间链接时间点截图或录屏»]
      { required := [.«涉直播侵权»] }] (sources := [1528])

-- 保证 · 发起侵权投诉时，用户应保证陈述材料真实有效合法并承担赔偿平台处理所致全部损失
def paragraph_2941 : Clause :=
  clause 2941 "@2941" "6aa23845124e6c92" [
    express .user .duty .provider [.«保证陈述材料真实有效合法并承担赔偿平台处理所致全部损失»] { required := [.«发起侵权投诉»] }]

-- 限制 · 经研判，明知应知无侵权或明显无依据或明确驳回后无实质补充反复投诉或反复批量或错误率高或链接业务不符或有理由认为其他不合理滥用时，平台有权依实际合理调整处理方式
def paragraph_3033 : Clause :=
  clause 3033 "@3033" "24f2343c055fd1d0" [
    express .provider .power .user [.«依实际合理调整处理方式»]
      { required := [.«经研判»],
        alternatives := [.«明知应知无侵权或明显无依据», .«明确驳回后无实质补充反复投诉», .«反复批量或错误率高或链接业务不符», .«有理由认为其他不合理滥用»] }]

-- 无据 · 经研判且明知应知无侵权或明显无依据时，用户对应的效果为属可调整情形
def paragraph_3092 : Clause :=
  clause 3092 "1)@3092" "9ca90948ebb01c99" [
    express .user .effect .provider [.«属可调整情形»]
      { required := [.«经研判», .«明知应知无侵权或明显无依据»] }] (sources := [3033])

-- 补充 · 经研判且明确驳回后无实质补充反复投诉时，用户对应的效果为属可调整情形
def paragraph_3126 : Clause :=
  clause 3126 "2)@3126" "e44e8d39c5c78ba1" [
    express .user .effect .provider [.«属可调整情形»]
      { required := [.«经研判», .«明确驳回后无实质补充反复投诉»] }] (sources := [3033])

-- 错误 · 经研判，多次或大批重复或投诉错误率高或非平台收录展示或非本投诉业务正确链接时，用户对应的效果为属可调整情形
def paragraph_3185 : Clause :=
  clause 3185 "3)@3185" "11358de27f0d711b" [
    express .user .effect .provider [.«属可调整情形»]
      { required := [.«经研判»],
        alternatives := [.«多次或大批重复», .«投诉错误率高», .«非平台收录展示», .«非本投诉业务正确链接»] }] (sources := [3033])

-- 滥用 · 经研判且有理由认为其他不合理滥用时，用户对应的效果为属可调整情形
def paragraph_3243 : Clause :=
  clause 3243 "4)@3243" "1f5f0f0c3cb9609d" [
    express .user .effect .provider [.«属可调整情形»] { required := [.«经研判», .«有理由认为其他不合理滥用»] },
    express .provider .possibility .user [.«记入异常名单调整顺序等»] { required := [.«发现上述情形»] },
    express .user .possibility .provider [.«审核不通过或延长»]
      { required := [.«已采取特殊机制或限制»] }] (sources := [3033])

-- 处置 · 收到符合指引的投诉通知时，平台应尽快依法删除断链等必要处理
def paragraph_3357 : Clause :=
  clause 3357 "1@3357" "b7c0c1bb9e358e3e" [
    express .provider .duty .user [.«尽快依法删除断链等必要处理»] { required := [.«收到符合指引的投诉通知»] },
    express .provider .effect .user [.«周期依内容或复杂程度»],
    express .user .permission .provider [.«登侵权平台管理进度结果», .«经我的设置客服咨询反馈问题意见»]]

-- 补正 · 收到不合格通知，排除已补正时，平台有权暂不处理
def paragraph_3539 : Clause :=
  clause 3539 "2@3539" "580ab95700305b26" [
    express .provider .power .user [.«暂不处理»] { required := [.«收到不合格通知»], excluded := [.«已补正»] }]

-- 直接 · 有理由确信明显侵权时，平台有权不预告直接处理内容
def paragraph_3574 : Clause :=
  clause 3574 "3" "871728f0a05e8390" [
    express .provider .power .otherUser [.«不预告直接处理内容»] { required := [.«有理由确信明显侵权»] },
    express .provider .power .otherUser [.«随时停服含取消资格»] { required := [.«有证据证明反复侵权»] },
    express .otherUser .effect .provider [.«视为同意上述措施»] { required := [.«在夸克发布内容»] },
    express .provider .disclaimer .otherUser [.«上述措施的违约及其他责任»] { required := [.«采取上述措施»] }]

-- 转送 · 处理投诉中时，平台可依法转送投诉通知
def paragraph_3733 : Clause :=
  clause 3733 "4" "df6fb0f2de1b87b5" [
    express .provider .permission .otherUser [.«依法转送投诉通知»] { required := [.«处理投诉中»] },
    express .provider .duty .user [.«转送反通知»] { required := [.«网络用户依法提交反通知»] },
    express .user .duty .provider [.«经行政或司法程序直接解决»] { required := [.«反通知有异议»] },
    express .user .permission .provider [.«经行政或司法程序直接解决»] { required := [.«反通知有异议»] }]

-- 反通 · 认为被处置内容未侵权时，其他用户可经指定邮箱申诉恢复链接或账号
def paragraph_3840 : Clause :=
  clause 3840 "5" "c37eb13a24b80f2f" [
    express .otherUser .permission .provider [.«经指定邮箱申诉恢复链接或账号»] { required := [.«认为被处置内容未侵权»] },
    express .otherUser .duty .provider [.«依格式命名说明事由并附证明»] { required := [.«邮件反通知»] },
    express .provider .duty .otherUser [.«依法及时处理»] { required := [.«收到申诉»] }]

-- 原件 · 发起投诉时，用户应提交签章或签名通知及证明扫描件
def paragraph_4017 : Clause :=
  clause 4017 "1@4017" "8d10ca19e1891f3a" [
    express .user .duty .provider [.«提交签章或签名通知及证明扫描件»] { required := [.«发起投诉»] },
    express .provider .power .user [.«要求原件»] { required := [.«认为核实真实性有效性必要»] },
    express .user .duty .provider [.«配合提供原件»]
      { required := [.«要求原件»],
        excluded := [.«确有合理理由不能提供原件»] }]

-- 复印 · 确有合理理由不能提供原件时，用户应提交签章或签名复印件
def paragraph_4103 : Clause :=
  clause 4103 "2@4103" "9cf15bf67b05cad3" [
    express .user .duty .provider [.«提交签章或签名复印件»]
      { required := [.«确有合理理由不能提供原件»] }] (sources := [4017])

-- 境外 · 证明在外国或港澳台形成时，用户应依法在当地办认证公证等证明程序
def paragraph_4152 : Clause :=
  clause 4152 "3@4152" "2a6e1c090d05ea93" [
    express .user .duty .provider [.«依法在当地办认证公证等证明程序»] { required := [.«证明在外国或港澳台形成»] }]

-- 已立案 · 已对被诉人提起行政或司法程序时，用户应一并提交通知书受理证明和已提交证据
def paragraph_4208 : Clause :=
  clause 4208 "4@4208" "221b4436c6f83a5a" [
    express .user .duty .provider [.«一并提交通知书受理证明和已提交证据»] { required := [.«已对被诉人提起行政或司法程序»] }]

-- 生效 · 双方对应的效果为公布日起生效
def paragraph_4281 : Clause :=
  clause 4281 "5@4281" "1c0517ad9ddb8fd2" [
    express .parties .effect .provider [.«公布日起生效»],
    express .provider .power .user [.«修改更新指引»]]

def agreement : Agreement where
  version := "alibaba-quark-infringement-cn-ee89c6c5b78bc5c0"
  operator := "夸克（指引未另列公司全称）"
  clauses := [
    paragraph_31, paragraph_240, paragraph_354, paragraph_377,
    paragraph_415, paragraph_476, paragraph_540, paragraph_617,
    paragraph_735, paragraph_804, paragraph_850, paragraph_896,
    paragraph_919, paragraph_976, paragraph_1014, paragraph_1054,
    paragraph_1095, paragraph_1175, paragraph_1237, paragraph_1349,
    paragraph_1468, paragraph_1528, paragraph_1589, paragraph_1646,
    paragraph_1786, paragraph_1826, paragraph_1877, paragraph_1917,
    paragraph_1974, paragraph_2013, paragraph_2052, paragraph_2097,
    paragraph_2171, paragraph_2219, paragraph_2273, paragraph_2303,
    paragraph_2333, paragraph_2370, paragraph_2409, paragraph_2517,
    paragraph_2648, paragraph_2721, paragraph_2857, paragraph_2941,
    paragraph_3033, paragraph_3092, paragraph_3126, paragraph_3185,
    paragraph_3243, paragraph_3357, paragraph_3539, paragraph_3574,
    paragraph_3733, paragraph_3840, paragraph_4017, paragraph_4103,
    paragraph_4152, paragraph_4208, paragraph_4281]

end Lean4Terms.Corporations.Alibaba.Quark.CN.Infringement.Observed20261220Hee89c6c5
