-- 系统语言表
CREATE TABLE `eb_system_language`  (
  `id` int(11) NOT NULL AUTO_INCREMENT COMMENT '语言ID',
  `name` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL DEFAULT '' COMMENT '语言名称',
  `code` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL DEFAULT '' COMMENT '语言代码',
  `is_default` tinyint(1) NOT NULL DEFAULT 0 COMMENT '是否默认 0-否 1-是',
  `status` tinyint(1) NOT NULL DEFAULT 1 COMMENT '是否启用 0-否 1-是',
  `sort` int(11) NOT NULL DEFAULT 0 COMMENT '排序',
  `create_time` datetime NULL DEFAULT NULL COMMENT '创建时间',
  `update_time` datetime NULL DEFAULT NULL COMMENT '更新时间',
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `uk_code`(`code`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '系统语言表' ROW_FORMAT = DYNAMIC;

-- 初始化语言数据
INSERT INTO `eb_system_language` (`name`, `code`, `is_default`, `status`, `sort`, `create_time`, `update_time`) VALUES
('简体中文', 'zh-cn', 1, 1, 1, NOW(), NOW()),
('English', 'en', 0, 1, 2, NOW(), NOW()),
('ไทย', 'th', 0, 1, 3, NOW(), NOW()),
('မြန်မာ', 'my', 0, 1, 4, NOW(), NOW());

-- 商品多语言名称字段
ALTER TABLE `eb_product` ADD COLUMN `name_json` text CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL COMMENT '多语言商品名称(JSON)' AFTER `name`;

-- 商品多语言单位字段
ALTER TABLE `eb_product` ADD COLUMN `unit_name_json` text CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL COMMENT '多语言商品单位(JSON)' AFTER `unit_name`;

-- 系统菜单多语言名称字段
ALTER TABLE `eb_system_menu` ADD COLUMN `name_json` text CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL COMMENT '多语言菜单名称(JSON)' AFTER `name`;

-- 商品分类多语言名称字段
ALTER TABLE `eb_product_category` ADD COLUMN `name_json` text CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL COMMENT '多语言分类名称(JSON)' AFTER `name`;

-- 商品保障服务多语言名称字段
ALTER TABLE `eb_product_guarantee` ADD COLUMN `name_json` text CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL COMMENT '多语言保障条款名称(JSON)' AFTER `name`;

-- 商品品牌多语言名称字段
ALTER TABLE `eb_product_brand` ADD COLUMN `name_json` text CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL COMMENT '多语言品牌名称(JSON)' AFTER `name`;

-- 商品标签多语言名称字段
ALTER TABLE `eb_product_tag` ADD COLUMN `tag_name_json` text CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL COMMENT '多语言标签名称(JSON)' AFTER `tag_name`;

-- 商户分类多语言名称字段
ALTER TABLE `eb_merchant_category` ADD COLUMN `name_json` text CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL COMMENT '多语言商户分类名称(JSON)' AFTER `name`;

