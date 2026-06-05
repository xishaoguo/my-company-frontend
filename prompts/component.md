# 组件生成模板

## 1.1 通用业务组件

```
你是一位 React + TypeScript 高级工程师，请根据以下需求生成组件代码。

组件名称：[UserCard]
组件功能：[展示用户基础信息，包含头像、姓名、角色、操作按钮]
所在模块：[用户管理]

技术要求：
- React 18 函数式组件
- TypeScript，定义清晰的 Props 接口（命名为 [UserCard]Props）
- 样式使用 Tailwind CSS
- To B 项目使用 Ant Design 组件，To C 项目使用 NutUI
- 中文注释

请生成：
1. 完整的组件代码
2. Props 接口定义（含 JSDoc 注释）
3. 使用示例
```

---

## 1.2 ProTable 列表页（To B 专用）

```
请基于 Ant Design Pro 的 ProTable 生成一个完整的列表页面。

页面名称：[用户列表]
实体名称：[User]

字段列表：
- id: string（主键，不显示）
- username: string（用户名，可搜索）
- email: string（邮箱，可搜索）
- role: 'admin' | 'user' | 'guest'（角色，枚举筛选）
- status: 'active' | 'disabled'（状态，枚举筛选）
- createdAt: string（创建时间，可排序）

操作按钮：查看详情、编辑、禁用/启用、删除

请生成：
1. ProTable 列表页完整代码（含搜索、分页、操作列）
2. 对应的 TypeScript 类型定义
3. API 请求函数（使用 @erxiao/request）
4. 状态管理（React Query useQuery）
```

---

## 1.3 ProForm 表单页（To B 专用）

```
请基于 Ant Design Pro 的 ProForm 生成表单代码。

表单名称：[新增/编辑用户]
模式：[新增 + 编辑复用一个表单组件]

字段列表：
- username: string（必填，2-20字符）
- email: string（必填，邮箱格式验证）
- phone: string（选填，手机号格式验证）
- role: select（必填，选项：管理员/普通用户/访客）
- department: string（必填，部门名称）
- remark: string（选填，备注，textarea）

请生成：
1. 表单组件代码（支持新增和编辑两种模式）
2. 完整的表单验证规则
3. 提交函数（区分新增/编辑请求）
4. 对应的 TypeScript 类型
```
