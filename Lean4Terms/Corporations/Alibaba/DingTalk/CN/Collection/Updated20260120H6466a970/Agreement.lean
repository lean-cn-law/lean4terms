import Lean4Terms.Domains.Terms.Agreement

namespace Lean4Terms.Corporations.Alibaba.DingTalk.CN.Collection.Updated20260120H6466a970

open Lean4Terms.Agreements

-- 清单 · 双方对应的效果为按不同目的补充说明可能收集的个人信息类型
def paragraph_36 : Clause :=
  clause 36 "@36" "2f4a258f118100ff" [
    express .parties .effect .provider [.«按不同目的补充说明可能收集的个人信息类型»]] (needs := ["钉钉基本功能隐私权政策@ADPZ"])

-- 中文 · 语言版本不一致时，平台适用顺序为简体中文版本优先
def paragraph_141 : Clause :=
  clause 141 "@141" "dd956e7162c6fc1d" [
    express .provider .priority .user [.«简体中文版本优先»]
      { required := [.«语言版本不一致»] }
      (takesPriority := ["本清单语言条款"])]
    (needs := ["本清单语言条款"])

-- 表头 · 使用场景
def paragraph_180 : Clause :=
  clause 180 "@180" "5089d3a0bc0467ee" [] (reason := "使用场景")

-- 表头 · 信息类别
def paragraph_185 : Clause :=
  clause 185 "@185" "588456c1056323bd" [] (reason := "信息类别")

-- 表头 · 用途
def paragraph_192 : Clause :=
  clause 192 "@192" "1878a5655ff1aa9e" [] (reason := "用途")

-- 登录 · 双方对应的效果为涵盖注册登录
def paragraph_197 : Clause :=
  clause 197 "@197" "4e1b735c9cb97f1f" [
    express .parties .effect .provider [.«涵盖注册登录»]] (sources := [180])

-- 识别 · 注册或登录时，平台可能收手机号验证码密码
def paragraph_203 : Clause :=
  clause 203 "@203" "2e1a2131d90d9eef" [
    express .provider .possibility .user [.«收手机号验证码密码»]
      { required := [.«注册或登录»] }] (sources := [185, 197])

-- 目的 · 双方对应的效果为用于注册创建账号密码
def paragraph_214 : Clause :=
  clause 214 "@214" "882c11d134cf8281" [
    express .parties .effect .provider [.«用于注册创建账号密码»]] (sources := [192, 203])

-- 资料 · 双方对应的效果为涵盖账号维护
def paragraph_226 : Clause :=
  clause 226 "@226" "92ce60041da0b519" [
    express .parties .effect .provider [.«涵盖账号维护»]] (sources := [180])

-- 用户 · 维护账号信息时，平台可能收头像昵称性别生日地区企业邮箱工作及教育经历MBTI
def paragraph_233 : Clause :=
  clause 233 "@233" "addf9298a2ebcadc" [
    express .provider .possibility .user [.«收头像昵称性别生日地区企业邮箱工作及教育经历MBTI»]
      { required := [.«维护账号信息»] }] (sources := [185, 226])

-- 用途 · 双方对应的效果为完善账号
def paragraph_268 : Clause :=
  clause 268 "@268" "44ce6b73541c2d73" [
    express .parties .effect .provider [.«完善账号»]] (sources := [192, 233])

-- 三方 · 双方对应的效果为涵盖第三方登录
def paragraph_277 : Clause :=
  clause 277 "@277" "f95369f2bde1f04e" [
    express .parties .effect .provider [.«涵盖第三方登录»]] (sources := [180])

-- 账号 · 第三方账号登录时，平台可能收第三方账号信息
def paragraph_285 : Clause :=
  clause 285 "@285" "63ad0cc82013f825" [
    express .provider .possibility .user [.«收第三方账号信息»]
      { required := [.«第三方账号登录»] }] (sources := [185, 277])

-- 目的 · 双方对应的效果为用于授权登录
def paragraph_293 : Clause :=
  clause 293 "@293" "ac5110d84b7fd3a8" [
    express .parties .effect .provider [.«用于授权登录»]] (sources := [192, 285])

-- 认证 · 双方对应的效果为涵盖身份认证
def paragraph_307 : Clause :=
  clause 307 "@307" "63a6f2edb1b4b39b" [
    express .parties .effect .provider [.«涵盖身份认证»]] (sources := [180])

-- 证明 · 身份认证时，平台可能收真名身份证号人脸识别信息和电话
def paragraph_312 : Clause :=
  clause 312 "@312" "5feb3585031f1f44" [
    express .provider .possibility .user [.«收真名身份证号人脸识别信息和电话»]
      { required := [.«身份认证»] }] (sources := [185, 307])

