import Lean4Terms.Domains.Terms.Agreement

namespace Lean4Terms.Corporations.Alibaba.DingTalk.CN.Algorithms.Observed20261220Hcf2a8782

open Lean4Terms.Agreements

-- 说明 · 为知情列算法原理目的及机制
def paragraph_29 : Clause :=
  clause 29 "@29" "01733cba5ad9681e" [] (reason := "为知情列算法原理目的及机制")

-- 范围 · 双方对应的效果为涵盖钉钉网页客户端小程序及后续形态
def paragraph_124 : Clause :=
  clause 124 "@124" "0c4e8488bec9a20d" [
    express .parties .effect .provider [.«涵盖钉钉网页客户端小程序及后续形态»]]

-- 翻译 · 钉钉翻译
def paragraph_177 : Clause :=
  clause 177 "@177" "a3107a3c55c5923c" [] (reason := "钉钉翻译")

-- 原理 · 使用翻译时，平台对应的效果为深度学习对收发内容切分翻译复合生成文字
def paragraph_189 : Clause :=
  clause 189 "@189" "eb72bb9fc60e8779" [
    express .provider .effect .user [.«深度学习对收发内容切分翻译复合生成文字»]
      { required := [.«使用翻译»] }] (sources := [177])

-- 机制 · 长按选中文本翻译时，平台对应的效果为按语义切分翻译生成并在译文下标阿里AI翻译
def paragraph_271 : Clause :=
  clause 271 "@271" "2f240acd54a6a7a9" [
    express .provider .effect .user [.«按语义切分翻译生成并在译文下标阿里AI翻译»] { required := [.«长按选中文本翻译»] },
    express .provider .effect .user [.«不支持翻译未主动选中内容»],
    express .provider .duty .user [.«依法及时拦截等处置»] { required := [.«翻译内容违反法规»] }] (sources := [177])

-- 场景 · 双方对应的效果为涵盖即时通讯及钉闪会纪要翻译
def paragraph_442 : Clause :=
  clause 442 "@442" "51ca9b8c237039ba" [
    express .parties .effect .provider [.«涵盖即时通讯及钉闪会纪要翻译»]] (sources := [177])

-- 目的 · 双方对应的效果为翻译提高沟通效率
def paragraph_472 : Clause :=
  clause 472 "@472" "d2a859cef60852b3" [
    express .parties .effect .provider [.«翻译提高沟通效率»]] (sources := [177])

-- 备案 · 以该段备案编号核对翻译算法
def paragraph_495 : Clause :=
  clause 495 "@495" "129e567199fbdbd0" [] (reason := "以该段备案编号核对翻译算法")

-- 识别 · 图像提取文字
def paragraph_527 : Clause :=
  clause 527 "@527" "6082b718e4b5a1b0" [] (reason := "图像提取文字")

-- 原理 · 使用识图时，平台对应的效果为处理收发图片转为可编辑文字
def paragraph_543 : Clause :=
  clause 543 "@543" "554b18bba31e133f" [
    express .provider .effect .user [.«处理收发图片转为可编辑文字»] { required := [.«使用识图»] }] (sources := [527])

-- 机制 · 长按图片选择识别时，平台对应的效果为云端识别提取图片文字并在框底标服务来自达摩院
def paragraph_612 : Clause :=
  clause 612 "@612" "743a852792590a0b" [
    express .provider .effect .user [.«云端识别提取图片文字并在框底标服务来自达摩院»] { required := [.«长按图片选择识别»] },
    express .user .permission .provider [.«复制粘贴已识别文字»],
    express .provider .effect .user [.«不支持识别未主动选中图片»],
    express .provider .duty .user [.«依法及时拦截等处置»] { required := [.«图片文字违反法规»] }] (sources := [527])

-- 场景 · 双方对应的效果为即时通讯识别文字
def paragraph_848 : Clause :=
  clause 848 "@848" "4d57448aa87b1fde" [
    express .parties .effect .provider [.«即时通讯识别文字»]] (sources := [527])

-- 目的 · 双方对应的效果为快速提取图片文字
def paragraph_867 : Clause :=
  clause 867 "@867" "2c238105c8f8a9b4" [
    express .parties .effect .provider [.«快速提取图片文字»]] (sources := [527])

-- 备案 · 以该段备案编号核对图像识别
def paragraph_889 : Clause :=
  clause 889 "@889" "529c44a0b9a86afe" [] (reason := "以该段备案编号核对图像识别")

