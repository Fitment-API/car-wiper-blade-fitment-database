-- Table: brands
-- Rows exported: 8

DROP TABLE IF EXISTS `brands`;
CREATE TABLE `brands` (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_brand_name` (`name`),
  KEY `idx_name` (`name`)
) ENGINE=InnoDB AUTO_INCREMENT=443 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

INSERT INTO `brands` (`id`,`name`) VALUES
(2,'Acura'),
(11,'Audi'),
(17,'Bentley'),
(19,'BMW'),
(26,'BYD'),
(69,'GAZ'),
(70,'Geely'),
(71,'Genesis');
