import Lean4Terms.Domains.Terms.Agreement

namespace Lean4Terms.Corporations.Alibaba.Qwen.CN.Model.Observed20261220H1c72df91

open Lean4Terms.Agreements

-- 阅读 · 用户被建议使用前阅读算法与备案信息
def paragraph_43 : Clause :=
  clause 43 "@43" "495b4449858466c6" [
    express .user .advice .provider [.«使用前阅读算法与备案信息»]]

-- 算法 · 达摩院交互式多能型合成
def paragraph_154 : Clause :=
  clause 154 "@154" "112ee9d0a38b1c05" [] (reason := "达摩院交互式多能型合成")

-- 原理 · 预训练与语义理解支持文本及多模态任务
def paragraph_173 : Clause :=
  clause 173 "@173" "8f0d8dd9e25df862" [] (reason := "预训练与语义理解支持文本及多模态任务")

-- 输入 · 文本代码图片音频视频或办公文档
def paragraph_412 : Clause :=
  clause 412 "1" "a222fee0fdd65ee6" [] (reason := "文本代码图片音频视频或办公文档")

-- 筛选 · 平台对应的效果为安全过滤输入
def paragraph_462 : Clause :=
  clause 462 "2" "bbc55d811dc0ebe6" [
    express .provider .effect .user [.«安全过滤输入»],
    express .provider .effect .user [.«不生成数据直接返回安全结果»] { required := [.«输入安全筛选未通过»] }]

-- 生成 · 输入安全筛选通过时，平台对应的效果为按指令生成对应模态输出
def paragraph_511 : Clause :=
  clause 511 "3" "2fc3d3777d1ed474" [
    express .provider .effect .user [.«按指令生成对应模态输出»]
      { required := [.«输入安全筛选通过»] }] (sources := [462])

-- 返回 · 已生成输出时，平台对应的效果为安全过滤输出
def paragraph_576 : Clause :=
  clause 576 "4" "0262d0cbaacd377e" [
    express .provider .effect .user [.«安全过滤输出»] { required := [.«已生成输出»] },
    express .provider .effect .user [.«返回结果»] { required := [.«输出安全筛选通过»] }]

-- 处理 · 需要后处理时，平台可能后处理裁剪缩放调分辨率等
def paragraph_609 : Clause :=
  clause 609 "5" "e72cf1fc1e657fc1" [
    express .provider .possibility .user [.«后处理裁剪缩放调分辨率等»] { required := [.«需要后处理»] }]

-- 继续 · 下一轮回到用户输入
def paragraph_685 : Clause :=
  clause 685 "6" "b1f53fd49f6be0f5" [] (reason := "下一轮回到用户输入")

-- 场景 · 创作翻译合成与办公
def paragraph_705 : Clause :=
  clause 705 "6@705" "fa5f53a08fe2e2d2" [] (reason := "创作翻译合成与办公")

-- 目的 · 多模态输入输出支持办公与知识获取
def paragraph_751 : Clause :=
  clause 751 "6@751" "c33566722ebfe2d3" [] (reason := "多模态输入输出支持办公与知识获取")

-- 算法号 · 给出算法备案编号
def paragraph_946 : Clause :=
  clause 946 "6@946" "a168c0a4e2e0bb57" [] (reason := "给出算法备案编号")

-- 列举 · 以下分列两模型
def paragraph_986 : Clause :=
  clause 986 "@986" "5b149677ad8ad874" [] (reason := "以下分列两模型")

-- 千问 · 通义千问大模型
def paragraph_997 : Clause :=
  clause 997 "二.(一)" "7a839603c7e8ba4f" [] (reason := "通义千问大模型")

-- 单位 · 备案单位为阿里巴巴达摩院杭州公司
def paragraph_1013 : Clause :=
  clause 1013 "@1013" "4c4498248c3a3fb6" [] (reason := "备案单位为阿里巴巴达摩院杭州公司")

-- 模型号 · 给出通义千问备案编号
def paragraph_1036 : Clause :=
  clause 1036 "@1036" "901d1fb7805e6413" [] (reason := "给出通义千问备案编号")

-- 万相 · 另列通义万相
def paragraph_1076 : Clause :=
  clause 1076 "二.(二)" "24edf47bc5e6b97d" [] (reason := "另列通义万相")

-- 单位 · 万相备案单位为上海魔搭
def paragraph_1089 : Clause :=
  clause 1089 "@1089" "7b76181a43a13da0" [] (reason := "万相备案单位为上海魔搭")

-- 模型号 · 给出通义万相备案编号
def paragraph_1105 : Clause :=
  clause 1105 "@1105" "3f72e52083879083" [] (reason := "给出通义万相备案编号")

-- 服务 · 下列为应用登记信息
def paragraph_1158 : Clause :=
  clause 1158 "@1158" "1f8f3fbf061808d6" [] (reason := "下列为应用登记信息")

