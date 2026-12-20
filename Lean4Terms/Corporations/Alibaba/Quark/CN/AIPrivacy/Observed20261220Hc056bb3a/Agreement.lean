import Lean4Terms.Domains.Terms.Agreement

namespace Lean4Terms.Corporations.Alibaba.Quark.CN.AIPrivacy.Observed20261220Hc056bb3a

open Lean4Terms.Agreements

-- 范围 · 生成式服务处理说明覆盖手机网页PC小程序H5及其他形态
def paragraph_58 : Clause :=
  clause 58 "@58" "029a9279e0dff50b" [] (reason := "生成式服务处理说明覆盖手机网页PC小程序H5及其他形态")

-- 功能 · 同意本规则时，用户对应的效果为仅了解同意按场景实现功能处理而非启用即处理全部信息
def paragraph_195 : Clause :=
  clause 195 "@195" "03ce69a127e0651d" [
    express .user .effect .provider [.«仅了解同意按场景实现功能处理而非启用即处理全部信息»] { required := [.«同意本规则»] }]

-- 衔接 · 具体功能目的范围方法及转移以本规则说明，客服争议安全权利存储等适用基本政策
def paragraph_292 : Clause :=
  clause 292 "@292" "1530080091c03418" [
    express .parties .effect .provider [.«未尽事宜依基本功能隐私政策»]] (needs := ["基本功能隐私政策@AKD"])

-- 说明 · 平台应逐功能说明所收信息及拒绝不影响的情形
def paragraph_495 : Clause :=
  clause 495 "@495" "c38ad7e65630aac2" [
    express .provider .duty .user [.«逐功能说明所收信息及拒绝不影响的情形»],
    express .user .possibility .provider [.«无法使用特定功能»] { required := [.«拒供部分信息»] }]

-- 账号 · 使用夸克AI时，用户应注册登录并用手机完成核验
def paragraph_638 : Clause :=
  clause 638 "@638" "25757323f3c6110f" [
    express .user .duty .provider [.«注册登录并用手机完成核验»] { required := [.«使用夸克AI»] },
    express .user .duty .provider [.«阅读同意用户协议与基本政策账号条款»]
      { required := [.«注册登录夸克账号»] }]
    (needs := ["用户协议@AKK", "基本功能隐私政策@AKD"])

-- 视频 · 授权且使用AI总结或课件时，平台对应的效果为收集处理选定视频特征并生成分析总结课件等
def paragraph_796 : Clause :=
  clause 796 "@796" "e70a02fa69a98df0" [
    express .provider .effect .user [.«收集处理选定视频特征并生成分析总结课件等»] { required := [.«授权», .«使用AI总结或课件»] }]

-- 听记 · 授权且使用AI听记时，平台对应的效果为处理音频识别声纹区分说话人并显示
def paragraph_928 : Clause :=
  clause 928 "@928" "06f1ac5e3f23fd2c" [
    express .provider .effect .user [.«处理音频识别声纹区分说话人并显示»] { required := [.«授权», .«使用AI听记»] },
    express .provider .ban .user [.«将声纹特征关联身份信息»] { required := [.«使用AI听记»] },
    express .provider .effect .user [.«收集视频提取转换文本供智能总结»] { required := [.«使用AI听记»] }]

-- 照片 · 网盘图片智能搜索时，平台对应的效果为向量存储分析并把照片转机器可读信息
def paragraph_1087 : Clause :=
  clause 1087 "@1087" "155279b7ca6ab136" [
    express .provider .effect .user [.«向量存储分析并把照片转机器可读信息»] { required := [.«网盘图片智能搜索»] },
    express .provider .ban .user [.«直接处理照片», .«读取存储个人和隐私信息»] { required := [.«网盘图片智能搜索»] }]