-- 用途 · 双方对应的效果为用于特定场景认证
def paragraph_334 : Clause :=
  clause 334 "@334" "78db1d173d15ab6c" [
    express .parties .effect .provider [.«用于特定场景认证»]] (sources := [192, 312])

-- 通信 · 双方对应的效果为涵盖即时通信
def paragraph_350 : Clause :=
  clause 350 "@350" "ecbdbe33e072812f" [
    express .parties .effect .provider [.«涵盖即时通信»]] (sources := [180])

-- 状态 · 即时通信时，平台可能收聊天信息语音通话状态及位置
def paragraph_355 : Clause :=
  clause 355 "@355" "db058acb6d2327a9" [
    express .provider .possibility .user [.«收聊天信息语音通话状态及位置»] { required := [.«即时通信»] },
    express .parties .effect .provider [.«所列语音通话状态不含通话内容»]] (sources := [185, 350])

-- 用途 · 双方对应的效果为用于在线沟通音视频通话发送共享位置
def paragraph_381 : Clause :=
  clause 381 "@381" "2fb29d2b2e8dead8" [
    express .parties .effect .provider [.«用于在线沟通音视频通话发送共享位置»]] (sources := [192, 355])

-- 音视频 · 双方对应的效果为涵盖音视频通信
def paragraph_404 : Clause :=
  clause 404 "@404" "25d8f1e1a7d7e413" [
    express .parties .effect .provider [.«涵盖音视频通信»]] (sources := [180])

-- 网络 · 音视频通信时，平台可能收无线网络名强度与传感信息
def paragraph_410 : Clause :=
  clause 410 "@410" "2fbe1d5080bbe13f" [
    express .provider .possibility .user [.«收无线网络名强度与传感信息»]
      { required := [.«音视频通信»] }] (sources := [185, 404])

-- 用途 · 双方对应的效果为用于优化网络自动息屏及旋转
def paragraph_439 : Clause :=
  clause 439 "@439" "50da205f233b5cc6" [
    express .parties .effect .provider [.«用于优化网络自动息屏及旋转»]] (sources := [192, 410])

-- 添加 · 双方对应的效果为涵盖添加好友
def paragraph_460 : Clause :=
  clause 460 "@460" "ef791b90d2d1077f" [
    express .parties .effect .provider [.«涵盖添加好友»]] (sources := [180])

-- 联系 · 添加好友时，平台可能收通讯录电子名片及位置
def paragraph_465 : Clause :=
  clause 465 "@465" "fdeb019fdabc9f06" [
    express .provider .possibility .user [.«收通讯录电子名片及位置»]
      { required := [.«添加好友»] }] (sources := [185, 460])

-- 用途 · 双方对应的效果为用于通讯录名片面对面加好友
def paragraph_481 : Clause :=
  clause 481 "@481" "6ffebec316ce4174" [
    express .parties .effect .provider [.«用于通讯录名片面对面加好友»]] (sources := [192, 465])

-- 办公 · 双方对应的效果为涵盖在线文档
def paragraph_504 : Clause :=
  clause 504 "@504" "30862cd8b88db4b8" [
    express .parties .effect .provider [.«涵盖在线文档»]] (sources := [180])

-- 修订 · 在线文档办公时，平台可能收头像昵称文档修改痕迹
def paragraph_511 : Clause :=
  clause 511 "@511" "aa253c300e0c7502" [
    express .provider .possibility .user [.«收头像昵称文档修改痕迹»]
      { required := [.«在线文档办公»] }] (sources := [185, 504])

-- 编辑 · 双方对应的效果为用于文档编辑
def paragraph_524 : Clause :=
  clause 524 "@524" "88f5e85d253fa4c3" [
    express .parties .effect .provider [.«用于文档编辑»]] (sources := [192, 511])

-- 日程 · 双方对应的效果为涵盖日程管理
def paragraph_533 : Clause :=
  clause 533 "@533" "29e58c1025e49bbf" [
    express .parties .effect .provider [.«涵盖日程管理»]] (sources := [180])

-- 会议 · 管理日程时，平台可能收日历日程会议时间参与人位置
def paragraph_538 : Clause :=
  clause 538 "@538" "3f8baacf149e06de" [
    express .provider .possibility .user [.«收日历日程会议时间参与人位置»]
      { required := [.«管理日程»] }] (sources := [185, 533])

-- 创建 · 双方对应的效果为用于创建日程及添加地点
def paragraph_557 : Clause :=
  clause 557 "@557" "4edb13b916333377" [
    express .parties .effect .provider [.«用于创建日程及添加地点»]] (sources := [192, 538])

