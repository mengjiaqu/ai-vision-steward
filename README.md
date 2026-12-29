# 拾图 · AI 视觉看图管家

上传单张 JPG、PNG 或 WebP（最多 10 MB），获取图片类别、摘要、标签和建议文件名。点击分析后，后端将原图发送至 AI Builders 的 Gemini 3.8 Flash。应用不持久化图片。请勿上传敏感资料。

## 本地使用

安装 uv，复制 `.env.example` 为 `.env`，在本地填写 AI_BUILDER_TOKEN。运行 `sh start.sh`，访问 http://127.0.0.1:8765 。仅使用 Python 标准库。

## AI Builders 部署

从公开仓库 main 分支的根目录构建 Dockerfile。使用平台注入的 AI_BUILDER_TOKEN 和 PORT，无需在部署参数中填写密钥。容器以非 root 用户运行，健康检查路径为 /health。

云端分析仅接受与页面同源的 AI Builders 域名请求。公开演示无需登录，会使用部署者的模型额度。每实例同时处理一张图片，每分钟最多发起六次模型调用。限流无法替代用户认证或总预算限制。
