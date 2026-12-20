import Lean4Terms.Domains.Terms.Agreement

namespace Lean4Terms.Corporations.Alibaba.TmallGenie.CN.Algorithms.Updated20231020Hf107bc48

open Lean4Terms.Agreements

-- 品牌 · 更新加入未来精灵XGenie
def paragraph_20 : Clause :=
  clause 20 "@20" "0f48007c7dafebc1" [] (reason := "更新加入未来精灵XGenie")

-- 目标 · 告知推荐服务原理目的机制以支持知情选择
def paragraph_197 : Clause :=
  clause 197 "@197" "1c76c6fd2b6b6411" [] (reason := "告知推荐服务原理目的机制以支持知情选择")

-- 适用 · 平台对应的效果为涵盖硬件网站客户端小程序等服务
def paragraph_402 : Clause :=
  clause 402 "@402" "dd70152a47d36c6a" [
    express .provider .effect .user [.«涵盖硬件网站客户端小程序等服务»]]

-- 推荐表 · 算法名称栏
def paragraph_470 : Clause :=
  clause 470 "@470" "63e0c9d1d74def6d" [] (reason := "算法名称栏")

-- 推荐 · 推荐算法名称
def paragraph_475 : Clause :=
  clause 475 "@475" "8c22ae0b3df1b124" [] (reason := "推荐算法名称")

-- 推荐表 · 原理栏
def paragraph_486 : Clause :=
  clause 486 "@486" "b465af666f8213e0" [] (reason := "原理栏")

-- 推荐 · 提供个性化推荐时，平台对应的效果为收用浏览搜索收听观看完播等记录、结合设备日志与获权信息预测群体偏好、在平台及第三方应用推荐内容及商业短讯
def paragraph_493 : Clause :=
  clause 493 "@493" "4de472566f35cebc" [
    express .provider .effect .user [.«收用浏览搜索收听观看完播等记录», .«结合设备日志与获权信息预测群体偏好», .«在平台及第三方应用推荐内容及商业短讯»]
      { required := [.«提供个性化推荐»] }]

-- 推荐表 · 运行机制栏
def paragraph_761 : Clause :=
  clause 761 "@761" "7a621ca8e953e650" [] (reason := "运行机制栏")

-- 反馈 · 提供个性化推荐时，平台对应的效果为匹配排序并依浏览实时优化、引入多样性与疲劳度
def paragraph_768 : Clause :=
  clause 768 "@768" "9de763f8bcb99b96" [
    express .provider .effect .user [.«匹配排序并依浏览实时优化», .«引入多样性与疲劳度»] { required := [.«提供个性化推荐»] }]

-- 管理 · 用户可通过关于天猫精灵的设置关闭个性化推荐
def paragraph_934 : Clause :=
  clause 934 "@934" "d55f622c9bd56ca0" [
    express .user .permission .provider [.«通过关于天猫精灵的设置关闭个性化推荐»]]

-- 推荐表 · 应用栏
def paragraph_991 : Clause :=
  clause 991 "@991" "6813a44e07baa3de" [] (reason := "应用栏")

-- 场景 · 提供个性化推荐时，平台对应的效果为包括带屏首页锁屏频道及部分语音点播
def paragraph_998 : Clause :=
  clause 998 "@998" "c59a93c9feb45063" [
    express .provider .effect .user [.«包括带屏首页锁屏频道及部分语音点播»] { required := [.«提供个性化推荐»] }]

-- 推荐表 · 目的栏
def paragraph_1097 : Clause :=
  clause 1097 "@1097" "54c31f0cec9a134d" [] (reason := "目的栏")

-- 目标 · 展示感兴趣的内容或服务
def paragraph_1104 : Clause :=
  clause 1104 "@1104" "bf44be5ac455e7c6" [] (reason := "展示感兴趣的内容或服务")

-- 推荐表 · 备案栏
def paragraph_1121 : Clause :=
  clause 1121 "@1121" "6b91b1883d224b7a" [] (reason := "备案栏")

-- 备案 · 页面尚待公示推荐算法编号
def paragraph_1126 : Clause :=
  clause 1126 "@1126" "91d9e227e5b48158" [] (reason := "页面尚待公示推荐算法编号")

-- 安全表 · 算法名称栏
def paragraph_1139 : Clause :=
  clause 1139 "@1139" "63e0c9d1d74def6d" [] (reason := "算法名称栏")

