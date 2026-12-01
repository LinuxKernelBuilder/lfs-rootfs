# lfs-rootfs

从已卸载虚拟文件系统的 LFS 构建目录导出可校验的 RootFS。

运行 `sudo ./run.sh /mnt/lfs /tmp/lfs.tar.zst`。保留 numeric owner、ACL、扩展属性和硬链接，排除临时工具、缓存与 jhalfs 工作树。用同目录的 .sha256 核验。独立测试使用归档夹具。

## 验证

使用 Ubuntu 24.04。运行 `./test.sh` 执行与 PR 相同的验收。查看 Actions 工件 evidence 获取本次日志、摘要或原始测量结果。

项目原创脚本采用 MIT 许可证。外部软件及被处理的文件保留其上游许可证。
