# NFSv3 兼容性实验室

用 Docker `unfs3`（用户态 NFSv3 服务器）模拟真实 NAS 的三种典型导出场景：
- `/data_ro`：`ro,insecure,no_root_squash`（只读挂载 `D:/nas_test_videos`）
- `/data_rw`：`rw,insecure,no_root_squash`（独立临时可写目录，不污染原视频）
- `/data_no_write`：`rw,insecure,root_squash,anonuid=65534,anongid=65534`（模拟无写权限）

端口映射（避开系统 111 / 2049）：
- `11111 -> 111` (rpcbind / portmap)
- `12048 -> 2048` (mountd)
- `12049 -> 2049` (nfsd)

## 启动 / 测试 / 停止
```powershell
cd tool\nfs_lab
docker compose -p nfslab up -d --build
cd ..\..
flutter test tool/nfs_lab/nfs_probe_test.dart --no-pub --concurrency=1
docker compose -p nfslab down
```
