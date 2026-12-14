# 苍穹外卖系统（基于课程项目二次开发）

基于黑马程序员《苍穹外卖》课程工程进行**二次开发**：独立补齐后端全部业务模块，
配套完成管理后台与用户点餐 H5 双端前端，并封装一键启停脚本与演示数据，本地约 3 分钟可部署运行。

> 本项目用于学习与课程设计，支付为本地模拟，未接入真实微信登录与支付渠道。

## 项目规模

| 项 | 数据 |
| --- | --- |
| 结构 | Maven 多模块：sky-common / sky-pojo / sky-server |
| 后端 | 123 个 Java 文件，Spring Boot 2.7.3 + MyBatis |
| 前端 | 管理后台 8 个页面 + 用户点餐端 7 个页面 |
| 代码量 | 前后端合计约 9,000 行源码 |
| 数据库 | MySQL 8，11 张表 |

## 二次开发增量

课程原工程以服务端接口为主，本仓库在其基础上完成了以下工作：

- **补齐后端全部业务模块**：员工、菜品（含口味）、套餐（含套餐菜品）、分类管理，购物车、下单结算、
  订单全流程（接单 / 拒单 / 派送 / 完成 / 取消）与收货地址管理；
- **配套双端前端**：从零搭建 Vue 3 管理后台与模拟小程序的用户点餐 H5，完成前后端联调；
- **工程化改造**：封装统一 `Result` 返回与全局异常处理，基于 AOP + 自定义注解实现公共字段自动填充，
  JWT 双拦截器隔离管理端与用户端鉴权；
- **数据与报表**：ECharts 营业额 / 订单 / 用户统计、销量 Top10 报表及 Apache POI Excel 导出；
- **开箱即用**：一键启停脚本、演示数据脚本、素材生成与截图脚本，JDK 21 兼容适配。

## 技术栈

| 层次 | 技术 |
| --- | --- |
| 后端 | Spring Boot 2.7.3 + MyBatis 2.2.0 + MySQL 8 + Druid + PageHelper + JWT(jjwt) + Knife4j + POI |
| 前端 | Vue 3.5 + Vite 5 + Vue Router 4 + Element Plus 2.14 + ECharts 5.6 + Axios |
| 构建 | Maven 多模块 + npm |

## 技术难点

- **双端鉴权隔离**：管理端用 `token`、用户端用 `authentication` 两套 JWT 拦截器分别校验，
  避免两端令牌混用与越权访问；
- **AOP 公共字段自动填充**：自定义注解 + 切面统一写入创建时间、创建人、更新时间、更新人，
  消除各业务方法中的重复赋值；
- **订单状态流转**：从下单、支付、接单、派送到完成 / 取消的完整状态机，配合工作台与统计报表聚合查询；
- **报表导出**：按日期区间聚合营业额、订单、用户数据，销量 Top10 通过 POI 生成 Excel。

## 功能

| 端 | 功能 |
| --- | --- |
| 管理后台 | 工作台（今日运营数据 + 近 7 日营业额）、订单管理、菜品管理、套餐管理、分类管理、员工管理、数据统计、营业状态 |
| 用户端 | 微信模拟登录、分类点餐、规格选择、购物车、结算下单、模拟支付、历史订单、取消订单、再来一单、订单详情、收货地址 |

## 目录结构

```
sky-take-out-plus/
├── sky-common/              # 通用模块：Result、常量、异常、JWT、工具类
├── sky-pojo/                # 实体、DTO、VO
├── sky-server/              # 控制器、业务、Mapper、启动类 SkyApplication
│   └── src/main/resources/  # application.yml / application-dev.yml / mapper XML
├── frontend/               # Vue3 前端（管理后台 + 用户点餐端）
│   └── src/views/admin/      # 管理端 8 个页面
│       src/views/user/       # 用户端 7 个页面
├── sql/                     # 建库 + 演示数据、reset.bat
├── upload/food/              # 菜品与套餐图片（本地 SVG，不依赖 OSS）
├── tools/                    # Maven settings、素材生成与截图脚本
├── 一键启动.bat / 停止服务.bat / build-backend.bat
├── start-backend.bat / start-frontend.bat
└── 启动说明.txt
```

## 快速开始

1. 启动 MySQL（默认 `127.0.0.1:3306`，`root / 1234`，可在 `application-dev.yml` 修改），
   执行 `sql/reset.bat` 导入建库脚本与演示数据（32 单历史订单、24 道菜、3 个套餐、7 个用户）。
2. 双击 `一键启动.bat`：自动起后端（8080）→ 起前端（5174）→ 打开浏览器。
3. 管理后台 `http://localhost:5174/#/admin/login`（`admin / 123456`）；
   用户点餐 `http://localhost:5174/#/u/login`（点「微信一键登录」，本地模拟 openid）。
4. 接口文档 `http://localhost:8080/doc.html`（Knife4j）。
5. 关闭服务：双击 `停止服务.bat`。

单独启动可用 `start-backend.bat` / `start-frontend.bat`，改动 Java 代码后用 `build-backend.bat` 重新打包。

## 主要接口

管理端（请求头 `token`）：

```
POST   /admin/employee/login          员工登录
GET    /admin/employee/page           员工分页
POST   /admin/category                新增分类      GET /admin/category/page
POST   /admin/dish                    新增菜品      GET /admin/dish/page
POST   /admin/setmeal                 新增套餐      GET /admin/setmeal/page
GET    /admin/order/conditionSearch   订单搜索      GET /admin/order/statistics
PUT    /admin/order/confirm           接单          PUT /admin/order/delivery/{id}
PUT    /admin/order/complete/{id}     完成
GET    /admin/workspace/businessData  工作台数据
GET    /admin/report/turnoverStatistics 营业额统计
GET    /admin/report/top10            销量 Top10
```

用户端（请求头 `authentication`）：

```
POST   /user/user/login               微信登录（本地模拟）
GET    /user/category/list            分类
GET    /user/dish/list                菜品（含口味）
GET    /user/setmeal/list             套餐
POST   /user/shoppingCart/add         加购
POST   /user/order/submit             下单          PUT  /user/order/payment
GET    /user/order/historyPage        历史订单
PUT    /user/order/cancel/{id}        取消订单
POST   /user/order/repetition/{id}    再来一单
GET    /user/addressBook/list         地址列表
```

## 工程成果

- 一键启停脚本与演示数据，本地约 3 分钟完成部署，无需手动配置环境；
- 素材生成脚本与截图脚本，保证演示数据可复现；
- 后端适配 JDK 21（lombok 1.18.46 + jaxb-api），JDK 8/11/17 同样可用。

## 说明

- 支付为本地模拟，提交订单后直接进入「待接单」；营业状态保存在内存（原版用 Redis），重启恢复营业中。
- 菜品图片为本地生成的 SVG，后台上传的图片保存在 `upload/`。
- `target/`、`node_modules/`、`dist/` 与构建产物未纳入版本管理。
