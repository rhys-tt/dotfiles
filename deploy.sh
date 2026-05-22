#!/bin/bash

# 获取当前脚本所在目录的绝对路径
DOTFILES_DIR=$(cd "$(dirname "$0")"; pwd)

echo "======================================="
echo "  开始自动化部署 Link Cyber Dotfiles  "
echo "======================================="

# 定义一个链接函数：参数1是源文件（仓库里），参数2是目标文件（系统家目录下）
link_file() {
    local source_file="$1"
    local target_file="$2"

    # 如果系统里已经存在该文件/文件夹，且不是软链接，先备份
    if [ -e "$target_file" ] && [ ! -L "$target_file" ]; then
        echo "发现现存的 $target_file ，正在备份至 ${target_file}.bak"
        mv "$target_file" "${target_file}.bak"
    # 如果已经是软链接，先删掉旧的链接
    elif [ -L "$target_file" ]; then
        rm "$target_file"
    fi

    # 创建软链接
    ln -s "$source_file" "$target_file"
    echo "✓ 已成功建立软链接: $target_file -> $source_file"
}

# 执行链接：把仓库里的 zshrc 软链接到 ~/.zshrc
# (如果你用的是 bash，请把下面这行改为: link_file "$DOTFILES_DIR/bashrc" "$HOME/.bashrc")
link_file "$DOTFILES_DIR/bashrc" "$HOME/.bashrc"
link_file "$DOTFILES_DIR/tmux.conf" "$HOME/.tmux.conf"
link_file "$DOTFILES_DIR/gitconfig" "$HOME/.gitconfig"
echo "======================================="
echo "部署完成！请运行 'source ~/.bashrc' 生效。"
echo "======================================="
