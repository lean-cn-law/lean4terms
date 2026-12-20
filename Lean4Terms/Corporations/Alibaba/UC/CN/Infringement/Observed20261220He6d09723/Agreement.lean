import Lean4Terms.Domains.Terms.Agreement

namespace Lean4Terms.Corporations.Alibaba.UC.CN.Infringement.Observed20261220He6d09723

open Lean4Terms.Agreements

-- 权利人 · 用户在此指投诉人，其他用户为被投诉人
def paragraph_16 : Clause :=
  clause 16 "@16" "812cf49209006b07" [
    express .user .permission .provider [.«书面投诉»] { required := [.«认为UC产品信息侵权»] },
    express .provider .duty .user [.«依法尽快处理»] { required := [.«收到投诉»] }]

-- 合格 · 用户应投诉前阅读并严格遵守规范
def paragraph_225 : Clause :=
  clause 225 "@225" "cda0dc09c7181505" [
    express .user .duty .provider [.«投诉前阅读并严格遵守规范»],
    express .user .effect .provider [.«无法通过审核»] { excluded := [.«符合投诉规范»] }]

-- 范围 · 平台对应的效果为受理两类十一种案由
def paragraph_339 : Clause :=
  clause 339 "@339" "52ab100af1e366cc" [
    express .provider .effect .user [.«受理两类十一种案由»]]

-- 知产 · 著作权商标专利等知识产权投诉时，平台对应的效果为属受理范围
def paragraph_362 : Clause :=
  clause 362 "1" "b002f427e6d64bf8" [
    express .provider .effect .user [.«属受理范围»]
      { required := [.«著作权商标专利等知识产权投诉»] }] (sources := [339])

-- 人格 · 名誉商誉姓名名称肖像隐私等人格权投诉时，平台对应的效果为属受理范围
def paragraph_400 : Clause :=
  clause 400 "2" "ac89f46ae8ee488a" [
    express .provider .effect .user [.«属受理范围»]
      { required := [.«名誉商誉姓名名称肖像隐私等人格权投诉»] }] (sources := [339])

-- 其他 · 违法违规但非本类侵权时，用户被建议通过其他公示路径举报
def paragraph_459 : Clause :=
  clause 459 "2@459" "cdb335ac857c65a1" [
    express .user .advice .provider [.«通过其他公示路径举报»] { required := [.«违法违规但非本类侵权»] }]

-- 在线 · 在线投诉时，用户应登录投诉平台按提示填写并提交证明
def paragraph_523 : Clause :=
  clause 523 "@523" "baa4c5292623ad86" [
    express .user .duty .provider [.«登录投诉平台按提示填写并提交证明»] { required := [.«在线投诉»] }]

-- 业务 · 头条内容或大鱼号账号或网盘或神马搜索时，平台对应的效果为投诉平台支持
def paragraph_599 : Clause :=
  clause 599 "@599" "05e6cf2a83e87235" [
    express .provider .effect .user [.«投诉平台支持»]
      { alternatives := [.«头条内容», .«大鱼号账号», .«网盘», .«神马搜索»] },
    express .user .duty .provider [.«经应用在线客服反馈»] { required := [.«其他业务投诉»] }]

-- 路径 · 头条内容或大鱼号账号或网盘或神马搜索时，用户被建议经平台投诉
def paragraph_720 : Clause :=
  clause 720 "@720" "5f1d2faded38cb84" [
    express .user .advice .provider [.«经平台投诉»]
      { alternatives := [.«头条内容», .«大鱼号账号», .«网盘», .«神马搜索»] },
    express .provider .effect .user [.«影响结果及反馈时长»]
      { required := [.«前述业务走其他渠道»] }] (sources := [599])

-- 纸本 · 用户可邮寄合格书面通知及证据到指定地点
def paragraph_786 : Clause :=
  clause 786 "@786" "843ba8387b6dbfd0" [
    express .user .permission .provider [.«邮寄合格书面通知及证据到指定地点»]]

-- 地址 · 北京朝阳科技园UC法务部
def paragraph_832 : Clause :=
  clause 832 "@832" "556e9a0c79f89b73" [] (sources := [786]) (reason := "北京朝阳科技园UC法务部")

