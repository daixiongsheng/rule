# 基于轻量 nginx 提供规则集文件静态访问
FROM nginx:alpine

# 清理默认页面
RUN rm -rf /usr/share/nginx/html/*

# 复制规则集文件到站点 rule/ 子目录（与 ini 链接路径一致）
COPY rule/ /usr/share/nginx/html/rule/
COPY qichiyu.ini /usr/share/nginx/html/

# 使用自定义 nginx 配置（确保 .list 以 text/plain 返回）
COPY nginx.conf /etc/nginx/conf.d/default.conf

EXPOSE 80