-- 发布 · 双方对应的效果为涵盖内容评论发布
def paragraph_571 : Clause :=
  clause 571 "@571" "1bc00b34da7fe7fe" [
    express .parties .effect .provider [.«涵盖内容评论发布»]] (sources := [180])

-- 信息 · 发布内容或评论时，平台可能收头像昵称内容网络日志
def paragraph_579 : Clause :=
  clause 579 "@579" "c6916cc37a5fbc96" [
    express .provider .possibility .user [.«收头像昵称内容网络日志»]
      { required := [.«发布内容或评论»] }] (sources := [185, 571])

-- 用途 · 双方对应的效果为用于发布评论点赞推荐
def paragraph_593 : Clause :=
  clause 593 "@593" "cbfc9bcbc3aeecb4" [
    express .parties .effect .provider [.«用于发布评论点赞推荐»]] (sources := [192, 579])

-- 广告 · 双方对应的效果为涵盖广告展示
def paragraph_611 : Clause :=
  clause 611 "@611" "48e0a07cffedddda" [
    express .parties .effect .provider [.«涵盖广告展示»]] (sources := [180])

-- 感应 · 广告展示时，平台可能收陀螺仪信息
def paragraph_618 : Clause :=
  clause 618 "@618" "66c4a9e41662fa5f" [
    express .provider .possibility .user [.«收陀螺仪信息»]
      { required := [.«广告展示»] }] (sources := [185, 611])

-- 目的 · 双方对应的效果为判断设备状态
def paragraph_627 : Clause :=
  clause 627 "@627" "2788497d6a598a0c" [
    express .parties .effect .provider [.«判断设备状态»]] (sources := [192, 618])

-- 搜索 · 双方对应的效果为涵盖搜索
def paragraph_634 : Clause :=
  clause 634 "@634" "ecfbffc6fb77fda6" [
    express .parties .effect .provider [.«涵盖搜索»]] (sources := [180])

-- 记录 · 搜索时，平台可能收关键词搜索日志互动记录
def paragraph_637 : Clause :=
  clause 637 "@637" "cf00cdae31ca5889" [
    express .provider .possibility .user [.«收关键词搜索日志互动记录»]
      { required := [.«搜索»] }] (sources := [185, 634])

-- 匹配 · 双方对应的效果为预测匹配用户搜索需求
def paragraph_657 : Clause :=
  clause 657 "@657" "9a78c2e8e2af85d1" [
    express .parties .effect .provider [.«预测匹配用户搜索需求»]] (sources := [192, 637])

-- 跳转 · 双方对应的效果为涵盖主动跳转第三方
def paragraph_675 : Clause :=
  clause 675 "@675" "02f89a9d70f3128e" [
    express .parties .effect .provider [.«涵盖主动跳转第三方»]] (sources := [180])

-- 应用 · 主动跳转第三方应用时，平台可能收目标应用安装信息
def paragraph_688 : Clause :=
  clause 688 "@688" "f4727d87e9728879" [
    express .provider .possibility .user [.«收目标应用安装信息»]
      { required := [.«主动跳转第三方应用»] }] (sources := [185, 675])

-- 检查 · 双方对应的效果为判断是否安装该应用
def paragraph_703 : Clause :=
  clause 703 "@703" "4bb9bada63168e44" [
    express .parties .effect .provider [.«判断是否安装该应用»]] (sources := [192, 688])

-- 收藏 · 双方对应的效果为涵盖收藏关注分享
def paragraph_718 : Clause :=
  clause 718 "@718" "cf5db5d89a0bf265" [
    express .parties .effect .provider [.«涵盖收藏关注分享»]] (sources := [180])

-- 历史 · 收藏或关注或分享时，平台可能收含收藏关注关系分享历史的服务日志
def paragraph_727 : Clause :=
  clause 727 "@727" "e708ae181729ed5b" [
    express .provider .possibility .user [.«收含收藏关注关系分享历史的服务日志»]
      { alternatives := [.«收藏», .«关注», .«分享»] }] (sources := [185, 718])

-- 目的 · 双方对应的效果为用于完成收藏关注分享
def paragraph_747 : Clause :=
  clause 747 "@747" "c8035e15cc512f1f" [
    express .parties .effect .provider [.«用于完成收藏关注分享»]] (sources := [192, 727])

-- 浏览 · 双方对应的效果为涵盖网页信息浏览
def paragraph_760 : Clause :=
  clause 760 "@760" "c13326e735ee5b57" [
    express .parties .effect .provider [.«涵盖网页信息浏览»]] (sources := [180])