-- 邮编 · 前述收件地邮编
def paragraph_876 : Clause :=
  clause 876 "@876" "16a5bd24a9c57a3c" [] (sources := [786]) (reason := "前述收件地邮编")

-- 必备 · 认为UC产品信息侵权时，用户可书面投诉
def paragraph_895 : Clause :=
  clause 895 "@895" "4b0e260e27b55b82" [
    express .user .permission .provider [.«书面投诉»] { required := [.«认为UC产品信息侵权»] },
    express .user .duty .provider [.«提供所列投诉要件»] { required := [.«书面投诉»] }]

-- 登录 · 书面投诉时，用户应以手机或邮箱注册登录投诉账号
def paragraph_952 : Clause :=
  clause 952 "@952" "12bab5b31af62ae4" [
    express .user .duty .provider [.«以手机或邮箱注册登录投诉账号»] { required := [.«书面投诉»] }] (sources := [895])

-- 认证 · 书面投诉时，用户应如实填写权利人身份并上传证明
def paragraph_990 : Clause :=
  clause 990 "@990" "f8c04ac75f430214" [
    express .user .duty .provider [.«如实填写权利人身份并上传证明»] { required := [.«书面投诉»] }] (sources := [895])

-- 个人 · 个人投诉时，用户应提供真名联系方式证件类型号码及有效扫描件
def paragraph_1030 : Clause :=
  clause 1030 "@1030" "35fbe44d8e75f15c" [
    express .user .duty .provider [.«提供真名联系方式证件类型号码及有效扫描件»]
      { required := [.«个人投诉»] }] (sources := [990])

-- 扫描 · 使用居民身份证时，用户应提供身份证双面扫描件
def paragraph_1071 : Clause :=
  clause 1071 "@1071" "9ba872fe81e5eda9" [
    express .user .duty .provider [.«提供身份证双面扫描件»] { required := [.«使用居民身份证»] },
    express .user .duty .provider [.«提供证件首页及个人页扫描»] { required := [.«使用其他证件»] }] (sources := [1030])

-- 组织 · 组织投诉时，组织应提供名称代码法人联系人联络资料及有效资质扫描件
def paragraph_1151 : Clause :=
  clause 1151 "@1151" "0d6ccc396a69f002" [
    express .organization .duty .provider [.«提供名称代码法人联系人联络资料及有效资质扫描件»]
      { required := [.«组织投诉»] }] (sources := [990])

-- 区域 · 境内组织投诉时，组织应提供有效执照登记等扫描件
def paragraph_1213 : Clause :=
  clause 1213 "@1213" "d06a0be8744189fc" [
    express .organization .duty .provider [.«提供有效执照登记等扫描件»] { required := [.«境内组织投诉»] },
    express .organization .duty .provider [.«提供有效存续扫描及中文译本»]
      { required := [.«境外公司投诉»] }] (sources := [1151])

-- 代理 · 代他人投诉时，用户应加交签章授权委托及代理人身份证明
def paragraph_1325 : Clause :=
  clause 1325 "@1325" "1da3e5b6904bcd0a" [
    express .user .duty .provider [.«加交签章授权委托及代理人身份证明»] { required := [.«代他人投诉»] },
    express .organization .duty .provider [.«提供授权委托书中文译本»]
      { required := [.«境外公司委托境内代理人»] }] (sources := [1030, 1071, 1151, 1213])

-- 类型 · 书面投诉时，用户应选涉嫌侵害的权利类型
def paragraph_1444 : Clause :=
  clause 1444 "3.1" "b298be82fcc711bb" [
    express .user .duty .provider [.«选涉嫌侵害的权利类型»] { required := [.«书面投诉»] }] (sources := [895])

-- 定位 · 书面投诉时，用户应提交完整标题精确链接位置账号等可定位信息
def paragraph_1504 : Clause :=
  clause 1504 "3.2" "bb1906f9b87ce615" [
    express .user .duty .provider [.«提交完整标题精确链接位置账号等可定位信息»]
      { required := [.«书面投诉»] }] (sources := [895])

-- 说明 · 书面投诉时，用户应简述被诉内容
def paragraph_1565 : Clause :=
  clause 1565 "3.3" "aba4e0b4ee0d0cfa" [
    express .user .duty .provider [.«简述被诉内容»] { required := [.«书面投诉»] }] (sources := [895])