-- 答疑 · 授权且使用拍照答疑时，平台对应的效果为处理上传资料题目文字图片生成解答并据反馈调整
def paragraph_1230 : Clause :=
  clause 1230 "3.1" "80af6ae156f874bb" [
    express .provider .effect .user [.«处理上传资料题目文字图片生成解答并据反馈调整»] { required := [.«授权», .«使用拍照答疑»] },
    express .provider .effect .user [.«需相机和相册读取权限»] { required := [.«答疑上传图片»] },
    express .provider .possibility .user [.«收集交互数据仅改进服务算法»] { required := [.«为优化答疑体验»] }]

-- 建议 · 使用拍照答疑时，平台可能猜测掌握或复习需求
def paragraph_1431 : Clause :=
  clause 1431 "@1431" "786b28df0cc21f2c" [
    express .provider .possibility .user [.«猜测掌握或复习需求»] { required := [.«使用拍照答疑»] },
    express .provider .effect .user [.«收集分析历史主动输入文字图片语音供个性化建议与资源»] { required := [.«使用拍照答疑»] },
    express .provider .ban .user [.«将历史主动输入用于其他目的»] { required := [.«使用拍照答疑»] }]

-- 作文 · 授权且使用AI写作文时，平台对应的效果为收集题目要求或待润色作文生成文章
def paragraph_1554 : Clause :=
  clause 1554 "@1554" "88cd4533a12b9fc8" [
    express .provider .effect .user [.«收集题目要求或待润色作文生成文章»] { required := [.«授权», .«使用AI写作文»] }]

-- 喵拍 · 授权且使用喵拍时，平台对应的效果为处理拍摄上传照片生成个性写真形象等
def paragraph_1645 : Clause :=
  clause 1645 "@1645" "023eaf0484002fc9" [
    express .provider .effect .user [.«处理拍摄上传照片生成个性写真形象等»] { required := [.«授权», .«使用喵拍»] },
    express .provider .effect .user [.«请求相机或相册读写授权»] { required := [.«使用喵拍»] },
    express .user .effect .provider [.«无法使用相关功能»] { required := [.«使用喵拍», .«拒绝授权»] }]

-- 健康 · 授权且使用健康助手时，平台对应的效果为收集输入文本生成诊断建议回答
def paragraph_1776 : Clause :=
  clause 1776 "@1776" "400e86cef36e86ae" [
    express .provider .effect .user [.«收集输入文本生成诊断建议回答»] { required := [.«授权», .«使用健康助手»] }]

-- 对话 · 用户可通过对话框交互并评价输出
def paragraph_1865 : Clause :=
  clause 1865 "@1865" "d68a8ed4953ff51a" [
    express .user .permission .provider [.«通过对话框交互并评价输出»],
    express .provider .effect .user [.«收集主动输入供交互输出»] { required := [.«使用CueMe»] },
    express .provider .effect .user [.«收集评价含报错原因供改进输出»] { required := [.«评价CueMe输出»] }]

-- 历史 · 使用CueMe时，平台对应的效果为记录对话及主题供连续体验和质量
def paragraph_2020 : Clause :=
  clause 2020 "@2020" "5590640e60f79a1c" [
    express .provider .effect .user [.«记录对话及主题供连续体验和质量»] { required := [.«使用CueMe»] },
    express .user .permission .provider [.«查找管理问答历史»]
      { required := [.«使用CueMe»],
        excluded := [.«已删除历史»] }] (sources := [1865])

-- 演示 · 授权且使用AI演示时，平台对应的效果为收集输入文本生成演示文稿
def paragraph_2120 : Clause :=
  clause 2120 "@2120" "2773b97d807d3b98" [
    express .provider .effect .user [.«收集输入文本生成演示文稿»] { required := [.«授权», .«使用AI演示»] }]

-- 简历 · 简历助手拍摄上传文档建简历时，平台对应的效果为请求相机或相册读写授权
def paragraph_2233 : Clause :=
  clause 2233 "@2233" "ab4a2d6ff1d3a174" [
    express .provider .effect .user [.«请求相机或相册读写授权»] { required := [.«简历助手拍摄上传文档建简历»] },
    express .user .effect .provider [.«无法使用相关功能»] { required := [.«简历助手拍摄上传文档建简历», .«拒绝授权»] }]

