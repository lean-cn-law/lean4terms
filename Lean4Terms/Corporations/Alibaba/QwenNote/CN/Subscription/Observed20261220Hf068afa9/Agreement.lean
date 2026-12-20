import Lean4Terms.Domains.Terms.Agreement

namespace Lean4Terms.Corporations.Alibaba.QwenNote.CN.Subscription.Observed20261220Hf068afa9

open Lean4Terms.Agreements

-- 建议 · 用户被建议按场景和用量选方案
def paragraph_196 : Clause :=
  clause 196 "@196" "c288161d4f167a4c" [
    express .user .advice .provider [.«按场景和用量选方案»]]

-- 周期 · 支付周期栏
def paragraph_275 : Clause :=
  clause 275 "@275" "1b3f2962d9dcc33f" [] (reason := "支付周期栏")

-- 年付 · 平台对应的效果为列月付年付及节省百分之十五点四宣传
def paragraph_293 : Clause :=
  clause 293 "@293" "d1e2962e9487caf6" [
    express .provider .effect .user [.«列月付年付及节省百分之十五点四宣传»]]

-- 标准 · 平台对应的效果为展示标准零元
def paragraph_342 : Clause :=
  clause 342 "@342" "e83e8dffed93376d" [
    express .provider .effect .user [.«展示标准零元»]]

-- 期限 · 平台对应的效果为标明标准永久免费
def paragraph_345 : Clause :=
  clause 345 "@345" "a67efb48ef85a6af" [
    express .provider .effect .user [.«标明标准永久免费»]] (sources := [342])

-- 建议 · 用户被建议偶尔记录会议通话可免费试用
def paragraph_362 : Clause :=
  clause 362 "@362" "fcf52d1dc8b1973b" [
    express .user .advice .provider [.«偶尔记录会议通话可免费试用»]] (sources := [342])

-- 转写 · 平台对应的效果为标准每月基础三百分钟
def paragraph_422 : Clause :=
  clause 422 "@422" "fbf0fcca49282874" [
    express .provider .effect .user [.«标准每月基础三百分钟»]] (sources := [342])

-- 图文 · 平台对应的效果为标准每月五篇图文纪要
def paragraph_523 : Clause :=
  clause 523 "@523" "63fe6991eb875c1e" [
    express .provider .effect .user [.«标准每月五篇图文纪要»]] (sources := [342])

-- 问答 · 平台对应的效果为标准每月三十次问答
def paragraph_608 : Clause :=
  clause 608 "@608" "ff27bfa81e8fa9ab" [
    express .provider .effect .user [.«标准每月三十次问答»]] (sources := [342])

-- 赠送 · 绑定QwenNoteA2且绑定后前三年时，平台对应的效果为每月赠九百分钟不结转次月一日重置
def paragraph_685 : Clause :=
  clause 685 "@685" "b5e03d9d89456176" [
    express .provider .effect .user [.«每月赠九百分钟不结转次月一日重置»]
      { required := [.«绑定QwenNoteA2», .«绑定后前三年»] }] (sources := [342])

-- 流量 · 绑定QwenNoteA2且绑定后前三年时，平台对应的效果为每月赠两GB流量不结转次月一日重置
def paragraph_974 : Clause :=
  clause 974 "@974" "4c2ae06a80151b1c" [
    express .provider .effect .user [.«每月赠两GB流量不结转次月一日重置»]
      { required := [.«绑定QwenNoteA2», .«绑定后前三年»] }] (sources := [342])

-- 通话 · 绑定QwenNoteA2时，平台对应的效果为每月限额AI对讲通话
def paragraph_1235 : Clause :=
  clause 1235 "@1235" "da451384f2755c7a" [
    express .provider .effect .user [.«每月限额AI对讲通话»]
      { required := [.«绑定QwenNoteA2»] }] (sources := [342])

-- 纪要 · 平台对应的效果为标准列智能总结章节及发言人识别
def paragraph_1346 : Clause :=
  clause 1346 "@1346" "f4f62d5f0b1eb9b3" [
    express .provider .effect .user [.«标准列智能总结章节及发言人识别»]] (sources := [342])

-- 翻译 · 平台对应的效果为标准列一百一十八种源语言及七十九种翻译
def paragraph_1430 : Clause :=
  clause 1430 "@1430" "b040b8b9003168dc" [
    express .provider .effect .user [.«标准列一百一十八种源语言及七十九种翻译»]] (sources := [342])

-- 模板 · 平台对应的效果为标准列二百多场景及自定义模板
def paragraph_1496 : Clause :=
  clause 1496 "@1496" "79739d75631b7cc3" [
    express .provider .effect .user [.«标准列二百多场景及自定义模板»]] (sources := [342])

-- 限免 · 平台对应的效果为部分功能限时免费
def paragraph_1562 : Clause :=
  clause 1562 "@1562" "fb9b3ab39e6b3e05" [
    express .provider .effect .user [.«部分功能限时免费»]] (sources := [342])

-- 高级 · 平台对应的效果为展示高级每月五十九元
def paragraph_1621 : Clause :=
  clause 1621 "@1621" "34425262a189f6e7" [
    express .provider .effect .user [.«展示高级每月五十九元»]]

-- 周期 · 平台对应的效果为高级按月付费
def paragraph_1633 : Clause :=
  clause 1633 "@1633" "3f21cec31e4beb8c" [
    express .provider .effect .user [.«高级按月付费»]] (sources := [1621])

-- 建议 · 用户被建议频繁会议访谈客户沟通可考虑高级
def paragraph_1652 : Clause :=
  clause 1652 "@1652" "0ee10e8b42973bc9" [
    express .user .advice .provider [.«频繁会议访谈客户沟通可考虑高级»]] (sources := [1621])

-- 转写 · 平台对应的效果为高级每月基础三千分钟
def paragraph_1730 : Clause :=
  clause 1730 "@1730" "62d484d269b75544" [
    express .provider .effect .user [.«高级每月基础三千分钟»]] (sources := [1621])

-- 图文 · 平台对应的效果为高级每月五十篇图文总结
def paragraph_1837 : Clause :=
  clause 1837 "@1837" "b635c608d9003422" [
    express .provider .effect .user [.«高级每月五十篇图文总结»]] (sources := [1621])

-- 问答 · 平台对应的效果为高级每月三百次问答
def paragraph_1926 : Clause :=
  clause 1926 "@1926" "b76c0dd74ea64cd9" [
    express .provider .effect .user [.«高级每月三百次问答»]] (sources := [1621])