-- 著作 · 著作权投诉时，用户应提交登记首发手稿时间戳等权属材料
def paragraph_1622 : Clause :=
  clause 1622 "4.1.1(1)" "ee17b690be81c2af" [
    express .user .duty .provider [.«提交登记首发手稿时间戳等权属材料»] { required := [.«著作权投诉»] },
    express .user .duty .provider [.«提交完整授权链»] { required := [.«著作权投诉», .«授权取得»] },
    express .user .duty .provider [.«提供网络首发链接或作品截图及账号后台注册截图»] { required := [.«著作权投诉», .«网络平台首发»] }]

-- 商标 · 商标投诉时，用户应提交商标证书等
def paragraph_1762 : Clause :=
  clause 1762 "4.1.1(2)" "b5702d5573770355" [
    express .user .duty .provider [.«提交商标证书等»] { required := [.«商标投诉»] },
    express .user .duty .provider [.«提交完整授权链»] { required := [.«商标投诉», .«授权取得»] }]

-- 专利 · 专利投诉时，用户应提交专利证书权利要求说明书等
def paragraph_1803 : Clause :=
  clause 1803 "4.1.1(3)" "9f73ad91c4a64463" [
    express .user .duty .provider [.«提交专利证书权利要求说明书等»] { required := [.«专利投诉»] },
    express .user .duty .provider [.«提交完整授权链»] { required := [.«专利投诉», .«授权取得»] }]

-- 其他 · 用户可提供其他知识产权权属材料
def paragraph_1855 : Clause :=
  clause 1855 "4.1.1(4)" "16721e0c5b5d5954" [
    express .user .permission .provider [.«提供其他知识产权权属材料»]]

-- 著作 · 著作权投诉时，用户应说明复制抄袭未经授权等并提供在先发布等事实证明
def paragraph_1895 : Clause :=
  clause 1895 "4.1.2(1)" "08dd64f80dd17a59" [
    express .user .duty .provider [.«说明复制抄袭未经授权等并提供在先发布等事实证明»] { required := [.«著作权投诉»] }]

-- 商标 · 商标投诉时，用户应说明擅用商标及未授权等事实
def paragraph_1952 : Clause :=
  clause 1952 "4.1.2(2)" "8fb5a9b4f46a8f2b" [
    express .user .duty .provider [.«说明擅用商标及未授权等事实»] { required := [.«商标投诉»] }]

-- 专利 · 专利投诉时，用户应说明擅用专利及未授权等事实
def paragraph_1991 : Clause :=
  clause 1991 "4.1.2(3)" "07e1771e64fafe6a" [
    express .user .duty .provider [.«说明擅用专利及未授权等事实»] { required := [.«专利投诉»] }]

-- 其他 · 用户可提交其他侵权事实证明
def paragraph_2030 : Clause :=
  clause 2030 "4.1.2(4)" "9b7405959045240e" [
    express .user .permission .provider [.«提交其他侵权事实证明»]]

-- 身份 · 人格权投诉时，用户应按第三条第二款提供权利人及代理人身份证明
def paragraph_2075 : Clause :=
  clause 2075 "@2075" "f4472887bf18d096" [
    express .user .duty .provider [.«按第三条第二款提供权利人及代理人身份证明»]
      { required := [.«人格权投诉»] }] (sources := [990, 1325])

-- 个人 · 下列为个人举证
def paragraph_2143 : Clause :=
  clause 2143 "4.2.2(1)" "0e5eae515b0f2d6b" [] (reason := "下列为个人举证")

-- 材料 · 个人权利被侵害时，用户可按分类提供证据
def paragraph_2149 : Clause :=
  clause 2149 "@2149" "a10b111b01fd9ef4" [
    express .user .permission .provider [.«按分类提供证据»]
      { required := [.«个人权利被侵害»] }] (sources := [2143])

-- 名誉 · 名誉权投诉时，用户可提交书面事实损害及反证
def paragraph_2197 : Clause :=
  clause 2197 "1)" "cb1a7105b3c529fc" [
    express .user .permission .provider [.«提交书面事实损害及反证»]
      { required := [.«名誉权投诉»] }] (sources := [2149])

