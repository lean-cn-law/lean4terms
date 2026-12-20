import Lean4Terms.Domains.Terms.Agreement

namespace Lean4Terms.Corporations.Alibaba.DingTalk.US.Cookie.Observed20261220Hdce4e6f3

open Lean4Terms.Agreements

-- 目的 · 解释网站识别技术、用途和控制权
def paragraph_77 : Clause :=
  clause 77 "@77" "f0b93223ca74867c" [] (reason := "解释网站识别技术、用途和控制权")

-- 分类 · 以下按功能列名称、提供方、目的及留存期
def paragraph_332 : Clause :=
  clause 332 "@332" "a1f655769f893c66" [] (reason := "以下按功能列名称、提供方、目的及留存期")

-- 必需 · 双方对应的效果为严格必要标识在平台系统中不可关闭
def paragraph_519 : Clause :=
  clause 519 "@519" "7e1156a14edf580a" [
    express .parties .effect .provider [.«严格必要标识在平台系统中不可关闭»]]

-- 名称 · 必要与安全类表头
def paragraph_733 : Clause :=
  clause 733 "@733" "feb59c1e6ea033a3" [] (reason := "必要与安全类表头")

-- 提供 · 必要与安全类提供方
def paragraph_745 : Clause :=
  clause 745 "@745" "39d0d9de7248d0b4" [] (reason := "必要与安全类提供方")

-- 用途 · 必要与安全类处理目的
def paragraph_754 : Clause :=
  clause 754 "@754" "56bebc4dd654740d" [] (reason := "必要与安全类处理目的")

-- 期限 · 必要与安全类留存期
def paragraph_762 : Clause :=
  clause 762 "@762" "cd4aa7d9ccbde848" [] (reason := "必要与安全类留存期")

-- 会话 · 登录会话标识
def paragraph_779 : Clause :=
  clause 779 "@779" "ebca9764662b0a1b" [] (reason := "登录会话标识")

-- 归属 · 钉钉提供会话标识
def paragraph_786 : Clause :=
  clause 786 "@786" "f3619e9a3277a387" [] (reason := "钉钉提供会话标识")

-- 维持 · 使用ds_ssi时，平台对应的效果为维持会话连续性
def paragraph_795 : Clause :=
  clause 795 "@795" "060240274b665ea0" [
    express .provider .effect .user [.«维持会话连续性»]
      { required := [.«使用ds_ssi»] }] (sources := [779, 786])

-- 到期 · 使用ds_ssi时，平台对应的效果为关闭浏览器失效
def paragraph_883 : Clause :=
  clause 883 "@883" "31507223a44ac619" [
    express .provider .effect .user [.«关闭浏览器失效»]
      { required := [.«使用ds_ssi»] }] (sources := [779, 786])

-- 设备 · 设备风控标识之一
def paragraph_926 : Clause :=
  clause 926 "@926" "3d753155f7c6c46a" [] (reason := "设备风控标识之一")

-- 设备 · 设备风控标识之二
def paragraph_934 : Clause :=
  clause 934 "@934" "1eabce853566c6dd" [] (reason := "设备风控标识之二")

-- 归属 · 钉钉提供两项设备标识
def paragraph_943 : Clause :=
  clause 943 "@943" "f3619e9a3277a387" [] (reason := "钉钉提供两项设备标识")

-- 风控 · 使用Mdsdvid或使用mdsdvidt时，平台对应的效果为记录设备信息保障安全风控
def paragraph_952 : Clause :=
  clause 952 "@952" "6ed90bf31cb90da0" [
    express .provider .effect .user [.«记录设备信息保障安全风控»]
      { alternatives := [.«使用Mdsdvid», .«使用mdsdvidt»] }] (sources := [926, 934, 943])

-- 到期 · 使用Mdsdvid或使用mdsdvidt时，平台对应的效果为关闭浏览器失效
def paragraph_1019 : Clause :=
  clause 1019 "@1019" "31507223a44ac619" [
    express .provider .effect .user [.«关闭浏览器失效»]
      { alternatives := [.«使用Mdsdvid», .«使用mdsdvidt»] }] (sources := [926, 934, 943])

-- 追踪 · 请求跟踪标识
def paragraph_1062 : Clause :=
  clause 1062 "@1062" "903a493b342a1134" [] (reason := "请求跟踪标识")

-- 归属 · 钉钉提供跟踪标识
def paragraph_1069 : Clause :=
  clause 1069 "@1069" "f3619e9a3277a387" [] (reason := "钉钉提供跟踪标识")

-- 排障 · 使用ds_bti时，平台对应的效果为跟踪请求标识监控性能与排错
def paragraph_1078 : Clause :=
  clause 1078 "@1078" "3b0b949fb92ab87e" [
    express .provider .effect .user [.«跟踪请求标识监控性能与排错»]
      { required := [.«使用ds_bti»] }] (sources := [1062, 1069])

-- 到期 · 使用ds_bti时，平台对应的效果为关闭浏览器失效
def paragraph_1160 : Clause :=
  clause 1160 "@1160" "31507223a44ac619" [
    express .provider .effect .user [.«关闭浏览器失效»]
      { required := [.«使用ds_bti»] }] (sources := [1062, 1069])

-- 统计 · 使用分析性能类标识时，平台对应的效果为统计访问来源热度和访问路径
def paragraph_1238 : Clause :=
  clause 1238 "@1238" "b3e3856917759745" [
    express .provider .effect .user [.«统计访问来源热度和访问路径»] { required := [.«使用分析性能类标识»] }]

