# SMB 兼容性实验室

用 Docker 起多个 Samba 容器模拟不同 NAS，挂载 `D:/nas_test_videos`（只读），宿主端口 1445-1455（避开 Windows 自带的 445）。

## 启动 / 停止
```powershell
cd tool\smb_lab
docker compose -p smblab --profile all up -d --build   # 全部；也可用 --profile a / b / c
docker compose -p smblab --profile all down            # 停止并删除
```

## 本机探测
```powershell
flutter test tool/smb_lab/smb_probe_test.dart --no-pub --concurrency=1
# 只跑部分：$env:SMB_LAB_ONLY="A2,B2"
```
探测脚本用 `flutter test` 跑，因为 `SmbMediaSource` 间接依赖 `package:flutter`，`dart run` 无法运行。

## 真机连接
手机填电脑局域网 IP + 下表端口。需放行防火墙 TCP 1445-1455。

| 编号 | 端口 | 共享名 | 账号 / 密码 | 模拟 |
| :-- | :-- | :-- | :-- | :-- |
| A1 | 1445 | photo | 匿名（留空） | 匿名访问 |
| A2 | 1446 | photo | guest / 空 | 访客 |
| A3 | 1447 | photo | test / 123456 | 普通密码 |
| A4 | 1448 | photo | test / `P@ss#1!w0rd%` | 特殊字符密码 |
| A5 | 1449 | 单位 | test / 123456 | 中文共享名 |
| B1 | 1450 | photo | test / 123456 | 签名强制 + 仅 NTLMv2 |
| B2 | 1451 | photo | test / 123456 | 仅 SMB3 |
| B3 | 1452 | photo | test / 123456 | SMB3 + 加密 |
| C1 | 1453 | lexar | 匿名 | 老固件 NT1~SMB2 |
| C2 | 1454 | lexar | test / 123456 | 仅 SMB1 + NTLMv1 |
| C3 | 1455 | lexar | test / 123456 | Samba 4.14，SMB2.0~2.1 |

A、B 组为 Samba 4.18（Alpine 3.19），C 组为 Samba 4.14（Alpine 3.14）。
