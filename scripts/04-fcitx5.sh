#!/bin/bash
# 脚本名称：04-fcitx5.sh
# 功能：配置fcitx5中文输入法环境变量
# 存放路径：scripts/04-fcitx5.sh

info_log "开始执行【模块4：fcitx5中文输入法配置】"

# 步骤1：添加环境变量到 /etc/environment（无交互追加）
tee -a /etc/environment << 'EOF'
XIM=fcitx
GTK_IM_MODULE=fcitx
QT_IM_MODULE=fcitx
XMODIFIERS=@im=fcitx
EOF

# 步骤2：校验配置结果
check_command_result $? \
    "fcitx5环境变量已添加到 /etc/environment" \
    "fcitx5环境变量配置失败！"

# 步骤3：给出后续手动配置提示
info_log "提示：环境变量需重启系统后完全生效，后续可执行 fcitx5-configtool 添加Pinyin输入法"

