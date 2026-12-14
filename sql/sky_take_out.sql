
/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!50503 SET NAMES utf8mb4 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;

/*!40000 DROP DATABASE IF EXISTS `sky_take_out`*/;

CREATE DATABASE /*!32312 IF NOT EXISTS*/ `sky_take_out` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci */ /*!80016 DEFAULT ENCRYPTION='N' */;

USE `sky_take_out`;
DROP TABLE IF EXISTS `address_book`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `address_book` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '主键',
  `user_id` bigint NOT NULL COMMENT '用户id',
  `consignee` varchar(50) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin DEFAULT NULL COMMENT '收货人',
  `sex` varchar(2) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin DEFAULT NULL COMMENT '性别',
  `phone` varchar(11) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NOT NULL COMMENT '手机号',
  `province_code` varchar(12) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '省级区划编号',
  `province_name` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '省级名称',
  `city_code` varchar(12) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '市级区划编号',
  `city_name` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '市级名称',
  `district_code` varchar(12) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '区级区划编号',
  `district_name` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '区级名称',
  `detail` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '详细地址',
  `label` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '标签',
  `is_default` tinyint(1) NOT NULL DEFAULT '0' COMMENT '默认 0 否 1是',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_bin COMMENT='地址簿';
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `address_book` WRITE;
/*!40000 ALTER TABLE `address_book` DISABLE KEYS */;
INSERT INTO `address_book` VALUES (1,1,'张小雅','0','13800000000','110000','北京市','110100','北京市','110105','朝阳区','望京街道阜通东大街 6 号院 3 号楼 1201','公司',1),(2,1,'张小雅','0','13800000000','110000','北京市','110100','北京市','110108','海淀区','中关村大街 27 号 8 层','家',0);
/*!40000 ALTER TABLE `address_book` ENABLE KEYS */;
UNLOCK TABLES;
DROP TABLE IF EXISTS `category`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `category` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '主键',
  `type` int DEFAULT NULL COMMENT '类型   1 菜品分类 2 套餐分类',
  `name` varchar(32) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NOT NULL COMMENT '分类名称',
  `sort` int NOT NULL DEFAULT '0' COMMENT '顺序',
  `status` int DEFAULT NULL COMMENT '分类状态 0:禁用，1:启用',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `create_user` bigint DEFAULT NULL COMMENT '创建人',
  `update_user` bigint DEFAULT NULL COMMENT '修改人',
  PRIMARY KEY (`id`),
  UNIQUE KEY `idx_category_name` (`name`)
) ENGINE=InnoDB AUTO_INCREMENT=23 DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_bin COMMENT='菜品及套餐分类';
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `category` WRITE;
/*!40000 ALTER TABLE `category` DISABLE KEYS */;
INSERT INTO `category` VALUES (11,1,'酒水饮料',10,1,'2022-06-09 22:09:18','2022-06-09 22:09:18',1,1),(12,1,'传统主食',9,1,'2022-06-09 22:09:32','2022-06-09 22:18:53',1,1),(13,2,'人气套餐',12,1,'2022-06-09 22:11:38','2022-06-10 11:04:40',1,1),(15,2,'商务套餐',13,1,'2022-06-09 22:14:10','2022-06-10 11:04:48',1,1),(16,1,'蜀味烤鱼',4,1,'2022-06-09 22:15:37','2022-08-31 14:27:25',1,1),(17,1,'蜀味牛蛙',5,1,'2022-06-09 22:16:14','2022-08-31 14:39:44',1,1),(18,1,'特色蒸菜',6,1,'2022-06-09 22:17:42','2022-06-09 22:17:42',1,1),(19,1,'新鲜时蔬',7,1,'2022-06-09 22:18:12','2022-06-09 22:18:28',1,1),(20,1,'水煮鱼',8,1,'2022-06-09 22:22:29','2022-06-09 22:23:45',1,1),(21,1,'汤类',11,1,'2022-06-10 10:51:47','2022-06-10 10:51:47',1,1);
/*!40000 ALTER TABLE `category` ENABLE KEYS */;
UNLOCK TABLES;
DROP TABLE IF EXISTS `dish`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `dish` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '主键',
  `name` varchar(32) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NOT NULL COMMENT '菜品名称',
  `category_id` bigint NOT NULL COMMENT '菜品分类id',
  `price` decimal(10,2) DEFAULT NULL COMMENT '菜品价格',
  `image` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin DEFAULT NULL COMMENT '图片',
  `description` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin DEFAULT NULL COMMENT '描述信息',
  `status` int DEFAULT '1' COMMENT '0 停售 1 起售',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `create_user` bigint DEFAULT NULL COMMENT '创建人',
  `update_user` bigint DEFAULT NULL COMMENT '修改人',
  PRIMARY KEY (`id`),
  UNIQUE KEY `idx_dish_name` (`name`)
) ENGINE=InnoDB AUTO_INCREMENT=70 DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_bin COMMENT='菜品';
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `dish` WRITE;
/*!40000 ALTER TABLE `dish` DISABLE KEYS */;
INSERT INTO `dish` VALUES (46,'王老吉',11,6.00,'/upload/food/dish_46.svg','',1,'2022-06-09 22:40:47','2022-06-09 22:40:47',1,1),(47,'北冰洋',11,4.00,'/upload/food/dish_47.svg','还是小时候的味道',1,'2022-06-10 09:18:49','2022-06-10 09:18:49',1,1),(48,'雪花啤酒',11,4.00,'/upload/food/dish_48.svg','',1,'2022-06-10 09:22:54','2022-06-10 09:22:54',1,1),(49,'米饭',12,2.00,'/upload/food/dish_49.svg','精选五常大米',1,'2022-06-10 09:30:17','2022-06-10 09:30:17',1,1),(50,'馒头',12,1.00,'/upload/food/dish_50.svg','优质面粉',1,'2022-06-10 09:34:28','2022-06-10 09:34:28',1,1),(51,'老坛酸菜鱼',20,56.00,'/upload/food/dish_51.svg','原料：汤，草鱼，酸菜',1,'2022-06-10 09:40:51','2022-06-10 09:40:51',1,1),(52,'经典酸菜鮰鱼',20,66.00,'/upload/food/dish_52.svg','原料：酸菜，江团，鮰鱼',1,'2022-06-10 09:46:02','2022-06-10 09:46:02',1,1),(53,'蜀味水煮草鱼',20,38.00,'/upload/food/dish_53.svg','原料：草鱼，汤',1,'2022-06-10 09:48:37','2022-06-10 09:48:37',1,1),(54,'清炒小油菜',19,18.00,'/upload/food/dish_54.svg','原料：小油菜',1,'2022-06-10 09:51:46','2022-06-10 09:51:46',1,1),(55,'蒜蓉娃娃菜',19,18.00,'/upload/food/dish_55.svg','原料：蒜，娃娃菜',1,'2022-06-10 09:53:37','2022-06-10 09:53:37',1,1),(56,'清炒西兰花',19,18.00,'/upload/food/dish_56.svg','原料：西兰花',1,'2022-06-10 09:55:44','2022-06-10 09:55:44',1,1),(57,'炝炒圆白菜',19,18.00,'/upload/food/dish_57.svg','原料：圆白菜',1,'2022-06-10 09:58:35','2022-06-10 09:58:35',1,1),(58,'清蒸鲈鱼',18,98.00,'/upload/food/dish_58.svg','原料：鲈鱼',1,'2022-06-10 10:12:28','2022-06-10 10:12:28',1,1),(59,'东坡肘子',18,138.00,'/upload/food/dish_59.svg','原料：猪肘棒',1,'2022-06-10 10:24:03','2022-06-10 10:24:03',1,1),(60,'梅菜扣肉',18,58.00,'/upload/food/dish_60.svg','原料：猪肉，梅菜',1,'2022-06-10 10:26:03','2022-06-10 10:26:03',1,1),(61,'剁椒鱼头',18,66.00,'/upload/food/dish_61.svg','原料：鲢鱼，剁椒',1,'2022-06-10 10:28:54','2022-06-10 10:28:54',1,1),(62,'金汤酸菜牛蛙',17,88.00,'/upload/food/dish_62.svg','原料：鲜活牛蛙，酸菜',1,'2022-06-10 10:33:05','2022-06-10 10:33:05',1,1),(63,'香锅牛蛙',17,88.00,'/upload/food/dish_63.svg','配料：鲜活牛蛙，莲藕，青笋',1,'2022-06-10 10:35:40','2022-06-10 10:35:40',1,1),(64,'馋嘴牛蛙',17,88.00,'/upload/food/dish_64.svg','配料：鲜活牛蛙，丝瓜，黄豆芽',1,'2022-06-10 10:37:52','2022-06-10 10:37:52',1,1),(65,'草鱼2斤',16,68.00,'/upload/food/dish_65.svg','原料：草鱼，黄豆芽，莲藕',1,'2022-06-10 10:41:08','2022-06-10 10:41:08',1,1),(66,'江团鱼2斤',16,119.00,'/upload/food/dish_66.svg','配料：江团鱼，黄豆芽，莲藕',1,'2022-06-10 10:42:42','2022-06-10 10:42:42',1,1),(67,'鮰鱼2斤',16,72.00,'/upload/food/dish_67.svg','原料：鮰鱼，黄豆芽，莲藕',1,'2022-06-10 10:43:56','2022-06-10 10:43:56',1,1),(68,'鸡蛋汤',21,4.00,'/upload/food/dish_68.svg','配料：鸡蛋，紫菜',1,'2022-06-10 10:54:25','2022-06-10 10:54:25',1,1),(69,'平菇豆腐汤',21,6.00,'/upload/food/dish_69.svg','配料：豆腐，平菇',1,'2022-06-10 10:55:02','2022-06-10 10:55:02',1,1);
/*!40000 ALTER TABLE `dish` ENABLE KEYS */;
UNLOCK TABLES;
DROP TABLE IF EXISTS `dish_flavor`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `dish_flavor` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '主键',
  `dish_id` bigint NOT NULL COMMENT '菜品',
  `name` varchar(32) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin DEFAULT NULL COMMENT '口味名称',
  `value` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin DEFAULT NULL COMMENT '口味数据list',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=104 DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_bin COMMENT='菜品口味关系表';
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `dish_flavor` WRITE;
/*!40000 ALTER TABLE `dish_flavor` DISABLE KEYS */;
INSERT INTO `dish_flavor` VALUES (40,10,'甜味','[\"无糖\",\"少糖\",\"半糖\",\"多糖\",\"全糖\"]'),(41,7,'忌口','[\"不要葱\",\"不要蒜\",\"不要香菜\",\"不要辣\"]'),(42,7,'温度','[\"热饮\",\"常温\",\"去冰\",\"少冰\",\"多冰\"]'),(45,6,'忌口','[\"不要葱\",\"不要蒜\",\"不要香菜\",\"不要辣\"]'),(46,6,'辣度','[\"不辣\",\"微辣\",\"中辣\",\"重辣\"]'),(47,5,'辣度','[\"不辣\",\"微辣\",\"中辣\",\"重辣\"]'),(48,5,'甜味','[\"无糖\",\"少糖\",\"半糖\",\"多糖\",\"全糖\"]'),(49,2,'甜味','[\"无糖\",\"少糖\",\"半糖\",\"多糖\",\"全糖\"]'),(50,4,'甜味','[\"无糖\",\"少糖\",\"半糖\",\"多糖\",\"全糖\"]'),(51,3,'甜味','[\"无糖\",\"少糖\",\"半糖\",\"多糖\",\"全糖\"]'),(52,3,'忌口','[\"不要葱\",\"不要蒜\",\"不要香菜\",\"不要辣\"]'),(86,52,'忌口','[\"不要葱\",\"不要蒜\",\"不要香菜\",\"不要辣\"]'),(87,52,'辣度','[\"不辣\",\"微辣\",\"中辣\",\"重辣\"]'),(88,51,'忌口','[\"不要葱\",\"不要蒜\",\"不要香菜\",\"不要辣\"]'),(89,51,'辣度','[\"不辣\",\"微辣\",\"中辣\",\"重辣\"]'),(92,53,'忌口','[\"不要葱\",\"不要蒜\",\"不要香菜\",\"不要辣\"]'),(93,53,'辣度','[\"不辣\",\"微辣\",\"中辣\",\"重辣\"]'),(94,54,'忌口','[\"不要葱\",\"不要蒜\",\"不要香菜\"]'),(95,56,'忌口','[\"不要葱\",\"不要蒜\",\"不要香菜\",\"不要辣\"]'),(96,57,'忌口','[\"不要葱\",\"不要蒜\",\"不要香菜\",\"不要辣\"]'),(97,60,'忌口','[\"不要葱\",\"不要蒜\",\"不要香菜\",\"不要辣\"]'),(101,66,'辣度','[\"不辣\",\"微辣\",\"中辣\",\"重辣\"]'),(102,67,'辣度','[\"不辣\",\"微辣\",\"中辣\",\"重辣\"]'),(103,65,'辣度','[\"不辣\",\"微辣\",\"中辣\",\"重辣\"]');
/*!40000 ALTER TABLE `dish_flavor` ENABLE KEYS */;
UNLOCK TABLES;
DROP TABLE IF EXISTS `employee`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `employee` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '主键',
  `name` varchar(32) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NOT NULL COMMENT '姓名',
  `username` varchar(32) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NOT NULL COMMENT '用户名',
  `password` varchar(64) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NOT NULL COMMENT '密码',
  `phone` varchar(11) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NOT NULL COMMENT '手机号',
  `sex` varchar(2) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NOT NULL COMMENT '性别',
  `id_number` varchar(18) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NOT NULL COMMENT '身份证号',
  `status` int NOT NULL DEFAULT '1' COMMENT '状态 0:禁用，1:启用',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `create_user` bigint DEFAULT NULL COMMENT '创建人',
  `update_user` bigint DEFAULT NULL COMMENT '修改人',
  PRIMARY KEY (`id`),
  UNIQUE KEY `idx_username` (`username`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_bin COMMENT='员工信息';
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `employee` WRITE;
/*!40000 ALTER TABLE `employee` DISABLE KEYS */;
INSERT INTO `employee` VALUES (1,'管理员','admin','123456','13812312312','1','110101199001010047',1,'2022-02-15 15:51:20','2022-02-17 09:16:20',10,1);
/*!40000 ALTER TABLE `employee` ENABLE KEYS */;
UNLOCK TABLES;
DROP TABLE IF EXISTS `order_detail`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `order_detail` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '主键',
  `name` varchar(32) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin DEFAULT NULL COMMENT '名字',
  `image` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin DEFAULT NULL COMMENT '图片',
  `order_id` bigint NOT NULL COMMENT '订单id',
  `dish_id` bigint DEFAULT NULL COMMENT '菜品id',
  `setmeal_id` bigint DEFAULT NULL COMMENT '套餐id',
  `dish_flavor` varchar(50) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin DEFAULT NULL COMMENT '口味',
  `number` int NOT NULL DEFAULT '1' COMMENT '数量',
  `amount` decimal(10,2) NOT NULL COMMENT '金额',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=105 DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_bin COMMENT='订单明细表';
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `order_detail` WRITE;
/*!40000 ALTER TABLE `order_detail` DISABLE KEYS */;
INSERT INTO `order_detail` VALUES (5,'江团鱼2斤','/upload/food/dish_66.svg',1,66,NULL,NULL,1,119.00),(6,'老坛酸菜鱼','/upload/food/dish_51.svg',1,51,NULL,NULL,1,56.00),(7,'平菇豆腐汤','/upload/food/dish_69.svg',2,69,NULL,NULL,1,6.00),(8,'蜀味水煮草鱼','/upload/food/dish_53.svg',2,53,NULL,NULL,1,38.00),(9,'鸡蛋汤','/upload/food/dish_68.svg',2,68,NULL,NULL,2,8.00),(10,'蒜蓉娃娃菜','/upload/food/dish_55.svg',2,55,NULL,NULL,1,18.00),(11,'草鱼2斤','/upload/food/dish_65.svg',3,65,NULL,NULL,2,136.00),(12,'馋嘴牛蛙','/upload/food/dish_64.svg',3,64,NULL,NULL,2,176.00),(13,'剁椒鱼头','/upload/food/dish_61.svg',3,61,NULL,NULL,1,66.00),(14,'平菇豆腐汤','/upload/food/dish_69.svg',3,69,NULL,NULL,1,6.00),(15,'江团鱼2斤','/upload/food/dish_66.svg',4,66,NULL,NULL,1,119.00),(16,'蒜蓉娃娃菜','/upload/food/dish_55.svg',4,55,NULL,NULL,1,18.00),(17,'清炒小油菜','/upload/food/dish_54.svg',4,54,NULL,NULL,2,36.00),(18,'清炒小油菜','/upload/food/dish_54.svg',5,54,NULL,NULL,1,18.00),(19,'馒头','/upload/food/dish_50.svg',5,50,NULL,NULL,2,2.00),(20,'米饭','/upload/food/dish_49.svg',6,49,NULL,NULL,1,2.00),(21,'馋嘴牛蛙','/upload/food/dish_64.svg',6,64,NULL,NULL,2,176.00),(22,'江团鱼2斤','/upload/food/dish_66.svg',6,66,NULL,NULL,1,119.00),(23,'梅菜扣肉','/upload/food/dish_60.svg',6,60,NULL,NULL,2,116.00),(24,'蒜蓉娃娃菜','/upload/food/dish_55.svg',7,55,NULL,NULL,2,36.00),(25,'米饭','/upload/food/dish_49.svg',7,49,NULL,NULL,1,2.00),(26,'清蒸鲈鱼','/upload/food/dish_58.svg',8,58,NULL,NULL,2,196.00),(27,'经典酸菜鮰鱼','/upload/food/dish_52.svg',8,52,NULL,NULL,1,66.00),(28,'馒头','/upload/food/dish_50.svg',8,50,NULL,NULL,1,1.00),(29,'草鱼2斤','/upload/food/dish_65.svg',8,65,NULL,NULL,1,68.00),(30,'梅菜扣肉','/upload/food/dish_60.svg',9,60,NULL,NULL,1,58.00),(31,'北冰洋','/upload/food/dish_47.svg',9,47,NULL,NULL,2,8.00),(32,'清蒸鲈鱼','/upload/food/dish_58.svg',9,58,NULL,NULL,2,196.00),(33,'金汤酸菜牛蛙','/upload/food/dish_62.svg',9,62,NULL,NULL,2,176.00),(34,'鮰鱼2斤','/upload/food/dish_67.svg',10,67,NULL,NULL,1,72.00),(35,'清炒小油菜','/upload/food/dish_54.svg',10,54,NULL,NULL,1,18.00),(36,'雪花啤酒','/upload/food/dish_48.svg',10,48,NULL,NULL,2,8.00),(37,'清蒸鲈鱼','/upload/food/dish_58.svg',11,58,NULL,NULL,2,196.00),(38,'清炒西兰花','/upload/food/dish_56.svg',11,56,NULL,NULL,2,36.00),(39,'炝炒圆白菜','/upload/food/dish_57.svg',11,57,NULL,NULL,2,36.00),(40,'金汤酸菜牛蛙','/upload/food/dish_62.svg',12,62,NULL,NULL,2,176.00),(41,'馒头','/upload/food/dish_50.svg',12,50,NULL,NULL,2,2.00),(42,'王老吉','/upload/food/dish_46.svg',12,46,NULL,NULL,1,6.00),(43,'清蒸鲈鱼','/upload/food/dish_58.svg',12,58,NULL,NULL,1,98.00),(44,'经典酸菜鮰鱼','/upload/food/dish_52.svg',13,52,NULL,NULL,2,132.00),(45,'馋嘴牛蛙','/upload/food/dish_64.svg',13,64,NULL,NULL,2,176.00),(46,'王老吉','/upload/food/dish_46.svg',14,46,NULL,NULL,1,6.00),(47,'梅菜扣肉','/upload/food/dish_60.svg',14,60,NULL,NULL,2,116.00),(48,'老坛酸菜鱼','/upload/food/dish_51.svg',15,51,NULL,NULL,1,56.00),(49,'北冰洋','/upload/food/dish_47.svg',15,47,NULL,NULL,2,8.00),(50,'清炒小油菜','/upload/food/dish_54.svg',15,54,NULL,NULL,1,18.00),(51,'江团鱼2斤','/upload/food/dish_66.svg',16,66,NULL,NULL,1,119.00),(52,'东坡肘子','/upload/food/dish_59.svg',16,59,NULL,NULL,2,276.00),(53,'老坛酸菜鱼','/upload/food/dish_51.svg',16,51,NULL,NULL,2,112.00),(54,'蒜蓉娃娃菜','/upload/food/dish_55.svg',17,55,NULL,NULL,2,36.00),(55,'鸡蛋汤','/upload/food/dish_68.svg',17,68,NULL,NULL,1,4.00),(56,'东坡肘子','/upload/food/dish_59.svg',18,59,NULL,NULL,2,276.00),(57,'清炒小油菜','/upload/food/dish_54.svg',18,54,NULL,NULL,1,18.00),(58,'炝炒圆白菜','/upload/food/dish_57.svg',19,57,NULL,NULL,2,36.00),(59,'清炒西兰花','/upload/food/dish_56.svg',19,56,NULL,NULL,2,36.00),(60,'雪花啤酒','/upload/food/dish_48.svg',19,48,NULL,NULL,2,8.00),(61,'鮰鱼2斤','/upload/food/dish_67.svg',19,67,NULL,NULL,2,144.00),(62,'米饭','/upload/food/dish_49.svg',20,49,NULL,NULL,2,4.00),(63,'王老吉','/upload/food/dish_46.svg',20,46,NULL,NULL,1,6.00),(64,'平菇豆腐汤','/upload/food/dish_69.svg',20,69,NULL,NULL,1,6.00),(65,'北冰洋','/upload/food/dish_47.svg',20,47,NULL,NULL,2,8.00),(66,'馋嘴牛蛙','/upload/food/dish_64.svg',21,64,NULL,NULL,2,176.00),(67,'雪花啤酒','/upload/food/dish_48.svg',21,48,NULL,NULL,1,4.00),(68,'鮰鱼2斤','/upload/food/dish_67.svg',21,67,NULL,NULL,1,72.00),(69,'梅菜扣肉','/upload/food/dish_60.svg',21,60,NULL,NULL,2,116.00),(70,'馋嘴牛蛙','/upload/food/dish_64.svg',22,64,NULL,NULL,1,88.00),(71,'鸡蛋汤','/upload/food/dish_68.svg',22,68,NULL,NULL,2,8.00),(72,'平菇豆腐汤','/upload/food/dish_69.svg',22,69,NULL,NULL,1,6.00),(73,'梅菜扣肉','/upload/food/dish_60.svg',22,60,NULL,NULL,2,116.00),(74,'平菇豆腐汤','/upload/food/dish_69.svg',23,69,NULL,NULL,1,6.00),(75,'雪花啤酒','/upload/food/dish_48.svg',23,48,NULL,NULL,2,8.00),(76,'清炒小油菜','/upload/food/dish_54.svg',23,54,NULL,NULL,2,36.00),(77,'馋嘴牛蛙','/upload/food/dish_64.svg',23,64,NULL,NULL,2,176.00),(78,'梅菜扣肉','/upload/food/dish_60.svg',24,60,NULL,NULL,1,58.00),(79,'炝炒圆白菜','/upload/food/dish_57.svg',24,57,NULL,NULL,2,36.00),(80,'平菇豆腐汤','/upload/food/dish_69.svg',24,69,NULL,NULL,2,12.00),(81,'平菇豆腐汤','/upload/food/dish_69.svg',25,69,NULL,NULL,1,6.00),(82,'鸡蛋汤','/upload/food/dish_68.svg',25,68,NULL,NULL,1,4.00),(83,'草鱼2斤','/upload/food/dish_65.svg',25,65,NULL,NULL,2,136.00),(84,'炝炒圆白菜','/upload/food/dish_57.svg',25,57,NULL,NULL,1,18.00),(85,'平菇豆腐汤','/upload/food/dish_69.svg',26,69,NULL,NULL,1,6.00),(86,'炝炒圆白菜','/upload/food/dish_57.svg',26,57,NULL,NULL,2,36.00),(87,'金汤酸菜牛蛙','/upload/food/dish_62.svg',26,62,NULL,NULL,2,176.00),(88,'香锅牛蛙','/upload/food/dish_63.svg',26,63,NULL,NULL,1,88.00),(89,'经典酸菜鮰鱼','/upload/food/dish_52.svg',27,52,NULL,NULL,1,66.00),(90,'平菇豆腐汤','/upload/food/dish_69.svg',27,69,NULL,NULL,2,12.00),(91,'馒头','/upload/food/dish_50.svg',27,50,NULL,NULL,2,2.00),(92,'东坡肘子','/upload/food/dish_59.svg',27,59,NULL,NULL,2,276.00),(93,'鮰鱼2斤','/upload/food/dish_67.svg',28,67,NULL,NULL,2,144.00),(94,'鸡蛋汤','/upload/food/dish_68.svg',28,68,NULL,NULL,2,8.00),(95,'香锅牛蛙','/upload/food/dish_63.svg',29,63,NULL,NULL,2,176.00),(96,'老坛酸菜鱼','/upload/food/dish_51.svg',29,51,NULL,NULL,1,56.00),(97,'王老吉','/upload/food/dish_46.svg',30,46,NULL,NULL,2,12.00),(98,'东坡肘子','/upload/food/dish_59.svg',30,59,NULL,NULL,1,138.00),(99,'老坛酸菜鱼','/upload/food/dish_51.svg',31,51,NULL,NULL,1,56.00),(100,'蜀味双人餐','/upload/food/setmeal_1.svg',31,NULL,1,NULL,1,128.00),(101,'老坛酸菜鱼','/upload/food/dish_51.svg',32,51,NULL,NULL,1,56.00),(102,'蜀味双人餐','/upload/food/setmeal_1.svg',32,NULL,1,NULL,1,128.00),(103,'东坡肘子','/upload/food/dish_59.svg',32,59,NULL,NULL,1,138.00),(104,'王老吉','/upload/food/dish_46.svg',32,46,NULL,NULL,1,6.00);
/*!40000 ALTER TABLE `order_detail` ENABLE KEYS */;
UNLOCK TABLES;
DROP TABLE IF EXISTS `orders`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `orders` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '主键',
  `number` varchar(50) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin DEFAULT NULL COMMENT '订单号',
  `status` int NOT NULL DEFAULT '1' COMMENT '订单状态 1待付款 2待接单 3已接单 4派送中 5已完成 6已取消 7退款',
  `user_id` bigint NOT NULL COMMENT '下单用户',
  `address_book_id` bigint NOT NULL COMMENT '地址id',
  `order_time` datetime NOT NULL COMMENT '下单时间',
  `checkout_time` datetime DEFAULT NULL COMMENT '结账时间',
  `pay_method` int NOT NULL DEFAULT '1' COMMENT '支付方式 1微信,2支付宝',
  `pay_status` tinyint NOT NULL DEFAULT '0' COMMENT '支付状态 0未支付 1已支付 2退款',
  `amount` decimal(10,2) NOT NULL COMMENT '实收金额',
  `remark` varchar(100) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin DEFAULT NULL COMMENT '备注',
  `phone` varchar(11) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin DEFAULT NULL COMMENT '手机号',
  `address` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin DEFAULT NULL COMMENT '地址',
  `user_name` varchar(32) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin DEFAULT NULL COMMENT '用户名称',
  `consignee` varchar(32) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin DEFAULT NULL COMMENT '收货人',
  `cancel_reason` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin DEFAULT NULL COMMENT '订单取消原因',
  `rejection_reason` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin DEFAULT NULL COMMENT '订单拒绝原因',
  `cancel_time` datetime DEFAULT NULL COMMENT '订单取消时间',
  `estimated_delivery_time` datetime DEFAULT NULL COMMENT '预计送达时间',
  `delivery_status` tinyint(1) NOT NULL DEFAULT '1' COMMENT '配送状态  1立即送出  0选择具体时间',
  `delivery_time` datetime DEFAULT NULL COMMENT '送达时间',
  `pack_amount` int DEFAULT NULL COMMENT '打包费',
  `tableware_number` int DEFAULT NULL COMMENT '餐具数量',
  `tableware_status` tinyint(1) NOT NULL DEFAULT '1' COMMENT '餐具数量状态  1按餐量提供  0选择具体数量',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=33 DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_bin COMMENT='订单表';
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `orders` WRITE;
/*!40000 ALTER TABLE `orders` DISABLE KEYS */;
INSERT INTO `orders` VALUES (1,'202610281001',5,1,1,'2026-10-28 12:10:00','2026-10-28 12:10:00',1,1,177.00,'少放辣','13800000000','北京市朝阳区望京街道阜通东大街 6 号院 3 号楼 1201','张小雅','张小雅',NULL,NULL,NULL,'2026-10-28 12:10:00',1,'2026-10-28 13:10:00',2,2,1),(2,'202610281002',5,1,1,'2026-10-28 18:16:00','2026-10-28 18:16:00',1,1,72.00,'少放辣','13800000000','北京市朝阳区望京街道阜通东大街 6 号院 3 号楼 1201','张小雅','张小雅',NULL,NULL,NULL,'2026-10-28 18:16:00',1,'2026-10-28 19:16:00',2,2,1),(3,'202610281003',5,1,1,'2026-10-28 15:41:00','2026-10-28 15:41:00',1,1,386.00,'少放辣','13800000000','北京市朝阳区望京街道阜通东大街 6 号院 3 号楼 1201','张小雅','张小雅',NULL,NULL,NULL,'2026-10-28 15:41:00',1,'2026-10-28 16:41:00',2,2,1),(4,'202610291004',5,1,1,'2026-10-29 10:04:00','2026-10-29 10:04:00',1,1,175.00,'少放辣','13800000000','北京市朝阳区望京街道阜通东大街 6 号院 3 号楼 1201','张小雅','张小雅',NULL,NULL,NULL,'2026-10-29 10:04:00',1,'2026-10-29 11:04:00',2,2,1),(5,'202610291005',5,1,1,'2026-10-29 15:02:00','2026-10-29 15:02:00',1,1,22.00,'少放辣','13800000000','北京市朝阳区望京街道阜通东大街 6 号院 3 号楼 1201','张小雅','张小雅',NULL,NULL,NULL,'2026-10-29 15:02:00',1,'2026-10-29 16:02:00',2,2,1),(6,'202610291006',5,1,1,'2026-10-29 14:02:00','2026-10-29 14:02:00',1,1,415.00,'少放辣','13800000000','北京市朝阳区望京街道阜通东大街 6 号院 3 号楼 1201','张小雅','张小雅',NULL,NULL,NULL,'2026-10-29 14:02:00',1,'2026-10-29 15:02:00',2,2,1),(7,'202610301007',5,1,1,'2026-10-30 10:53:00','2026-10-30 10:53:00',1,1,40.00,'少放辣','13800000000','北京市朝阳区望京街道阜通东大街 6 号院 3 号楼 1201','张小雅','张小雅',NULL,NULL,NULL,'2026-10-30 10:53:00',1,'2026-10-30 11:53:00',2,2,1),(8,'202610301008',5,1,1,'2026-10-30 18:06:00','2026-10-30 18:06:00',1,1,333.00,'少放辣','13800000000','北京市朝阳区望京街道阜通东大街 6 号院 3 号楼 1201','张小雅','张小雅',NULL,NULL,NULL,'2026-10-30 18:06:00',1,'2026-10-30 19:06:00',2,2,1),(9,'202610301009',5,1,1,'2026-10-30 12:59:00','2026-10-30 12:59:00',1,1,440.00,'少放辣','13800000000','北京市朝阳区望京街道阜通东大街 6 号院 3 号楼 1201','张小雅','张小雅',NULL,NULL,NULL,'2026-10-30 12:59:00',1,'2026-10-30 13:59:00',2,2,1),(10,'202610301010',5,1,1,'2026-10-30 19:22:00','2026-10-30 19:22:00',1,1,100.00,'少放辣','13800000000','北京市朝阳区望京街道阜通东大街 6 号院 3 号楼 1201','张小雅','张小雅',NULL,NULL,NULL,'2026-10-30 19:22:00',1,'2026-10-30 20:22:00',2,2,1),(11,'202610311011',5,1,1,'2026-10-31 20:03:00','2026-10-31 20:03:00',1,1,270.00,'少放辣','13800000000','北京市朝阳区望京街道阜通东大街 6 号院 3 号楼 1201','张小雅','张小雅',NULL,NULL,NULL,'2026-10-31 20:03:00',1,'2026-10-31 21:03:00',2,2,1),(12,'202610311012',5,1,1,'2026-10-31 11:17:00','2026-10-31 11:17:00',1,1,284.00,'少放辣','13800000000','北京市朝阳区望京街道阜通东大街 6 号院 3 号楼 1201','张小雅','张小雅',NULL,NULL,NULL,'2026-10-31 11:17:00',1,'2026-10-31 12:17:00',2,2,1),(13,'202610311013',5,1,1,'2026-10-31 14:43:00','2026-10-31 14:43:00',1,1,310.00,'少放辣','13800000000','北京市朝阳区望京街道阜通东大街 6 号院 3 号楼 1201','张小雅','张小雅',NULL,NULL,NULL,'2026-10-31 14:43:00',1,'2026-10-31 15:43:00',2,2,1),(14,'202610311014',5,1,1,'2026-10-31 10:43:00','2026-10-31 10:43:00',1,1,124.00,'少放辣','13800000000','北京市朝阳区望京街道阜通东大街 6 号院 3 号楼 1201','张小雅','张小雅',NULL,NULL,NULL,'2026-10-31 10:43:00',1,'2026-10-31 11:43:00',2,2,1),(15,'202610311015',5,1,1,'2026-10-31 12:48:00','2026-10-31 12:48:00',1,1,84.00,'少放辣','13800000000','北京市朝阳区望京街道阜通东大街 6 号院 3 号楼 1201','张小雅','张小雅',NULL,NULL,NULL,'2026-10-31 12:48:00',1,'2026-10-31 13:48:00',2,2,1),(16,'202610311016',5,1,1,'2026-10-31 20:36:00','2026-10-31 20:36:00',1,1,509.00,'少放辣','13800000000','北京市朝阳区望京街道阜通东大街 6 号院 3 号楼 1201','张小雅','张小雅',NULL,NULL,NULL,'2026-10-31 20:36:00',1,'2026-10-31 21:36:00',2,2,1),(17,'202611011017',5,1,1,'2026-11-01 11:35:00','2026-11-01 11:35:00',1,1,42.00,'少放辣','13800000000','北京市朝阳区望京街道阜通东大街 6 号院 3 号楼 1201','张小雅','张小雅',NULL,NULL,NULL,'2026-11-01 11:35:00',1,'2026-11-01 12:35:00',2,2,1),(18,'202611011018',5,1,1,'2026-11-01 14:33:00','2026-11-01 14:33:00',1,1,296.00,'少放辣','13800000000','北京市朝阳区望京街道阜通东大街 6 号院 3 号楼 1201','张小雅','张小雅',NULL,NULL,NULL,'2026-11-01 14:33:00',1,'2026-11-01 15:33:00',2,2,1),(19,'202611011019',5,1,1,'2026-11-01 14:40:00','2026-11-01 14:40:00',1,1,226.00,'少放辣','13800000000','北京市朝阳区望京街道阜通东大街 6 号院 3 号楼 1201','张小雅','张小雅',NULL,NULL,NULL,'2026-11-01 14:40:00',1,'2026-11-01 15:40:00',2,2,1),(20,'202611011020',5,1,1,'2026-11-01 18:03:00','2026-11-01 18:03:00',1,1,26.00,'少放辣','13800000000','北京市朝阳区望京街道阜通东大街 6 号院 3 号楼 1201','张小雅','张小雅',NULL,NULL,NULL,'2026-11-01 18:03:00',1,'2026-11-01 19:03:00',2,2,1),(21,'202611021021',6,1,1,'2026-11-02 15:22:00','2026-11-02 15:22:00',1,1,370.00,'少放辣','13800000000','北京市朝阳区望京街道阜通东大街 6 号院 3 号楼 1201','张小雅','张小雅',NULL,NULL,NULL,'2026-11-02 15:22:00',1,NULL,2,2,1),(22,'202611021022',5,1,1,'2026-11-02 15:39:00','2026-11-02 15:39:00',1,1,220.00,'少放辣','13800000000','北京市朝阳区望京街道阜通东大街 6 号院 3 号楼 1201','张小雅','张小雅',NULL,NULL,NULL,'2026-11-02 15:39:00',1,'2026-11-02 16:39:00',2,2,1),(23,'202611021023',5,1,1,'2026-11-02 19:22:00','2026-11-02 19:22:00',1,1,228.00,'少放辣','13800000000','北京市朝阳区望京街道阜通东大街 6 号院 3 号楼 1201','张小雅','张小雅',NULL,NULL,NULL,'2026-11-02 19:22:00',1,'2026-11-02 20:22:00',2,2,1),(24,'202611021024',5,1,1,'2026-11-02 19:14:00','2026-11-02 19:14:00',1,1,108.00,'少放辣','13800000000','北京市朝阳区望京街道阜通东大街 6 号院 3 号楼 1201','张小雅','张小雅',NULL,NULL,NULL,'2026-11-02 19:14:00',1,'2026-11-02 20:14:00',2,2,1),(25,'202611031025',2,1,1,'2026-11-03 13:56:00','2026-11-03 13:56:00',1,0,166.00,'少放辣','13800000000','北京市朝阳区望京街道阜通东大街 6 号院 3 号楼 1201','张小雅','张小雅',NULL,NULL,NULL,'2026-11-03 13:56:00',1,NULL,2,2,1),(26,'202611031026',3,1,1,'2026-11-03 10:26:00','2026-11-03 10:26:00',1,1,308.00,'少放辣','13800000000','北京市朝阳区望京街道阜通东大街 6 号院 3 号楼 1201','张小雅','张小雅',NULL,NULL,NULL,'2026-11-03 10:26:00',1,NULL,2,2,1),(27,'202611031027',4,1,1,'2026-11-03 20:37:00','2026-11-03 20:37:00',1,1,358.00,'少放辣','13800000000','北京市朝阳区望京街道阜通东大街 6 号院 3 号楼 1201','张小雅','张小雅',NULL,NULL,NULL,'2026-11-03 20:37:00',1,NULL,2,2,1),(28,'202611031028',5,1,1,'2026-11-03 15:45:00','2026-11-03 15:45:00',1,1,154.00,'少放辣','13800000000','北京市朝阳区望京街道阜通东大街 6 号院 3 号楼 1201','张小雅','张小雅',NULL,NULL,NULL,'2026-11-03 15:45:00',1,'2026-11-03 16:45:00',2,2,1),(29,'202611031029',5,1,1,'2026-11-03 20:41:00','2026-11-03 20:41:00',1,1,234.00,'少放辣','13800000000','北京市朝阳区望京街道阜通东大街 6 号院 3 号楼 1201','张小雅','张小雅',NULL,NULL,NULL,'2026-11-03 20:41:00',1,'2026-11-03 21:41:00',2,2,1),(30,'202611031030',5,1,1,'2026-11-03 17:42:00','2026-11-03 17:42:00',1,1,152.00,'少放辣','13800000000','北京市朝阳区望京街道阜通东大街 6 号院 3 号楼 1201','张小雅','张小雅',NULL,NULL,NULL,'2026-11-03 17:42:00',1,'2026-11-03 18:42:00',2,2,1),(31,'1793708137202',2,1,1,'2026-11-03 20:15:37','2026-11-03 20:15:38',1,1,184.00,'少放辣','13800000000','北京市北京市朝阳区望京街道阜通东大街 6 号院 3 号楼 1201',NULL,'张小雅',NULL,NULL,NULL,'2026-11-03 21:00:00',1,NULL,2,2,1),(32,'1793708661225',5,1,1,'2026-11-03 20:24:21','2026-11-03 20:24:22',1,1,330.00,'不要香菜','13800000000','北京市北京市朝阳区望京街道阜通东大街 6 号院 3 号楼 1201',NULL,'张小雅',NULL,NULL,NULL,'2026-11-03 21:10:00',1,'2026-11-03 20:25:21',2,2,1);
/*!40000 ALTER TABLE `orders` ENABLE KEYS */;
UNLOCK TABLES;
DROP TABLE IF EXISTS `setmeal`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `setmeal` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '主键',
  `category_id` bigint NOT NULL COMMENT '菜品分类id',
  `name` varchar(32) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NOT NULL COMMENT '套餐名称',
  `price` decimal(10,2) NOT NULL COMMENT '套餐价格',
  `status` int DEFAULT '1' COMMENT '售卖状态 0:停售 1:起售',
  `description` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin DEFAULT NULL COMMENT '描述信息',
  `image` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin DEFAULT NULL COMMENT '图片',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `create_user` bigint DEFAULT NULL COMMENT '创建人',
  `update_user` bigint DEFAULT NULL COMMENT '修改人',
  PRIMARY KEY (`id`),
  UNIQUE KEY `idx_setmeal_name` (`name`)
) ENGINE=InnoDB AUTO_INCREMENT=32 DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_bin COMMENT='套餐';
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `setmeal` WRITE;
/*!40000 ALTER TABLE `setmeal` DISABLE KEYS */;
INSERT INTO `setmeal` VALUES (1,13,'蜀味双人餐',128.00,1,'草鱼2斤 + 米饭*2 + 王老吉*2 + 清炒小油菜','/upload/food/setmeal_1.svg','2026-11-03 20:14:48','2026-11-03 20:14:48',1,1),(2,13,'招牌四人餐',258.00,1,'江团鱼2斤 + 香锅牛蛙 + 蒜蓉娃娃菜 + 米饭*4','/upload/food/setmeal_2.svg','2026-11-03 20:14:48','2026-11-03 20:14:48',1,1),(3,15,'商务简餐',46.00,1,'梅菜扣肉 + 米饭 + 鸡蛋汤','/upload/food/setmeal_3.svg','2026-11-03 20:14:48','2026-11-03 20:14:48',1,1);
/*!40000 ALTER TABLE `setmeal` ENABLE KEYS */;
UNLOCK TABLES;
DROP TABLE IF EXISTS `setmeal_dish`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `setmeal_dish` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '主键',
  `setmeal_id` bigint DEFAULT NULL COMMENT '套餐id',
  `dish_id` bigint DEFAULT NULL COMMENT '菜品id',
  `name` varchar(32) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin DEFAULT NULL COMMENT '菜品名称 （冗余字段）',
  `price` decimal(10,2) DEFAULT NULL COMMENT '菜品单价（冗余字段）',
  `copies` int DEFAULT NULL COMMENT '菜品份数',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=58 DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_bin COMMENT='套餐菜品关系';
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `setmeal_dish` WRITE;
/*!40000 ALTER TABLE `setmeal_dish` DISABLE KEYS */;
INSERT INTO `setmeal_dish` VALUES (47,1,65,'草鱼2斤',68.00,1),(48,1,49,'米饭',2.00,2),(49,1,46,'王老吉',6.00,2),(50,1,54,'清炒小油菜',18.00,1),(51,2,66,'江团鱼2斤',119.00,1),(52,2,63,'香锅牛蛙',88.00,1),(53,2,55,'蒜蓉娃娃菜',18.00,1),(54,2,49,'米饭',2.00,4),(55,3,60,'梅菜扣肉',58.00,1),(56,3,49,'米饭',2.00,1),(57,3,68,'鸡蛋汤',4.00,1);
/*!40000 ALTER TABLE `setmeal_dish` ENABLE KEYS */;
UNLOCK TABLES;
DROP TABLE IF EXISTS `shopping_cart`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `shopping_cart` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '主键',
  `name` varchar(32) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin DEFAULT NULL COMMENT '商品名称',
  `image` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin DEFAULT NULL COMMENT '图片',
  `user_id` bigint NOT NULL COMMENT '主键',
  `dish_id` bigint DEFAULT NULL COMMENT '菜品id',
  `setmeal_id` bigint DEFAULT NULL COMMENT '套餐id',
  `dish_flavor` varchar(50) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin DEFAULT NULL COMMENT '口味',
  `number` int NOT NULL DEFAULT '1' COMMENT '数量',
  `amount` decimal(10,2) NOT NULL COMMENT '金额',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=19 DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_bin COMMENT='购物车';
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `shopping_cart` WRITE;
/*!40000 ALTER TABLE `shopping_cart` DISABLE KEYS */;
INSERT INTO `shopping_cart` VALUES (15,'老坛酸菜鱼','/upload/food/dish_51.svg',1,51,NULL,NULL,1,56.00,'2026-11-03 20:24:27'),(16,'东坡肘子','/upload/food/dish_59.svg',1,59,NULL,NULL,1,138.00,'2026-11-03 20:24:27'),(17,'王老吉','/upload/food/dish_46.svg',1,46,NULL,NULL,1,6.00,'2026-11-03 20:24:27'),(18,'蜀味双人餐','/upload/food/setmeal_1.svg',1,NULL,1,NULL,1,128.00,'2026-11-03 20:24:27');
/*!40000 ALTER TABLE `shopping_cart` ENABLE KEYS */;
UNLOCK TABLES;
DROP TABLE IF EXISTS `user`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `user` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '主键',
  `openid` varchar(45) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin DEFAULT NULL COMMENT '微信用户唯一标识',
  `name` varchar(32) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin DEFAULT NULL COMMENT '姓名',
  `phone` varchar(11) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin DEFAULT NULL COMMENT '手机号',
  `sex` varchar(2) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin DEFAULT NULL COMMENT '性别',
  `id_number` varchar(18) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin DEFAULT NULL COMMENT '身份证号',
  `avatar` varchar(500) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin DEFAULT NULL COMMENT '头像',
  `create_time` datetime DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=8 DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_bin COMMENT='用户信息';
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `user` WRITE;
/*!40000 ALTER TABLE `user` DISABLE KEYS */;
INSERT INTO `user` VALUES (1,'mock_demo','张小雅','13800000000','0','110101199501011234','','2026-09-24 20:14:48'),(2,'mock_u2','李雷','13900000002','1',NULL,'','2026-10-28 20:25:38'),(3,'mock_u3','韩梅梅','13900000003','0',NULL,'','2026-10-29 20:25:38'),(4,'mock_u4','王小虎','13900000004','1',NULL,'','2026-10-30 20:25:38'),(5,'mock_u5','赵敏','13900000005','0',NULL,'','2026-11-01 20:25:38'),(6,'mock_u6','陈晨','13900000006','1',NULL,'','2026-11-02 20:25:38'),(7,'mock_u7','周舟','13900000007','0',NULL,'','2026-11-03 20:25:38');
/*!40000 ALTER TABLE `user` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