-- 语音 · 语音识别
def paragraph_921 : Clause :=
  clause 921 "@921" "c74a33f76a67a8db" [] (reason := "语音识别")

-- 原理 · 使用语音识别时，平台对应的效果为将收发语音消息转为文字
def paragraph_935 : Clause :=
  clause 935 "@935" "4faaa54624c9e612" [
    express .provider .effect .user [.«将收发语音消息转为文字»] { required := [.«使用语音识别»] }] (sources := [921])

-- 机制 · 本段处置对象写为图片文字，同时检验依本段语境指转出文字的读法
def paragraph_996 : Clause :=
  clause 996 "@996" "de5c1032e261b8d4" [
    express .provider .effect .user [.«提取声学特征解码评分取最高文本标DAMO语音识别»] { required := [.«长按语音消息转文字»] },
    express .provider .effect .user [.«不支持识别未主动选中语音消息»],
    express .provider .duty .user [.«依法及时拦截等处置»]
      { required := [.«图片文字违反法规»] } (reading := .imageLiteral),
    express .provider .duty .user [.«依法及时拦截等处置»]
      { required := [.«语音转出文字违反法规»] } (reading := .convertedSpeech)] (sources := [921])

-- 场景 · 双方对应的效果为即时通讯语音转写
def paragraph_1200 : Clause :=
  clause 1200 "@1200" "9b0594b368647131" [
    express .parties .effect .provider [.«即时通讯语音转写»]] (sources := [921])

-- 目的 · 双方对应的效果为便于不便听取者及听障人士沟通
def paragraph_1221 : Clause :=
  clause 1221 "@1221" "65ba4b57f6f2d1d5" [
    express .parties .effect .provider [.«便于不便听取者及听障人士沟通»]] (sources := [921])

-- 备案 · 以该段备案编号核对语音识别
def paragraph_1264 : Clause :=
  clause 1264 "@1264" "81292643cb365556" [] (reason := "以该段备案编号核对语音识别")

-- 推荐 · 信息流
def paragraph_1296 : Clause :=
  clause 1296 "@1296" "9958b434be60c547" [] (reason := "信息流")

-- 原理 · 信息流推荐时，平台对应的效果为收用浏览记录结合设备服务日志基础资料组织行业角色等预测群体偏好匹配内容服务
def paragraph_1311 : Clause :=
  clause 1311 "@1311" "d53edce61201309f" [
    express .provider .effect .user [.«收用浏览记录结合设备服务日志基础资料组织行业角色等预测群体偏好匹配内容服务»]
      { required := [.«信息流推荐»] }] (sources := [1296])

-- 排序 · 信息流推荐时，平台对应的效果为群体预测排序实时反馈优化并引入多样化
def paragraph_1448 : Clause :=
  clause 1448 "@1448" "bfa367f85ec11094" [
    express .provider .effect .user [.«群体预测排序实时反馈优化并引入多样化»] { required := [.«信息流推荐»] },
    express .user .permission .provider [.«推荐管理屏蔽相应内容服务», .«隐私设置关闭个性化内容推荐»]] (sources := [1296])

-- 场景 · 双方对应的效果为看看信息流展示
def paragraph_1687 : Clause :=
  clause 1687 "@1687" "af10ab780ce91a14" [
    express .parties .effect .provider [.«看看信息流展示»]] (sources := [1296])

-- 目的 · 双方对应的效果为展示内容或服务信息
def paragraph_1716 : Clause :=
  clause 1716 "@1716" "9f9fac74b8f5ec56" [
    express .parties .effect .provider [.«展示内容或服务信息»]] (sources := [1296])

-- 备案 · 以该段备案编号核对推荐
def paragraph_1734 : Clause :=
  clause 1734 "@1734" "b6504a094b8a0c3a" [] (reason := "以该段备案编号核对推荐")

-- 安全 · 内容安全
def paragraph_1766 : Clause :=
  clause 1766 "@1766" "03094a92a74c9ea4" [] (reason := "内容安全")

-- 原理 · 内容安全处理时，平台对应的效果为样本模型识别处置文本图片音视频等以防范违法侵权信息发布传播
def paragraph_1780 : Clause :=
  clause 1780 "@1780" "68e9b352e6e4f9b7" [
    express .provider .effect .user [.«样本模型识别处置文本图片音视频等以防范违法侵权信息发布传播»]
      { required := [.«内容安全处理»] }] (sources := [1766])

