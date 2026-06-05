# Hook 生成模板

## 2.1 数据请求 Hook

```
请生成一个封装 React Query 的自定义 Hook。

Hook 名称：[useUserList]
数据来源：[GET /api/users]
请求参数：[{ page: number, pageSize: number, keyword?: string, status?: string }]
响应数据：[PageResult<User>]

要求：
- 使用 React Query useQuery
- 支持参数变化后自动重新请求
- 暴露：data、isLoading、isError、error、refetch
- 完整的 TypeScript 类型
- 中文注释
```

---

## 2.2 表单联动 Hook

```
请生成一个处理表单联动逻辑的自定义 Hook。

Hook 名称：[useOrderForm]
场景：[订单表单，选择商品后自动计算总价，切换支付方式显示不同字段]

联动逻辑：
1. [选择商品 → 自动填入单价 → 修改数量 → 计算总价]
2. [选择"银行转账"支付方式 → 显示银行账号字段]
3. [省份选择后 → 重置城市选择]

请生成完整的 Hook 代码，包含状态、派生状态和事件处理函数。
```