-- 安全 · 内容安全算法名称
def paragraph_1144 : Clause :=
  clause 1144 "@1144" "1fe80cb5b131dd7f" [] (reason := "内容安全算法名称")

-- 安全表 · 原理栏
def paragraph_1155 : Clause :=
  clause 1155 "@1155" "b465af666f8213e0" [] (reason := "原理栏")

-- 审核 · 平台对应的效果为依法识别处置违规侵权多媒体信息
def paragraph_1162 : Clause :=
  clause 1162 "@1162" "b1f33dd0b8ce0bec" [
    express .provider .effect .user [.«依法识别处置违规侵权多媒体信息»]]

-- 安全表 · 运行机制栏
def paragraph_1311 : Clause :=
  clause 1311 "@1311" "7a621ca8e953e650" [] (reason := "运行机制栏")

-- 分级 · 平台对应的效果为依风险置信度分类审核并决定处置
def paragraph_1318 : Clause :=
  clause 1318 "@1318" "57e0dfbb315aea93" [
    express .provider .effect .user [.«依风险置信度分类审核并决定处置»],
    express .provider .effect .user [.«算法直接审核»] { required := [.«高置信度»] },
    express .provider .effect .user [.«引入人工审核»] { required := [.«低置信度»] }]

-- 安全表 · 应用栏
def paragraph_1480 : Clause :=
  clause 1480 "@1480" "6813a44e07baa3de" [] (reason := "应用栏")

-- 场景 · 平台对应的效果为覆盖语音互动播报商品评价问答论坛等
def paragraph_1487 : Clause :=
  clause 1487 "@1487" "11d534364242c463" [
    express .provider .effect .user [.«覆盖语音互动播报商品评价问答论坛等»]]

-- 安全表 · 目的栏
def paragraph_1529 : Clause :=
  clause 1529 "@1529" "54c31f0cec9a134d" [] (reason := "目的栏")

-- 目标 · 及时发现处置违法违背公序良俗信息
def paragraph_1536 : Clause :=
  clause 1536 "@1536" "b4b5630acd7457d5" [] (reason := "及时发现处置违法违背公序良俗信息")

-- 安全表 · 备案栏
def paragraph_1571 : Clause :=
  clause 1571 "@1571" "6b91b1883d224b7a" [] (reason := "备案栏")

-- 备案 · 页面尚待公示安全算法编号
def paragraph_1576 : Clause :=
  clause 1576 "@1576" "91d9e227e5b48158" [] (reason := "页面尚待公示安全算法编号")

-- 生成表 · 算法名称栏
def paragraph_1590 : Clause :=
  clause 1590 "@1590" "63e0c9d1d74def6d" [] (reason := "算法名称栏")

-- 生成 · 生成合成算法名称
def paragraph_1595 : Clause :=
  clause 1595 "@1595" "b2c689a9840fd8f8" [] (reason := "生成合成算法名称")

-- 生成表 · 原理栏
def paragraph_1606 : Clause :=
  clause 1606 "@1606" "b465af666f8213e0" [] (reason := "原理栏")

-- 训练 · 平台对应的效果为以合规数据训练文本和语音对应能力
def paragraph_1613 : Clause :=
  clause 1613 "@1613" "3260e92bd2e273cb" [
    express .provider .effect .user [.«以合规数据训练文本和语音对应能力»]]

-- 生成表 · 运行机制栏
def paragraph_1682 : Clause :=
  clause 1682 "@1682" "7a621ca8e953e650" [] (reason := "运行机制栏")

-- 应答 · 使用生成聊天时，平台对应的效果为具上下文记忆生成反馈文本、将反馈文本合成语音返回
def paragraph_1689 : Clause :=
  clause 1689 "@1689" "0222d0b0502a6dea" [
    express .provider .effect .user [.«具上下文记忆生成反馈文本», .«将反馈文本合成语音返回»] { required := [.«使用生成聊天»] }]

-- 生成表 · 应用栏
def paragraph_1797 : Clause :=
  clause 1797 "@1797" "6813a44e07baa3de" [] (reason := "应用栏")

-- 场景 · 平台对应的效果为应用于设备智能聊天
def paragraph_1804 : Clause :=
  clause 1804 "@1804" "16ece1f418099ca2" [
    express .provider .effect .user [.«应用于设备智能聊天»]]

-- 生成表 · 目的栏
def paragraph_1817 : Clause :=
  clause 1817 "@1817" "54c31f0cec9a134d" [] (reason := "目的栏")

