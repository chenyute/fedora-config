#!/bin/bash
# 脚本名称：common.sh
# 功能：提供全局共享配置、日志函数、通用校验，供install.sh和各模块调用
# 存放路径：scripts/common.sh

# 全局常量（统一维护，修改此处即可同步所有模块）
MIRROR_ADDR="https://mirrors.ustc.edu.cn/fedora"  # 中科大镜像地址
DOTFILES_REPO="git@gitlab.com:chenyute/dotfiles.git"  # dotfiles仓库SSH地址
PROJECT_ROOT=$(cd "$(dirname "${BASH_SOURCE[0]}")/../" && pwd)  # 项目根目录（向上回溯一级）

# 全局颜色配置（日志可视化）
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m'  # 恢复终端默认颜色

# 1. 信息日志打印（带时间戳）
info_log() {
    echo -e "${GREEN}[INFO] $(date +'%Y-%m-%d %H:%M:%S') - ${1}${NC}"
}

# 2. 警告日志打印（带时间戳）
warn_log() {
    echo -e "${YELLOW}[WARN] $(date +'%Y-%m-%d %H:%M:%S') - ${1}${NC}"
}

# 3. 错误日志打印（带时间戳）
error_log() {
    echo -e "${RED}[ERROR] $(date +'%Y-%m-%d %H:%M:%S') - ${1}${NC}"
}

# 4. 通用命令执行结果校验（复用性强）
check_command_result() {
    local exit_code=$1  # 命令执行退出码
    local success_msg=$2  # 执行成功提示语
    local error_msg=$3   # 执行失败提示语

    if [ ${exit_code} -eq 0 ]; then
        info_log "${success_msg}"
    else
        error_log "${error_msg}"
        exit 1
    fi
}

