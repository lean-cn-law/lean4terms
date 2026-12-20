import Lean4Terms.Corporations.Alibaba.QuarkDrive.CN.Privacy.Effective20261130Hc5df1b74.Agreement
import Lean4Terms.Corporations.Alibaba.Quark.CN.UserAgreement.Effective20261016H5943c755.Agreement
import Lean4Terms.Corporations.Alibaba.QuarkDrive.CN.Services.Effective20251028He257f084.Agreement
import Lean4Terms.Corporations.Alibaba.UC.CN.License.Effective20250904Hda633a14.Agreement
import Lean4Terms.Corporations.Alibaba.QuarkDrive.CN.Desktop.Effective20260130H51e936a1.Agreement
import Lean4Terms.Corporations.Alibaba.Quark.CN.Privacy.Effective20261204H4b1ae795.Agreement
import Lean4Terms.Corporations.Alibaba.Quark.CN.AIPrivacy.Observed20261220Hc056bb3a.Agreement
import Lean4Terms.Corporations.Alibaba.Quark.CN.Intelligence.Observed20261220H73f5112e.Agreement
import Lean4Terms.Corporations.Alibaba.QuarkScan.CN.Privacy.Effective20240627Hf54425dd.Agreement
import Lean4Terms.Corporations.Alibaba.Quark.CN.MembershipPrivacy.Effective20230606Hb0c7eb95.Agreement
import Lean4Terms.Corporations.Alibaba.QuarkScan.CN.Services.Effective20230721Hc304ca87.Agreement

namespace Lean4Terms.Analysis.Alibaba.QuarkAgent
open Lean4Terms.Agreements
open Lean4Terms.Corporations.Alibaba.QuarkDrive.CN.Privacy.Effective20261130Hc5df1b74
  (paragraph_3073 paragraph_2391 paragraph_2805 paragraph_2223)
open Lean4Terms.Corporations.Alibaba.Quark.CN.UserAgreement.Effective20261016H5943c755
  (paragraph_5665 paragraph_791 paragraph_1135)
open Lean4Terms.Corporations.Alibaba.QuarkDrive.CN.Services.Effective20251028He257f084
  (paragraph_4621)
open Lean4Terms.Corporations.Alibaba.UC.CN.License.Effective20250904Hda633a14
  (paragraph_2550)
open Lean4Terms.Corporations.Alibaba.QuarkDrive.CN.Desktop.Effective20260130H51e936a1
  (paragraph_6219 paragraph_6083 paragraph_5644 paragraph_5782)
open Lean4Terms.Corporations.Alibaba.Quark.CN.Privacy.Effective20261204H4b1ae795
  (paragraph_3080 paragraph_2717)
open Lean4Terms.Corporations.Alibaba.Quark.CN.AIPrivacy.Observed20261220Hc056bb3a
  (paragraph_928)
open Lean4Terms.Corporations.Alibaba.Quark.CN.Intelligence.Observed20261220H73f5112e
  (paragraph_5640)
open Lean4Terms.Corporations.Alibaba.QuarkScan.CN.Privacy.Effective20240627Hf54425dd
  (paragraph_1438 paragraph_1580 paragraph_1670 paragraph_2229 paragraph_1903
   paragraph_8272 paragraph_8363)
open Lean4Terms.Corporations.Alibaba.Quark.CN.MembershipPrivacy.Effective20230606Hb0c7eb95
  (paragraph_5356 paragraph_5570)
open Lean4Terms.Corporations.Alibaba.QuarkScan.CN.Services.Effective20230721Hc304ca87
  (paragraph_2865 paragraph_4098 paragraph_4381)

set_option maxHeartbeats 14000000
set_option maxRecDepth 16000

/-- Hold the user's task and the invocation fixed. This does not posit
    that the software is third-party or has completed a platform review. -/
def session (configurable passes : Truth) : Evidence
  | .«部署使用网盘技能» | .«代理调用命令行» => .yes
  | .«支持自定义或编辑调用规则» => configurable
  | .«向命令行传递提问» => passes
  | _ => .unknown

theorem prompt (configurable passes : Truth) :
    let s := session configurable passes
    paragraph_3073.scope .user .permission .«配置不传提问» s = configurable ∧
    paragraph_3073.scope .provider .possibility .«经命令行收集当前提问» s = passes ∧
    paragraph_3073.scope .provider .possibility .«经命令行收集会话源设备环境工作目录等质量信息» s = .yes ∧
    paragraph_3073.scope .provider .ban .«将质量信息用于具体网盘命令执行或分析排错改进外用途» s = .yes ∧
    paragraph_3073.scope .provider .effect .«提问不是命令执行必需信息» s = .yes ∧
    paragraph_5665.scope .external .ban .«访问调用操作产品服务» s = .unknown ∧
    paragraph_4621.scope .external .ban .«访问调用操作产品服务» s = .unknown := by
  cases configurable <;> cases passes <;> decide +kernel

def visitor (written evaluated : Truth) : Evidence
  | .«第三方智能体或自动化程序» | .«触发安全校验» | .«AI代理或非人工技术» => .yes
  | .«事先明确书面许可» => written
  | .«完成必要安全合规评估» => evaluated
  | _ => .unknown

