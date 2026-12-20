import Lean4Terms.Domains.Terms.Agreement

namespace Lean4Terms.Corporations.Alibaba.Accio.US.Cookies.Effective20250127H32ac7a34

open Lean4Terms.Agreements

-- 范围 · 双方对应的效果为适用网站Cookies及类似技术
def paragraph_90 : Clause :=
  clause 90 "@90" "6ac5b9e85035580e" [
    express .parties .effect .provider [.«适用网站Cookies及类似技术»],
    express .user .advice .provider [.«未定义大写术语查隐私政策»]] (needs := ["Accio隐私政策@ADXP"])

-- 定义 · 双方对应的效果为Cookie为发给浏览器存设备少量数据按类别可记录活动维持运行展示广告或互动
def paragraph_490 : Clause :=
  clause 490 "@490" "c23ee467c8d5b423" [
    express .parties .effect .provider [.«Cookie为发给浏览器存设备少量数据按类别可记录活动维持运行展示广告或互动»]]

-- 设置 · 双方对应的效果为按设置方分第一和第三方
def paragraph_974 : Clause :=
  clause 974 "@974" "9bcf6e81f6c09fd0" [
    express .parties .effect .provider [.«按设置方分第一和第三方»],
    express .external .possibility .provider [.«可经第三方Cookie提供广告内容分析并在部分他站识别设备»]]

-- 时长 · 平台对应的效果为使用会话与持久两类
def paragraph_1477 : Clause :=
  clause 1477 "@1477" "d119391ec132608f" [
    express .provider .effect .user [.«使用会话与持久两类»],
    express .parties .effect .provider [.«会话随关浏览器或设备清除且用加密数据验证身份»],
    express .parties .effect .provider [.«持久在关闭后保留再访启动不存账号密码»]]

-- 必要 · 平台对应的效果为两类设置方均有技术安全等用途且第一方主要基础功能如登录识别
def paragraph_1967 : Clause :=
  clause 1967 "@1967" "e68c459d66c23429" [
    express .provider .effect .user [.«两类设置方均有技术安全等用途且第一方主要基础功能如登录识别»]]

-- 社交 · 平台对应的效果为使用社媒Cookie
def paragraph_2391 : Clause :=
  clause 2391 "@2391" "2e921c0e6e0d960d" [
    express .provider .effect .user [.«使用社媒Cookie»],
    express .user .permission .provider [.«借社媒注册分享»],
    express .parties .possibility .provider [.«可能涉及第三方Cookie且受社媒政策管辖»]
      { required := [.«社媒注册或分享»] }]
    (needs := ["社交网站各自政策"])

-- 广告 · 平台可能以两类Cookie分析访问按兴趣投放协助伙伴跟踪及记录活动进度
def paragraph_2786 : Clause :=
  clause 2786 "@2786" "3d5a4f00e469ebb2" [
    express .provider .possibility .user [.«以两类Cookie分析访问按兴趣投放协助伙伴跟踪及记录活动进度»]]

-- 表格 · 双方可能实际所用Cookie可能有变化
def paragraph_3190 : Clause :=
  clause 3190 "@3190" "56d2666422ea9ed1" [
    express .parties .possibility .provider [.«实际所用Cookie可能有变化»]]

-- 表头 · 按类别和作用分类
def paragraph_3408 : Clause :=
  clause 3408 "@3408" "8da8cf8da20936e9" [] (sources := [3190]) (reason := "按类别和作用分类")

-- 表头 · 各类别拒绝方式
def paragraph_3425 : Clause :=
  clause 3425 "@3425" "833660b05b5c37f2" [] (sources := [3190]) (reason := "各类别拒绝方式")

-- 必要 · 双方对应的效果为网站访问使用性能安全功能所必需
def paragraph_3439 : Clause :=
  clause 3439 "@3439" "1b3e2a227935fb44" [
    express .parties .effect .provider [.«网站访问使用性能安全功能所必需»]] (sources := [3408])

-- 拒绝 · 双方对应的效果为必要Cookie不能禁用
def paragraph_3653 : Clause :=
  clause 3653 "@3653" "63ae4335e145990b" [
    express .parties .effect .provider [.«必要Cookie不能禁用»],
    express .user .permission .provider [.«设置浏览器阻止或提醒»],
    express .user .effect .provider [.«部分网站功能失效»]
      { required := [.«浏览器拦截必要Cookie»] }] (sources := [3425, 3439])

-- 统计 · 平台对应的效果为统计用户交互改善优化网站及安全
def paragraph_3804 : Clause :=
  clause 3804 "@3804" "34a89f7d163898b0" [
    express .provider .effect .user [.«统计用户交互改善优化网站及安全»]] (sources := [3408])

-- 拒绝 · 用户被建议依控制节拒绝统计Cookie
def paragraph_4006 : Clause :=
  clause 4006 "@4006" "0a58c899bcb9d3a4" [
    express .user .advice .provider [.«依控制节拒绝统计Cookie»]] (sources := [3425, 3804])

