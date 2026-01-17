#!/bin/bash
# 脚本名称：02-install-software.sh
# 功能：安装Fedora Sway环境必备基础软件和编译依赖
# 存放路径：scripts/02-install-software.sh

info_log "开始执行【模块2：必备软件安装】"

# 步骤1：执行dnf安装命令（无交互模式）
dnf install -y neovim git zsh kitty stow fcitx5 fcitx5-chinese-addons \
cmake libevdev-devel systemd-devel yaml-cpp-devel boost-devel gcc-c++

# 步骤2：校验安装结果
check_command_result $? \
    "所有必备软件安装完成（基础应用+编译依赖）" \
    "软件安装失败，请检查网络或镜像源可用性！"