theorem approval (written evaluated : Truth) :
    let s := visitor written evaluated
    let barred := either (invert written) (invert evaluated)
    paragraph_5665.scope .external .ban .«访问调用操作产品服务» s = barred ∧
    paragraph_4621.scope .external .ban .«访问调用操作产品服务» s = barred ∧
    paragraph_2550.scope .external .ban .«访问调用操作产品服务» s = barred ∧
    (barred = .no ↔ written = .yes ∧ evaluated = .yes) ∧
    paragraph_4621.scope .external .duty .«如实响应配合» s = .yes ∧
    paragraph_791.scope .user .ban .«模拟人类访问操作调用夸克» s .common .deploy = .yes := by
  cases written <;> cases evaluated <;> decide +kernel

theorem directUse :
    let s := observe [.«网盘知识问答», .«使用文档总结», .«使用视频总结课件服务», .«用户授权»,
      .«使用AI视频总结», .«iOS网盘播放器», .«启用护眼模式»]
      [.«用户指令», .«AI代理或非人工技术», .«模拟人类操作», .«实现功能所必需»]
    paragraph_1135.scope .user .ban .«以夸克AI工具生成内容» s .asAgent = .no ∧
    paragraph_1135.scope .user .ban .«以夸克AI工具生成内容» s .independentExample = .yes ∧
    paragraph_6219.scope .user .permission .«文本提问» s = .yes ∧
    paragraph_6219.scope .provider .effect .«持续追踪链接及整理相簿证件发票等» s = .no ∧
    paragraph_6083.scope .provider .effect .«读取文档文本图像等输出摘要大纲导图等» s = .yes ∧
    paragraph_5644.scope .provider .effect .«读取视频特征并输出总结课件导图等» s = .yes ∧
    paragraph_2391.scope .provider .ban .«提取人脸场景等生物特征或敏感信息» s = .yes ∧
    paragraph_2805.scope .provider .ban .«上传面部信息到服务器» s = .yes ∧
    paragraph_3080.scope .provider .ban .«上传面部信息到服务器» s = .yes := by decide +kernel

theorem recording :
    let s := observe [.«授权», .«使用AI听记», .«使用录音纪要», .«用户授权»] [.«另行同意»]
    paragraph_928.scope .provider .effect .«处理音频识别声纹区分说话人并显示» s = .yes ∧
    paragraph_5640.scope .provider .ban .«将声纹特征关联身份信息» s = .yes ∧
    paragraph_5782.scope .provider .effect .«处理音频声纹仅区分说话人并显示» s = .yes ∧
    paragraph_5782.scope .provider .ban .«声纹关联身份信息» s = .yes ∧
    paragraph_2223.scope .provider .effect .«加密上传音频至服务端识别转写分析摘要» s = .yes ∧
    paragraph_2223.scope .provider .ban .«超出功能所需处理音频» s = .yes := by decide +kernel

theorem scanAndConvert :
    let s := observe [.«保存扫描文件», .«选择保存扫描文件», .«离线扫描», .«开启离线扫描»,
      .«使用扫描工具»] [.«上传至服务端», .«使用扫描王生成式图片处理»]
    let next := observe [.«保存转换后文件», .«上传至服务端»] [.«使用扫描王生成式图片处理»]
    paragraph_1438.scope .provider .effect .«发送扫描文件至云端» s = .no ∧
    paragraph_1580.scope .provider .ban .«上传扫描及保存文件» s = .yes ∧
    paragraph_2717.scope .provider .ban .«上传扫描文件图片至云文档» s = .yes ∧
    paragraph_5356.scope .provider .ban .«上传扫描保存文件到云端» s = .yes ∧
    paragraph_2865.scope .provider .permission .«将内容用于模型训练» s .anyServerUpload = .no ∧
    paragraph_1670.scope .provider .effect .«发送文件至云端» next = .yes ∧
    paragraph_5570.scope .provider .effect .«发送文件至云端并加密不识别不作未授权用途» next = .yes ∧
    paragraph_2865.scope .provider .permission .«将内容用于模型训练» next .onlyImageEdits = .no ∧
    paragraph_2865.scope .provider .permission .«将内容用于模型训练» next .anyServerUpload = .yes := by
  decide +kernel

theorem localFeature :
    let s := observe [.«证件照等处理», .«使用防盗或签章», .«同意授权»] []
    let close := observe [.«已登录», .«主动注销完成», .«注销完成»] [.«法定期限届满»]
    paragraph_2229.scope .provider .effect .«服务端算法转译处理拍摄导入照片» s = .yes ∧
    paragraph_2229.scope .provider .ban .«存储原始照片» s = .yes ∧
    paragraph_1903.scope .provider .effect .«仅在本地完成» s = .yes ∧
    paragraph_8272.scope .user .permission .«经扫描王我的头像账号与安全提交注销申请» close = .yes ∧
    paragraph_4098.scope .user .permission .«注销账号» (observe [.«已登录»] []) .otherAbsent = .unknown ∧
    paragraph_8363.scope .provider .duty .«依法删除或匿名化» close = .yes ∧
    paragraph_4381.scope .provider .effect .«删除或匿名且无法恢复» close = .no := by decide +kernel

end Lean4Terms.Analysis.Alibaba.QuarkAgent
