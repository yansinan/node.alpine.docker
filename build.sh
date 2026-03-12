#!/bin/bash
# 先拉取最新的 lts-alpine 镜像
# docker pull node:lts-alpine
# docker pull hub.rat.dev/library/node:lts-alpine
# 然后不带缓存重新构建
docker build -t node:yarn .