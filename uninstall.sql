-- ----------------------------
-- Table structure for sa_member
-- ----------------------------
DROP TABLE IF EXISTS `sa_member`;

-- ----------------------------
-- Table structure for sa_member_level
-- ----------------------------
DROP TABLE IF EXISTS `sa_member_level`;

-- ----------------------------
-- Table structure for sa_member_login_log
-- ----------------------------
DROP TABLE IF EXISTS `sa_member_login_log`;

-- ----------------------------
-- Table structure for sa_member_platform
-- ----------------------------
DROP TABLE IF EXISTS `sa_member_platform`;

-- ----------------------------
-- Table structure for sa_member_platform_rel
-- ----------------------------
DROP TABLE IF EXISTS `sa_member_platform_rel`;

-- ----------------------------
-- Table structure for sa_member_protocol
-- ----------------------------
DROP TABLE IF EXISTS `sa_member_protocol`;

-- ----------------------------
-- Table structure for sa_site_info
-- ----------------------------
DROP TABLE IF EXISTS `sa_site_info`;

-- ----------------------------
-- Records of eb_system_menu
-- ----------------------------
UPDATE `sa_system_menu` set `delete_time` = now() WHERE `generate_key` = 'plugin\\saiuser\\app\\api\\controller\\IndexController' and `create_time` = '2026-01-01 11:11:11' and ISNULL(`delete_time`);

-- ----------------------------
-- Records of dict
-- ----------------------------
UPDATE `sa_system_dict_type` set `delete_time` = now() WHERE `code` = 'app_protocol' and `create_time` = '2026-01-01 11:11:11';
UPDATE `sa_system_dict_data` set `delete_time` = now() WHERE `code` = 'app_protocol' and `create_time` = '2026-01-01 11:11:11';
UPDATE `sa_system_dict_type` set `delete_time` = now() WHERE `code` = 'saiuser_operate_type' and `create_time` = '2026-01-01 11:11:11';
UPDATE `sa_system_dict_data` set `delete_time` = now() WHERE `code` = 'saiuser_operate_type' and `create_time` = '2026-01-01 11:11:11';

-- ----------------------------
-- Records of config
-- ----------------------------
UPDATE `sa_system_config_group` set `delete_time` = now() WHERE `code` = 'saiuser_mnp' and `create_time` = '2026-01-01 11:11:11';
UPDATE `sa_system_config` set `delete_time` = now() WHERE `group_id` in  (select id from `sa_system_config_group` WHERE `code` = 'saiuser_mnp' and `create_time` = '2026-01-01 11:11:11');
UPDATE `sa_system_config_group` set `delete_time` = now() WHERE `code` = 'saiuser_oa' and `create_time` = '2026-01-01 11:11:11';
UPDATE `sa_system_config` set `delete_time` = now() WHERE `group_id` in  (select id from `sa_system_config_group` WHERE `code` = 'saiuser_oa' and `create_time` = '2026-01-01 11:11:11');
UPDATE `sa_system_config_group` set `delete_time` = now() WHERE `code` = 'saiuser_work' and `create_time` = '2026-01-01 11:11:11';
UPDATE `sa_system_config` set `delete_time` = now() WHERE `group_id` in  (select id from `sa_system_config_group` WHERE `code` = 'saiuser_work' and `create_time` = '2026-01-01 11:11:11');
UPDATE `sa_system_config_group` set `delete_time` = now() WHERE `code` = 'saiuser_dd' and `create_time` = '2026-01-01 11:11:11';
UPDATE `sa_system_config` set `delete_time` = now() WHERE `group_id` in  (select id from `sa_system_config_group` WHERE `code` = 'saiuser_dd' and `create_time` = '2026-01-01 11:11:11');