-- 目标 · 准确交互执行指令
def paragraph_1824 : Clause :=
  clause 1824 "@1824" "58c05d2ce796936d" [] (reason := "准确交互执行指令")

-- 生成表 · 备案栏
def paragraph_1841 : Clause :=
  clause 1841 "@1841" "6b91b1883d224b7a" [] (reason := "备案栏")

-- 备案 · 页面尚待公示生成算法编号
def paragraph_1846 : Clause :=
  clause 1846 "@1846" "91d9e227e5b48158" [] (reason := "页面尚待公示生成算法编号")

-- 检索表 · 算法名称栏
def paragraph_1860 : Clause :=
  clause 1860 "@1860" "63e0c9d1d74def6d" [] (reason := "算法名称栏")

-- 检索 · 天猫精灵搜索算法名称
def paragraph_1865 : Clause :=
  clause 1865 "@1865" "b4b08f4dc3a27c7a" [] (reason := "天猫精灵搜索算法名称")

-- 检索表 · 原理栏
def paragraph_1874 : Clause :=
  clause 1874 "@1874" "b465af666f8213e0" [] (reason := "原理栏")

-- 点播 · 点播内容时，平台对应的效果为以文本相似度检索多来自第三方的资源
def paragraph_1881 : Clause :=
  clause 1881 "@1881" "53deb9cc010bcaa5" [
    express .provider .effect .user [.«以文本相似度检索多来自第三方的资源»] { required := [.«点播内容»] }]

-- 检索表 · 运行机制栏
def paragraph_1990 : Clause :=
  clause 1990 "@1990" "7a621ca8e953e650" [] (reason := "运行机制栏")

-- 意图 · 搜索内容时，平台对应的效果为解析领域抽取意图实体关键词召回
def paragraph_1997 : Clause :=
  clause 1997 "@1997" "32ddcb1ebf9da936" [
    express .provider .effect .user [.«解析领域抽取意图实体关键词召回»] { required := [.«搜索内容»] }]

-- 检索表 · 应用栏
def paragraph_2139 : Clause :=
  clause 2139 "@2139" "6813a44e07baa3de" [] (reason := "应用栏")

-- 场景 · 平台对应的效果为覆盖音视频应用搜索播放打开
def paragraph_2146 : Clause :=
  clause 2146 "@2146" "a24ba8a59ade90bd" [
    express .provider .effect .user [.«覆盖音视频应用搜索播放打开»]]

-- 检索表 · 目的栏
def paragraph_2173 : Clause :=
  clause 2173 "@2173" "54c31f0cec9a134d" [] (reason := "目的栏")

-- 目标 · 搜索与结果呈现
def paragraph_2180 : Clause :=
  clause 2180 "@2180" "8945dbe47cadf8a7" [] (reason := "搜索与结果呈现")

-- 检索表 · 备案栏
def paragraph_2192 : Clause :=
  clause 2192 "@2192" "6b91b1883d224b7a" [] (reason := "备案栏")

-- 备案 · 页面尚待公示检索算法编号
def paragraph_2197 : Clause :=
  clause 2197 "@2197" "ae51a5931a37acd9" [] (reason := "页面尚待公示检索算法编号")

def agreement : Agreement where
  version := "alibaba-tmallgenie-algorithms-cn-f107bc4897f9bed5"
  operator := "天猫精灵平台服务提供者"
  clauses := [
    paragraph_20, paragraph_197, paragraph_402, paragraph_470,
    paragraph_475, paragraph_486, paragraph_493, paragraph_761,
    paragraph_768, paragraph_934, paragraph_991, paragraph_998,
    paragraph_1097, paragraph_1104, paragraph_1121, paragraph_1126,
    paragraph_1139, paragraph_1144, paragraph_1155, paragraph_1162,
    paragraph_1311, paragraph_1318, paragraph_1480, paragraph_1487,
    paragraph_1529, paragraph_1536, paragraph_1571, paragraph_1576,
    paragraph_1590, paragraph_1595, paragraph_1606, paragraph_1613,
    paragraph_1682, paragraph_1689, paragraph_1797, paragraph_1804,
    paragraph_1817, paragraph_1824, paragraph_1841, paragraph_1846,
    paragraph_1860, paragraph_1865, paragraph_1874, paragraph_1881,
    paragraph_1990, paragraph_1997, paragraph_2139, paragraph_2146,
    paragraph_2173, paragraph_2180, paragraph_2192, paragraph_2197]

end Lean4Terms.Corporations.Alibaba.TmallGenie.CN.Algorithms.Updated20231020Hf107bc48
