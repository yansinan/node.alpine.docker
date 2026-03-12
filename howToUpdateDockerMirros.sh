# 1. 创建或编辑 Docker 配置文件
sudo mkdir -p /etc/docker
sudo nano /etc/docker/daemon.json

# 2. 添加以下内容（使用目前可用的公益加速器）
{
  "registry-mirrors": [
    "https://docker.1panel.live",
    "https://hub.rat.dev",
    "https://docker.xuanyuan.me",
    "https://docker.1ms.run"
  ]
}
#以前的配置
#    "http://ovfftd6p.mirror.aliyuncs.com",
#     "http://registry.docker-cn.com",
#     "http://docker.mirrors.ustc.edu.cn",
#     "http://hub-mirror.c.163.com"


# 3. 重启 Docker
sudo systemctl daemon-reload
sudo systemctl restart docker

# 4. 验证配置是否生效
docker info | grep -A 3 "Registry Mirrors"