-- 个性 · 平台对应的效果为据浏览推荐避免重复
def paragraph_4115 : Clause :=
  clause 4115 "@4115" "19b8d4ef0cb64a32" [
    express .provider .effect .user [.«据浏览推荐避免重复»],
    express .provider .possibility .user [.«选择兴趣广告»]] (sources := [3408])

-- 拒绝 · 用户被建议依控制节拒绝个性Cookie
def paragraph_4393 : Clause :=
  clause 4393 "@4393" "0a58c899bcb9d3a4" [
    express .user .advice .provider [.«依控制节拒绝个性Cookie»]] (sources := [3425, 4115])

-- 营销 · 平台对应的效果为提高营销针对性并评估打开率转化情况
def paragraph_4502 : Clause :=
  clause 4502 "@4502" "091758be9702147a" [
    express .provider .effect .user [.«提高营销针对性并评估打开率转化情况»]] (sources := [3408])

-- 拒绝 · 用户被建议依控制节拒绝营销Cookie
def paragraph_4730 : Clause :=
  clause 4730 "@4730" "0a58c899bcb9d3a4" [
    express .user .advice .provider [.«依控制节拒绝营销Cookie»]] (sources := [3425, 4502])

-- 清单 · 用户可经链接查完整清单
def paragraph_4839 : Clause :=
  clause 4839 "@4839" "31d3d09a63251d48" [
    express .user .permission .provider [.«经链接查完整清单»]] (needs := ["Cookie清单"])

-- 技术 · 以下说明网络信标等其他跟踪方式
def paragraph_4931 : Clause :=
  clause 4931 "@4931" "b7460d2805a8baeb" [] (reason := "以下说明网络信标等其他跟踪方式")

-- 信标 · 平台可能用信标标识访问或打开邮件分析跨页流量来源改进性能及评估营销
def paragraph_4989 : Clause :=
  clause 4989 "@4989" "4de5ed5cafe9d74c" [
    express .provider .possibility .user [.«用信标标识访问或打开邮件分析跨页流量来源改进性能及评估营销»],
    express .parties .possibility .provider [.«拒绝Cookie影响依赖Cookie技术»]] (sources := [4931])

-- 管理 · 用户可使用Cookie同意管理工具
def paragraph_5892 : Clause :=
  clause 5892 "@5892" "dc317a9b82d4826f" [
    express .user .permission .provider [.«使用Cookie同意管理工具»]]

-- 分设 · 用户可经浏览器或设备配置接受情况
def paragraph_6006 : Clause :=
  clause 6006 "@6006" "34e6fdb4949b5272" [
    express .user .permission .provider [.«经浏览器或设备配置接受情况»],
    express .user .advice .provider [.«查浏览器帮助»],
    express .parties .effect .provider [.«移动设备继续收集»]
      { required := [.«已调浏览器隐私»],
        excluded := [.«已调移动设备隐私»] },
    express .parties .effect .provider [.«浏览器继续收集»]
      { required := [.«已调移动设备隐私»],
        excluded := [.«已调浏览器隐私»] },
    express .user .possibility .provider [.«部分功能区域受限»] { required := [.«浏览器拒绝Cookie»] }]

-- 网络 · 双方对应的效果为多数广告网络提供退出定向广告方式
def paragraph_6678 : Clause :=
  clause 6678 "@6678" "8e3d0d906d40cbe3" [
    express .parties .effect .provider [.«多数广告网络提供退出定向广告方式»],
    express .user .advice .provider [.«可查看所列广告网站»]]

-- 限制 · 屏蔽Cookie时，用户可能无法登录或失去相关功能与偏好
def paragraph_6900 : Clause :=
  clause 6900 "@6900" "ef2e3ff56e614950" [
    express .user .possibility .provider [.«无法登录或失去相关功能与偏好»] { required := [.«屏蔽Cookie»] }]

-- 权利 · 用户可经隐私政策查询处理及行权方法
def paragraph_7232 : Clause :=
  clause 7232 "@7232" "2a5426f80ef624a2" [
    express .user .permission .provider [.«经隐私政策查询处理及行权方法»]] (needs := ["Accio隐私政策@ADXP"])

def agreement : Agreement where
  version := "alibaba-accio-cookies-us-32ac7a34a63a6b21"
  operator := "Accio（按关联隐私政策识别）"
  clauses := [
    paragraph_90, paragraph_490, paragraph_974, paragraph_1477,
    paragraph_1967, paragraph_2391, paragraph_2786, paragraph_3190,
    paragraph_3408, paragraph_3425, paragraph_3439, paragraph_3653,
    paragraph_3804, paragraph_4006, paragraph_4115, paragraph_4393,
    paragraph_4502, paragraph_4730, paragraph_4839, paragraph_4931,
    paragraph_4989, paragraph_5892, paragraph_6006, paragraph_6678,
    paragraph_6900, paragraph_7232]

end Lean4Terms.Corporations.Alibaba.Accio.US.Cookies.Effective20250127H32ac7a34
