#!/bin/bash
# 脚本名称：03-capslock.sh
# 功能：配置CapsLock功能（安装interception-tools+dual-function-keys）
# 存放路径：scripts/03-capslock.sh

info_log "开始执行【模块3：CapsLock功能配置】"

# 定义工具目录路径（调用common.sh中的PROJECT_ROOT）
INTERCEPTION_TOOLS_DIR="${PROJECT_ROOT}/tools/interception-tools"
DUAL_FUNCTION_KEYS_DIR="${PROJECT_ROOT}/tools/dual-function-keys"
CAPSLOCK_CONFIG_DIR="${PROJECT_ROOT}/config/capslock-config"

# 步骤1：安装interception-tools
info_log "正在安装 interception-tools"
if [ ! -d "${INTERCEPTION_TOOLS_DIR}" ]; then
    error_log "interception-tools目录不存在：${INTERCEPTION_TOOLS_DIR}"
    exit 1
fi

cd "${INTERCEPTION_TOOLS_DIR}" || exit 1
cmake -B build -DCMAKE_BUILD_TYPE=Release
cmake --build build
cmake --install build

check_command_result $? \
    "interception-tools 安装完成" \
    "interception-tools 安装失败！"

# 步骤2：安装dual-function-keys
info_log "正在安装 dual-function-keys"
if [ ! -d "${DUAL_FUNCTION_KEYS_DIR}" ]; then
    error_log "dual-function-keys目录不存在：${DUAL_FUNCTION_KEYS_DIR}"
    exit 1
fi

cd "${DUAL_FUNCTION_KEYS_DIR}" || exit 1
make && make install

check_command_result $? \
    "dual-function-keys 安装完成" \
    "dual-function-keys 安装失败！"

# 步骤3：部署CapsLock配置文件
info_log "正在部署CapsLock配置文件"
if [ ! -d "${CAPSLOCK_CONFIG_DIR}" ]; then
    error_log "CapsLock配置目录不存在：${CAPSLOCK_CONFIG_DIR}"
    exit 1
fi

cd "${PROJECT_ROOT}" || exit 1
mv ./config/capslock-config/interception /etc/
mv ./config/capslock-config/udevmon.service /etc/systemd/system/

check_command_result $? \
    "CapsLock配置文件已部署到 /etc/ 和 /etc/systemd/system/" \
    "CapsLock配置文件部署失败！"

# 步骤4：启用并启动udevmon服务
info_log "正在启用并启动 udevmon 服务"
systemctl enable --now udevmon.service
info_log "udevmon服务当前运行状态："
systemctl status udevmon --no-pager

check_command_result $? \
    "udevmon服务已启用并成功启动" \
    "udevmon服务启动失败！"