-- 日志 · 浏览网页或信息时，平台可能收应用设备网络关注推荐评论分享点赞等日志基本信息及组织行业角色
def paragraph_768 : Clause :=
  clause 768 "@768" "50fe8204e41e00da" [
    express .provider .possibility .user [.«收应用设备网络关注推荐评论分享点赞等日志基本信息及组织行业角色»]
      { required := [.«浏览网页或信息»] }] (sources := [185, 760])

-- 展示 · 双方对应的效果为展示契合需要的内容服务
def paragraph_834 : Clause :=
  clause 834 "@834" "5b1d43895743aeac" [
    express .parties .effect .provider [.«展示契合需要的内容服务»]] (sources := [192, 768])

-- 运动 · 双方对应的效果为涵盖运动计步
def paragraph_853 : Clause :=
  clause 853 "@853" "3ef999ffa3aaecdf" [
    express .parties .effect .provider [.«涵盖运动计步»]] (sources := [180])

-- 步数 · 运动计步时，平台可能收运动健康权限和计步器传感信息
def paragraph_858 : Clause :=
  clause 858 "@858" "56addcfcb0e8f201" [
    express .provider .possibility .user [.«收运动健康权限和计步器传感信息»]
      { required := [.«运动计步»] }] (sources := [185, 853])

-- 统计 · 双方对应的效果为统计步数等运动信息
def paragraph_876 : Clause :=
  clause 876 "@876" "8e6412a77ff3a8ad" [
    express .parties .effect .provider [.«统计步数等运动信息»]] (sources := [192, 858])

-- 投诉 · 双方对应的效果为涵盖客服与投诉
def paragraph_890 : Clause :=
  clause 890 "@890" "480b63eeb29df2e0" [
    express .parties .effect .provider [.«涵盖客服与投诉»]] (sources := [180])

-- 沟通 · 客服沟通或投诉处理时，平台可能收账号工单内容联系方式沟通记录
def paragraph_900 : Clause :=
  clause 900 "@900" "43c4d886c7b016d1" [
    express .provider .possibility .user [.«收账号工单内容联系方式沟通记录»]
      { alternatives := [.«客服沟通», .«投诉处理»] }] (sources := [185, 890])

-- 用途 · 双方对应的效果为用于客服服务
def paragraph_927 : Clause :=
  clause 927 "@927" "6cb0d9639a036c49" [
    express .parties .effect .provider [.«用于客服服务»]] (sources := [192, 900])

-- 安全 · 双方对应的效果为涵盖安全保障
def paragraph_936 : Clause :=
  clause 936 "@936" "08eb5ecf90b8ea10" [
    express .parties .effect .provider [.«涵盖安全保障»]] (sources := [180])

-- 资料 · 提供安全保障时，平台可能收设备服务日志账号交易信息
def paragraph_943 : Clause :=
  clause 943 "@943" "d325973dcd80e66c" [
    express .provider .possibility .user [.«收设备服务日志账号交易信息»]
      { required := [.«提供安全保障»] }] (sources := [185, 936])

-- 防范 · 双方对应的效果为用于防范钓鱼诈骗漏洞病毒网络攻击入侵
def paragraph_965 : Clause :=
  clause 965 "@965" "aa4c96b669160caf" [
    express .parties .effect .provider [.«用于防范钓鱼诈骗漏洞病毒网络攻击入侵»]] (sources := [192, 943])

def agreement : Agreement where
  version := "alibaba-dingtalk-collection-cn-6466a9704d035a91"
  operator := "钉钉（与所引基本功能隐私权政策对照）"
  clauses := [
    paragraph_36, paragraph_141, paragraph_180, paragraph_185,
    paragraph_192, paragraph_197, paragraph_203, paragraph_214,
    paragraph_226, paragraph_233, paragraph_268, paragraph_277,
    paragraph_285, paragraph_293, paragraph_307, paragraph_312,
    paragraph_334, paragraph_350, paragraph_355, paragraph_381,
    paragraph_404, paragraph_410, paragraph_439, paragraph_460,
    paragraph_465, paragraph_481, paragraph_504, paragraph_511,
    paragraph_524, paragraph_533, paragraph_538, paragraph_557,
    paragraph_571, paragraph_579, paragraph_593, paragraph_611,
    paragraph_618, paragraph_627, paragraph_634, paragraph_637,
    paragraph_657, paragraph_675, paragraph_688, paragraph_703,
    paragraph_718, paragraph_727, paragraph_747, paragraph_760,
    paragraph_768, paragraph_834, paragraph_853, paragraph_858,
    paragraph_876, paragraph_890, paragraph_900, paragraph_927,
    paragraph_936, paragraph_943, paragraph_965]

end Lean4Terms.Corporations.Alibaba.DingTalk.CN.Collection.Updated20260120H6466a970
