
<img width="370" height="703" alt="image" src="https://github.com/user-attachments/assets/2aed76d9-73a9-4ed6-977e-65d1df8b8d8b" />


<img width="370" height="703" alt="image" src="https://github.com/user-attachments/assets/ad6e154b-2c2e-4240-9797-9c5c1709e10d" />
<img width="371" height="714" alt="image" src="https://github.com/user-attachments/assets/a36fcf6d-439a-4c28-a11e-5dd72134b488" />
<img width="355" height="737" alt="image" src="https://github.com/user-attachments/assets/06503933-ee55-4352-988f-b5ec44a72f15" />
<img width="347" height="719" alt="image" src="https://github.com/user-attachments/assets/4bfdfa10-4018-4fe2-96c0-15326f2902c9" />
<img width="361" height="701" alt="image" src="https://github.com/user-attachments/assets/428fc577-c602-4eff-9a1c-972eb1f7b4ed" />
<img width="359" height="701" alt="image" src="https://github.com/user-attachments/assets/9c2b3a16-734b-4968-b7c5-0ed9e5ffc672" />
<img width="386" height="694" alt="image" src="https://github.com/user-attachments/assets/63a6c194-2c81-4c88-8e9c-d495a53af658" />
<img width="386" height="694" alt="image" src="https://github.com/user-attachments/assets/0bd43e70-8383-409a-9cc7-592fe5103d70" />

<!--
 * @Author: wangdazhuang
 * @Date: 2024-09-27 20:48:32
 * @LastEditTime: 2025-02-18 09:25:22
 * @LastEditors: wangdazhuang
 * @Description:
 * @FilePath: /pinchage_app/README.md
-->

cd 到当前路径
flutter pub get
dart run build_runner watch --delete-conflicting-outputs
然后再 flutter run

当在 ios 设备或者模拟器上 run 不起来的时候 cd 到 ios 目录下 并运行 pod install 命令，
如果还是运行不起来的话，cd 到 ios 目录下 删除 Podfile.lock 然后再运行 pod install

关于在 web 上运行调试的注意事项:

lib > src > http 目录下的两个文件

1.porxy.dart

/前端页面访问本地域名 将这里改成自己的本地 IP 地址
const String localHost = '192.168.1.248';

/// 要访问的服务端 api 地址
String realHttpURL = '<http://118.107.45.22:9754>';

2.environment_service

kbaseAPI 改成自己的本地 IP+代理端口号：

<http://192.168.1.248:5271>

3.运行 dart run porxy.dart 然后再启动 web 调试

清理缓存

```.sh
dart run build_runner clean
```

只执行一次构建并删除冲突的文件

```.sh
dart run build_runner build --delete-conflicting-outputs --verbose

```

持续监控文件变化并自动重新生成

```.sh
model报错的情况下 ，请运行这个命令：
dart run build_runner watch --delete-conflicting-outputs --verbose
```

报错图片路径找不到的话 可以运行 scripts 文件下的 auto_assets.sh 脚本

./fast_auto_assets.sh
fvm flutter pub run build_runner build --delete-conflicting-outputs