-- 填写 · 新建或编辑简历时，用户可在线自选填写基本信息
def paragraph_2304 : Clause :=
  clause 2304 "@2304" "695f2cd996dc895e" [
    express .user .permission .provider [.«在线自选填写基本信息»] { required := [.«新建或编辑简历»] }]

-- 基本 · 新建或编辑简历时，用户可填头像姓名出生年月性别电话邮箱民族城市政治面貌婚姻状况
def paragraph_2353 : Clause :=
  clause 2353 "1)" "35d85d2319791476" [
    express .user .permission .provider [.«填头像姓名出生年月性别电话邮箱民族城市政治面貌婚姻状况»]
      { required := [.«新建或编辑简历»] }] (sources := [2304])

-- 意向 · 新建或编辑简历时，用户可填岗位城市类型薪资
def paragraph_2404 : Clause :=
  clause 2404 "2)" "231249f535f5e642" [
    express .user .permission .provider [.«填岗位城市类型薪资»]
      { required := [.«新建或编辑简历»] }] (sources := [2304])

-- 教育 · 新建或编辑简历时，用户可填学校学历起止时间统招学院课程
def paragraph_2432 : Clause :=
  clause 2432 "3)" "e64e5956ca345858" [
    express .user .permission .provider [.«填学校学历起止时间统招学院课程»]
      { required := [.«新建或编辑简历»] }] (sources := [2304])

-- 工作 · 新建或编辑简历时，用户可填公司职位部门在职时间工作内容
def paragraph_2471 : Clause :=
  clause 2471 "4)" "38524430047730a1" [
    express .user .permission .provider [.«填公司职位部门在职时间工作内容»]
      { required := [.«新建或编辑简历»] }] (sources := [2304])

-- 项目 · 新建或编辑简历时，用户可填项目名职务时间描述
def paragraph_2517 : Clause :=
  clause 2517 "5)" "b5b2c2a2a89495a6" [
    express .user .permission .provider [.«填项目名职务时间描述»]
      { required := [.«新建或编辑简历»] }] (sources := [2304])

-- 实习 · 新建或编辑简历时，用户可填公司岗位部门时间和实习描述
def paragraph_2558 : Clause :=
  clause 2558 "6)" "38be3c37db095df6" [
    express .user .permission .provider [.«填公司岗位部门时间和实习描述»]
      { required := [.«新建或编辑简历»] }] (sources := [2304])

-- 证书 · 新建或编辑简历时，用户可填奖励资格与获得时间
def paragraph_2604 : Clause :=
  clause 2604 "7)" "38a113e9e598801d" [
    express .user .permission .provider [.«填奖励资格与获得时间»]
      { required := [.«新建或编辑简历»] }] (sources := [2304])

-- 技能 · 新建或编辑简历时，用户可填技能名称描述熟练度
def paragraph_2623 : Clause :=
  clause 2623 "8)" "cc7ce43b142bea34" [
    express .user .permission .provider [.«填技能名称描述熟练度»]
      { required := [.«新建或编辑简历»] }] (sources := [2304])

-- 兴趣 · 新建或编辑简历时，用户可填兴趣爱好
def paragraph_2646 : Clause :=
  clause 2646 "9)" "3fadb25f0b805d35" [
    express .user .permission .provider [.«填兴趣爱好»] { required := [.«新建或编辑简历»] }] (sources := [2304])

-- 评价 · 新建或编辑简历时，用户可填自我评价
def paragraph_2654 : Clause :=
  clause 2654 "10)" "dca8128665aa64e0" [
    express .user .permission .provider [.«填自我评价»] { required := [.«新建或编辑简历»] }] (sources := [2304])

-- 用途 · 用户可自选填写所列简历信息
def paragraph_2663 : Clause :=
  clause 2663 "10)@2663" "d6b470b2bfd198e5" [
    express .user .permission .provider [.«自选填写所列简历信息»],
    express .provider .ban .user [.«向任何个人用户展示简历信息»] { excluded := [.«主动下载后分享或发送第三方»] },
    express .provider .ban .user [.«用于无关简历创建的其他用途»] { excluded := [.«用户同意»] }] (sources := [2304])