-- 赠送 · 绑定QwenNoteA2时，平台对应的效果为每月赠九百分钟
def paragraph_2007 : Clause :=
  clause 2007 "@2007" "81d4cbd79f76652b" [
    express .provider .effect .user [.«每月赠九百分钟»]
      { required := [.«绑定QwenNoteA2»] }] (sources := [1621])

-- 流量 · 绑定QwenNoteA2时，平台对应的效果为每月赠五GB流量
def paragraph_2131 : Clause :=
  clause 2131 "@2131" "260ded5f983c6454" [
    express .provider .effect .user [.«每月赠五GB流量»]
      { required := [.«绑定QwenNoteA2»] }] (sources := [1621])

-- 通话 · 绑定QwenNoteA2时，平台对应的效果为每月限额AI对讲通话
def paragraph_2231 : Clause :=
  clause 2231 "@2231" "da451384f2755c7a" [
    express .provider .effect .user [.«每月限额AI对讲通话»]
      { required := [.«绑定QwenNoteA2»] }] (sources := [1621])

-- 翻译 · 平台对应的效果为高级列同声传译及自定义热词
def paragraph_2342 : Clause :=
  clause 2342 "@2342" "065003bfa67d6fb3" [
    express .provider .effect .user [.«高级列同声传译及自定义热词»]] (sources := [1621])

-- 限免 · 平台对应的效果为部分功能限时免费
def paragraph_2404 : Clause :=
  clause 2404 "@2404" "fb9b3ab39e6b3e05" [
    express .provider .effect .user [.«部分功能限时免费»]] (sources := [1621])

-- 宣传 · 高级套餐热门及性价比推介，未作销量认定
def paragraph_2455 : Clause :=
  clause 2455 "@2455" "e81f2f6fc212fa2a" [] (reason := "高级套餐热门及性价比推介，未作销量认定")

-- 旗舰 · 平台对应的效果为展示旗舰每月一百一十九元
def paragraph_2501 : Clause :=
  clause 2501 "@2501" "f8e0bffc387a48ca" [
    express .provider .effect .user [.«展示旗舰每月一百一十九元»]]

-- 周期 · 平台对应的效果为旗舰按月付费
def paragraph_2514 : Clause :=
  clause 2514 "@2514" "3f21cec31e4beb8c" [
    express .provider .effect .user [.«旗舰按月付费»]] (sources := [2501])

-- 建议 · 用户被建议高频记录可考虑旗舰
def paragraph_2533 : Clause :=
  clause 2533 "@2533" "f3adc23f6fbc6ac9" [
    express .user .advice .provider [.«高频记录可考虑旗舰»]] (sources := [2501])

-- 上限 · 平台对应的效果为旗舰每日限二十四小时转写
def paragraph_2596 : Clause :=
  clause 2596 "@2596" "08dbe516d890fbbc" [
    express .provider .effect .user [.«旗舰每日限二十四小时转写»]] (sources := [2501])

-- 图文 · 平台对应的效果为旗舰图文总结不限篇
def paragraph_2725 : Clause :=
  clause 2725 "@2725" "7788ec24fc8ca5b4" [
    express .provider .effect .user [.«旗舰图文总结不限篇»]] (sources := [2501])

-- 问答 · 平台对应的效果为旗舰问答不限次
def paragraph_2763 : Clause :=
  clause 2763 "@2763" "ee729a66d5dda6f6" [
    express .provider .effect .user [.«旗舰问答不限次»]] (sources := [2501])

-- 赠送 · 绑定QwenNoteA2时，平台对应的效果为每月赠九百分钟
def paragraph_2795 : Clause :=
  clause 2795 "@2795" "81d4cbd79f76652b" [
    express .provider .effect .user [.«每月赠九百分钟»]
      { required := [.«绑定QwenNoteA2»] }] (sources := [2501])

-- 流量 · 绑定QwenNoteA2时，平台对应的效果为设备流量不限
def paragraph_2919 : Clause :=
  clause 2919 "@2919" "8a52362fad131cce" [
    express .provider .effect .user [.«设备流量不限»]
      { required := [.«绑定QwenNoteA2»] }] (sources := [2501])

-- 通话 · 绑定QwenNoteA2时，平台对应的效果为AI对讲通话不限
def paragraph_3013 : Clause :=
  clause 3013 "@3013" "f6bc99919339faab" [
    express .provider .effect .user [.«AI对讲通话不限»]
      { required := [.«绑定QwenNoteA2»] }] (sources := [2501])

-- 功能 · 平台对应的效果为旗舰列同传自定义热词及声纹识别
def paragraph_3123 : Clause :=
  clause 3123 "@3123" "8b801911ca202a21" [
    express .provider .effect .user [.«旗舰列同传自定义热词及声纹识别»]] (sources := [2501])

-- 约束 · 使用不限量权益时，用户应遵守防滥用规范
def paragraph_3217 : Clause :=
  clause 3217 "@3217" "61ae19b4c9817f53" [
    express .user .duty .provider [.«遵守防滥用规范»]
      { required := [.«使用不限量权益»] }] (sources := [2501])
    (needs := ["旗舰权益使用规则@AQWNU"])

-- 入口 · 用户被建议在应用内购买
def paragraph_3292 : Clause :=
  clause 3292 "@3292" "356546b0deaa5a5c" [
    express .user .advice .provider [.«在应用内购买»]]

-- 网页 · 双方对应的效果为暂不支持网页购买
def paragraph_3322 : Clause :=
  clause 3322 "@3322" "a85faf96816685d9" [
    express .parties .effect .provider [.«暂不支持网页购买»]]

-- 对比 · 以下三列依次为标准高级旗舰
def paragraph_3463 : Clause :=
  clause 3463 "@3463" "43799436747d89e9" [] (reason := "以下三列依次为标准高级旗舰")

-- 标准 · 平台对应的效果为展示标准零元
def paragraph_3474 : Clause :=
  clause 3474 "@3474" "f4146dac8068565e" [
    express .provider .effect .user [.«展示标准零元»]] (sources := [3463])

-- 高级 · 平台对应的效果为展示高级每月五十九元
def paragraph_3488 : Clause :=
  clause 3488 "@3488" "95e2d8037ffbd921" [
    express .provider .effect .user [.«展示高级每月五十九元»]] (sources := [3463])

-- 旗舰 · 平台对应的效果为展示旗舰每月一百一十九元
def paragraph_3506 : Clause :=
  clause 3506 "@3506" "767448d7983e9797" [
    express .provider .effect .user [.«展示旗舰每月一百一十九元»]] (sources := [3463])

-- 时长 · 转写时间行
def paragraph_3525 : Clause :=
  clause 3525 "@3525" "c1967a1363caa589" [] (reason := "转写时间行")

