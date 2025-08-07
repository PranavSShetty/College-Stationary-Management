-- MySQL Administrator dump 1.4
--
-- ------------------------------------------------------
-- Server version	4.1.13-nt


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8 */;

/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;


--
-- Create schema collegemanangent
--

CREATE DATABASE /*!32312 IF NOT EXISTS*/ collegemanangent;
USE collegemanangent;

--
-- Table structure for table `collegemanangent`.`faculty`
--

DROP TABLE IF EXISTS `faculty`;
CREATE TABLE `faculty` (
  `name` varchar(50) default NULL,
  `dept` varchar(50) default NULL,
  `email` varchar(50) default NULL,
  `password` varchar(50) default NULL,
  `phone` varchar(50) default NULL,
  `id` int(11) NOT NULL auto_increment,
  PRIMARY KEY  (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `collegemanangent`.`faculty`
--

/*!40000 ALTER TABLE `faculty` DISABLE KEYS */;
INSERT INTO `faculty` (`name`,`dept`,`email`,`password`,`phone`,`id`) VALUES 
 ('ravi','CSE','ravishkumarkl@gmail.com','ravi123','9965852585',3),
 ('ramesh','ISE','ramesh@gmail.com','ramesh123','9632257841',5);
/*!40000 ALTER TABLE `faculty` ENABLE KEYS */;


--
-- Table structure for table `collegemanangent`.`login`
--

DROP TABLE IF EXISTS `login`;
CREATE TABLE `login` (
  `username` varchar(50) default NULL,
  `password` varchar(50) default NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `collegemanangent`.`login`
--

/*!40000 ALTER TABLE `login` DISABLE KEYS */;
INSERT INTO `login` (`username`,`password`) VALUES 
 ('admin','password');
/*!40000 ALTER TABLE `login` ENABLE KEYS */;


--
-- Table structure for table `collegemanangent`.`request`
--

DROP TABLE IF EXISTS `request`;
CREATE TABLE `request` (
  `itemname` varchar(50) default NULL,
  `quantity` varchar(50) default NULL,
  `purpose` varchar(50) default NULL,
  `item_status` varchar(50) default 'pending',
  `id` int(11) NOT NULL auto_increment,
  `dept` varchar(50) default 'pending',
  `sender` varchar(50) default 'pending',
  `dispatchstatus` varchar(50) default 'pending',
  `receivedstatus` varchar(50) default 'pending',
  PRIMARY KEY  (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;


--
-- Dumping data for table `collegemanangent`.`request`
--

/*!40000 ALTER TABLE `request` DISABLE KEYS */;
INSERT INTO `request` (`itemname`,`quantity`,`purpose`,`item_status`,`id`,`dept`,`sender`,`dispatchstatus`,`receivedstatus`) VALUES 
 ('leds','10','lab','Accepted',2,'CSE','ravishkumarkl@gmail.com','Arrived','Not yet Received'),
 ('registers','100','lab purpose','Accepted',3,'CSE','ravishkumarkl@gmail.com','Dispatched','Received'),
 ('keyboard','10','for IS Lab','Accepted',4,'ISE','ramesh@gmail.com','Arrived','Not yet Received');
/*!40000 ALTER TABLE `request` ENABLE KEYS */;
DELIMITER $$

CREATE PROCEDURE process_order(IN request_id INT)
BEGIN
  DECLARE item_exists INT;

  -- Check if the item exists in the product table
  SELECT COUNT(*) INTO item_exists FROM product WHERE pname = (SELECT itemname FROM request WHERE id = request_id);

  IF item_exists > 0 THEN
    -- Update request status
    UPDATE request 
    SET item_status = 'approved', dispatchstatus = 'dispatched' 
    WHERE id = request_id;
  ELSE
    -- If the item does not exist, update status to 'rejected'
    UPDATE request 
    SET item_status = 'rejected', dispatchstatus = 'not available' 
    WHERE id = request_id;
  END IF;

END$$

DELIMITER ;

-- Trigger
DELIMITER $$

CREATE TRIGGER update_dispatch_status
AFTER UPDATE ON request
FOR EACH ROW
BEGIN
  IF NEW.dispatchstatus = 'dispatched' THEN
    UPDATE request
    SET item_status = 'completed'
    WHERE id = NEW.id;
  END IF;
END$$

DELIMITER ;
/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
