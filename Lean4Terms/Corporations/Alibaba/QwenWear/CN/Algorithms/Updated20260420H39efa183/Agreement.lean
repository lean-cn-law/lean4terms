import Lean4Terms.Domains.Terms.Agreement

namespace Lean4Terms.Corporations.Alibaba.QwenWear.CN.Algorithms.Updated20260420H39efa183

open Lean4Terms.Agreements

-- 目的 · 说明生成推荐过滤检索等以保障知情选择
def paragraph_69 : Clause :=
  clause 69 "@69" "37de17688aa699ed" [] (reason := "说明生成推荐过滤检索等以保障知情选择")

-- 范围 · 穿戴设备网站客户端小程序等
def paragraph_291 : Clause :=
  clause 291 "@291" "07e2e961e3a23c02" [] (reason := "穿戴设备网站客户端小程序等")

-- 表头 · 算法名
def paragraph_336 : Clause :=
  clause 336 "@336" "63e0c9d1d74def6d" [] (reason := "算法名")

-- 表头 · 功能
def paragraph_341 : Clause :=
  clause 341 "@341" "bb8e255e1277ed42" [] (reason := "功能")

-- 表头 · 备案编号
def paragraph_346 : Clause :=
  clause 346 "@346" "4fae5ae4dc9fb76e" [] (reason := "备案编号")

-- 表头 · 主体
def paragraph_353 : Clause :=
  clause 353 "@353" "aa4025e02b07bc2c" [] (reason := "主体")

-- 表头 · 原理
def paragraph_358 : Clause :=
  clause 358 "@358" "b465af666f8213e0" [] (reason := "原理")

-- 表头 · 机制
def paragraph_365 : Clause :=
  clause 365 "@365" "7a621ca8e953e650" [] (reason := "机制")

-- 表头 · 场景
def paragraph_372 : Clause :=
  clause 372 "@372" "6813a44e07baa3de" [] (reason := "场景")

-- 表头 · 目的
def paragraph_379 : Clause :=
  clause 379 "@379" "54c31f0cec9a134d" [] (reason := "目的")

-- 算法 · 天猫精灵聊天及语音合成
def paragraph_386 : Clause :=
  clause 386 "@386" "2bc3cda8ad8a4cbb" [] (reason := "天猫精灵聊天及语音合成")

-- 功能 · 使用精灵聊天算法时，平台对应的效果为依语音输入合成交互音频
def paragraph_400 : Clause :=
  clause 400 "@400" "5c032bb04935a575" [
    express .provider .effect .user [.«依语音输入合成交互音频»]
      { required := [.«使用精灵聊天算法»] }] (sources := [386])

-- 编号 · 列精灵算法备案号
def paragraph_434 : Clause :=
  clause 434 "@434" "aaf72368d4f23bf9" [] (sources := [386]) (reason := "列精灵算法备案号")

-- 主体 · 浙江艾克斯精灵人工智能科技有限公司
def paragraph_461 : Clause :=
  clause 461 "@461" "7d8f092fb871b968" [] (sources := [386]) (reason := "浙江艾克斯精灵人工智能科技有限公司")

-- 原理 · 使用精灵聊天算法时，平台对应的效果为以文本对文本与语音映射转换输入并合成输出
def paragraph_479 : Clause :=
  clause 479 "@479" "1e8a4be7065743dc" [
    express .provider .effect .user [.«以文本对文本与语音映射转换输入并合成输出»]
      { required := [.«使用精灵聊天算法»] }] (sources := [386])

-- 机制 · 使用精灵聊天算法时，平台对应的效果为上下文记忆对话及任务反馈转音频
def paragraph_582 : Clause :=
  clause 582 "@582" "0222d0b0502a6dea" [
    express .provider .effect .user [.«上下文记忆对话及任务反馈转音频»]
      { required := [.«使用精灵聊天算法»] }] (sources := [386])