-- 标准 · 平台对应的效果为标准每月基础三百分钟
def paragraph_3549 : Clause :=
  clause 3549 "@3549" "3c776537183b476c" [
    express .provider .effect .user [.«标准每月基础三百分钟»]] (sources := [3525, 3474])

-- 高级 · 平台对应的效果为高级每月基础三千分钟
def paragraph_3619 : Clause :=
  clause 3619 "@3619" "c6a4045326f7e07b" [
    express .provider .effect .user [.«高级每月基础三千分钟»]] (sources := [3525, 3488])

-- 旗舰 · 平台对应的效果为旗舰转写标畅用
def paragraph_3687 : Clause :=
  clause 3687 "@3687" "ab3bf5ffbd131196" [
    express .provider .effect .user [.«旗舰转写标畅用»]] (sources := [3525, 3506, 2596])

-- 图文 · 图文纪要行
def paragraph_3742 : Clause :=
  clause 3742 "@3742" "cd0d369d405e1fc0" [] (reason := "图文纪要行")

-- 标准 · 平台对应的效果为标准每月五篇图文纪要
def paragraph_3766 : Clause :=
  clause 3766 "5" "7ae027bb3c3bbad0" [
    express .provider .effect .user [.«标准每月五篇图文纪要»]] (sources := [3742, 3474])

-- 高级 · 平台对应的效果为高级每月五十篇图文总结
def paragraph_3827 : Clause :=
  clause 3827 "50" "ffe6274a0ff7094b" [
    express .provider .effect .user [.«高级每月五十篇图文总结»]] (sources := [3742, 3488])

-- 旗舰 · 平台对应的效果为旗舰图文总结不限篇
def paragraph_3885 : Clause :=
  clause 3885 "@3885" "ccaeb7cc6026dd81" [
    express .provider .effect .user [.«旗舰图文总结不限篇»]] (sources := [3742, 3506])

-- 问答 · 人工智能问答行
def paragraph_3897 : Clause :=
  clause 3897 "@3897" "33b2ffee19c4c1f6" [] (reason := "人工智能问答行")

-- 标准 · 平台对应的效果为标准每月三十次问答
def paragraph_3914 : Clause :=
  clause 3914 "30" "ed2118b9de6c64d7" [
    express .provider .effect .user [.«标准每月三十次问答»]] (sources := [3897, 3474])

-- 高级 · 平台对应的效果为高级每月三百次问答
def paragraph_3970 : Clause :=
  clause 3970 "@3970" "e9e58c67396b2550" [
    express .provider .effect .user [.«高级每月三百次问答»]] (sources := [3897, 3488])

-- 旗舰 · 平台对应的效果为旗舰问答不限次
def paragraph_4023 : Clause :=
  clause 4023 "@4023" "ed8c18932d1a894f" [
    express .provider .effect .user [.«旗舰问答不限次»]] (sources := [3897, 3506])

-- 赠送 · 绑定QwenNoteA2且绑定后前三年时，平台对应的效果为每月赠九百分钟不结转次月一日重置
def paragraph_4035 : Clause :=
  clause 4035 "@4035" "f12d7640d98033bc" [
    express .provider .effect .user [.«每月赠九百分钟不结转次月一日重置»]
      { required := [.«绑定QwenNoteA2», .«绑定后前三年»] }]

-- 标准 · 绑定QwenNoteA2且绑定后前三年且标准会员时，平台对应的效果为每月赠九百分钟
def paragraph_4301 : Clause :=
  clause 4301 "@4301" "96cd71e416ba2b3b" [
    express .provider .effect .user [.«每月赠九百分钟»]
      { required := [.«绑定QwenNoteA2», .«绑定后前三年», .«标准会员»] }] (sources := [4035, 3474])

-- 高级 · 绑定QwenNoteA2且绑定后前三年且高级会员时，平台对应的效果为每月赠九百分钟
def paragraph_4377 : Clause :=
  clause 4377 "@4377" "db4d00b73ce0f486" [
    express .provider .effect .user [.«每月赠九百分钟»]
      { required := [.«绑定QwenNoteA2», .«绑定后前三年», .«高级会员»] }] (sources := [4035, 3488])

-- 旗舰 · 绑定QwenNoteA2且绑定后前三年且旗舰会员时，平台对应的效果为每月赠九百分钟
def paragraph_4448 : Clause :=
  clause 4448 "@4448" "c9d18df56547b4f1" [
    express .provider .effect .user [.«每月赠九百分钟»]
      { required := [.«绑定QwenNoteA2», .«绑定后前三年», .«旗舰会员»] }] (sources := [4035, 3506])

-- 流量 · 英语说明的两GB限定标准，按各列分开
def paragraph_4519 : Clause :=
  clause 4519 "@4519" "2aa8904edf20d9ef" [
    express .provider .effect .user [.«每月赠两GB流量不结转次月一日重置»]
      { required := [.«绑定QwenNoteA2», .«绑定后前三年», .«标准会员»] }]

-- 标准 · 绑定QwenNoteA2且绑定后前三年且标准会员时，平台对应的效果为每月赠两GB流量
def paragraph_4767 : Clause :=
  clause 4767 "@4767" "61f84d6b8b10abcb" [
    express .provider .effect .user [.«每月赠两GB流量»]
      { required := [.«绑定QwenNoteA2», .«绑定后前三年», .«标准会员»] }] (sources := [4519, 3474])

-- 高级 · 绑定QwenNoteA2且高级会员时，平台对应的效果为每月赠五GB流量
def paragraph_4822 : Clause :=
  clause 4822 "@4822" "ad8b862f34e7b1e3" [
    express .provider .effect .user [.«每月赠五GB流量»]
      { required := [.«绑定QwenNoteA2», .«高级会员»] }] (sources := [4519, 3488])

-- 旗舰 · 绑定QwenNoteA2且旗舰会员时，平台对应的效果为设备流量不限
def paragraph_4872 : Clause :=
  clause 4872 "@4872" "1d3396f79349a2d2" [
    express .provider .effect .user [.«设备流量不限»]
      { required := [.«绑定QwenNoteA2», .«旗舰会员»] }] (sources := [4519, 3506])

-- 对讲 · 使用AI对讲通话时，双方对应的效果为需绑定QwenNoteA2
def paragraph_4919 : Clause :=
  clause 4919 "@4919" "905e637578dfed46" [
    express .parties .effect .provider [.«需绑定QwenNoteA2»] { required := [.«使用AI对讲通话»] }]