-- 姓名 · 姓名权投诉时，用户可书面陈述姓名使用未获授权
def paragraph_2251 : Clause :=
  clause 2251 "2)" "14e7c654b051f03b" [
    express .user .permission .provider [.«书面陈述姓名使用未获授权»]
      { required := [.«姓名权投诉»] }] (sources := [2149])

-- 肖像 · 肖像权投诉时，用户可书面陈述肖像使用未获授权
def paragraph_2281 : Clause :=
  clause 2281 "3)" "347c7a09278f1467" [
    express .user .permission .provider [.«书面陈述肖像使用未获授权»]
      { required := [.«肖像权投诉»] }] (sources := [2149])

-- 隐私 · 隐私权投诉时，用户可书面说明侵害泄露隐私原因
def paragraph_2311 : Clause :=
  clause 2311 "4)" "b9857d521fb03b7d" [
    express .user .permission .provider [.«书面说明侵害泄露隐私原因»]
      { required := [.«隐私权投诉»] }] (sources := [2149])

-- 组织 · 下列为组织举证
def paragraph_2342 : Clause :=
  clause 2342 "4)(2)" "212ccbba323ae5bc" [] (reason := "下列为组织举证")

-- 材料 · 组织商誉名称等涉嫌被侵时，组织可按分类提供证据
def paragraph_2348 : Clause :=
  clause 2348 "4)@2348" "7eb13bcb55c05d0e" [
    express .organization .permission .provider [.«按分类提供证据»]
      { required := [.«组织商誉名称等涉嫌被侵»] }] (sources := [2342])

-- 误导 · 误导性信息时，组织可提交源稿撤稿函官方文书公示档案公告等
def paragraph_2387 : Clause :=
  clause 2387 "1)@2387" "0286ace70d787d4b" [
    express .organization .permission .provider [.«提交源稿撤稿函官方文书公示档案公告等»]
      { required := [.«误导性信息»] }] (sources := [2348])

-- 谣言 · 谣言信息时，组织可提交权威辟谣文书资质或标准合同等
def paragraph_2495 : Clause :=
  clause 2495 "2)@2495" "1a0f1dac5189a61b" [
    express .organization .permission .provider [.«提交权威辟谣文书资质或标准合同等»]
      { required := [.«谣言信息»] }] (sources := [2348])

-- 干扰 · 恶意干扰生产经营时，组织可提交机关文书行为信息自行收集的证据等
def paragraph_2626 : Clause :=
  clause 2626 "3)@2626" "41d2762219f30888" [
    express .organization .permission .provider [.«提交机关文书行为信息自行收集的证据等»]
      { required := [.«恶意干扰生产经营»] }] (sources := [2348])

-- 仿冒 · 仿冒信息时，组织对应的效果为原则仅需组织及代理人身份证明
def paragraph_2699 : Clause :=
  clause 2699 "4)@2699" "66d3a42e479d777b" [
    express .organization .effect .provider [.«原则仅需组织及代理人身份证明»] { required := [.«仿冒信息»] },
    express .organization .permission .provider [.«提供官网备案账号证明证书或公告等»]
      { required := [.«仿冒信息», .«身份材料难识别»] }] (sources := [1151, 1325, 2348])

-- 定位 · 书面投诉时，用户应提供足以定位信息
def paragraph_2835 : Clause :=
  clause 2835 "4.3" "dda048b2a5cae7b8" [
    express .user .duty .provider [.«提供足以定位信息»] { required := [.«书面投诉»] },
    express .user .duty .provider [.«提交直播链接时间点及截图或录屏»]
      { required := [.«直播侵权投诉»] }] (sources := [1444, 1504, 1565])

-- 保证 · 书面投诉时，用户应保证陈述及材料真实有效合法
def paragraph_2919 : Clause :=
  clause 2919 "@2919" "42458c3164b19276" [
    express .user .duty .provider [.«保证陈述及材料真实有效合法»] { required := [.«书面投诉»] },
    express .user .duty .provider [.«承担赔偿平台全部损失»] { required := [.«依投诉处理致平台损失»] }]

