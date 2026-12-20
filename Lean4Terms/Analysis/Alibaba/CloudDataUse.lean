import Lean4Terms.Corporations.Alibaba.AlibabaCloud.CN.WebsitePrivacy.Effective20250404H019b9c71.Agreement
import Lean4Terms.Corporations.Alibaba.AlibabaCloud.CN.ProductServices.Effective20261203He3ba8c85.Agreement
import Lean4Terms.Corporations.Alibaba.AlibabaCloud.CN.Cancellation.Observed20261220H24e249ea.Agreement

namespace Lean4Terms.Analysis.Alibaba.CloudDataUse
open Lean4Terms.Agreements
open Lean4Terms.Corporations.Alibaba.AlibabaCloud.CN.WebsitePrivacy.Effective20250404H019b9c71
  (paragraph_10048 paragraph_3607 paragraph_14375 paragraph_11470)
open Lean4Terms.Corporations.Alibaba.AlibabaCloud.CN.ProductServices.Effective20261203He3ba8c85
  (paragraph_38473 paragraph_79712 paragraph_105307 paragraph_44268 paragraph_86176
   paragraph_90570 paragraph_100952 paragraph_9257 paragraph_49301 paragraph_10693
   paragraph_87153 paragraph_98903 paragraph_101828 paragraph_74370 paragraph_101750
   paragraph_101082 paragraph_98785)
open Lean4Terms.Corporations.Alibaba.AlibabaCloud.CN.Cancellation.Observed20261220H24e249ea
  (paragraph_964)

set_option maxHeartbeats 14000000
set_option maxRecDepth 16000

/-- Compare the same kind of business record across product rules.
    No fact authorizing training is supplied by the reader of a ban. -/
theorem instruction (authorized necessary : Truth) :
    let s : Evidence := fun
      | .«伶鹊» | .«万相数字人» | .«开通并使用云电脑AI» | .«开析» |
        .«网盘与相册PDS» | .«使用AI服务» | .«应要求排障协助» | .«处理业务数据» => .yes
      | .«法律法规另规» | .«执行明确法规要求» => .no
      | .«明确授权训练» | .«另行明确同意训练» | .«协商一致» => authorized
      | .«提供本服务所必需» => necessary
      | _ => .unknown
    paragraph_10048.scope .provider .duty .«严格依指示处理业务数据» s = .yes ∧
    paragraph_10048.scope .provider .ban .«未授权使用披露业务数据» s = invert authorized ∧
    paragraph_38473.scope .provider .ban .«用于训练平台模型» s = invert authorized ∧
    paragraph_79712.scope .provider .ban .«用于训练平台模型» s = invert authorized ∧
    paragraph_105307.scope .provider .ban .«使用上传存储处理数据训练AI» s = invert authorized ∧
    paragraph_44268.scope .provider .ban .«用业务数据训练模型» s = invert necessary ∧
    paragraph_86176.scope .provider .ban .«用于训练平台模型» s .trainExpress = invert authorized ∧
    paragraph_86176.scope .provider .ban .«用于训练平台模型» s .trainCarveout = .no ∧
    paragraph_86176.scope .provider .permission .«用于训练平台模型» s .trainCarveout = .unknown := by
  cases authorized <;> cases necessary <;> decide +kernel