-- 标准 · 绑定QwenNoteA2且标准会员时，平台对应的效果为每月限额AI对讲通话
def paragraph_5014 : Clause :=
  clause 5014 "@5014" "dcc810d47aeed143" [
    express .provider .effect .user [.«每月限额AI对讲通话»]
      { required := [.«绑定QwenNoteA2», .«标准会员»] }] (sources := [4919, 3474])

-- 高级 · 绑定QwenNoteA2且高级会员时，平台对应的效果为每月限额AI对讲通话
def paragraph_5073 : Clause :=
  clause 5073 "@5073" "909ed10ed838c743" [
    express .provider .effect .user [.«每月限额AI对讲通话»]
      { required := [.«绑定QwenNoteA2», .«高级会员»] }] (sources := [4919, 3488])

-- 旗舰 · 绑定QwenNoteA2且旗舰会员时，平台对应的效果为AI对讲通话不限
def paragraph_5127 : Clause :=
  clause 5127 "@5127" "b8f1afb180802ef9" [
    express .provider .effect .user [.«AI对讲通话不限»]
      { required := [.«绑定QwenNoteA2», .«旗舰会员»] }] (sources := [4919, 3506])

-- 功能 · 智能总结纪要对照行
def paragraph_5182 : Clause :=
  clause 5182 "@5182" "6fc3c26884ed9fde" [] (reason := "智能总结纪要对照行")

-- 标准 · 标准会员时，平台对应的效果为表列支持智能总结纪要
def paragraph_5210 : Clause :=
  clause 5210 "@5210" "dfa4f46d2b738ef4" [
    express .provider .effect .user [.«表列支持智能总结纪要»]
      { required := [.«标准会员»] }] (sources := [5182, 3474])

-- 高级 · 高级会员时，平台对应的效果为表列支持智能总结纪要
def paragraph_5212 : Clause :=
  clause 5212 "@5212" "dfa4f46d2b738ef4" [
    express .provider .effect .user [.«表列支持智能总结纪要»]
      { required := [.«高级会员»] }] (sources := [5182, 3488])

-- 旗舰 · 旗舰会员时，平台对应的效果为表列支持智能总结纪要
def paragraph_5214 : Clause :=
  clause 5214 "@5214" "dfa4f46d2b738ef4" [
    express .provider .effect .user [.«表列支持智能总结纪要»]
      { required := [.«旗舰会员»] }] (sources := [5182, 3506])

-- 功能 · 智能分段章节对照行
def paragraph_5216 : Clause :=
  clause 5216 "@5216" "08af6176bd4ad085" [] (reason := "智能分段章节对照行")

-- 标准 · 标准会员时，平台对应的效果为表列支持智能分段章节
def paragraph_5248 : Clause :=
  clause 5248 "@5248" "dfa4f46d2b738ef4" [
    express .provider .effect .user [.«表列支持智能分段章节»]
      { required := [.«标准会员»] }] (sources := [5216, 3474])

-- 高级 · 高级会员时，平台对应的效果为表列支持智能分段章节
def paragraph_5250 : Clause :=
  clause 5250 "@5250" "dfa4f46d2b738ef4" [
    express .provider .effect .user [.«表列支持智能分段章节»]
      { required := [.«高级会员»] }] (sources := [5216, 3488])

-- 旗舰 · 旗舰会员时，平台对应的效果为表列支持智能分段章节
def paragraph_5252 : Clause :=
  clause 5252 "@5252" "dfa4f46d2b738ef4" [
    express .provider .effect .user [.«表列支持智能分段章节»]
      { required := [.«旗舰会员»] }] (sources := [5216, 3506])

-- 功能 · 智能识别发言人对照行
def paragraph_5254 : Clause :=
  clause 5254 "@5254" "a3f8dd8be30727f9" [] (reason := "智能识别发言人对照行")

-- 标准 · 标准会员时，平台对应的效果为表列支持智能识别发言人
def paragraph_5283 : Clause :=
  clause 5283 "@5283" "dfa4f46d2b738ef4" [
    express .provider .effect .user [.«表列支持智能识别发言人»]
      { required := [.«标准会员»] }] (sources := [5254, 3474])

-- 高级 · 高级会员时，平台对应的效果为表列支持智能识别发言人
def paragraph_5285 : Clause :=
  clause 5285 "@5285" "dfa4f46d2b738ef4" [
    express .provider .effect .user [.«表列支持智能识别发言人»]
      { required := [.«高级会员»] }] (sources := [5254, 3488])

-- 旗舰 · 旗舰会员时，平台对应的效果为表列支持智能识别发言人
def paragraph_5287 : Clause :=
  clause 5287 "@5287" "dfa4f46d2b738ef4" [
    express .provider .effect .user [.«表列支持智能识别发言人»]
      { required := [.«旗舰会员»] }] (sources := [5254, 3506])

-- 功能 · 一百一十八种源语言识别对照行
def paragraph_5289 : Clause :=
  clause 5289 "@5289" "ae3ac4da50146da0" [] (reason := "一百一十八种源语言识别对照行")

-- 标准 · 标准会员时，平台对应的效果为表列支持一百一十八种源语言识别
def paragraph_5321 : Clause :=
  clause 5321 "@5321" "6708743bb387a25a" [
    express .provider .effect .user [.«表列支持一百一十八种源语言识别»]
      { required := [.«标准会员»] }] (sources := [5289, 3474])

-- 高级 · 高级会员时，平台对应的效果为表列支持一百一十八种源语言识别
def paragraph_5339 : Clause :=
  clause 5339 "@5339" "6708743bb387a25a" [
    express .provider .effect .user [.«表列支持一百一十八种源语言识别»]
      { required := [.«高级会员»] }] (sources := [5289, 3488])

-- 旗舰 · 旗舰会员时，平台对应的效果为表列支持一百一十八种源语言识别
def paragraph_5357 : Clause :=
  clause 5357 "@5357" "6708743bb387a25a" [
    express .provider .effect .user [.«表列支持一百一十八种源语言识别»]
      { required := [.«旗舰会员»] }] (sources := [5289, 3506])

-- 功能 · 七十九种语言翻译对照行
def paragraph_5375 : Clause :=
  clause 5375 "@5375" "5aadda4b41b0c6fd" [] (reason := "七十九种语言翻译对照行")

-- 标准 · 标准会员时，平台对应的效果为表列支持七十九种语言翻译
def paragraph_5399 : Clause :=
  clause 5399 "79" "9f6987a56e914e45" [
    express .provider .effect .user [.«表列支持七十九种语言翻译»]
      { required := [.«标准会员»] }] (sources := [5375, 3474])

