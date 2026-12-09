/*M!999999\- enable the sandbox mode */ 
-- MariaDB dump 10.19-11.8.6-MariaDB, for Linux (x86_64)
--
-- Host: localhost    Database: u428963794_shophentic
-- ------------------------------------------------------
-- Server version	11.8.6-MariaDB-log

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*M!100616 SET @OLD_NOTE_VERBOSITY=@@NOTE_VERBOSITY, NOTE_VERBOSITY=0 */;

--
-- Table structure for table `admins`
--

DROP TABLE IF EXISTS `admins`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `admins` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `username` varchar(50) NOT NULL,
  `password_hash` varchar(255) NOT NULL,
  `created_at` datetime DEFAULT current_timestamp(),
  PRIMARY KEY (`id`),
  UNIQUE KEY `username` (`username`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `admins`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
/*!40000 ALTER TABLE `admins` DISABLE KEYS */;
INSERT INTO `admins` VALUES
(1,'bishal','$2y$10$mxjdcycLhxM79KFBIqmGU.ToTjn.4mkAmHBJF/s2sd8YuD5KJUT4u','0000-00-00 00:00:00');
/*!40000 ALTER TABLE `admins` ENABLE KEYS */;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `blocked_ips`
--

DROP TABLE IF EXISTS `blocked_ips`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `blocked_ips` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `ip_address` varchar(45) NOT NULL,
  `blocked_until` timestamp NOT NULL,
  `reason` varchar(255) DEFAULT 'Multiple failed login attempts',
  `created_at` timestamp NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`),
  UNIQUE KEY `ip_address` (`ip_address`),
  KEY `idx_ip_blocked` (`ip_address`,`blocked_until`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `blocked_ips`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
/*!40000 ALTER TABLE `blocked_ips` DISABLE KEYS */;
/*!40000 ALTER TABLE `blocked_ips` ENABLE KEYS */;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `failed_attempts`
--

DROP TABLE IF EXISTS `failed_attempts`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `failed_attempts` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `ip_address` varchar(45) NOT NULL,
  `username` varchar(255) NOT NULL,
  `attempt_time` timestamp NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `idx_ip_time` (`ip_address`,`attempt_time`),
  KEY `idx_username_time` (`username`,`attempt_time`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `failed_attempts`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
/*!40000 ALTER TABLE `failed_attempts` DISABLE KEYS */;
/*!40000 ALTER TABLE `failed_attempts` ENABLE KEYS */;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `posts`
--

DROP TABLE IF EXISTS `posts`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `posts` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `title` varchar(255) NOT NULL,
  `category` varchar(100) DEFAULT NULL,
  `excerpt` text DEFAULT NULL,
  `content` longtext DEFAULT NULL,
  `status` enum('draft','published') DEFAULT 'draft',
  `created_at` datetime DEFAULT current_timestamp(),
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `posts`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
/*!40000 ALTER TABLE `posts` DISABLE KEYS */;
INSERT INTO `posts` VALUES
(5,'5 Amazing Camera-Centric Smartphones to Buy in 2025','smartphones','This blog post will explore five of the most amazing camera-centric smartphones to buy in 2025: the Vivo X200 Ultra, Xiaomi 15 Ultra, Oppo Find X8 Ultra, iPhone 16 Pro Max, and Samsung Galaxy S25 Ultra.','The Vivo X200 Ultra continues Vivo\'s tradition of pushing the boundaries of mobile photography. This device is a powerhouse, boasting a versatile camera system that excels in various lighting conditions. Its partnership with ZEISS brings exceptional lens quality and color science to the forefront, making it a top contender for photography enthusiasts.\n\nThe Xiaomi 15 Ultra is a testament to Xiaomi\'s commitment to delivering flagship performance at a competitive price point. With a focus on a powerful camera system co-engineered with Leica, this smartphone is a dream for mobile photographers who want a professional-grade experience.\n\nThe Oppo Find X8 Ultra is a masterclass in design and camera engineering. With a sleek aesthetic and a powerful camera system developed in collaboration with Hasselblad, this phone is designed for those who appreciate both form and function.\n\nThe iPhone 16 Pro Max continues Apple\'s legacy of delivering a polished and powerful user experience, with a camera system that is both easy to use and capable of producing stunning results. The introduction of a new 48MP ultrawide camera further enhances its photographic capabilities.\n\nThe Samsung Galaxy S25 Ultra is the epitome of a \"do-it-all\" smartphone. With its signature S Pen, a versatile and powerful camera system, and a stunning display, it caters to power users and photography enthusiasts alike.','published','2025-07-31 18:06:32'),
(6,'The Best Smartwatches of 2025: A Health and Fitness-Focused Review','wearables','This review will explore four of the best health and fitness-focused smartwatches you can buy this year: the Apple Watch Series 11, Samsung Galaxy Watch 8, Google Pixel Watch 3, and the Garmin Fenix 8 Pro.','Apple Watch Series 10\n\nThe Apple Watch continues its reign as the benchmark for consumer smartwatches, blending seamless iPhone integration with powerful and user-friendly health features. The Series 10 introduces a sleeker design and groundbreaking sensor technology, making it an even more powerful tool for everyday health monitoring and proactive wellness.\n\nSamsung Galaxy Watch 8\n\nThe Samsung Galaxy Watch 8 is the premier smartwatch for the Android ecosystem, offering a feature-rich experience powered by Wear OS. It combines a classic, stylish watch design with a rotating bezel for navigation and a suite of Samsung Health features that rival the best in the business.\n\nGoogle Pixel Watch 3\n\nWith the Pixel Watch 3, Google has refined its vision for what a smartwatch should be. It merges the clean, intelligent software experience of Pixel with the deep health and fitness expertise of Fitbit. The result is a sleek, minimalist watch that is smarter and more helpful than ever.\n\nGarmin Fenix 8\n\nFor the serious athlete, adventurer, and data-obsessed fitness enthusiast, there is the Garmin Fenix 8. This watch sacrifices some smartwatch flair for ruggedness and an unparalleled suite of training, recovery, and navigation tools. It is built to withstand the elements and track every metric imaginable.','published','2025-08-01 13:29:16'),
(7,'Power on the Go: The 5 Best Gaming Smartphones for a Competitive Edge in 2025','smartphones','This guide breaks down the five best gaming smartphones for those who refuse to compromise: the ASUS ROG Phone 9 Pro, Nubia RedMagic 10 Pro, iPhone 16 Pro Max, Samsung Galaxy S25 Ultra, and the OnePlus 13.','ASUS ROG Phone 9 Pro\nASUS\'s Republic of Gamers (ROG) line is legendary, and the ROG Phone 9 Pro continues this legacy as the undisputed king of dedicated gaming phones. It is engineered from the ground up for one purpose: to deliver the ultimate mobile gaming experience without compromise, featuring an advanced cooling system and market-leading controls.\n\nNubia RedMagic 10 Pro\nNubia\'s RedMagic series has always been about pushing the limits of performance with an aggressive, eye-catching design. The RedMagic 10 Pro is a beast of a machine, integrating an actual high-RPM internal cooling fan and the absolute latest hardware to offer gamers a tangible competitive edge, especially in marathon gaming sessions.\n\nPhone 16 Pro Max\nThe iPhone 16 Pro Max isn\'t a \"gaming phone\" by name, but it is one by nature. Combining Apple\'s incredibly powerful custom silicon with the world\'s most robust and optimized gaming ecosystem, it offers a premium, hassle-free gaming experience. With its new, larger display and the A18 Pro chip, it\'s a graphical powerhouse.\n\nSamsung Galaxy S25 Ultra\nThe Samsung Galaxy S25 Ultra is the ultimate \"do-everything\" flagship, and that includes gaming. It packs a custom-tuned Snapdragon processor, one of the best displays ever put on a smartphone, and a sophisticated cooling system, making it a formidable gaming device that also excels at productivity and photography.\n\nOnePlus 13\nOnePlus has always focused on delivering a fast and smooth experience, and the OnePlus 13 continues this philosophy. It combines a clean software interface with flagship-level hardware and incredibly fast charging, making it a fantastic choice for gamers who want top-tier performance without the aggressive \"gamer\" aesthetic.','published','2025-08-02 15:10:16'),
(8,'5 Awesome Midrange Smartphones to Buy in 2025 ($350− $500)','smartphones','The midrange smartphone market in 2025 is more competitive and exciting than ever before. Flagship features that were once exclusive to devices costing over $1,000 are now trickling down to phones that are a fraction of the price. For between $350 and $500, you can get a device with a stunning display, a highly capable camera system, and performance that can handle demanding games and multitasking with ease.','Samsung Galaxy A56\n\nSamsung\'s A-series is a global bestseller, and the Galaxy A56 continues the tradition of bringing a premium Galaxy experience to an accessible price point. It borrows design cues and software features from its flagship S-series siblings, offering a reliable, feature-rich package with a beautiful screen and a versatile camera setup.\n\nOnePlus 13R\n\nThe OnePlus 13R is designed for users who crave speed and performance above all else. It follows the classic OnePlus \"flagship killer\" formula by packing a near-flagship-level processor and the fastest charging technology on the market into a sleek, affordable package, making it a dream for gamers and power users on a budget.\n\nNothing Phone (3a) Pro\n\nNothing has carved out a niche with its unique transparent design and minimalist software. The Phone (3a) Pro elevates this distinctive philosophy for the mid-range, offering a \"Pro\" experience that focuses on a balanced, refined user experience, a standout design, and thoughtful features like wireless charging.\n\nGoogle Pixel 9a\n\nFor the mobile photography enthusiast, the Google Pixel 9a is the obvious choice. It democratizes the incredible AI-powered camera experience and clever software features from the flagship Pixel 9, powered by Google\'s custom Tensor G4 chip. It offers the cleanest Android experience and the promise of instant updates.\n\niPhone 16\n\nMaking its way into the upper end of the mid-range category, the standard iPhone 16 offers a compelling entry point into the Apple ecosystem. It delivers a premium build, the incredibly powerful A-series chip, and a level of polish and optimization that is hard to beat, making it a fantastic choice for those who value simplicity, security, and long-term value.','published','2025-08-16 15:55:03');
/*!40000 ALTER TABLE `posts` ENABLE KEYS */;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `product_pros_cons`
--

DROP TABLE IF EXISTS `product_pros_cons`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `product_pros_cons` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `product_id` int(11) NOT NULL,
  `type` enum('pro','con') NOT NULL,
  `text` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `product_id` (`product_id`),
  CONSTRAINT `product_pros_cons_ibfk_1` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=594 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `product_pros_cons`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
/*!40000 ALTER TABLE `product_pros_cons` DISABLE KEYS */;
INSERT INTO `product_pros_cons` VALUES
(258,62,'pro','Exceptional camera versatility with Leica co-engineering.'),
(259,62,'pro','Stunning display with high brightness.'),
(260,62,'pro','Powerful performance with the latest Snapdragon chipset'),
(261,62,'con','Can be bulky and heavy for some users'),
(262,62,'con','Shorter software support compared to some competitors'),
(263,63,'pro','Outstanding camera with dedicated image processor, Ziess Lens and color, performance, especially the telephoto lens.'),
(264,63,'pro','Large and vibrant display'),
(265,63,'pro','Long-lasting battery with fast charging'),
(266,63,'con','Limited availability outside of China'),
(267,63,'con','Software can be complex for some users.'),
(268,64,'pro','Superb camera system with Hasselblad color science'),
(269,64,'pro','Excellent battery life with incredibly fast charging'),
(270,64,'pro','Beautiful design and premium build quality.'),
(271,64,'con','Limited availability outside of Asia'),
(272,64,'con','Peak brightness on the display could be higher'),
(273,65,'pro','Excellent all-around camera performance'),
(274,65,'pro','Premium build and design'),
(275,65,'pro','Top-tier performance and a polished operating system.'),
(276,65,'con','Large and heavy, making it difficult to use with one hand'),
(277,65,'con','Very expensive'),
(278,65,'con','Zoom lens are comparative not up to the mark'),
(279,66,'pro','Incredibly versatile camera system with excellent zoom.'),
(280,66,'pro','Best-in-class display'),
(281,66,'pro','Integrated S Pen for productivity and creativity'),
(282,66,'con','Large and heavy'),
(283,66,'con','Mostly AI improvements than raw power'),
(284,66,'con','Design is not a significant departure from previous models'),
(373,83,'pro','Exceptionally accurate and comprehensive health sensors.'),
(374,83,'pro','Fluid user interface and a vast, mature app ecosystem.'),
(375,83,'pro','Brightest and most advanced display on a smartwatch.'),
(376,83,'con','Only works with an iPhone.'),
(377,83,'con','Battery life still requires near-daily charging.'),
(378,83,'con','Premium pricing.'),
(379,84,'pro','Unique body composition measurement tool.'),
(380,84,'pro','Excellent multi-day battery life.'),
(381,84,'pro','Intuitive physical rotating bezel for easy navigation.'),
(382,84,'con','Certain health features (ECG, Blood Pressure) are restricted to Samsung Galaxy phones.'),
(383,84,'con','Not compatible with iOS.'),
(384,85,'pro','Best-in-class Fitbit sleep and stress tracking.'),
(385,85,'pro','Clean, intuitive software with deep Google Assistant integration.'),
(386,85,'pro','Sleek, comfortable, and minimalist design.'),
(387,85,'con','Battery life is a step behind Samsung and Garmin.'),
(388,85,'con','Display bezels are larger than competitors.'),
(389,86,'pro','Incredible, weeks-long battery life with solar charging.'),
(390,86,'pro','The most comprehensive suite of fitness and outdoor sports tracking available.'),
(391,86,'pro','Rugged, durable build quality designed for extreme conditions.'),
(392,86,'con','Display is less vibrant and colorful than OLED competitors.'),
(393,86,'con','Limited smart features and a basic user interface.'),
(394,86,'con','Bulky design may not be suitable for everyone.'),
(482,102,'pro','Massive battery and a huge ecosystem of gaming accessories.'),
(483,102,'pro','Built-in ultrasonic triggers provide a console-like feel.'),
(484,102,'pro','Unmatched raw performance and thermal management.'),
(485,102,'con','Niche aesthetic may not appeal to all users.'),
(486,102,'con','Camera performance is average for its price point.'),
(487,102,'con','Heavy, bulky design.'),
(488,103,'pro','Internal cooling fan completely eliminates thermal throttling.'),
(489,103,'pro','True full-screen display with no notch or hole-punch.'),
(490,103,'pro','Extremely fast 120W charging.'),
(491,103,'con','Software lacks the polish of mainstream competitors.'),
(492,103,'con','Sub-par camera system.'),
(493,103,'con','Fan noise can be audible during gameplay.'),
(494,104,'pro','Most powerful, optimized and efficient mobile chipset on the market.'),
(495,104,'pro','Unrivaled game library with high levels of optimization.'),
(496,104,'pro','Excellent display, speakers, and haptics create an immersive experience.'),
(497,104,'con','No specialized gaming controls or cooling features.'),
(498,104,'con','Locked into the Apple ecosystem.'),
(499,104,'con','Highest price point among the competition.'),
(500,105,'pro','The best smartphone display on the market, period.'),
(501,105,'pro','Custom-tuned Snapdragon processor for enhanced GPU performance.'),
(502,105,'pro','Excellent cooling for a mainstream flagship.'),
(503,105,'con','No dedicated gaming buttons.'),
(504,105,'con','Software can be laden with duplicate apps and services.'),
(505,105,'con','One of the more expensive Android options.'),
(506,106,'pro','Blazing fast 150W charging.'),
(507,106,'pro','Clean software and excellent system performance.'),
(508,106,'pro','Top-tier processor and RAM options for a smooth experience.'),
(509,106,'con','Hasselblad cameras are good but may not match Samsung or Apple.'),
(510,106,'con','Lacks dedicated gaming features like triggers or advanced cooling.'),
(568,122,'pro','Stunning and vibrant Super AMOLED display.'),
(569,122,'pro','Excellent software support and a feature-rich user interface.'),
(570,122,'pro','Reliable camera with Optical Image Stabilization (OIS).'),
(571,122,'con','Charging speed is slow compared to competitors.'),
(572,122,'con','Processor performance is good but not class-leading.'),
(573,123,'pro','Best-in-class performance for gaming and heavy use.'),
(574,123,'pro','Industry-leading 100W fast charging.'),
(575,123,'pro','Clean, bloat-free OxygenOS software.'),
(576,123,'con','Secondary cameras are average.'),
(577,123,'con','Lacks official IP rating for water resistance.'),
(578,124,'pro','Unique and iconic design that stands out.'),
(579,124,'pro','Excellent, bloat-free software experience.'),
(580,124,'pro','Strong dual-camera system with a great ultrawide lens.'),
(581,124,'con','Wired charging speed is good but not the fastest.'),
(582,124,'con','Priced at the higher end of the mid-range segment.'),
(583,125,'pro','Unbeatable camera quality and photo editing features.'),
(584,125,'pro','Clean, intelligent software with guaranteed timely updates.'),
(585,125,'pro','The only phone in its class with wireless charging.'),
(586,125,'con','Display refresh rate is lower than competitors.'),
(587,125,'con','Tensor G4 chip is not the best for high-performance gaming.'),
(588,126,'pro','Extremely powerful and efficient processor.'),
(589,126,'pro','Outstanding build quality and a polished user experience.'),
(590,126,'pro','Excellent video camera and a highly capable main shooter.'),
(591,126,'con','60Hz display is a major drawback at this price.'),
(592,126,'con','Slow charging speeds and no charger in the box.'),
(593,126,'con','Budget will get higher for more ram storage varients');
/*!40000 ALTER TABLE `product_pros_cons` ENABLE KEYS */;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `products`
--

DROP TABLE IF EXISTS `products`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `products` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `post_id` int(11) NOT NULL,
  `name` varchar(255) DEFAULT NULL,
  `image` varchar(255) DEFAULT NULL,
  `description` text DEFAULT NULL,
  `price` varchar(50) DEFAULT NULL,
  `rating` int(11) DEFAULT NULL,
  `buyLink` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `post_id` (`post_id`),
  CONSTRAINT `products_ibfk_1` FOREIGN KEY (`post_id`) REFERENCES `posts` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=127 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `products`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
/*!40000 ALTER TABLE `products` DISABLE KEYS */;
INSERT INTO `products` VALUES
(62,5,'Xiaomi 15 Ultra','https://mobilebuzzbd.com/wp-content/uploads/2025/03/Xiaomi-15-Ultra-Silver-Chrome.jpg','Specifications:\n\n    Network and Connectivity: 5G, Wi-Fi 7, Bluetooth 6.0, NFC, Infrared port.[1]\n\n    Cameras:\n\n        Rear: 50MP wide (1-inch sensor), 50MP ultrawide, 50MP telephoto (3x optical zoom), 200MP periscope telephoto (4.3x optical zoom).[1]\n\n        Front: 32MP.[1]\n\n    Display: 6.73-inch LTPO AMOLED, 120Hz, 1440 x 3200 pixels.[1]\n\n    Processor: Qualcomm Snapdragon 8 Elite.[1]\n\n    Battery: 5410mAh (international), 6000mAh (China), 90W wired charging, 80W wireless charging.[1]\n\n    RAM/ROM Variants: 12GB/256GB, 16GB/512GB, 16GB/1TB.[1]\n\n    USB Type/Storage Type: USB Type-C, UFS 4.1.[1]\n\nReviews:\n\nThe Xiaomi 15 Ultra has been lauded for its versatile camera system, particularly the new 200MP telephoto lens and the large 1-inch main sensor.[4] Some critics have pointed out that the phone can be quite large and heavy.','$1558',5,'https://www.aliexpress.us/item/3256807472171243.html?spm=a2g0o.productlist.main.1.708b1d2dj8pLGy&algo_pvid=a84d4410-0a15-4cb8-868a-5a0584caa806&algo_exp_id=a84d4410-0a15-4cb8-868a-5a0584caa806-0&pdp_ext_f=%7B%22order%22%3A%223%22%2C%22eval%22%3A%221%22%7D'),
(63,5,'Vivo X200 Ultra','https://www.mobiledokan.co/wp-content/uploads/2024/12/Vivo-X200-Ultra-Red.webp','Specifications:\n\n    Network and Connectivity: 5G, Wi-Fi 7, Bluetooth 5.4, NFC, Infrared port.[1]\n\n    Cameras:\n\n        Rear: 50MP wide (f/1.7, 35mm, 1/1.28\"), 50MP ultrawide, 200MP periscope telephoto (3.7x optical zoom).[2][3]\n\n        Front: 50MP (f/2.76, 14mm).[4]\n\n    Display: 6.82-inch LTPO AMOLED, 120Hz, 1440 x 3168 pixels.[1]\n\n    Processor: Qualcomm Snapdragon 8 Elite.[1]\n\n    Battery: 6000mAh, 90W wired charging, 40W wireless charging.[1]\n\n    RAM/ROM Variants: 12GB/256GB, 16GB/512GB, 16GB/1TB.[1]\n\n    USB Type/Storage Type: USB Type-C, UFS 4.1.[1]\n\nReviews:\n\nThe Vivo X200 Ultra has been praised for its exceptional camera system, particularly its impressive telephoto capabilities and vibrant display.[4] However, some reviewers have noted that its software, while feature-rich, can be overwhelming for some users.','$945',5,'https://s.click.aliexpress.com/e/_omoPyzT'),
(64,5,'Oppo Find X8 Ultra','https://mobilebuzzbd.com/wp-content/uploads/2025/05/oppo-find-x8-ultra-pure-white.jpg','Specifications:\n\n    Network and Connectivity: 5G, Wi-Fi 7, Bluetooth 5.4, NFC, Infrared port.[1]\n\n    Cameras:\n\n        Rear: 50MP wide (1-inch sensor), 50MP ultrawide, 50MP telephoto (3x optical zoom), 50MP periscope telephoto (6x optical zoom).[5]\n\n        Front: 32MP.[4]\n\n    Display: 6.82-inch LTPO AMOLED, 120Hz, 1440 x 3168 pixels.[1]\n\n    Processor: Qualcomm Snapdragon 8 Elite.[1]\n\n    Battery: 6100mAh, 100W wired charging, 50W wireless charging.[1]\n\n    RAM/ROM Variants: 12GB/256GB, 16GB/512GB, 16GB/1TB.[1]\n\n    USB Type/Storage Type: USB Type-C, UFS 4.1.[1]\n\nReviews:\n\nThe Oppo Find X8 Ultra has received rave reviews for its stunning camera performance, particularly its portrait mode and zoom capabilities.[3] The design has also been praised for its premium feel. The main drawback is its limited availability in many regions.[5]','$1,180.99',5,'https://www.ebay.com/itm/187131785221'),
(65,5,'iPhone 16 Pro Max','https://mascom.bw/wp-content/uploads/2024/12/apple-iphone-16-pro-128gb-black-titanium.webp','Specifications:\n\n    Network and Connectivity: 5G, Wi-Fi 7, Bluetooth 5.3, NFC, USB-C.[1]\n\n    Cameras:\n\n        Rear: 48MP main, 48MP ultrawide, 12MP telephoto (5x optical zoom).[1]\n\n        Front: 12MP.[1]\n\n    Display: 6.9-inch Super Retina XDR (OLED), 120Hz ProMotion.[1][5]\n\n    Processor: Apple A18 Pro.[1]\n\n    Battery: Up to 33 hours of video playback.[4]\n\n    RAM/ROM Variants: 8GB RAM with 256GB, 512GB, or 1TB storage.[1]\n\n    USB Type/Storage Type: USB-C.[1]\n\nReviews:\n\nThe iPhone 16 Pro Max is praised for its exceptional performance, vibrant display, and user-friendly camera system.[2] However, its high price and large size are common points of criticism.[1]','$1199',5,'https://www.apple.com/shop/buy-iphone/iphone-16-pro/6.9-inch-display-256gb-black-titanium-unlocked'),
(66,5,'Samsung Galaxy S25 Ultra','https://assets.gadgetandgear.com/upload/media/samsung-galaxy-s25-ultra-titanium-silver632.jpeg','Specifications:\n\n    Network and Connectivity: 5G, Wi-Fi 7, Bluetooth 5.4, NFC, USB-C.[1][5]\n\n    Cameras:\n\n        Rear: 200MP wide, 50MP ultrawide, 10MP telephoto (3x optical zoom), 50MP telephoto (5x optical zoom).[1]\n\n        Front: 12MP.[4]\n\n    Display: 6.9-inch Dynamic AMOLED 2X, 120Hz, 1440 x 3120 pixels.[2]\n\n    Processor: Snapdragon 8 Elite for Galaxy.[5]\n\n    Battery: 5000mAh, 45W wired charging.[1]\n\n    RAM/ROM Variants: 12GB RAM with 256GB, 512GB, or 1TB storage.[2][5]\n\n    USB Type/Storage Type: USB-C.[5]\n\nReviews:\n\nThe Galaxy S25 Ultra has been praised for its stunning display, versatile camera system, and the unique functionality of the S Pen.[4] Some reviewers have noted that the design, while refined, is still quite large.[1]\n\nPros:','$999',5,'https://amzn.to/4feSht3'),
(83,6,'Apple Watch Series 10','https://www.progresif.com/media/catalog/product/cache/a57e14b7b22013b5665a7323ba2dcb64/w/a/watchs10-silver-2_1.png','Specifications:\n\n    Network and Connectivity: 5G (Cellular model), Wi-Fi 6E, Bluetooth 5.4, NFC, UWB 2.\n\n    Health Sensors: Blood Oxygen, Electrical Heart Sensor (ECG), Temperature Sensing, Crash Detection, and a next-generation optical heart rate sensor for improved accuracy. Rumored to include non-invasive blood pressure monitoring.\n\n    Display: 46mm or 42mm Always-On LTPO OLED micro-LED display with up to 3000 nits peak brightness.\n\n    Processor: Apple S10 SiP with 64-bit dual-core processor.\n\n    Battery: Up to 18 hours of normal use; 36 hours in Low Power Mode. Fast charging support.\n\n    Compatibility: iPhone only.\n\nReviews:\n\nThe Apple Watch Series 10 is lauded for its polished and intuitive watchOS experience and the seamless way its health data integrates into the Apple Health ecosystem. The introduction of blood pressure monitoring has been hailed as a revolutionary feature for preventative health. However, its reliance on the iPhone ecosystem and its comparatively shorter battery life remain its primary drawbacks.','$386.10',5,'https://amzn.to/4l4agnn'),
(84,6,'Samsung Galaxy Watch 8','https://brotherselectronicsbd.com/image/cache/catalog/demo/Smart%20Watch/Samsung/Watch%208/Watch%208%202-800x800.jpg','Specifications:\n\n    Network and Connectivity: 5G (LTE model), Wi-Fi 6, Bluetooth 5.4, NFC.\n\n    Health Sensors: BioActive Sensor (Optical Heart Rate, Electrical Heart Signal, Bioelectrical Impedance Analysis for body composition), Temperature Sensor, Blood Pressure, and ECG.\n\n    Display: 1.47-inch (44mm) or 1.34-inch (40mm) Super AMOLED display with Sapphire Crystal glass.\n\n    Processor: Exynos W1000 dual-core processor.\n\n    Battery: Up to 40 hours of typical use. WPC-based wireless charging.\n\n    Compatibility: Android only.\n\nReviews:\n\nThe Galaxy Watch 8 receives high praise for its vibrant display and the unique, functional rotating bezel. Its body composition analysis remains a standout feature for fitness enthusiasts tracking their progress. While the Wear OS platform has improved significantly, some users note that the best experience is reserved for those with a Samsung smartphone.','$349',5,'https://amzn.to/3UahsTZ'),
(85,6,'Google Pixel Watch 3','https://adminapi.applegadgetsbd.com/storage/media/large/Pixel-Watch-3-45mm-Polished-Silver-6964.jpg','Specifications:\n\n    Network and Connectivity: 4G LTE (optional), Wi-Fi 6, Bluetooth 5.3, NFC.\n\n    Health Sensors: Multi-path optical heart rate sensor, SpO2, ECG, skin temperature sensor, cEDA for stress management.\n\n    Display: 1.47-inch AMOLED Always-on display with Corning Gorilla Glass Victus 2.\n\n    Processor: Exynos W1000 (3 nm), plus a new efficiency co-processor.\n\n    Battery: Up to 36 hours with always-on display. Fast USB-C charging.\n\n    Compatibility: Android and iOS (with some feature limitations on iOS).\n\nReviews:\n\nThe Pixel Watch 3 is celebrated for having the best Fitbit integration on the market, offering class-leading sleep tracking and stress management features. Its minimalist design is comfortable for all-day wear. The biggest criticisms are aimed at the battery life, which still lags behind competitors, and the prominent bezels that remain from previous generations.','$319',5,'https://amzn.to/3IPWTdg'),
(86,6,'Garmin Fenix 8','https://www.garmin.com.my/m/my/g/products/fenix-8-amoled-43-gold-cf-lg.jpg','Specifications:\n\n    Network and Connectivity: Wi-Fi, Bluetooth, ANT+.\n\n    Health Sensors: Wrist-based Heart Rate with Pulse Ox, Respiration, Stress, Advanced Sleep Monitoring, Body Battery Energy Monitor, Multi-band GNSS for superior GPS accuracy.\n\n    Display: 1.4-inch sunlight-visible, transflective memory-in-pixel (MIP) display, with a solar-charging lens.\n\n    Processor: Custom Garmin chipset optimized for efficiency.\n\n    Battery: Up to 28 days in smartwatch mode; up to 40 days with solar charging.\n\n    Compatibility: Android and iOS.\n\nReviews:\n\nThe Fenix 8 is unmatched in its fitness tracking capabilities, GPS accuracy, and battery life. Its new Training Readiness and Morning Report features provide actionable insights for athletes to optimize their performance. It is not a typical smartwatch; its display is not as vibrant, and its app ecosystem is limited. However, for its target audience, it is practically perfect.','$1,099.99',5,'https://amzn.to/3H2CVvf'),
(102,7,'ASUS ROG Phone 9 Pro','https://dazzle.sgp1.cdn.digitaloceanspaces.com/24000/Asus-ROG-Phone-9-pro-Phantom-Black.png','Specifications:\n\n    Display: 6.78-inch Samsung AMOLED, 165Hz refresh rate, 2500 nits peak brightness, LTPO (1-165Hz).\n\n    Processor: Qualcomm Snapdragon 8 Elite (overclocked edition).\n\n    RAM/ROM Variants: 18GB/512GB, 24GB/1TB.\n\n    Storage Type: UFS 4.1.\n\n    Battery: 6,500mAh dual-cell battery with 80W HyperCharge fast charging.\n\n    Cameras: 50MP Main (Sony IMX989), 13MP Ultrawide, 32MP Telephoto.\n\n    Network and Connectivity: 5G, Wi-Fi 7, Bluetooth 5.4, NFC.\n\n    USB: Dual USB-C ports (side-mounted and bottom).\n\n    Special Gaming Features: AeroActive Cooler X accessory port, ultrasonic AirTrigger shoulder buttons, advanced haptic feedback system, Armoury Crate performance software.\n\nReviews:\n\nThe ROG Phone 9 Pro is hailed as the pinnacle of mobile gaming hardware. Reviewers unanimously praise its best-in-class performance, ultra-responsive controls, and ingenious cooling solution that prevents thermal throttling during long sessions. Its bulky design and gamer-focused aesthetic, however, mean it isn\'t for everyone, and its camera system, while capable, doesn\'','$1599.99',5,'https://amzn.to/3UGSJa5'),
(103,7,'Nubia RedMagic 10 Pro','https://images.techeblog.com/wp-content/uploads/2024/11/14063524/nubia-redmagic-10-pro-plus-gaming-smartphone-reveal-1.jpg','Specifications:\n\n    Display: 6.8-inch BOE Q9+ AMOLED, 144Hz refresh rate, under-display camera for a true full-screen experience.\n\n    Processor: Qualcomm Snapdragon 8 Elite.\n\n    RAM/ROM Variants: 12GB/256GB, 16GB/512GB, 24GB/1TB.\n\n    Storage Type: UFS 4.1.\n\n    Battery: 6,000mAh battery with 120W ultra-fast charging.\n\n    Cameras: 50MP Main, 8MP Ultrawide, 2MP Macro.\n\n    Network and Connectivity: 5G, Wi-Fi 7, Bluetooth 5.4, NFC.\n\n    USB: USB-C with DisplayPort out.\n\n    Special Gaming Features: Built-in 22,000 RPM turbofan cooling system, 520Hz capacitive shoulder triggers, Red Core 2 Pro gaming chip, customizable RGB lighting.\n\nReviews:\n\nThe RedMagic 10 Pro is lauded for its uncompromising approach to cooling and performance. The built-in fan is a game-changer, allowing the processor to run at peak speeds for longer than any passively cooled phone. While its software is less polished than mainstream flagships and its camera system is basic, it offers arguably the best performance-per-dollar for pure gamers.','$899',5,'https://amzn.to/4lXIvy5'),
(104,7,'iPhone 16 Pro Max','https://mascom.bw/wp-content/uploads/2024/12/apple-iphone-16-pro-128gb-black-titanium.webp','Specifications:\n\n    Display: 6.9-inch Super Retina XDR (OLED) with 120Hz ProMotion technology.\n\n    Processor: Apple A18 Pro.\n\n    RAM/ROM Variants: 8GB/256GB, 8GB/512GB, 8GB/1TB.\n\n    Storage Type: NVMe.\n\n    Battery: Estimated 4,800mAh with improved efficiency for all-day use.\n\n    Cameras: 48MP Main, 48MP Ultrawide, 12MP Telephoto (5x optical zoom).\n\n    Network and Connectivity: 5G, Wi-Fi 7, Bluetooth 5.3, NFC.\n\n    USB: USB-C (with potential for Thunderbolt speeds).\n\n    Special Gaming Features: Class-leading A18 Pro GPU with hardware-accelerated ray tracing, access to the highly optimized App Store and Apple Arcade, excellent haptic engine.\n\nReviews:\n\nThe iPhone 16 Pro Max is praised for its sheer efficiency and power. Games on the App Store are incredibly well-optimized, resulting in a smooth, stable, and graphically impressive experience every time. It lacks the dedicated gaming hardware of its rivals, but for many, the combination of a top-tier camera, OS, and stellar gaming performance makes it the perfect all-in-one device.','$1199',5,'https://www.apple.com/shop/buy-iphone/iphone-16-pro'),
(105,7,'Samsung Galaxy S25 Ultra','https://assets.gadgetandgear.com/upload/media/samsung-galaxy-s25-ultra-titanium-silver632.jpeg','Specifications:\n\n    Display: 6.9-inch Dynamic AMOLED 2X, 120Hz adaptive refresh rate, 3000 nits peak brightness.\n\n    Processor: Snapdragon 8 Elite for Galaxy.\n\n    RAM/ROM Variants: 12GB/256GB, 16GB/512GB, 16GB/1TB.\n\n    Storage Type: UFS 4.1.\n\n    Battery: 5,000mAh battery with 45W Super Fast Charging.\n\n    Cameras: 200MP Main, 50MP Ultrawide, 10MP Telephoto (3x), 50MP Telephoto (5x).\n\n    Network and Connectivity: 5G, Wi-Fi 7, Bluetooth 5.4, NFC.\n\n    USB: USB-C.\n\n    Special Gaming Features: Massive vapor chamber cooling system, Game Booster software with performance management, AI-based resource allocation for games.\n\nReviews:\n\nThe S25 Ultra is celebrated as a master of all trades. For gamers, its stunningly bright and vibrant AMOLED screen is a major highlight. The \"Snapdragon for Galaxy\" chip provides a sustained performance boost, and its vapor chamber is one of the most effective cooling solutions in a non-gaming phone. The extensive Game Booster software allows for deep customization of the gaming experience.',' $949.99',4,'https://amzn.to/3UbEREK'),
(106,7,'OnePlus 13','https://adminapi.applegadgetsbd.com/storage/media/large/OnePlus-13-5G-Midnight-Ocean-1459.jpg','Specifications:\n\n    Display: 6.82-inch \"Super Fluid\" LTPO 4.0 AMOLED, 120Hz refresh rate.\n\n    Processor: Qualcomm Snapdragon 8 Elite.\n\n    RAM/ROM Variants: 16GB/256GB, 16GB/512GB, 24GB/1TB.\n\n    Storage Type: UFS 4.1.\n\n    Battery: 5,500mAh battery with 150W SUPERVOOC charging.\n\n    Cameras: Hasselblad Triple-camera system (50MP Wide, 50MP Ultrawide, 64MP 3x Periscope).\n\n    Network and Connectivity: 5G, Wi-Fi 7, Bluetooth 5.4, NFC.\n\n    USB: USB-C 3.2.\n\n    Special Gaming Features: HyperBoost Gaming Engine for stabilizing frame rates, advanced haptic motor, industry-leading charging speeds.\n\nReviews:\n\nThe OnePlus 13 is the \"understated powerhouse.\" Reviewers love its clean OxygenOS software and the sheer speed of its charging technology, which can get you back in the game in minutes. While it lacks dedicated triggers, its performance is on par with the best, and its camera system, co-developed with Hasselblad, is a significant step up from dedicated gaming phones, offering a better all-around balance.','$879.87',4,'https://amzn.to/3HhYIit'),
(122,8,'Samsung Galaxy A56','https://techmarkit.co.za/cdn/shop/files/Samsung_a56-black.jpg?v=1744632485','Specifications:\n\n    Display: 6.5-inch Super AMOLED, 120Hz refresh rate, 1200 nits peak brightness.\n\n    Processor: Samsung Exynos 1580 or MediaTek Dimensity 8300.\n\n    RAM/ROM Variants: 6GB/128GB, 8GB/256GB.\n\n    Storage Type: UFS 3.1.\n\n    Battery: 5,000mAh battery with 25W fast charging.\n\n    Cameras: 50MP Main with OIS, 12MP Ultrawide, 5MP Macro, 32MP Front.\n\n    Network and Connectivity: 5G, Wi-Fi 6, Bluetooth 5.4, NFC.\n\n    USB: USB-C 2.0.\n\n    Noteworthy Features: IP67 water and dust resistance, in-display fingerprint sensor, 4 years of OS updates.\n\nReviews:\n\nThe Galaxy A56 is praised for its best-in-class AMOLED display and dependable, versatile camera system that produces vibrant, social-media-ready photos. Samsung\'s One UI is packed with features, and the promise of long-term software support is a major selling point. However, its performance, while smooth for daily use, isn\'t the fastest in its class, and the charging speed is slower than its Chinese rivals.','$360',5,'https://amzn.to/3HCxjrJ'),
(123,8,'OnePlus 13R','https://rmtibd.com/wp-content/uploads/2025/02/oneplus-13r-5g-astral-trail.jpg','Specifications:\n\n    Display: 6.74-inch \"Super Fluid\" LTPO AMOLED, 120Hz adaptive refresh rate.\n\n    Processor: Qualcomm Snapdragon 8s Gen 2.\n\n    RAM/ROM Variants: 8GB/128GB, 12GB/256GB.\n\n    Storage Type: UFS 4.0.\n\n    Battery: 5,500mAh battery with 100W SUPERVOOC fast charging.\n\n    Cameras: 50MP Main (Sony IMX890 with OIS), 8MP Ultrawide, 2MP Macro, 16MP Front.\n\n    Network and Connectivity: 5G, Wi-Fi 7, Bluetooth 5.4, NFC.\n\n    USB: USB-C 2.0.\n\n    Noteworthy Features: Alert Slider, clean OxygenOS software, flagship-grade cooling system.\n\nReviews:\n\nThe OnePlus 13R is the undisputed performance champion of the mid-range. Reviewers are blown away by its fluid performance in demanding games and the sheer convenience of its 100W charging, which can fill the battery in under 30 minutes. Its main camera is excellent, but the secondary ultrawide and macro lenses are a noticeable step down','$499.99',5,'https://amzn.to/4mkOMnS'),
(124,8,'Nothing Phone (3a) Pro','https://mobilebuzzbd.com/wp-content/uploads/2025/03/Nothing-Phone-3a-Pro.jpg','Specifications:\n\n    Display: 6.6-inch Flexible OLED, 120Hz refresh rate, 1500 nits peak brightness.\n\n    Processor: Snapdragon 7+ Gen 3.\n\n    RAM/ROM Variants: 8GB/128GB, 12GB/256GB.\n\n    Storage Type: UFS 3.1.\n\n    Battery: 5,000mAh battery with 45W wired charging and 15W wireless charging.\n\n    Cameras: 50MP Main with OIS, 50MP Ultrawide, 32MP Front.\n\n    Network and Connectivity: 5G, Wi-Fi 6, Bluetooth 5.3, NFC.\n\n    USB: USB-C 2.0.\n\n    Noteworthy Features: Unique transparent design with Glyph Interface, Nothing OS, wireless charging support.\n\nReviews:\n\nThe Nothing Phone (3a) Pro is celebrated as a stylish and incredibly well-balanced choice. Its clean software is fast and free of bloatware, and the dual 50MP camera setup is the best in its class for ultrawide photography. The addition of wireless charging is a huge plus in this segment. While not the absolute performance leader, its capable processor handles everything smoothly, and the Glyph Interface remains a useful and unique feature.','$532.00',5,'https://amzn.to/4lzDY47'),
(125,8,'Google Pixel 9a','https://m.media-amazon.com/images/I/71OA-qXBpSL._UF1000,1000_QL80_.jpg','Specifications:\n\n    Display: 6.2-inch OLED, 90Hz refresh rate.\n\n    Processor: Google Tensor G4.\n\n    RAM/ROM Variants: 8GB/128GB.\n\n    Storage Type: UFS 3.1.\n\n    Battery: 4,500mAh battery with 20W wired and wireless charging.\n\n    Cameras: 64MP Main with OIS, 13MP Ultrawide, 13MP Front.\n\n    Network and Connectivity: 5G, Wi-Fi 6E, Bluetooth 5.3, NFC.\n\n    USB: USB-C 3.1.\n\n    Noteworthy Features: Best-in-class computational photography, stock Android experience, unique AI features like Magic Eraser.\n\nReviews:\n\nThe Pixel 9a\'s camera is, unsurprisingly, its main selling point, with reviewers calling it the best point-and-shoot camera under $600. The clean software and exclusive AI features provide a user experience unlike any other Android phone. However, its 90Hz display feels a step behind the 120Hz competition, and the Tensor chip excels at AI tasks but can lag in raw gaming performance compared to Snapdragon rivals.','$499.00',5,'https://amzn.to/4fIDV4w'),
(126,8,'iPhone 16','https://www.machines.com.my/cdn/shop/files/iPhone_16_Teal_PDP_Image_Position_1a_Teal_Colour__MY-EN.jpg?v=1725955293','Specifications:\n\n    Display: 6.1-inch Super Retina XDR (OLED), 60Hz refresh rate.\n\n    Processor: Apple A17 Bionic (a variant of the A17 Pro).\n\n    RAM/ROM Variants: 6GB/128GB, 6GB/256GB, 6GB/512GB.\n\n    Storage Type: NVMe.\n\n    Battery: Estimated 3,400mAh with excellent standby time.\n\n    Cameras: 48MP Main (from iPhone 15 Pro), 12MP Ultrawide, 12MP Front.\n\n    Network and Connectivity: 5G, Wi-Fi 6E, Bluetooth 5.3, NFC.\n\n    USB: USB-C.\n\n    Noteworthy Features: Premium build materials, iOS ecosystem with long-term updates, top-tier video recording capabilities.\n\nReviews:\n\nThe iPhone 16 is praised for its flawless performance and premium feel. The upgraded 48MP main camera is a huge leap forward, bringing Pro-level detail to the standard model. The user experience is incredibly smooth, and its video recording remains the best in its class. The biggest criticism is aimed at the 60Hz display, which feels dated compared to every other phone on this list.','$519.99',5,'https://amzn.to/45jIMFN');
/*!40000 ALTER TABLE `products` ENABLE KEYS */;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Dumping routines for database 'u428963794_shophentic'
--
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*M!100616 SET NOTE_VERBOSITY=@OLD_NOTE_VERBOSITY */;

-- Dump completed on 2026-05-20 16:43:00