-- 审核 · 内容安全处理时，平台对应的效果为接入数据分类模型分风险置信度再审核处置决策
def paragraph_1932 : Clause :=
  clause 1932 "@1932" "d69e35c40bb736cc" [
    express .provider .effect .user [.«接入数据分类模型分风险置信度再审核处置决策»] { required := [.«内容安全处理»] },
    express .provider .effect .user [.«算法直接完成审核»] { required := [.«高置信度»] },
    express .provider .effect .user [.«引入人工审核»] { required := [.«低置信度»] }] (sources := [1766])

-- 目的 · 双方对应的效果为及时发现处置违法及违反公德公序良俗内容
def paragraph_2099 : Clause :=
  clause 2099 "@2099" "c830fb41547efbe5" [
    express .parties .effect .provider [.«及时发现处置违法及违反公德公序良俗内容»]] (sources := [1766])

-- 备案 · 以该段备案编号核对内容安全
def paragraph_2138 : Clause :=
  clause 2138 "@2138" "c9253b3e58a582bf" [] (reason := "以该段备案编号核对内容安全")

-- 客服 · 智能客服
def paragraph_2170 : Clause :=
  clause 2170 "@2170" "d9b6bc1444caac5f" [] (reason := "智能客服")

-- 原理 · 使用智能客服时，平台对应的效果为依据咨询内容及知识库自然语言定位方案并通过历史统计预测后续问题
def paragraph_2184 : Clause :=
  clause 2184 "@2184" "0167c0e25ceefaeb" [
    express .provider .effect .user [.«依据咨询内容及知识库自然语言定位方案并通过历史统计预测后续问题»]
      { required := [.«使用智能客服»] }] (sources := [2170])

-- 抽样 · 经客服咨询且已去标识化且无法识别用户身份时，平台对应的效果为按问题抽样用于智能客服模型训练
def paragraph_2306 : Clause :=
  clause 2306 "@2306" "5f74b35f341d6761" [
    express .provider .effect .user [.«按问题抽样用于智能客服模型训练»]
      { required := [.«经客服咨询», .«已去标识化», .«无法识别用户身份»] },
    express .provider .duty .user [.«显著提示»] { required := [.«使用智能客服»] },
    express .provider .effect .user [.«依使用情况改进客服质量»]
      { required := [.«使用智能客服»] }] (sources := [2170])

-- 目的 · 双方对应的效果为加快响应咨询
def paragraph_2444 : Clause :=
  clause 2444 "@2444" "f8f644ba19569aa2" [
    express .parties .effect .provider [.«加快响应咨询»]] (sources := [2170])

-- 备案 · 以该段备案编号核对智能客服
def paragraph_2468 : Clause :=
  clause 2468 "@2468" "49f35c70480c2a3b" [] (reason := "以该段备案编号核对智能客服")

-- 纪要 · 会议纪要
def paragraph_2500 : Clause :=
  clause 2500 "@2500" "11c49e795f43eb01" [] (reason := "会议纪要")

-- 原理 · 平台可能基于应用会议智能生成纪要
def paragraph_2518 : Clause :=
  clause 2518 "@2518" "92546c5e36938360" [
    express .provider .possibility .user [.«基于应用会议智能生成纪要»]] (sources := [2500])

-- 机制 · 使用钉钉会议时，平台可能会议语音转写输入算法总结反馈
def paragraph_2583 : Clause :=
  clause 2583 "@2583" "9dd2bec574dd96b7" [
    express .provider .possibility .user [.«会议语音转写输入算法总结反馈»]
      { required := [.«使用钉钉会议»] }] (sources := [2500])

-- 目的 · 双方对应的效果为提升协同办公学习效率
def paragraph_2682 : Clause :=
  clause 2682 "@2682" "99ad945d4062f506" [
    express .parties .effect .provider [.«提升协同办公学习效率»]] (sources := [2500])

-- 备案 · 以该段备案编号核对会议纪要
def paragraph_2728 : Clause :=
  clause 2728 "@2728" "43d8faf97b06cafc" [] (reason := "以该段备案编号核对会议纪要")

-- 助理 · 智能生成
def paragraph_2760 : Clause :=
  clause 2760 "@2760" "c07f623becc1ec14" [] (reason := "智能生成")

-- 输入 · 已创建助理时，用户可输入文字图片语音指令
def paragraph_2778 : Clause :=
  clause 2778 "@2778" "48ae47c5b054ca54" [
    express .user .permission .provider [.«输入文字图片语音指令»] { required := [.«已创建助理»] },
    express .provider .possibility .user [.«经预处理生成文字图片代码用于问答摘要创作生图或执行任务»]
      { required := [.«指令已预处理»] }] (sources := [2760])