-- 高级 · 高级会员时，平台对应的效果为表列支持七十九种语言翻译
def paragraph_5415 : Clause :=
  clause 5415 "79@5415" "9f6987a56e914e45" [
    express .provider .effect .user [.«表列支持七十九种语言翻译»]
      { required := [.«高级会员»] }] (sources := [5375, 3488])

-- 旗舰 · 旗舰会员时，平台对应的效果为表列支持七十九种语言翻译
def paragraph_5431 : Clause :=
  clause 5431 "79@5431" "9f6987a56e914e45" [
    express .provider .effect .user [.«表列支持七十九种语言翻译»]
      { required := [.«旗舰会员»] }] (sources := [5375, 3506])

-- 功能 · 同声传译对照行
def paragraph_5447 : Clause :=
  clause 5447 "@5447" "fdcf0f569ce71142" [] (reason := "同声传译对照行")

-- 标准 · 标准会员时，平台对应的效果为表内未列支持同声传译
def paragraph_5478 : Clause :=
  clause 5478 "@5478" "f3f3079e2ba8b15c" [
    express .provider .effect .user [.«表内未列支持同声传译»]
      { required := [.«标准会员»] }] (sources := [5447, 3474])

-- 高级 · 高级会员时，平台对应的效果为表列支持同声传译
def paragraph_5480 : Clause :=
  clause 5480 "@5480" "dfa4f46d2b738ef4" [
    express .provider .effect .user [.«表列支持同声传译»]
      { required := [.«高级会员»] }] (sources := [5447, 3488])

-- 旗舰 · 旗舰会员时，平台对应的效果为表列支持同声传译
def paragraph_5482 : Clause :=
  clause 5482 "@5482" "dfa4f46d2b738ef4" [
    express .provider .effect .user [.«表列支持同声传译»]
      { required := [.«旗舰会员»] }] (sources := [5447, 3506])

-- 功能 · 自定义热词对照行
def paragraph_5484 : Clause :=
  clause 5484 "@5484" "05a43aa0921d067f" [] (reason := "自定义热词对照行")

-- 标准 · 标准会员时，平台对应的效果为表内未列支持自定义热词
def paragraph_5506 : Clause :=
  clause 5506 "@5506" "f3f3079e2ba8b15c" [
    express .provider .effect .user [.«表内未列支持自定义热词»]
      { required := [.«标准会员»] }] (sources := [5484, 3474])

-- 高级 · 高级会员时，平台对应的效果为表列支持自定义热词
def paragraph_5508 : Clause :=
  clause 5508 "@5508" "dfa4f46d2b738ef4" [
    express .provider .effect .user [.«表列支持自定义热词»]
      { required := [.«高级会员»] }] (sources := [5484, 3488])

-- 旗舰 · 旗舰会员时，平台对应的效果为表列支持自定义热词
def paragraph_5510 : Clause :=
  clause 5510 "@5510" "dfa4f46d2b738ef4" [
    express .provider .effect .user [.«表列支持自定义热词»]
      { required := [.«旗舰会员»] }] (sources := [5484, 3506])

-- 功能 · 二百多场景模板对照行
def paragraph_5512 : Clause :=
  clause 5512 "@5512" "3dcb71f579b0e011" [] (reason := "二百多场景模板对照行")

-- 标准 · 标准会员时，平台对应的效果为表列支持二百多场景模板
def paragraph_5550 : Clause :=
  clause 5550 "@5550" "9d9f465cbe177a25" [
    express .provider .effect .user [.«表列支持二百多场景模板»]
      { required := [.«标准会员»] }] (sources := [5512, 3474])

-- 高级 · 高级会员时，平台对应的效果为表列支持二百多场景模板
def paragraph_5560 : Clause :=
  clause 5560 "@5560" "9d9f465cbe177a25" [
    express .provider .effect .user [.«表列支持二百多场景模板»]
      { required := [.«高级会员»] }] (sources := [5512, 3488])

-- 旗舰 · 旗舰会员时，平台对应的效果为表列支持二百多场景模板
def paragraph_5570 : Clause :=
  clause 5570 "@5570" "9d9f465cbe177a25" [
    express .provider .effect .user [.«表列支持二百多场景模板»]
      { required := [.«旗舰会员»] }] (sources := [5512, 3506])

-- 功能 · 自定义纪要模板对照行
def paragraph_5580 : Clause :=
  clause 5580 "@5580" "777405b7e52b9dc3" [] (reason := "自定义纪要模板对照行")

-- 标准 · 标准会员时，平台对应的效果为表列支持自定义纪要模板
def paragraph_5611 : Clause :=
  clause 5611 "@5611" "dfa4f46d2b738ef4" [
    express .provider .effect .user [.«表列支持自定义纪要模板»]
      { required := [.«标准会员»] }] (sources := [5580, 3474])

-- 高级 · 高级会员时，平台对应的效果为表列支持自定义纪要模板
def paragraph_5613 : Clause :=
  clause 5613 "@5613" "dfa4f46d2b738ef4" [
    express .provider .effect .user [.«表列支持自定义纪要模板»]
      { required := [.«高级会员»] }] (sources := [5580, 3488])

-- 旗舰 · 旗舰会员时，平台对应的效果为表列支持自定义纪要模板
def paragraph_5615 : Clause :=
  clause 5615 "@5615" "a25a87186d8cc877" [
    express .provider .effect .user [.«表列支持自定义纪要模板»]
      { required := [.«旗舰会员»] }] (sources := [5580, 3506])

-- 基础 · 是否须付费的问答
def paragraph_5628 : Clause :=
  clause 5628 "@5628" "2244a9322ba5f018" [] (reason := "是否须付费的问答")

-- 免费 · 安装QwenNote或安装钉钉时，用户可免费使用标准会员
def paragraph_5694 : Clause :=
  clause 5694 "@5694" "f94261b626165b4d" [
    express .user .permission .provider [.«免费使用标准会员»] { alternatives := [.«安装QwenNote», .«安装钉钉»] },
    express .provider .effect .user [.«每自然月三百分钟及总结分段识别问答»]
      { required := [.«标准会员»] }] (sources := [5628])

-- 升级 · 用户可升级高级或旗舰取得更多用量及进阶功能
def paragraph_5785 : Clause :=
  clause 5785 "@5785" "602f16b08f3d9928" [
    express .user .permission .provider [.«升级高级或旗舰取得更多用量及进阶功能»]]

-- 功能 · 以下依功能类别介绍主要工作流程
def paragraph_5900 : Clause :=
  clause 5900 "@5900" "3330c7ab88dfe8c3" [] (reason := "以下依功能类别介绍主要工作流程")

