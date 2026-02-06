-- ----------------------------
-- Table structure for sa_member
-- ----------------------------
CREATE TABLE IF NOT EXISTS `sa_member`  (
  `id` int(11) NOT NULL AUTO_INCREMENT COMMENT '会员ID',
  `username` varchar(50) NULL DEFAULT NULL COMMENT '用户名',
  `nickname` varchar(50) NULL DEFAULT NULL COMMENT '昵称',
  `avatar` varchar(255) NULL DEFAULT NULL COMMENT '头像',
  `mobile` varchar(20) NULL DEFAULT NULL COMMENT '手机号',
  `email` varchar(100) NULL DEFAULT NULL COMMENT '邮箱',
  `password_hash` varchar(100) NULL DEFAULT NULL COMMENT '密码哈希',
  `member_level_id` int(11) NOT NULL DEFAULT 1 COMMENT '会员等级ID',
  `points_balance` int(11) NOT NULL DEFAULT 0 COMMENT '当前积分余额',
  `last_login_ip` varchar(20) NULL DEFAULT NULL COMMENT '最后登录IP',
  `last_login_time` datetime(0) NULL DEFAULT NULL COMMENT '最后登录时间',
  `register_platform_id` tinyint(4) NULL DEFAULT NULL COMMENT '注册平台',
  `status` tinyint(4) NOT NULL DEFAULT 1 COMMENT '状态：1-正常，2-冻结，3-注销',
  `remark` varchar(255) NULL DEFAULT NULL COMMENT '备注',
  `create_time` datetime(0) NULL DEFAULT NULL COMMENT '创建时间',
  `update_time` datetime(0) NULL DEFAULT NULL COMMENT '更新时间',
  `delete_time` datetime(0) NULL DEFAULT NULL COMMENT '删除时间',
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `idx_mobile`(`mobile`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 5 COMMENT = '会员基础信息表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Table structure for sa_member_level
-- ----------------------------
CREATE TABLE IF NOT EXISTS `sa_member_level`  (
  `id` int(11) NOT NULL AUTO_INCREMENT COMMENT '等级ID',
  `level_name` varchar(50) NOT NULL COMMENT '等级名称：如普通会员、白银、黄金',
  `level_code` varchar(20) NOT NULL COMMENT '等级标识：如NORMAL、SILVER、GOLD',
  `min_points` int(11) NOT NULL DEFAULT 0 COMMENT '升级所需最低积分',
  `max_points` int(11) NULL DEFAULT NULL COMMENT '等级上限积分（null表示无上限）',
  `level_icon` varchar(200) NULL DEFAULT NULL COMMENT '等级图标URL（多平台通用）',
  `privileges` text NULL COMMENT '等级权益（JSON格式，如{\"discount\":0.9,\"free_shipping\":true}）',
  `sort` int(11) NOT NULL DEFAULT 0 COMMENT '排序',
  `status` tinyint(4) NOT NULL DEFAULT 1 COMMENT '状态',
  `remark` varchar(255) NULL DEFAULT NULL COMMENT '备注',
  `create_time` datetime(0) NULL DEFAULT NULL,
  `update_time` datetime(0) NULL DEFAULT NULL,
  `delete_time` datetime(0) NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `uk_level_code`(`level_code`) USING BTREE,
  INDEX `idx_min_points`(`min_points`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 4 COMMENT = '会员等级表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of sa_member_level
-- ----------------------------
INSERT INTO `sa_member_level` VALUES (1, '普通会员', 'NORMAL', 0, 10000, '', '', 100, 1, NULL, '2026-01-18 21:09:49', '2026-01-18 21:09:49', NULL);
INSERT INTO `sa_member_level` VALUES (2, '白银会员', 'SILVER', 300, 100000, '', '', 100, 1, NULL, '2026-01-18 21:09:49', '2026-01-18 21:09:49', NULL);
INSERT INTO `sa_member_level` VALUES (3, '黄金会员', 'GOLD', 1000, 1000000, '', '', 100, 1, NULL, '2026-01-18 21:09:49', '2026-01-18 21:09:49', NULL);

-- ----------------------------
-- Table structure for sa_member_login_log
-- ----------------------------
CREATE TABLE IF NOT EXISTS `sa_member_login_log`  (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '日志ID',
  `member_id` bigint(20) NOT NULL COMMENT '会员ID（关联member表）',
  `platform_id` tinyint(4) NOT NULL COMMENT '登录平台ID（关联member_platform表）',
  `login_type` tinyint(4) NULL DEFAULT NULL COMMENT '登录方式',
  `login_ip` varchar(50) NULL DEFAULT NULL COMMENT '登录IP',
  `login_location` varchar(100) NULL DEFAULT NULL COMMENT '登录地点（通过IP解析）',
  `user_agent` text NULL COMMENT '用户代理（浏览器/设备信息）',
  `login_result` tinyint(4) NULL DEFAULT NULL COMMENT '登录结果：1-成功，0-失败',
  `fail_reason` varchar(200) NULL DEFAULT NULL COMMENT '失败原因（如密码错误、账号冻结）',
  `create_time` datetime(0) NULL DEFAULT NULL,
  `update_time` datetime(0) NULL DEFAULT NULL,
  `delete_time` datetime(0) NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `idx_member_id`(`member_id`) USING BTREE,
  INDEX `idx_platform_time`(`platform_id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 47 COMMENT = '会员登录日志表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Table structure for sa_member_platform
-- ----------------------------
CREATE TABLE IF NOT EXISTS `sa_member_platform`  (
  `id` tinyint(4) NOT NULL AUTO_INCREMENT COMMENT '平台ID',
  `platform_name` varchar(50) NOT NULL COMMENT '平台名称：PC、小程序、公众号、H5、钉钉、企业微信',
  `platform_code` varchar(20) NOT NULL COMMENT '平台唯一标识：如PC-WEB、MINI-PROGRAM、WECHAT-OFFICIAL、H5、DINGTALK、WEWORK',
  `status` tinyint(4) NOT NULL DEFAULT 1 COMMENT '状态：1-启用，0-禁用',
  `remark` varchar(255) NULL DEFAULT NULL COMMENT '备注',
  `create_time` datetime(0) NULL DEFAULT NULL,
  `update_time` datetime(0) NULL DEFAULT NULL,
  `delete_time` datetime(0) NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `uk_platform_code`(`platform_code`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 7 COMMENT = '多平台配置表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of sa_member_platform
-- ----------------------------
INSERT INTO `sa_member_platform` VALUES (1, '邮箱', 'EMAIL', 1, NULL, '2026-01-18 21:09:49', '2026-01-18 21:09:49', NULL);
INSERT INTO `sa_member_platform` VALUES (2, '小程序', 'MINI-PROGRAM', 1, NULL, '2026-01-18 21:09:49', '2026-01-18 21:09:49', NULL);
INSERT INTO `sa_member_platform` VALUES (3, '微信公众号', 'WECHAT-OFFICIAL', 1, NULL, '2026-01-18 21:09:49', '2026-01-18 21:09:49', NULL);
INSERT INTO `sa_member_platform` VALUES (4, '手机号', 'MOBILE', 1, NULL, '2026-01-18 21:09:49', '2026-01-18 21:09:49', NULL);
INSERT INTO `sa_member_platform` VALUES (5, '钉钉', 'DINGTALK', 1, NULL, '2026-01-18 21:09:49', '2026-01-18 21:09:49', NULL);
INSERT INTO `sa_member_platform` VALUES (6, '企业微信', 'WEWORK', 1, NULL, '2026-01-18 21:09:49', '2026-01-18 21:09:49', NULL);

-- ----------------------------
-- Table structure for sa_member_platform_rel
-- ----------------------------
CREATE TABLE IF NOT EXISTS `sa_member_platform_rel`  (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '自增ID',
  `member_id` bigint(20) NOT NULL COMMENT '会员ID（关联member表）',
  `platform_id` tinyint(4) NOT NULL COMMENT '平台ID（关联member_platform表）',
  `platform_openid` varchar(100) NOT NULL COMMENT '平台唯一标识（如微信openid、钉钉unionid）',
  `is_bind` tinyint(4) NOT NULL DEFAULT 1 COMMENT '是否绑定',
  `bind_time` datetime(0) NULL DEFAULT NULL COMMENT '绑定时间',
  `unbind_time` datetime(0) NULL DEFAULT NULL COMMENT '解绑时间（null表示未解绑）',
  `create_time` datetime(0) NULL DEFAULT NULL,
  `update_time` datetime(0) NULL DEFAULT NULL,
  `delete_time` datetime(0) NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `uk_platform_openid`(`platform_id`, `platform_openid`) USING BTREE COMMENT '同一平台openid唯一',
  INDEX `idx_member_id`(`member_id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1 COMMENT = '会员-平台关联表（多平台账号绑定）' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Table structure for sa_member_points_log
-- ----------------------------
CREATE TABLE IF NOT EXISTS `sa_member_points_log`  (
  `id` int(11) NOT NULL AUTO_INCREMENT COMMENT '记录ID',
  `member_id` int(11) NOT NULL COMMENT '会员ID（关联member表）',
  `platform_id` tinyint(4) NOT NULL COMMENT '操作平台ID（关联member_platform表）',
  `points_change` int(11) NOT NULL COMMENT '积分变动值（正数增加，负数减少）',
  `points_before` int(11) NOT NULL COMMENT '变动前积分',
  `points_after` int(11) NOT NULL COMMENT '变动后积分',
  `operate_type` tinyint(4) NOT NULL COMMENT '操作类型：1-充值，2-消费',
  `operate_desc` varchar(200) NOT NULL COMMENT '操作描述',
  `related_id` int(11) NULL DEFAULT NULL COMMENT '关联业务ID（如订单号、任务ID）',
  `order_no` varchar(100) NULL DEFAULT NULL COMMENT '订单号',
  `create_time` datetime(0) NOT NULL DEFAULT CURRENT_TIMESTAMP(0),
  `update_time` datetime(0) NOT NULL DEFAULT CURRENT_TIMESTAMP(0) ON UPDATE CURRENT_TIMESTAMP(0),
  `delete_time` datetime(0) NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `idx_member_id`(`member_id`) USING BTREE,
  INDEX `idx_related_id`(`related_id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1 COMMENT = '积分变动记录表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Table structure for sa_member_protocol
-- ----------------------------
CREATE TABLE IF NOT EXISTS `sa_member_protocol`  (
  `id` int(11) UNSIGNED NOT NULL AUTO_INCREMENT COMMENT '编号',
  `protocol_type` tinyint(1) NULL DEFAULT NULL COMMENT '协议类型',
  `title` varchar(255) NULL DEFAULT NULL COMMENT '协议标题',
  `content` text NULL COMMENT '协议内容',
  `status` tinyint(1) NULL DEFAULT 1 COMMENT '状态',
  `create_time` datetime(0) NULL DEFAULT NULL COMMENT '创建时间',
  `update_time` datetime(0) NULL DEFAULT NULL COMMENT '修改时间',
  `delete_time` datetime(0) NULL DEFAULT NULL COMMENT '删除时间',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 5 COMMENT = '使用协议' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of sa_member_protocol
-- ----------------------------
INSERT INTO `sa_member_protocol` VALUES (1, 1, '用户协议', '<p style=\"text-align: start;\">一、协议的接受与变更</p><p style=\"text-align: start;\"><br></p><ol><li style=\"text-align: start;\">当你点击 “同意” 或 “登录” 按钮，即表示你已充分阅读、理解并接受本协议的全部内容，本协议即对你产生法律约束力。</li><li style=\"text-align: start;\">我们有权根据实际情况随时修改本协议的内容。修改后的协议将在小程序中公布，你可以在登录前查看最新版本的用户协议。如果你继续使用本小程序，则视为你已接受修改后的协议。</li></ol><p style=\"text-align: start;\"><br></p><p style=\"text-align: start;\">二、用户账号</p><p style=\"text-align: start;\"><br></p><ol><li style=\"text-align: start;\">你可以使用手机号码、微信账号等方式登录本小程序。在登录过程中，你需要提供真实、准确、完整的个人信息，并确保这些信息在使用本小程序期间保持有效和更新。</li><li style=\"text-align: start;\">你应当妥善保管自己的登录账号和密码，不得将其转让、出售或出借给他人使用。因你保管不善导致账号被盗用或密码泄露所造成的损失，由你自行承担。</li><li style=\"text-align: start;\">如你发现自己的账号存在异常情况，应立即通知我们，我们将采取相应的措施保护你的账号安全。</li></ol><p style=\"text-align: start;\"><br></p><p style=\"text-align: start;\">三、用户权利与义务</p><p style=\"text-align: start;\"><br></p><p style=\"text-align: start;\">权利</p><ol><li style=\"text-align: start;\">你有权在遵守本协议的前提下，使用本小程序提供的各项服务。</li><li style=\"text-align: start;\">你有权对本小程序的服务提出意见和建议，我们将认真听取并不断改进服务质量。</li></ol><p style=\"text-align: start;\">义务</p><ol><li style=\"text-align: start;\">你应当遵守国家法律法规和本协议的规定，不得利用本小程序从事违法、违规或侵犯他人合法权益的活动。</li><li style=\"text-align: start;\">你不得发布、传播含有虚假、欺诈、诽谤、侮辱、色情、暴力等不良信息的内容。</li><li style=\"text-align: start;\">你应当尊重他人的知识产权，不得未经授权使用他人的作品或商标。</li><li style=\"text-align: start;\">你应当合理使用本小程序的资源，不得进行恶意攻击、破坏系统稳定性等行为。</li></ol><p style=\"text-align: start;\"><br></p><p style=\"text-align: start;\">四、隐私保护</p><p style=\"text-align: start;\"><br></p><ol><li style=\"text-align: start;\">我们重视你的隐私保护，将严格按照法律法规的规定收集、使用和保护你的个人信息。</li><li style=\"text-align: start;\">我们将采取合理的安全措施保护你的个人信息，防止其被泄露、篡改或丢失。但由于不可抗力、黑客攻击等不可预见、不可避免的因素导致的个人信息泄露，我们不承担责任。</li><li style=\"text-align: start;\">你同意我们在必要时可以将你的个人信息提供给第三方服务提供商，以提供更好的服务。但我们将确保第三方服务提供商遵守隐私保护的相关规定。</li></ol><p style=\"text-align: start;\"><br></p><p style=\"text-align: start;\">五、免责声明</p><p style=\"text-align: start;\"><br></p><ol><li style=\"text-align: start;\">本小程序仅提供信息展示和交流平台，我们不对用户发布的内容进行实质性审查。对于用户发布的内容所引起的任何法律纠纷或责任，由发布者自行承担，我们不承担任何责任。</li><li style=\"text-align: start;\">我们不保证本小程序的服务一定能够满足你的需求，也不保证服务的连续性、稳定性和安全性。因系统故障、网络中断、服务器维护等原因导致的服务中断或延迟，我们将尽力及时修复，但不承担由此给你造成的损失。</li><li style=\"text-align: start;\">对于因不可抗力、第三方原因或其他不可预见、不可避免的因素导致的损失，我们不承担责任。</li></ol><p style=\"text-align: start;\"><br></p><p style=\"text-align: start;\">六、知识产权</p><p style=\"text-align: start;\"><br></p><ol><li style=\"text-align: start;\">本小程序的所有内容，包括但不限于文字、图片、音频、视频、软件等，均受知识产权法律法规的保护。未经我们书面授权，你不得擅自使用、复制、传播或修改本小程序的内容。</li><li style=\"text-align: start;\">你在本小程序上发布的内容，其知识产权归你所有。但你同意授予我们在全球范围内免费、非独家、可转让的使用、复制、传播和修改权，以便我们更好地提供服务。</li></ol><p style=\"text-align: start;\"><br></p><p style=\"text-align: start;\">七、协议的终止</p><p style=\"text-align: start;\"><br></p><ol><li style=\"text-align: start;\">你可以随时停止使用本小程序，并注销你的账号。账号注销后，我们将停止为你提供服务，并删除你的个人信息。</li><li style=\"text-align: start;\">如你违反本协议的规定，我们有权暂停或终止你的账号，并保留追究法律责任的权利。</li><li style=\"text-align: start;\">如因不可抗力、法律法规变化等原因导致本小程序无法继续提供服务，我们有权终止本协议。</li></ol><p style=\"text-align: start;\"><br></p><p style=\"text-align: start;\">八、法律适用与争议解决</p><p style=\"text-align: start;\"><br></p><ol><li style=\"text-align: start;\">本协议的签订、履行、解释及争议解决均适用中华人民共和国法律。</li><li style=\"text-align: start;\">如你与我们在本协议的履行过程中发生争议，双方应首先通过友好协商解决。协商不成的，任何一方均有权向有管辖权的人民法院提起诉讼。</li></ol><p style=\"text-align: start;\"><br></p><p style=\"text-align: start;\">九、其他条款</p><p style=\"text-align: start;\"><br></p><ol><li style=\"text-align: start;\">本协议的标题仅为方便阅读而设，不具有法律效力。</li><li style=\"text-align: start;\">本协议的未尽事宜，可由双方另行签订补充协议。补充协议与本协议具有同等法律效力。</li></ol><p style=\"text-align: start;\"><br></p><p style=\"text-align: start;\">再次感谢你使用本小程序！如果你对本协议有任何疑问或建议，请随时联系我们。</p><p style=\"text-align: start;\"><br></p>', 1, '2026-01-18 21:09:49', '2026-01-18 21:09:49', NULL);
INSERT INTO `sa_member_protocol` VALUES (2, 2, '隐私协议', '<h3 style=\"line-height: 2;\">《[小程序名称] 隐私协议》</h3><p><br></p><p style=\"line-height: 2;\">尊敬的用户：</p><p style=\"line-height: 2;\">欢迎使用 [小程序名称]！我们深知个人信息对您的重要性，因此，我们致力于保护您的隐私，并制定本隐私协议，以向您说明我们如何收集、使用、存储和保护您的个人信息。</p><p style=\"line-height: 2;\"><br></p><p style=\"line-height: 2;\">一、信息收集</p><p style=\"line-height: 2;\"><br></p><p style=\"line-height: 2;\">我们可能会在以下情况下收集您的个人信息：</p><ul><li style=\"line-height: 2;\">当您注册或登录小程序时，我们会收集您的用户名、密码、手机号码等信息。</li><li style=\"line-height: 2;\">当您使用小程序的特定功能时，我们可能会收集您的地理位置、设备信息等。</li><li style=\"line-height: 2;\">当您参与小程序的活动或调查时，我们可能会收集您提供的相关信息。</li><li style=\"line-height: 2;\">我们可能会通过以下方式收集您的个人信息：</li><li style=\"line-height: 2;\">您主动提供的信息，例如在注册、填写表单或提交反馈时提供的信息。</li><li style=\"line-height: 2;\">自动收集的信息，例如通过 cookies、日志文件和网络信标等技术收集的信息。</li></ul><p style=\"line-height: 2;\"><br></p><p style=\"line-height: 2;\">二、信息使用</p><p style=\"line-height: 2;\"><br></p><p style=\"line-height: 2;\">我们将仅在以下目的范围内使用您的个人信息：</p><ul><li style=\"line-height: 2;\">为您提供小程序的服务和功能。</li><li style=\"line-height: 2;\">改善小程序的性能和用户体验。</li><li style=\"line-height: 2;\">与您进行沟通和互动，例如回复您的咨询和反馈。</li><li style=\"line-height: 2;\">进行数据分析和市场研究，以改进我们的产品和服务。</li><li style=\"line-height: 2;\">遵守法律法规的要求。</li></ul><p style=\"line-height: 2;\">我们可能会将您的个人信息与第三方共享，但仅在以下情况下：</p><ul><li style=\"line-height: 2;\">经过您的明确同意。</li><li style=\"line-height: 2;\">为了向您提供特定的服务或功能，我们需要与第三方合作，并且该第三方同意遵守本隐私协议的要求。</li><li style=\"line-height: 2;\">为了遵守法律法规的要求或应对法律程序。</li></ul><p style=\"line-height: 2;\"><br></p><p style=\"line-height: 2;\">三、信息存储</p><p style=\"line-height: 2;\"><br></p><ul><li style=\"line-height: 2;\">我们将采取合理的安全措施来保护您的个人信息，包括但不限于加密、访问控制和数据备份等。</li><li style=\"line-height: 2;\">我们将仅在实现本隐私协议所述目的所需的期限内存储您的个人信息。在存储期限届满后，我们将采取适当的方式销毁或匿名化处理您的个人信息。</li></ul><p style=\"line-height: 2;\"><br></p><p style=\"line-height: 2;\">四、信息保护</p><p style=\"line-height: 2;\"><br></p><ul><li style=\"line-height: 2;\">我们将采取技术和组织措施来保护您的个人信息，防止其被未经授权的访问、使用、披露或破坏。</li><li style=\"line-height: 2;\">我们将定期审查和更新我们的安全措施，以确保其有效性。</li><li style=\"line-height: 2;\">尽管我们采取了上述措施，但请注意，互联网传输和存储数据并非完全安全，我们无法保证您的个人信息的绝对安全。</li></ul><p style=\"line-height: 2;\"><br></p><p style=\"line-height: 2;\">五、您的权利</p><p style=\"line-height: 2;\"><br></p><ul><li style=\"line-height: 2;\">您有权访问、更正和删除您的个人信息。您可以通过小程序的设置或联系我们来行使这些权利。</li><li style=\"line-height: 2;\">您有权撤回您对我们使用您的个人信息的同意。您可以通过删除小程序或联系我们来撤回同意。</li><li style=\"line-height: 2;\">您有权要求我们提供关于我们收集、使用和存储您的个人信息的详细信息。您可以通过联系我们来要求提供这些信息。</li></ul><p style=\"line-height: 2;\"><br></p><p style=\"line-height: 2;\">六、未成年人的隐私保护</p><p style=\"line-height: 2;\"><br></p><ul><li style=\"line-height: 2;\">我们非常重视未成年人的隐私保护。如果您是未成年人，请在使用小程序之前获得您的父母或法定监护人的同意。</li><li style=\"line-height: 2;\">我们不会故意收集未成年人的个人信息，除非我们获得了未成年人的父母或法定监护人的明确同意。</li></ul><p style=\"line-height: 2;\"><br></p><p style=\"line-height: 2;\">七、隐私政策的变更</p><p style=\"line-height: 2;\"><br></p><ul><li style=\"line-height: 2;\">我们可能会不时地更新本隐私协议，以反映我们的隐私实践的变化。我们将在小程序上发布更新后的隐私协议，并在适当的时候通知您。</li><li style=\"line-height: 2;\">如果我们对本隐私协议进行重大变更，我们将通过更明显的方式通知您，例如在小程序的首页上发布通知或向您发送电子邮件。</li></ul><p style=\"line-height: 2;\"><br></p><p style=\"line-height: 2;\">八、联系我们</p><p style=\"line-height: 2;\"><br></p><p style=\"line-height: 2;\">如果您对本隐私协议有任何疑问、意见或建议，请随时联系我们。我们的联系方式如下：</p><p style=\"line-height: 2;\"><br></p><p style=\"line-height: 2;\">[联系方式详细信息]</p><p style=\"line-height: 2;\"><br></p><p style=\"line-height: 2;\">再次感谢您对 [小程序名称] 的信任和支持！我们将一如既往地保护您的隐私，为您提供优质的服务。</p><p style=\"line-height: 2;\"><br></p><p style=\"line-height: 2;\">[小程序开发者名称]</p><p style=\"line-height: 2;\"><br></p><p style=\"line-height: 2;\">[具体日期]</p><p style=\"line-height: 2;\"><br></p>', 1, '2026-01-18 21:09:49', '2026-01-18 21:09:49', NULL);
INSERT INTO `sa_member_protocol` VALUES (3, 3, '充值协议', '<p style=\"text-align: start; line-height: 2;\"><span style=\"font-size: 16px;\"><strong>一、协议的确认与接受</strong></span></p><ol><li style=\"text-align: start; line-height: 2;\">本充值协议（以下简称 “本协议”）是你（以下简称 “用户”）与 [小程序名称]（以下简称 “本小程序”）之间就充值相关事项所达成的协议。</li><li style=\"text-align: start; line-height: 2;\">用户在进行充值操作前，应仔细阅读本协议的全部内容。用户点击 “同意” 或进行充值操作即视为用户完全接受本协议项下的全部条款。</li></ol><p style=\"text-align: start; line-height: 2;\"><span style=\"font-size: 16px;\"><strong>二、充值流程</strong></span></p><ol><li style=\"text-align: start; line-height: 2;\">用户选择充值金额及支付方式，按照本小程序提供的充值指引进行操作。</li><li style=\"text-align: start; line-height: 2;\">支付成功后，本小程序将按照用户选择的充值金额为用户的账户进行相应的充值。</li><li style=\"text-align: start; line-height: 2;\">若支付过程中出现异常，用户应及时联系本小程序客服，以便解决问题。</li></ol><p style=\"text-align: start; line-height: 2;\"><span style=\"font-size: 16px;\"><strong>三、充值金额与权益</strong></span></p><ol><li style=\"text-align: start; line-height: 2;\">不同的充值金额可能对应不同的权益和优惠，具体以本小程序的充值页面展示和说明为准。</li><li style=\"text-align: start; line-height: 2;\">用户充值后，可在本小程序内按照相应的规则使用充值金额及享受对应的权益。</li></ol><p style=\"text-align: start; line-height: 2;\"><span style=\"font-size: 16px;\"><strong>四、退款规则</strong></span></p><ol><li style=\"text-align: start; line-height: 2;\">一般情况下，充值成功后，充值金额不予退款，除非因本小程序的技术故障等原因导致充值错误。</li><li style=\"text-align: start; line-height: 2;\">如用户因特殊情况需要退款，应向本小程序客服提出申请，本小程序将根据具体情况进行审核处理。</li></ol><p style=\"text-align: start; line-height: 2;\"><span style=\"font-size: 16px;\"><strong>五、用户的权利与义务</strong></span></p><ol><li style=\"text-align: start; line-height: 2;\">用户应确保充值操作是其本人意愿且使用的支付方式属于其本人合法拥有。</li><li style=\"text-align: start; line-height: 2;\">用户应妥善保管自己的账户信息，不得将其提供给他人使用，因用户自身原因导致账户信息泄露所造成的损失由用户自行承担。</li><li style=\"text-align: start; line-height: 2;\">用户有权按照本协议的约定享受充值后的权益和服务。</li></ol><p style=\"text-align: start; line-height: 2;\"><span style=\"font-size: 16px;\"><strong>六、本小程序的权利与义务</strong></span></p><ol><li style=\"text-align: start; line-height: 2;\">本小程序应确保充值系统的正常运行，保障用户充值过程的安全和顺利。</li><li style=\"text-align: start; line-height: 2;\">本小程序有权根据实际情况调整充值规则、权益和优惠等内容，但应提前在合理的位置进行公示。</li><li style=\"text-align: start; line-height: 2;\">本小程序应保护用户的个人信息和支付安全，不得将其用于非法或未经用户授权的用途。</li></ol><p style=\"text-align: start; line-height: 2;\"><span style=\"font-size: 16px;\"><strong>七、免责条款</strong></span></p><ol><li style=\"text-align: start; line-height: 2;\">因不可抗力（如自然灾害、战争、政府行为等）导致本小程序无法正常提供充值服务的，本小程序不承担责任。</li><li style=\"text-align: start; line-height: 2;\">因用户自身网络问题、设备故障等原因导致充值失败或出现其他问题的，本小程序不承担责任。</li></ol><p style=\"text-align: start; line-height: 2;\"><span style=\"font-size: 16px;\"><strong>八、协议的变更与终止</strong></span></p><ol><li style=\"text-align: start; line-height: 2;\">本小程序有权随时变更本协议的内容，并在本小程序上进行公示。用户继续使用本小程序的充值服务即视为同意变更后的协议。</li><li style=\"text-align: start; line-height: 2;\">用户如有违反本协议的行为，本小程序有权终止为其提供充值服务，并追究其相关法律责任。</li></ol><p style=\"text-align: start; line-height: 2;\"><span style=\"font-size: 16px;\"><strong>九、法律适用与争议解决</strong></span></p><ol><li style=\"text-align: start; line-height: 2;\">本协议的签订、履行、解释及争议解决均适用中华人民共和国法律。</li><li style=\"text-align: start; line-height: 2;\">如双方在本协议的履行过程中发生争议，应首先通过友好协商解决；协商不成的，任何一方均可向有管辖权的人民法院提起诉讼。</li></ol><p style=\"text-align: start; line-height: 2;\"><span style=\"font-size: 16px;\"><strong>十、其他条款</strong></span></p><ol><li style=\"text-align: start; line-height: 2;\">本协议自用户点击 “同意” 或进行充值操作之日起生效。</li><li style=\"text-align: start; line-height: 2;\">本协议的未尽事宜，可由双方另行协商补充。</li></ol>', 1, '2024-09-06 15:14:36', '2026-01-18 23:01:24', NULL);
INSERT INTO `sa_member_protocol` VALUES (4, 4, '使用协议', '<p style=\"line-height: 2;\"><strong>一、协议的范围</strong></p><ol><li style=\"line-height: 2;\">本协议是您（以下简称 “用户”）与 [小程序开发者 / 公司名称]（以下简称 “我们”）之间关于使用 [小程序名称]（以下简称 “本小程序”）的法律协议。</li><li style=\"line-height: 2;\">通过访问或使用本小程序，您即表示同意接受本协议的所有条款和条件的约束。如果您不同意本协议的任何条款，您应立即停止使用本小程序。</li></ol><p style=\"line-height: 2;\"><strong>二、用户资格</strong></p><ol><li style=\"line-height: 2;\">您必须年满 [具体年龄] 周岁以上，具有完全民事行为能力，才能使用本小程序。</li><li style=\"line-height: 2;\">如果您是未成年人，您需要在父母或法定监护人的陪同下使用本小程序。</li></ol><p style=\"line-height: 2;\"><strong>三、小程序的使用</strong></p><ol><li style=\"line-height: 2;\">您可以按照本小程序的功能和用途，合理地使用本小程序提供的各项服务。</li><li style=\"line-height: 2;\">您不得利用本小程序从事任何违法、违规、违背道德或侵犯他人权益的活动，包括但不限于：</li><li style=\"line-height: 2;\">发布、传播或存储任何违法、有害、淫秽、暴力、恐怖、诽谤、侵权或违反公序良俗的信息；</li><li style=\"line-height: 2;\">侵犯他人的知识产权、商业秘密、隐私权或其他合法权益；</li><li style=\"line-height: 2;\">进行欺诈、虚假宣传或误导消费者的行为；</li><li style=\"line-height: 2;\">干扰或破坏本小程序的正常运行，或试图通过非法手段获取本小程序的系统数据或源代码。</li><li style=\"line-height: 2;\">您应遵守本小程序的使用规则和操作流程，不得干扰或破坏本小程序的正常运行。</li></ol><p style=\"line-height: 2;\"><strong>四、用户信息</strong></p><ol><li style=\"line-height: 2;\">在使用本小程序过程中，您可能需要提供一些个人信息。我们将按照相关法律法规的要求，保护您的个人信息安全。</li><li style=\"line-height: 2;\">您应保证提供的个人信息真实、准确、完整，如有变更，应及时更新。</li><li style=\"line-height: 2;\">您同意我们可以收集、使用、存储和披露您的个人信息，用于以下目的：</li></ol><p style=\"text-indent: 2em; line-height: 2;\">&gt;提供本小程序的服务；</p><p style=\"text-indent: 2em; line-height: 2;\">&gt;改进服务质量；</p><p style=\"text-indent: 2em; line-height: 2;\">&gt;进行数据分析；</p><p style=\"text-indent: 2em; line-height: 2;\">&gt;与您沟通，包括发送通知、推广信息等（但您可以随时选择退订）；</p><p style=\"text-indent: 2em; line-height: 2;\">&gt;遵守法律法规的要求。</p><p style=\"line-height: 2;\"><strong>五、知识产权</strong></p><ol><li style=\"line-height: 2;\">本小程序的所有内容，包括但不限于文字、图片、音频、视频、软件等，均受知识产权法律的保护。</li><li style=\"line-height: 2;\">未经我们的书面许可，您不得复制、传播、修改、展示或以其他方式使用本小程序的任何内容。</li></ol><p style=\"line-height: 2;\"><strong>六、免责声明</strong></p><ol><li style=\"line-height: 2;\">本小程序提供的服务是基于 “现状” 和 “可得到” 的基础上提供的，我们不保证本小程序的功能和服务一定能够满足您的需求，也不保证本小程序的运行不会出现故障或错误。</li><li style=\"line-height: 2;\">对于因使用本小程序而导致的任何直接或间接的损失，包括但不限于数据丢失、利润损失、商业机会丧失等，我们不承担任何责任，除非法律另有规定。</li><li style=\"line-height: 2;\">您在使用本小程序时，应自行承担风险，包括但不限于您对本小程序的使用方式、您通过本小程序获取的信息的准确性和可靠性等。</li></ol><p style=\"line-height: 2;\"><strong>七、协议的变更和终止</strong></p><ol><li style=\"line-height: 2;\">我们有权随时修改本协议的条款和条件，并在本小程序上公布。您应定期查看本协议的更新情况，如果您继续使用本小程序，即表示您同意接受修改后的协议。</li><li style=\"line-height: 2;\">如果您违反本协议的任何条款，我们有权终止您的使用资格，并采取相应的法律措施。</li><li style=\"line-height: 2;\">本协议终止后，您应立即停止使用本小程序，并销毁与本小程序相关的任何副本。</li></ol><p style=\"line-height: 2;\"><strong>八、法律适用和争议解决</strong></p><ol><li style=\"line-height: 2;\">本协议的签订、履行、解释及争议解决均适用 [法律适用地] 法律。</li><li style=\"line-height: 2;\">如双方在本协议的履行过程中发生争议，应首先通过友好协商解决；协商不成的，任何一方均有权向有管辖权的人民法院提起诉讼。</li></ol><p style=\"line-height: 2;\"><strong>九、其他条款</strong></p><ol><li style=\"line-height: 2;\">本协议的标题仅为方便阅读而设，不具有任何法律意义。</li><li style=\"line-height: 2;\">本协议的任何条款如被认定为无效或不可执行，不影响其他条款的法律效力。</li><li style=\"line-height: 2;\">我们未行使本协议项下的任何权利，不构成对该权利的放弃。</li></ol>', 1, '2024-09-06 15:14:36', '2024-09-06 15:14:36', NULL);

-- ----------------------------
-- Table structure for sa_site_info
-- ----------------------------
CREATE TABLE IF NOT EXISTS `sa_site_info`  (
  `id` int(11) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `site_name` varchar(50) NULL DEFAULT NULL COMMENT '站点名称',
  `site_logo` varchar(255) NULL DEFAULT NULL COMMENT '站点logo',
  `site_desc` varchar(255) NULL DEFAULT NULL COMMENT '站点描述',
  `site_keywords` varchar(255) NULL DEFAULT NULL COMMENT '站点关键词',
  `site_copyright` varchar(255) NULL DEFAULT NULL COMMENT '版权信息',
  `site_record_number` varchar(255) NULL DEFAULT NULL COMMENT '备案号',
  `site_config` text NULL COMMENT '站点配置',
  `contact` varchar(255) NULL DEFAULT NULL COMMENT '联系方式',
  `remark` varchar(255) NULL DEFAULT NULL COMMENT '备注',
  `create_time` datetime(0) NULL DEFAULT NULL COMMENT '创建时间',
  `update_time` datetime(0) NULL DEFAULT NULL COMMENT '更新时间',
  `delete_time` datetime(0) NULL DEFAULT NULL COMMENT '删除时间',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 2 COMMENT = '站点信息表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of sa_site_info
-- ----------------------------
INSERT INTO `sa_site_info` VALUES (1, 'saiadmin会员系统', 'https://saithink.top/images/logo.png', '开箱即用的高质量中后台管理系统', NULL, '', '', '', '15888888888', '', '2026-01-18 21:09:49', '2026-01-18 23:06:26', NULL);

-- ----------------------------
-- Table data for sa_system_menu
-- ----------------------------
INSERT INTO `sa_system_menu` VALUES(NULL, 0, 'SAIUSER', 'Saiuser', '', 1, '/saiuser', '', NULL, 'ri:shield-user-line', 100, '', 2, 2, 2, 2, 2, 0, 'plugin\\saiuser\\app\\api\\controller\\IndexController', 1, '', 1, 1, '2026-01-01 11:11:11', '2026-01-01 11:11:11', NULL);
SET @id := LAST_INSERT_ID();

INSERT INTO `sa_system_menu` VALUES(NULL, @id, '基础配置', 'Setting', '', 2, 'setting', '', NULL, 'ri:settings-4-line', 100, '', 2, 2, 2, 2, 2, 0, 'plugin\\saiuser\\app\\api\\controller\\IndexController', 1, '', 1, 1, '2026-01-01 11:11:11', '2026-01-01 11:11:11', NULL);
SET @parent_id := LAST_INSERT_ID();

INSERT INTO `sa_system_menu` VALUES(NULL, @parent_id, '使用协议', 'setting/protocol', '', 2, '/saiuser/setting/protocol', '/plugin/saiuser/setting/protocol/index', NULL, 'ri:home-2-line', 100, '', 2, 2, 2, 2, 2, 0, 'plugin\\saiuser\\app\\api\\controller\\IndexController', 1, '', 1, 1, '2026-01-01 11:11:11', '2026-01-01 11:11:11', NULL);
SET @parent_one := LAST_INSERT_ID();
INSERT INTO `sa_system_menu` VALUES(NULL, @parent_one, '列表', NULL, 'saiuser:setting:protocol:index', 3, NULL, NULL, NULL, NULL, 100, '', 2, 2, 2, 2, 2, 0, 'plugin\\saiuser\\app\\api\\controller\\IndexController', 1, '', 1, 1, '2026-01-01 11:11:11', '2026-01-01 11:11:11', NULL);
INSERT INTO `sa_system_menu` VALUES(NULL, @parent_one, '保存', NULL, 'saiuser:setting:protocol:save', 3, NULL, NULL, NULL, NULL, 100, '', 2, 2, 2, 2, 2, 0, 'plugin\\saiuser\\app\\api\\controller\\IndexController', 1, '', 1, 1, '2026-01-01 11:11:11', '2026-01-01 11:11:11', NULL);
INSERT INTO `sa_system_menu` VALUES(NULL, @parent_one, '更新', NULL, 'saiuser:setting:protocol:update', 3, NULL, NULL, NULL, NULL, 100, '', 2, 2, 2, 2, 2, 0, 'plugin\\saiuser\\app\\api\\controller\\IndexController', 1, '', 1, 1, '2026-01-01 11:11:11', '2026-01-01 11:11:11', NULL);
INSERT INTO `sa_system_menu` VALUES(NULL, @parent_one, '读取', NULL, 'saiuser:setting:protocol:read', 3, NULL, NULL, NULL, NULL, 100, '', 2, 2, 2, 2, 2, 0, 'plugin\\saiuser\\app\\api\\controller\\IndexController', 1, '', 1, 1, '2026-01-01 11:11:11', '2026-01-01 11:11:11', NULL);
INSERT INTO `sa_system_menu` VALUES(NULL, @parent_one, '删除', NULL, 'saiuser:setting:protocol:destroy', 3, NULL, NULL, NULL, NULL, 100, '', 2, 2, 2, 2, 2, 0, 'plugin\\saiuser\\app\\api\\controller\\IndexController', 1, '', 1, 1, '2026-01-01 11:11:11', '2026-01-01 11:11:11', NULL);

INSERT INTO `sa_system_menu` VALUES(NULL, @parent_id, '平台配置', 'setting/platform', '', 2, '/saiuser/setting/platform', '/plugin/saiuser/setting/platform/index', NULL, 'ri:home-2-line', 100, '', 2, 2, 2, 2, 2, 0, 'plugin\\saiuser\\app\\api\\controller\\IndexController', 1, '', 1, 1, '2026-01-01 11:11:11', '2026-01-01 11:11:11', NULL);
SET @parent_one := LAST_INSERT_ID();
INSERT INTO `sa_system_menu` VALUES(NULL, @parent_one, '列表', NULL, 'saiuser:setting:platform:index', 3, NULL, NULL, NULL, NULL, 100, '', 2, 2, 2, 2, 2, 0, 'plugin\\saiuser\\app\\api\\controller\\IndexController', 1, '', 1, 1, '2026-01-01 11:11:11', '2026-01-01 11:11:11', NULL);
INSERT INTO `sa_system_menu` VALUES(NULL, @parent_one, '保存', NULL, 'saiuser:setting:platform:save', 3, NULL, NULL, NULL, NULL, 100, '', 2, 2, 2, 2, 2, 0, 'plugin\\saiuser\\app\\api\\controller\\IndexController', 1, '', 1, 1, '2026-01-01 11:11:11', '2026-01-01 11:11:11', NULL);
INSERT INTO `sa_system_menu` VALUES(NULL, @parent_one, '更新', NULL, 'saiuser:setting:platform:update', 3, NULL, NULL, NULL, NULL, 100, '', 2, 2, 2, 2, 2, 0, 'plugin\\saiuser\\app\\api\\controller\\IndexController', 1, '', 1, 1, '2026-01-01 11:11:11', '2026-01-01 11:11:11', NULL);
INSERT INTO `sa_system_menu` VALUES(NULL, @parent_one, '读取', NULL, 'saiuser:setting:platform:read', 3, NULL, NULL, NULL, NULL, 100, '', 2, 2, 2, 2, 2, 0, 'plugin\\saiuser\\app\\api\\controller\\IndexController', 1, '', 1, 1, '2026-01-01 11:11:11', '2026-01-01 11:11:11', NULL);
INSERT INTO `sa_system_menu` VALUES(NULL, @parent_one, '删除', NULL, 'saiuser:setting:platform:destroy', 3, NULL, NULL, NULL, NULL, 100, '', 2, 2, 2, 2, 2, 0, 'plugin\\saiuser\\app\\api\\controller\\IndexController', 1, '', 1, 1, '2026-01-01 11:11:11', '2026-01-01 11:11:11', NULL);

INSERT INTO `sa_system_menu` VALUES(NULL, @parent_id, '会员等级', 'setting/level', '', 2, '/saiuser/setting/level', '/plugin/saiuser/setting/level/index', NULL, 'ri:home-2-line', 100, '', 2, 2, 2, 2, 2, 0, 'plugin\\saiuser\\app\\api\\controller\\IndexController', 1, '', 1, 1, '2026-01-01 11:11:11', '2026-01-01 11:11:11', NULL);
SET @parent_one := LAST_INSERT_ID();
INSERT INTO `sa_system_menu` VALUES(NULL, @parent_one, '列表', NULL, 'saiuser:setting:level:index', 3, NULL, NULL, NULL, NULL, 100, '', 2, 2, 2, 2, 2, 0, 'plugin\\saiuser\\app\\api\\controller\\IndexController', 1, '', 1, 1, '2026-01-01 11:11:11', '2026-01-01 11:11:11', NULL);
INSERT INTO `sa_system_menu` VALUES(NULL, @parent_one, '保存', NULL, 'saiuser:setting:level:save', 3, NULL, NULL, NULL, NULL, 100, '', 2, 2, 2, 2, 2, 0, 'plugin\\saiuser\\app\\api\\controller\\IndexController', 1, '', 1, 1, '2026-01-01 11:11:11', '2026-01-01 11:11:11', NULL);
INSERT INTO `sa_system_menu` VALUES(NULL, @parent_one, '更新', NULL, 'saiuser:setting:level:update', 3, NULL, NULL, NULL, NULL, 100, '', 2, 2, 2, 2, 2, 0, 'plugin\\saiuser\\app\\api\\controller\\IndexController', 1, '', 1, 1, '2026-01-01 11:11:11', '2026-01-01 11:11:11', NULL);
INSERT INTO `sa_system_menu` VALUES(NULL, @parent_one, '读取', NULL, 'saiuser:setting:level:read', 3, NULL, NULL, NULL, NULL, 100, '', 2, 2, 2, 2, 2, 0, 'plugin\\saiuser\\app\\api\\controller\\IndexController', 1, '', 1, 1, '2026-01-01 11:11:11', '2026-01-01 11:11:11', NULL);
INSERT INTO `sa_system_menu` VALUES(NULL, @parent_one, '删除', NULL, 'saiuser:setting:level:destroy', 3, NULL, NULL, NULL, NULL, 100, '', 2, 2, 2, 2, 2, 0, 'plugin\\saiuser\\app\\api\\controller\\IndexController', 1, '', 1, 1, '2026-01-01 11:11:11', '2026-01-01 11:11:11', NULL);

INSERT INTO `sa_system_menu` VALUES(NULL, @parent_id, '站点配置', 'setting/info', '', 2, '/saiuser/setting/info', '/plugin/saiuser/setting/info/index', NULL, 'ri:home-2-line', 100, '', 2, 2, 2, 2, 2, 0, 'plugin\\saiuser\\app\\api\\controller\\IndexController', 1, '', 1, 1, '2026-01-01 11:11:11', '2026-01-01 11:11:11', NULL);
SET @parent_one := LAST_INSERT_ID();
INSERT INTO `sa_system_menu` VALUES(NULL, @parent_one, '列表', NULL, 'saiuser:setting:info:index', 3, NULL, NULL, NULL, NULL, 100, '', 2, 2, 2, 2, 2, 0, 'plugin\\saiuser\\app\\api\\controller\\IndexController', 1, '', 1, 1, '2026-01-01 11:11:11', '2026-01-01 11:11:11', NULL);
INSERT INTO `sa_system_menu` VALUES(NULL, @parent_one, '更新', NULL, 'saiuser:setting:info:update', 3, NULL, NULL, NULL, NULL, 100, '', 2, 2, 2, 2, 2, 0, 'plugin\\saiuser\\app\\api\\controller\\IndexController', 1, '', 1, 1, '2026-01-01 11:11:11', '2026-01-01 11:11:11', NULL);
INSERT INTO `sa_system_menu` VALUES(NULL, @parent_one, '读取', NULL, 'saiuser:setting:info:read', 3, NULL, NULL, NULL, NULL, 100, '', 2, 2, 2, 2, 2, 0, 'plugin\\saiuser\\app\\api\\controller\\IndexController', 1, '', 1, 1, '2026-01-01 11:11:11', '2026-01-01 11:11:11', NULL);

INSERT INTO `sa_system_menu` VALUES(NULL, @id, '会员管理', 'Member', '', 2, 'member', '', NULL, 'ri:user-settings-line', 100, '', 2, 2, 2, 2, 2, 0, 'plugin\\saiuser\\app\\api\\controller\\IndexController', 1, '', 1, 1, '2026-01-01 11:11:11', '2026-01-01 11:11:11', NULL);
SET @parent_id := LAST_INSERT_ID();

INSERT INTO `sa_system_menu` VALUES(NULL, @parent_id, '会员信息', 'member/member', '', 2, '/saiuser/member/member', '/plugin/saiuser/member/member/index', NULL, 'ri:home-2-line', 100, '', 2, 2, 2, 2, 2, 0, 'plugin\\saiuser\\app\\api\\controller\\IndexController', 1, '', 1, 1, '2026-01-01 11:11:11', '2026-01-01 11:11:11', NULL);
SET @parent_one := LAST_INSERT_ID();
INSERT INTO `sa_system_menu` VALUES(NULL, @parent_one, '列表', NULL, 'saiuser:member:member:index', 3, NULL, NULL, NULL, NULL, 100, '', 2, 2, 2, 2, 2, 0, 'plugin\\saiuser\\app\\api\\controller\\IndexController', 1, '', 1, 1, '2026-01-01 11:11:11', '2026-01-01 11:11:11', NULL);
INSERT INTO `sa_system_menu` VALUES(NULL, @parent_one, '保存', NULL, 'saiuser:member:member:save', 3, NULL, NULL, NULL, NULL, 100, '', 2, 2, 2, 2, 2, 0, 'plugin\\saiuser\\app\\api\\controller\\IndexController', 1, '', 1, 1, '2026-01-01 11:11:11', '2026-01-01 11:11:11', NULL);
INSERT INTO `sa_system_menu` VALUES(NULL, @parent_one, '更新', NULL, 'saiuser:member:member:update', 3, NULL, NULL, NULL, NULL, 100, '', 2, 2, 2, 2, 2, 0, 'plugin\\saiuser\\app\\api\\controller\\IndexController', 1, '', 1, 1, '2026-01-01 11:11:11', '2026-01-01 11:11:11', NULL);
INSERT INTO `sa_system_menu` VALUES(NULL, @parent_one, '读取', NULL, 'saiuser:member:member:read', 3, NULL, NULL, NULL, NULL, 100, '', 2, 2, 2, 2, 2, 0, 'plugin\\saiuser\\app\\api\\controller\\IndexController', 1, '', 1, 1, '2026-01-01 11:11:11', '2026-01-01 11:11:11', NULL);
INSERT INTO `sa_system_menu` VALUES(NULL, @parent_one, '删除', NULL, 'saiuser:member:member:destroy', 3, NULL, NULL, NULL, NULL, 100, '', 2, 2, 2, 2, 2, 0, 'plugin\\saiuser\\app\\api\\controller\\IndexController', 1, '', 1, 1, '2026-01-01 11:11:11', '2026-01-01 11:11:11', NULL);

INSERT INTO `sa_system_menu` VALUES(NULL, @parent_id, '登录日志', 'member/log', '', 2, '/saiuser/member/log', '/plugin/saiuser/member/log/index', NULL, 'ri:home-2-line', 100, '', 2, 2, 2, 2, 2, 0, 'plugin\\saiuser\\app\\api\\controller\\IndexController', 1, '', 1, 1, '2026-01-01 11:11:11', '2026-01-01 11:11:11', NULL);
SET @parent_one := LAST_INSERT_ID();
INSERT INTO `sa_system_menu` VALUES(NULL, @parent_one, '列表', NULL, 'saiuser:member:log:index', 3, NULL, NULL, NULL, NULL, 100, '', 2, 2, 2, 2, 2, 0, 'plugin\\saiuser\\app\\api\\controller\\IndexController', 1, '', 1, 1, '2026-01-01 11:11:11', '2026-01-01 11:11:11', NULL);
INSERT INTO `sa_system_menu` VALUES(NULL, @parent_one, '读取', NULL, 'saiuser:member:log:read', 3, NULL, NULL, NULL, NULL, 100, '', 2, 2, 2, 2, 2, 0, 'plugin\\saiuser\\app\\api\\controller\\IndexController', 1, '', 1, 1, '2026-01-01 11:11:11', '2026-01-01 11:11:11', NULL);
INSERT INTO `sa_system_menu` VALUES(NULL, @parent_one, '删除', NULL, 'saiuser:member:log:destroy', 3, NULL, NULL, NULL, NULL, 100, '', 2, 2, 2, 2, 2, 0, 'plugin\\saiuser\\app\\api\\controller\\IndexController', 1, '', 1, 1, '2026-01-01 11:11:11', '2026-01-01 11:11:11', NULL);

INSERT INTO `sa_system_menu` VALUES(NULL, @parent_id, '积分日志', 'member/points', '', 2, '/saiuser/member/points', '/plugin/saiuser/member/points/index', NULL, 'ri:home-2-line', 100, '', 2, 2, 2, 2, 2, 0, 'plugin\\saiuser\\app\\api\\controller\\IndexController', 1, '', 1, 1, '2026-01-01 11:11:11', '2026-01-01 11:11:11', NULL);
SET @parent_one := LAST_INSERT_ID();
INSERT INTO `sa_system_menu` VALUES(NULL, @parent_one, '列表', NULL, 'saiuser:member:points:index', 3, NULL, NULL, NULL, NULL, 100, '', 2, 2, 2, 2, 2, 0, 'plugin\\saiuser\\app\\api\\controller\\IndexController', 1, '', 1, 1, '2026-01-01 11:11:11', '2026-01-01 11:11:11', NULL);
INSERT INTO `sa_system_menu` VALUES(NULL, @parent_one, '读取', NULL, 'saiuser:member:points:read', 3, NULL, NULL, NULL, NULL, 100, '', 2, 2, 2, 2, 2, 0, 'plugin\\saiuser\\app\\api\\controller\\IndexController', 1, '', 1, 1, '2026-01-01 11:11:11', '2026-01-01 11:11:11', NULL);
INSERT INTO `sa_system_menu` VALUES(NULL, @parent_one, '删除', NULL, 'saiuser:member:points:destroy', 3, NULL, NULL, NULL, NULL, 100, '', 2, 2, 2, 2, 2, 0, 'plugin\\saiuser\\app\\api\\controller\\IndexController', 1, '', 1, 1, '2026-01-01 11:11:11', '2026-01-01 11:11:11', NULL);

INSERT INTO `sa_system_menu` VALUES(NULL, @parent_id, '平台绑定', 'member/rel', '', 2, '/saiuser/member/rel', '/plugin/saiuser/member/rel/index', NULL, 'ri:home-2-line', 100, '', 2, 2, 2, 2, 2, 0, 'plugin\\saiuser\\app\\api\\controller\\IndexController', 1, '', 1, 1, '2026-01-01 11:11:11', '2026-01-01 11:11:11', NULL);
SET @parent_one := LAST_INSERT_ID();
INSERT INTO `sa_system_menu` VALUES(NULL, @parent_one, '列表', NULL, 'saiuser:member:rel:index', 3, NULL, NULL, NULL, NULL, 100, '', 2, 2, 2, 2, 2, 0, 'plugin\\saiuser\\app\\api\\controller\\IndexController', 1, '', 1, 1, '2026-01-01 11:11:11', '2026-01-01 11:11:11', NULL);
INSERT INTO `sa_system_menu` VALUES(NULL, @parent_one, '读取', NULL, 'saiuser:member:rel:read', 3, NULL, NULL, NULL, NULL, 100, '', 2, 2, 2, 2, 2, 0, 'plugin\\saiuser\\app\\api\\controller\\IndexController', 1, '', 1, 1, '2026-01-01 11:11:11', '2026-01-01 11:11:11', NULL);

INSERT INTO `sa_system_menu` VALUES(NULL, @id, '文章管理', 'Cms', '', 2, 'cms', '', NULL, 'ri:file-copy-2-line', 100, '', 2, 2, 2, 2, 2, 0, 'plugin\\saiuser\\app\\api\\controller\\IndexController', 1, '', 1, 1, '2026-01-01 11:11:11', '2026-01-01 11:11:11', NULL);
SET @parent_id := LAST_INSERT_ID();

INSERT INTO `sa_system_menu` VALUES(NULL, @parent_id, '文章分类', 'cms/category', '', 2, '/saiuser/cms/category', '/plugin/saiuser/cms/category/index', NULL, 'ri:home-2-line', 100, '', 2, 2, 2, 2, 2, 0, 'plugin\\saiuser\\app\\api\\controller\\IndexController', 1, '', 1, 1, '2026-01-01 11:11:11', '2026-01-01 11:11:11', NULL);
SET @parent_one := LAST_INSERT_ID();
INSERT INTO `sa_system_menu` VALUES(NULL, @parent_one, '列表', NULL, 'saiuser:cms:category:index', 3, NULL, NULL, NULL, NULL, 100, '', 2, 2, 2, 2, 2, 0, 'plugin\\saiuser\\app\\api\\controller\\IndexController', 1, '', 1, 1, '2026-01-01 11:11:11', '2026-01-01 11:11:11', NULL);
INSERT INTO `sa_system_menu` VALUES(NULL, @parent_one, '保存', NULL, 'saiuser:cms:category:save', 3, NULL, NULL, NULL, NULL, 100, '', 2, 2, 2, 2, 2, 0, 'plugin\\saiuser\\app\\api\\controller\\IndexController', 1, '', 1, 1, '2026-01-01 11:11:11', '2026-01-01 11:11:11', NULL);
INSERT INTO `sa_system_menu` VALUES(NULL, @parent_one, '更新', NULL, 'saiuser:cms:category:update', 3, NULL, NULL, NULL, NULL, 100, '', 2, 2, 2, 2, 2, 0, 'plugin\\saiuser\\app\\api\\controller\\IndexController', 1, '', 1, 1, '2026-01-01 11:11:11', '2026-01-01 11:11:11', NULL);
INSERT INTO `sa_system_menu` VALUES(NULL, @parent_one, '读取', NULL, 'saiuser:cms:category:read', 3, NULL, NULL, NULL, NULL, 100, '', 2, 2, 2, 2, 2, 0, 'plugin\\saiuser\\app\\api\\controller\\IndexController', 1, '', 1, 1, '2026-01-01 11:11:11', '2026-01-01 11:11:11', NULL);
INSERT INTO `sa_system_menu` VALUES(NULL, @parent_one, '删除', NULL, 'saiuser:cms:category:destroy', 3, NULL, NULL, NULL, NULL, 100, '', 2, 2, 2, 2, 2, 0, 'plugin\\saiuser\\app\\api\\controller\\IndexController', 1, '', 1, 1, '2026-01-01 11:11:11', '2026-01-01 11:11:11', NULL);

INSERT INTO `sa_system_menu` VALUES(NULL, @parent_id, '轮播列表', 'cms/banner', '', 2, '/saiuser/cms/banner', '/plugin/saiuser/cms/banner/index', NULL, 'ri:home-2-line', 100, '', 2, 2, 2, 2, 2, 0, 'plugin\\saiuser\\app\\api\\controller\\IndexController', 1, '', 1, 1, '2026-01-01 11:11:11', '2026-01-01 11:11:11', NULL);
SET @parent_one := LAST_INSERT_ID();
INSERT INTO `sa_system_menu` VALUES(NULL, @parent_one, '列表', NULL, 'saiuser:cms:banner:index', 3, NULL, NULL, NULL, NULL, 100, '', 2, 2, 2, 2, 2, 0, 'plugin\\saiuser\\app\\api\\controller\\IndexController', 1, '', 1, 1, '2026-01-01 11:11:11', '2026-01-01 11:11:11', NULL);
INSERT INTO `sa_system_menu` VALUES(NULL, @parent_one, '保存', NULL, 'saiuser:cms:banner:save', 3, NULL, NULL, NULL, NULL, 100, '', 2, 2, 2, 2, 2, 0, 'plugin\\saiuser\\app\\api\\controller\\IndexController', 1, '', 1, 1, '2026-01-01 11:11:11', '2026-01-01 11:11:11', NULL);
INSERT INTO `sa_system_menu` VALUES(NULL, @parent_one, '更新', NULL, 'saiuser:cms:banner:update', 3, NULL, NULL, NULL, NULL, 100, '', 2, 2, 2, 2, 2, 0, 'plugin\\saiuser\\app\\api\\controller\\IndexController', 1, '', 1, 1, '2026-01-01 11:11:11', '2026-01-01 11:11:11', NULL);
INSERT INTO `sa_system_menu` VALUES(NULL, @parent_one, '读取', NULL, 'saiuser:cms:banner:read', 3, NULL, NULL, NULL, NULL, 100, '', 2, 2, 2, 2, 2, 0, 'plugin\\saiuser\\app\\api\\controller\\IndexController', 1, '', 1, 1, '2026-01-01 11:11:11', '2026-01-01 11:11:11', NULL);
INSERT INTO `sa_system_menu` VALUES(NULL, @parent_one, '删除', NULL, 'saiuser:cms:banner:destroy', 3, NULL, NULL, NULL, NULL, 100, '', 2, 2, 2, 2, 2, 0, 'plugin\\saiuser\\app\\api\\controller\\IndexController', 1, '', 1, 1, '2026-01-01 11:11:11', '2026-01-01 11:11:11', NULL);

INSERT INTO `sa_system_menu` VALUES(NULL, @parent_id, '文章列表', 'cms/article', '', 2, '/saiuser/cms/article', '/plugin/saiuser/cms/article/index', NULL, 'ri:home-2-line', 100, '', 2, 2, 2, 2, 2, 0, 'plugin\\saiuser\\app\\api\\controller\\IndexController', 1, '', 1, 1, '2026-01-01 11:11:11', '2026-01-01 11:11:11', NULL);
SET @parent_one := LAST_INSERT_ID();
INSERT INTO `sa_system_menu` VALUES(NULL, @parent_one, '列表', NULL, 'saiuser:cms:article:index', 3, NULL, NULL, NULL, NULL, 100, '', 2, 2, 2, 2, 2, 0, 'plugin\\saiuser\\app\\api\\controller\\IndexController', 1, '', 1, 1, '2026-01-01 11:11:11', '2026-01-01 11:11:11', NULL);
INSERT INTO `sa_system_menu` VALUES(NULL, @parent_one, '保存', NULL, 'saiuser:cms:article:save', 3, NULL, NULL, NULL, NULL, 100, '', 2, 2, 2, 2, 2, 0, 'plugin\\saiuser\\app\\api\\controller\\IndexController', 1, '', 1, 1, '2026-01-01 11:11:11', '2026-01-01 11:11:11', NULL);
INSERT INTO `sa_system_menu` VALUES(NULL, @parent_one, '更新', NULL, 'saiuser:cms:article:update', 3, NULL, NULL, NULL, NULL, 100, '', 2, 2, 2, 2, 2, 0, 'plugin\\saiuser\\app\\api\\controller\\IndexController', 1, '', 1, 1, '2026-01-01 11:11:11', '2026-01-01 11:11:11', NULL);
INSERT INTO `sa_system_menu` VALUES(NULL, @parent_one, '读取', NULL, 'saiuser:cms:article:read', 3, NULL, NULL, NULL, NULL, 100, '', 2, 2, 2, 2, 2, 0, 'plugin\\saiuser\\app\\api\\controller\\IndexController', 1, '', 1, 1, '2026-01-01 11:11:11', '2026-01-01 11:11:11', NULL);
INSERT INTO `sa_system_menu` VALUES(NULL, @parent_one, '删除', NULL, 'saiuser:cms:article:destroy', 3, NULL, NULL, NULL, NULL, 100, '', 2, 2, 2, 2, 2, 0, 'plugin\\saiuser\\app\\api\\controller\\IndexController', 1, '', 1, 1, '2026-01-01 11:11:11', '2026-01-01 11:11:11', NULL);

-- ----------------------------
-- Records of dict
-- ----------------------------
INSERT INTO `sa_system_dict_type` VALUES (NULL, '使用协议', 'app_protocol', 1, '', 1, 1, '2026-01-01 11:11:11', now(), NULL);
SET @id := LAST_INSERT_ID();
INSERT INTO `sa_system_dict_data` VALUES (NULL, @id, '用户协议', '1', '#1e90ff', 'app_protocol', 100, 1, '', 1, 1, '2026-01-01 11:11:11', now(), NULL);
INSERT INTO `sa_system_dict_data` VALUES (NULL, @id, '隐私协议', '2', '#1e90ff', 'app_protocol', 100, 1, '', 1, 1, '2026-01-01 11:11:11', now(), NULL);
INSERT INTO `sa_system_dict_data` VALUES (NULL, @id, '充值协议', '3', '#1e90ff', 'app_protocol', 100, 1, '', 1, 1, '2026-01-01 11:11:11', now(), NULL);
INSERT INTO `sa_system_dict_data` VALUES (NULL, @id, '使用协议', '4', '#1e90ff', 'app_protocol', 100, 1, '', 1, 1, '2026-01-01 11:11:11', now(), NULL);

INSERT INTO `sa_system_dict_type` VALUES (NULL, '使用协议', 'saiuser_operate_type', 1, '', 1, 1, '2026-01-01 11:11:11', now(), NULL);
SET @id := LAST_INSERT_ID();
INSERT INTO `sa_system_dict_data` VALUES (NULL, @id, '充值', '1', '#00ced1', 'saiuser_operate_type', 100, 1, '', 1, 1, '2026-01-01 11:11:11', now(), NULL);
INSERT INTO `sa_system_dict_data` VALUES (NULL, @id, '消费', '2', '#ff4500', 'saiuser_operate_type', 100, 1, '', 1, 1, '2026-01-01 11:11:11', now(), NULL);

-- ----------------------------
-- Records of config
-- ----------------------------
INSERT INTO `sa_system_config_group` VALUES (NULL, '微信小程序', 'saiuser_mnp', '', 1, 1, '2026-01-01 11:11:11', now(), NULL);
SET @id := LAST_INSERT_ID();
INSERT INTO `sa_system_config` VALUES (NULL, @id, 'name', '', '小程序名称', 'input', '', 100, '', 1, 1, '2026-01-01 11:11:11', now(), NULL);
INSERT INTO `sa_system_config` VALUES (NULL, @id, 'original_id', '', '原始ID', 'input', '', 90, '', 1, 1, '2026-01-01 11:11:11', now(), NULL);
INSERT INTO `sa_system_config` VALUES (NULL, @id, 'app_id', '', 'AppID', 'input', '', 80, '', 1, 1, '2026-01-01 11:11:11', now(), NULL);
INSERT INTO `sa_system_config` VALUES (NULL, @id, 'app_secret', '', 'AppSecret', 'textarea', '', 70, '', 1, 1, '2026-01-01 11:11:11', now(), NULL);

-- ----------------------------
-- Records of config
-- ----------------------------
INSERT INTO `sa_system_config_group` VALUES (NULL, '微信公众号', 'saiuser_oa', '', 1, 1, '2026-01-01 11:11:11', now(), NULL);
SET @id := LAST_INSERT_ID();
INSERT INTO `sa_system_config` VALUES (NULL, @id, 'wechat_appid', '', 'AppID', 'input', '', 100, '微信公众号appid', 1, 1, '2026-01-01 11:11:11', now(), NULL);
INSERT INTO `sa_system_config` VALUES (NULL, @id, 'wechat_appsecret', '', 'AppSecret', 'input', '', 90, '微信公众号appsecret', 1, 1, '2026-01-01 11:11:11', now(), NULL);
INSERT INTO `sa_system_config` VALUES (NULL, @id, 'wechat_token', 'easywechat', '微信验证TOKEN', 'input', '', 80, '微信验证TOKEN', 1, 1, '2026-01-01 11:11:11', now(), NULL);
INSERT INTO `sa_system_config` VALUES (NULL, @id, 'wechat_encode', '', '消息加密模式', 'input', '', 70, '消息加密模式', 1, 1, '2026-01-01 11:11:11', now(), NULL);
INSERT INTO `sa_system_config` VALUES (NULL, @id, 'wechat_encodingaeskey', '', 'EncodingAESKey', 'textarea', '', 60, 'aesKey在公众号配置中获取', 1, 1, '2026-01-01 11:11:11', now(), NULL);
INSERT INTO `sa_system_config` VALUES (NULL, @id, 'api', 'https://demo.saithink.top/prod/app/saiuser/index/wechat', '接口地址', 'input', '', 50, '微信公众号用来验证token的api地址', 1, 1, '2026-01-01 11:11:11', now(), NULL);

-- ----------------------------
-- Records of config
-- ----------------------------
INSERT INTO `sa_system_config_group` VALUES (NULL, '企业微信', 'saiuser_work', '', 1, 1, '2026-01-01 11:11:11', now(), NULL);
SET @id := LAST_INSERT_ID();
INSERT INTO `sa_system_config` VALUES (NULL, @id, 'corp_id', '', 'AppID', 'input', '', 100, '企业ID', 1, 1, '2026-01-01 11:11:11', now(), NULL);
INSERT INTO `sa_system_config` VALUES (NULL, @id, 'agent_id', '', 'AgentID', 'input', '', 90, '应用凭证AgentId', 1, 1, '2026-01-01 11:11:11', now(), NULL);
INSERT INTO `sa_system_config` VALUES (NULL, @id, 'app_secret', '', 'AppSecret', 'textarea', '', 80, '应用密钥Secret', 1, 1, '2026-01-01 11:11:11', now(), NULL);

-- ----------------------------
-- Records of config
-- ----------------------------
INSERT INTO `sa_system_config_group` VALUES (NULL, '钉钉H5', 'saiuser_dd', '', 1, 1, '2026-01-01 11:11:11', now(), NULL);
SET @id := LAST_INSERT_ID();
INSERT INTO `sa_system_config` VALUES (NULL, @id, 'corp_id', '', 'CropId', 'input', '', 100, '企业开发编码', 1, 1, '2026-01-01 11:11:11', now(), NULL);
INSERT INTO `sa_system_config` VALUES (NULL, @id, 'agent_id', '', 'AgentID', 'input', '', 90, '应用凭证AgentId', 1, 1, '2026-01-01 11:11:11', now(), NULL);
INSERT INTO `sa_system_config` VALUES (NULL, @id, 'app_key', '', 'AppKey', 'textarea', '', 80, 'AppKey', 1, 1, '2026-01-01 11:11:11', now(), NULL);
INSERT INTO `sa_system_config` VALUES (NULL, @id, 'app_secret', '', 'AppSecret', 'textarea', '', 70, '应用密钥', 1, 1, '2026-01-01 11:11:11', now(), NULL);
