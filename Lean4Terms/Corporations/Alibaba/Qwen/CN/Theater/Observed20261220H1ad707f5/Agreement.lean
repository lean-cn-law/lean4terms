import Lean4Terms.Domains.Terms.Agreement

namespace Lean4Terms.Corporations.Alibaba.Qwen.CN.Theater.Observed20261220H1ad707f5

open Lean4Terms.Agreements

-- 欢迎 · 面向千问用户
def paragraph_39 : Clause :=
  clause 39 "@39" "f7b6550784cea34d" [] (reason := "面向千问用户")

-- 创建 · 用户可初次录音录像生成分身、输入提示在视频使用定制形象
def paragraph_59 : Clause :=
  clause 59 "@59" "58a4f08f91872188" [
    express .user .permission .provider [.«初次录音录像生成分身», .«输入提示在视频使用定制形象»]]

-- 设置 · 分身创建成功时，用户可选择仅自己或向所有人开放
def paragraph_141 : Clause :=
  clause 141 "@141" "0671e12cb8f31c63" [
    express .user .permission .provider [.«选择仅自己或向所有人开放»] { required := [.«分身创建成功»] }]

-- 视频 · 用户被建议使用前了解视频生成注意事项
def paragraph_194 : Clause :=
  clause 194 "@194" "8e9d0d27dcf3593c" [
    express .user .advice .provider [.«使用前了解视频生成注意事项»]]

-- 提示 · 用户应确保提示及素材不含违法色情暴恐政治敏感或违背公序内容
def paragraph_265 : Clause :=
  clause 265 "1(1)" "a2a1ca8476de14b8" [
    express .user .duty .provider [.«确保提示及素材不含违法色情暴恐政治敏感或违背公序内容»]]

-- 权利 · 用户应确保素材有权使用且不侵害著作肖像名誉等权益
def paragraph_324 : Clause :=
  clause 324 "1(2)" "3f42937d8280a703" [
    express .user .duty .provider [.«确保素材有权使用且不侵害著作肖像名誉等权益»]]

-- 新闻 · 用户不得生成虚假时政社会新闻或谣言
def paragraph_387 : Clause :=
  clause 387 "2(1)" "2c18c0495bcfe089" [
    express .user .ban .provider [.«生成虚假时政社会新闻或谣言»]]

-- 冒用 · 排除合法授权时，用户不得提示词仿真人形象声音
def paragraph_422 : Clause :=
  clause 422 "2(2)" "d6167611aec38570" [
    express .user .ban .provider [.«提示词仿真人形象声音»]
      { excluded := [.«合法授权»] } (ways := [.make, .induce])]

-- 权益 · 用户不得生成侮辱诽谤侵犯隐私内容
def paragraph_477 : Clause :=
  clause 477 "2(3)" "1cb53e62e63869b1" [
    express .user .ban .provider [.«生成侮辱诽谤侵犯隐私内容»]]

-- 标识 · 用户不得技术去除视频自动显隐标识
def paragraph_509 : Clause :=
  clause 509 "2(4)" "54788e7d7b68be6c" [
    express .user .ban .provider [.«技术去除视频自动显隐标识»]]

-- 面部 · 使用小剧场视频生成时，平台对应的效果为收集上传视频照片并加密传云处理
def paragraph_551 : Clause :=
  clause 551 "3" "9919c2ae28c3dab1" [
    express .provider .effect .user [.«收集上传视频照片并加密传云处理»] { required := [.«使用小剧场视频生成»] },
    express .provider .ban .user [.«提取可供识别身份的面部特征», .«将面部特征绑定账号»],
    express .provider .duty .user [.«自动删除面部特征数据»] { required := [.«小剧场视频生成完毕»] },
    express .provider .ban .user [.«用于其他识别验证或无关场景», .«用于人脸识别技术训练通用人脸模型»]
      { excluded := [.«用户明确授权»] }]

-- 控制 · 用户可自主管理信息使用方式与范围
def paragraph_759 : Clause :=
  clause 759 "4" "7f114ac3380b86de" [
    express .user .permission .provider [.«自主管理信息使用方式与范围»]]

-- 管理 · 用户可随时更新分身使用权限
def paragraph_813 : Clause :=
  clause 813 "4(1)" "bf6d21af04884153" [
    express .user .permission .provider [.«随时更新分身使用权限»]]