-- 转写 · 平台对应的效果为提供录音转文字
def paragraph_5935 : Clause :=
  clause 5935 "@5935" "491d0da3d7cb0c91" [
    express .provider .effect .user [.«提供录音转文字»]] (sources := [5900])

-- 语言 · 平台对应的效果为含一百一十八种识别及七十九种翻译
def paragraph_5943 : Clause :=
  clause 5943 "@5943" "a53d6afbeeb723f4" [
    express .provider .effect .user [.«含一百一十八种识别及七十九种翻译»]] (sources := [5900])

-- 辨人 · 平台对应的效果为提供发言人识别
def paragraph_5965 : Clause :=
  clause 5965 "@5965" "ecf479a8e0191ec5" [
    express .provider .effect .user [.«提供发言人识别»]] (sources := [5900])

-- 总结 · 平台对应的效果为提供自动纪要与章节摘要
def paragraph_5976 : Clause :=
  clause 5976 "@5976" "9f7b6fb2e6401b0a" [
    express .provider .effect .user [.«提供自动纪要与章节摘要»]] (sources := [5900])

-- 待办 · 平台对应的效果为自动提取待办
def paragraph_5991 : Clause :=
  clause 5991 "@5991" "f43797ad56f19313" [
    express .provider .effect .user [.«自动提取待办»]] (sources := [5900])

-- 问答 · 平台对应的效果为提供知识问答
def paragraph_6001 : Clause :=
  clause 6001 "@6001" "bb382d81ba8a7ae7" [
    express .provider .effect .user [.«提供知识问答»]] (sources := [5900])

-- 模板 · 平台对应的效果为提供二百多场景模板
def paragraph_6010 : Clause :=
  clause 6010 "@6010" "38a2f9aff49af513" [
    express .provider .effect .user [.«提供二百多场景模板»]] (sources := [5900])

-- 分享 · 用户可导出内容邀请协作链接分享及授权编辑
def paragraph_6024 : Clause :=
  clause 6024 "@6024" "b5022f5bb5c9ec1d" [
    express .user .permission .provider [.«导出内容邀请协作链接分享及授权编辑»]] (sources := [5900])

-- 高级 · 高级会员或旗舰会员时，平台对应的效果为提供实时总结专业热词库及图文总结模板等
def paragraph_6045 : Clause :=
  clause 6045 "@6045" "9cdc70a03be63569" [
    express .provider .effect .user [.«提供实时总结专业热词库及图文总结模板等»]
      { alternatives := [.«高级会员», .«旗舰会员»] }] (sources := [5900])

-- 区别 · 以下按转写时间与AI用量及进阶功能区分
def paragraph_6157 : Clause :=
  clause 6157 "@6157" "c82ba382e623fbe2" [] (reason := "以下按转写时间与AI用量及进阶功能区分")

-- 标准 · 标准会员时，平台对应的效果为免费三百分钟五篇纪要三十次问答
def paragraph_6187 : Clause :=
  clause 6187 "@6187" "72ba3b09dedf050f" [
    express .provider .effect .user [.«免费三百分钟五篇纪要三十次问答»]
      { required := [.«标准会员»] }] (sources := [6157])

-- 高级 · 高级会员时，平台对应的效果为月三千分钟五十篇纪要三百次问答
def paragraph_6245 : Clause :=
  clause 6245 "@6245" "8e44e77c5642e900" [
    express .provider .effect .user [.«月三千分钟五十篇纪要三百次问答»]
      { required := [.«高级会员»] }] (sources := [6157])

-- 旗舰 · 旗舰会员时，平台对应的效果为转写畅用图文及问答不限次数并受旗舰规则约束
def paragraph_6309 : Clause :=
  clause 6309 "@6309" "c3b259627a4d3229" [
    express .provider .effect .user [.«转写畅用图文及问答不限次数并受旗舰规则约束»]
      { required := [.«旗舰会员»] }] (sources := [6157])
    (needs := ["旗舰权益使用规则@AQWNU"])

-- 推荐 · 月需不超三百分钟时，用户被建议可选标准
def paragraph_6373 : Clause :=
  clause 6373 "@6373" "9a902849e3c20f38" [
    express .user .advice .provider [.«可选标准»] { required := [.«月需不超三百分钟»] },
    express .user .advice .provider [.«建议高级»] { required := [.«月需超三百通常不超三千»] },
    express .user .advice .provider [.«倾向旗舰»] { required := [.«高频大量转写»] }]

-- 优惠 · 以下为年付相对月付的展示比较
def paragraph_6505 : Clause :=
  clause 6505 "@6505" "0af3dfa234f37bd1" [] (reason := "以下为年付相对月付的展示比较")

-- 高级 · 平台对应的效果为列高级年五百九十九月五十九折月约四十九点九年省约百分之十五点四
def paragraph_6519 : Clause :=
  clause 6519 "@6519" "acf3f731d0a4393e" [
    express .provider .effect .user [.«列高级年五百九十九月五十九折月约四十九点九年省约百分之十五点四»]] (sources := [6505])

-- 旗舰 · 平台对应的效果为列旗舰年一千一百九十九月一百一十九折月约九十九点九年省约百分之十六
def paragraph_6573 : Clause :=
  clause 6573 "@6573" "ed17cf967d191733" [
    express .provider .effect .user [.«列旗舰年一千一百九十九月一百一十九折月约九十九点九年省约百分之十六»]] (sources := [6505])

-- 推荐 · 用户被建议短期或不确定可月付长期稳定年付较优惠
def paragraph_6628 : Clause :=
  clause 6628 "@6628" "b7305c8d44878cf6" [
    express .user .advice .provider [.«短期或不确定可月付长期稳定年付较优惠»]]

-- 年付 · 个人会员时，用户可随时在应用升级为年付
def paragraph_6678 : Clause :=
  clause 6678 "@6678" "1a9f5196c9226fd1" [
    express .user .permission .provider [.«随时在应用升级为年付»] { required := [.«个人会员»] }]

-- 额度 · 双方对应的效果为剩余转写时长不结转
def paragraph_6764 : Clause :=
  clause 6764 "@6764" "a365f06531fae0fd" [
    express .parties .effect .provider [.«剩余转写时长不结转»]]

-- 标准 · 标准会员时，平台对应的效果为自然月一日恢复三百分钟不结转
def paragraph_6783 : Clause :=
  clause 6783 "@6783" "3edce65cfef33260" [
    express .provider .effect .user [.«自然月一日恢复三百分钟不结转»]
      { required := [.«标准会员»] }] (sources := [6764])