-- 场景 · 多数天猫精灵设备
def paragraph_690 : Clause :=
  clause 690 "@690" "c68c076d4da2a6f5" [
    express .provider .effect .user [.«改用数字人生成合成算法»]
      { required := [.«部分系列完成数字人升级»] }] (sources := [386])
    (needs := ["精灵数字人算法说明"])

-- 目的 · 准确交互与执行命令
def paragraph_860 : Clause :=
  clause 860 "@860" "98bdd582f8aa7326" [] (sources := [386]) (reason := "准确交互与执行命令")

-- 算法 · CueMe生成
def paragraph_877 : Clause :=
  clause 877 "@877" "956afdb95e88e171" [] (reason := "CueMe生成")

-- 功能 · 使用CueMe时，平台对应的效果为按输入生成文本回复
def paragraph_889 : Clause :=
  clause 889 "@889" "c28aa52a48281fb5" [
    express .provider .effect .user [.«按输入生成文本回复»] { required := [.«使用CueMe»] }] (sources := [877])

-- 编号 · 列助手算法备案号
def paragraph_925 : Clause :=
  clause 925 "@925" "8986dae4a76f4f3d" [] (sources := [877]) (reason := "列助手算法备案号")

-- 主体 · 广州市动悦信息技术有限公司
def paragraph_952 : Clause :=
  clause 952 "@952" "21b4e6cbf6597052" [] (sources := [877]) (reason := "广州市动悦信息技术有限公司")

-- 原理 · 使用CueMe时，平台对应的效果为意图识别生成过滤及知识增强循证检索
def paragraph_966 : Clause :=
  clause 966 "@966" "d598c8348b6f46f9" [
    express .provider .effect .user [.«意图识别生成过滤及知识增强循证检索»]
      { required := [.«使用CueMe»] }] (sources := [877])

-- 机制 · 用户可夸克内对话提问
def paragraph_1132 : Clause :=
  clause 1132 "@1132" "dbd1d19d8a9802e9" [
    express .user .permission .provider [.«夸克内对话提问»],
    express .provider .effect .user [.«返回兜底结果»]
      { required := [.«使用CueMe»],
        excluded := [.«输入安全筛选通过»] },
    express .provider .effect .user [.«将请求送模型»] { required := [.«使用CueMe», .«输入安全筛选通过»] },
    express .provider .effect .user [.«正常输出»]
      { required := [.«使用CueMe», .«输入安全筛选通过», .«输出符合安全标准»] }] (sources := [877])

-- 入口 · 夸克应用底部导航
def paragraph_1312 : Clause :=
  clause 1312 "@1312" "4eaa42ac45e7226f" [] (sources := [877]) (reason := "夸克应用底部导航")

-- 目的 · 图像识别搜索生成对话用于百科与工作提效
def paragraph_1326 : Clause :=
  clause 1326 "@1326" "2f5e1f94aec24f65" [] (sources := [877]) (reason := "图像识别搜索生成对话用于百科与工作提效")

-- 表头 · 大模型名
def paragraph_1396 : Clause :=
  clause 1396 "@1396" "c18588bb11d0c4c9" [] (reason := "大模型名")

-- 表头 · 所涉功能
def paragraph_1402 : Clause :=
  clause 1402 "@1402" "bb8e255e1277ed42" [] (reason := "所涉功能")

-- 表头 · 模型登记备案
def paragraph_1407 : Clause :=
  clause 1407 "@1407" "93af939576a9aa2f" [] (reason := "模型登记备案")

-- 表头 · 主体
def paragraph_1417 : Clause :=
  clause 1417 "@1417" "aa4025e02b07bc2c" [] (reason := "主体")

-- 模型 · 夸克曼
def paragraph_1430 : Clause :=
  clause 1430 "@1430" "c97db8f89345c1d6" [] (reason := "夸克曼")

