import Lean4Terms.Domains.Terms.Agreement

namespace Lean4Terms.Corporations.Alibaba.DingTalk.US.Voiceprint.Effective20250828Hd7ebc6ae

open Lean4Terms.Agreements

-- 日期 · 2025年8月28日生效
def paragraph_109 : Clause :=
  clause 109 "@109" "c89b357a30ba15a3" [] (reason := "2025年8月28日生效")

-- 服务 · 双方对应的效果为声纹识别服务信息收用依本规则
def paragraph_164 : Clause :=
  clause 164 "1.1" "44861a25826ad6e9" [
    express .parties .effect .provider [.«声纹识别服务信息收用依本规则»],
    express .user .effect .provider [.«了解所需并授权相应收用»] { required := [.«同意声纹规则»] },
    express .user .duty .provider [.«使用前读懂同意特别是加粗部分»]]

-- 语言 · 语言版本不一致时，双方适用顺序为简体中文优先
def paragraph_906 : Clause :=
  clause 906 "1.1@906" "511e3e5f52cd058e" [
    express .parties .priority .provider [.«简体中文优先»]
      { required := [.«语言版本不一致»] }
      (takesPriority := ["第1部分多语声明"])]
    (needs := ["第1部分多语声明"])

-- 其他 · 双方对应的效果为未尽通用内容依钉钉隐私权政策
def paragraph_1092 : Clause :=
  clause 1092 "1.2" "3306f4fb22961128" [
    express .parties .effect .provider [.«未尽通用内容依钉钉隐私权政策»]] (needs := ["钉钉隐私权政策@ADPC"])

-- 启用 · 听记所属组织已开启声纹且本人主动开启声纹时，用户可使用声纹识别
def paragraph_1787 : Clause :=
  clause 1787 "2.1" "d18a4fa4b776ff43" [
    express .user .permission .provider [.«使用声纹识别»] { required := [.«听记所属组织已开启声纹», .«本人主动开启声纹»] },
    express .user .permission .provider [.«手动标记发言人»] { required := [.«听记所有者»] },
    express .user .permission .otherUser [.«联系所有者修改»] { required := [.«手动标记发言人有异议»] }]

-- 比对 · 启用声纹服务时，平台对应的效果为从历史后续会议或朗读选段提取标注声纹特征
def paragraph_2477 : Clause :=
  clause 2477 "2.2" "eaddaafd7ba07a84" [
    express .provider .effect .user [.«从历史后续会议或朗读选段提取标注声纹特征»] { required := [.«启用声纹服务»] },
    express .user .duty .provider [.«同意收集语音提取声纹供比对»] { required := [.«使用声纹服务»] }]

-- 识别 · 启用声纹服务，参加启用听记的会议或本人录音或同组织他人录音时，平台对应的效果为匹配验证并写入展示发言人标注
def paragraph_3031 : Clause :=
  clause 3031 "2.3" "57f3310de88fc261" [
    express .provider .effect .user [.«匹配验证并写入展示发言人标注»]
      { required := [.«启用声纹服务»],
        alternatives := [.«参加启用听记的会议», .«本人录音», .«同组织他人录音»] },
    express .provider .effort .user [.«改进识别准确度»],
    express .provider .disclaimer .user [.«完全准确保证»]]

-- 隔离 · 处理声纹信息时，平台应仅关联钉钉账号用于听记识别、加密存储特征并隔离真实身份
def paragraph_3540 : Clause :=
  clause 3540 "2.4" "907b6b94fbeb36ba" [
    express .provider .duty .user [.«仅关联钉钉账号用于听记识别», .«加密存储特征并隔离真实身份»] { required := [.«处理声纹信息»] },
    express .provider .ban .user [.«直接关联声纹特征与真实身份»] { required := [.«处理声纹信息»] }]

-- 撤回 · 启用声纹服务时，平台应为本目的定期更新声纹
def paragraph_4096 : Clause :=
  clause 4096 "2.5" "7e1a4e7fbcb7aa01" [
    express .provider .duty .user [.«为本目的定期更新声纹»] { required := [.«启用声纹服务»] },
    express .user .permission .provider [.«通过关闭服务或注销钉钉撤回声纹授权»],
    express .provider .duty .user [.«删除声纹特征»] { required := [.«已撤回声纹授权»] },
    express .parties .effect .provider [.«不影响既往基于同意的处理»] { required := [.«已撤回声纹授权»] }]

-- 更新 · 平台可能按业务需要优化功能
def paragraph_4695 : Clause :=
  clause 4695 "2.6" "767456dcc1ab273b" [
    express .provider .possibility .user [.«按业务需要优化功能»],
    express .provider .duty .user [.«更新规则告知»] { required := [.«个人信息处理变化»] },
    express .provider .duty .user [.«更显著通知»] { required := [.«重大变更»] },
    express .parties .effect .provider [.«公布日起生效»],
    express .user .permission .provider [.«停止使用»] { required := [.«不同意更新»] }]

-- 安全 · 平台应依规则及隐私政策保护信息
def paragraph_5139 : Clause :=
  clause 5139 "2.6@5139" "d7637bb55f77abb3" [
    express .provider .duty .user [.«依规则及隐私政策保护信息»]] (needs := ["钉钉隐私权政策@ADPC"])

def agreement : Agreement where
  version := "alibaba-dingtalk-voiceprint-us-d7ebc6ae1fb270f8"
  operator := "Dingding Technology Co., Ltd. 与 DingTalk (China) Information Technology Co., Ltd."
  clauses := [
    paragraph_109, paragraph_164, paragraph_906, paragraph_1092,
    paragraph_1787, paragraph_2477, paragraph_3031, paragraph_3540,
    paragraph_4096, paragraph_4695, paragraph_5139]

end Lean4Terms.Corporations.Alibaba.DingTalk.US.Voiceprint.Effective20250828Hd7ebc6ae
