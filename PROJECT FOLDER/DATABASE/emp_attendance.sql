/*
SQLyog Enterprise - MySQL GUI v6.56
MySQL - 5.0.67-community-nt : Database - employee-attendance
*********************************************************************
*/

/*!40101 SET NAMES utf8 */;

/*!40101 SET SQL_MODE=''*/;

/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;

CREATE DATABASE /*!32312 IF NOT EXISTS*/`employee-attendance` /*!40100 DEFAULT CHARACTER SET latin1 */;

USE `employee-attendance`;

/*Table structure for table `admin` */

DROP TABLE IF EXISTS `admin`;

CREATE TABLE `admin` (
  `username` varchar(200) default NULL,
  `password` varchar(200) default NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

/*Data for the table `admin` */

insert  into `admin`(`username`,`password`) values ('Admin','Admin');

/*Table structure for table `attendance` */

DROP TABLE IF EXISTS `attendance`;

CREATE TABLE `attendance` (
  `id` int(11) NOT NULL auto_increment,
  `empid` varchar(100) default NULL,
  `att_date` varchar(100) default NULL,
  `att_time` varchar(100) default NULL,
  PRIMARY KEY  (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=latin1;

/*Data for the table `attendance` */

insert  into `attendance`(`id`,`empid`,`att_date`,`att_time`) values (1,'EMP6685','06-11-2022','12:33 AM'),(2,'EMP5831','06-11-2022','01:16 PM'),(3,'EMP2166','06-11-2022','01:16 PM');

/*Table structure for table `employee` */

DROP TABLE IF EXISTS `employee`;

CREATE TABLE `employee` (
  `id` int(11) NOT NULL auto_increment,
  `empid` text,
  `designation` text,
  `firstname` text,
  `lastname` text,
  `email` text,
  `mobile` text,
  `address` text,
  `qrcode` longblob,
  PRIMARY KEY  (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=latin1;

/*Data for the table `employee` */

insert  into `employee`(`id`,`empid`,`designation`,`firstname`,`lastname`,`email`,`mobile`,`address`,`qrcode`) values (1,'EMP6685','java developer','kishan','gadicharla','kishan@gmail.com','9848369962','hyderabad','‰PNG\r\n\Z\n\0\0\0\rIHDR\0\0\0È\0\0\0È\0\0\0\0…#“3\0\0\0ÔIDATxÚí×±\rÄ P¨ƒM!lÊTølw‰Ôş‘@)@¯ùŠÁ!†;räÈ;¤9èrñ’iD™–æ|‹e-q„óM=NšË\rU¨bŠV;ö@û}`)zJ$òşüXÊ5?õC‘ÔRğj’J\"c¦š´ÿİRÛËL-ÕÒc$v]]’zÕD¨Jê İ…şß]\0„Æ{õ€²ºËNX¢]Y£÷İ\rÅVÆ—6iêrÛ£0Â‰¹Ú’µàh2n³+oî£†ò»|·$Šœÿ¹#G^*üäm¨/j9’\0\0\0\0IEND®B`‚'),(2,'EMP2953','Medical Rep','venkat','gadicharla','venkat@gmail.om','9640340708','hyderabad','‰PNG\r\n\Z\n\0\0\0\rIHDR\0\0\0È\0\0\0È\0\0\0\0…#“3\0\0\0ÚIDATxÚí×AÄ PXõŞÔêM=†+@ÇÌ$vío¢qÑömh¤$Oƒ9ò©¤ƒE…d—Iì2Wâ\Zò÷G4ŞìQw‡“JwE)˜â«Ú%ë}°S<K,äuşì”1ÊıTw6ŠEmŞ®m\"‰íAÒÉëßßûìİ€E#×,IæH4-4Eü¸à¹æ â!³W>KâŸéû‘M¬şÉ¨.Dı1–xUöÙVÊ^é\'-ÍÏ‰\'‘RØ«‹€Iï:£Ÿ·«~t£Œ.@f“‚#çîÈ‘—ÊãÅlâEş\0\0\0\0IEND®B`‚'),(3,'EMP2166','Developer','Lakshmitha','gadicharla','lakshmitha@gmail.com','1234567890','hyderabad','‰PNG\r\n\Z\n\0\0\0\rIHDR\0\0\0È\0\0\0È\0\0\0\0…#“3\0\0\0ÖIDATxÚí—KÃ DÍŠcpÓnÊ1²Šë(­J×L$#„o3Â!ş7(H Ï \'ÉHÜ*U·‰è¶q§,ëøÄ!•J;é°5¹QQ\rJä¸\0«¶nÖ}°“˜KTòÚ?;‰ëÄeîì$ZaUK¹\'¿ZòQjÏ ¢g¦WzP\nE˜/*WòÁHw‹ŒÉPdº$k0×•ƒ·‘™.5Ï6\"–Êš.:_?y½—ŒW€©n€ÄL,ùö6±ha3\na°Z¤.¹åãøŸä¡ä\rL”ÀRÅ–\0\0\0\0IEND®B`‚'),(5,'EMP5831','python and java developer','kishan','gadicharla','gkvtechsolutions@gmail.com','9640257292','hyderabad','‰PNG\r\n\Z\n\0\0\0\rIHDR\0\0\0È\0\0\0È\0\0\0\0…#“3\0\0\0ÖIDATxÚí×1Ã @Qñ~jãŸòª(ÒUHÍyFÂ6\ZŒÎDôßwHIÛ%¥ú´0‰Om’í9òH•òt¹ğL„b;jU“Š-BÁÛöÉşœt‰—¼ïŸ“2Nâ6wNŠ¿a¯VrKckyD}Áü^C%·Uíí[¼c¨Ë«j%”š­v¤‹2Éê;‰ÌŸMŸ“™..ócK$He¸ÌO^ŸÜ¬?š¡ c€J\'øšißîèIÑq=é\"T2oÚWí<ÿçBB^*_YGyf\ru\0\0\0\0IEND®B`‚');

/*Table structure for table `request` */

DROP TABLE IF EXISTS `request`;

CREATE TABLE `request` (
  `id` int(11) NOT NULL auto_increment,
  `mobile` varchar(200) default NULL,
  `empid` varchar(200) default NULL,
  `status` varchar(200) default NULL,
  PRIMARY KEY  (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=latin1;

/*Data for the table `request` */

insert  into `request`(`id`,`mobile`,`empid`,`status`) values (1,'9848369962','EMP6685','Verified'),(2,'9640340708','EMP2953','Verified'),(3,'9876543210','NotExist','Failed'),(4,'1234567890','EMP2166','Verified'),(6,'9640257292','EMP5831','Verified');

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