-- 调整 · 研判存在不当投诉情形时，平台有权依实际合理调整投诉处理方式
def paragraph_3011 : Clause :=
  clause 3011 "@3011" "0bc11ee29d0de1fc" [
    express .provider .power .user [.«依实际合理调整投诉处理方式»] { required := [.«研判存在不当投诉情形»] }]

-- 依据 · 明知应知不侵权或明显欠缺权利与事实依据时，用户对应的效果为属调整事由
def paragraph_3070 : Clause :=
  clause 3070 "1)@3070" "39abbde6f71ac421" [
    express .user .effect .provider [.«属调整事由»]
      { alternatives := [.«明知应知不侵权», .«明显欠缺权利与事实依据»] }] (sources := [3011])

-- 重复 · 已告知驳回且重复投诉，排除实质补充时，用户对应的效果为属调整事由
def paragraph_3104 : Clause :=
  clause 3104 "2)@3104" "e44e8d39c5c78ba1" [
    express .user .effect .provider [.«属调整事由»]
      { required := [.«已告知驳回», .«重复投诉»],
        excluded := [.«实质补充»] }] (sources := [3011])

-- 链接 · 多次或大量重复投诉或错误率高或非平台内容链接或业务链接错误时，用户对应的效果为属调整事由
def paragraph_3163 : Clause :=
  clause 3163 "3)@3163" "f92702b7a766a6da" [
    express .user .effect .provider [.«属调整事由»]
      { alternatives := [.«多次或大量重复投诉», .«错误率高», .«非平台内容链接», .«业务链接错误»] }] (sources := [3011])

-- 滥用 · 有理由认为其他不合理或滥用时，用户对应的效果为属调整事由
def paragraph_3221 : Clause :=
  clause 3221 "4)@3221" "1f5f0f0c3cb9609d" [
    express .user .effect .provider [.«属调整事由»] { required := [.«有理由认为其他不合理或滥用»] },
    express .provider .possibility .user [.«记入异常名单或调整顺序»] { required := [.«发现不当投诉情形»] },
    express .user .possibility .provider [.«无法通过或延长评估»]
      { required := [.«采取特殊机制或限制»] }] (sources := [3011])

-- 合格 · 收到合格侵权通知时，平台应尽快依法删除或断链等必要处理
def paragraph_3335 : Clause :=
  clause 3335 "1@3335" "11f4802823e9e529" [
    express .provider .duty .user [.«尽快依法删除或断链等必要处理»] { required := [.«收到合格侵权通知»] },
    express .provider .effect .user [.«周期依内容和复杂程度变化»],
    express .user .permission .provider [.«登录我的投诉管理进度结果», .«经应用在线客服反馈问题»]]

-- 补正 · 收到不合格投诉，排除已补正时，平台有权补正前暂不处理
def paragraph_3522 : Clause :=
  clause 3522 "2@3522" "11a87ee5a412ffd3" [
    express .provider .power .user [.«补正前暂不处理»] { required := [.«收到不合格投诉»], excluded := [.«已补正»] }]

-- 明显 · 有理由确信明显侵权时，平台有权不事前通知直接处理
def paragraph_3557 : Clause :=
  clause 3557 "3" "2b64b41049546dda" [
    express .provider .power .user [.«不事前通知直接处理»] { required := [.«有理由确信明显侵权»] },
    express .provider .power .user [.«随时停服含取消资格»] { required := [.«有证据反复侵权»] },
    express .otherUser .effect .provider [.«视为同意措施»] { required := [.«在UC发布内容»] },
    express .provider .disclaimer .otherUser [.«采取相应措施违约等责任»] { required := [.«采取前述措施»] }]

-- 反通知 · 处理投诉时，平台可依法转送投诉通知
def paragraph_3716 : Clause :=
  clause 3716 "4" "42418dcd546f9165" [
    express .provider .permission .otherUser [.«依法转送投诉通知»] { required := [.«处理投诉»] },
    express .provider .duty .user [.«转送反通知给权利人»] { required := [.«被投诉人依法提交反通知»] },
    express .user .duty .otherUser [.«通过行政司法程序直接处理争议»] { required := [.«权利人异议»] }]

