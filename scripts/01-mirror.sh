#!/bin/bash
# 脚本名称：01-mirror.sh
# 功能：备份并替换Fedora默认镜像源为中科大镜像
# 存放路径：scripts/01-mirror.sh

info_log "开始执行【模块1：镜像源替换】"

# 步骤1：备份原始repo配置文件
if [ -f "/etc/yum.repos.d/fedora.repo" ]; then
    cp /etc/yum.repos.d/fedora.repo /etc/yum.repos.d/fedora.repo.bak
    info_log "fedora.repo 已备份为 fedora.repo.bak"
else
    warn_log "未找到 /etc/yum.repos.d/fedora.repo，跳过该文件备份"
fi

if [ -f "/etc/yum.repos.d/fedora-updates.repo" ]; then
    cp /etc/yum.repos.d/fedora-updates.repo /etc/yum.repos.d/fedora-updates.repo.bak
    info_log "fedora-updates.repo 已备份为 fedora-updates.repo.bak"
else
    warn_log "未找到 /etc/yum.repos.d/fedora-updates.repo，跳过该文件备份"
fi

# 步骤2：替换镜像源（调用common.sh中的全局常量MIRROR_ADDR）
sed -e 's|^metalink=|#metalink=|g' \
    -e "s|^#baseurl=http://download.example/pub/fedora/linux|baseurl=${MIRROR_ADDR}|g" \
    -i.bak \
    /etc/yum.repos.d/fedora.repo \
    /etc/yum.repos.d/fedora-updates.repo

# 步骤3：校验替换结果
check_command_result $? \
    "镜像源替换完成（已切换为中科大镜像：${MIRROR_ADDR}）" \
    "镜像源替换失败，请检查文件路径或root权限！"

