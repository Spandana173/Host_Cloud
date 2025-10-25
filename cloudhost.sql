-- phpMyAdmin SQL Dump
-- version 4.0.4
-- http://www.phpmyadmin.net
--
-- Host: localhost
-- Generation Time: May 14, 2022 at 03:23 PM
-- Server version: 5.6.12-log
-- PHP Version: 5.4.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8 */;

--
-- Database: `cloudhost`
--
CREATE DATABASE IF NOT EXISTS `cloudhost` DEFAULT CHARACTER SET latin1 COLLATE latin1_swedish_ci;
USE `cloudhost`;

-- --------------------------------------------------------

--
-- Table structure for table `auth_group`
--

CREATE TABLE IF NOT EXISTS `auth_group` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `name` varchar(150) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `name` (`name`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1 AUTO_INCREMENT=1 ;

-- --------------------------------------------------------

--
-- Table structure for table `auth_group_permissions`
--

CREATE TABLE IF NOT EXISTS `auth_group_permissions` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `group_id` int(11) NOT NULL,
  `permission_id` int(11) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `auth_group_permissions_group_id_permission_id_0cd325b0_uniq` (`group_id`,`permission_id`),
  KEY `auth_group_permissio_permission_id_84c5c92e_fk_auth_perm` (`permission_id`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1 AUTO_INCREMENT=1 ;

-- --------------------------------------------------------

--
-- Table structure for table `auth_permission`
--

CREATE TABLE IF NOT EXISTS `auth_permission` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `name` varchar(255) NOT NULL,
  `content_type_id` int(11) NOT NULL,
  `codename` varchar(100) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `auth_permission_content_type_id_codename_01ab375a_uniq` (`content_type_id`,`codename`)
) ENGINE=InnoDB  DEFAULT CHARSET=latin1 AUTO_INCREMENT=37 ;

--
-- Dumping data for table `auth_permission`
--

INSERT INTO `auth_permission` (`id`, `name`, `content_type_id`, `codename`) VALUES
(1, 'Can add log entry', 1, 'add_logentry'),
(2, 'Can change log entry', 1, 'change_logentry'),
(3, 'Can delete log entry', 1, 'delete_logentry'),
(4, 'Can view log entry', 1, 'view_logentry'),
(5, 'Can add permission', 2, 'add_permission'),
(6, 'Can change permission', 2, 'change_permission'),
(7, 'Can delete permission', 2, 'delete_permission'),
(8, 'Can view permission', 2, 'view_permission'),
(9, 'Can add group', 3, 'add_group'),
(10, 'Can change group', 3, 'change_group'),
(11, 'Can delete group', 3, 'delete_group'),
(12, 'Can view group', 3, 'view_group'),
(13, 'Can add user', 4, 'add_user'),
(14, 'Can change user', 4, 'change_user'),
(15, 'Can delete user', 4, 'delete_user'),
(16, 'Can view user', 4, 'view_user'),
(17, 'Can add content type', 5, 'add_contenttype'),
(18, 'Can change content type', 5, 'change_contenttype'),
(19, 'Can delete content type', 5, 'delete_contenttype'),
(20, 'Can view content type', 5, 'view_contenttype'),
(21, 'Can add session', 6, 'add_session'),
(22, 'Can change session', 6, 'change_session'),
(23, 'Can delete session', 6, 'delete_session'),
(24, 'Can view session', 6, 'view_session'),
(25, 'Can add file_upload model', 7, 'add_file_uploadmodel'),
(26, 'Can change file_upload model', 7, 'change_file_uploadmodel'),
(27, 'Can delete file_upload model', 7, 'delete_file_uploadmodel'),
(28, 'Can view file_upload model', 7, 'view_file_uploadmodel'),
(29, 'Can add user model', 8, 'add_usermodel'),
(30, 'Can change user model', 8, 'change_usermodel'),
(31, 'Can delete user model', 8, 'delete_usermodel'),
(32, 'Can view user model', 8, 'view_usermodel'),
(33, 'Can add file_download model', 9, 'add_file_downloadmodel'),
(34, 'Can change file_download model', 9, 'change_file_downloadmodel'),
(35, 'Can delete file_download model', 9, 'delete_file_downloadmodel'),
(36, 'Can view file_download model', 9, 'view_file_downloadmodel');

-- --------------------------------------------------------

--
-- Table structure for table `auth_user`
--

CREATE TABLE IF NOT EXISTS `auth_user` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `password` varchar(128) NOT NULL,
  `last_login` datetime(6) DEFAULT NULL,
  `is_superuser` tinyint(1) NOT NULL,
  `username` varchar(150) NOT NULL,
  `first_name` varchar(150) NOT NULL,
  `last_name` varchar(150) NOT NULL,
  `email` varchar(254) NOT NULL,
  `is_staff` tinyint(1) NOT NULL,
  `is_active` tinyint(1) NOT NULL,
  `date_joined` datetime(6) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `username` (`username`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1 AUTO_INCREMENT=1 ;

-- --------------------------------------------------------

--
-- Table structure for table `auth_user_groups`
--

CREATE TABLE IF NOT EXISTS `auth_user_groups` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `user_id` int(11) NOT NULL,
  `group_id` int(11) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `auth_user_groups_user_id_group_id_94350c0c_uniq` (`user_id`,`group_id`),
  KEY `auth_user_groups_group_id_97559544_fk_auth_group_id` (`group_id`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1 AUTO_INCREMENT=1 ;

-- --------------------------------------------------------

--
-- Table structure for table `auth_user_user_permissions`
--

CREATE TABLE IF NOT EXISTS `auth_user_user_permissions` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `user_id` int(11) NOT NULL,
  `permission_id` int(11) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `auth_user_user_permissions_user_id_permission_id_14a6b632_uniq` (`user_id`,`permission_id`),
  KEY `auth_user_user_permi_permission_id_1fbb5f2c_fk_auth_perm` (`permission_id`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1 AUTO_INCREMENT=1 ;

-- --------------------------------------------------------

--
-- Table structure for table `django_admin_log`
--

CREATE TABLE IF NOT EXISTS `django_admin_log` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `action_time` datetime(6) NOT NULL,
  `object_id` longtext,
  `object_repr` varchar(200) NOT NULL,
  `action_flag` smallint(5) unsigned NOT NULL,
  `change_message` longtext NOT NULL,
  `content_type_id` int(11) DEFAULT NULL,
  `user_id` int(11) NOT NULL,
  PRIMARY KEY (`id`),
  KEY `django_admin_log_content_type_id_c4bce8eb_fk_django_co` (`content_type_id`),
  KEY `django_admin_log_user_id_c564eba6_fk_auth_user_id` (`user_id`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1 AUTO_INCREMENT=1 ;

-- --------------------------------------------------------

--
-- Table structure for table `django_content_type`
--

CREATE TABLE IF NOT EXISTS `django_content_type` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `app_label` varchar(100) NOT NULL,
  `model` varchar(100) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `django_content_type_app_label_model_76bd3d3b_uniq` (`app_label`,`model`)
) ENGINE=InnoDB  DEFAULT CHARSET=latin1 AUTO_INCREMENT=10 ;

--
-- Dumping data for table `django_content_type`
--

INSERT INTO `django_content_type` (`id`, `app_label`, `model`) VALUES
(1, 'admin', 'logentry'),
(3, 'auth', 'group'),
(2, 'auth', 'permission'),
(4, 'auth', 'user'),
(5, 'contenttypes', 'contenttype'),
(6, 'sessions', 'session'),
(9, 'userapp', 'file_downloadmodel'),
(7, 'userapp', 'file_uploadmodel'),
(8, 'userapp', 'usermodel');

-- --------------------------------------------------------

--
-- Table structure for table `django_migrations`
--

CREATE TABLE IF NOT EXISTS `django_migrations` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `app` varchar(255) NOT NULL,
  `name` varchar(255) NOT NULL,
  `applied` datetime(6) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB  DEFAULT CHARSET=latin1 AUTO_INCREMENT=33 ;

--
-- Dumping data for table `django_migrations`
--

INSERT INTO `django_migrations` (`id`, `app`, `name`, `applied`) VALUES
(1, 'userapp', '0001_initial', '2022-05-12 15:05:26.998307'),
(2, 'userapp', '0002_alter_file_uploadmodel_file_size', '2022-05-12 15:07:54.604701'),
(3, 'contenttypes', '0001_initial', '2022-05-12 15:14:26.117862'),
(4, 'auth', '0001_initial', '2022-05-12 15:14:27.262533'),
(5, 'admin', '0001_initial', '2022-05-12 15:14:27.529537'),
(6, 'admin', '0002_logentry_remove_auto_add', '2022-05-12 15:14:27.542884'),
(7, 'admin', '0003_logentry_add_action_flag_choices', '2022-05-12 15:14:27.562002'),
(8, 'contenttypes', '0002_remove_content_type_name', '2022-05-12 15:14:27.757629'),
(9, 'auth', '0002_alter_permission_name_max_length', '2022-05-12 15:14:27.859809'),
(10, 'auth', '0003_alter_user_email_max_length', '2022-05-12 15:14:27.954104'),
(11, 'auth', '0004_alter_user_username_opts', '2022-05-12 15:14:27.972974'),
(12, 'auth', '0005_alter_user_last_login_null', '2022-05-12 15:14:28.062184'),
(13, 'auth', '0006_require_contenttypes_0002', '2022-05-12 15:14:28.071385'),
(14, 'auth', '0007_alter_validators_add_error_messages', '2022-05-12 15:14:28.091866'),
(15, 'auth', '0008_alter_user_username_max_length', '2022-05-12 15:14:28.203059'),
(16, 'auth', '0009_alter_user_last_name_max_length', '2022-05-12 15:14:28.306359'),
(17, 'auth', '0010_alter_group_name_max_length', '2022-05-12 15:14:28.406529'),
(18, 'auth', '0011_update_proxy_permissions', '2022-05-12 15:14:28.429717'),
(19, 'auth', '0012_alter_user_first_name_max_length', '2022-05-12 15:14:28.556236'),
(20, 'sessions', '0001_initial', '2022-05-12 15:14:28.684922'),
(21, 'userapp', '0003_remove_file_uploadmodel_file_uploaded_date_and_more', '2022-05-12 15:17:47.739829'),
(22, 'userapp', '0004_file_uploadmodel_status', '2022-05-12 17:02:38.706837'),
(23, 'userapp', '0005_usermodel_status', '2022-05-12 17:06:27.934075'),
(24, 'userapp', '0006_usermodel_otp', '2022-05-13 06:01:45.837132'),
(25, 'userapp', '0007_file_uploadmodel_otp', '2022-05-13 10:32:40.323559'),
(26, 'userapp', '0008_alter_file_uploadmodel_user_id', '2022-05-13 13:30:18.373994'),
(27, 'userapp', '0009_alter_file_uploadmodel_file_size', '2022-05-13 13:31:26.195166'),
(28, 'userapp', '0010_file_uploadmodel_file_download', '2022-05-14 11:41:32.236030'),
(29, 'userapp', '0011_remove_file_uploadmodel_file_download', '2022-05-14 11:53:33.177844'),
(30, 'userapp', '0012_file_downloadmodel', '2022-05-14 11:55:34.419677'),
(31, 'userapp', '0013_rename_file_uploded_date_file_downloadmodel_file_download_date', '2022-05-14 11:56:51.026210'),
(32, 'userapp', '0014_delete_file_downloadmodel', '2022-05-14 12:11:01.337718');

-- --------------------------------------------------------

--
-- Table structure for table `django_session`
--

CREATE TABLE IF NOT EXISTS `django_session` (
  `session_key` varchar(40) NOT NULL,
  `session_data` longtext NOT NULL,
  `expire_date` datetime(6) NOT NULL,
  PRIMARY KEY (`session_key`),
  KEY `django_session_expire_date_a5c62663` (`expire_date`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `django_session`
--

INSERT INTO `django_session` (`session_key`, `session_data`, `expire_date`) VALUES
('72new91vxa0i9rn43f3zqowezvjif7rs', 'eyJ1c2VyX2lkIjoxLCJmaWxlX2lkIjoxfQ:1nptJ1:r6bsDgBSe7jNYgcY2C9685qKTEWfzqTGgXRc7tcpW98', '2022-05-28 15:03:43.638553');

-- --------------------------------------------------------

--
-- Table structure for table `file_details`
--

CREATE TABLE IF NOT EXISTS `file_details` (
  `file_id` int(11) NOT NULL AUTO_INCREMENT,
  `user_id` int(11) DEFAULT NULL,
  `file` varchar(100) NOT NULL,
  `file_name` varchar(200) NOT NULL,
  `file_size` bigint(20) DEFAULT NULL,
  `file_type` varchar(300) NOT NULL,
  `file_uploded_date` date DEFAULT NULL,
  `status` varchar(50) DEFAULT NULL,
  `otp` int(11) DEFAULT NULL,
  PRIMARY KEY (`file_id`)
) ENGINE=InnoDB  DEFAULT CHARSET=latin1 AUTO_INCREMENT=22 ;

--
-- Dumping data for table `file_details`
--

INSERT INTO `file_details` (`file_id`, `user_id`, `file`, `file_name`, `file_size`, `file_type`, `file_uploded_date`, `status`, `otp`) VALUES
(1, 1, 'user_image/face23_SoiKyrf.jpg', 'face23.jpg', 13581, 'image/jpeg', '2022-05-12', 'Accepted', 287408),
(2, 1, 'user_image/face7.jpg', 'face7.jpg', 10400, 'image/jpeg', '2022-05-12', 'Accepted', 549923),
(3, 1, 'user_image/leave_letter.pdf', 'leave letter.pdf', 302908, 'application/pdf', '2022-05-13', 'Accepted', 111301),
(4, 1, 'user_image/leave_letter.doc', 'leave letter.doc', 179200, 'application/msword', '2022-05-13', 'Accepted', 890318),
(12, 1, 'user_image/pexels-pixabay-460376.jpg', 'pexels-pixabay-460376.jpg', 5722897, 'image/jpeg', '2022-05-14', 'Accepted', 886644),
(13, 1, 'user_image/pexels-sevenstorm-juhaszimrus-439391.jpg', 'pexels-sevenstorm-juhaszimrus-439391.jpg', 3606761, 'image/jpeg', '2022-05-14', 'Accepted', NULL),
(14, 1, 'user_image/pexels-pixabay-53610.jpg', 'pexels-pixabay-53610.jpg', 548243, 'image/jpeg', '2022-05-14', 'Rejected', NULL),
(15, 1, 'user_image/pexels-pixabay-53610_8xMbYEv.jpg', 'pexels-pixabay-53610.jpg', 548243, 'image/jpeg', '2022-05-14', 'Rejected', NULL),
(16, 1, 'user_image/pexels-pixabay-53610_Q86EtKJ.jpg', 'pexels-pixabay-53610.jpg', 548243, 'image/jpeg', '2022-05-14', 'Accepted', NULL),
(17, 1, 'user_image/face23_SoiKyrf_vftKdsX.jpg', 'face23_SoiKyrf.jpg', 13581, 'image/jpeg', '2022-05-14', 'Accepted', 228105),
(18, 1, 'user_image/face23_SoiKyrf_y5q67GI.jpg', 'face23_SoiKyrf.jpg', 13581, 'image/jpeg', '2022-05-14', 'Accepted', NULL),
(19, 1, 'user_image/face23_SoiKyrf_F5wG6Vy.jpg', 'face23_SoiKyrf.jpg', 13581, 'image/jpeg', '2022-05-14', 'Accepted', 521672),
(20, 1, 'user_image/face23_SoiKyrf_1_aEd5e6B.jpg', 'face23_SoiKyrf (1).jpg', 13581, 'image/jpeg', '2022-05-14', 'pending', 601991),
(21, 1, 'user_image/face23_SoiKyrf_PoIP3A4.jpg', 'face23_SoiKyrf.jpg', 13581, 'image/jpeg', '2022-05-14', 'pending', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `user_details`
--

CREATE TABLE IF NOT EXISTS `user_details` (
  `user_id` int(11) NOT NULL AUTO_INCREMENT,
  `user_name` varchar(50) NOT NULL,
  `email` varchar(50) NOT NULL,
  `password` varchar(50) NOT NULL,
  `mobile` bigint(20) NOT NULL,
  `location` varchar(200) NOT NULL,
  `dob` date NOT NULL,
  `user_image` varchar(100) NOT NULL,
  `reg_date` date NOT NULL,
  `status` varchar(50) DEFAULT NULL,
  `otp` int(11) DEFAULT NULL,
  PRIMARY KEY (`user_id`)
) ENGINE=InnoDB  DEFAULT CHARSET=latin1 AUTO_INCREMENT=8 ;

--
-- Dumping data for table `user_details`
--

INSERT INTO `user_details` (`user_id`, `user_name`, `email`, `password`, `mobile`, `location`, `dob`, `user_image`, `reg_date`, `status`, `otp`) VALUES
(1, 'sravani', 'chanuchiramana1800@gmail.com', '1800', 9059501800, 'Nellore', '2022-05-13', 'user_image/face23_SoiKyrf_1.jpg', '2022-05-12', 'Accepted', NULL),
(2, 'srinu', 'srinu@gmail.com', 'srinu', 1234567890, 'Nellore', '2022-05-12', 'user_image/face3.jpg', '2022-05-12', 'Accepted', NULL),
(3, 'saddam', 'saddam@gmail.com', 'saddam', 1234567890, 'hyderabad', '2022-05-12', 'user_image/face7_5wbeKFX.jpg', '2022-05-12', 'Accepted', NULL),
(4, 'srinad', 'srinad@gmail.com', 'srinad', 123456789, 'Bangalore', '2022-05-12', 'user_image/face28.jpg', '2022-05-12', 'Rejected', NULL),
(5, 'Narendra Naidu', 'naninaidu91822@gmail.com', 'nani', 7989464593, 'Nellore', '2022-05-13', 'user_image/face16.jpg', '2022-05-13', 'pending', 9901),
(6, 'ramesh', 'ramesh@gmail.com', 'ramesh', 9059501800, 'Bangalore', '2022-05-20', 'user_image/face20.jpg', '2022-05-13', 'pending', 9181),
(7, 'abhi', 'abhistone98@gmail.com', 'abhi', 8686876108, 'hyderabad', '2022-05-14', 'user_image/face23_SoiKyrf_1_DKmYcP5.jpg', '2022-05-14', 'pending', 5576);

--
-- Constraints for dumped tables
--

--
-- Constraints for table `auth_group_permissions`
--
ALTER TABLE `auth_group_permissions`
  ADD CONSTRAINT `auth_group_permissions_group_id_b120cbf9_fk_auth_group_id` FOREIGN KEY (`group_id`) REFERENCES `auth_group` (`id`),
  ADD CONSTRAINT `auth_group_permissio_permission_id_84c5c92e_fk_auth_perm` FOREIGN KEY (`permission_id`) REFERENCES `auth_permission` (`id`);

--
-- Constraints for table `auth_permission`
--
ALTER TABLE `auth_permission`
  ADD CONSTRAINT `auth_permission_content_type_id_2f476e4b_fk_django_co` FOREIGN KEY (`content_type_id`) REFERENCES `django_content_type` (`id`);

--
-- Constraints for table `auth_user_groups`
--
ALTER TABLE `auth_user_groups`
  ADD CONSTRAINT `auth_user_groups_group_id_97559544_fk_auth_group_id` FOREIGN KEY (`group_id`) REFERENCES `auth_group` (`id`),
  ADD CONSTRAINT `auth_user_groups_user_id_6a12ed8b_fk_auth_user_id` FOREIGN KEY (`user_id`) REFERENCES `auth_user` (`id`);

--
-- Constraints for table `auth_user_user_permissions`
--
ALTER TABLE `auth_user_user_permissions`
  ADD CONSTRAINT `auth_user_user_permissions_user_id_a95ead1b_fk_auth_user_id` FOREIGN KEY (`user_id`) REFERENCES `auth_user` (`id`),
  ADD CONSTRAINT `auth_user_user_permi_permission_id_1fbb5f2c_fk_auth_perm` FOREIGN KEY (`permission_id`) REFERENCES `auth_permission` (`id`);

--
-- Constraints for table `django_admin_log`
--
ALTER TABLE `django_admin_log`
  ADD CONSTRAINT `django_admin_log_content_type_id_c4bce8eb_fk_django_co` FOREIGN KEY (`content_type_id`) REFERENCES `django_content_type` (`id`),
  ADD CONSTRAINT `django_admin_log_user_id_c564eba6_fk_auth_user_id` FOREIGN KEY (`user_id`) REFERENCES `auth_user` (`id`);

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