theorem secondaryPurpose (input deidentified : Truth) :
    let s : Evidence := fun
      | .«Aidge» | .«上传或产生的业务数据» | .«适用法律允许» | .«符合隐私政策» |
        .«用于本服务Agent创新» | .«ModelX» | .«改善运营等需要» |
        .«DMS智能数据助手» | .«已去标识化» | .«用户已评价反馈» |
        .«使用云AI助理» | .«输入已去标识化» => .yes
      | .«输入内容» => input
      | .«无法重新识别特定个人» | .«保证无法识别到个人» => deidentified
      | .«明确授权训练» => .no
      | _ => .unknown
    paragraph_90570.scope .provider .permission
      .«全球非独占免费可转授使用复制处理修改分析存储展示» s .innovationInput = input ∧
    paragraph_90570.scope .provider .permission
      .«全球非独占免费可转授使用复制处理修改分析存储展示» s .innovationData = .yes ∧
    paragraph_90570.scope .provider .ban .«用于训练平台模型» s = .yes ∧
    paragraph_100952.scope .provider .ban .«将业务数据用于运维分析模型训练或其他自用» s = .yes ∧
    paragraph_100952.scope .provider .duty .«交互日志留存使用仅限功能优化» s = .yes ∧
    paragraph_9257.scope .provider .permission .«使用交付运行产生的日志身份配置计费等衍生数据» s =
        .unknown ∧
    paragraph_49301.scope .provider .effect .«收集评价反馈改进对话与体验» s = deidentified ∧
    paragraph_3607.scope .provider .effect .«记录留存输入及业务相关数据优化助理» s = deidentified := by
  cases input <;> cases deidentified <;> decide +kernel

theorem location (containsPI : Truth) :
    let s : Evidence := fun
      | .«开析» | .«协商选Global版» | .«睿译宝» | .«极致版» | .«ModelX» |
        .«无影AgentBay» | .«为业务采购境外云资源» | .«选境外中心存储处理» |
        .«完全控制业务数据» | .«拟向境外传个人或业务数据» | .«提供本服务所必需» => .yes
      | .«传输仍含个资» => containsPI
      | .«传输仍含重要数据» => .no
      | _ => .unknown
    paragraph_14375.scope .user .possibility .«业务数据出境» s = .yes ∧
    paragraph_10693.scope .user .duty .«履行申报签约等相应出境合规义务» s = .unknown ∧
    paragraph_87153.scope .user .duty .«提交前自行匿名化» s = .yes ∧
    paragraph_87153.scope .user .duty .«自行履行告知同意影响评估申报等并承担合规责任» s = containsPI ∧
    paragraph_98903.scope .user .advice .«提交前自行匿名化» s = .yes ∧
    paragraph_101828.scope .provider .ban .«全流程传至境外服务器或存储节点» s = .yes ∧
    paragraph_74370.scope .provider .duty .«传输前采取法定措施» s .necessaryTransfer = .no ∧
    paragraph_74370.scope .provider .duty .«传输前采取法定措施» s .allSafeguards = .yes := by
  cases containsPI <;> decide +kernel

theorem deletion (request : Truth) :
    let s : Evidence := fun
      | .«ModelX» | .«业务数据含个人信息» | .«停止使用» | .«备份暂不能立即删除» |
        .«本人或平台协助删除后» | .«备份尚在» | .«睿译宝» |
        .«使用视频翻译上传生成或存储» | .«网盘与相册PDS» => .yes
      | .«收到删除请求» | .«用户指示删除» => request
      | .«服务终止» | .«主动注销完成» | .«可以清除备份» | .«可实现匿名化» => .no
      | _ => .unknown
    paragraph_101750.scope .user .duty .«及时删除产品中个人信息» s = .yes ∧
    paragraph_101750.scope .provider .duty .«依法定期限保留或删除个人信息» s = .no ∧
    paragraph_101082.scope .provider .duty .«依指令同步删除» s = request ∧
    paragraph_101082.scope .provider .duty .«安全存储个资并限处理至备份可删或匿名化» s = .yes ∧
    paragraph_98785.scope .provider .duty .«二十四小时内清理» s = request ∧
    paragraph_105307.scope .provider .duty .«指定空间内存储及受控就地处理不移出原件» s = .yes ∧
    paragraph_11470.scope .provider .duty .«安全存储并限制进一步处理» s = .yes ∧
    paragraph_964.scope .provider .ban .«继续收存使用信息数据» s = .no := by
  cases request <;> decide +kernel

end Lean4Terms.Analysis.Alibaba.CloudDataUse