-- 机制 · 已创建助理且输入指令时，平台可能识别指令预处理深度合成生成并反馈图文
def paragraph_2948 : Clause :=
  clause 2948 "@2948" "ded70c29e62ac635" [
    express .provider .possibility .user [.«识别指令预处理深度合成生成并反馈图文»]
      { required := [.«已创建助理», .«输入指令»] },
    express .provider .possibility .user [.«用生成代码链接软件执行请假待办日程等任务»]
      { required := [.«已生成代码»] }] (sources := [2760])

-- 目的 · 双方对应的效果为提升协同办公学习效率
def paragraph_3105 : Clause :=
  clause 3105 "@3105" "fa106e87fe57c1c0" [
    express .parties .effect .provider [.«提升协同办公学习效率»]] (sources := [2760])

-- 备案 · 以该段备案编号核对助理
def paragraph_3152 : Clause :=
  clause 3152 "@3152" "f5e7571c12368105" [] (reason := "以该段备案编号核对助理")

-- 文档 · 文档生成合成
def paragraph_3184 : Clause :=
  clause 3184 "@3184" "acb8533c54f71b3b" [] (reason := "文档生成合成")

-- 原理 · 使用文档助理时，平台可能按文字图片生成文字图片思维导图演示文稿等供选择
def paragraph_3204 : Clause :=
  clause 3204 "@3204" "8ca734e1752d9e82" [
    express .provider .possibility .user [.«按文字图片生成文字图片思维导图演示文稿等供选择»]
      { required := [.«使用文档助理»] }] (sources := [3184])

-- 机制 · 已开启文档助理并输入自然语言指令时，平台对应的效果为预处理指令传大模型处理后展示结果
def paragraph_3332 : Clause :=
  clause 3332 "@3332" "690a3bed8cb6b0ce" [
    express .provider .effect .user [.«预处理指令传大模型处理后展示结果»] { required := [.«已开启文档助理并输入自然语言指令»] },
    express .provider .duty .user [.«在生成内容下方标明AI生成»]
      { required := [.«展示文档生成结果»] }] (sources := [3184])

-- 目的 · 双方对应的效果为提升文档编辑创作办公学习效率
def paragraph_3475 : Clause :=
  clause 3475 "@3475" "769f9a0be7496d61" [
    express .parties .effect .provider [.«提升文档编辑创作办公学习效率»]] (sources := [3184])

-- 备案 · 以该段备案编号核对文档
def paragraph_3523 : Clause :=
  clause 3523 "@3523" "c480ab7e932eac5a" [] (reason := "以该段备案编号核对文档")

-- 名称 · 独立备案名称为钉钉AI助理
def paragraph_3569 : Clause :=
  clause 3569 "@3569" "1876f7786249a680" [] (reason := "独立备案名称为钉钉AI助理")

-- 编号 · 以该段备案编号与各算法备案分别核对
def paragraph_3581 : Clause :=
  clause 3581 "@3581" "148730d33c6a8f61" [] (reason := "以该段备案编号与各算法备案分别核对")

def agreement : Agreement where
  version := "alibaba-dingtalk-algorithms-cn-cf2a87828917d8ce"
  operator := "钉钉服务提供者。独立应用引此说明共享算法，不能据此认定清单内每个使用场景均已在该端部署"
  clauses := [
    paragraph_29, paragraph_124, paragraph_177, paragraph_189,
    paragraph_271, paragraph_442, paragraph_472, paragraph_495,
    paragraph_527, paragraph_543, paragraph_612, paragraph_848,
    paragraph_867, paragraph_889, paragraph_921, paragraph_935,
    paragraph_996, paragraph_1200, paragraph_1221, paragraph_1264,
    paragraph_1296, paragraph_1311, paragraph_1448, paragraph_1687,
    paragraph_1716, paragraph_1734, paragraph_1766, paragraph_1780,
    paragraph_1932, paragraph_2099, paragraph_2138, paragraph_2170,
    paragraph_2184, paragraph_2306, paragraph_2444, paragraph_2468,
    paragraph_2500, paragraph_2518, paragraph_2583, paragraph_2682,
    paragraph_2728, paragraph_2760, paragraph_2778, paragraph_2948,
    paragraph_3105, paragraph_3152, paragraph_3184, paragraph_3204,
    paragraph_3332, paragraph_3475, paragraph_3523, paragraph_3569,
    paragraph_3581]

end Lean4Terms.Corporations.Alibaba.DingTalk.CN.Algorithms.Observed20261220Hcf2a8782