-- 申诉 · 认为未侵权时，其他用户可经法务邮箱申请恢复链接或账号
def paragraph_3823 : Clause :=
  clause 3823 "5" "8d4ed4228564934d" [
    express .otherUser .permission .provider [.«经法务邮箱申请恢复链接或账号»] { required := [.«认为未侵权»] },
    express .otherUser .duty .provider [.«依格式说明理由附证明»] { required := [.«提交反通知申诉»] },
    express .provider .duty .otherUser [.«依法及时处理»] { required := [.«收到反通知申诉»] }]

-- 管理 · 用户可登录我的投诉管理进度结果、经法务邮箱反馈
def paragraph_3992 : Clause :=
  clause 3992 "@3992" "c125880f9758053e" [
    express .user .permission .provider [.«登录我的投诉管理进度结果», .«经法务邮箱反馈»]]

-- 原件 · 书面投诉时，用户应提交签章书面通知和证明扫描件
def paragraph_4078 : Clause :=
  clause 4078 "1@4078" "d5d56f524d5b4f38" [
    express .user .duty .provider [.«提交签章书面通知和证明扫描件»] { required := [.«书面投诉»] },
    express .provider .power .user [.«要求提供原件»] { required := [.«认为必要»] },
    express .user .duty .provider [.«配合提交原件»]
      { required := [.«被要求原件»],
        excluded := [.«确有合理理由不能提供»] }]

-- 复印 · 确有合理理由不能提供时，用户应提交签章复印件
def paragraph_4164 : Clause :=
  clause 4164 "2@4164" "9cf15bf67b05cad3" [
    express .user .duty .provider [.«提交签章复印件»] { required := [.«确有合理理由不能提供»] }] (sources := [4078])

-- 区域 · 外国或港澳台形成材料时，用户应依法在当地办理公证认证等证明程序
def paragraph_4213 : Clause :=
  clause 4213 "3@4213" "2a6e1c090d05ea93" [
    express .user .duty .provider [.«依法在当地办理公证认证等证明程序»] { required := [.«外国或港澳台形成材料»] }]

-- 程序 · 已对被诉人提起行政或司法程序时，用户应一并提交受理证明和已提交证据等
def paragraph_4269 : Clause :=
  clause 4269 "4@4269" "9b04f7a6a3dd9bf6" [
    express .user .duty .provider [.«一并提交受理证明和已提交证据等»] { required := [.«已对被诉人提起行政或司法程序»] }]

-- 生效 · 已公布时，平台对应的效果为公布即生效
def paragraph_4342 : Clause :=
  clause 4342 "5@4342" "11b2ae8d343f1209" [
    express .provider .effect .user [.«公布即生效»] { required := [.«已公布»] },
    express .provider .power .user [.«修改更新指引»]]

def agreement : Agreement where
  version := "alibaba-uc-infringement-cn-e6d09723e102c35e"
  operator := "UC侵权投诉平台"
  clauses := [
    paragraph_16, paragraph_225, paragraph_339, paragraph_362,
    paragraph_400, paragraph_459, paragraph_523, paragraph_599,
    paragraph_720, paragraph_786, paragraph_832, paragraph_876,
    paragraph_895, paragraph_952, paragraph_990, paragraph_1030,
    paragraph_1071, paragraph_1151, paragraph_1213, paragraph_1325,
    paragraph_1444, paragraph_1504, paragraph_1565, paragraph_1622,
    paragraph_1762, paragraph_1803, paragraph_1855, paragraph_1895,
    paragraph_1952, paragraph_1991, paragraph_2030, paragraph_2075,
    paragraph_2143, paragraph_2149, paragraph_2197, paragraph_2251,
    paragraph_2281, paragraph_2311, paragraph_2342, paragraph_2348,
    paragraph_2387, paragraph_2495, paragraph_2626, paragraph_2699,
    paragraph_2835, paragraph_2919, paragraph_3011, paragraph_3070,
    paragraph_3104, paragraph_3163, paragraph_3221, paragraph_3335,
    paragraph_3522, paragraph_3557, paragraph_3716, paragraph_3823,
    paragraph_3992, paragraph_4078, paragraph_4164, paragraph_4213,
    paragraph_4269, paragraph_4342]

end Lean4Terms.Corporations.Alibaba.UC.CN.Infringement.Observed20261220He6d09723
