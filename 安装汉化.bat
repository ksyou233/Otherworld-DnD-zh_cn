@echo off
chcp 65001 >nul
title Otherworld 全量汉化补丁 安装
powershell -NoProfile -ExecutionPolicy Bypass -File "%~dp0安装汉化.ps1"
