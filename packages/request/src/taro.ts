// Taro 请求封装（小程序端）
import type { ApiResponse } from '@erxiao/types'

export function taroRequest<T>(options: {
  url: string
  method?: 'GET' | 'POST' | 'PUT' | 'DELETE'
  data?: unknown
}): Promise<T> {
  return new Promise((resolve, reject) => {
    // @ts-expect-error Taro global available in miniprogram env
    Taro.request({
      ...options,
      header: {
        Authorization: `Bearer ${Taro.getStorageSync('token')}`,
      },
      success(res: { data: ApiResponse<T> }) {
        if (res.data.success) {
          resolve(res.data.data)
        } else {
          reject(new Error(res.data.message))
        }
      },
      fail: reject,
    })
  })
}
