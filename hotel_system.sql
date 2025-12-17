-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Dec 17, 2025 at 04:54 PM
-- Server version: 10.4.32-MariaDB
-- PHP Version: 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `hotel_system`
--

-- --------------------------------------------------------

--
-- Table structure for table `cancellations`
--

CREATE TABLE `cancellations` (
  `id` int(11) NOT NULL,
  `reservation_id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `reason` text NOT NULL,
  `request_date` timestamp NOT NULL DEFAULT current_timestamp(),
  `status` varchar(20) DEFAULT 'Pending'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `notifications`
--

CREATE TABLE `notifications` (
  `id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `message` text NOT NULL,
  `type` varchar(50) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `is_read` tinyint(1) DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `notifications`
--

INSERT INTO `notifications` (`id`, `user_id`, `message`, `type`, `created_at`, `is_read`) VALUES
(239, 15, 'Hello Rance Rocreo,\n\nWelcome to 555 Hotel! Your account has been created successfully.\nYou can now book rooms, enjoy promos, and manage your reservations.\n\nWe look forward to serving you!', 'Welcome', '2025-12-14 00:39:14', 0),
(240, 15, 'Hello Rance R.,\n\nYour account information has been successfully updated.\n\n- 555 Hotel', 'Profile Updated', '2025-12-14 00:40:46', 0),
(241, 2, '<html><body style=\'font-family:Segoe UI;\'><h2 style=\'color:#003366;\'>555 Hotel Final Payment Receipt</h2><p><b>Reservation ID:</b> 150<br/><b>Name:</b> STAFF<br/><b>Rooms:</b> None<br/><b>Dates:</b> 2025-12-14 - 2025-12-15</p><p><b>Total:</b> ₱16000.00<br/><b>Payment Option:</b> Full<br/><b>Payment Method:</b> PayPal<br/><b>Status:</b> Fully Paid</p></body></html>', 'Final Payment Receipt', '2025-12-14 00:50:25', 0),
(242, 2, '<html><body style=\'font-family:Segoe UI;\'><h2 style=\'color:#003366;\'>555 Hotel Final Payment Receipt</h2><p><b>Reservation ID:</b> 150<br/><b>Name:</b> STAFF<br/><b>Rooms:</b> None<br/><b>Dates:</b> 2025-12-14 - 2025-12-15</p><p><b>Total:</b> ₱16000.00<br/><b>Payment Option:</b> Full<br/><b>Payment Method:</b> PayPal<br/><b>Status:</b> Fully Paid</p></body></html>', 'Final Payment Receipt', '2025-12-14 00:50:33', 0),
(243, 2, 'Cancellation Accepted - 555 Hotel\n-----------------------------------\nReservation ID: 150\nReason: find better\n\nYour cancellation request has been approved.\nWe will process your refund shortly.\n\nWe hope to serve you again in the future.', 'Cancellation Accepted', '2025-12-14 00:53:15', 0),
(244, 2, 'Reservation #150 is now Refund Processing', 'Refund Update', '2025-12-14 00:54:57', 0),
(245, 2, 'Reservation #150 is now Refund Confirmed', 'Refund Update', '2025-12-14 00:55:24', 0),
(246, 1, '<html><body style=\'font-family:Segoe UI;\'><h2 style=\'color:#003366;\'>555 Hotel Final Payment Receipt</h2><p><b>Reservation ID:</b> 151<br/><b>Name:</b> ADMIN<br/><b>Rooms:</b> None<br/><b>Dates:</b> 2025-12-20 - 2025-12-21</p><p><b>Total:</b> ₱4800.00<br/><b>Payment Option:</b> Full<br/><b>Payment Method:</b> Card<br/><b>Status:</b> Fully Paid</p></body></html>', 'Final Payment Receipt', '2025-12-14 00:58:39', 0),
(247, 1, '<html><body style=\'font-family:Segoe UI;\'><h2 style=\'color:#003366;\'>555 Hotel Final Payment Receipt</h2><p><b>Reservation ID:</b> 151<br/><b>Name:</b> ADMIN<br/><b>Rooms:</b> None<br/><b>Dates:</b> 2025-12-20 - 2025-12-21</p><p><b>Total:</b> ₱4800.00<br/><b>Payment Option:</b> Full<br/><b>Payment Method:</b> Card<br/><b>Status:</b> Fully Paid</p></body></html>', 'Final Payment Receipt', '2025-12-14 00:58:44', 0),
(248, 15, '<html><body style=\'font-family:Segoe UI;\'><h2 style=\'color:#003366;\'>555 Hotel Final Payment Receipt</h2><p><b>Reservation ID:</b> 152<br/><b>Name:</b> Rance R.<br/><b>Rooms:</b> None<br/><b>Dates:</b> 2025-12-14 - 2025-12-15</p><p><b>Total:</b> ₱48200.00<br/><b>Payment Option:</b> Full<br/><b>Payment Method:</b> GCash<br/><b>Status:</b> Fully Paid</p></body></html>', 'Final Payment Receipt', '2025-12-14 01:05:54', 0),
(249, 15, '<html><body style=\'font-family:Segoe UI;\'><h2 style=\'color:#003366;\'>555 Hotel Final Payment Receipt</h2><p><b>Reservation ID:</b> 152<br/><b>Name:</b> Rance R.<br/><b>Rooms:</b> None<br/><b>Dates:</b> 2025-12-14 - 2025-12-15</p><p><b>Total:</b> ₱48200.00<br/><b>Payment Option:</b> Full<br/><b>Payment Method:</b> GCash<br/><b>Status:</b> Fully Paid</p></body></html>', 'Final Payment Receipt', '2025-12-14 01:06:00', 0),
(250, 15, 'Cancellation Accepted - 555 Hotel\n-----------------------------------\nReservation ID: 152\nReason: qwdwadaw\n\nYour cancellation request has been approved.\nWe will process your refund shortly.\n\nWe hope to serve you again in the future.', 'Cancellation Accepted', '2025-12-14 01:06:31', 0),
(251, 1, '<html><body style=\'font-family:Segoe UI;\'><h2 style=\'color:#003366;\'>555 Hotel Final Payment Receipt</h2><p><b>Reservation ID:</b> 153<br/><b>Name:</b> ADMIN<br/><b>Rooms:</b> None<br/><b>Dates:</b> 2025-12-14 - 2025-12-15</p><p><b>Total:</b> ₱50800.00<br/><b>Payment Option:</b> Full<br/><b>Payment Method:</b> GCash<br/><b>Status:</b> Fully Paid</p></body></html>', 'Final Payment Receipt', '2025-12-14 01:11:10', 0),
(252, 1, '<html><body style=\'font-family:Segoe UI;\'><h2 style=\'color:#003366;\'>555 Hotel Final Payment Receipt</h2><p><b>Reservation ID:</b> 153<br/><b>Name:</b> ADMIN<br/><b>Rooms:</b> None<br/><b>Dates:</b> 2025-12-14 - 2025-12-15</p><p><b>Total:</b> ₱50800.00<br/><b>Payment Option:</b> Full<br/><b>Payment Method:</b> GCash<br/><b>Status:</b> Fully Paid</p></body></html>', 'Final Payment Receipt', '2025-12-14 01:11:16', 0),
(253, 1, '<html><body style=\'font-family:Segoe UI;\'><h2 style=\'color:#003366;\'>555 Hotel 50% Down Reservation Receipt</h2><p><b>Reservation ID:</b> 154<br/><b>Name:</b> ADMIN<br/><b>Rooms:</b> None<br/><b>Dates:</b> 2025-12-15 - 2025-12-16</p><p><b>Total:</b> ₱1300.00<br/><b>Payment Option:</b> 50%<br/><b>Payment Method:</b> GCash<br/><b>To Pay:</b> ₱650.00</p><p><b>Payment Channels:</b><br/>- Card: Reference # TXN-87456321<br/>- Scan for QR<br/><img src=\'file:/C:/Users/User/eclipse-workspace/Hotel%20Reservation%20Management%20System/bin/images/qr.png\' width=\'120\' height=\'120\'/></p></body></html>', 'Initial Payment Receipt', '2025-12-14 01:11:54', 0),
(254, 1, '<html><body style=\'font-family:Segoe UI;\'><h2 style=\'color:#003366;\'>555 Hotel 50% Down Reservation Receipt</h2><p><b>Reservation ID:</b> 154<br/><b>Name:</b> ADMIN<br/><b>Rooms:</b> None<br/><b>Dates:</b> 2025-12-15 - 2025-12-16</p><p><b>Total:</b> ₱1300.00<br/><b>Payment Option:</b> 50%<br/><b>Payment Method:</b> GCash<br/><b>To Pay:</b> ₱650.00</p><p><b>Payment Channels:</b><br/>- Card: Reference # TXN-87456321<br/>- Scan for QR<br/><img src=\'file:/C:/Users/User/eclipse-workspace/Hotel%20Reservation%20Management%20System/bin/images/qr.png\' width=\'120\' height=\'120\'/></p><p style=\'color:red;\'>Note: Remaining balance must be paid before check-in (2025-12-15) to avoid cancellation.</p></body></html>', 'Balance Reminder', '2025-12-14 01:12:01', 0),
(255, 1, '<html><body style=\'font-family:Segoe UI;\'><h2 style=\'color:#003366;\'>555 Hotel Final Payment Receipt</h2><p><b>Reservation ID:</b> 154<br/><b>Name:</b> ADMIN<br/><b>Rooms:</b> None<br/><b>Dates:</b> 2025-12-15 - 2025-12-16</p><p><b>Total:</b> ₱1300.00<br/><b>Payment Option:</b> Full<br/><b>Payment Method:</b> GCash<br/><b>Status:</b> Fully Paid</p></body></html>', 'Final Payment Receipt', '2025-12-14 01:12:05', 0),
(256, 1, '<html><body style=\'font-family:Segoe UI;\'><h2 style=\'color:#003366;\'>555 Hotel Final Payment Receipt</h2><p><b>Reservation ID:</b> 154<br/><b>Name:</b> ADMIN<br/><b>Rooms:</b> None<br/><b>Dates:</b> 2025-12-15 - 2025-12-16</p><p><b>Total:</b> ₱1300.00<br/><b>Payment Option:</b> Full<br/><b>Payment Method:</b> GCash<br/><b>Status:</b> Fully Paid</p></body></html>', 'Final Payment Receipt', '2025-12-14 01:12:39', 0),
(257, 1, '<html><body style=\'font-family:Segoe UI;\'><h2 style=\'color:#003366;\'>555 Hotel Final Payment Receipt</h2><p><b>Reservation ID:</b> 154<br/><b>Name:</b> ADMIN<br/><b>Rooms:</b> None<br/><b>Dates:</b> 2025-12-15 - 2025-12-16</p><p><b>Total:</b> ₱1300.00<br/><b>Payment Option:</b> Full<br/><b>Payment Method:</b> GCash<br/><b>Status:</b> Fully Paid</p></body></html>', 'Final Payment Receipt', '2025-12-14 01:12:48', 0),
(258, 1, '<html><body style=\'font-family:Segoe UI;\'><h2 style=\'color:#003366;\'>555 Hotel Final Payment Receipt</h2><p><b>Reservation ID:</b> 155<br/><b>Name:</b> ADMIN<br/><b>Rooms:</b> None<br/><b>Dates:</b> 2025-12-14 - 2025-12-15</p><p><b>Total:</b> ₱46800.00<br/><b>Payment Option:</b> Full<br/><b>Payment Method:</b> GCash<br/><b>Status:</b> Fully Paid</p></body></html>', 'Final Payment Receipt', '2025-12-14 01:14:43', 0),
(259, 1, '<html><body style=\'font-family:Segoe UI;\'><h2 style=\'color:#003366;\'>555 Hotel Final Payment Receipt</h2><p><b>Reservation ID:</b> 155<br/><b>Name:</b> ADMIN<br/><b>Rooms:</b> None<br/><b>Dates:</b> 2025-12-14 - 2025-12-15</p><p><b>Total:</b> ₱46800.00<br/><b>Payment Option:</b> Full<br/><b>Payment Method:</b> GCash<br/><b>Status:</b> Fully Paid</p></body></html>', 'Final Payment Receipt', '2025-12-14 01:14:48', 0),
(260, 1, '<html><body style=\'font-family:Segoe UI;\'><h2 style=\'color:#003366;\'>555 Hotel Final Payment Receipt</h2><p><b>Reservation ID:</b> 156<br/><b>Name:</b> ADMIN<br/><b>Rooms:</b> None<br/><b>Dates:</b> 2025-12-14 - 2025-12-15</p><p><b>Total:</b> ₱4000.00<br/><b>Payment Option:</b> Full<br/><b>Payment Method:</b> GCash<br/><b>Status:</b> Fully Paid</p></body></html>', 'Final Payment Receipt', '2025-12-14 01:15:03', 0),
(261, 1, '<html><body style=\'font-family:Segoe UI;\'><h2 style=\'color:#003366;\'>555 Hotel Final Payment Receipt</h2><p><b>Reservation ID:</b> 156<br/><b>Name:</b> ADMIN<br/><b>Rooms:</b> None<br/><b>Dates:</b> 2025-12-14 - 2025-12-15</p><p><b>Total:</b> ₱4000.00<br/><b>Payment Option:</b> Full<br/><b>Payment Method:</b> GCash<br/><b>Status:</b> Fully Paid</p></body></html>', 'Final Payment Receipt', '2025-12-14 01:15:09', 0),
(262, 1, 'Dear ADMIN,\n\nThank you for reviewing your booking #156.\nRoom Type ID: 3\nRating: 4\nComment: \n\nWe appreciate your feedback!', 'Review Submitted', '2025-12-14 01:18:42', 0),
(263, 1, 'Dear ADMIN,\n\nThank you for reviewing your booking #155.\nRoom Type ID: 1\nRating: 1\nComment: \n\nWe appreciate your feedback!', 'Review Submitted', '2025-12-14 01:19:48', 0),
(264, 1, 'Hello ADMIN 123,\n\nYour account information has been successfully updated.\n\n- 555 Hotel', 'Profile Updated', '2025-12-14 01:20:56', 0),
(265, 1, 'Hello ADMIN 123,\n\nYour account information has been successfully updated.\n\n- 555 Hotel', 'Profile Updated', '2025-12-14 01:22:43', 0),
(266, 1, '<html><body style=\'font-family:Segoe UI;\'><h2 style=\'color:#003366;\'>555 Hotel Final Payment Receipt</h2><p><b>Reservation ID:</b> 157<br/><b>Name:</b> ADMIN 123<br/><b>Rooms:</b> None<br/><b>Dates:</b> 2025-12-14 - 2025-12-15</p><p><b>Total:</b> ₱8000.00<br/><b>Payment Option:</b> Full<br/><b>Payment Method:</b> PayMaya<br/><b>Status:</b> Fully Paid</p></body></html>', 'Final Payment Receipt', '2025-12-14 02:16:25', 0),
(267, 1, '<html><body style=\'font-family:Segoe UI;\'><h2 style=\'color:#003366;\'>555 Hotel Final Payment Receipt</h2><p><b>Reservation ID:</b> 157<br/><b>Name:</b> ADMIN 123<br/><b>Rooms:</b> None<br/><b>Dates:</b> 2025-12-14 - 2025-12-15</p><p><b>Total:</b> ₱8000.00<br/><b>Payment Option:</b> Full<br/><b>Payment Method:</b> PayMaya<br/><b>Status:</b> Fully Paid</p></body></html>', 'Final Payment Receipt', '2025-12-14 02:16:34', 0),
(268, 1, 'Dear ADMIN 123,\n\nThank you for reviewing your booking #157.\nRoom Type ID: 3\nRating: 2\nComment: \n\nWe appreciate your feedback!', 'Review Submitted', '2025-12-14 02:18:00', 0);

-- --------------------------------------------------------

--
-- Table structure for table `payments`
--

CREATE TABLE `payments` (
  `id` int(11) NOT NULL,
  `reservation_id` int(11) NOT NULL,
  `amount` decimal(10,2) NOT NULL,
  `method` varchar(50) DEFAULT NULL,
  `details` text DEFAULT NULL,
  `payment_date` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `payments`
--

INSERT INTO `payments` (`id`, `reservation_id`, `amount`, `method`, `details`, `payment_date`) VALUES
(219, 155, 46800.00, 'GCash', 'QR Code', '2025-12-14 01:14:43'),
(220, 155, 46800.00, 'GCash', 'QR Code', '2025-12-14 01:14:48'),
(221, 156, 4000.00, 'GCash', 'QR Code', '2025-12-14 01:15:03'),
(222, 156, 4000.00, 'GCash', 'QR Code', '2025-12-14 01:15:09'),
(223, 157, 8000.00, 'PayMaya', 'QR Code', '2025-12-14 02:16:25'),
(224, 157, 8000.00, 'PayMaya', 'QR Code', '2025-12-14 02:16:33');

-- --------------------------------------------------------

--
-- Table structure for table `reservations`
--

CREATE TABLE `reservations` (
  `id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `check_in` date NOT NULL,
  `check_out` date NOT NULL,
  `full_payment` tinyint(1) NOT NULL,
  `method` varchar(50) DEFAULT NULL,
  `details` text DEFAULT NULL,
  `total_price` decimal(10,2) NOT NULL,
  `status` varchar(50) DEFAULT 'Pending',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `payment_status` varchar(20) DEFAULT NULL,
  `cancel_reason` text DEFAULT NULL,
  `amount_paid` decimal(10,2) NOT NULL DEFAULT 0.00,
  `assigned_rooms` varchar(255) DEFAULT NULL,
  `check_in_datetime` datetime NOT NULL,
  `check_out_datetime` datetime NOT NULL,
  `promo_code` varchar(50) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `reservations`
--

INSERT INTO `reservations` (`id`, `user_id`, `check_in`, `check_out`, `full_payment`, `method`, `details`, `total_price`, `status`, `created_at`, `payment_status`, `cancel_reason`, `amount_paid`, `assigned_rooms`, `check_in_datetime`, `check_out_datetime`, `promo_code`) VALUES
(155, 1, '2025-12-14', '2025-12-15', 1, 'GCash', 'QR Code', 46800.00, 'Rated', '2025-12-14 01:14:43', 'Paid (Full)', NULL, 93600.00, '7su, 18su, 19su, 1s, 2s, 3s, 10s, 11s, 12s, 13s, 14s, 15s, 22s, 23s, 24s, 4d, 5d, 8d, 9d, 16d, 17d, 20d, 21d', '2025-12-14 14:00:00', '2025-12-14 11:00:00', ''),
(156, 1, '2025-12-14', '2025-12-15', 1, 'GCash', 'QR Code', 4000.00, 'Pending', '2025-12-14 01:15:03', 'Paid (Full)', NULL, 8000.00, NULL, '2025-12-14 14:00:00', '2025-12-15 11:00:00', ''),
(157, 1, '2025-12-14', '2025-12-15', 1, 'PayMaya', 'QR Code', 8000.00, 'Checked-Out', '2025-12-14 02:16:25', 'Paid (Full)', NULL, 16000.00, '6su, 7su', '2025-12-14 14:00:00', '2025-12-14 11:00:00', '');

-- --------------------------------------------------------

--
-- Table structure for table `reservation_items`
--

CREATE TABLE `reservation_items` (
  `id` int(11) NOT NULL,
  `reservation_id` int(11) NOT NULL,
  `room_type_id` int(11) NOT NULL,
  `quantity` int(11) DEFAULT 1
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `reservation_items`
--

INSERT INTO `reservation_items` (`id`, `reservation_id`, `room_type_id`, `quantity`) VALUES
(291, 155, 1, 12),
(292, 155, 2, 8),
(293, 155, 3, 3),
(294, 156, 3, 1),
(295, 157, 3, 2);

-- --------------------------------------------------------

--
-- Table structure for table `reservation_rooms`
--

CREATE TABLE `reservation_rooms` (
  `id` int(11) NOT NULL,
  `reservation_id` int(11) NOT NULL,
  `room_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `rooms`
--

CREATE TABLE `rooms` (
  `id` int(11) NOT NULL,
  `room_type_id` int(11) NOT NULL,
  `room_number` varchar(10) NOT NULL,
  `status` varchar(20) DEFAULT 'Available'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `rooms`
--

INSERT INTO `rooms` (`id`, `room_type_id`, `room_number`, `status`) VALUES
(1, 1, '1s', 'Available'),
(2, 1, '2s', 'Available'),
(3, 1, '3s', 'Available'),
(4, 1, '10s', 'Available'),
(5, 1, '11s', 'Available'),
(6, 1, '12s', 'Available'),
(7, 1, '13s', 'Available'),
(8, 1, '14s', 'Available'),
(9, 1, '15s', 'Available'),
(10, 1, '22s', 'Available'),
(11, 1, '23s', 'Available'),
(12, 1, '24s', 'Available'),
(13, 2, '4d', 'Available'),
(14, 2, '5d', 'Available'),
(15, 2, '8d', 'Available'),
(16, 2, '9d', 'Available'),
(17, 2, '16d', 'Available'),
(18, 2, '17d', 'Available'),
(19, 2, '20d', 'Available'),
(20, 2, '21d', 'Available'),
(21, 3, '6su', 'Available'),
(22, 3, '7su', 'Available'),
(23, 3, '18su', 'Available'),
(24, 3, '19su', 'Available');

-- --------------------------------------------------------

--
-- Table structure for table `room_reviews`
--

CREATE TABLE `room_reviews` (
  `id` int(11) NOT NULL,
  `room_type_id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `reservation_id` int(11) NOT NULL,
  `rating` int(11) DEFAULT NULL CHECK (`rating` between 1 and 5),
  `comment` text DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `room_reviews`
--

INSERT INTO `room_reviews` (`id`, `room_type_id`, `user_id`, `reservation_id`, `rating`, `comment`, `created_at`) VALUES
(5, 3, 1, 156, 4, '', '2025-12-14 01:18:42'),
(6, 1, 1, 155, 1, '', '2025-12-14 01:19:48'),
(7, 3, 1, 157, 2, '', '2025-12-14 02:18:00');

-- --------------------------------------------------------

--
-- Table structure for table `room_types`
--

CREATE TABLE `room_types` (
  `id` int(11) NOT NULL,
  `room_name` varchar(50) NOT NULL,
  `description` text DEFAULT NULL,
  `price_per_night` decimal(10,2) NOT NULL,
  `status` varchar(20) DEFAULT 'Available'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `room_types`
--

INSERT INTO `room_types` (`id`, `room_name`, `description`, `price_per_night`, `status`) VALUES
(1, 'Single', 'Single bed', 1300.00, 'Available'),
(2, 'Double', 'Double bed', 2400.00, 'Available'),
(3, 'Suite', 'Suite luxury', 4000.00, 'Available');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` int(11) NOT NULL,
  `full_name` varchar(100) NOT NULL,
  `email` varchar(100) NOT NULL,
  `phone` varchar(20) DEFAULT NULL,
  `password` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL,
  `role` varchar(20) DEFAULT 'User',
  `username` varchar(50) DEFAULT NULL
) ;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `full_name`, `email`, `phone`, `password`, `role`, `username`) VALUES
(1, 'ADMIN 123', 'admin@gmail.com', '09999197201', 'adminpass123', 'Admin', NULL),
(2, 'STAFF', 'staff@gmail.com', '09999109203', 'staffpass', 'Staff', NULL),
(15, 'Rance R.', 'rocreorancejherome@gmail.com', '09999197202', '12345', 'User', NULL);

--
-- Indexes for dumped tables
--

--
-- Indexes for table `cancellations`
--
ALTER TABLE `cancellations`
  ADD PRIMARY KEY (`id`),
  ADD KEY `fk_cancellation_user` (`user_id`),
  ADD KEY `fk_cancellations_reservation` (`reservation_id`);

--
-- Indexes for table `notifications`
--
ALTER TABLE `notifications`
  ADD PRIMARY KEY (`id`),
  ADD KEY `fk_notifications_user` (`user_id`);

--
-- Indexes for table `payments`
--
ALTER TABLE `payments`
  ADD PRIMARY KEY (`id`),
  ADD KEY `fk_payment_reservation` (`reservation_id`);

--
-- Indexes for table `reservations`
--
ALTER TABLE `reservations`
  ADD PRIMARY KEY (`id`),
  ADD KEY `fk_reservations_user` (`user_id`);

--
-- Indexes for table `reservation_items`
--
ALTER TABLE `reservation_items`
  ADD PRIMARY KEY (`id`),
  ADD KEY `fk_reservation_items_roomtype` (`room_type_id`),
  ADD KEY `fk_item_reservation` (`reservation_id`);

--
-- Indexes for table `reservation_rooms`
--
ALTER TABLE `reservation_rooms`
  ADD PRIMARY KEY (`id`),
  ADD KEY `room_id` (`room_id`),
  ADD KEY `reservation_rooms_ibfk_1` (`reservation_id`);

--
-- Indexes for table `rooms`
--
ALTER TABLE `rooms`
  ADD PRIMARY KEY (`id`),
  ADD KEY `fk_rooms_roomtype` (`room_type_id`);

--
-- Indexes for table `room_reviews`
--
ALTER TABLE `room_reviews`
  ADD PRIMARY KEY (`id`),
  ADD KEY `fk_review_roomtype` (`room_type_id`),
  ADD KEY `fk_review_user` (`user_id`),
  ADD KEY `fk_review_reservation` (`reservation_id`);

--
-- Indexes for table `room_types`
--
ALTER TABLE `room_types`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `email` (`email`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `cancellations`
--
ALTER TABLE `cancellations`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=19;

--
-- AUTO_INCREMENT for table `notifications`
--
ALTER TABLE `notifications`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=269;

--
-- AUTO_INCREMENT for table `payments`
--
ALTER TABLE `payments`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=225;

--
-- AUTO_INCREMENT for table `reservations`
--
ALTER TABLE `reservations`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=158;

--
-- AUTO_INCREMENT for table `reservation_items`
--
ALTER TABLE `reservation_items`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=296;

--
-- AUTO_INCREMENT for table `reservation_rooms`
--
ALTER TABLE `reservation_rooms`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=455;

--
-- AUTO_INCREMENT for table `rooms`
--
ALTER TABLE `rooms`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=25;

--
-- AUTO_INCREMENT for table `room_reviews`
--
ALTER TABLE `room_reviews`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT for table `room_types`
--
ALTER TABLE `room_types`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `cancellations`
--
ALTER TABLE `cancellations`
  ADD CONSTRAINT `cancellations_ibfk_2` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`),
  ADD CONSTRAINT `fk_cancellations_reservation` FOREIGN KEY (`reservation_id`) REFERENCES `reservations` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `notifications`
--
ALTER TABLE `notifications`
  ADD CONSTRAINT `fk_notifications_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `payments`
--
ALTER TABLE `payments`
  ADD CONSTRAINT `fk_payment_reservation` FOREIGN KEY (`reservation_id`) REFERENCES `reservations` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `payments_ibfk_1` FOREIGN KEY (`reservation_id`) REFERENCES `reservations` (`id`);

--
-- Constraints for table `reservations`
--
ALTER TABLE `reservations`
  ADD CONSTRAINT `fk_reservations_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `reservation_items`
--
ALTER TABLE `reservation_items`
  ADD CONSTRAINT `fk_item_reservation` FOREIGN KEY (`reservation_id`) REFERENCES `reservations` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `fk_item_roomtype` FOREIGN KEY (`room_type_id`) REFERENCES `room_types` (`id`),
  ADD CONSTRAINT `fk_reservation_items_reservation` FOREIGN KEY (`reservation_id`) REFERENCES `reservations` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `fk_reservation_items_roomtype` FOREIGN KEY (`room_type_id`) REFERENCES `room_types` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `reservation_items_ibfk_1` FOREIGN KEY (`reservation_id`) REFERENCES `reservations` (`id`),
  ADD CONSTRAINT `reservation_items_ibfk_2` FOREIGN KEY (`room_type_id`) REFERENCES `room_types` (`id`);

--
-- Constraints for table `reservation_rooms`
--
ALTER TABLE `reservation_rooms`
  ADD CONSTRAINT `reservation_rooms_ibfk_1` FOREIGN KEY (`reservation_id`) REFERENCES `reservations` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `reservation_rooms_ibfk_2` FOREIGN KEY (`room_id`) REFERENCES `rooms` (`id`);

--
-- Constraints for table `rooms`
--
ALTER TABLE `rooms`
  ADD CONSTRAINT `fk_rooms_roomtype` FOREIGN KEY (`room_type_id`) REFERENCES `room_types` (`id`),
  ADD CONSTRAINT `fk_rooms_roomtype_new` FOREIGN KEY (`room_type_id`) REFERENCES `room_types` (`id`),
  ADD CONSTRAINT `rooms_ibfk_1` FOREIGN KEY (`room_type_id`) REFERENCES `room_types` (`id`);

--
-- Constraints for table `room_reviews`
--
ALTER TABLE `room_reviews`
  ADD CONSTRAINT `fk_review_reservation` FOREIGN KEY (`reservation_id`) REFERENCES `reservations` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `fk_review_roomtype` FOREIGN KEY (`room_type_id`) REFERENCES `room_types` (`id`),
  ADD CONSTRAINT `fk_review_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
