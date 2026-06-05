import { createBrowserRouter } from 'react-router-dom'

export const router = createBrowserRouter([
  {
    path: '/',
    lazy: () => import('../pages/Dashboard'),
  },
  {
    path: '/user',
    lazy: () => import('../pages/User'),
  },
  {
    path: '/login',
    lazy: () => import('../pages/Login'),
  },
])
