# 协议与法条如何相互定位

在报告末尾展开“按论点核对证据”。每项关联给出原文位置、要核对的问题、可能改变判断的事实，以及官方文本和主仓条文的链接。可以在[报告检索](https://lean-cn-law.com/lean4terms/zh-CN/discoveries.html)中搭配产品和条号检索，如“飞书 第二十一条”。

## 先区分引文和研究问题

| 研究对象 | 从哪里复核 | 能改变判断的事实 |
| --- | --- | --- |
| [演唱会退票](../articles/ticket-refund/report.md) | `ticket-refund/order` 的裁判结果与票务须知分开看 | 最高法刊发的案例四明引民法典第 498 条。第 496、497 条属于待查问题。需另查是否单独协商、如何提示，不能据此改写判决 |
| [淘宝账号终止](../articles/notice-opportunity/report.md) | `notice-opportunity/access` 的终止事由与通知条款 | 先查能否解除，再查通知如何到达。账号被回收、发送成功和本人阅读可能发生在不同时间 |
| [飞书组织退出](../inventory/feishu-exit.md) | `feishu-exit/handover` 的授权与企业指示 | 先识别个人信息和处理者。离职时，企业委托处理的合同可能仍然有效 |
| [百度网盘续费](../articles/baidu-netdisk/report.md) | `baidu-netdisk/notice` 的续费提示和授权窗口 | 消费者权益保护法实施条例第 10 条第 2 款有两个提示时点。五日取自协议，还要核实续费日和实际触达记录 |
| [盒马预付卡](../inventory/hema-refund.md) | `hema-refund/destination`、`hema-refund/closure` | 退货款、退卡和注销后的结算分别核实。隐私政策提及电子商务法和留存期，第 31 条是研究者定位 |

限定中国大陆成年个人用户。法条按指定版本核对，案时有效性和主体资格另查。即使某份报告还比较其他地区，关联只落在所列片段上。

要查一条法规还引用了谁，见[隔离的 Kernel 定位与引用查询](kernel.md)。普通查询使用固定索引的本地记录，实际跨仓复算另选本地主仓。

## 复算

在仓库根目录使用项目锁定的 Python 环境。第一条命令核验全部公开记录，第二条另列某一论点的逐条资料。默认不联网，不读取本地原文，也不依赖另一个 Lake 项目。

```sh
python research/law_links/check.py
python research/law_links/check.py --finding ticket-refund/order
python -m unittest discover -s tests -p test_law_links.py -v
```

如有主仓本地副本，以下命令读取[登记表](registry.json)所指提交中的 Git 对象，不切换分支。另加 `--compare` 和另一个完整提交号可检查新版本。文件整体变化会保守地提示复核，即使所引条文未变。缺少对象时检查失败，需另行获取对应提交。

```sh
python research/law_links/check.py --upstream ../lean-cn-law
```

可按手头的材料分别追加核对。下例的目录由调用者指定。

```sh
python research/law_links/check.py --law-cache .cache/law-texts --evidence-cache .cache
```

- 法规缓存按法律标识设子目录，分别保留 `official.html` 响应与用 [Extract.text](../articles/case_evidence.py) 提取的 UTF-8 `official.txt`。按字符计算左闭右开区间，核对原始字节、提取文本、条文标题与整条摘要。电子商务法所引条文都位于所存的第一页。页面其他内容更新也可能导致摘要变化。
- 证据缓存按既有目录读取 `sources/<版本>.txt` 和 `disputes/<案例>.html`，核实文本与选段摘要，并比对明引的法名和条号。这里只核对所用片段及对应文本。完整来源、授权范围和独立语义复核仍按[项目规范](../../AGENTS.md)分别办理。
- 普通 CI 复算本仓证据、登记结构和绑定指纹。另两类本地核验需要实物，正文与缓存都不提交。主仓全国库提供结构定位时，`corpus_sha256` 为 `null`。有独立本地语料的主仓模块另核对清单版本和全文摘要。

## 新增或换版

1. 按[引用规范](../../docs/sources.md#statute-links)核读官方文本，先记录法域、法名、版别、施行日、实际观察时间与两个摘要。版别说明中的通过、修正或公布日不代替施行日。消费者权益保护法另核对[修正决定施行日期](https://bjca.miit.gov.cn/zwgk/zcwj/flfg/art/2020/art_bb5b935c39564bba99a05cbe7970bd40.html)。
2. 以主仓实际的 `Sec.id` 为键，核对提交、文件摘要、行号和各款状态。试点支持普通条号和款号，`paragraph = 0` 指向整条。增设条或项级定位需要另行扩展，不能挤进现有编号。
3. 从 `python scripts/trace_reports.py --impact 论点标识 --json` 选取直接证据。登记 `finding`、`span`、问题和反证条件。每项只指向一个证据片段和一个条文位置。主仓换版后逐项复核，保留旧提交以便复现。
4. 按[结构契约](schema.json)区分 `court` 裁判明引、`agreement` 协议明引、`candidate` 研究候选。明引范围分 `instrument` 法名与 `provision` 条文。形式化对应 `formal` 与独立复核 `independent` 是另外两个维度。本试点尚无获准的跨仓对应证明或独立意见，检查器拒绝直接改标。将来启用须分别接入可审计的对应证明及针对同一版本的独立复核记录。
5. 完成两端核对后按 [fingerprint](check.py) 计算指纹。它覆盖该条记录、主仓版本与模块、官方条文、报告原节、片段和直接证明引用。检查会给出待复核项的重算值。指纹用于发现变化，不能代替逐项阅读或证明法律适用。报告页面和受影响研究专项都会执行校验。

## Reproduction

Run the offline check above to validate evidence and citation pins. Pass a local upstream checkout to verify the exact Lean declarations. Official captures and local agreement text are separate optional inputs. A court citation, a law named in an agreement and a research question have different evidentiary weight. The links establish neither a legal finding nor an independently reviewed correspondence.