-- 功能 · 夸克曼模型时，平台对应的效果为列识物识价图文翻译拍记
def paragraph_1437 : Clause :=
  clause 1437 "@1437" "a6b0f853e394be54" [
    express .provider .effect .user [.«列识物识价图文翻译拍记»] { required := [.«夸克曼模型»] }] (sources := [1430])

-- 编号 · 广东夸克曼模型编号
def paragraph_1461 : Clause :=
  clause 1461 "@1461" "99aadca2f5d74938" [] (sources := [1430]) (reason := "广东夸克曼模型编号")

-- 主体 · 广州市动悦信息技术有限公司
def paragraph_1489 : Clause :=
  clause 1489 "@1489" "21b4e6cbf6597052" [] (sources := [1430]) (reason := "广州市动悦信息技术有限公司")

-- 模型 · 通义千问
def paragraph_1511 : Clause :=
  clause 1511 "@1511" "e84416d92b1f5c16" [] (reason := "通义千问")

-- 功能 · 通义千问模型时，平台对应的效果为列意图分类问答翻译纪要转写
def paragraph_1519 : Clause :=
  clause 1519 "@1519" "34a0dcd43876e720" [
    express .provider .effect .user [.«列意图分类问答翻译纪要转写»]
      { required := [.«通义千问模型»] }] (sources := [1511])

-- 编号 · 浙江通义千问模型编号
def paragraph_1558 : Clause :=
  clause 1558 "@1558" "cac5b8353cfc7df1" [] (sources := [1511]) (reason := "浙江通义千问模型编号")

-- 主体 · 阿里巴巴达摩院杭州公司
def paragraph_1591 : Clause :=
  clause 1591 "@1591" "afdd75ecae44365c" [] (sources := [1511]) (reason := "阿里巴巴达摩院杭州公司")

-- 模型 · 精灵
def paragraph_1617 : Clause :=
  clause 1617 "@1617" "55075003ab854c67" [] (reason := "精灵")

-- 功能 · 精灵模型时，平台对应的效果为列对话合成文本和代码
def paragraph_1623 : Clause :=
  clause 1623 "@1623" "4adcce54c3206dcf" [
    express .provider .effect .user [.«列对话合成文本和代码»] { required := [.«精灵模型»] }] (sources := [1617])

-- 编号 · 浙江精灵模型编号
def paragraph_1646 : Clause :=
  clause 1646 "@1646" "1ad36bbb480ac2d4" [] (sources := [1617]) (reason := "浙江精灵模型编号")

-- 主体 · 浙江艾克斯精灵人工智能科技有限公司
def paragraph_1685 : Clause :=
  clause 1685 "@1685" "7d8f092fb871b968" [] (sources := [1617]) (reason := "浙江艾克斯精灵人工智能科技有限公司")

def agreement : Agreement where
  version := "alibaba-qwenwear-algorithms-cn-39efa183e41d0e69"
  operator := "穿戴平台服务提供者（分列备案主体）"
  clauses := [
    paragraph_69, paragraph_291, paragraph_336, paragraph_341,
    paragraph_346, paragraph_353, paragraph_358, paragraph_365,
    paragraph_372, paragraph_379, paragraph_386, paragraph_400,
    paragraph_434, paragraph_461, paragraph_479, paragraph_582,
    paragraph_690, paragraph_860, paragraph_877, paragraph_889,
    paragraph_925, paragraph_952, paragraph_966, paragraph_1132,
    paragraph_1312, paragraph_1326, paragraph_1396, paragraph_1402,
    paragraph_1407, paragraph_1417, paragraph_1430, paragraph_1437,
    paragraph_1461, paragraph_1489, paragraph_1511, paragraph_1519,
    paragraph_1558, paragraph_1591, paragraph_1617, paragraph_1623,
    paragraph_1646, paragraph_1685]

end Lean4Terms.Corporations.Alibaba.QwenWear.CN.Algorithms.Updated20260420H39efa183
