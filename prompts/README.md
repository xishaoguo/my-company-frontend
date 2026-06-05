# 团队 Prompt 模板库

存放位置：项目根目录 `/prompts/`

使用说明：复制对应模板，填入 `[]` 中的信息后使用。

**建议工作流：**
1. 在 Cursor 中，打开对应 Prompt 模板
2. 填入 `[]` 中的信息
3. 交给 AI 生成代码
4. Review AI 输出（重点检查：类型是否正确、边界处理是否完整）
5. 优质的 Prompt + 输出组合，提交 PR 更新到本文件

**模板维护：**
- 每人每周可提交 1 个新模板或改进现有模板
- 每季 Review 一次，删除不再适用的模板
- 模板效果好的，在全组分享

## 模板列表

| 文件 | 用途 |
|------|------|
| [component.md](./component.md) | 组件生成 |
| [hook.md](./hook.md) | Hook 生成 |
| [code-review.md](./code-review.md) | 代码 Review |
| [test.md](./test.md) | 测试生成 |
| [architecture.md](./architecture.md) | 技术方案设计 |
| [docs.md](./docs.md) | 文档生成 |
| [debug.md](./debug.md) | 问题排查 |
