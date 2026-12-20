import Lean4Terms.Domains.Terms.Agreement

namespace Lean4Terms.Corporations.Alibaba.QwenWork.CN.Voiceprint.Updated20260826H109ec28b

open Lean4Terms.Agreements

-- 服务 · 双方对应的效果为适用钉钉AI听记智能工牌QwenNote应用及Eva等区分说话人功能
def paragraph_70 : Clause :=
  clause 70 "1" "9c8213961ba06397" [
    express .parties .effect .provider [.«适用钉钉AI听记智能工牌QwenNote应用及Eva等区分说话人功能»],
    express .parties .priority .provider [.«适用场景入口关闭方式依各产品页面»] (takesPriority := ["第一部分第1项"]),
    express .user .effect .provider [.«了解所需并授权相应收用»] { required := [.«同意声纹规则»] },
    express .user .duty .provider [.«使用前读懂同意特别是加粗部分»]] (needs := ["第一部分第1项"])

-- 范围 · 双方对应的效果为未尽通用内容依钉钉隐私权政策
def paragraph_390 : Clause :=
  clause 390 "2" "305b9c2f8412a3ff" [
    express .parties .effect .provider [.«未尽通用内容依钉钉隐私权政策»]] (needs := ["钉钉隐私权政策@ADPZ"])

-- 启用 · 组织或团队已开启声纹且本人主动开启声纹时，用户可使用声纹识别
def paragraph_572 : Clause :=
  clause 572 "1@572" "a4419efdaa329ea4" [
    express .user .permission .provider [.«使用声纹识别»] { required := [.«组织或团队已开启声纹», .«本人主动开启声纹»] },
    express .user .permission .provider [.«手动标记发言人»] { required := [.«听记所有者»] },
    express .user .permission .otherUser [.«联系所有者修改»] { required := [.«手动标记发言人有异议»] }]

-- 比对 · 启用声纹服务时，平台对应的效果为从历史后续会议或朗读选段提取标注声纹特征
def paragraph_769 : Clause :=
  clause 769 "2@769" "f8e5981b6d6f34a7" [
    express .provider .effect .user [.«从历史后续会议或朗读选段提取标注声纹特征»] { required := [.«启用声纹服务»] },
    express .user .duty .provider [.«同意收集语音提取声纹供比对»] { required := [.«使用声纹服务»] },
    express .provider .possibility .user [.«在本人或他人录音会议纪要中比对»] { required := [.«启用声纹服务»] }]

-- 显示 · 启用声纹服务且适用录音场景时，平台对应的效果为匹配验证并写入展示发言人标注
def paragraph_979 : Clause :=
  clause 979 "3" "4be71067c36802f8" [
    express .provider .effect .user [.«匹配验证并写入展示发言人标注»] { required := [.«启用声纹服务», .«适用录音场景»] },
    express .provider .disclaimer .user [.«完全准确保证»],
    express .parties .effect .provider [.«纪要可见依所有者及分享设置»] { required := [.«可分享协作文档»] },
    express .otherUser .effect .user [.«可见发言人标注»] { required := [.«有权查看纪要», .«可分享协作文档»] }]

-- 隔离 · 处理声纹信息时，平台应仅关联本人钉钉账号用于本人或他人录音识别、加密存储特征并隔离真实身份
def paragraph_1236 : Clause :=
  clause 1236 "4" "b460413b3c8e3a36" [
    express .provider .duty .user [.«仅关联本人钉钉账号用于本人或他人录音识别», .«加密存储特征并隔离真实身份»]
      { required := [.«处理声纹信息»] }]

-- 撤回 · 启用声纹服务时，平台应为本目的定期更新声纹
def paragraph_1347 : Clause :=
  clause 1347 "5" "3ff35f247ce4a4a5" [
    express .provider .duty .user [.«为本目的定期更新声纹»] { required := [.«启用声纹服务»] },
    express .user .permission .provider [.«通过关闭服务或注销钉钉撤回声纹授权»],
    express .provider .duty .user [.«删除声纹特征»] { required := [.«已撤回声纹授权»] },
    express .parties .effect .provider [.«不影响既往基于同意的处理»] { required := [.«已撤回声纹授权»] }]

-- 更新 · 平台对应的效果为按业务需要优化功能
def paragraph_1487 : Clause :=
  clause 1487 "6" "f235d5a4afaf7b19" [
    express .provider .effect .user [.«按业务需要优化功能»],
    express .provider .duty .user [.«更新规则告知»] { required := [.«个人信息处理变化»] },
    express .provider .duty .user [.«更显著通知»] { required := [.«重大变更»] },
    express .parties .effect .provider [.«公布日起生效»],
    express .user .permission .provider [.«停止使用»] { required := [.«不同意更新»] }]

-- 安全 · 平台应依规则及隐私政策保护信息
def paragraph_1605 : Clause :=
  clause 1605 "6@1605" "cee7ff3e484fbdd8" [
    express .provider .duty .user [.«依规则及隐私政策保护信息»]] (needs := ["钉钉隐私权政策@ADPZ"])

def agreement : Agreement where
  version := "alibaba-qwenwork-voiceprint-cn-109ec28b850e8c33"
  operator := "钉钉科技有限公司、钉钉（中国）信息技术有限公司"
  clauses := [
    paragraph_70, paragraph_390, paragraph_572, paragraph_769,
    paragraph_979, paragraph_1236, paragraph_1347, paragraph_1487,
    paragraph_1605]

end Lean4Terms.Corporations.Alibaba.QwenWork.CN.Voiceprint.Updated20260826H109ec28b