-- 润色 · 平台可能由受托技术商提供部分简历润色功能
def paragraph_2766 : Clause :=
  clause 2766 "@2766" "b9b1837c682cbf23" [
    express .provider .possibility .user [.«由受托技术商提供部分简历润色功能»],
    express .user .permission .provider [.«输入履历意向等生成规范表述»] { required := [.«自选简历润色»] }]

-- 委托 · 委托技术商处理数据时，平台应与技术商约定目的期限处理方式种类保护措施和权责、监督处理确保安全和无未授权他用
def paragraph_2871 : Clause :=
  clause 2871 "@2871" "a2ae7d1398c6126e" [
    express .provider .duty .user [.«与技术商约定目的期限处理方式种类保护措施和权责», .«监督处理确保安全和无未授权他用»]
      { required := [.«委托技术商处理数据»] }]

-- 扫描 · 使用扫描王智能编辑时，用户应上传文件照片或调用相机拍摄
def paragraph_3008 : Clause :=
  clause 3008 "@3008" "4d07132db151ca4a" [
    express .user .duty .provider [.«上传文件照片或调用相机拍摄»] { required := [.«使用扫描王智能编辑»] },
    express .provider .effect .user [.«收集处理文件照片按选择删除修改复制»] { required := [.«使用扫描王智能编辑», .«授权»] },
    express .provider .effect .user [.«请求相机或相册读写授权»] { required := [.«使用扫描王智能编辑»] },
    express .user .effect .provider [.«无法使用相关功能»] { required := [.«使用扫描王智能编辑», .«拒绝授权»] }]

-- 排错 · 使用夸克智能时，平台可能结合日志设备提交信息评价反馈分析排错
def paragraph_3171 : Clause :=
  clause 3171 "@3171" "040a5d857a9b4294" [
    express .provider .possibility .user [.«结合日志设备提交信息评价反馈分析排错»] { required := [.«使用夸克智能»] },
    express .provider .ban .user [.«将排错信息用于其他目的»] { required := [.«使用夸克智能»] }]

-- 新增 · 平台对应的效果为依需求更新功能
def paragraph_3345 : Clause :=
  clause 3345 "@3345" "15618daab21592e9" [
    express .provider .effect .user [.«依需求更新功能»],
    express .provider .duty .user [.«收集前详细说明目的方式范围»] { required := [.«使用未列明功能», .«拟收集个人信息»] }]

-- 政策 · 平台应依本规则和基本功能政策收集存储保护使用信息
def paragraph_3444 : Clause :=
  clause 3444 "@3444" "86ff33c3146bafe2" [
    express .provider .duty .user [.«依本规则和基本功能政策收集存储保护使用信息»]] (needs := ["基本功能隐私政策@AKD"])

def agreement : Agreement where
  version := "alibaba-quark-aiprivacy-cn-c056bb3a508e0c10"
  operator := "广州市动悦信息技术有限公司"
  clauses := [
    paragraph_58, paragraph_195, paragraph_292, paragraph_495,
    paragraph_638, paragraph_796, paragraph_928, paragraph_1087,
    paragraph_1230, paragraph_1431, paragraph_1554, paragraph_1645,
    paragraph_1776, paragraph_1865, paragraph_2020, paragraph_2120,
    paragraph_2233, paragraph_2304, paragraph_2353, paragraph_2404,
    paragraph_2432, paragraph_2471, paragraph_2517, paragraph_2558,
    paragraph_2604, paragraph_2623, paragraph_2646, paragraph_2654,
    paragraph_2663, paragraph_2766, paragraph_2871, paragraph_3008,
    paragraph_3171, paragraph_3345, paragraph_3444]

end Lean4Terms.Corporations.Alibaba.Quark.CN.AIPrivacy.Observed20261220Hc056bb3a