-- 高级 · 高级会员时，平台对应的效果为每权益周期三千分钟不结转
def paragraph_6822 : Clause :=
  clause 6822 "@6822" "df8ac59a34a74cd7" [
    express .provider .effect .user [.«每权益周期三千分钟不结转»] { required := [.«高级会员»] }] (sources := [6764])

-- 旗舰 · 旗舰会员时，平台对应的效果为每日上限二十四小时零点恢复
def paragraph_6862 : Clause :=
  clause 6862 "@6862" "faf49226aab32ca8" [
    express .provider .effect .user [.«每日上限二十四小时零点恢复»]
      { required := [.«旗舰会员»] }] (sources := [6764])
    (needs := ["旗舰权益使用规则@AQWNU"])

-- 硬件 · 获硬件额外赠时时，平台对应的效果为赠送时长不结转自然月一日恢复
def paragraph_6913 : Clause :=
  clause 6913 "@6913" "7c6fd13d7b5e8612" [
    express .provider .effect .user [.«赠送时长不结转自然月一日恢复»]
      { required := [.«获硬件额外赠时»] }] (sources := [6764])

-- 标准 · 标准会员时，平台对应的效果为自然月一日重置
def paragraph_7024 : Clause :=
  clause 7024 "@7024" "12cb5c256e44ae6e" [
    express .provider .effect .user [.«自然月一日重置»] { required := [.«标准会员»] }]

-- 高级 · 高级会员时，平台对应的效果为按开通日对应权益周期重置
def paragraph_7047 : Clause :=
  clause 7047 "@7047" "4e7e32496e1175e7" [
    express .provider .effect .user [.«按开通日对应权益周期重置»] { required := [.«高级会员»] }]

-- 详情 · 用户可在应用权益页查具体重置时间
def paragraph_7119 : Clause :=
  clause 7119 "@7119" "81acf469bee27085" [
    express .user .permission .provider [.«在应用权益页查具体重置时间»]]

-- 旗舰 · 旗舰会员时，平台对应的效果为每日零点恢复
def paragraph_7150 : Clause :=
  clause 7150 "@7150" "6434efef913bdc2e" [
    express .provider .effect .user [.«每日零点恢复»] { required := [.«旗舰会员»] }]

-- 录音 · 双方对应的效果为额度仅供语音转写
def paragraph_7242 : Clause :=
  clause 7242 "@7242" "c01f0adb177ba617" [
    express .parties .effect .provider [.«额度仅供语音转写»]]

-- 用尽 · 转写额度用尽时，用户可继续录音导入音频及管理既有内容
def paragraph_7261 : Clause :=
  clause 7261 "@7261" "92397cc3d5b4c611" [
    express .user .permission .provider [.«继续录音导入音频及管理既有内容»] { required := [.«转写额度用尽»] },
    express .user .effect .provider [.«新记录暂不能完成文字转写»] { required := [.«转写额度用尽»] }]

-- 恢复 · 下一计费周期且额度已重置时，平台对应的效果为自动恢复转写
def paragraph_7308 : Clause :=
  clause 7308 "@7308" "2e6b5a0bb0425ac1" [
    express .provider .effect .user [.«自动恢复转写»] { required := [.«下一计费周期且额度已重置»] },
    express .user .permission .provider [.«升级取得更高额度»]]

-- 绑定 · 双方对应的效果为付费权益绑定个人账号不绑特定设备
def paragraph_7421 : Clause :=
  clause 7421 "@7421" "10abff16188273f2" [
    express .parties .effect .provider [.«付费权益绑定个人账号不绑特定设备»]]

-- 共用 · 同一账号时，用户可跨手机电脑及硬件使用
def paragraph_7444 : Clause :=
  clause 7444 "@7444" "e2b06c353041cf68" [
    express .user .permission .provider [.«跨手机电脑及硬件使用»] { required := [.«同一账号»] },
    express .parties .effect .provider [.«多设备共享账号额度»] { required := [.«同一账号»] }]

-- 赠送 · 获硬件额外赠时时，平台对应的效果为发给设备所绑个人账号
def paragraph_7496 : Clause :=
  clause 7496 "@7496" "ad9568396d22d915" [
    express .provider .effect .user [.«发给设备所绑个人账号»] { required := [.«获硬件额外赠时»] },
    express .user .permission .provider [.«配合会员额度使用»] { required := [.«获硬件额外赠时»] }]

-- 变更 · 变更套餐时，用户应在应用内操作
def paragraph_7588 : Clause :=
  clause 7588 "@7588" "716e869edaf79751" [
    express .user .duty .provider [.«在应用内操作»] { required := [.«变更套餐»] }]

-- 入口 · 变更套餐时，用户被建议打开设备设置
def paragraph_7616 : Clause :=
  clause 7616 "@7616" "1df6f61b539e5c7e" [
    express .user .advice .provider [.«打开设备设置»] { required := [.«变更套餐»] }] (sources := [7588])

-- 权益 · 变更套餐时，用户被建议进入我的权益
def paragraph_7626 : Clause :=
  clause 7626 "@7626" "f157e9405ff9b9b5" [
    express .user .advice .provider [.«进入我的权益»] { required := [.«变更套餐»] }] (sources := [7588])

-- 续费 · 变更套餐时，用户被建议点击续费或升级
def paragraph_7636 : Clause :=
  clause 7636 "@7636" "65570bb04dd65d0e" [
    express .user .advice .provider [.«点击续费或升级»] { required := [.«变更套餐»] }] (sources := [7588])

-- 说明 · 双方适用顺序为升级权益时间和计费依购买确认页
def paragraph_7647 : Clause :=
  clause 7647 "@7647" "1fd572662c212f2e" [
    express .parties .priority .provider [.«升级权益时间和计费依购买确认页»]
      (takesPriority := ["购买确认页面"])]
    (needs := ["购买确认页面"])

-- 降级 · 需要降级时，用户可先关自动续费期满再选版本
def paragraph_7682 : Clause :=
  clause 7682 "@7682" "425d16092ac61320" [
    express .user .permission .provider [.«先关自动续费期满再选版本»] { required := [.«需要降级»] }]

-- 渠道 · 苹果商店购买且变更套餐时，用户应通过原购买渠道变更
def paragraph_7723 : Clause :=
  clause 7723 "@7723" "793a81fc86ace9ae" [
    express .user .duty .provider [.«通过原购买渠道变更»] { required := [.«苹果商店购买», .«变更套餐»] },
    express .parties .effect .provider [.«不同平台订阅不能转移转换»]]

-- 取消 · 取消订阅的提问
def paragraph_7841 : Clause :=
  clause 7841 "@7841" "68afd66b133d3dde" [] (reason := "取消订阅的提问")

