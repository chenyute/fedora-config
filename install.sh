#!/bin/bash
# 脚本名称：install.sh
# 功能：Fedora Sway环境初始化主入口（根目录执行）
# 适用：Fedora 38+ / 40+（基于Sway桌面环境）
# 使用方式：在项目根目录执行 sudo ./install.sh

# 定义全局路径（绑定项目根目录、scripts目录）
PROJECT_ROOT=$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)
SCRIPTS_DIR="${PROJECT_ROOT}/scripts"

# 第一步：加载公共工具脚本（common.sh）
if [ ! -f "${SCRIPTS_DIR}/common.sh" ]; then
    echo -e "\033[0;31m[ERROR] 找不到公共工具文件：${SCRIPTS_DIR}/common.sh\033[0m"
    exit 1
fi
source "${SCRIPTS_DIR}/common.sh"

# 第二步：前置全局检查
info_log "======================================"
info_log "开始执行Fedora Sway环境初始化（主入口：install.sh）"
info_log "======================================"

# 检查是否为root权限
if [ "$(id -u)" -ne 0 ]; then
    error_log "此脚本需要以root权限执行，请添加sudo运行！"
    exit 1
fi

# 检查项目核心目录（tools/config）是否存在
if [ ! -d "${PROJECT_ROOT}/tools" ] || [ ! -d "${PROJECT_ROOT}/config" ]; then
    error_log "未检测到tools/和config/目录，请确保在fedora-config项目根目录执行！"
    exit 1
fi

# 检查scripts目录及模块脚本是否存在
if [ ! -d "${SCRIPTS_DIR}" ]; then
    error_log "scripts目录不存在：${SCRIPTS_DIR}"
    exit 1
fi

# 第三步：依次调用scripts目录下的各功能模块
info_log "开始调用各功能模块..."

# 模块1：镜像源替换
if [ -f "${SCRIPTS_DIR}/01-mirror.sh" ]; then
    info_log "--------------------------------------"
    source "${SCRIPTS_DIR}/01-mirror.sh"
else
    error_log "模块缺失：${SCRIPTS_DIR}/01-mirror.sh，终止执行！"
    exit 1
fi

# 模块2：必备软件安装
if [ -f "${SCRIPTS_DIR}/02-install-software.sh" ]; then
    info_log "--------------------------------------"
    source "${SCRIPTS_DIR}/02-install-software.sh"
else
    error_log "模块缺失：${SCRIPTS_DIR}/02-install-software.sh，终止执行！"
    exit 1
fi

# 模块3：CapsLock功能配置
if [ -f "${SCRIPTS_DIR}/03-capslock.sh" ]; then
    info_log "--------------------------------------"
    source "${SCRIPTS_DIR}/03-capslock.sh"
else
    error_log "模块缺失：${SCRIPTS_DIR}/03-capslock.sh，终止执行！"
    exit 1
fi

# 模块4：fcitx5中文输入法配置
if [ -f "${SCRIPTS_DIR}/04-fcitx5.sh" ]; then
    info_log "--------------------------------------"
    source "${SCRIPTS_DIR}/04-fcitx5.sh"
else
    error_log "模块缺失：${SCRIPTS_DIR}/04-fcitx5.sh，终止执行！"
    exit 1
fi

# 模块5：dotfiles部署
if [ -f "${SCRIPTS_DIR}/05-dotfiles.sh" ]; then
    info_log "--------------------------------------"
    source "${SCRIPTS_DIR}/05-dotfiles.sh"
else
    error_log "模块缺失：${SCRIPTS_DIR}/05-dotfiles.sh，终止执行！"
    exit 1
fi

# 第四步：所有模块执行完成
info_log "======================================"
info_log "Fedora Sway环境初始化所有模块执行完成！"
info_log "后续手动操作清单："
info_log "1. 执行 fcitx5-configtool 打开配置界面，添加Pinyin输入法"
info_log "2. 重启系统，使环境变量、udevmon服务完全生效"
info_log "3. 切换默认Shell为zsh：chsh -s /bin/zsh（普通用户权限执行即可）"
info_log "======================================"
