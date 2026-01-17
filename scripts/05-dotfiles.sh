#!/bin/bash
# 脚本名称：05-dotfiles.sh
# 功能：拉取dotfiles仓库并使用stow部署配置
# 存放路径：scripts/05-dotfiles.sh

info_log "开始执行【模块5：dotfiles部署】"

# 步骤1：获取原始执行用户（避免root用户拉取git仓库）
if [ -n "${SUDO_USER}" ]; then
    USER_NAME="${SUDO_USER}"
    USER_HOME=$(eval echo ~"${SUDO_USER}")
else
    USER_NAME=$(whoami)
    USER_HOME=$(eval echo ~)
fi

info_log "将以用户 ${USER_NAME} 身份拉取dotfiles仓库（家目录：${USER_HOME}）"

# 步骤2：切换到用户家目录并拉取仓库
cd "${USER_HOME}" || exit 1
su - "${USER_NAME}" -c "git clone ${DOTFILES_REPO} dotfiles"

check_command_result $? \
    "dotfiles仓库拉取完成（仓库地址：${DOTFILES_REPO}）" \
    "dotfiles仓库拉取失败！请检查GitLab SSH密钥配置是否正确"

# 步骤3：使用stow部署nvim/kitty/zsh配置
su - "${USER_NAME}" -c "cd dotfiles && stow nvim kitty zsh"

check_command_result $? \
    "dotfiles配置部署完成（nvim、kitty、zsh）" \
    "dotfiles配置部署失败！请检查stow命令是否可用或dotfiles目录结构"