-- 固定 · 固定期限会员时，双方对应的效果为期满自然结束
def paragraph_7849 : Clause :=
  clause 7849 "@7849" "1b7f704b925d0dee" [
    express .parties .effect .provider [.«期满自然结束»] { required := [.«固定期限会员»] },
    express .parties .effect .provider [.«不续期»]
      { required := [.«固定期限会员»],
        excluded := [.«再次购买»] }] (sources := [7841])

-- 连续 · 连续包月且拟停续费时，用户应下次扣款前关闭自动续费
def paragraph_7905 : Clause :=
  clause 7905 "@7905" "e1374891a827f6ab" [
    express .user .duty .provider [.«下次扣款前关闭自动续费»]
      { required := [.«连续包月», .«拟停续费»] }] (sources := [7841])

-- 管理 · 连续包月时，用户可经设备设置权益订单列表续费管理进入
def paragraph_7935 : Clause :=
  clause 7935 "@7935" "95f43d2093e0539d" [
    express .user .permission .provider [.«经设备设置权益订单列表续费管理进入»]
      { required := [.«连续包月»] }] (sources := [7905])

-- 提示 · 已进管理页时，用户被建议按提示关闭自动续费
def paragraph_7961 : Clause :=
  clause 7961 "@7961" "06ad137e4b0f2b5a" [
    express .user .advice .provider [.«按提示关闭自动续费»] { required := [.«已进管理页»] }] (sources := [7905])

-- 停扣 · 关闭自动续费时，双方对应的效果为停止后续扣款且当期已付权益持续至期末
def paragraph_7981 : Clause :=
  clause 7981 "@7981" "51623f0a174b9416" [
    express .parties .effect .provider [.«停止后续扣款且当期已付权益持续至期末»] { required := [.«关闭自动续费»] },
    express .user .permission .provider [.«查看具体到期时间»]] (sources := [7905])

-- 退款 · 退款政策的提问
def paragraph_8049 : Clause :=
  clause 8049 "@8049" "9fb1c328ea04a855" [] (reason := "退款政策的提问")

-- 客服 · 拟申请退款时，用户被建议联系千问办公客服
def paragraph_8058 : Clause :=
  clause 8058 "@8058" "0fe5542757bdedbf" [
    express .user .advice .provider [.«联系千问办公客服»] { required := [.«拟申请退款»] },
    express .provider .effect .user [.«按申请时有效退款政策审核»]
      { required := [.«申请退款»] }] (sources := [8049])
    (needs := ["申请时有效退款政策"])

-- 苹果 · 苹果商店购买时，第三方对应的效果为苹果负责退款处理
def paragraph_8098 : Clause :=
  clause 8098 "@8098" "0ae354ba38a571f3" [
    express .external .effect .user [.«苹果负责退款处理»] { required := [.«苹果商店购买»] },
    express .user .duty .external [.«联系苹果支持»]
      { required := [.«苹果商店购买», .«拟申请退款»] }] (sources := [8049])

def agreement : Agreement where
  version := "alibaba-qwennote-subscription-cn-f068afa9cad4fd10"
  operator := "QwenNote 官网会员方案说明，记录页面展示及问答。交易条件依适用协议与订购凭证"
  clauses := [
    paragraph_196, paragraph_275, paragraph_293, paragraph_342,
    paragraph_345, paragraph_362, paragraph_422, paragraph_523,
    paragraph_608, paragraph_685, paragraph_974, paragraph_1235,
    paragraph_1346, paragraph_1430, paragraph_1496, paragraph_1562,
    paragraph_1621, paragraph_1633, paragraph_1652, paragraph_1730,
    paragraph_1837, paragraph_1926, paragraph_2007, paragraph_2131,
    paragraph_2231, paragraph_2342, paragraph_2404, paragraph_2455,
    paragraph_2501, paragraph_2514, paragraph_2533, paragraph_2596,
    paragraph_2725, paragraph_2763, paragraph_2795, paragraph_2919,
    paragraph_3013, paragraph_3123, paragraph_3217, paragraph_3292,
    paragraph_3322, paragraph_3463, paragraph_3474, paragraph_3488,
    paragraph_3506, paragraph_3525, paragraph_3549, paragraph_3619,
    paragraph_3687, paragraph_3742, paragraph_3766, paragraph_3827,
    paragraph_3885, paragraph_3897, paragraph_3914, paragraph_3970,
    paragraph_4023, paragraph_4035, paragraph_4301, paragraph_4377,
    paragraph_4448, paragraph_4519, paragraph_4767, paragraph_4822,
    paragraph_4872, paragraph_4919, paragraph_5014, paragraph_5073,
    paragraph_5127, paragraph_5182, paragraph_5210, paragraph_5212,
    paragraph_5214, paragraph_5216, paragraph_5248, paragraph_5250,
    paragraph_5252, paragraph_5254, paragraph_5283, paragraph_5285,
    paragraph_5287, paragraph_5289, paragraph_5321, paragraph_5339,
    paragraph_5357, paragraph_5375, paragraph_5399, paragraph_5415,
    paragraph_5431, paragraph_5447, paragraph_5478, paragraph_5480,
    paragraph_5482, paragraph_5484, paragraph_5506, paragraph_5508,
    paragraph_5510, paragraph_5512, paragraph_5550, paragraph_5560,
    paragraph_5570, paragraph_5580, paragraph_5611, paragraph_5613,
    paragraph_5615, paragraph_5628, paragraph_5694, paragraph_5785,
    paragraph_5900, paragraph_5935, paragraph_5943, paragraph_5965,
    paragraph_5976, paragraph_5991, paragraph_6001, paragraph_6010,
    paragraph_6024, paragraph_6045, paragraph_6157, paragraph_6187,
    paragraph_6245, paragraph_6309, paragraph_6373, paragraph_6505,
    paragraph_6519, paragraph_6573, paragraph_6628, paragraph_6678,
    paragraph_6764, paragraph_6783, paragraph_6822, paragraph_6862,
    paragraph_6913, paragraph_7024, paragraph_7047, paragraph_7119,
    paragraph_7150, paragraph_7242, paragraph_7261, paragraph_7308,
    paragraph_7421, paragraph_7444, paragraph_7496, paragraph_7588,
    paragraph_7616, paragraph_7626, paragraph_7636, paragraph_7647,
    paragraph_7682, paragraph_7723, paragraph_7841, paragraph_7849,
    paragraph_7905, paragraph_7935, paragraph_7961, paragraph_7981,
    paragraph_8049, paragraph_8058, paragraph_8098]

end Lean4Terms.Corporations.Alibaba.QwenNote.CN.Subscription.Observed20261220Hf068afa9