-- 名称 · 分析与性能类表头
def paragraph_1463 : Clause :=
  clause 1463 "@1463" "feb59c1e6ea033a3" [] (reason := "分析与性能类表头")

-- 提供 · 分析与性能类提供方
def paragraph_1475 : Clause :=
  clause 1475 "@1475" "39d0d9de7248d0b4" [] (reason := "分析与性能类提供方")

-- 用途 · 分析与性能类处理目的
def paragraph_1484 : Clause :=
  clause 1484 "@1484" "56bebc4dd654740d" [] (reason := "分析与性能类处理目的")

-- 期限 · 分析与性能类留存期
def paragraph_1492 : Clause :=
  clause 1492 "@1492" "cd4aa7d9ccbde848" [] (reason := "分析与性能类留存期")

-- 体验 · 性能标识
def paragraph_1509 : Clause :=
  clause 1509 "@1509" "b39243ed44775506" [] (reason := "性能标识")

-- 归属 · 钉钉提供性能标识
def paragraph_1518 : Clause :=
  clause 1518 "@1518" "f3619e9a3277a387" [] (reason := "钉钉提供性能标识")

-- 分析 · 使用arms_uid时，平台对应的效果为收集使用情况改进体验
def paragraph_1527 : Clause :=
  clause 1527 "@1527" "107ba82e97799877" [
    express .provider .effect .user [.«收集使用情况改进体验»]
      { required := [.«使用arms_uid»] }] (sources := [1509, 1518])

-- 到期 · 使用arms_uid时，平台对应的效果为关闭浏览器失效
def paragraph_1639 : Clause :=
  clause 1639 "@1639" "31507223a44ac619" [
    express .provider .effect .user [.«关闭浏览器失效»]
      { required := [.«使用arms_uid»] }] (sources := [1509, 1518])

-- 选择 · 用户可接受或拒绝标识、在浏览器拒绝全部或设置发送提醒
def paragraph_1702 : Clause :=
  clause 1702 "@1702" "754629a8c62a7f08" [
    express .user .permission .provider [.«接受或拒绝标识», .«在浏览器拒绝全部或设置发送提醒»]]

-- 谷歌 · 桌面浏览器设置指南
def paragraph_1930 : Clause :=
  clause 1930 "@1930" "896a4125b905a076" [] (sources := [1702]) (reason := "桌面浏览器设置指南")

-- 微软 · 微软浏览器设置指南
def paragraph_1946 : Clause :=
  clause 1946 "@1946" "aca516abd0ea07ac" [] (sources := [1702]) (reason := "微软浏览器设置指南")

-- 火狐 · 火狐浏览器设置指南
def paragraph_1966 : Clause :=
  clause 1966 "@1966" "6bff90ac8d00ac22" [] (sources := [1702]) (reason := "火狐浏览器设置指南")

-- 苹果 · 苹果移动端指南
def paragraph_1984 : Clause :=
  clause 1984 "@1984" "f8cd988a41691beb" [] (sources := [1702]) (reason := "苹果移动端指南")

-- 欧朋 · 移动浏览器指南
def paragraph_2002 : Clause :=
  clause 2002 "@2002" "2e4f6a287355e3de" [] (sources := [1702]) (reason := "移动浏览器指南")

-- 影响 · 禁用必要Cookie时，用户可能网站部分功能异常
def paragraph_2017 : Clause :=
  clause 2017 "@2017" "580f58ae3d773eb6" [
    express .user .possibility .provider [.«网站部分功能异常»] { required := [.«禁用必要Cookie»] }]

-- 改动 · 平台可能因标识运营法律监管等需要随时更新
def paragraph_2169 : Clause :=
  clause 2169 "@2169" "a1ea540846ffc960" [
    express .provider .possibility .user [.«因标识运营法律监管等需要随时更新»],
    express .user .advice .provider [.«定期查阅»]]

-- 联系 · 对标识或相关技术有疑问时，用户被建议邮件联系隐私团队
def paragraph_2467 : Clause :=
  clause 2467 "@2467" "31069e1406689885" [
    express .user .advice .provider [.«邮件联系隐私团队»] { required := [.«对标识或相关技术有疑问»] }]

def agreement : Agreement where
  version := "alibaba-dingtalk-cookie-us-dce4e6f3995fd4e0"
  operator := "DingTalk 国际版，与英文隐私政策合读"
  clauses := [
    paragraph_77, paragraph_332, paragraph_519, paragraph_733,
    paragraph_745, paragraph_754, paragraph_762, paragraph_779,
    paragraph_786, paragraph_795, paragraph_883, paragraph_926,
    paragraph_934, paragraph_943, paragraph_952, paragraph_1019,
    paragraph_1062, paragraph_1069, paragraph_1078, paragraph_1160,
    paragraph_1238, paragraph_1463, paragraph_1475, paragraph_1484,
    paragraph_1492, paragraph_1509, paragraph_1518, paragraph_1527,
    paragraph_1639, paragraph_1702, paragraph_1930, paragraph_1946,
    paragraph_1966, paragraph_1984, paragraph_2002, paragraph_2017,
    paragraph_2169, paragraph_2467]

end Lean4Terms.Corporations.Alibaba.DingTalk.US.Cookie.Observed20261220Hdce4e6f3