-- 应用 · 登记名为通义
def paragraph_1178 : Clause :=
  clause 1178 "@1178" "8bca909ff44bc783" [] (reason := "登记名为通义")

-- 单位 · 登记人为上海智信普惠
def paragraph_1184 : Clause :=
  clause 1184 "@1184" "8e27264ae78bee27" [] (reason := "登记人为上海智信普惠")

-- 上线 · 给出应用上线编号
def paragraph_1202 : Clause :=
  clause 1202 "@1202" "44b12f0087349ac8" [] (reason := "给出应用上线编号")

-- 登记 · 仅为应用登记时间
def paragraph_1237 : Clause :=
  clause 1237 "@1237" "f4a8cbfa6c6ed7a0" [] (reason := "仅为应用登记时间")

-- 风险 · 网络数据与个人信息风险仍存
def paragraph_1269 : Clause :=
  clause 1269 "@1269" "7c35d2c9163a37ec" [] (reason := "网络数据与个人信息风险仍存")

-- 局限 · 平台可能回复不准不当或引起反感
def paragraph_1464 : Clause :=
  clause 1464 "1@1464" "2f1e108cb8e9f6a0" [
    express .provider .possibility .user [.«回复不准不当或引起反感»],
    express .provider .effect .user [.«不代表公司观点»]]

-- 影响 · 涉及个人的输出，排除人工审核时，用户不得用于对该人有潜在法律或实质影响的决策
def paragraph_1529 : Clause :=
  clause 1529 "2@1529" "94f2543420a93394" [
    express .user .ban .provider [.«用于对该人有潜在法律或实质影响的决策»]
      { required := [.«涉及个人的输出»],
        excluded := [.«人工审核»] }]

-- 反馈 · 平台对应的效果为自动过滤并必要人工复查
def paragraph_1615 : Clause :=
  clause 1615 "3@1615" "e4219919c7a14d00" [
    express .provider .effect .user [.«自动过滤并必要人工复查»],
    express .provider .possibility .user [.«输出含虚假偏见等瑕疵»],
    express .user .advice .provider [.«避免诱导等手段生成侵权内容»],
    express .user .permission .provider [.«反馈问题输出»],
    express .provider .duty .user [.«及时处理并优化模型»] { required := [.«收到虚假不合理偏见涉嫌侵权等反馈»] }]

-- 训练 · 排除用户同意时，平台不得向任何人披露个人信息
def paragraph_1852 : Clause :=
  clause 1852 "4@1852" "4879fbd38ea6fa58" [
    express .provider .ban .user [.«向任何人披露个人信息»] { excluded := [.«用户同意»] },
    express .provider .possibility .user [.«用主动输入及对应回复训练»]
      { required := [.«安全加密处理», .«严格去标识», .«无法重新识别特定个人»] },
    express .user .permission .provider [.«联系平台»] { required := [.«不希望用于训练»] }]

-- 标识 · 任何人不得技术删除篡改隐匿深度合成标识
def paragraph_2021 : Clause :=
  clause 2021 "5@2021" "a484b010853ac4c2" [
    express .anyone .ban .provider [.«技术删除篡改隐匿深度合成标识»]]

-- 联系 · 用户可反馈建议疑问求助
def paragraph_2078 : Clause :=
  clause 2078 "@2078" "de5291a812f7753e" [
    express .user .permission .provider [.«反馈建议疑问求助»]]

-- 手机 · 用户可头像客服中心在线服务反馈
def paragraph_2132 : Clause :=
  clause 2132 "@2132" "9a35d33be29896a7" [
    express .user .permission .provider [.«头像客服中心在线服务反馈»]] (sources := [2078])

-- 邮箱 · 用户可经服务邮箱反馈
def paragraph_2162 : Clause :=
  clause 2162 "@2162" "99a3f84153706ecf" [
    express .user .permission .provider [.«经服务邮箱反馈»]] (sources := [2078])

def agreement : Agreement where
  version := "alibaba-qwen-model-cn-1c72df913bfdea0a"
  operator := "上海智信普惠科技有限公司（由千问主协议指向）"
  clauses := [
    paragraph_43, paragraph_154, paragraph_173, paragraph_412,
    paragraph_462, paragraph_511, paragraph_576, paragraph_609,
    paragraph_685, paragraph_705, paragraph_751, paragraph_946,
    paragraph_986, paragraph_997, paragraph_1013, paragraph_1036,
    paragraph_1076, paragraph_1089, paragraph_1105, paragraph_1158,
    paragraph_1178, paragraph_1184, paragraph_1202, paragraph_1237,
    paragraph_1269, paragraph_1464, paragraph_1529, paragraph_1615,
    paragraph_1852, paragraph_2021, paragraph_2078, paragraph_2132,
    paragraph_2162]

end Lean4Terms.Corporations.Alibaba.Qwen.CN.Model.Observed20261220H1c72df91