-- 通知 · 他人用本人分身生成内容时，平台对应的效果为生成内容对形象本人可见
def paragraph_848 : Clause :=
  clause 848 "@848" "506291781710f9ce" [
    express .provider .effect .user [.«生成内容对形象本人可见»] { required := [.«他人用本人分身生成内容»] },
    express .provider .duty .user [.«及时消息通知»] { required := [.«他人用本人分身生成内容»] }]

-- 设置 · 不希望他人使用时，用户可个人头像菜单将形象权限设仅自己
def paragraph_919 : Clause :=
  clause 919 "@919" "c3d91ddaa75d0bc6" [
    express .user .permission .provider [.«个人头像菜单将形象权限设仅自己»] { required := [.«不希望他人使用»] }]

-- 影响 · 删除已录制分身或调整形象权限时，平台对应的效果为仅影响后续操作、不影响已生成视频
def paragraph_1020 : Clause :=
  clause 1020 "@1020" "437b61d7d7982541" [
    express .provider .effect .user [.«仅影响后续操作», .«不影响已生成视频»]
      { alternatives := [.«删除已录制分身», .«调整形象权限»] }]

-- 公开 · 选择公开发布小剧场视频时，其他用户可翻拍该公开视频
def paragraph_1081 : Clause :=
  clause 1081 "4(2)" "ec847f19b925fca7" [
    express .otherUser .permission .user [.«翻拍该公开视频»] { required := [.«选择公开发布小剧场视频»] },
    express .user .possibility .provider [.«分身出现在他人创作中»] { required := [.«选择公开发布小剧场视频»] }]

-- 查看 · 用户可始终查看他人用本人形象生成的内容
def paragraph_1175 : Clause :=
  clause 1175 "@1175" "8c37510b03504eaa" [
    express .user .permission .provider [.«始终查看他人用本人形象生成的内容»]] (sources := [1081])

-- 反馈 · 不满意使用情况时，用户可随时反馈
def paragraph_1198 : Clause :=
  clause 1198 "@1198" "543a926d4d5843bf" [
    express .user .permission .provider [.«随时反馈»] { required := [.«不满意使用情况»] }] (sources := [1081])

-- 翻拍 · 形象权限设为仅自己时，平台对应的效果为已发布视频不再支持他人翻拍
def paragraph_1220 : Clause :=
  clause 1220 "@1220" "522c4de8479919a1" [
    express .provider .effect .user [.«已发布视频不再支持他人翻拍»]
      { required := [.«形象权限设为仅自己»] }] (sources := [1081])

-- 局限 · 平台可能物理逻辑细节瑕疵或幻觉
def paragraph_1265 : Clause :=
  clause 1265 "5" "0f9d02beb33c8353" [
    express .provider .possibility .user [.«物理逻辑细节瑕疵或幻觉»],
    express .provider .effort .user [.«最大努力避免瑕疵»]]

-- 政策 · 用户应遵守使用政策
def paragraph_1357 : Clause :=
  clause 1357 "6" "105ba665c5235830" [
    express .user .duty .provider [.«遵守使用政策»]] (needs := ["使用政策@AQS"])

-- 致谢 · 鼓励创作
def paragraph_1409 : Clause :=
  clause 1409 "6@1409" "8c59d79a8076d859" [] (reason := "鼓励创作")

-- 署名 · 千问团队
def paragraph_1433 : Clause :=
  clause 1433 "6@1433" "448a5f0b7905b01f" [] (reason := "千问团队")

def agreement : Agreement where
  version := "alibaba-qwen-theater-cn-1ad707f5e23b729f"
  operator := "上海智信普惠科技有限公司（由千问主协议指向）"
  clauses := [
    paragraph_39, paragraph_59, paragraph_141, paragraph_194,
    paragraph_265, paragraph_324, paragraph_387, paragraph_422,
    paragraph_477, paragraph_509, paragraph_551, paragraph_759,
    paragraph_813, paragraph_848, paragraph_919, paragraph_1020,
    paragraph_1081, paragraph_1175, paragraph_1198, paragraph_1220,
    paragraph_1265, paragraph_1357, paragraph_1409, paragraph_1433]

end Lean4Terms.Corporations.Alibaba.Qwen.CN.Theater.Observed20261220H1ad707f5
