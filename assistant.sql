-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Máy chủ: 127.0.0.1
-- Thời gian đã tạo: Th9 10, 2025 lúc 04:17 AM
-- Phiên bản máy phục vụ: 10.4.32-MariaDB
-- Phiên bản PHP: 8.1.25

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Cơ sở dữ liệu: `assistant`
--

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `auth_group`
--

CREATE TABLE `auth_group` (
  `id` int(11) NOT NULL,
  `name` varchar(150) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `auth_group_permissions`
--

CREATE TABLE `auth_group_permissions` (
  `id` bigint(20) NOT NULL,
  `group_id` int(11) NOT NULL,
  `permission_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `auth_permission`
--

CREATE TABLE `auth_permission` (
  `id` int(11) NOT NULL,
  `name` varchar(255) NOT NULL,
  `content_type_id` int(11) NOT NULL,
  `codename` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Đang đổ dữ liệu cho bảng `auth_permission`
--

INSERT INTO `auth_permission` (`id`, `name`, `content_type_id`, `codename`) VALUES
(1, 'Can add permission', 1, 'add_permission'),
(2, 'Can change permission', 1, 'change_permission'),
(3, 'Can delete permission', 1, 'delete_permission'),
(4, 'Can view permission', 1, 'view_permission'),
(5, 'Can add group', 2, 'add_group'),
(6, 'Can change group', 2, 'change_group'),
(7, 'Can delete group', 2, 'delete_group'),
(8, 'Can view group', 2, 'view_group'),
(9, 'Can add content type', 3, 'add_contenttype'),
(10, 'Can change content type', 3, 'change_contenttype'),
(11, 'Can delete content type', 3, 'delete_contenttype'),
(12, 'Can view content type', 3, 'view_contenttype'),
(13, 'Can add session', 4, 'add_session'),
(14, 'Can change session', 4, 'change_session'),
(15, 'Can delete session', 4, 'delete_session'),
(16, 'Can view session', 4, 'view_session'),
(17, 'Can add file', 5, 'add_file'),
(18, 'Can change file', 5, 'change_file'),
(19, 'Can delete file', 5, 'delete_file'),
(20, 'Can view file', 5, 'view_file'),
(21, 'Can add role', 6, 'add_role'),
(22, 'Can change role', 6, 'change_role'),
(23, 'Can delete role', 6, 'delete_role'),
(24, 'Can view role', 6, 'view_role'),
(25, 'Can add user', 7, 'add_user'),
(26, 'Can change user', 7, 'change_user'),
(27, 'Can delete user', 7, 'delete_user'),
(28, 'Can view user', 7, 'view_user'),
(29, 'Can add application', 8, 'add_application'),
(30, 'Can change application', 8, 'change_application'),
(31, 'Can delete application', 8, 'delete_application'),
(32, 'Can view application', 8, 'view_application'),
(33, 'Can add API key', 9, 'add_apikey'),
(34, 'Can change API key', 9, 'change_apikey'),
(35, 'Can delete API key', 9, 'delete_apikey'),
(36, 'Can view API key', 9, 'view_apikey'),
(37, 'Can add grant', 10, 'add_grant'),
(38, 'Can change grant', 10, 'change_grant'),
(39, 'Can delete grant', 10, 'delete_grant'),
(40, 'Can view grant', 10, 'view_grant'),
(41, 'Can add id token', 11, 'add_idtoken'),
(42, 'Can change id token', 11, 'change_idtoken'),
(43, 'Can delete id token', 11, 'delete_idtoken'),
(44, 'Can view id token', 11, 'view_idtoken'),
(45, 'Can add access token', 12, 'add_accesstoken'),
(46, 'Can change access token', 12, 'change_accesstoken'),
(47, 'Can delete access token', 12, 'delete_accesstoken'),
(48, 'Can view access token', 12, 'view_accesstoken'),
(49, 'Can add refresh token', 13, 'add_refreshtoken'),
(50, 'Can change refresh token', 13, 'change_refreshtoken'),
(51, 'Can delete refresh token', 13, 'delete_refreshtoken'),
(52, 'Can view refresh token', 13, 'view_refreshtoken'),
(53, 'Can add API key', 14, 'add_apikey'),
(54, 'Can change API key', 14, 'change_apikey'),
(55, 'Can delete API key', 14, 'delete_apikey'),
(56, 'Can view API key', 14, 'view_apikey'),
(57, 'Can add email otp device', 15, 'add_emailotpdevice'),
(58, 'Can change email otp device', 15, 'change_emailotpdevice'),
(59, 'Can delete email otp device', 15, 'delete_emailotpdevice'),
(60, 'Can view email otp device', 15, 'view_emailotpdevice'),
(61, 'Can add HOTP device', 16, 'add_hotpdevice'),
(62, 'Can change HOTP device', 16, 'change_hotpdevice'),
(63, 'Can delete HOTP device', 16, 'delete_hotpdevice'),
(64, 'Can view HOTP device', 16, 'view_hotpdevice'),
(65, 'Can add phone otp device', 17, 'add_phoneotpdevice'),
(66, 'Can change phone otp device', 17, 'change_phoneotpdevice'),
(67, 'Can delete phone otp device', 17, 'delete_phoneotpdevice'),
(68, 'Can view phone otp device', 17, 'view_phoneotpdevice'),
(69, 'Can add employee', 18, 'add_employee'),
(70, 'Can change employee', 18, 'change_employee'),
(71, 'Can delete employee', 18, 'delete_employee'),
(72, 'Can view employee', 18, 'view_employee'),
(73, 'Can add employee additional information', 19, 'add_employeeadditionalinformation'),
(74, 'Can change employee additional information', 19, 'change_employeeadditionalinformation'),
(75, 'Can delete employee additional information', 19, 'delete_employeeadditionalinformation'),
(76, 'Can view employee additional information', 19, 'view_employeeadditionalinformation'),
(77, 'Can add employee custom field', 20, 'add_employeecustomfield'),
(78, 'Can change employee custom field', 20, 'change_employeecustomfield'),
(79, 'Can delete employee custom field', 20, 'delete_employeecustomfield'),
(80, 'Can view employee custom field', 20, 'view_employeecustomfield'),
(81, 'Can add unit type', 21, 'add_unittype'),
(82, 'Can change unit type', 21, 'change_unittype'),
(83, 'Can delete unit type', 21, 'delete_unittype'),
(84, 'Can view unit type', 21, 'view_unittype'),
(85, 'Can add group', 22, 'add_group'),
(86, 'Can change group', 22, 'change_group'),
(87, 'Can delete group', 22, 'delete_group'),
(88, 'Can view group', 22, 'view_group'),
(89, 'Can add office', 23, 'add_office'),
(90, 'Can change office', 23, 'change_office'),
(91, 'Can delete office', 23, 'delete_office'),
(92, 'Can view office', 23, 'view_office'),
(93, 'Can add holiday', 24, 'add_holiday'),
(94, 'Can change holiday', 24, 'change_holiday'),
(95, 'Can delete holiday', 24, 'delete_holiday'),
(96, 'Can view holiday', 24, 'view_holiday'),
(97, 'Can add title', 25, 'add_title'),
(98, 'Can change title', 25, 'change_title'),
(99, 'Can delete title', 25, 'delete_title'),
(100, 'Can view title', 25, 'view_title'),
(101, 'Can add unit', 26, 'add_unit'),
(102, 'Can change unit', 26, 'change_unit'),
(103, 'Can delete unit', 26, 'delete_unit'),
(104, 'Can view unit', 26, 'view_unit'),
(105, 'Can add unit member', 27, 'add_unitmember'),
(106, 'Can change unit member', 27, 'change_unitmember'),
(107, 'Can delete unit member', 27, 'delete_unitmember'),
(108, 'Can view unit member', 27, 'view_unitmember'),
(109, 'Can add work session', 28, 'add_worksession'),
(110, 'Can change work session', 28, 'change_worksession'),
(111, 'Can delete work session', 28, 'delete_worksession'),
(112, 'Can view work session', 28, 'view_worksession'),
(113, 'Can add home page', 29, 'add_homepage'),
(114, 'Can change home page', 29, 'change_homepage'),
(115, 'Can delete home page', 29, 'delete_homepage'),
(116, 'Can view home page', 29, 'view_homepage'),
(117, 'Can add namespace', 30, 'add_namespace'),
(118, 'Can change namespace', 30, 'change_namespace'),
(119, 'Can delete namespace', 30, 'delete_namespace'),
(120, 'Can view namespace', 30, 'view_namespace'),
(121, 'Can add namespace member', 31, 'add_namespacemember'),
(122, 'Can change namespace member', 31, 'change_namespacemember'),
(123, 'Can delete namespace member', 31, 'delete_namespacemember'),
(124, 'Can view namespace member', 31, 'view_namespacemember'),
(125, 'Can add page', 32, 'add_page'),
(126, 'Can change page', 32, 'change_page'),
(127, 'Can delete page', 32, 'delete_page'),
(128, 'Can view page', 32, 'view_page'),
(129, 'Can add section', 33, 'add_section'),
(130, 'Can change section', 33, 'change_section'),
(131, 'Can delete section', 33, 'delete_section'),
(132, 'Can view section', 33, 'view_section'),
(133, 'Can add article category', 34, 'add_articlecategory'),
(134, 'Can change article category', 34, 'change_articlecategory'),
(135, 'Can delete article category', 34, 'delete_articlecategory'),
(136, 'Can view article category', 34, 'view_articlecategory'),
(137, 'Can add article', 35, 'add_article'),
(138, 'Can change article', 35, 'change_article'),
(139, 'Can delete article', 35, 'delete_article'),
(140, 'Can view article', 35, 'view_article'),
(141, 'Can add section article', 36, 'add_sectionarticle'),
(142, 'Can change section article', 36, 'change_sectionarticle'),
(143, 'Can delete section article', 36, 'delete_sectionarticle'),
(144, 'Can view section article', 36, 'view_sectionarticle'),
(145, 'Can add site', 37, 'add_site'),
(146, 'Can change site', 37, 'change_site'),
(147, 'Can delete site', 37, 'delete_site'),
(148, 'Can view site', 37, 'view_site'),
(149, 'Can add route', 38, 'add_route'),
(150, 'Can change route', 38, 'change_route'),
(151, 'Can delete route', 38, 'delete_route'),
(152, 'Can view route', 38, 'view_route'),
(153, 'Can add menu', 39, 'add_menu'),
(154, 'Can change menu', 39, 'change_menu'),
(155, 'Can delete menu', 39, 'delete_menu'),
(156, 'Can view menu', 39, 'view_menu'),
(157, 'Can add build', 40, 'add_build'),
(158, 'Can change build', 40, 'change_build'),
(159, 'Can delete build', 40, 'delete_build'),
(160, 'Can view build', 40, 'view_build'),
(161, 'Can add bot', 41, 'add_bot'),
(162, 'Can change bot', 41, 'change_bot'),
(163, 'Can delete bot', 41, 'delete_bot'),
(164, 'Can view bot', 41, 'view_bot'),
(165, 'Can add action', 42, 'add_action'),
(166, 'Can change action', 42, 'change_action'),
(167, 'Can delete action', 42, 'delete_action'),
(168, 'Can view action', 42, 'view_action'),
(169, 'Can add conversation', 43, 'add_conversation'),
(170, 'Can change conversation', 43, 'change_conversation'),
(171, 'Can delete conversation', 43, 'delete_conversation'),
(172, 'Can view conversation', 43, 'view_conversation'),
(173, 'Can add entity', 44, 'add_entity'),
(174, 'Can change entity', 44, 'change_entity'),
(175, 'Can delete entity', 44, 'delete_entity'),
(176, 'Can view entity', 44, 'view_entity'),
(177, 'Can add intent', 45, 'add_intent'),
(178, 'Can change intent', 45, 'change_intent'),
(179, 'Can delete intent', 45, 'delete_intent'),
(180, 'Can view intent', 45, 'view_intent'),
(181, 'Can add expression', 46, 'add_expression'),
(182, 'Can change expression', 46, 'change_expression'),
(183, 'Can delete expression', 46, 'delete_expression'),
(184, 'Can view expression', 46, 'view_expression'),
(185, 'Can add nlu model', 47, 'add_nlumodel'),
(186, 'Can change nlu model', 47, 'change_nlumodel'),
(187, 'Can delete nlu model', 47, 'delete_nlumodel'),
(188, 'Can view nlu model', 47, 'view_nlumodel'),
(189, 'Can add regex', 48, 'add_regex'),
(190, 'Can change regex', 48, 'change_regex'),
(191, 'Can delete regex', 48, 'delete_regex'),
(192, 'Can view regex', 48, 'view_regex'),
(193, 'Can add response', 49, 'add_response'),
(194, 'Can change response', 49, 'change_response'),
(195, 'Can delete response', 49, 'delete_response'),
(196, 'Can view response', 49, 'view_response'),
(197, 'Can add rule', 50, 'add_rule'),
(198, 'Can change rule', 50, 'change_rule'),
(199, 'Can delete rule', 50, 'delete_rule'),
(200, 'Can view rule', 50, 'view_rule'),
(201, 'Can add rule step', 51, 'add_rulestep'),
(202, 'Can change rule step', 51, 'change_rulestep'),
(203, 'Can delete rule step', 51, 'delete_rulestep'),
(204, 'Can view rule step', 51, 'view_rulestep'),
(205, 'Can add story', 52, 'add_story'),
(206, 'Can change story', 52, 'change_story'),
(207, 'Can delete story', 52, 'delete_story'),
(208, 'Can view story', 52, 'view_story'),
(209, 'Can add story step', 53, 'add_storystep'),
(210, 'Can change story step', 53, 'change_storystep'),
(211, 'Can delete story step', 53, 'delete_storystep'),
(212, 'Can view story step', 53, 'view_storystep'),
(213, 'Can add synonym', 54, 'add_synonym'),
(214, 'Can change synonym', 54, 'change_synonym'),
(215, 'Can delete synonym', 54, 'delete_synonym'),
(216, 'Can view synonym', 54, 'view_synonym'),
(217, 'Can add synonym variant', 55, 'add_synonymvariant'),
(218, 'Can change synonym variant', 55, 'change_synonymvariant'),
(219, 'Can delete synonym variant', 55, 'delete_synonymvariant'),
(220, 'Can view synonym variant', 55, 'view_synonymvariant'),
(221, 'Can add utterance', 56, 'add_utterance'),
(222, 'Can change utterance', 56, 'change_utterance'),
(223, 'Can delete utterance', 56, 'delete_utterance'),
(224, 'Can view utterance', 56, 'view_utterance'),
(225, 'Can add utterance entity', 57, 'add_utteranceentity'),
(226, 'Can change utterance entity', 57, 'change_utteranceentity'),
(227, 'Can delete utterance entity', 57, 'delete_utteranceentity'),
(228, 'Can view utterance entity', 57, 'view_utteranceentity'),
(229, 'Can add cart', 58, 'add_cart'),
(230, 'Can change cart', 58, 'change_cart'),
(231, 'Can delete cart', 58, 'delete_cart'),
(232, 'Can view cart', 58, 'view_cart'),
(233, 'Can add customer', 59, 'add_customer'),
(234, 'Can change customer', 59, 'change_customer'),
(235, 'Can delete customer', 59, 'delete_customer'),
(236, 'Can view customer', 59, 'view_customer'),
(237, 'Can add delivery service provider', 60, 'add_deliveryserviceprovider'),
(238, 'Can change delivery service provider', 60, 'change_deliveryserviceprovider'),
(239, 'Can delete delivery service provider', 60, 'delete_deliveryserviceprovider'),
(240, 'Can view delivery service provider', 60, 'view_deliveryserviceprovider'),
(241, 'Can add district', 61, 'add_district'),
(242, 'Can change district', 61, 'change_district'),
(243, 'Can delete district', 61, 'delete_district'),
(244, 'Can view district', 61, 'view_district'),
(245, 'Can add district mapping', 62, 'add_districtmapping'),
(246, 'Can change district mapping', 62, 'change_districtmapping'),
(247, 'Can delete district mapping', 62, 'delete_districtmapping'),
(248, 'Can view district mapping', 62, 'view_districtmapping'),
(249, 'Can add order', 63, 'add_order'),
(250, 'Can change order', 63, 'change_order'),
(251, 'Can delete order', 63, 'delete_order'),
(252, 'Can view order', 63, 'view_order'),
(253, 'Can add order item', 64, 'add_orderitem'),
(254, 'Can change order item', 64, 'change_orderitem'),
(255, 'Can delete order item', 64, 'delete_orderitem'),
(256, 'Can view order item', 64, 'view_orderitem'),
(257, 'Can add product', 65, 'add_product'),
(258, 'Can change product', 65, 'change_product'),
(259, 'Can delete product', 65, 'delete_product'),
(260, 'Can view product', 65, 'view_product'),
(261, 'Can add product category', 66, 'add_productcategory'),
(262, 'Can change product category', 66, 'change_productcategory'),
(263, 'Can delete product category', 66, 'delete_productcategory'),
(264, 'Can view product category', 66, 'view_productcategory'),
(265, 'Can add product image', 67, 'add_productimage'),
(266, 'Can change product image', 67, 'change_productimage'),
(267, 'Can delete product image', 67, 'delete_productimage'),
(268, 'Can view product image', 67, 'view_productimage'),
(269, 'Can add promotion', 68, 'add_promotion'),
(270, 'Can change promotion', 68, 'change_promotion'),
(271, 'Can delete promotion', 68, 'delete_promotion'),
(272, 'Can view promotion', 68, 'view_promotion'),
(273, 'Can add promotion item', 69, 'add_promotionitem'),
(274, 'Can change promotion item', 69, 'change_promotionitem'),
(275, 'Can delete promotion item', 69, 'delete_promotionitem'),
(276, 'Can view promotion item', 69, 'view_promotionitem'),
(277, 'Can add province', 70, 'add_province'),
(278, 'Can change province', 70, 'change_province'),
(279, 'Can delete province', 70, 'delete_province'),
(280, 'Can view province', 70, 'view_province'),
(281, 'Can add province mapping', 71, 'add_provincemapping'),
(282, 'Can change province mapping', 71, 'change_provincemapping'),
(283, 'Can delete province mapping', 71, 'delete_provincemapping'),
(284, 'Can view province mapping', 71, 'view_provincemapping'),
(285, 'Can add shipping address', 72, 'add_shippingaddress'),
(286, 'Can change shipping address', 72, 'change_shippingaddress'),
(287, 'Can delete shipping address', 72, 'delete_shippingaddress'),
(288, 'Can view shipping address', 72, 'view_shippingaddress'),
(289, 'Can add ward', 73, 'add_ward'),
(290, 'Can change ward', 73, 'change_ward'),
(291, 'Can delete ward', 73, 'delete_ward'),
(292, 'Can view ward', 73, 'view_ward'),
(293, 'Can add ward mapping', 74, 'add_wardmapping'),
(294, 'Can change ward mapping', 74, 'change_wardmapping'),
(295, 'Can delete ward mapping', 74, 'delete_wardmapping'),
(296, 'Can view ward mapping', 74, 'view_wardmapping'),
(297, 'Can add cart item', 75, 'add_cartitem'),
(298, 'Can change cart item', 75, 'change_cartitem'),
(299, 'Can delete cart item', 75, 'delete_cartitem'),
(300, 'Can view cart item', 75, 'view_cartitem'),
(301, 'Can add long content', 76, 'add_longcontent'),
(302, 'Can change long content', 76, 'change_longcontent'),
(303, 'Can delete long content', 76, 'delete_longcontent'),
(304, 'Can view long content', 76, 'view_longcontent'),
(305, 'Can add short content', 77, 'add_shortcontent'),
(306, 'Can change short content', 77, 'change_shortcontent'),
(307, 'Can delete short content', 77, 'delete_shortcontent'),
(308, 'Can view short content', 77, 'view_shortcontent'),
(309, 'Can add attachment', 78, 'add_attachment'),
(310, 'Can change attachment', 78, 'change_attachment'),
(311, 'Can delete attachment', 78, 'delete_attachment'),
(312, 'Can view attachment', 78, 'view_attachment'),
(313, 'Can add long translate', 79, 'add_longtranslate'),
(314, 'Can change long translate', 79, 'change_longtranslate'),
(315, 'Can delete long translate', 79, 'delete_longtranslate'),
(316, 'Can view long translate', 79, 'view_longtranslate'),
(317, 'Can add short translate', 80, 'add_shorttranslate'),
(318, 'Can change short translate', 80, 'change_shorttranslate'),
(319, 'Can delete short translate', 80, 'delete_shorttranslate'),
(320, 'Can view short translate', 80, 'view_shorttranslate'),
(321, 'Can add notification image', 81, 'add_notificationimage'),
(322, 'Can change notification image', 81, 'change_notificationimage'),
(323, 'Can delete notification image', 81, 'delete_notificationimage'),
(324, 'Can view notification image', 81, 'view_notificationimage'),
(325, 'Can add user token', 82, 'add_usertoken'),
(326, 'Can change user token', 82, 'change_usertoken'),
(327, 'Can delete user token', 82, 'delete_usertoken'),
(328, 'Can view user token', 82, 'view_usertoken');

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `binary_database_files_file`
--

CREATE TABLE `binary_database_files_file` (
  `id` int(11) NOT NULL,
  `name` varchar(255) NOT NULL,
  `size` int(10) UNSIGNED NOT NULL CHECK (`size` >= 0),
  `content` longblob NOT NULL,
  `created_datetime` datetime(6) NOT NULL,
  `content_hash` varchar(128) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `django_content_type`
--

CREATE TABLE `django_content_type` (
  `id` int(11) NOT NULL,
  `app_label` varchar(100) NOT NULL,
  `model` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Đang đổ dữ liệu cho bảng `django_content_type`
--

INSERT INTO `django_content_type` (`id`, `app_label`, `model`) VALUES
(2, 'auth', 'group'),
(1, 'auth', 'permission'),
(5, 'binary_database_files', 'file'),
(18, 'businesses', 'employee'),
(19, 'businesses', 'employeeadditionalinformation'),
(20, 'businesses', 'employeecustomfield'),
(78, 'contents', 'attachment'),
(76, 'contents', 'longcontent'),
(79, 'contents', 'longtranslate'),
(77, 'contents', 'shortcontent'),
(80, 'contents', 'shorttranslate'),
(3, 'contenttypes', 'contenttype'),
(58, 'ecommerce', 'cart'),
(75, 'ecommerce', 'cartitem'),
(59, 'ecommerce', 'customer'),
(60, 'ecommerce', 'deliveryserviceprovider'),
(61, 'ecommerce', 'district'),
(62, 'ecommerce', 'districtmapping'),
(63, 'ecommerce', 'order'),
(64, 'ecommerce', 'orderitem'),
(65, 'ecommerce', 'product'),
(66, 'ecommerce', 'productcategory'),
(67, 'ecommerce', 'productimage'),
(68, 'ecommerce', 'promotion'),
(69, 'ecommerce', 'promotionitem'),
(70, 'ecommerce', 'province'),
(71, 'ecommerce', 'provincemapping'),
(72, 'ecommerce', 'shippingaddress'),
(73, 'ecommerce', 'ward'),
(74, 'ecommerce', 'wardmapping'),
(81, 'firebase', 'notificationimage'),
(82, 'firebase', 'usertoken'),
(22, 'hr', 'group'),
(24, 'hr', 'holiday'),
(23, 'hr', 'office'),
(25, 'hr', 'title'),
(26, 'hr', 'unit'),
(27, 'hr', 'unitmember'),
(21, 'hr', 'unittype'),
(28, 'hr', 'worksession'),
(29, 'knowledge', 'homepage'),
(30, 'knowledge', 'namespace'),
(31, 'knowledge', 'namespacemember'),
(32, 'knowledge', 'page'),
(12, 'oauth', 'accesstoken'),
(9, 'oauth', 'apikey'),
(8, 'oauth', 'application'),
(10, 'oauth', 'grant'),
(11, 'oauth', 'idtoken'),
(13, 'oauth', 'refreshtoken'),
(6, 'oauth', 'role'),
(7, 'oauth', 'user'),
(15, 'otp', 'emailotpdevice'),
(16, 'otp', 'hotpdevice'),
(17, 'otp', 'phoneotpdevice'),
(14, 'rest_framework_api_key', 'apikey'),
(4, 'sessions', 'session'),
(42, 'va', 'action'),
(41, 'va', 'bot'),
(43, 'va', 'conversation'),
(44, 'va', 'entity'),
(46, 'va', 'expression'),
(45, 'va', 'intent'),
(47, 'va', 'nlumodel'),
(48, 'va', 'regex'),
(49, 'va', 'response'),
(50, 'va', 'rule'),
(51, 'va', 'rulestep'),
(52, 'va', 'story'),
(53, 'va', 'storystep'),
(54, 'va', 'synonym'),
(55, 'va', 'synonymvariant'),
(56, 'va', 'utterance'),
(57, 'va', 'utteranceentity'),
(35, 'websites', 'article'),
(34, 'websites', 'articlecategory'),
(40, 'websites', 'build'),
(39, 'websites', 'menu'),
(38, 'websites', 'route'),
(33, 'websites', 'section'),
(36, 'websites', 'sectionarticle'),
(37, 'websites', 'site');

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `django_migrations`
--

CREATE TABLE `django_migrations` (
  `id` bigint(20) NOT NULL,
  `app` varchar(255) NOT NULL,
  `name` varchar(255) NOT NULL,
  `applied` datetime(6) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Đang đổ dữ liệu cho bảng `django_migrations`
--

INSERT INTO `django_migrations` (`id`, `app`, `name`, `applied`) VALUES
(1, 'contenttypes', '0001_initial', '2025-09-09 08:45:26.116570'),
(2, 'contenttypes', '0002_remove_content_type_name', '2025-09-09 08:45:26.193043'),
(3, 'auth', '0001_initial', '2025-09-09 08:45:26.423216'),
(4, 'auth', '0002_alter_permission_name_max_length', '2025-09-09 08:45:26.475184'),
(5, 'auth', '0003_alter_user_email_max_length', '2025-09-09 08:45:26.483138'),
(6, 'auth', '0004_alter_user_username_opts', '2025-09-09 08:45:26.493380'),
(7, 'auth', '0005_alter_user_last_login_null', '2025-09-09 08:45:26.504914'),
(8, 'auth', '0006_require_contenttypes_0002', '2025-09-09 08:45:26.513504'),
(9, 'auth', '0007_alter_validators_add_error_messages', '2025-09-09 08:45:26.520013'),
(10, 'auth', '0008_alter_user_username_max_length', '2025-09-09 08:45:26.540120'),
(11, 'auth', '0009_alter_user_last_name_max_length', '2025-09-09 08:45:26.546517'),
(12, 'auth', '0010_alter_group_name_max_length', '2025-09-09 08:45:26.572399'),
(13, 'auth', '0011_update_proxy_permissions', '2025-09-09 08:45:26.586070'),
(14, 'auth', '0012_alter_user_first_name_max_length', '2025-09-09 08:45:26.593311'),
(15, 'binary_database_files', '0001_initial', '2025-09-09 08:45:26.691855'),
(16, 'oauth', '0001_initial', '2025-09-09 08:45:27.692350'),
(17, 'businesses', '0001_initial', '2025-09-09 08:45:27.728658'),
(18, 'hr', '0001_initial', '2025-09-09 08:45:28.345089'),
(19, 'businesses', '0002_initial', '2025-09-09 08:45:28.408940'),
(20, 'businesses', '0003_initial', '2025-09-09 08:45:28.721299'),
(21, 'contents', '0001_initial', '2025-09-09 08:45:28.892463'),
(22, 'ecommerce', '0001_initial', '2025-09-09 08:45:29.097149'),
(23, 'ecommerce', '0002_initial', '2025-09-09 08:45:30.940671'),
(24, 'firebase', '0001_initial', '2025-09-09 08:45:30.960978'),
(25, 'firebase', '0002_initial', '2025-09-09 08:45:31.044188'),
(26, 'knowledge', '0001_initial', '2025-09-09 08:45:31.177067'),
(27, 'knowledge', '0002_initial', '2025-09-09 08:45:32.184185'),
(28, 'oauth2_provider', '0001_initial', '2025-09-09 08:45:32.435090'),
(29, 'oauth2_provider', '0002_auto_20190406_1805', '2025-09-09 08:45:32.474404'),
(30, 'oauth2_provider', '0003_auto_20201211_1314', '2025-09-09 08:45:32.488376'),
(31, 'oauth2_provider', '0004_auto_20200902_2022', '2025-09-09 08:45:32.703342'),
(32, 'oauth2_provider', '0005_auto_20211222_2352', '2025-09-09 08:45:32.963138'),
(33, 'oauth2_provider', '0006_alter_application_client_secret', '2025-09-09 08:45:33.037112'),
(34, 'oauth2_provider', '0007_application_post_logout_redirect_uris', '2025-09-09 08:45:33.050382'),
(35, 'otp', '0001_initial', '2025-09-09 08:45:33.503262'),
(36, 'rest_framework_api_key', '0001_initial', '2025-09-09 08:45:33.536958'),
(37, 'rest_framework_api_key', '0002_auto_20190529_2243', '2025-09-09 08:45:33.550607'),
(38, 'rest_framework_api_key', '0003_auto_20190623_1952', '2025-09-09 08:45:33.555099'),
(39, 'rest_framework_api_key', '0004_prefix_hashed_key', '2025-09-09 08:45:33.807152'),
(40, 'rest_framework_api_key', '0005_auto_20220110_1102', '2025-09-09 08:45:33.823788'),
(41, 'sessions', '0001_initial', '2025-09-09 08:45:33.859615'),
(42, 'va', '0001_initial', '2025-09-09 08:45:34.758160'),
(43, 'websites', '0001_initial', '2025-09-09 08:45:36.531289');

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `django_session`
--

CREATE TABLE `django_session` (
  `session_key` varchar(40) NOT NULL,
  `session_data` longtext NOT NULL,
  `expire_date` datetime(6) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `ecommerce_carts`
--

CREATE TABLE `ecommerce_carts` (
  `id` char(32) NOT NULL,
  `created_at` datetime(6) NOT NULL,
  `updated_at` datetime(6) NOT NULL,
  `customer_id` char(32) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `ecommerce_cart_items`
--

CREATE TABLE `ecommerce_cart_items` (
  `id` char(32) NOT NULL,
  `created_at` datetime(6) NOT NULL,
  `updated_at` datetime(6) NOT NULL,
  `quantity` double NOT NULL,
  `origin_price` double NOT NULL,
  `selected` tinyint(1) NOT NULL,
  `cart_id` char(32) NOT NULL,
  `product_id` char(32) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `ecommerce_customers`
--

CREATE TABLE `ecommerce_customers` (
  `id` char(32) NOT NULL,
  `created_at` datetime(6) NOT NULL,
  `updated_at` datetime(6) NOT NULL,
  `email` varchar(255) DEFAULT NULL,
  `first_name` varchar(50) NOT NULL,
  `last_name` varchar(150) NOT NULL,
  `phone` varchar(15) DEFAULT NULL,
  `date_of_birth` date DEFAULT NULL,
  `gender` varchar(20) DEFAULT NULL,
  `status` smallint(6) NOT NULL,
  `user_id` char(32) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Đang đổ dữ liệu cho bảng `ecommerce_customers`
--

INSERT INTO `ecommerce_customers` (`id`, `created_at`, `updated_at`, `email`, `first_name`, `last_name`, `phone`, `date_of_birth`, `gender`, `status`, `user_id`) VALUES
('5bad62eeecbc449ca43e89c0c90a6f65', '2025-09-10 01:35:20.702641', '2025-09-10 01:35:20.702641', 'anhvandn465@gmail.com   ', 'Super', 'Administrator', NULL, NULL, 'male', 1, '41df7fd8644c4eda86bdc460fcd03a93');

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `ecommerce_delivery_service_providers`
--

CREATE TABLE `ecommerce_delivery_service_providers` (
  `id` char(32) NOT NULL,
  `created_at` datetime(6) NOT NULL,
  `updated_at` datetime(6) NOT NULL,
  `name` varchar(120) NOT NULL,
  `config` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`config`)),
  `is_default` tinyint(1) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `ecommerce_districts`
--

CREATE TABLE `ecommerce_districts` (
  `id` char(32) NOT NULL,
  `created_at` datetime(6) NOT NULL,
  `updated_at` datetime(6) NOT NULL,
  `name` varchar(120) NOT NULL,
  `province_id` char(32) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `ecommerce_district_maping`
--

CREATE TABLE `ecommerce_district_maping` (
  `id` char(32) NOT NULL,
  `created_at` datetime(6) NOT NULL,
  `updated_at` datetime(6) NOT NULL,
  `data` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`data`)),
  `delivery_service_provider_id` char(32) NOT NULL,
  `district_id` char(32) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `ecommerce_orders`
--

CREATE TABLE `ecommerce_orders` (
  `id` char(32) NOT NULL,
  `created_at` datetime(6) NOT NULL,
  `updated_at` datetime(6) NOT NULL,
  `customer_name` varchar(200) NOT NULL,
  `company_name` varchar(255) NOT NULL,
  `tax_code` varchar(15) NOT NULL,
  `payment_method` smallint(6) NOT NULL,
  `payment_status` smallint(6) NOT NULL,
  `account_number` varchar(15) NOT NULL,
  `vat_rate` double NOT NULL,
  `shipping_fee` double NOT NULL,
  `shipping_status` smallint(6) NOT NULL,
  `date` date DEFAULT NULL,
  `customer_id` char(32) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `ecommerce_order_items`
--

CREATE TABLE `ecommerce_order_items` (
  `id` char(32) NOT NULL,
  `created_at` datetime(6) NOT NULL,
  `updated_at` datetime(6) NOT NULL,
  `product_name` longtext NOT NULL,
  `unit` longtext NOT NULL,
  `quantity` double NOT NULL,
  `price` double NOT NULL,
  `amount` double NOT NULL,
  `order_id` char(32) NOT NULL,
  `product_id` char(32) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `ecommerce_products`
--

CREATE TABLE `ecommerce_products` (
  `id` char(32) NOT NULL,
  `created_at` datetime(6) NOT NULL,
  `updated_at` datetime(6) NOT NULL,
  `thumbnail` varchar(255) DEFAULT NULL,
  `price` double NOT NULL,
  `in_stock` double NOT NULL,
  `weight` double NOT NULL,
  `length` double NOT NULL,
  `width` double NOT NULL,
  `height` double NOT NULL,
  `tax_rate` double NOT NULL,
  `description_id` char(32) DEFAULT NULL,
  `name_id` char(32) DEFAULT NULL,
  `unit_id` char(32) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `ecommerce_products_categories`
--

CREATE TABLE `ecommerce_products_categories` (
  `id` bigint(20) NOT NULL,
  `product_id` char(32) NOT NULL,
  `productcategory_id` char(32) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `ecommerce_product_categories`
--

CREATE TABLE `ecommerce_product_categories` (
  `id` char(32) NOT NULL,
  `created_at` datetime(6) NOT NULL,
  `updated_at` datetime(6) NOT NULL,
  `description` varchar(255) DEFAULT NULL,
  `name_id` char(32) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `ecommerce_product_images`
--

CREATE TABLE `ecommerce_product_images` (
  `id` char(32) NOT NULL,
  `created_at` datetime(6) NOT NULL,
  `updated_at` datetime(6) NOT NULL,
  `image` varchar(255) DEFAULT NULL,
  `product_id` char(32) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `ecommerce_promotions`
--

CREATE TABLE `ecommerce_promotions` (
  `id` char(32) NOT NULL,
  `created_at` datetime(6) NOT NULL,
  `updated_at` datetime(6) NOT NULL,
  `name` varchar(120) NOT NULL,
  `start` datetime(6) NOT NULL,
  `end` datetime(6) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `ecommerce_promotion_items`
--

CREATE TABLE `ecommerce_promotion_items` (
  `id` char(32) NOT NULL,
  `created_at` datetime(6) NOT NULL,
  `updated_at` datetime(6) NOT NULL,
  `quantity_limit` double NOT NULL,
  `quantity_limit_by_customer` double NOT NULL,
  `discount` double NOT NULL,
  `product_id` char(32) NOT NULL,
  `promotion_id` char(32) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `ecommerce_provinces`
--

CREATE TABLE `ecommerce_provinces` (
  `id` char(32) NOT NULL,
  `created_at` datetime(6) NOT NULL,
  `updated_at` datetime(6) NOT NULL,
  `name` varchar(120) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `ecommerce_province_maping`
--

CREATE TABLE `ecommerce_province_maping` (
  `id` char(32) NOT NULL,
  `created_at` datetime(6) NOT NULL,
  `updated_at` datetime(6) NOT NULL,
  `data` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`data`)),
  `delivery_service_provider_id` char(32) NOT NULL,
  `province_id` char(32) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `ecommerce_shipping_addresses`
--

CREATE TABLE `ecommerce_shipping_addresses` (
  `id` char(32) NOT NULL,
  `created_at` datetime(6) NOT NULL,
  `updated_at` datetime(6) NOT NULL,
  `address` varchar(255) NOT NULL,
  `is_default` tinyint(1) NOT NULL,
  `customer_id` char(32) DEFAULT NULL,
  `district_id` char(32) DEFAULT NULL,
  `province_id` char(32) DEFAULT NULL,
  `ward_id` char(32) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `ecommerce_wards`
--

CREATE TABLE `ecommerce_wards` (
  `id` char(32) NOT NULL,
  `created_at` datetime(6) NOT NULL,
  `updated_at` datetime(6) NOT NULL,
  `name` varchar(120) NOT NULL,
  `district_id` char(32) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `ecommerce_ward_maping`
--

CREATE TABLE `ecommerce_ward_maping` (
  `id` char(32) NOT NULL,
  `created_at` datetime(6) NOT NULL,
  `updated_at` datetime(6) NOT NULL,
  `data` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`data`)),
  `delivery_service_provider_id` char(32) NOT NULL,
  `ward_id` char(32) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `employees`
--

CREATE TABLE `employees` (
  `id` char(32) NOT NULL,
  `created_at` datetime(6) NOT NULL,
  `updated_at` datetime(6) NOT NULL,
  `first_name` varchar(50) NOT NULL,
  `last_name` varchar(150) NOT NULL,
  `work_mail` varchar(255) DEFAULT NULL,
  `personal_mail` varchar(255) DEFAULT NULL,
  `date_of_birth` date DEFAULT NULL,
  `phone` varchar(15) DEFAULT NULL,
  `gender` varchar(20) DEFAULT NULL,
  `avatar` varchar(255) DEFAULT NULL,
  `join_date` date NOT NULL,
  `status` smallint(6) NOT NULL,
  `office_id` char(32) DEFAULT NULL,
  `user_id` char(32) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Đang đổ dữ liệu cho bảng `employees`
--

INSERT INTO `employees` (`id`, `created_at`, `updated_at`, `first_name`, `last_name`, `work_mail`, `personal_mail`, `date_of_birth`, `phone`, `gender`, `avatar`, `join_date`, `status`, `office_id`, `user_id`) VALUES
('0988b765d7bb477b9d3a0dfa6bbf2e4f', '2025-09-10 01:35:20.650587', '2025-09-10 01:35:20.680888', 'Super', 'Administrator', 'anhvandn465@gmail.com   ', 'anhvandn465@gmail.com   ', NULL, NULL, 'male', '', '2025-09-10', 1, NULL, '41df7fd8644c4eda86bdc460fcd03a93');

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `employees_roles`
--

CREATE TABLE `employees_roles` (
  `id` bigint(20) NOT NULL,
  `employee_id` char(32) NOT NULL,
  `role_id` char(32) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Đang đổ dữ liệu cho bảng `employees_roles`
--

INSERT INTO `employees_roles` (`id`, `employee_id`, `role_id`) VALUES
(1, '0988b765d7bb477b9d3a0dfa6bbf2e4f', 'a19376808a28456d8f71d172c803eec1');

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `employee_additional_information`
--

CREATE TABLE `employee_additional_information` (
  `id` char(32) NOT NULL,
  `created_at` datetime(6) NOT NULL,
  `updated_at` datetime(6) NOT NULL,
  `value` longtext DEFAULT NULL,
  `employee_id` char(32) NOT NULL,
  `field_id` char(32) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `employee_custom_fields`
--

CREATE TABLE `employee_custom_fields` (
  `id` char(32) NOT NULL,
  `created_at` datetime(6) NOT NULL,
  `updated_at` datetime(6) NOT NULL,
  `name` varchar(80) NOT NULL,
  `data_type` varchar(20) DEFAULT NULL,
  `max_length` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `hr_groups`
--

CREATE TABLE `hr_groups` (
  `id` char(32) NOT NULL,
  `created_at` datetime(6) NOT NULL,
  `updated_at` datetime(6) NOT NULL,
  `name` varchar(50) DEFAULT NULL,
  `email` varchar(255) DEFAULT NULL,
  `manager_id` char(32) DEFAULT NULL,
  `parent_id` char(32) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `hr_offices`
--

CREATE TABLE `hr_offices` (
  `id` char(32) NOT NULL,
  `created_at` datetime(6) NOT NULL,
  `updated_at` datetime(6) NOT NULL,
  `name` varchar(50) DEFAULT NULL,
  `remain_leaves_period` int(11) NOT NULL,
  `established_date` date DEFAULT NULL,
  `email` varchar(50) DEFAULT NULL,
  `phone` varchar(15) DEFAULT NULL,
  `address` varchar(255) DEFAULT NULL,
  `group_id` char(32) DEFAULT NULL,
  `manager_id` char(32) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `hr_office_holidays`
--

CREATE TABLE `hr_office_holidays` (
  `id` char(32) NOT NULL,
  `created_at` datetime(6) NOT NULL,
  `updated_at` datetime(6) NOT NULL,
  `start_date` date DEFAULT NULL,
  `end_date` date DEFAULT NULL,
  `title` varchar(255) DEFAULT NULL,
  `descriptions` longtext DEFAULT NULL,
  `repeat` tinyint(1) NOT NULL,
  `start_year` int(11) DEFAULT NULL,
  `end_year` int(11) DEFAULT NULL,
  `count` int(11) DEFAULT NULL,
  `office_id` char(32) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `hr_organization_units`
--

CREATE TABLE `hr_organization_units` (
  `id` char(32) NOT NULL,
  `created_at` datetime(6) NOT NULL,
  `updated_at` datetime(6) NOT NULL,
  `name` varchar(255) NOT NULL,
  `email` varchar(255) DEFAULT NULL,
  `slack_channel` varchar(255) DEFAULT NULL,
  `manager_id` char(32) DEFAULT NULL,
  `parent_id` char(32) DEFAULT NULL,
  `type_id` char(32) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `hr_organization_unit_members`
--

CREATE TABLE `hr_organization_unit_members` (
  `id` char(32) NOT NULL,
  `created_at` datetime(6) NOT NULL,
  `updated_at` datetime(6) NOT NULL,
  `employee_id` char(32) NOT NULL,
  `unit_id` char(32) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `hr_organization_unit_types`
--

CREATE TABLE `hr_organization_unit_types` (
  `id` char(32) NOT NULL,
  `created_at` datetime(6) NOT NULL,
  `updated_at` datetime(6) NOT NULL,
  `name` varchar(255) DEFAULT NULL,
  `description` longtext DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `hr_titles`
--

CREATE TABLE `hr_titles` (
  `id` char(32) NOT NULL,
  `created_at` datetime(6) NOT NULL,
  `updated_at` datetime(6) NOT NULL,
  `title` varchar(80) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `hr_titles_employees`
--

CREATE TABLE `hr_titles_employees` (
  `id` bigint(20) NOT NULL,
  `title_id` char(32) NOT NULL,
  `employee_id` char(32) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `hr_work_sessions`
--

CREATE TABLE `hr_work_sessions` (
  `id` char(32) NOT NULL,
  `created_at` datetime(6) NOT NULL,
  `updated_at` datetime(6) NOT NULL,
  `start_time` time(6) NOT NULL,
  `end_time` time(6) NOT NULL,
  `work_day` int(11) NOT NULL,
  `office_id` char(32) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `knowledge_home_pages`
--

CREATE TABLE `knowledge_home_pages` (
  `id` char(32) NOT NULL,
  `created_at` datetime(6) NOT NULL,
  `updated_at` datetime(6) NOT NULL,
  `content` longtext DEFAULT NULL,
  `created_by_id` char(32) DEFAULT NULL,
  `updated_by_id` char(32) DEFAULT NULL,
  `namespace_id` char(32) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `knowledge_namespaces`
--

CREATE TABLE `knowledge_namespaces` (
  `id` char(32) NOT NULL,
  `created_at` datetime(6) NOT NULL,
  `updated_at` datetime(6) NOT NULL,
  `name` longtext DEFAULT NULL,
  `slug` varchar(255) DEFAULT NULL,
  `logo` varchar(255) DEFAULT NULL,
  `description` longtext DEFAULT NULL,
  `access` smallint(6) NOT NULL,
  `owner_id` char(32) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `knowledge_namespace_members`
--

CREATE TABLE `knowledge_namespace_members` (
  `id` char(32) NOT NULL,
  `created_at` datetime(6) NOT NULL,
  `updated_at` datetime(6) NOT NULL,
  `employee_id` char(32) NOT NULL,
  `namespace_id` char(32) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `knowledge_pages`
--

CREATE TABLE `knowledge_pages` (
  `id` char(32) NOT NULL,
  `created_at` datetime(6) NOT NULL,
  `updated_at` datetime(6) NOT NULL,
  `title` longtext NOT NULL,
  `slug` varchar(255) DEFAULT NULL,
  `content` longtext DEFAULT NULL,
  `created_by_id` char(32) DEFAULT NULL,
  `namespace_id` char(32) NOT NULL,
  `parent_id` char(32) DEFAULT NULL,
  `updated_by_id` char(32) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `long_contents`
--

CREATE TABLE `long_contents` (
  `id` char(32) NOT NULL,
  `created_at` datetime(6) NOT NULL,
  `updated_at` datetime(6) NOT NULL,
  `origin` longtext DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `long_content_attachments`
--

CREATE TABLE `long_content_attachments` (
  `id` char(32) NOT NULL,
  `created_at` datetime(6) NOT NULL,
  `updated_at` datetime(6) NOT NULL,
  `path` varchar(255) DEFAULT NULL,
  `file` varchar(255) DEFAULT NULL,
  `mine_type` varchar(255) NOT NULL,
  `original_name` varchar(255) NOT NULL,
  `length` int(11) NOT NULL,
  `long_content_id` char(32) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `long_translates`
--

CREATE TABLE `long_translates` (
  `id` char(32) NOT NULL,
  `created_at` datetime(6) NOT NULL,
  `updated_at` datetime(6) NOT NULL,
  `language` varchar(5) NOT NULL,
  `value` longtext DEFAULT NULL,
  `content_id` char(32) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `notification_images`
--

CREATE TABLE `notification_images` (
  `id` char(32) NOT NULL,
  `created_at` datetime(6) NOT NULL,
  `updated_at` datetime(6) NOT NULL,
  `image` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `oauth_accesstoken`
--

CREATE TABLE `oauth_accesstoken` (
  `id` bigint(20) NOT NULL,
  `expires` datetime(6) NOT NULL,
  `scope` longtext NOT NULL,
  `created` datetime(6) NOT NULL,
  `updated` datetime(6) NOT NULL,
  `token` longtext NOT NULL,
  `user_id` char(32) DEFAULT NULL,
  `application_id` bigint(20) DEFAULT NULL,
  `id_token_id` bigint(20) DEFAULT NULL,
  `source_refresh_token_id` bigint(20) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Đang đổ dữ liệu cho bảng `oauth_accesstoken`
--

INSERT INTO `oauth_accesstoken` (`id`, `expires`, `scope`, `created`, `updated`, `token`, `user_id`, `application_id`, `id_token_id`, `source_refresh_token_id`) VALUES
(1, '2025-09-10 02:40:31.681417', 'virtual-assistants:view ecommerce:orders:view employees:view-mine knowledge:namespaces:edit-mine websites:articles:edit websites:articles:view ecommerce:addresses:view-mine knowledge:namespaces:view-mine ecommerce:orders:edit-mine ecommerce:bills:view ecommerce:promotions:view knowledge:pages:view-mine users:edit-mine openid ecommerce:customers:edit-mine ecommerce:products:edit ecommerce:addresses:edit knowledge:pages:edit employees:view-public organization:edit employees:edit roles:edit offices:view knowledge:pages:edit-mine contents:view-mine ecommerce:promotions:edit knowledge:namespaces:edit websites:sites:edit ecommerce:bills:edit ecommerce:addresses:view roles:view ecommerce:addresses:edit-mine ecommerce:orders:edit contents:view ecommerce:products:view offices:edit organization:view users:view-mine knowledge:pages:view ecommerce:customers:edit ecommerce:customers:view-mine ecommerce:customers:view websites:sites:view contents:edit-mine virtual-assistants:edit knowledge:namespaces:view ecommerce:orders:view-mine employees:view employees:edit-mine', '2025-09-10 01:40:31.682419', '2025-09-10 01:40:31.682419', 'eyJhbGciOiJSUzI1NiIsInR5cCI6IkpXVCJ9.eyJzY29wZSI6InZpcnR1YWwtYXNzaXN0YW50czp2aWV3IGVjb21tZXJjZTpvcmRlcnM6dmlldyBlbXBsb3llZXM6dmlldy1taW5lIGtub3dsZWRnZTpuYW1lc3BhY2VzOmVkaXQtbWluZSB3ZWJzaXRlczphcnRpY2xlczplZGl0IHdlYnNpdGVzOmFydGljbGVzOnZpZXcgZWNvbW1lcmNlOmFkZHJlc3Nlczp2aWV3LW1pbmUga25vd2xlZGdlOm5hbWVzcGFjZXM6dmlldy1taW5lIGVjb21tZXJjZTpvcmRlcnM6ZWRpdC1taW5lIGVjb21tZXJjZTpiaWxsczp2aWV3IGVjb21tZXJjZTpwcm9tb3Rpb25zOnZpZXcga25vd2xlZGdlOnBhZ2VzOnZpZXctbWluZSB1c2VyczplZGl0LW1pbmUgb3BlbmlkIGVjb21tZXJjZTpjdXN0b21lcnM6ZWRpdC1taW5lIGVjb21tZXJjZTpwcm9kdWN0czplZGl0IGVjb21tZXJjZTphZGRyZXNzZXM6ZWRpdCBrbm93bGVkZ2U6cGFnZXM6ZWRpdCBlbXBsb3llZXM6dmlldy1wdWJsaWMgb3JnYW5pemF0aW9uOmVkaXQgZW1wbG95ZWVzOmVkaXQgcm9sZXM6ZWRpdCBvZmZpY2VzOnZpZXcga25vd2xlZGdlOnBhZ2VzOmVkaXQtbWluZSBjb250ZW50czp2aWV3LW1pbmUgZWNvbW1lcmNlOnByb21vdGlvbnM6ZWRpdCBrbm93bGVkZ2U6bmFtZXNwYWNlczplZGl0IHdlYnNpdGVzOnNpdGVzOmVkaXQgZWNvbW1lcmNlOmJpbGxzOmVkaXQgZWNvbW1lcmNlOmFkZHJlc3Nlczp2aWV3IHJvbGVzOnZpZXcgZWNvbW1lcmNlOmFkZHJlc3NlczplZGl0LW1pbmUgZWNvbW1lcmNlOm9yZGVyczplZGl0IGNvbnRlbnRzOnZpZXcgZWNvbW1lcmNlOnByb2R1Y3RzOnZpZXcgb2ZmaWNlczplZGl0IG9yZ2FuaXphdGlvbjp2aWV3IHVzZXJzOnZpZXctbWluZSBrbm93bGVkZ2U6cGFnZXM6dmlldyBlY29tbWVyY2U6Y3VzdG9tZXJzOmVkaXQgZWNvbW1lcmNlOmN1c3RvbWVyczp2aWV3LW1pbmUgZWNvbW1lcmNlOmN1c3RvbWVyczp2aWV3IHdlYnNpdGVzOnNpdGVzOnZpZXcgY29udGVudHM6ZWRpdC1taW5lIHZpcnR1YWwtYXNzaXN0YW50czplZGl0IGtub3dsZWRnZTpuYW1lc3BhY2VzOnZpZXcgZWNvbW1lcmNlOm9yZGVyczp2aWV3LW1pbmUgZW1wbG95ZWVzOnZpZXcgZW1wbG95ZWVzOmVkaXQtbWluZSIsImV4cCI6MTc1NzQ3MjAzMSwiaXNzdWVyIjoiQWxwaGEiLCJzdWIiOiI0MWRmN2ZkOC02NDRjLTRlZGEtODZiZC1jNDYwZmNkMDNhOTMiLCJhdWQiOiJlam5JeDJ3c1N3NzNsdkpyR0FPM0NYTzExMVNpa3BseURQSjlCZEVuIiwiaWF0IjoxNzU3NDY4NDMxfQ.FSwcKoo7YqSfOfbwIWDcqpDIderDlMcd3LEkmxW0HsOJd14TK7reJ21kqTQ3f2kD4h4HSxLh2s5A2OqgL4ly1HmQPjGNiCmXzlFe9_Sq6ls9RWJiWqEPm2j2n3qYFzQmCpI3h_yjIWrd6VozCZHiUMKqkBuOtGgd4bkw6SuqpRY5tYZxa7KaBwXBkQrlDd93HTm8Gz7Mj9eG92L6nAP5LcUW8cjOAVHSH0C2t2CsDSyADK0MQAU1Vn4HXOUWkHFdzQ19_32so7BmYBOpJLTEa0g4wmoaLePyFLJnSTPaMrk9kjBCiw4Da3PDKqZQ7PROW__I8Fuy1sJrEdY8p7Ikmh-Jmy5_k5tqBeGcpVwLzyb7Sd1R_NN6ZpLUFPUM47Bjv_OHe3q8euvUaFdlCZClADh248jb1gppOLmbXifaKatQocc_xWTaf64sctXKuCKwmLGjr012MEMHGIJIVIG41DXg6gvaLtDfHMVzN1Kprrkf_n-DoU2XbArphwa1Opftjq9CBe_7Bk3IowAbsFJQ0gmm6KmfXyxQTGiy03DH1wdUiI5ycxRdKngOJDFc_PhksZb6wGYQ3n1WwIX0tgLM6v2P8JhGUkYdZYE8Z_XeqSWRUuGmODe4vqd1kdyccks3jy510i-_maTiq39OYdy7wV6J4eO0E8UtSsjc_uPqAmg', '41df7fd8644c4eda86bdc460fcd03a93', 1, NULL, NULL),
(2, '2025-09-10 03:02:02.737807', 'ecommerce:promotions:view ecommerce:bills:view organization:edit ecommerce:addresses:view-mine openid users:edit-mine ecommerce:customers:view-mine ecommerce:orders:view websites:articles:edit contents:view employees:view ecommerce:orders:view-mine contents:view-mine knowledge:namespaces:view employees:edit-mine knowledge:pages:view-mine roles:edit organization:view employees:edit knowledge:namespaces:view-mine ecommerce:promotions:edit websites:sites:edit ecommerce:addresses:view ecommerce:addresses:edit-mine ecommerce:addresses:edit contents:edit-mine offices:edit ecommerce:orders:edit ecommerce:customers:edit-mine employees:view-public virtual-assistants:edit ecommerce:customers:view roles:view virtual-assistants:view knowledge:pages:edit knowledge:pages:edit-mine knowledge:namespaces:edit-mine ecommerce:orders:edit-mine ecommerce:products:view ecommerce:products:edit websites:sites:view employees:view-mine websites:articles:view offices:view ecommerce:customers:edit knowledge:namespaces:edit users:view-mine ecommerce:bills:edit knowledge:pages:view', '2025-09-10 02:02:02.751092', '2025-09-10 02:02:02.751092', 'eyJhbGciOiJSUzI1NiIsInR5cCI6IkpXVCJ9.eyJzY29wZSI6ImVjb21tZXJjZTpwcm9tb3Rpb25zOnZpZXcgZWNvbW1lcmNlOmJpbGxzOnZpZXcgb3JnYW5pemF0aW9uOmVkaXQgZWNvbW1lcmNlOmFkZHJlc3Nlczp2aWV3LW1pbmUgb3BlbmlkIHVzZXJzOmVkaXQtbWluZSBlY29tbWVyY2U6Y3VzdG9tZXJzOnZpZXctbWluZSBlY29tbWVyY2U6b3JkZXJzOnZpZXcgd2Vic2l0ZXM6YXJ0aWNsZXM6ZWRpdCBjb250ZW50czp2aWV3IGVtcGxveWVlczp2aWV3IGVjb21tZXJjZTpvcmRlcnM6dmlldy1taW5lIGNvbnRlbnRzOnZpZXctbWluZSBrbm93bGVkZ2U6bmFtZXNwYWNlczp2aWV3IGVtcGxveWVlczplZGl0LW1pbmUga25vd2xlZGdlOnBhZ2VzOnZpZXctbWluZSByb2xlczplZGl0IG9yZ2FuaXphdGlvbjp2aWV3IGVtcGxveWVlczplZGl0IGtub3dsZWRnZTpuYW1lc3BhY2VzOnZpZXctbWluZSBlY29tbWVyY2U6cHJvbW90aW9uczplZGl0IHdlYnNpdGVzOnNpdGVzOmVkaXQgZWNvbW1lcmNlOmFkZHJlc3Nlczp2aWV3IGVjb21tZXJjZTphZGRyZXNzZXM6ZWRpdC1taW5lIGVjb21tZXJjZTphZGRyZXNzZXM6ZWRpdCBjb250ZW50czplZGl0LW1pbmUgb2ZmaWNlczplZGl0IGVjb21tZXJjZTpvcmRlcnM6ZWRpdCBlY29tbWVyY2U6Y3VzdG9tZXJzOmVkaXQtbWluZSBlbXBsb3llZXM6dmlldy1wdWJsaWMgdmlydHVhbC1hc3Npc3RhbnRzOmVkaXQgZWNvbW1lcmNlOmN1c3RvbWVyczp2aWV3IHJvbGVzOnZpZXcgdmlydHVhbC1hc3Npc3RhbnRzOnZpZXcga25vd2xlZGdlOnBhZ2VzOmVkaXQga25vd2xlZGdlOnBhZ2VzOmVkaXQtbWluZSBrbm93bGVkZ2U6bmFtZXNwYWNlczplZGl0LW1pbmUgZWNvbW1lcmNlOm9yZGVyczplZGl0LW1pbmUgZWNvbW1lcmNlOnByb2R1Y3RzOnZpZXcgZWNvbW1lcmNlOnByb2R1Y3RzOmVkaXQgd2Vic2l0ZXM6c2l0ZXM6dmlldyBlbXBsb3llZXM6dmlldy1taW5lIHdlYnNpdGVzOmFydGljbGVzOnZpZXcgb2ZmaWNlczp2aWV3IGVjb21tZXJjZTpjdXN0b21lcnM6ZWRpdCBrbm93bGVkZ2U6bmFtZXNwYWNlczplZGl0IHVzZXJzOnZpZXctbWluZSBlY29tbWVyY2U6YmlsbHM6ZWRpdCBrbm93bGVkZ2U6cGFnZXM6dmlldyIsImV4cCI6MTc1NzQ3MzMyMSwiaXNzdWVyIjoiQWxwaGEiLCJzdWIiOiI0MWRmN2ZkOC02NDRjLTRlZGEtODZiZC1jNDYwZmNkMDNhOTMiLCJhdWQiOiJlam5JeDJ3c1N3NzNsdkpyR0FPM0NYTzExMVNpa3BseURQSjlCZEVuIiwiaWF0IjoxNzU3NDY5NzIxfQ.FucoTy_jd8YJ3R_6zKF5xiM9oSwLIQnSJTDleL0zLVlUSgwQorRznP7vcZDVZUFDQwCusBARyS3Wmfd_Qt9hsRWJ2sRVzU259DAMKX4fX3cXPqovgMpKvjL8XRWrqJ0rzmNaWGNCCNxNSgi5_psRFfd_jpLNpIGiFs2tYcxKg0_zDBBwYg_FpYJSu0EKSGSbTxHZFIPCDDr7U6GbV88VB4pN8-6BPzj8qyctuETWRV9pVrHpQ5ZQvfEBDUYHUIT0g9m5rxABh5Fos6A-bvIt2f-ECCJEyMcg7kuU6mMow780orjEwFg3r5VSWd_SN0kbYoCgJr0YOGy6Oyrmkig1bnoONsPY9BE0F9gMlZyhDPKQttAj3mm9Brmnnh5DK8dRYLQNccRfZ5iDjqCUwztj8Yt-MsgvGeokRM8W0FSeW3OqaasSROAjPY4DXjgnYL3R-ZtvZf3ZBSFdypBKSDlWGNi7cwyTQproTgdLTMrP1xLm9TkqvBvUotJmkHhRx2YRJWHwC2Vf7ptIVQW-zCzMrx_LFXBg3YxytDwKp4TIdo3yYzGsKdLSbJW44M7VG1MieUph8ezDKmTnF5NgOAjSQ17XJcCfepw7f-NItcjXY8GnR3cC001H8BtE9UQ62x-dJad_tDm9Aq63MmqOZP6aL_185chNTTrQpLa_8tSjHlo', '41df7fd8644c4eda86bdc460fcd03a93', 1, NULL, NULL);

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `oauth_apikey`
--

CREATE TABLE `oauth_apikey` (
  `id` varchar(150) NOT NULL,
  `prefix` varchar(8) NOT NULL,
  `hashed_key` varchar(150) NOT NULL,
  `created` datetime(6) NOT NULL,
  `name` varchar(50) NOT NULL,
  `revoked` tinyint(1) NOT NULL,
  `expiry_date` datetime(6) DEFAULT NULL,
  `scope` longtext NOT NULL,
  `application_id` bigint(20) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `oauth_application`
--

CREATE TABLE `oauth_application` (
  `id` bigint(20) NOT NULL,
  `client_id` varchar(100) NOT NULL,
  `redirect_uris` longtext NOT NULL,
  `post_logout_redirect_uris` longtext NOT NULL,
  `client_type` varchar(32) NOT NULL,
  `authorization_grant_type` varchar(32) NOT NULL,
  `client_secret` varchar(255) NOT NULL,
  `name` varchar(255) NOT NULL,
  `skip_authorization` tinyint(1) NOT NULL,
  `created` datetime(6) NOT NULL,
  `updated` datetime(6) NOT NULL,
  `algorithm` varchar(5) NOT NULL,
  `scope` longtext NOT NULL,
  `type` varchar(50) NOT NULL,
  `user_id` char(32) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Đang đổ dữ liệu cho bảng `oauth_application`
--

INSERT INTO `oauth_application` (`id`, `client_id`, `redirect_uris`, `post_logout_redirect_uris`, `client_type`, `authorization_grant_type`, `client_secret`, `name`, `skip_authorization`, `created`, `updated`, `algorithm`, `scope`, `type`, `user_id`) VALUES
(1, 'ejnIx2wsSw73lvJrGAO3CXO111SikplyDPJ9BdEn', '', '', 'confidential', 'password', 'pbkdf2_sha256$720000$urf4tKxYVY5D5qVEHLHDGt$j43NjrDdEIMW+6l5T0z0ixWRvMgTEVwXIAfqm5w4N00=', 'Alpha Business', 1, '2025-09-10 01:35:21.600972', '2025-09-10 01:35:21.600972', 'RS256', '__all__', 'system', '41df7fd8644c4eda86bdc460fcd03a93'),
(2, 'uFQDyHX92rtPLjymwIu0Lfwk9NBC8SpSx85JDTiR', '', '', 'confidential', 'password', 'pbkdf2_sha256$720000$B6VG0UDMIY50uqtzAvIUNO$v20Fnv7O5LlSVrfQz8yLanvcYiLX/kGP6Xya+AUcnX8=', 'Alpha Ecommerce', 1, '2025-09-10 01:35:22.350983', '2025-09-10 01:35:22.350983', 'RS256', 'ecommerce:orders:edit-mine ecommerce:addresses:edit-mine ecommerce:customers:view-mine ecommerce:addresses:view-mine ecommerce:customers:edit-mine ecommerce:orders:view-mine', 'system', '41df7fd8644c4eda86bdc460fcd03a93');

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `oauth_grant`
--

CREATE TABLE `oauth_grant` (
  `id` bigint(20) NOT NULL,
  `code` varchar(255) NOT NULL,
  `expires` datetime(6) NOT NULL,
  `redirect_uri` longtext NOT NULL,
  `scope` longtext NOT NULL,
  `created` datetime(6) NOT NULL,
  `updated` datetime(6) NOT NULL,
  `code_challenge` varchar(128) NOT NULL,
  `code_challenge_method` varchar(10) NOT NULL,
  `nonce` varchar(255) NOT NULL,
  `claims` longtext NOT NULL,
  `application_id` bigint(20) NOT NULL,
  `user_id` char(32) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `oauth_idtoken`
--

CREATE TABLE `oauth_idtoken` (
  `id` bigint(20) NOT NULL,
  `jti` char(32) NOT NULL,
  `expires` datetime(6) NOT NULL,
  `scope` longtext NOT NULL,
  `created` datetime(6) NOT NULL,
  `updated` datetime(6) NOT NULL,
  `application_id` bigint(20) NOT NULL,
  `user_id` char(32) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `oauth_refreshtoken`
--

CREATE TABLE `oauth_refreshtoken` (
  `id` bigint(20) NOT NULL,
  `token` varchar(255) NOT NULL,
  `created` datetime(6) NOT NULL,
  `updated` datetime(6) NOT NULL,
  `revoked` datetime(6) DEFAULT NULL,
  `access_token_id` bigint(20) DEFAULT NULL,
  `application_id` bigint(20) NOT NULL,
  `user_id` char(32) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Đang đổ dữ liệu cho bảng `oauth_refreshtoken`
--

INSERT INTO `oauth_refreshtoken` (`id`, `token`, `created`, `updated`, `revoked`, `access_token_id`, `application_id`, `user_id`) VALUES
(1, '3In7pxHJFtKKrH3je841Ok6kLYeHFH', '2025-09-10 01:40:31.686940', '2025-09-10 01:40:31.686940', NULL, 1, 1, '41df7fd8644c4eda86bdc460fcd03a93'),
(2, 'JBxAxLYtO8aHAq4w3RV1n0tAyrpDNV', '2025-09-10 02:02:02.769453', '2025-09-10 02:02:02.769453', NULL, 2, 1, '41df7fd8644c4eda86bdc460fcd03a93');

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `oauth_roles`
--

CREATE TABLE `oauth_roles` (
  `id` char(32) NOT NULL,
  `name` varchar(200) NOT NULL,
  `description` longtext DEFAULT NULL,
  `scope` longtext DEFAULT NULL,
  `last_modified_by` varchar(255) DEFAULT NULL,
  `created_at` datetime(6) NOT NULL,
  `updated_at` datetime(6) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Đang đổ dữ liệu cho bảng `oauth_roles`
--

INSERT INTO `oauth_roles` (`id`, `name`, `description`, `scope`, `last_modified_by`, `created_at`, `updated_at`) VALUES
('a19376808a28456d8f71d172c803eec1', 'Super Administrator', 'Unlimited resources access.', '__all__', '', '2025-09-10 01:35:19.991394', '2025-09-10 01:35:19.991394');

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `oauth_users`
--

CREATE TABLE `oauth_users` (
  `last_login` datetime(6) DEFAULT NULL,
  `is_superuser` tinyint(1) NOT NULL,
  `id` char(32) NOT NULL,
  `password` varchar(255) NOT NULL,
  `email` varchar(255) DEFAULT NULL,
  `first_name` varchar(50) NOT NULL,
  `last_name` varchar(150) NOT NULL,
  `is_staff` tinyint(1) NOT NULL,
  `active` tinyint(1) NOT NULL,
  `created_at` datetime(6) NOT NULL,
  `updated_at` datetime(6) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Đang đổ dữ liệu cho bảng `oauth_users`
--

INSERT INTO `oauth_users` (`last_login`, `is_superuser`, `id`, `password`, `email`, `first_name`, `last_name`, `is_staff`, `active`, `created_at`, `updated_at`) VALUES
(NULL, 1, '41df7fd8644c4eda86bdc460fcd03a93', 'pbkdf2_sha256$720000$django-insecure-2lnjn6kdr%d0)n@gzyhx*i+$lAnE0TEJUwjHPC5gcm2m/gJir5EsZR2vPfmKkSNFu18=', 'anhvandn465@gmail.com   ', 'Super', 'Administrator', 1, 1, '2025-09-10 01:35:20.644299', '2025-09-10 01:35:20.646578');

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `oauth_users_groups`
--

CREATE TABLE `oauth_users_groups` (
  `id` bigint(20) NOT NULL,
  `user_id` char(32) NOT NULL,
  `group_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `oauth_users_user_permissions`
--

CREATE TABLE `oauth_users_user_permissions` (
  `id` bigint(20) NOT NULL,
  `user_id` char(32) NOT NULL,
  `permission_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `otp_emailotpdevice`
--

CREATE TABLE `otp_emailotpdevice` (
  `id` bigint(20) NOT NULL,
  `name` varchar(64) NOT NULL,
  `confirmed` tinyint(1) NOT NULL,
  `token` varchar(16) DEFAULT NULL,
  `valid_until` datetime(6) NOT NULL,
  `last_generated_timestamp` datetime(6) DEFAULT NULL,
  `throttling_failure_timestamp` datetime(6) DEFAULT NULL,
  `throttling_failure_count` int(10) UNSIGNED NOT NULL CHECK (`throttling_failure_count` >= 0),
  `created_at` datetime(6) DEFAULT NULL,
  `last_used_at` datetime(6) DEFAULT NULL,
  `email` varchar(254) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `otp_emailotpdevice_users`
--

CREATE TABLE `otp_emailotpdevice_users` (
  `id` bigint(20) NOT NULL,
  `emailotpdevice_id` bigint(20) NOT NULL,
  `user_id` char(32) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `otp_hotpdevice`
--

CREATE TABLE `otp_hotpdevice` (
  `id` bigint(20) NOT NULL,
  `name` varchar(64) NOT NULL,
  `confirmed` tinyint(1) NOT NULL,
  `throttling_failure_timestamp` datetime(6) DEFAULT NULL,
  `throttling_failure_count` int(10) UNSIGNED NOT NULL CHECK (`throttling_failure_count` >= 0),
  `created_at` datetime(6) DEFAULT NULL,
  `last_used_at` datetime(6) DEFAULT NULL,
  `key` varchar(80) NOT NULL,
  `digits` smallint(5) UNSIGNED NOT NULL CHECK (`digits` >= 0),
  `tolerance` smallint(5) UNSIGNED NOT NULL CHECK (`tolerance` >= 0),
  `counter` bigint(20) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `otp_hotpdevice_users`
--

CREATE TABLE `otp_hotpdevice_users` (
  `id` bigint(20) NOT NULL,
  `hotpdevice_id` bigint(20) NOT NULL,
  `user_id` char(32) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `otp_phoneotpdevice`
--

CREATE TABLE `otp_phoneotpdevice` (
  `id` bigint(20) NOT NULL,
  `name` varchar(64) NOT NULL,
  `confirmed` tinyint(1) NOT NULL,
  `token` varchar(16) DEFAULT NULL,
  `valid_until` datetime(6) NOT NULL,
  `last_generated_timestamp` datetime(6) DEFAULT NULL,
  `throttling_failure_timestamp` datetime(6) DEFAULT NULL,
  `throttling_failure_count` int(10) UNSIGNED NOT NULL CHECK (`throttling_failure_count` >= 0),
  `created_at` datetime(6) DEFAULT NULL,
  `last_used_at` datetime(6) DEFAULT NULL,
  `phone` varchar(15) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `otp_phoneotpdevice_users`
--

CREATE TABLE `otp_phoneotpdevice_users` (
  `id` bigint(20) NOT NULL,
  `phoneotpdevice_id` bigint(20) NOT NULL,
  `user_id` char(32) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `rest_framework_api_key_apikey`
--

CREATE TABLE `rest_framework_api_key_apikey` (
  `id` varchar(150) NOT NULL,
  `created` datetime(6) NOT NULL,
  `name` varchar(50) NOT NULL,
  `revoked` tinyint(1) NOT NULL,
  `expiry_date` datetime(6) DEFAULT NULL,
  `hashed_key` varchar(150) NOT NULL,
  `prefix` varchar(8) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `short_contents`
--

CREATE TABLE `short_contents` (
  `id` char(32) NOT NULL,
  `created_at` datetime(6) NOT NULL,
  `updated_at` datetime(6) NOT NULL,
  `origin` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `short_translates`
--

CREATE TABLE `short_translates` (
  `id` char(32) NOT NULL,
  `created_at` datetime(6) NOT NULL,
  `updated_at` datetime(6) NOT NULL,
  `language` varchar(5) NOT NULL,
  `value` varchar(255) DEFAULT NULL,
  `content_id` char(32) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `user_tokens`
--

CREATE TABLE `user_tokens` (
  `id` char(32) NOT NULL,
  `created_at` datetime(6) NOT NULL,
  `updated_at` datetime(6) NOT NULL,
  `token` varchar(255) NOT NULL,
  `user_id` char(32) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `va_actions`
--

CREATE TABLE `va_actions` (
  `id` char(32) NOT NULL,
  `created_at` datetime(6) NOT NULL,
  `updated_at` datetime(6) NOT NULL,
  `name` varchar(255) NOT NULL,
  `bot_id` char(32) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `va_bots`
--

CREATE TABLE `va_bots` (
  `id` char(32) NOT NULL,
  `created_at` datetime(6) NOT NULL,
  `updated_at` datetime(6) NOT NULL,
  `name` varchar(255) NOT NULL,
  `config` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`config`)),
  `output_folder` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `va_conversations`
--

CREATE TABLE `va_conversations` (
  `id` char(32) NOT NULL,
  `created_at` datetime(6) NOT NULL,
  `updated_at` datetime(6) NOT NULL,
  `conversation` longtext DEFAULT NULL,
  `story` longtext DEFAULT NULL,
  `bot_id` char(32) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `va_entities`
--

CREATE TABLE `va_entities` (
  `id` char(32) NOT NULL,
  `created_at` datetime(6) NOT NULL,
  `updated_at` datetime(6) NOT NULL,
  `name` varchar(255) NOT NULL,
  `slot_data_type` varchar(255) DEFAULT NULL,
  `bot_id` char(32) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `va_expressions`
--

CREATE TABLE `va_expressions` (
  `id` char(32) NOT NULL,
  `created_at` datetime(6) NOT NULL,
  `updated_at` datetime(6) NOT NULL,
  `text` varchar(255) NOT NULL,
  `intent_id` char(32) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `va_intents`
--

CREATE TABLE `va_intents` (
  `id` char(32) NOT NULL,
  `created_at` datetime(6) NOT NULL,
  `updated_at` datetime(6) NOT NULL,
  `name` varchar(255) NOT NULL,
  `bot_id` char(32) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `va_intents_utterance_entities`
--

CREATE TABLE `va_intents_utterance_entities` (
  `id` char(32) NOT NULL,
  `created_at` datetime(6) NOT NULL,
  `updated_at` datetime(6) NOT NULL,
  `text` varchar(255) DEFAULT NULL,
  `start` int(11) NOT NULL,
  `end` int(11) NOT NULL,
  `style` varchar(256) DEFAULT NULL,
  `entity_id` char(32) NOT NULL,
  `utterance_id` char(32) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `va_regexs`
--

CREATE TABLE `va_regexs` (
  `id` char(32) NOT NULL,
  `created_at` datetime(6) NOT NULL,
  `updated_at` datetime(6) NOT NULL,
  `name` varchar(255) DEFAULT NULL,
  `pattern` varchar(255) DEFAULT NULL,
  `bot_id` char(32) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `va_responses`
--

CREATE TABLE `va_responses` (
  `id` char(32) NOT NULL,
  `created_at` datetime(6) NOT NULL,
  `updated_at` datetime(6) NOT NULL,
  `name` varchar(255) NOT NULL,
  `text` varchar(255) DEFAULT NULL,
  `image` varchar(255) DEFAULT NULL,
  `custom` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`custom`)),
  `bot_id` char(32) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `va_rules`
--

CREATE TABLE `va_rules` (
  `id` char(32) NOT NULL,
  `created_at` datetime(6) NOT NULL,
  `updated_at` datetime(6) NOT NULL,
  `name` varchar(255) NOT NULL,
  `conversation_start` tinyint(1) NOT NULL,
  `wait_for_user_input` tinyint(1) NOT NULL,
  `bot_id` char(32) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `va_rule_steps`
--

CREATE TABLE `va_rule_steps` (
  `id` char(32) NOT NULL,
  `created_at` datetime(6) NOT NULL,
  `updated_at` datetime(6) NOT NULL,
  `order` int(11) DEFAULT NULL,
  `type` varchar(80) NOT NULL,
  `payload` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`payload`)),
  `rule_id` char(32) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `va_stories`
--

CREATE TABLE `va_stories` (
  `id` char(32) NOT NULL,
  `created_at` datetime(6) NOT NULL,
  `updated_at` datetime(6) NOT NULL,
  `name` varchar(255) NOT NULL,
  `bot_id` char(32) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `va_story_steps`
--

CREATE TABLE `va_story_steps` (
  `id` char(32) NOT NULL,
  `created_at` datetime(6) NOT NULL,
  `updated_at` datetime(6) NOT NULL,
  `order` int(11) DEFAULT NULL,
  `type` varchar(80) NOT NULL,
  `payload` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`payload`)),
  `story_id` char(32) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `va_synonyms`
--

CREATE TABLE `va_synonyms` (
  `id` char(32) NOT NULL,
  `created_at` datetime(6) NOT NULL,
  `updated_at` datetime(6) NOT NULL,
  `reference` varchar(255) NOT NULL,
  `bot_id` char(32) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `va_synonym_variants`
--

CREATE TABLE `va_synonym_variants` (
  `id` char(32) NOT NULL,
  `created_at` datetime(6) NOT NULL,
  `updated_at` datetime(6) NOT NULL,
  `value` varchar(255) NOT NULL,
  `synonym_id` char(32) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `va_utterances`
--

CREATE TABLE `va_utterances` (
  `id` char(32) NOT NULL,
  `created_at` datetime(6) NOT NULL,
  `updated_at` datetime(6) NOT NULL,
  `text` varchar(255) NOT NULL,
  `bot_id` char(32) NOT NULL,
  `intent_id` char(32) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `va__nlu_models`
--

CREATE TABLE `va__nlu_models` (
  `id` char(32) NOT NULL,
  `created_at` datetime(6) NOT NULL,
  `updated_at` datetime(6) NOT NULL,
  `name` varchar(255) NOT NULL,
  `hash` varchar(64) DEFAULT NULL,
  `file` varchar(100) NOT NULL,
  `bot_id` char(32) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `websites_articles`
--

CREATE TABLE `websites_articles` (
  `id` char(32) NOT NULL,
  `created_at` datetime(6) NOT NULL,
  `updated_at` datetime(6) NOT NULL,
  `slug` varchar(250) NOT NULL,
  `keywords` varchar(250) NOT NULL,
  `thumbnail` varchar(255) DEFAULT NULL,
  `status` smallint(6) NOT NULL,
  `content_id` char(32) DEFAULT NULL,
  `description_id` char(32) DEFAULT NULL,
  `title_id` char(32) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `websites_articles_categories`
--

CREATE TABLE `websites_articles_categories` (
  `id` bigint(20) NOT NULL,
  `article_id` char(32) NOT NULL,
  `articlecategory_id` char(32) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `websites_articles_sites`
--

CREATE TABLE `websites_articles_sites` (
  `id` bigint(20) NOT NULL,
  `article_id` char(32) NOT NULL,
  `site_id` char(32) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `websites_article_categories`
--

CREATE TABLE `websites_article_categories` (
  `id` char(32) NOT NULL,
  `created_at` datetime(6) NOT NULL,
  `updated_at` datetime(6) NOT NULL,
  `description` longtext DEFAULT NULL,
  `slug` varchar(255) DEFAULT NULL,
  `name_id` char(32) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `websites_builds`
--

CREATE TABLE `websites_builds` (
  `id` char(32) NOT NULL,
  `created_at` datetime(6) NOT NULL,
  `updated_at` datetime(6) NOT NULL,
  `archive` varchar(255) DEFAULT NULL,
  `status` smallint(6) NOT NULL,
  `info` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`info`)),
  `config` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`config`)),
  `site_id` char(32) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `websites_menu`
--

CREATE TABLE `websites_menu` (
  `id` char(32) NOT NULL,
  `created_at` datetime(6) NOT NULL,
  `updated_at` datetime(6) NOT NULL,
  `url` varchar(255) DEFAULT NULL,
  `order` int(11) NOT NULL,
  `parent_id` char(32) DEFAULT NULL,
  `title_id` char(32) DEFAULT NULL,
  `site_id` char(32) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `websites_routes`
--

CREATE TABLE `websites_routes` (
  `id` char(32) NOT NULL,
  `created_at` datetime(6) NOT NULL,
  `updated_at` datetime(6) NOT NULL,
  `path` varchar(255) NOT NULL,
  `keywords` varchar(250) NOT NULL,
  `status` smallint(6) NOT NULL,
  `content_id` char(32) DEFAULT NULL,
  `description_id` char(32) DEFAULT NULL,
  `title_id` char(32) DEFAULT NULL,
  `site_id` char(32) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `websites_sections`
--

CREATE TABLE `websites_sections` (
  `id` char(32) NOT NULL,
  `created_at` datetime(6) NOT NULL,
  `updated_at` datetime(6) NOT NULL,
  `name` varchar(250) NOT NULL,
  `description` varchar(250) DEFAULT NULL,
  `site_id` char(32) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `websites_section_acticles`
--

CREATE TABLE `websites_section_acticles` (
  `id` char(32) NOT NULL,
  `created_at` datetime(6) NOT NULL,
  `updated_at` datetime(6) NOT NULL,
  `order` int(11) DEFAULT NULL,
  `article_id` char(32) NOT NULL,
  `section_id` char(32) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `websites_site`
--

CREATE TABLE `websites_site` (
  `id` char(32) NOT NULL,
  `created_at` datetime(6) NOT NULL,
  `updated_at` datetime(6) NOT NULL,
  `domain_name` varchar(255) NOT NULL,
  `keywords` varchar(255) DEFAULT NULL,
  `icon` varchar(255) DEFAULT NULL,
  `template` varchar(255) DEFAULT NULL,
  `template_settings` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`template_settings`)),
  `status` smallint(6) NOT NULL,
  `description_id` char(32) DEFAULT NULL,
  `title_id` char(32) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Chỉ mục cho các bảng đã đổ
--

--
-- Chỉ mục cho bảng `auth_group`
--
ALTER TABLE `auth_group`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `name` (`name`);

--
-- Chỉ mục cho bảng `auth_group_permissions`
--
ALTER TABLE `auth_group_permissions`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `auth_group_permissions_group_id_permission_id_0cd325b0_uniq` (`group_id`,`permission_id`),
  ADD KEY `auth_group_permissio_permission_id_84c5c92e_fk_auth_perm` (`permission_id`);

--
-- Chỉ mục cho bảng `auth_permission`
--
ALTER TABLE `auth_permission`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `auth_permission_content_type_id_codename_01ab375a_uniq` (`content_type_id`,`codename`);

--
-- Chỉ mục cho bảng `binary_database_files_file`
--
ALTER TABLE `binary_database_files_file`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `name` (`name`),
  ADD KEY `binary_database_files_file_size_90491c7e` (`size`),
  ADD KEY `binary_database_files_file_created_datetime_8651652d` (`created_datetime`),
  ADD KEY `binary_database_files_file_content_hash_23a3cc8e` (`content_hash`);

--
-- Chỉ mục cho bảng `django_content_type`
--
ALTER TABLE `django_content_type`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `django_content_type_app_label_model_76bd3d3b_uniq` (`app_label`,`model`);

--
-- Chỉ mục cho bảng `django_migrations`
--
ALTER TABLE `django_migrations`
  ADD PRIMARY KEY (`id`);

--
-- Chỉ mục cho bảng `django_session`
--
ALTER TABLE `django_session`
  ADD PRIMARY KEY (`session_key`),
  ADD KEY `django_session_expire_date_a5c62663` (`expire_date`);

--
-- Chỉ mục cho bảng `ecommerce_carts`
--
ALTER TABLE `ecommerce_carts`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `customer_id` (`customer_id`);

--
-- Chỉ mục cho bảng `ecommerce_cart_items`
--
ALTER TABLE `ecommerce_cart_items`
  ADD PRIMARY KEY (`id`),
  ADD KEY `ecommerce_cart_items_cart_id_4d014ad6_fk_ecommerce_carts_id` (`cart_id`),
  ADD KEY `ecommerce_cart_items_product_id_31a0a493_fk_ecommerce` (`product_id`);

--
-- Chỉ mục cho bảng `ecommerce_customers`
--
ALTER TABLE `ecommerce_customers`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `email` (`email`),
  ADD KEY `ecommerce_customers_user_id_810897ec_fk_oauth_users_id` (`user_id`);

--
-- Chỉ mục cho bảng `ecommerce_delivery_service_providers`
--
ALTER TABLE `ecommerce_delivery_service_providers`
  ADD PRIMARY KEY (`id`);

--
-- Chỉ mục cho bảng `ecommerce_districts`
--
ALTER TABLE `ecommerce_districts`
  ADD PRIMARY KEY (`id`),
  ADD KEY `ecommerce_districts_province_id_b3acfc18_fk_ecommerce` (`province_id`);

--
-- Chỉ mục cho bảng `ecommerce_district_maping`
--
ALTER TABLE `ecommerce_district_maping`
  ADD PRIMARY KEY (`id`),
  ADD KEY `ecommerce_district_m_delivery_service_pro_0ea74c97_fk_ecommerce` (`delivery_service_provider_id`),
  ADD KEY `ecommerce_district_m_district_id_e6c37bda_fk_ecommerce` (`district_id`);

--
-- Chỉ mục cho bảng `ecommerce_orders`
--
ALTER TABLE `ecommerce_orders`
  ADD PRIMARY KEY (`id`),
  ADD KEY `ecommerce_orders_customer_id_f57c4f12_fk_ecommerce_customers_id` (`customer_id`);

--
-- Chỉ mục cho bảng `ecommerce_order_items`
--
ALTER TABLE `ecommerce_order_items`
  ADD PRIMARY KEY (`id`),
  ADD KEY `ecommerce_order_items_order_id_0f37d138_fk_ecommerce_orders_id` (`order_id`),
  ADD KEY `ecommerce_order_item_product_id_257e21fe_fk_ecommerce` (`product_id`);

--
-- Chỉ mục cho bảng `ecommerce_products`
--
ALTER TABLE `ecommerce_products`
  ADD PRIMARY KEY (`id`),
  ADD KEY `ecommerce_products_description_id_1938f5d2_fk_long_contents_id` (`description_id`),
  ADD KEY `ecommerce_products_name_id_4bf061f1_fk_short_contents_id` (`name_id`),
  ADD KEY `ecommerce_products_unit_id_3d99c4cd_fk_short_contents_id` (`unit_id`);

--
-- Chỉ mục cho bảng `ecommerce_products_categories`
--
ALTER TABLE `ecommerce_products_categories`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `ecommerce_products_categ_product_id_productcatego_b57bf5a2_uniq` (`product_id`,`productcategory_id`),
  ADD KEY `ecommerce_products_c_productcategory_id_d921cf69_fk_ecommerce` (`productcategory_id`);

--
-- Chỉ mục cho bảng `ecommerce_product_categories`
--
ALTER TABLE `ecommerce_product_categories`
  ADD PRIMARY KEY (`id`),
  ADD KEY `ecommerce_product_ca_name_id_7a191310_fk_short_con` (`name_id`);

--
-- Chỉ mục cho bảng `ecommerce_product_images`
--
ALTER TABLE `ecommerce_product_images`
  ADD PRIMARY KEY (`id`),
  ADD KEY `ecommerce_product_im_product_id_0a9d42c4_fk_ecommerce` (`product_id`);

--
-- Chỉ mục cho bảng `ecommerce_promotions`
--
ALTER TABLE `ecommerce_promotions`
  ADD PRIMARY KEY (`id`);

--
-- Chỉ mục cho bảng `ecommerce_promotion_items`
--
ALTER TABLE `ecommerce_promotion_items`
  ADD PRIMARY KEY (`id`),
  ADD KEY `ecommerce_promotion__product_id_27d103aa_fk_ecommerce` (`product_id`),
  ADD KEY `ecommerce_promotion__promotion_id_82d56851_fk_ecommerce` (`promotion_id`);

--
-- Chỉ mục cho bảng `ecommerce_provinces`
--
ALTER TABLE `ecommerce_provinces`
  ADD PRIMARY KEY (`id`);

--
-- Chỉ mục cho bảng `ecommerce_province_maping`
--
ALTER TABLE `ecommerce_province_maping`
  ADD PRIMARY KEY (`id`),
  ADD KEY `ecommerce_province_m_delivery_service_pro_75be31ac_fk_ecommerce` (`delivery_service_provider_id`),
  ADD KEY `ecommerce_province_m_province_id_1f81bcf5_fk_ecommerce` (`province_id`);

--
-- Chỉ mục cho bảng `ecommerce_shipping_addresses`
--
ALTER TABLE `ecommerce_shipping_addresses`
  ADD PRIMARY KEY (`id`),
  ADD KEY `ecommerce_shipping_a_customer_id_60681ac4_fk_ecommerce` (`customer_id`),
  ADD KEY `ecommerce_shipping_a_district_id_4ee677a8_fk_ecommerce` (`district_id`),
  ADD KEY `ecommerce_shipping_a_province_id_28c12fef_fk_ecommerce` (`province_id`),
  ADD KEY `ecommerce_shipping_a_ward_id_34069cb5_fk_ecommerce` (`ward_id`);

--
-- Chỉ mục cho bảng `ecommerce_wards`
--
ALTER TABLE `ecommerce_wards`
  ADD PRIMARY KEY (`id`),
  ADD KEY `ecommerce_wards_district_id_68ebc277_fk_ecommerce_districts_id` (`district_id`);

--
-- Chỉ mục cho bảng `ecommerce_ward_maping`
--
ALTER TABLE `ecommerce_ward_maping`
  ADD PRIMARY KEY (`id`),
  ADD KEY `ecommerce_ward_mapin_delivery_service_pro_cc67ee1a_fk_ecommerce` (`delivery_service_provider_id`),
  ADD KEY `ecommerce_ward_maping_ward_id_f74011fa_fk_ecommerce_wards_id` (`ward_id`);

--
-- Chỉ mục cho bảng `employees`
--
ALTER TABLE `employees`
  ADD PRIMARY KEY (`id`),
  ADD KEY `employees_office_id_cdda93f3_fk_hr_offices_id` (`office_id`),
  ADD KEY `employees_user_id_c7f7a3f4_fk_oauth_users_id` (`user_id`);

--
-- Chỉ mục cho bảng `employees_roles`
--
ALTER TABLE `employees_roles`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `employees_roles_employee_id_role_id_d15ac0bf_uniq` (`employee_id`,`role_id`),
  ADD KEY `employees_roles_role_id_910a2f79_fk_oauth_roles_id` (`role_id`);

--
-- Chỉ mục cho bảng `employee_additional_information`
--
ALTER TABLE `employee_additional_information`
  ADD PRIMARY KEY (`id`),
  ADD KEY `employee_additional__employee_id_94c049e1_fk_employees` (`employee_id`),
  ADD KEY `employee_additional__field_id_75c21745_fk_employee_` (`field_id`);

--
-- Chỉ mục cho bảng `employee_custom_fields`
--
ALTER TABLE `employee_custom_fields`
  ADD PRIMARY KEY (`id`);

--
-- Chỉ mục cho bảng `hr_groups`
--
ALTER TABLE `hr_groups`
  ADD PRIMARY KEY (`id`),
  ADD KEY `hr_groups_manager_id_60205dd1_fk_employees_id` (`manager_id`),
  ADD KEY `hr_groups_parent_id_8e1f2f13_fk_hr_groups_id` (`parent_id`);

--
-- Chỉ mục cho bảng `hr_offices`
--
ALTER TABLE `hr_offices`
  ADD PRIMARY KEY (`id`),
  ADD KEY `hr_offices_group_id_66837675_fk_hr_groups_id` (`group_id`),
  ADD KEY `hr_offices_manager_id_9007a751_fk_employees_id` (`manager_id`);

--
-- Chỉ mục cho bảng `hr_office_holidays`
--
ALTER TABLE `hr_office_holidays`
  ADD PRIMARY KEY (`id`),
  ADD KEY `hr_office_holidays_office_id_96bf3f23_fk_hr_offices_id` (`office_id`);

--
-- Chỉ mục cho bảng `hr_organization_units`
--
ALTER TABLE `hr_organization_units`
  ADD PRIMARY KEY (`id`),
  ADD KEY `hr_organization_unit_type_id_8e445b71_fk_hr_organi` (`type_id`),
  ADD KEY `hr_organization_units_manager_id_8f7151ac_fk_employees_id` (`manager_id`),
  ADD KEY `hr_organization_unit_parent_id_db0af294_fk_hr_organi` (`parent_id`);

--
-- Chỉ mục cho bảng `hr_organization_unit_members`
--
ALTER TABLE `hr_organization_unit_members`
  ADD PRIMARY KEY (`id`),
  ADD KEY `hr_organization_unit_employee_id_ac56717c_fk_employees` (`employee_id`),
  ADD KEY `hr_organization_unit_unit_id_ad0e1217_fk_hr_organi` (`unit_id`);

--
-- Chỉ mục cho bảng `hr_organization_unit_types`
--
ALTER TABLE `hr_organization_unit_types`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `name` (`name`);

--
-- Chỉ mục cho bảng `hr_titles`
--
ALTER TABLE `hr_titles`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `title` (`title`);

--
-- Chỉ mục cho bảng `hr_titles_employees`
--
ALTER TABLE `hr_titles_employees`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `hr_titles_employees_title_id_employee_id_3ff1f436_uniq` (`title_id`,`employee_id`),
  ADD KEY `hr_titles_employees_employee_id_65cd1ca1_fk_employees_id` (`employee_id`);

--
-- Chỉ mục cho bảng `hr_work_sessions`
--
ALTER TABLE `hr_work_sessions`
  ADD PRIMARY KEY (`id`),
  ADD KEY `hr_work_sessions_office_id_4b45151f_fk_hr_offices_id` (`office_id`);

--
-- Chỉ mục cho bảng `knowledge_home_pages`
--
ALTER TABLE `knowledge_home_pages`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `namespace_id` (`namespace_id`),
  ADD KEY `knowledge_home_pages_created_by_id_39c498f1_fk_oauth_users_id` (`created_by_id`),
  ADD KEY `knowledge_home_pages_updated_by_id_55e10350_fk_oauth_users_id` (`updated_by_id`);

--
-- Chỉ mục cho bảng `knowledge_namespaces`
--
ALTER TABLE `knowledge_namespaces`
  ADD PRIMARY KEY (`id`),
  ADD KEY `knowledge_namespaces_slug_3d42460b` (`slug`),
  ADD KEY `knowledge_namespaces_owner_id_e5bd9b01_fk_oauth_users_id` (`owner_id`),
  ADD KEY `knowledge_n_slug_4724d8_idx` (`slug`);

--
-- Chỉ mục cho bảng `knowledge_namespace_members`
--
ALTER TABLE `knowledge_namespace_members`
  ADD PRIMARY KEY (`id`),
  ADD KEY `knowledge_namespace_members_employee_id_dc6986f9_fk_employees_id` (`employee_id`),
  ADD KEY `knowledge_namespace__namespace_id_02c27acb_fk_knowledge` (`namespace_id`);

--
-- Chỉ mục cho bảng `knowledge_pages`
--
ALTER TABLE `knowledge_pages`
  ADD PRIMARY KEY (`id`),
  ADD KEY `knowledge_pages_slug_bf766175` (`slug`),
  ADD KEY `knowledge_pages_created_by_id_db34165a_fk_oauth_users_id` (`created_by_id`),
  ADD KEY `knowledge_pages_namespace_id_09e3736e_fk_knowledge_namespaces_id` (`namespace_id`),
  ADD KEY `knowledge_pages_parent_id_00219e54_fk_knowledge_pages_id` (`parent_id`),
  ADD KEY `knowledge_pages_updated_by_id_46e3c689_fk_oauth_users_id` (`updated_by_id`),
  ADD KEY `knowledge_p_slug_6112f2_idx` (`slug`);

--
-- Chỉ mục cho bảng `long_contents`
--
ALTER TABLE `long_contents`
  ADD PRIMARY KEY (`id`);

--
-- Chỉ mục cho bảng `long_content_attachments`
--
ALTER TABLE `long_content_attachments`
  ADD PRIMARY KEY (`id`),
  ADD KEY `long_content_attachm_long_content_id_a079cfce_fk_long_cont` (`long_content_id`);

--
-- Chỉ mục cho bảng `long_translates`
--
ALTER TABLE `long_translates`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `long_translates_content_id_language_ec889b4e_uniq` (`content_id`,`language`);

--
-- Chỉ mục cho bảng `notification_images`
--
ALTER TABLE `notification_images`
  ADD PRIMARY KEY (`id`);

--
-- Chỉ mục cho bảng `oauth_accesstoken`
--
ALTER TABLE `oauth_accesstoken`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `id_token_id` (`id_token_id`),
  ADD UNIQUE KEY `source_refresh_token_id` (`source_refresh_token_id`),
  ADD KEY `oauth_accesstoken_user_id_72f89729_fk_oauth_users_id` (`user_id`),
  ADD KEY `oauth_accesstoken_application_id_4d794332_fk_oauth_app` (`application_id`);

--
-- Chỉ mục cho bảng `oauth_apikey`
--
ALTER TABLE `oauth_apikey`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `prefix` (`prefix`),
  ADD KEY `oauth_apikey_application_id_e433e579_fk_oauth_application_id` (`application_id`),
  ADD KEY `oauth_apikey_created_f3631a02` (`created`);

--
-- Chỉ mục cho bảng `oauth_application`
--
ALTER TABLE `oauth_application`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `client_id` (`client_id`),
  ADD KEY `oauth_application_user_id_19d470a2_fk_oauth_users_id` (`user_id`),
  ADD KEY `oauth_application_client_secret_7c05defc` (`client_secret`);

--
-- Chỉ mục cho bảng `oauth_grant`
--
ALTER TABLE `oauth_grant`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `code` (`code`),
  ADD KEY `oauth_grant_application_id_6a8fba0d_fk_oauth_application_id` (`application_id`),
  ADD KEY `oauth_grant_user_id_fbb7fce0_fk_oauth_users_id` (`user_id`);

--
-- Chỉ mục cho bảng `oauth_idtoken`
--
ALTER TABLE `oauth_idtoken`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `jti` (`jti`),
  ADD KEY `oauth_idtoken_application_id_4cd1293e_fk_oauth_application_id` (`application_id`),
  ADD KEY `oauth_idtoken_user_id_91040250_fk_oauth_users_id` (`user_id`);

--
-- Chỉ mục cho bảng `oauth_refreshtoken`
--
ALTER TABLE `oauth_refreshtoken`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `access_token_id` (`access_token_id`),
  ADD UNIQUE KEY `oauth_refreshtoken_token_revoked_8be6e154_uniq` (`token`,`revoked`),
  ADD KEY `oauth_refreshtoken_application_id_65d24bc0_fk_oauth_app` (`application_id`),
  ADD KEY `oauth_refreshtoken_user_id_9c01dc5b_fk_oauth_users_id` (`user_id`);

--
-- Chỉ mục cho bảng `oauth_roles`
--
ALTER TABLE `oauth_roles`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `name` (`name`);

--
-- Chỉ mục cho bảng `oauth_users`
--
ALTER TABLE `oauth_users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `email` (`email`);

--
-- Chỉ mục cho bảng `oauth_users_groups`
--
ALTER TABLE `oauth_users_groups`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `oauth_users_groups_user_id_group_id_1cc3649d_uniq` (`user_id`,`group_id`),
  ADD KEY `oauth_users_groups_group_id_234502cc_fk_auth_group_id` (`group_id`);

--
-- Chỉ mục cho bảng `oauth_users_user_permissions`
--
ALTER TABLE `oauth_users_user_permissions`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `oauth_users_user_permissions_user_id_permission_id_95ed12ab_uniq` (`user_id`,`permission_id`),
  ADD KEY `oauth_users_user_per_permission_id_74d25bb2_fk_auth_perm` (`permission_id`);

--
-- Chỉ mục cho bảng `otp_emailotpdevice`
--
ALTER TABLE `otp_emailotpdevice`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `email` (`email`);

--
-- Chỉ mục cho bảng `otp_emailotpdevice_users`
--
ALTER TABLE `otp_emailotpdevice_users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `otp_emailotpdevice_users_emailotpdevice_id_user_id_69396e6d_uniq` (`emailotpdevice_id`,`user_id`),
  ADD KEY `otp_emailotpdevice_users_user_id_c63653a3_fk_oauth_users_id` (`user_id`);

--
-- Chỉ mục cho bảng `otp_hotpdevice`
--
ALTER TABLE `otp_hotpdevice`
  ADD PRIMARY KEY (`id`);

--
-- Chỉ mục cho bảng `otp_hotpdevice_users`
--
ALTER TABLE `otp_hotpdevice_users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `otp_hotpdevice_users_hotpdevice_id_user_id_6bee2f85_uniq` (`hotpdevice_id`,`user_id`),
  ADD KEY `otp_hotpdevice_users_user_id_b443f759_fk_oauth_users_id` (`user_id`);

--
-- Chỉ mục cho bảng `otp_phoneotpdevice`
--
ALTER TABLE `otp_phoneotpdevice`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `phone` (`phone`);

--
-- Chỉ mục cho bảng `otp_phoneotpdevice_users`
--
ALTER TABLE `otp_phoneotpdevice_users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `otp_phoneotpdevice_users_phoneotpdevice_id_user_id_027a3565_uniq` (`phoneotpdevice_id`,`user_id`),
  ADD KEY `otp_phoneotpdevice_users_user_id_611d9b92_fk_oauth_users_id` (`user_id`);

--
-- Chỉ mục cho bảng `rest_framework_api_key_apikey`
--
ALTER TABLE `rest_framework_api_key_apikey`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `prefix` (`prefix`),
  ADD KEY `rest_framework_api_key_apikey_created_c61872d9` (`created`);

--
-- Chỉ mục cho bảng `short_contents`
--
ALTER TABLE `short_contents`
  ADD PRIMARY KEY (`id`);

--
-- Chỉ mục cho bảng `short_translates`
--
ALTER TABLE `short_translates`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `short_translates_content_id_language_9c62fccb_uniq` (`content_id`,`language`);

--
-- Chỉ mục cho bảng `user_tokens`
--
ALTER TABLE `user_tokens`
  ADD PRIMARY KEY (`id`),
  ADD KEY `user_tokens_user_id_31273822_fk_oauth_users_id` (`user_id`);

--
-- Chỉ mục cho bảng `va_actions`
--
ALTER TABLE `va_actions`
  ADD PRIMARY KEY (`id`),
  ADD KEY `va_actions_bot_id_f1db4cdc_fk_va_bots_id` (`bot_id`);

--
-- Chỉ mục cho bảng `va_bots`
--
ALTER TABLE `va_bots`
  ADD PRIMARY KEY (`id`);

--
-- Chỉ mục cho bảng `va_conversations`
--
ALTER TABLE `va_conversations`
  ADD PRIMARY KEY (`id`),
  ADD KEY `va_conversations_bot_id_ea5b16b8_fk_va_bots_id` (`bot_id`);

--
-- Chỉ mục cho bảng `va_entities`
--
ALTER TABLE `va_entities`
  ADD PRIMARY KEY (`id`),
  ADD KEY `va_entities_bot_id_10674c9d_fk_va_bots_id` (`bot_id`);

--
-- Chỉ mục cho bảng `va_expressions`
--
ALTER TABLE `va_expressions`
  ADD PRIMARY KEY (`id`),
  ADD KEY `va_expressions_intent_id_a829070f_fk_va_intents_id` (`intent_id`);

--
-- Chỉ mục cho bảng `va_intents`
--
ALTER TABLE `va_intents`
  ADD PRIMARY KEY (`id`),
  ADD KEY `va_intents_bot_id_8090cc00_fk_va_bots_id` (`bot_id`);

--
-- Chỉ mục cho bảng `va_intents_utterance_entities`
--
ALTER TABLE `va_intents_utterance_entities`
  ADD PRIMARY KEY (`id`),
  ADD KEY `va_intents_utterance_entity_id_6cbd2e74_fk_va_entiti` (`entity_id`),
  ADD KEY `va_intents_utterance_utterance_id_10a58b07_fk_va_uttera` (`utterance_id`);

--
-- Chỉ mục cho bảng `va_regexs`
--
ALTER TABLE `va_regexs`
  ADD PRIMARY KEY (`id`),
  ADD KEY `va_regexs_bot_id_72f23104_fk_va_bots_id` (`bot_id`);

--
-- Chỉ mục cho bảng `va_responses`
--
ALTER TABLE `va_responses`
  ADD PRIMARY KEY (`id`),
  ADD KEY `va_responses_bot_id_4c5dd157_fk_va_bots_id` (`bot_id`);

--
-- Chỉ mục cho bảng `va_rules`
--
ALTER TABLE `va_rules`
  ADD PRIMARY KEY (`id`),
  ADD KEY `va_rules_bot_id_40f565aa_fk_va_bots_id` (`bot_id`);

--
-- Chỉ mục cho bảng `va_rule_steps`
--
ALTER TABLE `va_rule_steps`
  ADD PRIMARY KEY (`id`),
  ADD KEY `va_rule_steps_rule_id_b92e4dce_fk_va_rules_id` (`rule_id`);

--
-- Chỉ mục cho bảng `va_stories`
--
ALTER TABLE `va_stories`
  ADD PRIMARY KEY (`id`),
  ADD KEY `va_stories_bot_id_26295a56_fk_va_bots_id` (`bot_id`);

--
-- Chỉ mục cho bảng `va_story_steps`
--
ALTER TABLE `va_story_steps`
  ADD PRIMARY KEY (`id`),
  ADD KEY `va_story_steps_story_id_d1b73c6c_fk_va_stories_id` (`story_id`);

--
-- Chỉ mục cho bảng `va_synonyms`
--
ALTER TABLE `va_synonyms`
  ADD PRIMARY KEY (`id`),
  ADD KEY `va_synonyms_bot_id_47c84b9f_fk_va_bots_id` (`bot_id`);

--
-- Chỉ mục cho bảng `va_synonym_variants`
--
ALTER TABLE `va_synonym_variants`
  ADD PRIMARY KEY (`id`),
  ADD KEY `va_synonym_variants_synonym_id_32fbd5f3_fk_va_synonyms_id` (`synonym_id`);

--
-- Chỉ mục cho bảng `va_utterances`
--
ALTER TABLE `va_utterances`
  ADD PRIMARY KEY (`id`),
  ADD KEY `va_utterances_bot_id_92cf7a92_fk_va_bots_id` (`bot_id`),
  ADD KEY `va_utterances_intent_id_f000d229_fk_va_intents_id` (`intent_id`);

--
-- Chỉ mục cho bảng `va__nlu_models`
--
ALTER TABLE `va__nlu_models`
  ADD PRIMARY KEY (`id`),
  ADD KEY `va__nlu_models_bot_id_7fe496c3_fk_va_bots_id` (`bot_id`);

--
-- Chỉ mục cho bảng `websites_articles`
--
ALTER TABLE `websites_articles`
  ADD PRIMARY KEY (`id`),
  ADD KEY `websites_ar_slug_32cc9d_idx` (`slug`),
  ADD KEY `websites_articles_content_id_4e4c0e25_fk_long_contents_id` (`content_id`),
  ADD KEY `websites_articles_description_id_ff527ba8_fk_short_contents_id` (`description_id`),
  ADD KEY `websites_articles_title_id_d31aadcb_fk_short_contents_id` (`title_id`),
  ADD KEY `websites_articles_slug_b23e91c6` (`slug`);

--
-- Chỉ mục cho bảng `websites_articles_categories`
--
ALTER TABLE `websites_articles_categories`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `websites_articles_catego_article_id_articlecatego_833039c0_uniq` (`article_id`,`articlecategory_id`),
  ADD KEY `websites_articles_ca_articlecategory_id_74050f0b_fk_websites_` (`articlecategory_id`);

--
-- Chỉ mục cho bảng `websites_articles_sites`
--
ALTER TABLE `websites_articles_sites`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `websites_articles_sites_article_id_site_id_390f2d8c_uniq` (`article_id`,`site_id`),
  ADD KEY `websites_articles_sites_site_id_27db477c_fk_websites_site_id` (`site_id`);

--
-- Chỉ mục cho bảng `websites_article_categories`
--
ALTER TABLE `websites_article_categories`
  ADD PRIMARY KEY (`id`),
  ADD KEY `websites_ar_slug_7ea674_idx` (`slug`),
  ADD KEY `websites_article_cat_name_id_91891062_fk_short_con` (`name_id`),
  ADD KEY `websites_article_categories_slug_ac245c73` (`slug`);

--
-- Chỉ mục cho bảng `websites_builds`
--
ALTER TABLE `websites_builds`
  ADD PRIMARY KEY (`id`),
  ADD KEY `websites_builds_site_id_d0618021_fk_websites_site_id` (`site_id`);

--
-- Chỉ mục cho bảng `websites_menu`
--
ALTER TABLE `websites_menu`
  ADD PRIMARY KEY (`id`),
  ADD KEY `websites_menu_parent_id_b9828679_fk_websites_menu_id` (`parent_id`),
  ADD KEY `websites_menu_title_id_2ed0c0b9_fk_short_contents_id` (`title_id`),
  ADD KEY `websites_menu_site_id_a6227826_fk_websites_site_id` (`site_id`);

--
-- Chỉ mục cho bảng `websites_routes`
--
ALTER TABLE `websites_routes`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `websites_routes_site_id_path_77c5b858_uniq` (`site_id`,`path`),
  ADD KEY `websites_ro_path_629ddf_idx` (`path`),
  ADD KEY `websites_routes_content_id_b4f1b3d7_fk_long_contents_id` (`content_id`),
  ADD KEY `websites_routes_description_id_d2a75d8a_fk_short_contents_id` (`description_id`),
  ADD KEY `websites_routes_title_id_4301e597_fk_short_contents_id` (`title_id`);

--
-- Chỉ mục cho bảng `websites_sections`
--
ALTER TABLE `websites_sections`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `websites_sections_site_id_name_40f8d834_uniq` (`site_id`,`name`),
  ADD KEY `websites_se_name_94aaa6_idx` (`name`);

--
-- Chỉ mục cho bảng `websites_section_acticles`
--
ALTER TABLE `websites_section_acticles`
  ADD PRIMARY KEY (`id`),
  ADD KEY `websites_section_act_article_id_96a5d5b7_fk_websites_` (`article_id`),
  ADD KEY `websites_section_act_section_id_7cb0b1d6_fk_websites_` (`section_id`);

--
-- Chỉ mục cho bảng `websites_site`
--
ALTER TABLE `websites_site`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `domain_name` (`domain_name`),
  ADD KEY `websites_site_description_id_97a933dd_fk_short_contents_id` (`description_id`),
  ADD KEY `websites_site_title_id_1a78b7ff_fk_short_contents_id` (`title_id`);

--
-- AUTO_INCREMENT cho các bảng đã đổ
--

--
-- AUTO_INCREMENT cho bảng `auth_group`
--
ALTER TABLE `auth_group`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT cho bảng `auth_group_permissions`
--
ALTER TABLE `auth_group_permissions`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT cho bảng `auth_permission`
--
ALTER TABLE `auth_permission`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=329;

--
-- AUTO_INCREMENT cho bảng `binary_database_files_file`
--
ALTER TABLE `binary_database_files_file`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT cho bảng `django_content_type`
--
ALTER TABLE `django_content_type`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=83;

--
-- AUTO_INCREMENT cho bảng `django_migrations`
--
ALTER TABLE `django_migrations`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=44;

--
-- AUTO_INCREMENT cho bảng `ecommerce_products_categories`
--
ALTER TABLE `ecommerce_products_categories`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT cho bảng `employees_roles`
--
ALTER TABLE `employees_roles`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT cho bảng `hr_titles_employees`
--
ALTER TABLE `hr_titles_employees`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT cho bảng `oauth_accesstoken`
--
ALTER TABLE `oauth_accesstoken`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT cho bảng `oauth_application`
--
ALTER TABLE `oauth_application`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT cho bảng `oauth_grant`
--
ALTER TABLE `oauth_grant`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT cho bảng `oauth_idtoken`
--
ALTER TABLE `oauth_idtoken`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT cho bảng `oauth_refreshtoken`
--
ALTER TABLE `oauth_refreshtoken`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT cho bảng `oauth_users_groups`
--
ALTER TABLE `oauth_users_groups`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT cho bảng `oauth_users_user_permissions`
--
ALTER TABLE `oauth_users_user_permissions`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT cho bảng `otp_emailotpdevice`
--
ALTER TABLE `otp_emailotpdevice`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT cho bảng `otp_emailotpdevice_users`
--
ALTER TABLE `otp_emailotpdevice_users`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT cho bảng `otp_hotpdevice`
--
ALTER TABLE `otp_hotpdevice`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT cho bảng `otp_hotpdevice_users`
--
ALTER TABLE `otp_hotpdevice_users`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT cho bảng `otp_phoneotpdevice`
--
ALTER TABLE `otp_phoneotpdevice`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT cho bảng `otp_phoneotpdevice_users`
--
ALTER TABLE `otp_phoneotpdevice_users`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT cho bảng `websites_articles_categories`
--
ALTER TABLE `websites_articles_categories`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT cho bảng `websites_articles_sites`
--
ALTER TABLE `websites_articles_sites`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT;

--
-- Các ràng buộc cho các bảng đã đổ
--

--
-- Các ràng buộc cho bảng `auth_group_permissions`
--
ALTER TABLE `auth_group_permissions`
  ADD CONSTRAINT `auth_group_permissio_permission_id_84c5c92e_fk_auth_perm` FOREIGN KEY (`permission_id`) REFERENCES `auth_permission` (`id`),
  ADD CONSTRAINT `auth_group_permissions_group_id_b120cbf9_fk_auth_group_id` FOREIGN KEY (`group_id`) REFERENCES `auth_group` (`id`);

--
-- Các ràng buộc cho bảng `auth_permission`
--
ALTER TABLE `auth_permission`
  ADD CONSTRAINT `auth_permission_content_type_id_2f476e4b_fk_django_co` FOREIGN KEY (`content_type_id`) REFERENCES `django_content_type` (`id`);

--
-- Các ràng buộc cho bảng `ecommerce_carts`
--
ALTER TABLE `ecommerce_carts`
  ADD CONSTRAINT `ecommerce_carts_customer_id_c2d48966_fk_ecommerce_customers_id` FOREIGN KEY (`customer_id`) REFERENCES `ecommerce_customers` (`id`);

--
-- Các ràng buộc cho bảng `ecommerce_cart_items`
--
ALTER TABLE `ecommerce_cart_items`
  ADD CONSTRAINT `ecommerce_cart_items_cart_id_4d014ad6_fk_ecommerce_carts_id` FOREIGN KEY (`cart_id`) REFERENCES `ecommerce_carts` (`id`),
  ADD CONSTRAINT `ecommerce_cart_items_product_id_31a0a493_fk_ecommerce` FOREIGN KEY (`product_id`) REFERENCES `ecommerce_products` (`id`);

--
-- Các ràng buộc cho bảng `ecommerce_customers`
--
ALTER TABLE `ecommerce_customers`
  ADD CONSTRAINT `ecommerce_customers_user_id_810897ec_fk_oauth_users_id` FOREIGN KEY (`user_id`) REFERENCES `oauth_users` (`id`);

--
-- Các ràng buộc cho bảng `ecommerce_districts`
--
ALTER TABLE `ecommerce_districts`
  ADD CONSTRAINT `ecommerce_districts_province_id_b3acfc18_fk_ecommerce` FOREIGN KEY (`province_id`) REFERENCES `ecommerce_provinces` (`id`);

--
-- Các ràng buộc cho bảng `ecommerce_district_maping`
--
ALTER TABLE `ecommerce_district_maping`
  ADD CONSTRAINT `ecommerce_district_m_delivery_service_pro_0ea74c97_fk_ecommerce` FOREIGN KEY (`delivery_service_provider_id`) REFERENCES `ecommerce_delivery_service_providers` (`id`),
  ADD CONSTRAINT `ecommerce_district_m_district_id_e6c37bda_fk_ecommerce` FOREIGN KEY (`district_id`) REFERENCES `ecommerce_districts` (`id`);

--
-- Các ràng buộc cho bảng `ecommerce_orders`
--
ALTER TABLE `ecommerce_orders`
  ADD CONSTRAINT `ecommerce_orders_customer_id_f57c4f12_fk_ecommerce_customers_id` FOREIGN KEY (`customer_id`) REFERENCES `ecommerce_customers` (`id`);

--
-- Các ràng buộc cho bảng `ecommerce_order_items`
--
ALTER TABLE `ecommerce_order_items`
  ADD CONSTRAINT `ecommerce_order_item_product_id_257e21fe_fk_ecommerce` FOREIGN KEY (`product_id`) REFERENCES `ecommerce_products` (`id`),
  ADD CONSTRAINT `ecommerce_order_items_order_id_0f37d138_fk_ecommerce_orders_id` FOREIGN KEY (`order_id`) REFERENCES `ecommerce_orders` (`id`);

--
-- Các ràng buộc cho bảng `ecommerce_products`
--
ALTER TABLE `ecommerce_products`
  ADD CONSTRAINT `ecommerce_products_description_id_1938f5d2_fk_long_contents_id` FOREIGN KEY (`description_id`) REFERENCES `long_contents` (`id`),
  ADD CONSTRAINT `ecommerce_products_name_id_4bf061f1_fk_short_contents_id` FOREIGN KEY (`name_id`) REFERENCES `short_contents` (`id`),
  ADD CONSTRAINT `ecommerce_products_unit_id_3d99c4cd_fk_short_contents_id` FOREIGN KEY (`unit_id`) REFERENCES `short_contents` (`id`);

--
-- Các ràng buộc cho bảng `ecommerce_products_categories`
--
ALTER TABLE `ecommerce_products_categories`
  ADD CONSTRAINT `ecommerce_products_c_product_id_889f7be0_fk_ecommerce` FOREIGN KEY (`product_id`) REFERENCES `ecommerce_products` (`id`),
  ADD CONSTRAINT `ecommerce_products_c_productcategory_id_d921cf69_fk_ecommerce` FOREIGN KEY (`productcategory_id`) REFERENCES `ecommerce_product_categories` (`id`);

--
-- Các ràng buộc cho bảng `ecommerce_product_categories`
--
ALTER TABLE `ecommerce_product_categories`
  ADD CONSTRAINT `ecommerce_product_ca_name_id_7a191310_fk_short_con` FOREIGN KEY (`name_id`) REFERENCES `short_contents` (`id`);

--
-- Các ràng buộc cho bảng `ecommerce_product_images`
--
ALTER TABLE `ecommerce_product_images`
  ADD CONSTRAINT `ecommerce_product_im_product_id_0a9d42c4_fk_ecommerce` FOREIGN KEY (`product_id`) REFERENCES `ecommerce_products` (`id`);

--
-- Các ràng buộc cho bảng `ecommerce_promotion_items`
--
ALTER TABLE `ecommerce_promotion_items`
  ADD CONSTRAINT `ecommerce_promotion__product_id_27d103aa_fk_ecommerce` FOREIGN KEY (`product_id`) REFERENCES `ecommerce_products` (`id`),
  ADD CONSTRAINT `ecommerce_promotion__promotion_id_82d56851_fk_ecommerce` FOREIGN KEY (`promotion_id`) REFERENCES `ecommerce_promotions` (`id`);

--
-- Các ràng buộc cho bảng `ecommerce_province_maping`
--
ALTER TABLE `ecommerce_province_maping`
  ADD CONSTRAINT `ecommerce_province_m_delivery_service_pro_75be31ac_fk_ecommerce` FOREIGN KEY (`delivery_service_provider_id`) REFERENCES `ecommerce_delivery_service_providers` (`id`),
  ADD CONSTRAINT `ecommerce_province_m_province_id_1f81bcf5_fk_ecommerce` FOREIGN KEY (`province_id`) REFERENCES `ecommerce_provinces` (`id`);

--
-- Các ràng buộc cho bảng `ecommerce_shipping_addresses`
--
ALTER TABLE `ecommerce_shipping_addresses`
  ADD CONSTRAINT `ecommerce_shipping_a_customer_id_60681ac4_fk_ecommerce` FOREIGN KEY (`customer_id`) REFERENCES `ecommerce_customers` (`id`),
  ADD CONSTRAINT `ecommerce_shipping_a_district_id_4ee677a8_fk_ecommerce` FOREIGN KEY (`district_id`) REFERENCES `ecommerce_districts` (`id`),
  ADD CONSTRAINT `ecommerce_shipping_a_province_id_28c12fef_fk_ecommerce` FOREIGN KEY (`province_id`) REFERENCES `ecommerce_provinces` (`id`),
  ADD CONSTRAINT `ecommerce_shipping_a_ward_id_34069cb5_fk_ecommerce` FOREIGN KEY (`ward_id`) REFERENCES `ecommerce_wards` (`id`);

--
-- Các ràng buộc cho bảng `ecommerce_wards`
--
ALTER TABLE `ecommerce_wards`
  ADD CONSTRAINT `ecommerce_wards_district_id_68ebc277_fk_ecommerce_districts_id` FOREIGN KEY (`district_id`) REFERENCES `ecommerce_districts` (`id`);

--
-- Các ràng buộc cho bảng `ecommerce_ward_maping`
--
ALTER TABLE `ecommerce_ward_maping`
  ADD CONSTRAINT `ecommerce_ward_mapin_delivery_service_pro_cc67ee1a_fk_ecommerce` FOREIGN KEY (`delivery_service_provider_id`) REFERENCES `ecommerce_delivery_service_providers` (`id`),
  ADD CONSTRAINT `ecommerce_ward_maping_ward_id_f74011fa_fk_ecommerce_wards_id` FOREIGN KEY (`ward_id`) REFERENCES `ecommerce_wards` (`id`);

--
-- Các ràng buộc cho bảng `employees`
--
ALTER TABLE `employees`
  ADD CONSTRAINT `employees_office_id_cdda93f3_fk_hr_offices_id` FOREIGN KEY (`office_id`) REFERENCES `hr_offices` (`id`),
  ADD CONSTRAINT `employees_user_id_c7f7a3f4_fk_oauth_users_id` FOREIGN KEY (`user_id`) REFERENCES `oauth_users` (`id`);

--
-- Các ràng buộc cho bảng `employees_roles`
--
ALTER TABLE `employees_roles`
  ADD CONSTRAINT `employees_roles_employee_id_abb63cd8_fk_employees_id` FOREIGN KEY (`employee_id`) REFERENCES `employees` (`id`),
  ADD CONSTRAINT `employees_roles_role_id_910a2f79_fk_oauth_roles_id` FOREIGN KEY (`role_id`) REFERENCES `oauth_roles` (`id`);

--
-- Các ràng buộc cho bảng `employee_additional_information`
--
ALTER TABLE `employee_additional_information`
  ADD CONSTRAINT `employee_additional__employee_id_94c049e1_fk_employees` FOREIGN KEY (`employee_id`) REFERENCES `employees` (`id`),
  ADD CONSTRAINT `employee_additional__field_id_75c21745_fk_employee_` FOREIGN KEY (`field_id`) REFERENCES `employee_custom_fields` (`id`);

--
-- Các ràng buộc cho bảng `hr_groups`
--
ALTER TABLE `hr_groups`
  ADD CONSTRAINT `hr_groups_manager_id_60205dd1_fk_employees_id` FOREIGN KEY (`manager_id`) REFERENCES `employees` (`id`),
  ADD CONSTRAINT `hr_groups_parent_id_8e1f2f13_fk_hr_groups_id` FOREIGN KEY (`parent_id`) REFERENCES `hr_groups` (`id`);

--
-- Các ràng buộc cho bảng `hr_offices`
--
ALTER TABLE `hr_offices`
  ADD CONSTRAINT `hr_offices_group_id_66837675_fk_hr_groups_id` FOREIGN KEY (`group_id`) REFERENCES `hr_groups` (`id`),
  ADD CONSTRAINT `hr_offices_manager_id_9007a751_fk_employees_id` FOREIGN KEY (`manager_id`) REFERENCES `employees` (`id`);

--
-- Các ràng buộc cho bảng `hr_office_holidays`
--
ALTER TABLE `hr_office_holidays`
  ADD CONSTRAINT `hr_office_holidays_office_id_96bf3f23_fk_hr_offices_id` FOREIGN KEY (`office_id`) REFERENCES `hr_offices` (`id`);

--
-- Các ràng buộc cho bảng `hr_organization_units`
--
ALTER TABLE `hr_organization_units`
  ADD CONSTRAINT `hr_organization_unit_parent_id_db0af294_fk_hr_organi` FOREIGN KEY (`parent_id`) REFERENCES `hr_organization_units` (`id`),
  ADD CONSTRAINT `hr_organization_unit_type_id_8e445b71_fk_hr_organi` FOREIGN KEY (`type_id`) REFERENCES `hr_organization_unit_types` (`id`),
  ADD CONSTRAINT `hr_organization_units_manager_id_8f7151ac_fk_employees_id` FOREIGN KEY (`manager_id`) REFERENCES `employees` (`id`);

--
-- Các ràng buộc cho bảng `hr_organization_unit_members`
--
ALTER TABLE `hr_organization_unit_members`
  ADD CONSTRAINT `hr_organization_unit_employee_id_ac56717c_fk_employees` FOREIGN KEY (`employee_id`) REFERENCES `employees` (`id`),
  ADD CONSTRAINT `hr_organization_unit_unit_id_ad0e1217_fk_hr_organi` FOREIGN KEY (`unit_id`) REFERENCES `hr_organization_units` (`id`);

--
-- Các ràng buộc cho bảng `hr_titles_employees`
--
ALTER TABLE `hr_titles_employees`
  ADD CONSTRAINT `hr_titles_employees_employee_id_65cd1ca1_fk_employees_id` FOREIGN KEY (`employee_id`) REFERENCES `employees` (`id`),
  ADD CONSTRAINT `hr_titles_employees_title_id_260449ab_fk_hr_titles_id` FOREIGN KEY (`title_id`) REFERENCES `hr_titles` (`id`);

--
-- Các ràng buộc cho bảng `hr_work_sessions`
--
ALTER TABLE `hr_work_sessions`
  ADD CONSTRAINT `hr_work_sessions_office_id_4b45151f_fk_hr_offices_id` FOREIGN KEY (`office_id`) REFERENCES `hr_offices` (`id`);

--
-- Các ràng buộc cho bảng `knowledge_home_pages`
--
ALTER TABLE `knowledge_home_pages`
  ADD CONSTRAINT `knowledge_home_pages_created_by_id_39c498f1_fk_oauth_users_id` FOREIGN KEY (`created_by_id`) REFERENCES `oauth_users` (`id`),
  ADD CONSTRAINT `knowledge_home_pages_namespace_id_e6c05408_fk_knowledge` FOREIGN KEY (`namespace_id`) REFERENCES `knowledge_namespaces` (`id`),
  ADD CONSTRAINT `knowledge_home_pages_updated_by_id_55e10350_fk_oauth_users_id` FOREIGN KEY (`updated_by_id`) REFERENCES `oauth_users` (`id`);

--
-- Các ràng buộc cho bảng `knowledge_namespaces`
--
ALTER TABLE `knowledge_namespaces`
  ADD CONSTRAINT `knowledge_namespaces_owner_id_e5bd9b01_fk_oauth_users_id` FOREIGN KEY (`owner_id`) REFERENCES `oauth_users` (`id`);

--
-- Các ràng buộc cho bảng `knowledge_namespace_members`
--
ALTER TABLE `knowledge_namespace_members`
  ADD CONSTRAINT `knowledge_namespace__namespace_id_02c27acb_fk_knowledge` FOREIGN KEY (`namespace_id`) REFERENCES `knowledge_namespaces` (`id`),
  ADD CONSTRAINT `knowledge_namespace_members_employee_id_dc6986f9_fk_employees_id` FOREIGN KEY (`employee_id`) REFERENCES `employees` (`id`);

--
-- Các ràng buộc cho bảng `knowledge_pages`
--
ALTER TABLE `knowledge_pages`
  ADD CONSTRAINT `knowledge_pages_created_by_id_db34165a_fk_oauth_users_id` FOREIGN KEY (`created_by_id`) REFERENCES `oauth_users` (`id`),
  ADD CONSTRAINT `knowledge_pages_namespace_id_09e3736e_fk_knowledge_namespaces_id` FOREIGN KEY (`namespace_id`) REFERENCES `knowledge_namespaces` (`id`),
  ADD CONSTRAINT `knowledge_pages_parent_id_00219e54_fk_knowledge_pages_id` FOREIGN KEY (`parent_id`) REFERENCES `knowledge_pages` (`id`),
  ADD CONSTRAINT `knowledge_pages_updated_by_id_46e3c689_fk_oauth_users_id` FOREIGN KEY (`updated_by_id`) REFERENCES `oauth_users` (`id`);

--
-- Các ràng buộc cho bảng `long_content_attachments`
--
ALTER TABLE `long_content_attachments`
  ADD CONSTRAINT `long_content_attachm_long_content_id_a079cfce_fk_long_cont` FOREIGN KEY (`long_content_id`) REFERENCES `long_contents` (`id`);

--
-- Các ràng buộc cho bảng `long_translates`
--
ALTER TABLE `long_translates`
  ADD CONSTRAINT `long_translates_content_id_4f92a648_fk_long_contents_id` FOREIGN KEY (`content_id`) REFERENCES `long_contents` (`id`);

--
-- Các ràng buộc cho bảng `oauth_accesstoken`
--
ALTER TABLE `oauth_accesstoken`
  ADD CONSTRAINT `oauth_accesstoken_application_id_4d794332_fk_oauth_app` FOREIGN KEY (`application_id`) REFERENCES `oauth_application` (`id`),
  ADD CONSTRAINT `oauth_accesstoken_id_token_id_22ca062b_fk_oauth_idtoken_id` FOREIGN KEY (`id_token_id`) REFERENCES `oauth_idtoken` (`id`),
  ADD CONSTRAINT `oauth_accesstoken_source_refresh_token_0d52bac2_fk_oauth_ref` FOREIGN KEY (`source_refresh_token_id`) REFERENCES `oauth_refreshtoken` (`id`),
  ADD CONSTRAINT `oauth_accesstoken_user_id_72f89729_fk_oauth_users_id` FOREIGN KEY (`user_id`) REFERENCES `oauth_users` (`id`);

--
-- Các ràng buộc cho bảng `oauth_apikey`
--
ALTER TABLE `oauth_apikey`
  ADD CONSTRAINT `oauth_apikey_application_id_e433e579_fk_oauth_application_id` FOREIGN KEY (`application_id`) REFERENCES `oauth_application` (`id`);

--
-- Các ràng buộc cho bảng `oauth_application`
--
ALTER TABLE `oauth_application`
  ADD CONSTRAINT `oauth_application_user_id_19d470a2_fk_oauth_users_id` FOREIGN KEY (`user_id`) REFERENCES `oauth_users` (`id`);

--
-- Các ràng buộc cho bảng `oauth_grant`
--
ALTER TABLE `oauth_grant`
  ADD CONSTRAINT `oauth_grant_application_id_6a8fba0d_fk_oauth_application_id` FOREIGN KEY (`application_id`) REFERENCES `oauth_application` (`id`),
  ADD CONSTRAINT `oauth_grant_user_id_fbb7fce0_fk_oauth_users_id` FOREIGN KEY (`user_id`) REFERENCES `oauth_users` (`id`);

--
-- Các ràng buộc cho bảng `oauth_idtoken`
--
ALTER TABLE `oauth_idtoken`
  ADD CONSTRAINT `oauth_idtoken_application_id_4cd1293e_fk_oauth_application_id` FOREIGN KEY (`application_id`) REFERENCES `oauth_application` (`id`),
  ADD CONSTRAINT `oauth_idtoken_user_id_91040250_fk_oauth_users_id` FOREIGN KEY (`user_id`) REFERENCES `oauth_users` (`id`);

--
-- Các ràng buộc cho bảng `oauth_refreshtoken`
--
ALTER TABLE `oauth_refreshtoken`
  ADD CONSTRAINT `oauth_refreshtoken_access_token_id_5dad2dd5_fk_oauth_acc` FOREIGN KEY (`access_token_id`) REFERENCES `oauth_accesstoken` (`id`),
  ADD CONSTRAINT `oauth_refreshtoken_application_id_65d24bc0_fk_oauth_app` FOREIGN KEY (`application_id`) REFERENCES `oauth_application` (`id`),
  ADD CONSTRAINT `oauth_refreshtoken_user_id_9c01dc5b_fk_oauth_users_id` FOREIGN KEY (`user_id`) REFERENCES `oauth_users` (`id`);

--
-- Các ràng buộc cho bảng `oauth_users_groups`
--
ALTER TABLE `oauth_users_groups`
  ADD CONSTRAINT `oauth_users_groups_group_id_234502cc_fk_auth_group_id` FOREIGN KEY (`group_id`) REFERENCES `auth_group` (`id`),
  ADD CONSTRAINT `oauth_users_groups_user_id_58e9d64c_fk_oauth_users_id` FOREIGN KEY (`user_id`) REFERENCES `oauth_users` (`id`);

--
-- Các ràng buộc cho bảng `oauth_users_user_permissions`
--
ALTER TABLE `oauth_users_user_permissions`
  ADD CONSTRAINT `oauth_users_user_per_permission_id_74d25bb2_fk_auth_perm` FOREIGN KEY (`permission_id`) REFERENCES `auth_permission` (`id`),
  ADD CONSTRAINT `oauth_users_user_permissions_user_id_b5798169_fk_oauth_users_id` FOREIGN KEY (`user_id`) REFERENCES `oauth_users` (`id`);

--
-- Các ràng buộc cho bảng `otp_emailotpdevice_users`
--
ALTER TABLE `otp_emailotpdevice_users`
  ADD CONSTRAINT `otp_emailotpdevice_u_emailotpdevice_id_f3784b7e_fk_otp_email` FOREIGN KEY (`emailotpdevice_id`) REFERENCES `otp_emailotpdevice` (`id`),
  ADD CONSTRAINT `otp_emailotpdevice_users_user_id_c63653a3_fk_oauth_users_id` FOREIGN KEY (`user_id`) REFERENCES `oauth_users` (`id`);

--
-- Các ràng buộc cho bảng `otp_hotpdevice_users`
--
ALTER TABLE `otp_hotpdevice_users`
  ADD CONSTRAINT `otp_hotpdevice_users_hotpdevice_id_bc07c4ff_fk_otp_hotpdevice_id` FOREIGN KEY (`hotpdevice_id`) REFERENCES `otp_hotpdevice` (`id`),
  ADD CONSTRAINT `otp_hotpdevice_users_user_id_b443f759_fk_oauth_users_id` FOREIGN KEY (`user_id`) REFERENCES `oauth_users` (`id`);

--
-- Các ràng buộc cho bảng `otp_phoneotpdevice_users`
--
ALTER TABLE `otp_phoneotpdevice_users`
  ADD CONSTRAINT `otp_phoneotpdevice_u_phoneotpdevice_id_779bef83_fk_otp_phone` FOREIGN KEY (`phoneotpdevice_id`) REFERENCES `otp_phoneotpdevice` (`id`),
  ADD CONSTRAINT `otp_phoneotpdevice_users_user_id_611d9b92_fk_oauth_users_id` FOREIGN KEY (`user_id`) REFERENCES `oauth_users` (`id`);

--
-- Các ràng buộc cho bảng `short_translates`
--
ALTER TABLE `short_translates`
  ADD CONSTRAINT `short_translates_content_id_751b8eda_fk_short_contents_id` FOREIGN KEY (`content_id`) REFERENCES `short_contents` (`id`);

--
-- Các ràng buộc cho bảng `user_tokens`
--
ALTER TABLE `user_tokens`
  ADD CONSTRAINT `user_tokens_user_id_31273822_fk_oauth_users_id` FOREIGN KEY (`user_id`) REFERENCES `oauth_users` (`id`);

--
-- Các ràng buộc cho bảng `va_actions`
--
ALTER TABLE `va_actions`
  ADD CONSTRAINT `va_actions_bot_id_f1db4cdc_fk_va_bots_id` FOREIGN KEY (`bot_id`) REFERENCES `va_bots` (`id`);

--
-- Các ràng buộc cho bảng `va_conversations`
--
ALTER TABLE `va_conversations`
  ADD CONSTRAINT `va_conversations_bot_id_ea5b16b8_fk_va_bots_id` FOREIGN KEY (`bot_id`) REFERENCES `va_bots` (`id`);

--
-- Các ràng buộc cho bảng `va_entities`
--
ALTER TABLE `va_entities`
  ADD CONSTRAINT `va_entities_bot_id_10674c9d_fk_va_bots_id` FOREIGN KEY (`bot_id`) REFERENCES `va_bots` (`id`);

--
-- Các ràng buộc cho bảng `va_expressions`
--
ALTER TABLE `va_expressions`
  ADD CONSTRAINT `va_expressions_intent_id_a829070f_fk_va_intents_id` FOREIGN KEY (`intent_id`) REFERENCES `va_intents` (`id`);

--
-- Các ràng buộc cho bảng `va_intents`
--
ALTER TABLE `va_intents`
  ADD CONSTRAINT `va_intents_bot_id_8090cc00_fk_va_bots_id` FOREIGN KEY (`bot_id`) REFERENCES `va_bots` (`id`);

--
-- Các ràng buộc cho bảng `va_intents_utterance_entities`
--
ALTER TABLE `va_intents_utterance_entities`
  ADD CONSTRAINT `va_intents_utterance_entity_id_6cbd2e74_fk_va_entiti` FOREIGN KEY (`entity_id`) REFERENCES `va_entities` (`id`),
  ADD CONSTRAINT `va_intents_utterance_utterance_id_10a58b07_fk_va_uttera` FOREIGN KEY (`utterance_id`) REFERENCES `va_utterances` (`id`);

--
-- Các ràng buộc cho bảng `va_regexs`
--
ALTER TABLE `va_regexs`
  ADD CONSTRAINT `va_regexs_bot_id_72f23104_fk_va_bots_id` FOREIGN KEY (`bot_id`) REFERENCES `va_bots` (`id`);

--
-- Các ràng buộc cho bảng `va_responses`
--
ALTER TABLE `va_responses`
  ADD CONSTRAINT `va_responses_bot_id_4c5dd157_fk_va_bots_id` FOREIGN KEY (`bot_id`) REFERENCES `va_bots` (`id`);

--
-- Các ràng buộc cho bảng `va_rules`
--
ALTER TABLE `va_rules`
  ADD CONSTRAINT `va_rules_bot_id_40f565aa_fk_va_bots_id` FOREIGN KEY (`bot_id`) REFERENCES `va_bots` (`id`);

--
-- Các ràng buộc cho bảng `va_rule_steps`
--
ALTER TABLE `va_rule_steps`
  ADD CONSTRAINT `va_rule_steps_rule_id_b92e4dce_fk_va_rules_id` FOREIGN KEY (`rule_id`) REFERENCES `va_rules` (`id`);

--
-- Các ràng buộc cho bảng `va_stories`
--
ALTER TABLE `va_stories`
  ADD CONSTRAINT `va_stories_bot_id_26295a56_fk_va_bots_id` FOREIGN KEY (`bot_id`) REFERENCES `va_bots` (`id`);

--
-- Các ràng buộc cho bảng `va_story_steps`
--
ALTER TABLE `va_story_steps`
  ADD CONSTRAINT `va_story_steps_story_id_d1b73c6c_fk_va_stories_id` FOREIGN KEY (`story_id`) REFERENCES `va_stories` (`id`);

--
-- Các ràng buộc cho bảng `va_synonyms`
--
ALTER TABLE `va_synonyms`
  ADD CONSTRAINT `va_synonyms_bot_id_47c84b9f_fk_va_bots_id` FOREIGN KEY (`bot_id`) REFERENCES `va_bots` (`id`);

--
-- Các ràng buộc cho bảng `va_synonym_variants`
--
ALTER TABLE `va_synonym_variants`
  ADD CONSTRAINT `va_synonym_variants_synonym_id_32fbd5f3_fk_va_synonyms_id` FOREIGN KEY (`synonym_id`) REFERENCES `va_synonyms` (`id`);

--
-- Các ràng buộc cho bảng `va_utterances`
--
ALTER TABLE `va_utterances`
  ADD CONSTRAINT `va_utterances_bot_id_92cf7a92_fk_va_bots_id` FOREIGN KEY (`bot_id`) REFERENCES `va_bots` (`id`),
  ADD CONSTRAINT `va_utterances_intent_id_f000d229_fk_va_intents_id` FOREIGN KEY (`intent_id`) REFERENCES `va_intents` (`id`);

--
-- Các ràng buộc cho bảng `va__nlu_models`
--
ALTER TABLE `va__nlu_models`
  ADD CONSTRAINT `va__nlu_models_bot_id_7fe496c3_fk_va_bots_id` FOREIGN KEY (`bot_id`) REFERENCES `va_bots` (`id`);

--
-- Các ràng buộc cho bảng `websites_articles`
--
ALTER TABLE `websites_articles`
  ADD CONSTRAINT `websites_articles_content_id_4e4c0e25_fk_long_contents_id` FOREIGN KEY (`content_id`) REFERENCES `long_contents` (`id`),
  ADD CONSTRAINT `websites_articles_description_id_ff527ba8_fk_short_contents_id` FOREIGN KEY (`description_id`) REFERENCES `short_contents` (`id`),
  ADD CONSTRAINT `websites_articles_title_id_d31aadcb_fk_short_contents_id` FOREIGN KEY (`title_id`) REFERENCES `short_contents` (`id`);

--
-- Các ràng buộc cho bảng `websites_articles_categories`
--
ALTER TABLE `websites_articles_categories`
  ADD CONSTRAINT `websites_articles_ca_article_id_585c9583_fk_websites_` FOREIGN KEY (`article_id`) REFERENCES `websites_articles` (`id`),
  ADD CONSTRAINT `websites_articles_ca_articlecategory_id_74050f0b_fk_websites_` FOREIGN KEY (`articlecategory_id`) REFERENCES `websites_article_categories` (`id`);

--
-- Các ràng buộc cho bảng `websites_articles_sites`
--
ALTER TABLE `websites_articles_sites`
  ADD CONSTRAINT `websites_articles_si_article_id_90048eb1_fk_websites_` FOREIGN KEY (`article_id`) REFERENCES `websites_articles` (`id`),
  ADD CONSTRAINT `websites_articles_sites_site_id_27db477c_fk_websites_site_id` FOREIGN KEY (`site_id`) REFERENCES `websites_site` (`id`);

--
-- Các ràng buộc cho bảng `websites_article_categories`
--
ALTER TABLE `websites_article_categories`
  ADD CONSTRAINT `websites_article_cat_name_id_91891062_fk_short_con` FOREIGN KEY (`name_id`) REFERENCES `short_contents` (`id`);

--
-- Các ràng buộc cho bảng `websites_builds`
--
ALTER TABLE `websites_builds`
  ADD CONSTRAINT `websites_builds_site_id_d0618021_fk_websites_site_id` FOREIGN KEY (`site_id`) REFERENCES `websites_site` (`id`);

--
-- Các ràng buộc cho bảng `websites_menu`
--
ALTER TABLE `websites_menu`
  ADD CONSTRAINT `websites_menu_parent_id_b9828679_fk_websites_menu_id` FOREIGN KEY (`parent_id`) REFERENCES `websites_menu` (`id`),
  ADD CONSTRAINT `websites_menu_site_id_a6227826_fk_websites_site_id` FOREIGN KEY (`site_id`) REFERENCES `websites_site` (`id`),
  ADD CONSTRAINT `websites_menu_title_id_2ed0c0b9_fk_short_contents_id` FOREIGN KEY (`title_id`) REFERENCES `short_contents` (`id`);

--
-- Các ràng buộc cho bảng `websites_routes`
--
ALTER TABLE `websites_routes`
  ADD CONSTRAINT `websites_routes_content_id_b4f1b3d7_fk_long_contents_id` FOREIGN KEY (`content_id`) REFERENCES `long_contents` (`id`),
  ADD CONSTRAINT `websites_routes_description_id_d2a75d8a_fk_short_contents_id` FOREIGN KEY (`description_id`) REFERENCES `short_contents` (`id`),
  ADD CONSTRAINT `websites_routes_site_id_b5521516_fk_websites_site_id` FOREIGN KEY (`site_id`) REFERENCES `websites_site` (`id`),
  ADD CONSTRAINT `websites_routes_title_id_4301e597_fk_short_contents_id` FOREIGN KEY (`title_id`) REFERENCES `short_contents` (`id`);

--
-- Các ràng buộc cho bảng `websites_sections`
--
ALTER TABLE `websites_sections`
  ADD CONSTRAINT `websites_sections_site_id_94dee20e_fk_websites_site_id` FOREIGN KEY (`site_id`) REFERENCES `websites_site` (`id`);

--
-- Các ràng buộc cho bảng `websites_section_acticles`
--
ALTER TABLE `websites_section_acticles`
  ADD CONSTRAINT `websites_section_act_article_id_96a5d5b7_fk_websites_` FOREIGN KEY (`article_id`) REFERENCES `websites_articles` (`id`),
  ADD CONSTRAINT `websites_section_act_section_id_7cb0b1d6_fk_websites_` FOREIGN KEY (`section_id`) REFERENCES `websites_sections` (`id`);

--
-- Các ràng buộc cho bảng `websites_site`
--
ALTER TABLE `websites_site`
  ADD CONSTRAINT `websites_site_description_id_97a933dd_fk_short_contents_id` FOREIGN KEY (`description_id`) REFERENCES `short_contents` (`id`),
  ADD CONSTRAINT `websites_site_title_id_1a78b7ff_fk_short_contents_id` FOREIGN KEY (`title_id`) REFERENCES `short_contents` (`id`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
