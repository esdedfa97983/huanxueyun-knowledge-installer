
/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;
DROP TABLE IF EXISTS `jjjedu_ad`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `jjjedu_ad` (
  `ad_id` int(11) NOT NULL AUTO_INCREMENT COMMENT '主键ID',
  `title` varchar(30) NOT NULL COMMENT '广告名称',
  `image_id` int(11) NOT NULL COMMENT '图片id',
  `sort` int(11) NOT NULL DEFAULT '0' COMMENT '排序(越小越靠前)',
  `link_url` varchar(100) NOT NULL COMMENT '跳转链接',
  `name` varchar(120) NOT NULL COMMENT '链接名称',
  `category_id` int(11) NOT NULL COMMENT 'banner类型id',
  `app_id` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '程序id',
  `status` tinyint(1) NOT NULL DEFAULT '1' COMMENT '1显示0隐藏',
  `create_time` int(11) NOT NULL DEFAULT '0' COMMENT '创建时间',
  `update_time` int(11) NOT NULL DEFAULT '0' COMMENT '更新时间',
  PRIMARY KEY (`ad_id`)
) ENGINE=InnoDB AUTO_INCREMENT=31 DEFAULT CHARSET=utf8mb4 COMMENT='banner图';
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `jjjedu_ad_category`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `jjjedu_ad_category` (
  `category_id` int(10) unsigned NOT NULL AUTO_INCREMENT COMMENT '类型id',
  `name` varchar(50) NOT NULL DEFAULT '' COMMENT '分类名称',
  `app_id` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '小程序id',
  `create_time` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '创建时间',
  `update_time` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '更新时间',
  PRIMARY KEY (`category_id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COMMENT='banner类型';
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `jjjedu_admin_user`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `jjjedu_admin_user` (
  `admin_user_id` int(10) unsigned NOT NULL AUTO_INCREMENT COMMENT '主键id',
  `user_name` varchar(255) NOT NULL DEFAULT '' COMMENT '用户名',
  `password` varchar(255) NOT NULL DEFAULT '' COMMENT '登录密码',
  `create_time` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '创建时间',
  `update_time` int(11) NOT NULL COMMENT '更新时间',
  PRIMARY KEY (`admin_user_id`),
  KEY `user_name` (`user_name`(191))
) ENGINE=InnoDB AUTO_INCREMENT=10002 DEFAULT CHARSET=utf8mb4 COMMENT='超管用户记录表';
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `jjjedu_app`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `jjjedu_app` (
  `app_id` int(10) unsigned NOT NULL AUTO_INCREMENT COMMENT '小程序id',
  `app_name` varchar(255) DEFAULT '' COMMENT '应用名称',
  `logo` int(11) DEFAULT '0' COMMENT 'logo',
  `passport_open` tinyint(4) DEFAULT '0' COMMENT '通行证是否开发0,不开放1,开放',
  `passport_type` tinyint(4) DEFAULT '10' COMMENT '通行证类型10,微信开放平台,20手机号30,账号密码',
  `is_recycle` tinyint(3) unsigned NOT NULL DEFAULT '0' COMMENT '是否回收',
  `expire_time` int(11) DEFAULT '0' COMMENT '过期时间',
  `weixin_service` tinyint(4) DEFAULT '0' COMMENT '微信服务商支付是否开启0否1是',
  `pay_type` longtext COMMENT '支付类型，json格式',
  `mchid` varchar(50) DEFAULT '' COMMENT '微信商户号id',
  `apikey` varchar(255) DEFAULT '' COMMENT '微信支付密钥',
  `cert_pem` longtext COMMENT '证书文件cert',
  `key_pem` longtext COMMENT '证书文件key',
  `serial_no` varchar(50) DEFAULT '' COMMENT '证书序列号',
  `platform_pem` longtext COMMENT '平台证书文件cert',
  `alipay_appid` varchar(100) DEFAULT '' COMMENT '支付宝商户号',
  `alipay_publickey` longtext COMMENT '支付宝公钥',
  `alipay_privatekey` longtext COMMENT '应用私钥',
  `is_delete` tinyint(3) unsigned NOT NULL DEFAULT '0' COMMENT '是否删除',
  `create_time` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '创建时间',
  `update_time` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '更新时间',
  PRIMARY KEY (`app_id`)
) ENGINE=InnoDB AUTO_INCREMENT=10007 DEFAULT CHARSET=utf8mb4 COMMENT='微信小程序记录表';
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `jjjedu_app_mp`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `jjjedu_app_mp` (
  `app_id` int(10) unsigned NOT NULL COMMENT 'appid',
  `mpapp_id` varchar(50) NOT NULL DEFAULT '' COMMENT '公众号AppID',
  `mpapp_secret` varchar(50) NOT NULL DEFAULT '' COMMENT '公众号AppSecret',
  `is_delete` tinyint(3) unsigned NOT NULL DEFAULT '0' COMMENT '是否删除',
  `create_time` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '创建时间',
  `update_time` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '更新时间',
  PRIMARY KEY (`app_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='微信公众号记录表';
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `jjjedu_app_wx`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `jjjedu_app_wx` (
  `app_id` int(10) unsigned NOT NULL COMMENT 'appid',
  `wxapp_id` varchar(50) NOT NULL DEFAULT '' COMMENT '小程序AppID',
  `wxapp_secret` varchar(50) NOT NULL DEFAULT '' COMMENT '小程序AppSecret',
  `is_delete` tinyint(3) unsigned NOT NULL DEFAULT '0' COMMENT '是否删除',
  `create_time` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '创建时间',
  `update_time` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '更新时间',
  PRIMARY KEY (`app_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='微信小程序记录表';
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `jjjedu_article`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `jjjedu_article` (
  `article_id` int(10) unsigned NOT NULL AUTO_INCREMENT COMMENT '文章id',
  `article_title` varchar(300) NOT NULL DEFAULT '' COMMENT '文章标题',
  `show_type` tinyint(3) unsigned NOT NULL DEFAULT '10' COMMENT '列表显示方式(10小图展示 20大图展示)',
  `category_id` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '文章分类id',
  `image_id` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '封面图id',
  `article_content` longtext NOT NULL COMMENT '文章内容',
  `article_sort` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '文章排序(数字越小越靠前)',
  `article_status` tinyint(3) unsigned NOT NULL DEFAULT '1' COMMENT '文章状态(0隐藏 1显示)',
  `virtual_views` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '虚拟阅读量(仅用作展示)',
  `actual_views` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '实际阅读量',
  `is_delete` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '是否删除',
  `app_id` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '小程序id',
  `create_time` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '创建时间',
  `update_time` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '更新时间',
  `dec` varchar(255) NOT NULL DEFAULT '' COMMENT '描述',
  PRIMARY KEY (`article_id`)
) ENGINE=InnoDB AUTO_INCREMENT=10023 DEFAULT CHARSET=utf8mb4 COMMENT='文章记录表';
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `jjjedu_article_category`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `jjjedu_article_category` (
  `category_id` int(10) unsigned NOT NULL AUTO_INCREMENT COMMENT '商品分类id',
  `name` varchar(50) NOT NULL DEFAULT '' COMMENT '分类名称',
  `sort` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '排序方式(数字越小越靠前)',
  `app_id` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '小程序id',
  `create_time` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '创建时间',
  `update_time` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '更新时间',
  PRIMARY KEY (`category_id`)
) ENGINE=InnoDB AUTO_INCREMENT=10021 DEFAULT CHARSET=utf8mb4 COMMENT='文章分类表';
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `jjjedu_balance_order`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `jjjedu_balance_order` (
  `order_id` int(10) unsigned NOT NULL AUTO_INCREMENT COMMENT '订单id',
  `order_no` varchar(20) NOT NULL DEFAULT '' COMMENT '订单号',
  `user_id` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '用户id',
  `type` tinyint(3) unsigned NOT NULL DEFAULT '10' COMMENT '充值方式(10自定义金额 20套餐充值)',
  `plan_id` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '充值套餐id',
  `pay_price` decimal(10,2) unsigned NOT NULL DEFAULT '0.00' COMMENT '用户支付金额',
  `give_money` decimal(10,2) unsigned NOT NULL DEFAULT '0.00' COMMENT '赠送金额',
  `real_money` decimal(10,2) unsigned NOT NULL DEFAULT '0.00' COMMENT '实际到账金额',
  `pay_status` tinyint(3) unsigned NOT NULL DEFAULT '10' COMMENT '支付状态(10待支付 20已支付)',
  `pay_time` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '付款时间',
  `transaction_id` varchar(30) NOT NULL DEFAULT '' COMMENT '微信支付交易号',
  `snapshot` varchar(500) DEFAULT '' COMMENT '套餐快照json格式',
  `app_id` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '小程序appid',
  `create_time` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '创建时间',
  `update_time` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '更新时间',
  PRIMARY KEY (`order_id`)
) ENGINE=InnoDB AUTO_INCREMENT=12 DEFAULT CHARSET=utf8mb4 COMMENT='充值订单表';
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `jjjedu_balance_plan`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `jjjedu_balance_plan` (
  `plan_id` int(10) unsigned NOT NULL AUTO_INCREMENT COMMENT '主键id',
  `plan_name` varchar(255) NOT NULL DEFAULT '' COMMENT '套餐名称',
  `money` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '充值金额',
  `give_money` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '赠送金额',
  `real_money` int(11) DEFAULT '0' COMMENT '到账金额',
  `sort` tinyint(3) unsigned NOT NULL DEFAULT '0' COMMENT '排序(数字越小越靠前)',
  `is_delete` tinyint(3) unsigned NOT NULL DEFAULT '0' COMMENT '是否删除',
  `app_id` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '小程序商城id',
  `create_time` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '创建时间',
  `update_time` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '更新时间',
  PRIMARY KEY (`plan_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='充值余额套餐表';
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `jjjedu_center_menu`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `jjjedu_center_menu` (
  `menu_id` int(11) NOT NULL AUTO_INCREMENT COMMENT '主键ID',
  `title` varchar(30) NOT NULL COMMENT '菜单名称',
  `image_url` varchar(255) NOT NULL DEFAULT '' COMMENT '图片url',
  `sort` int(11) NOT NULL DEFAULT '0' COMMENT '排序(越小越靠前)',
  `link_url` varchar(100) NOT NULL COMMENT '跳转链接',
  `name` varchar(120) NOT NULL DEFAULT '' COMMENT '链接名称',
  `sys_tag` varchar(30) NOT NULL DEFAULT '' COMMENT '标签',
  `status` tinyint(1) NOT NULL DEFAULT '1' COMMENT '1显示0隐藏',
  `app_id` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '程序id',
  `create_time` int(11) NOT NULL DEFAULT '0' COMMENT '创建时间',
  `update_time` int(11) NOT NULL DEFAULT '0' COMMENT '更新时间',
  PRIMARY KEY (`menu_id`)
) ENGINE=InnoDB AUTO_INCREMENT=25 DEFAULT CHARSET=utf8mb4 COMMENT='个人中心菜单';
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `jjjedu_course`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `jjjedu_course` (
  `course_id` int(11) NOT NULL AUTO_INCREMENT,
  `title` varchar(120) NOT NULL DEFAULT '' COMMENT '标题',
  `share_title` varchar(120) NOT NULL DEFAULT '' COMMENT '自定义分享标题',
  `category_id` int(11) NOT NULL DEFAULT '0' COMMENT '分类id',
  `lecturer_id` int(11) NOT NULL DEFAULT '0' COMMENT '讲师ID',
  `abstract` mediumtext COMMENT '简介',
  `image_id` int(11) NOT NULL DEFAULT '0' COMMENT '封面图',
  `share_image_id` int(11) NOT NULL DEFAULT '0' COMMENT '自定义分享图ID',
  `label` varchar(200) NOT NULL DEFAULT '' COMMENT '标签',
  `is_pay` tinyint(1) NOT NULL DEFAULT '0' COMMENT '是否付费0免费1付费',
  `course_price` decimal(10,2) NOT NULL DEFAULT '0.00' COMMENT '销售金额',
  `sort` int(11) NOT NULL DEFAULT '0' COMMENT '排序',
  `real_sales` int(11) NOT NULL DEFAULT '0' COMMENT '实际销量',
  `virtual_sales` int(11) NOT NULL DEFAULT '0' COMMENT '虚拟销量',
  `browse_count` int(11) NOT NULL DEFAULT '0' COMMENT '浏览量',
  `content` longtext COMMENT '详情',
  `video_image` varchar(255) NOT NULL DEFAULT '0' COMMENT '视频封面',
  `video_link` varchar(255) DEFAULT '' COMMENT '视频链接',
  `password` varchar(255) NOT NULL DEFAULT '' COMMENT '密码',
  `is_show` tinyint(1) NOT NULL DEFAULT '0' COMMENT '是否显示0显示1不显示',
  `is_top` tinyint(3) unsigned NOT NULL DEFAULT '0' COMMENT '置顶状态(0未置顶 1已置顶)',
  `is_points_discount` tinyint(3) unsigned NOT NULL DEFAULT '1' COMMENT '是否允许使用积分抵扣(1允许 0不允许)',
  `pdf_link` varchar(255) DEFAULT '' COMMENT 'pdf链接',
  `pdf_name` varchar(255) DEFAULT '' COMMENT 'pdf文件名称',
  `course_type` tinyint(4) NOT NULL DEFAULT '1' COMMENT '课程类型1课程2教务',
  `wx_image` varchar(255) NOT NULL DEFAULT '' COMMENT '微信群',
  `qq_image` varchar(255) NOT NULL DEFAULT '' COMMENT 'qq群',
  `start_time` int(11) NOT NULL DEFAULT '0' COMMENT '课程开始时间',
  `end_time` int(11) NOT NULL DEFAULT '0' COMMENT '课程结束时间',
  `class_time` int(11) NOT NULL DEFAULT '0' COMMENT '课时',
  `is_delete` tinyint(1) NOT NULL DEFAULT '0' COMMENT '是否删除',
  `app_id` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '应用id',
  `create_time` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '创建时间',
  `update_time` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '更新时间',
  PRIMARY KEY (`course_id`)
) ENGINE=InnoDB AUTO_INCREMENT=77 DEFAULT CHARSET=utf8mb4 COMMENT='课程管理';
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `jjjedu_course_category`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `jjjedu_course_category` (
  `category_id` int(10) unsigned NOT NULL AUTO_INCREMENT COMMENT '课程分类id',
  `name` varchar(50) NOT NULL DEFAULT '' COMMENT '分类名称',
  `parent_id` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '上级分类id',
  `image_id` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '分类图片id',
  `sort` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '排序方式(数字越小越靠前)',
  `status` tinyint(1) NOT NULL DEFAULT '1' COMMENT '是否显示1显示0隐藏',
  `app_id` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '应用id',
  `create_time` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '创建时间',
  `update_time` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '更新时间',
  PRIMARY KEY (`category_id`)
) ENGINE=InnoDB AUTO_INCREMENT=14 DEFAULT CHARSET=utf8mb4 COMMENT='课程分类表';
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `jjjedu_course_comment`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `jjjedu_course_comment` (
  `comment_id` int(10) unsigned NOT NULL AUTO_INCREMENT COMMENT '评价id',
  `score` tinyint(3) unsigned NOT NULL DEFAULT '10' COMMENT '评分 (10好评 20中评 30差评)',
  `content` text NOT NULL COMMENT '评价内容',
  `is_picture` tinyint(3) unsigned NOT NULL DEFAULT '0' COMMENT '是否为图片评价',
  `sort` tinyint(3) unsigned NOT NULL DEFAULT '0' COMMENT '评价排序',
  `status` tinyint(3) unsigned NOT NULL DEFAULT '0' COMMENT '评价状态(0=待审核 1=审核通过2=审核不通过)',
  `user_id` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '用户id',
  `order_id` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '订单id',
  `course_id` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '商品id',
  `order_product_id` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '订单id',
  `course_type` tinyint(4) NOT NULL DEFAULT '1' COMMENT '课程类型1课程2教务',
  `app_id` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '小程序id',
  `is_delete` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '软删除',
  `create_time` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '创建时间',
  `update_time` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '更新时间',
  PRIMARY KEY (`comment_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='课程评价记录表';
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `jjjedu_course_comment_image`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `jjjedu_course_comment_image` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT COMMENT '主键id',
  `comment_id` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '评价id',
  `image_id` int(11) NOT NULL DEFAULT '0' COMMENT '图片id(关联文件记录表)',
  `app_id` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '程序id',
  `create_time` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '创建时间',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='课程评价图片记录表';
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `jjjedu_course_favorite`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `jjjedu_course_favorite` (
  `favorite_id` int(11) NOT NULL AUTO_INCREMENT COMMENT 'ID',
  `user_id` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '用户id',
  `course_id` int(11) NOT NULL COMMENT '课程id',
  `app_id` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '程序id',
  `create_time` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '创建时间',
  `update_time` int(11) NOT NULL DEFAULT '0',
  PRIMARY KEY (`favorite_id`)
) ENGINE=InnoDB AUTO_INCREMENT=26 DEFAULT CHARSET=utf8mb4 COMMENT='我的课程收藏关注';
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `jjjedu_course_image`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `jjjedu_course_image` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT COMMENT '主键id',
  `course_id` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '课程id',
  `image_id` int(11) NOT NULL COMMENT '图片id(关联文件记录表)',
  `app_id` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '应用id',
  `create_time` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '创建时间',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=267 DEFAULT CHARSET=utf8mb4 COMMENT='课程banner';
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `jjjedu_course_section`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `jjjedu_course_section` (
  `section_id` int(11) NOT NULL AUTO_INCREMENT,
  `title` varchar(255) NOT NULL DEFAULT '' COMMENT '素材标题',
  `course_id` int(11) NOT NULL DEFAULT '0' COMMENT '课程id',
  `video_image` varchar(255) NOT NULL DEFAULT '' COMMENT '视频封面图',
  `video_link` varchar(500) NOT NULL DEFAULT '' COMMENT '视频链接',
  `audio_image` varchar(255) NOT NULL DEFAULT '' COMMENT '音频封面图',
  `audio_link` varchar(500) NOT NULL DEFAULT '' COMMENT '音频链接',
  `sort` int(11) NOT NULL DEFAULT '0' COMMENT '排序',
  `play_count` int(11) NOT NULL DEFAULT '0' COMMENT '播放量',
  `content` longtext NOT NULL COMMENT '内容',
  `is_see` tinyint(1) NOT NULL DEFAULT '0' COMMENT '开启试看1开启',
  `see_time` int(11) NOT NULL DEFAULT '0' COMMENT '观看时间',
  `is_show` tinyint(1) NOT NULL DEFAULT '0' COMMENT '0=显示，1=不显示',
  `lecturer_id` int(11) NOT NULL DEFAULT '0' COMMENT '讲师ID',
  `back_link` varchar(500) NOT NULL DEFAULT '' COMMENT '回放链接',
  `start_time` int(11) NOT NULL DEFAULT '0' COMMENT '上课时间',
  `end_time` int(11) NOT NULL DEFAULT '0' COMMENT '下课时间',
  `is_delete` tinyint(1) NOT NULL DEFAULT '0' COMMENT '删除',
  `app_id` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '应用id',
  `create_time` int(11) NOT NULL DEFAULT '0' COMMENT '添加时间',
  `update_time` int(11) NOT NULL DEFAULT '0' COMMENT '修改时间',
  PRIMARY KEY (`section_id`)
) ENGINE=InnoDB AUTO_INCREMENT=314 DEFAULT CHARSET=utf8mb4 COMMENT='课程章节';
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `jjjedu_express`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `jjjedu_express` (
  `express_id` int(10) unsigned NOT NULL AUTO_INCREMENT COMMENT '物流公司id',
  `express_name` varchar(255) NOT NULL DEFAULT '' COMMENT '物流公司名称',
  `express_code` varchar(30) NOT NULL DEFAULT '' COMMENT '物流公司代码 (快递100)',
  `sort` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '排序 (数字越小越靠前)',
  `app_id` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '小程序id',
  `create_time` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '创建时间',
  `update_time` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '更新时间',
  PRIMARY KEY (`express_id`),
  KEY `express_code` (`express_code`)
) ENGINE=InnoDB AUTO_INCREMENT=10008 DEFAULT CHARSET=utf8mb4 COMMENT='物流公司记录表';
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `jjjedu_lecturer`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `jjjedu_lecturer` (
  `lecturer_id` int(11) NOT NULL AUTO_INCREMENT COMMENT 'id',
  `name` varchar(50) NOT NULL DEFAULT '' COMMENT '讲师名称',
  `category_id` int(11) NOT NULL DEFAULT '0' COMMENT '分类id',
  `image_id` int(11) NOT NULL DEFAULT '0' COMMENT '讲师头像',
  `label` longtext COMMENT '讲师标签',
  `content` longtext NOT NULL COMMENT '介绍',
  `sort` int(11) NOT NULL DEFAULT '0' COMMENT '排序',
  `is_show` int(11) NOT NULL DEFAULT '0' COMMENT '是否显示0显示',
  `virtual_browse` int(11) NOT NULL DEFAULT '0' COMMENT '虚拟浏览数',
  `real_browse` int(11) NOT NULL DEFAULT '0' COMMENT '实际浏览数',
  `virtual_collect` int(11) NOT NULL DEFAULT '0' COMMENT '虚拟收藏数',
  `real_collect` int(11) NOT NULL DEFAULT '0' COMMENT '实际收藏数',
  `virtual_like` int(11) NOT NULL DEFAULT '0' COMMENT '虚拟点赞数',
  `real_like` int(11) NOT NULL DEFAULT '0' COMMENT '实际点赞数',
  `is_top` tinyint(3) unsigned NOT NULL DEFAULT '0' COMMENT '置顶状态(0未置顶 1已置顶)',
  `describe` varchar(255) NOT NULL DEFAULT '' COMMENT '简介',
  `star` int(11) NOT NULL DEFAULT '1' COMMENT '星级',
  `is_delete` int(11) NOT NULL DEFAULT '0' COMMENT '是否删除',
  `app_id` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '应用id',
  `create_time` int(11) NOT NULL DEFAULT '0' COMMENT '添加时间',
  `update_time` int(11) NOT NULL DEFAULT '0' COMMENT '更新时间',
  PRIMARY KEY (`lecturer_id`)
) ENGINE=InnoDB AUTO_INCREMENT=17 DEFAULT CHARSET=utf8mb4 COMMENT='讲师管理';
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `jjjedu_lecturer_category`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `jjjedu_lecturer_category` (
  `category_id` int(10) unsigned NOT NULL AUTO_INCREMENT COMMENT '产品分类id',
  `name` varchar(50) NOT NULL DEFAULT '' COMMENT '分类名称',
  `parent_id` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '上级分类id',
  `image_id` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '分类图片id',
  `sort` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '排序方式(数字越小越靠前)',
  `status` tinyint(1) NOT NULL DEFAULT '1' COMMENT '是否显示1显示0隐藏',
  `app_id` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '应用id',
  `create_time` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '创建时间',
  `update_time` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '更新时间',
  PRIMARY KEY (`category_id`)
) ENGINE=InnoDB AUTO_INCREMENT=13 DEFAULT CHARSET=utf8mb4 COMMENT='讲师分类表';
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `jjjedu_lecturer_comment`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `jjjedu_lecturer_comment` (
  `comment_id` int(10) unsigned NOT NULL AUTO_INCREMENT COMMENT '评价id',
  `score` tinyint(3) unsigned NOT NULL DEFAULT '10' COMMENT '评分 (10好评 20中评 30差评)',
  `content` text NOT NULL COMMENT '评价内容',
  `is_picture` tinyint(3) unsigned NOT NULL DEFAULT '0' COMMENT '是否为图片评价',
  `sort` tinyint(3) unsigned NOT NULL DEFAULT '0' COMMENT '评价排序',
  `status` tinyint(3) unsigned NOT NULL DEFAULT '0' COMMENT '评价状态(0=待审核 1=审核通过2=审核不通过)',
  `user_id` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '用户id',
  `lecturer_id` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '商品id',
  `app_id` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '小程序id',
  `is_delete` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '软删除',
  `create_time` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '创建时间',
  `update_time` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '更新时间',
  PRIMARY KEY (`comment_id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COMMENT='课程评价记录表';
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `jjjedu_lecturer_comment_image`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `jjjedu_lecturer_comment_image` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT COMMENT '主键id',
  `comment_id` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '评价id',
  `image_id` int(11) NOT NULL DEFAULT '0' COMMENT '图片id(关联文件记录表)',
  `app_id` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '程序id',
  `create_time` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '创建时间',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COMMENT='课程评价图片记录表';
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `jjjedu_lecturer_favorite`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `jjjedu_lecturer_favorite` (
  `favorite_id` int(11) NOT NULL AUTO_INCREMENT COMMENT 'ID',
  `user_id` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '用户id',
  `lecturer_id` int(11) NOT NULL COMMENT '讲师id',
  `app_id` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '程序id',
  `create_time` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '创建时间',
  `update_time` int(11) NOT NULL DEFAULT '0',
  PRIMARY KEY (`favorite_id`)
) ENGINE=InnoDB AUTO_INCREMENT=15 DEFAULT CHARSET=utf8mb4 COMMENT='我的讲师关注';
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `jjjedu_message`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `jjjedu_message` (
  `message_id` int(10) unsigned NOT NULL AUTO_INCREMENT COMMENT '消息id',
  `message_name` varchar(255) DEFAULT '' COMMENT '消息名称',
  `message_ename` varchar(255) DEFAULT '' COMMENT '消息英文名',
  `message_to` tinyint(4) DEFAULT '10' COMMENT '通知对象,10会员20,商家30,供应商',
  `message_type` tinyint(4) DEFAULT '10' COMMENT '消息类别,10订单20分销30通知',
  `remark` varchar(255) DEFAULT '' COMMENT '描述',
  `sort` int(11) DEFAULT '100' COMMENT '消息排序',
  `is_delete` tinyint(3) unsigned NOT NULL DEFAULT '0' COMMENT '0,否1,是',
  `create_time` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '创建时间',
  `update_time` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '更新时间',
  PRIMARY KEY (`message_id`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COMMENT='应用消息表';
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `jjjedu_message_field`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `jjjedu_message_field` (
  `message_field_id` int(10) unsigned NOT NULL AUTO_INCREMENT COMMENT '字段id',
  `message_id` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '消息id',
  `field_name` varchar(255) DEFAULT '' COMMENT '字段名称',
  `field_ename` varchar(255) DEFAULT '' COMMENT '字段英文名',
  `filed_value` varchar(255) DEFAULT '' COMMENT '字段默认',
  `is_var` tinyint(4) DEFAULT '0' COMMENT '是否变量.0,否,1是',
  `sort` int(11) DEFAULT '100' COMMENT '字段排序',
  `is_delete` tinyint(3) unsigned NOT NULL DEFAULT '0' COMMENT '是否删除',
  `create_time` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '创建时间',
  `update_time` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '更新时间',
  PRIMARY KEY (`message_field_id`)
) ENGINE=InnoDB AUTO_INCREMENT=16 DEFAULT CHARSET=utf8mb4 COMMENT='应用消息字段表';
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `jjjedu_message_settings`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `jjjedu_message_settings` (
  `message_settings_id` int(10) unsigned NOT NULL AUTO_INCREMENT COMMENT '设置id',
  `app_id` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '应用id',
  `message_id` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '消息id',
  `sms_status` tinyint(3) unsigned NOT NULL DEFAULT '0' COMMENT '0,未开启,1开启',
  `sms_template` mediumtext COMMENT '短信模板(json)',
  `mp_status` tinyint(3) unsigned NOT NULL DEFAULT '0' COMMENT '0,未开启,1开启',
  `mp_template` mediumtext COMMENT '微信公众号模板(json)',
  `wx_status` tinyint(3) unsigned NOT NULL DEFAULT '0' COMMENT '0,未开启,1开启',
  `wx_template` mediumtext COMMENT '微信小程序模板(json)',
  `create_time` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '创建时间',
  `update_time` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '更新时间',
  PRIMARY KEY (`message_settings_id`)
) ENGINE=InnoDB AUTO_INCREMENT=10 DEFAULT CHARSET=utf8mb4 COMMENT='应用消息设置表';
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `jjjedu_order`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `jjjedu_order` (
  `order_id` int(10) unsigned NOT NULL AUTO_INCREMENT COMMENT '订单id',
  `order_no` varchar(20) NOT NULL DEFAULT '' COMMENT '订单号',
  `total_price` decimal(10,2) unsigned NOT NULL DEFAULT '0.00' COMMENT '商品总金额(不含优惠折扣)',
  `order_price` decimal(10,2) unsigned NOT NULL DEFAULT '0.00' COMMENT '订单金额(含优惠折扣)',
  `pay_price` decimal(10,2) unsigned NOT NULL DEFAULT '0.00' COMMENT '实际付款金额(包含运费)',
  `buyer_remark` varchar(255) NOT NULL DEFAULT '' COMMENT '买家留言',
  `pay_type` tinyint(3) unsigned NOT NULL DEFAULT '20' COMMENT '支付方式(10余额支付 20微信支付)',
  `pay_source` varchar(20) DEFAULT '' COMMENT '支付来源,mp,wx',
  `pay_status` tinyint(3) unsigned NOT NULL DEFAULT '10' COMMENT '付款状态(10未付款 20已付款)',
  `pay_time` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '付款时间',
  `pay_end_time` int(11) DEFAULT '0' COMMENT '支付截止时间',
  `order_status` tinyint(3) unsigned NOT NULL DEFAULT '10' COMMENT '订单状态10=>进行中，20=>已经取消，30=>已完成',
  `is_settled` tinyint(3) unsigned NOT NULL DEFAULT '0' COMMENT '订单是否已结算(0未结算 1已结算)',
  `transaction_id` varchar(30) NOT NULL DEFAULT '' COMMENT '微信支付交易号',
  `is_comment` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '是否已评价(0否 1是)',
  `order_source` tinyint(3) unsigned NOT NULL DEFAULT '10' COMMENT '订单来源(10课程 20试题30教务)',
  `user_id` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '用户id',
  `activity_id` int(11) DEFAULT '0' COMMENT '活动id',
  `lecturer_id` int(11) NOT NULL DEFAULT '0' COMMENT '讲师ID',
  `balance` decimal(10,2) NOT NULL DEFAULT '0.00' COMMENT '余额抵扣金额',
  `online_money` decimal(10,2) NOT NULL DEFAULT '0.00' COMMENT '微信支付金额',
  `points_money` decimal(10,2) unsigned NOT NULL DEFAULT '0.00' COMMENT '积分抵扣金额',
  `points_num` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '积分抵扣数量',
  `trade_no` varchar(20) NOT NULL DEFAULT '' COMMENT '支付订单号',
  `is_delete` tinyint(3) unsigned NOT NULL DEFAULT '0' COMMENT '是否删除',
  `app_id` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '小程序id',
  `create_time` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '创建时间',
  `update_time` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '更新时间',
  PRIMARY KEY (`order_id`),
  UNIQUE KEY `order_no` (`order_no`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=1768 DEFAULT CHARSET=utf8mb4 COMMENT='订单记录表';
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `jjjedu_order_product`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `jjjedu_order_product` (
  `order_product_id` int(10) unsigned NOT NULL AUTO_INCREMENT COMMENT '主键id',
  `product_id` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '项目id',
  `title` varchar(255) NOT NULL DEFAULT '' COMMENT '项目名称',
  `image_id` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '封面图id',
  `label` varchar(255) NOT NULL DEFAULT '' COMMENT '课程标签',
  `content` longtext NOT NULL COMMENT '商品详情',
  `product_price` decimal(10,2) unsigned NOT NULL DEFAULT '0.00' COMMENT '项目价格(单价)',
  `line_price` decimal(10,2) unsigned NOT NULL DEFAULT '0.00' COMMENT '项目划线价',
  `total_num` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '购买数量',
  `total_price` decimal(10,2) unsigned NOT NULL DEFAULT '0.00' COMMENT '商品总价(数量×单价)',
  `total_pay_price` decimal(10,2) unsigned NOT NULL DEFAULT '0.00' COMMENT '实际付款价(折扣和优惠后)',
  `is_comment` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '是否已评价(0否 1是)',
  `order_id` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '订单id',
  `user_id` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '用户id',
  `wx_image` varchar(255) DEFAULT '' COMMENT '微信群',
  `qq_image` varchar(255) DEFAULT '' COMMENT 'qq群',
  `app_id` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '小程序id',
  `create_time` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '创建时间',
  `update_time` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '更新时间',
  PRIMARY KEY (`order_product_id`) USING BTREE,
  KEY `order_id` (`order_id`)
) ENGINE=InnoDB AUTO_INCREMENT=1767 DEFAULT CHARSET=utf8mb4 COMMENT='订单详情表';
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `jjjedu_page`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `jjjedu_page` (
  `page_id` int(10) unsigned NOT NULL AUTO_INCREMENT COMMENT '页面id',
  `page_type` tinyint(3) unsigned NOT NULL DEFAULT '10' COMMENT '页面类型(10首页 20自定义页)',
  `page_name` varchar(255) NOT NULL DEFAULT '' COMMENT '页面名称',
  `page_data` longtext NOT NULL COMMENT '页面数据',
  `is_default` tinyint(1) NOT NULL DEFAULT '0' COMMENT '是否设置首页1是',
  `app_id` int(10) unsigned NOT NULL DEFAULT '0' COMMENT 'appid',
  `is_delete` tinyint(3) unsigned NOT NULL DEFAULT '0' COMMENT '软删除',
  `create_time` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '创建时间',
  `update_time` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '更新时间',
  PRIMARY KEY (`page_id`),
  KEY `app_id` (`app_id`)
) ENGINE=InnoDB AUTO_INCREMENT=10008 DEFAULT CHARSET=utf8mb4 COMMENT='diy页面表';
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `jjjedu_page_category`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `jjjedu_page_category` (
  `app_id` int(10) unsigned NOT NULL COMMENT 'appid',
  `category_style` tinyint(3) unsigned NOT NULL DEFAULT '10' COMMENT '分类页样式(10一级分类[大图] 11一级分类[小图] 20二级分类)',
  `share_title` varchar(100) NOT NULL DEFAULT '' COMMENT '分享标题',
  `create_time` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '创建时间',
  `update_time` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '更新时间',
  PRIMARY KEY (`app_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='app分类页模板';
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `jjjedu_paper`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `jjjedu_paper` (
  `paper_id` int(11) NOT NULL AUTO_INCREMENT,
  `category_id` int(11) NOT NULL DEFAULT '0' COMMENT '分类id',
  `paper_type` tinyint(1) NOT NULL DEFAULT '1' COMMENT '试题类型1练习2试卷',
  `title` varchar(255) NOT NULL DEFAULT '' COMMENT '试卷名称',
  `image_id` int(11) NOT NULL DEFAULT '0' COMMENT '封面',
  `item_number` int(11) NOT NULL DEFAULT '0' COMMENT '题目数',
  `virtual_answer` int(11) NOT NULL DEFAULT '0' COMMENT '虚拟答题人数',
  `real_answer` int(11) NOT NULL DEFAULT '0' COMMENT '实际答题人数',
  `single_number` int(11) NOT NULL DEFAULT '0' COMMENT '单选题数量',
  `single_score` int(11) NOT NULL DEFAULT '0' COMMENT '单选题分数',
  `many_number` int(11) NOT NULL DEFAULT '0' COMMENT '多选题数量',
  `many_score` int(11) NOT NULL DEFAULT '0' COMMENT '多选题分数',
  `judge_number` int(11) NOT NULL DEFAULT '0' COMMENT '判断题数量',
  `judge_score` int(11) NOT NULL DEFAULT '0' COMMENT '判断题分数',
  `total_score` int(11) NOT NULL DEFAULT '0' COMMENT '试卷总分',
  `difficulty` tinyint(4) NOT NULL DEFAULT '1' COMMENT '试卷难度',
  `exam_time` int(11) NOT NULL DEFAULT '0' COMMENT '考试时间',
  `pay_type` tinyint(1) NOT NULL DEFAULT '0' COMMENT '付费类型0免费1付费',
  `money` decimal(10,2) NOT NULL DEFAULT '0.00' COMMENT '付费金额',
  `times` int(11) NOT NULL DEFAULT '0' COMMENT '考试次数',
  `sort` int(11) NOT NULL DEFAULT '0' COMMENT '排序',
  `is_score` tinyint(1) NOT NULL DEFAULT '0' COMMENT '分数显示0显示1隐藏',
  `is_show` tinyint(1) NOT NULL DEFAULT '0' COMMENT '0显示1隐藏',
  `virtual_sales` int(11) NOT NULL DEFAULT '0' COMMENT '虚拟销量',
  `real_sales` int(11) NOT NULL DEFAULT '0' COMMENT '实际销量',
  `is_feature` tinyint(1) NOT NULL DEFAULT '0' COMMENT '是否精选1是',
  `is_real` tinyint(1) NOT NULL DEFAULT '0' COMMENT '是否真题1是',
  `is_delete` tinyint(1) NOT NULL DEFAULT '0' COMMENT '是否删除',
  `app_id` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '应用id',
  `create_time` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '创建时间',
  `update_time` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '更新时间',
  PRIMARY KEY (`paper_id`)
) ENGINE=InnoDB AUTO_INCREMENT=25 DEFAULT CHARSET=utf8mb4 COMMENT='试卷';
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `jjjedu_paper_category`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `jjjedu_paper_category` (
  `category_id` int(10) unsigned NOT NULL AUTO_INCREMENT COMMENT '产品分类id',
  `name` varchar(50) NOT NULL DEFAULT '' COMMENT '分类名称',
  `parent_id` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '上级分类id',
  `image_id` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '分类图片id',
  `sort` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '排序方式(数字越小越靠前)',
  `status` tinyint(1) NOT NULL DEFAULT '1' COMMENT '是否显示1显示0隐藏',
  `type` tinyint(1) NOT NULL DEFAULT '1' COMMENT '1练习2试卷',
  `app_id` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '应用id',
  `create_time` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '创建时间',
  `update_time` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '更新时间',
  PRIMARY KEY (`category_id`)
) ENGINE=InnoDB AUTO_INCREMENT=13 DEFAULT CHARSET=utf8mb4 COMMENT='试卷分类表';
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `jjjedu_paper_favorite`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `jjjedu_paper_favorite` (
  `favorite_id` int(11) NOT NULL AUTO_INCREMENT COMMENT 'ID',
  `user_id` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '用户id',
  `paper_id` int(11) NOT NULL COMMENT '试题id',
  `question_id` int(11) NOT NULL DEFAULT '0' COMMENT '问题id',
  `paper_question_id` int(11) NOT NULL DEFAULT '0' COMMENT '试题问题id',
  `app_id` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '程序id',
  `create_time` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '创建时间',
  `update_time` int(11) NOT NULL DEFAULT '0',
  PRIMARY KEY (`favorite_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='我的试题收藏关注';
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `jjjedu_paper_grade`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `jjjedu_paper_grade` (
  `grade_id` int(11) NOT NULL AUTO_INCREMENT COMMENT 'id',
  `paper_id` int(11) NOT NULL DEFAULT '0' COMMENT '试卷id',
  `name` varchar(150) NOT NULL DEFAULT '' COMMENT '等级名称',
  `min` int(11) NOT NULL DEFAULT '0' COMMENT '最小分数',
  `max` int(11) NOT NULL DEFAULT '0' COMMENT '最大分数',
  `app_id` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '应用id',
  `create_time` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '创建时间',
  `update_time` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '更新时间',
  PRIMARY KEY (`grade_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='试卷分数等级';
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `jjjedu_paper_question`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `jjjedu_paper_question` (
  `paper_question_id` int(11) NOT NULL AUTO_INCREMENT COMMENT 'id',
  `question_type` tinyint(1) NOT NULL DEFAULT '1' COMMENT '试题类型1单选2多选3判断',
  `paper_type` tinyint(1) NOT NULL DEFAULT '1' COMMENT '试题类型1练习2试卷',
  `paper_id` int(11) NOT NULL DEFAULT '0' COMMENT '试卷id',
  `question_id` int(11) NOT NULL DEFAULT '0' COMMENT '试题id',
  `sort` int(11) NOT NULL DEFAULT '0' COMMENT '排序',
  `app_id` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '应用id',
  `create_time` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '创建时间',
  `update_time` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '更新时间',
  PRIMARY KEY (`paper_question_id`)
) ENGINE=InnoDB AUTO_INCREMENT=198 DEFAULT CHARSET=utf8mb4 COMMENT='试卷试题';
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `jjjedu_paper_record`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `jjjedu_paper_record` (
  `record_id` int(11) NOT NULL AUTO_INCREMENT COMMENT 'ID',
  `paper_id` int(11) NOT NULL DEFAULT '0' COMMENT '试卷id',
  `paper_type` tinyint(1) NOT NULL DEFAULT '1' COMMENT '试题类型1练习2试卷',
  `user_id` int(11) NOT NULL DEFAULT '0' COMMENT '会员id',
  `right_question` int(11) NOT NULL DEFAULT '0' COMMENT '答题正确题数',
  `wrong_question` int(11) NOT NULL DEFAULT '0' COMMENT '答题错误题数',
  `is_submit` tinyint(1) NOT NULL DEFAULT '0' COMMENT '是否提交1是0否',
  `score` int(11) NOT NULL DEFAULT '0' COMMENT '得分',
  `accuracy` decimal(10,2) NOT NULL DEFAULT '0.00' COMMENT '正确率',
  `grade` varchar(30) NOT NULL DEFAULT '' COMMENT '等级',
  `duration` varchar(255) NOT NULL DEFAULT '' COMMENT '考试时长',
  `exam_time` int(11) NOT NULL DEFAULT '0' COMMENT '考试时间',
  `exam_end_time` int(11) NOT NULL DEFAULT '0' COMMENT '考试结束时间',
  `start_time` int(11) NOT NULL DEFAULT '0' COMMENT '考试开始时间',
  `end_time` int(11) NOT NULL DEFAULT '0' COMMENT '考试结束时间',
  `app_id` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '应用id',
  `create_time` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '创建时间',
  `update_time` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '更新时间',
  PRIMARY KEY (`record_id`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COMMENT='考试/练习记录';
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `jjjedu_paper_record_question`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `jjjedu_paper_record_question` (
  `id` int(11) NOT NULL AUTO_INCREMENT COMMENT 'ID',
  `record_id` int(11) NOT NULL DEFAULT '0' COMMENT '考试记录id',
  `user_id` int(11) NOT NULL DEFAULT '0' COMMENT '会员id',
  `paper_type` tinyint(1) NOT NULL DEFAULT '1' COMMENT '试题类型1练习2试卷',
  `question_id` int(11) NOT NULL DEFAULT '0' COMMENT '试题id',
  `paper_question_id` int(11) NOT NULL DEFAULT '0' COMMENT '试卷问题id',
  `answer` varchar(255) NOT NULL DEFAULT '' COMMENT '回答答案',
  `question_answer` varchar(255) NOT NULL DEFAULT '' COMMENT '问题答案',
  `answer_state` tinyint(1) NOT NULL DEFAULT '0' COMMENT '答题状态0未答题1回答正确2回答错误',
  `score` int(11) NOT NULL DEFAULT '0' COMMENT '得分',
  `question_type` tinyint(1) NOT NULL DEFAULT '1' COMMENT '试题类型1单选2多选3判断',
  `app_id` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '应用id',
  `create_time` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '创建时间',
  `update_time` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '更新时间',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=12 DEFAULT CHARSET=utf8mb4 COMMENT='考试试题记录';
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `jjjedu_paper_wrong_question`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `jjjedu_paper_wrong_question` (
  `wrong_id` int(11) NOT NULL AUTO_INCREMENT COMMENT 'ID',
  `user_id` int(11) NOT NULL DEFAULT '0' COMMENT '会员id',
  `paper_id` int(11) NOT NULL DEFAULT '0' COMMENT '试卷id',
  `question_id` int(11) NOT NULL DEFAULT '0' COMMENT '试题id',
  `answer` varchar(255) NOT NULL DEFAULT '' COMMENT '回答答案',
  `question_answer` varchar(255) NOT NULL DEFAULT '' COMMENT '问题答案',
  `is_know` tinyint(1) NOT NULL DEFAULT '0' COMMENT '是否学习1是0否',
  `paper_question_id` int(11) NOT NULL DEFAULT '0' COMMENT '试卷问题id',
  `is_delete` tinyint(1) NOT NULL DEFAULT '0' COMMENT '是否删除',
  `app_id` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '应用id',
  `create_time` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '创建时间',
  `update_time` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '更新时间',
  PRIMARY KEY (`wrong_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='错误题库';
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `jjjedu_plus_category`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `jjjedu_plus_category` (
  `plus_category_id` int(10) unsigned NOT NULL AUTO_INCREMENT COMMENT '插件分类id',
  `name` varchar(50) NOT NULL DEFAULT '' COMMENT '插件分类名称',
  `image_id` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '分类图片id',
  `sort` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '排序方式(数字越小越靠前)',
  `app_id` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '应用id',
  `create_time` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '创建时间',
  `update_time` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '更新时间',
  PRIMARY KEY (`plus_category_id`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COMMENT='插件分类表';
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `jjjedu_plus_wx_collection`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `jjjedu_plus_wx_collection` (
  `app_id` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '程序id',
  `status` tinyint(3) unsigned NOT NULL DEFAULT '0' COMMENT '状态：0=》关，1=》开',
  `create_time` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '创建时间',
  `update_time` int(11) NOT NULL DEFAULT '0'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='商品收藏记录表';
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `jjjedu_points_category`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `jjjedu_points_category` (
  `category_id` int(10) unsigned NOT NULL AUTO_INCREMENT COMMENT '产品分类id',
  `name` varchar(50) NOT NULL DEFAULT '' COMMENT '分类名称',
  `image_id` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '分类图片id',
  `sort` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '排序方式(数字越小越靠前)',
  `app_id` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '应用id',
  `create_time` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '创建时间',
  `update_time` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '更新时间',
  PRIMARY KEY (`category_id`)
) ENGINE=InnoDB AUTO_INCREMENT=94 DEFAULT CHARSET=utf8mb4 COMMENT='积分产品分类表';
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `jjjedu_points_order`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `jjjedu_points_order` (
  `order_id` int(10) unsigned NOT NULL AUTO_INCREMENT COMMENT '订单id',
  `order_no` varchar(20) NOT NULL DEFAULT '' COMMENT '订单号',
  `total_price` decimal(10,2) unsigned NOT NULL DEFAULT '0.00' COMMENT '商品总金额',
  `order_price` decimal(10,2) NOT NULL DEFAULT '0.00' COMMENT '订单金额',
  `pay_price` decimal(10,2) unsigned NOT NULL DEFAULT '0.00' COMMENT '实际付款金额(包含运费)',
  `points_num` decimal(10,2) unsigned NOT NULL DEFAULT '0.00' COMMENT '积分抵扣数量',
  `pay_type` tinyint(3) unsigned NOT NULL DEFAULT '20' COMMENT '支付方式(10余额支付 20微信支付)',
  `pay_source` varchar(20) DEFAULT '' COMMENT '支付来源,mp,wx',
  `pay_status` tinyint(3) unsigned NOT NULL DEFAULT '10' COMMENT '付款状态(10未付款 20已付款)',
  `pay_time` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '付款时间',
  `pay_end_time` int(11) DEFAULT '0' COMMENT '支付截止时间',
  `delivery_type` tinyint(3) unsigned NOT NULL DEFAULT '10' COMMENT '配送方式(10配送）',
  `express_price` decimal(10,2) unsigned NOT NULL DEFAULT '0.00' COMMENT '运费金额',
  `express_id` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '物流公司id',
  `express_company` varchar(50) NOT NULL DEFAULT '' COMMENT '物流公司',
  `express_no` varchar(50) NOT NULL DEFAULT '' COMMENT '物流单号',
  `delivery_status` tinyint(3) unsigned NOT NULL DEFAULT '10' COMMENT '发货状态(10未发货 20已发货)',
  `delivery_time` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '发货时间',
  `receipt_status` tinyint(3) unsigned NOT NULL DEFAULT '10' COMMENT '收货状态(10未收货 20已收货)',
  `receipt_time` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '收货时间',
  `order_status` tinyint(3) unsigned NOT NULL DEFAULT '10' COMMENT '订单状态10=>进行中，30=>已完成',
  `transaction_id` varchar(30) NOT NULL DEFAULT '' COMMENT '微信支付交易号',
  `user_id` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '用户id',
  `product_id` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '商品id',
  `product_name` varchar(255) NOT NULL DEFAULT '' COMMENT '商品名称',
  `product_price` decimal(10,2) unsigned NOT NULL DEFAULT '0.00' COMMENT '商品价格(单价)',
  `product_points` decimal(10,2) unsigned NOT NULL DEFAULT '0.00' COMMENT '商品积分(单价)',
  `total_num` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '购买数量',
  `image_id` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '商品封面图id',
  `address` longtext COMMENT '配送地址',
  `balance` decimal(10,2) NOT NULL DEFAULT '0.00' COMMENT '余额抵扣金额',
  `online_money` decimal(10,2) NOT NULL DEFAULT '0.00' COMMENT '在线支付金额',
  `trade_no` varchar(30) NOT NULL DEFAULT '' COMMENT '支付订单号',
  `is_delete` tinyint(3) unsigned NOT NULL DEFAULT '0' COMMENT '是否删除',
  `app_id` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '小程序id',
  `create_time` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '创建时间',
  `update_time` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '更新时间',
  PRIMARY KEY (`order_id`),
  UNIQUE KEY `order_no` (`order_no`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='积分订单记录表';
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `jjjedu_points_product`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `jjjedu_points_product` (
  `product_id` int(10) unsigned NOT NULL AUTO_INCREMENT COMMENT '产品id',
  `product_name` varchar(255) NOT NULL DEFAULT '' COMMENT '产品名称',
  `product_price` decimal(10,2) DEFAULT '0.00' COMMENT '产品价',
  `product_points` decimal(10,2) NOT NULL DEFAULT '0.00' COMMENT '兑换积分',
  `image_id` int(11) NOT NULL DEFAULT '0' COMMENT '图片id',
  `product_stock` int(11) DEFAULT '0' COMMENT '产品库存',
  `category_id` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '产品分类id',
  `content` longtext NOT NULL COMMENT '产品详情',
  `sales_actual` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '实际销量',
  `product_sort` int(10) unsigned NOT NULL DEFAULT '100' COMMENT '产品排序(数字越小越靠前)',
  `product_status` tinyint(3) unsigned NOT NULL DEFAULT '10' COMMENT '产品状态(10上架 20下架 )',
  `limit_num` int(11) DEFAULT '0' COMMENT '限购数量0为不限',
  `express_price` decimal(10,2) NOT NULL DEFAULT '0.00' COMMENT '配送费',
  `is_delete` tinyint(3) unsigned NOT NULL DEFAULT '0' COMMENT '是否删除',
  `app_id` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '应用id',
  `create_time` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '创建时间',
  `update_time` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '更新时间',
  PRIMARY KEY (`product_id`),
  KEY `category_id` (`category_id`)
) ENGINE=InnoDB AUTO_INCREMENT=75 DEFAULT CHARSET=utf8mb4 COMMENT='积分商品记录表';
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `jjjedu_printer`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `jjjedu_printer` (
  `printer_id` int(10) unsigned NOT NULL AUTO_INCREMENT COMMENT '打印机id',
  `printer_name` varchar(255) NOT NULL DEFAULT '' COMMENT '打印机名称',
  `printer_type` varchar(255) NOT NULL DEFAULT '' COMMENT '打印机类型',
  `printer_config` mediumtext NOT NULL COMMENT '打印机配置',
  `print_times` smallint(5) unsigned NOT NULL DEFAULT '0' COMMENT '打印联数(次数)',
  `sort` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '排序 (数字越小越靠前)',
  `is_delete` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '是否删除0=显示1=隐藏',
  `shop_supplier_id` int(11) NOT NULL COMMENT '商户id',
  `app_id` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '小程序id',
  `create_time` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '创建时间',
  `update_time` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '更新时间',
  PRIMARY KEY (`printer_id`)
) ENGINE=InnoDB AUTO_INCREMENT=25 DEFAULT CHARSET=utf8mb4 COMMENT='小票打印机记录表';
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `jjjedu_question`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `jjjedu_question` (
  `question_id` int(11) NOT NULL AUTO_INCREMENT COMMENT 'ID',
  `question_type` tinyint(4) NOT NULL DEFAULT '1' COMMENT '1单选2多选3判断题',
  `category_id` int(11) NOT NULL DEFAULT '0' COMMENT '分类id',
  `title` varchar(255) NOT NULL DEFAULT '' COMMENT '试题名称',
  `image_id` int(11) NOT NULL DEFAULT '0' COMMENT '图片',
  `option_type` tinyint(4) NOT NULL DEFAULT '1' COMMENT '1文本2图片',
  `option` longtext NOT NULL COMMENT '选项',
  `answer` varchar(255) NOT NULL DEFAULT '' COMMENT '答案',
  `difficulty` int(11) NOT NULL DEFAULT '1' COMMENT '答题难度',
  `analysis` longtext NOT NULL COMMENT '答案解析',
  `answer_num` int(11) NOT NULL DEFAULT '0' COMMENT '答题人数',
  `course_ids` varchar(255) NOT NULL DEFAULT '' COMMENT '关联课程',
  `sort` int(11) NOT NULL DEFAULT '0' COMMENT '排序',
  `is_delete` tinyint(1) NOT NULL DEFAULT '0' COMMENT '是否删除',
  `app_id` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '应用id',
  `create_time` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '创建时间',
  `update_time` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '更新时间',
  PRIMARY KEY (`question_id`)
) ENGINE=InnoDB AUTO_INCREMENT=27 DEFAULT CHARSET=utf8mb4 COMMENT='题库';
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `jjjedu_question_relation`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `jjjedu_question_relation` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `question_id` int(11) NOT NULL COMMENT '题库id',
  `course_id` int(11) NOT NULL COMMENT '课程id',
  `sort` int(11) NOT NULL DEFAULT '0' COMMENT '排序',
  `app_id` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '应用id',
  `create_time` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '创建时间',
  `update_time` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '更新时间',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=15 DEFAULT CHARSET=utf8mb4 COMMENT='关联课程';
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `jjjedu_region`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `jjjedu_region` (
  `id` int(11) NOT NULL AUTO_INCREMENT COMMENT 'ID',
  `pid` int(11) DEFAULT NULL COMMENT '父id',
  `shortname` varchar(100) DEFAULT NULL COMMENT '简称',
  `name` varchar(100) DEFAULT NULL COMMENT '名称',
  `merger_name` varchar(255) DEFAULT NULL COMMENT '全称',
  `level` tinyint(3) unsigned DEFAULT '0' COMMENT '层级 1 2 3 省市区县',
  `pinyin` varchar(100) DEFAULT NULL COMMENT '拼音',
  `code` varchar(100) DEFAULT NULL COMMENT '长途区号',
  `zip_code` varchar(100) DEFAULT NULL COMMENT '邮编',
  `first` varchar(50) DEFAULT NULL COMMENT '首字母',
  `lng` varchar(100) DEFAULT NULL COMMENT '经度',
  `lat` varchar(100) DEFAULT NULL COMMENT '纬度',
  `sort` int(11) DEFAULT '100' COMMENT '排序',
  `is_delete` tinyint(4) DEFAULT '0' COMMENT '是否删除0否1是',
  `create_time` int(11) DEFAULT '0' COMMENT '创建时间',
  `update_time` int(11) DEFAULT '0' COMMENT '更新时间',
  PRIMARY KEY (`id`),
  KEY `name,level` (`name`)
) ENGINE=InnoDB AUTO_INCREMENT=4018 DEFAULT CHARSET=utf8mb4;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `jjjedu_setting`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `jjjedu_setting` (
  `key` varchar(30) NOT NULL COMMENT '设置项标示',
  `describe` varchar(255) NOT NULL DEFAULT '' COMMENT '设置项描述',
  `values` longtext NOT NULL COMMENT '设置内容（json格式）',
  `shop_supplier_id` int(11) NOT NULL DEFAULT '0' COMMENT '商户id',
  `app_id` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '小程序id',
  `update_time` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '更新时间',
  UNIQUE KEY `unique_key` (`app_id`,`key`,`shop_supplier_id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='商城设置记录表';
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `jjjedu_shop_access`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `jjjedu_shop_access` (
  `access_id` int(10) unsigned NOT NULL COMMENT '主键id',
  `name` varchar(255) NOT NULL DEFAULT '' COMMENT '权限名称',
  `path` varchar(128) DEFAULT '' COMMENT '路由地址',
  `parent_id` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '父级id',
  `sort` tinyint(3) unsigned NOT NULL DEFAULT '100' COMMENT '排序(数字越小越靠前)',
  `icon` varchar(128) DEFAULT '' COMMENT '菜单图标',
  `redirect_name` varchar(128) DEFAULT '' COMMENT '重定向名称',
  `is_route` tinyint(1) NOT NULL DEFAULT '0' COMMENT '是否是路由 0=不是1=是',
  `is_menu` tinyint(3) unsigned NOT NULL DEFAULT '0' COMMENT '是否是菜单 0不是 1是',
  `alias` varchar(128) DEFAULT '' COMMENT '别名(废弃)',
  `is_show` tinyint(3) unsigned NOT NULL DEFAULT '1' COMMENT '是否显示1=显示0=不显示',
  `plus_category_id` int(11) DEFAULT '0' COMMENT '插件分类id',
  `remark` varchar(255) DEFAULT '' COMMENT '描述',
  `app_id` int(10) unsigned DEFAULT '10001' COMMENT 'app_id',
  `create_time` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '创建时间',
  `update_time` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '更新时间',
  PRIMARY KEY (`access_id`),
  UNIQUE KEY `idx_path` (`path`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='商家用户权限表';
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `jjjedu_shop_login_log`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `jjjedu_shop_login_log` (
  `login_log_id` int(10) unsigned NOT NULL AUTO_INCREMENT COMMENT '主键id',
  `username` varchar(50) NOT NULL DEFAULT '' COMMENT '用户名',
  `ip` varchar(128) NOT NULL DEFAULT '' COMMENT '登录ip',
  `result` varchar(128) NOT NULL DEFAULT '' COMMENT '登录结果',
  `app_id` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '小程序id',
  `create_time` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '签到时间',
  PRIMARY KEY (`login_log_id`)
) ENGINE=InnoDB AUTO_INCREMENT=1436 DEFAULT CHARSET=utf8mb4 COMMENT='管理员登录记录表';
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `jjjedu_shop_opt_log`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `jjjedu_shop_opt_log` (
  `opt_log_id` int(10) unsigned NOT NULL AUTO_INCREMENT COMMENT '主键id',
  `shop_user_id` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '用户id',
  `title` varchar(255) DEFAULT '' COMMENT '标题',
  `url` varchar(255) DEFAULT '' COMMENT '访问url',
  `request_type` varchar(50) DEFAULT '' COMMENT '请求类型',
  `browser` varchar(255) DEFAULT '' COMMENT '浏览器',
  `agent` varchar(500) DEFAULT '' COMMENT '浏览器信息',
  `content` longtext COMMENT '操作内容',
  `ip` varchar(128) NOT NULL DEFAULT '' COMMENT '登录ip',
  `app_id` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '小程序id',
  `create_time` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '签到时间',
  PRIMARY KEY (`opt_log_id`)
) ENGINE=InnoDB AUTO_INCREMENT=54192 DEFAULT CHARSET=utf8mb4 COMMENT='管理员操作记录表';
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `jjjedu_shop_role`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `jjjedu_shop_role` (
  `role_id` int(10) unsigned NOT NULL AUTO_INCREMENT COMMENT '角色id',
  `role_name` varchar(50) NOT NULL DEFAULT '' COMMENT '角色名称',
  `sort` int(10) unsigned NOT NULL DEFAULT '100' COMMENT '排序(数字越小越靠前)',
  `app_id` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '小程序id',
  `create_time` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '创建时间',
  `update_time` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '更新时间',
  PRIMARY KEY (`role_id`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COMMENT='商家用户角色表';
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `jjjedu_shop_role_access`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `jjjedu_shop_role_access` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT COMMENT '主键id',
  `role_id` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '角色id',
  `access_id` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '权限id',
  `app_id` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '小程序id',
  `create_time` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '创建时间',
  PRIMARY KEY (`id`),
  KEY `role_id` (`role_id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=247 DEFAULT CHARSET=utf8mb4 COMMENT='商家用户角色权限关系表';
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `jjjedu_shop_user`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `jjjedu_shop_user` (
  `shop_user_id` int(10) unsigned NOT NULL AUTO_INCREMENT COMMENT '主键id',
  `user_name` varchar(255) NOT NULL DEFAULT '' COMMENT '用户名',
  `password` varchar(255) NOT NULL DEFAULT '' COMMENT '登录密码',
  `real_name` varchar(255) NOT NULL DEFAULT '' COMMENT '姓名',
  `is_super` tinyint(3) unsigned NOT NULL DEFAULT '0' COMMENT '是否为超级管理员0不是,1是',
  `is_delete` tinyint(3) unsigned NOT NULL DEFAULT '0' COMMENT '0=显示1=伪删除',
  `app_id` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '程序id',
  `create_time` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '创建时间',
  `update_time` int(11) NOT NULL COMMENT '更新时间',
  PRIMARY KEY (`shop_user_id`),
  KEY `user_name` (`user_name`(191))
) ENGINE=InnoDB AUTO_INCREMENT=10015 DEFAULT CHARSET=utf8mb4 COMMENT='商家用户记录表';
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `jjjedu_shop_user_role`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `jjjedu_shop_user_role` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT COMMENT '主键id',
  `shop_user_id` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '超管用户id',
  `role_id` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '角色id',
  `app_id` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '小程序id',
  `create_time` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '创建时间',
  `update_time` int(10) unsigned DEFAULT '0' COMMENT '更新时间',
  PRIMARY KEY (`id`),
  KEY `admin_user_id` (`shop_user_id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COMMENT='商家用户角色记录表';
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `jjjedu_tag`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `jjjedu_tag` (
  `tag_id` int(10) unsigned NOT NULL AUTO_INCREMENT COMMENT '主键id',
  `tag_name` varchar(255) NOT NULL DEFAULT '' COMMENT '标签名称',
  `app_id` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '小程序id',
  `create_time` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '创建时间',
  `update_time` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '更新时间',
  PRIMARY KEY (`tag_id`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COMMENT='用户tag表';
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `jjjedu_upload_file`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `jjjedu_upload_file` (
  `file_id` int(10) unsigned NOT NULL AUTO_INCREMENT COMMENT '文件id',
  `storage` varchar(20) NOT NULL DEFAULT '' COMMENT '存储方式',
  `group_id` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '文件分组id',
  `file_url` varchar(255) NOT NULL DEFAULT '' COMMENT '存储域名',
  `save_name` varchar(255) DEFAULT '' COMMENT '保存路径',
  `file_name` varchar(255) NOT NULL DEFAULT '' COMMENT '文件路径',
  `file_size` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '文件大小(字节)',
  `file_type` varchar(20) NOT NULL DEFAULT '' COMMENT '文件类型',
  `real_name` varchar(255) DEFAULT '' COMMENT '文件真实名',
  `extension` varchar(20) NOT NULL DEFAULT '' COMMENT '文件扩展名',
  `is_user` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '是否为c端用户上传',
  `is_recycle` tinyint(3) unsigned NOT NULL DEFAULT '0' COMMENT '是否已回收',
  `shop_supplier_id` int(11) DEFAULT '0' COMMENT '供应商id',
  `is_delete` tinyint(3) unsigned NOT NULL DEFAULT '0' COMMENT '软删除',
  `app_id` int(10) unsigned DEFAULT '0' COMMENT '应用id',
  `create_time` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '创建时间',
  `update_time` int(10) unsigned DEFAULT '0' COMMENT '更新时间',
  PRIMARY KEY (`file_id`),
  UNIQUE KEY `path_idx` (`file_name`)
) ENGINE=InnoDB AUTO_INCREMENT=10937 DEFAULT CHARSET=utf8 COMMENT='文件库记录表';
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `jjjedu_upload_group`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `jjjedu_upload_group` (
  `group_id` int(10) unsigned NOT NULL AUTO_INCREMENT COMMENT '分类id',
  `group_type` varchar(10) NOT NULL DEFAULT '' COMMENT '文件类型',
  `group_name` varchar(30) NOT NULL DEFAULT '' COMMENT '分类名称',
  `sort` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '分类排序(数字越小越靠前)',
  `shop_supplier_id` int(11) DEFAULT '0' COMMENT '供应商id',
  `is_delete` tinyint(3) unsigned NOT NULL DEFAULT '0' COMMENT '是否删除',
  `app_id` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '应用id',
  `create_time` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '创建时间',
  `update_time` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '更新时间',
  PRIMARY KEY (`group_id`),
  KEY `type_index` (`group_type`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COMMENT='文件库分组记录表';
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `jjjedu_user`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `jjjedu_user` (
  `user_id` int(10) unsigned NOT NULL AUTO_INCREMENT COMMENT '用户id',
  `open_id` varchar(255) NOT NULL DEFAULT '' COMMENT '微信openid(唯一标示)',
  `mpopen_id` varchar(255) DEFAULT '' COMMENT '微信公众号openid',
  `appopen_id` varchar(255) DEFAULT '' COMMENT 'openappid',
  `union_id` varchar(255) DEFAULT '' COMMENT '微信开放平台id',
  `app_user` varchar(255) DEFAULT '' COMMENT '苹果用户',
  `reg_source` varchar(50) DEFAULT '' COMMENT '注册来源',
  `nickName` varchar(255) NOT NULL DEFAULT '' COMMENT '微信昵称',
  `mobile` varchar(20) DEFAULT '' COMMENT '手机号',
  `password` varchar(120) NOT NULL DEFAULT '' COMMENT '密码',
  `avatarUrl` varchar(255) NOT NULL DEFAULT '' COMMENT '微信头像',
  `address_id` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '默认收货地址',
  `balance` decimal(10,2) unsigned NOT NULL DEFAULT '0.00' COMMENT '用户可用余额',
  `points` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '用户可用积分',
  `pay_money` decimal(10,2) unsigned NOT NULL DEFAULT '0.00' COMMENT '用户总支付的金额',
  `expend_money` decimal(10,2) unsigned NOT NULL DEFAULT '0.00' COMMENT '实际消费的金额(不含退款)',
  `referee_id` int(11) NOT NULL DEFAULT '0' COMMENT '推荐人id',
  `total_points` int(11) DEFAULT '0' COMMENT '累计积分',
  `total_invite` int(11) DEFAULT '0' COMMENT '总邀请人数',
  `is_delete` tinyint(3) unsigned NOT NULL DEFAULT '0' COMMENT '是否删除',
  `app_id` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '小程序id',
  `create_time` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '创建时间',
  `update_time` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '更新时间',
  PRIMARY KEY (`user_id`),
  KEY `openid` (`open_id`(191))
) ENGINE=InnoDB AUTO_INCREMENT=10699 DEFAULT CHARSET=utf8mb4 COMMENT='用户记录表';
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `jjjedu_user_address`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `jjjedu_user_address` (
  `address_id` int(10) unsigned NOT NULL AUTO_INCREMENT COMMENT '主键id',
  `name` varchar(30) NOT NULL DEFAULT '' COMMENT '收货人姓名',
  `phone` varchar(20) NOT NULL DEFAULT '' COMMENT '联系电话',
  `province_id` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '所在省份id',
  `city_id` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '所在城市id',
  `region_id` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '所在区id',
  `district` varchar(255) DEFAULT '' COMMENT '新市辖区(该字段用于记录region表中没有的市辖区)',
  `detail` varchar(255) NOT NULL DEFAULT '' COMMENT '详细地址',
  `user_id` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '用户id',
  `app_id` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '小程序id',
  `create_time` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '创建时间',
  `update_time` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '更新时间',
  PRIMARY KEY (`address_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='用户收货地址表';
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `jjjedu_user_balance_log`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `jjjedu_user_balance_log` (
  `log_id` int(10) unsigned NOT NULL AUTO_INCREMENT COMMENT '主键id',
  `user_id` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '用户id',
  `scene` tinyint(3) unsigned NOT NULL DEFAULT '10' COMMENT '余额变动场景(10用户充值 20用户消费 30管理员操作 40订单退款)',
  `money` decimal(10,2) NOT NULL DEFAULT '0.00' COMMENT '变动金额',
  `describe` varchar(500) NOT NULL DEFAULT '' COMMENT '描述/说明',
  `remark` varchar(500) NOT NULL DEFAULT '' COMMENT '管理员备注',
  `app_id` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '小程序商城id',
  `create_time` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '创建时间',
  PRIMARY KEY (`log_id`)
) ENGINE=InnoDB AUTO_INCREMENT=1330 DEFAULT CHARSET=utf8mb4 COMMENT='用户余额变动明细表';
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `jjjedu_user_classes`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `jjjedu_user_classes` (
  `id` int(11) NOT NULL AUTO_INCREMENT COMMENT 'ID',
  `user_id` int(11) NOT NULL DEFAULT '0' COMMENT '用户id',
  `course_id` int(11) NOT NULL DEFAULT '0' COMMENT '课程id',
  `title` varchar(120) NOT NULL,
  `image_id` int(11) NOT NULL DEFAULT '0' COMMENT '封面图',
  `wx_image` varchar(255) NOT NULL DEFAULT '' COMMENT '微信群',
  `qq_image` varchar(255) NOT NULL DEFAULT '' COMMENT 'qq群',
  `app_id` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '应用id',
  `create_time` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '创建时间',
  `update_time` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '更新时间',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COMMENT='我的班群';
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `jjjedu_user_points_log`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `jjjedu_user_points_log` (
  `log_id` int(10) unsigned NOT NULL AUTO_INCREMENT COMMENT '主键id',
  `user_id` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '用户id',
  `value` int(11) NOT NULL DEFAULT '0' COMMENT '变动数量',
  `describe` varchar(500) NOT NULL DEFAULT '' COMMENT '描述/说明',
  `remark` varchar(500) NOT NULL DEFAULT '' COMMENT '管理员备注',
  `app_id` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '小程序商城id',
  `create_time` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '创建时间',
  PRIMARY KEY (`log_id`)
) ENGINE=InnoDB AUTO_INCREMENT=108 DEFAULT CHARSET=utf8mb4 COMMENT='用户积分变动明细表';
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `jjjedu_user_sign`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `jjjedu_user_sign` (
  `user_sign_id` int(10) unsigned NOT NULL AUTO_INCREMENT COMMENT '主键id',
  `user_id` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '用户id',
  `sign_date` varchar(24) NOT NULL DEFAULT '' COMMENT '签到日期',
  `sign_day` tinyint(3) unsigned NOT NULL DEFAULT '0' COMMENT '签到当月天数',
  `days` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '连续签到天数',
  `points` int(11) DEFAULT '0' COMMENT '签到积分',
  `prize` varchar(128) NOT NULL DEFAULT '' COMMENT '签到奖品',
  `app_id` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '小程序id',
  `create_time` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '签到时间',
  `update_time` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '更新时间',
  PRIMARY KEY (`user_sign_id`)
) ENGINE=InnoDB AUTO_INCREMENT=107 DEFAULT CHARSET=utf8mb4 COMMENT='用户签到表';
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `jjjedu_user_tag`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `jjjedu_user_tag` (
  `user_tag_id` int(10) unsigned NOT NULL AUTO_INCREMENT COMMENT '主键id',
  `user_id` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '用户id',
  `tag_id` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '标签id',
  `app_id` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '小程序id',
  `create_time` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '签到时间',
  PRIMARY KEY (`user_tag_id`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COMMENT='用户标签表';
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `jjjedu_version`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `jjjedu_version` (
  `version` varchar(255) DEFAULT '' COMMENT '当前版本'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='系统信息表';
/*!40101 SET character_set_client = @saved_cs_client */;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

