-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: May 13, 2026 at 06:55 AM
-- Server version: 10.4.28-MariaDB
-- PHP Version: 8.1.17

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `cooksmart`
--

-- --------------------------------------------------------

--
-- Table structure for table `admin_details`
--

CREATE TABLE `admin_details` (
  `id` int(11) NOT NULL,
  `username` varchar(30) DEFAULT NULL,
  `password` varchar(30) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `admin_details`
--

INSERT INTO `admin_details` (`id`, `username`, `password`) VALUES
(1, 'admin', 'admin');

-- --------------------------------------------------------

--
-- Table structure for table `comment`
--

CREATE TABLE `comment` (
  `id` int(11) NOT NULL,
  `comment` varchar(200) DEFAULT NULL,
  `stars` varchar(200) DEFAULT NULL,
  `name` varchar(200) DEFAULT NULL,
  `recipe` varchar(200) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `comment`
--

INSERT INTO `comment` (`id`, `comment`, `stars`, `name`, `recipe`) VALUES
(2, 'This Egg burji is Awesome and Delicious', '3', 'Gauri Tawale', 'Egg Bhurji'),
(3, 'Nice platform for home-made recipes.', '5', 'Raj', 'Tomato Saar'),
(4, 'Nice recipe', '5', 'Raj', 'Matar Paneer');

-- --------------------------------------------------------

--
-- Table structure for table `contact_msgs`
--

CREATE TABLE `contact_msgs` (
  `id` int(11) NOT NULL,
  `name` varchar(100) DEFAULT NULL,
  `email` varchar(100) DEFAULT NULL,
  `message` text DEFAULT NULL,
  `date_sent` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `contact_msgs`
--

INSERT INTO `contact_msgs` (`id`, `name`, `email`, `message`, `date_sent`) VALUES
(1, 'Raj Patil', 'raj@gmail.com', 'Nice Platform for Housewife', '2026-05-09 18:02:44');

-- --------------------------------------------------------

--
-- Table structure for table `customer_details`
--

CREATE TABLE `customer_details` (
  `id` int(11) NOT NULL,
  `name` varchar(255) NOT NULL,
  `address` varchar(255) DEFAULT NULL,
  `mobile` varchar(255) NOT NULL,
  `email` varchar(255) NOT NULL,
  `password` varchar(255) NOT NULL,
  `status` varchar(255) NOT NULL DEFAULT 'Active'
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `customer_details`
--

INSERT INTO `customer_details` (`id`, `name`, `address`, `mobile`, `email`, `password`, `status`) VALUES
(1, 'Piya', 'Pune', '9876543211', 'piya@gmail.com', '1234', 'Active'),
(2, 'Raj', 'Nashik', '9812453217', 'raj@gmail.com', '1122', 'Active'),
(5, 'Yash', 'Pune', '9988776655', 'yash@gmail.com', '4545', 'Active');

-- --------------------------------------------------------

--
-- Table structure for table `product_details`
--

CREATE TABLE `product_details` (
  `id` int(11) NOT NULL,
  `category` varchar(1000) DEFAULT NULL,
  `p_name` varchar(100) DEFAULT NULL,
  `specification` text DEFAULT NULL,
  `file_name` varchar(30) DEFAULT NULL,
  `base_price` varchar(30) DEFAULT NULL,
  `seller` varchar(255) DEFAULT NULL,
  `upload_by` varchar(30) DEFAULT NULL,
  `status` varchar(30) NOT NULL DEFAULT 'Not_Sell'
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `product_details`
--

INSERT INTO `product_details` (`id`, `category`, `p_name`, `specification`, `file_name`, `base_price`, `seller`, `upload_by`, `status`) VALUES
(6, 'Maharashtrian', 'MisalPav', 'Best Street Food Item.', 'MisalPav.png', '99', 'Fance', 'Admin', 'Not_Sell'),
(7, 'Maharashtrian', 'Shev Bhaji', 'Best Maharashtrian Food', 'ShevBhaji.png', '180', 'Fance', 'Admin', 'Not_Sell'),
(8, 'Panjabi', 'Chole Bhature', 'Best Item Chole Bhature', 'CholeBhature.png', '159', 'Fance', 'Admin', 'Not_Sell'),
(9, 'Panjabi', 'Paratha', 'Parath is Best Breakfast', 'Paratha.png', '120', 'Fance', 'Admin', 'Not_Sell'),
(10, 'Gujarathi', 'Fafda Jalebi', 'Fafda_Jalebi_Main Item', 'Fafda_Jalebi_Main.jpg', '210', 'Bagon', 'Admin', 'Not_Sell'),
(11, 'Gujarathi', 'Dhokla', 'Gujrathi Dhokla', 'Dhokla.jpg', '80', 'Bagon', 'Admin', 'Not_Sell');

-- --------------------------------------------------------

--
-- Table structure for table `recipes`
--

CREATE TABLE `recipes` (
  `id` int(11) NOT NULL,
  `recipename` varchar(255) NOT NULL,
  `ingredient1` varchar(255) NOT NULL,
  `ingredient2` varchar(255) NOT NULL,
  `ingredient3` varchar(255) NOT NULL,
  `ingredient4` varchar(255) NOT NULL,
  `instructions` text DEFAULT NULL,
  `rtime` int(11) NOT NULL,
  `youtube` varchar(255) NOT NULL,
  `username` varchar(255) DEFAULT NULL,
  `category` varchar(50) DEFAULT NULL,
  `meal_types` varchar(255) DEFAULT NULL,
  `file_name` varchar(255) DEFAULT NULL,
  `calories` varchar(50) DEFAULT NULL,
  `protein` varchar(50) DEFAULT NULL,
  `fat` varchar(50) DEFAULT NULL,
  `carbs` varchar(50) DEFAULT NULL,
  `date_added` varchar(50) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `recipes`
--

INSERT INTO `recipes` (`id`, `recipename`, `ingredient1`, `ingredient2`, `ingredient3`, `ingredient4`, `instructions`, `rtime`, `youtube`, `username`, `category`, `meal_types`, `file_name`, `calories`, `protein`, `fat`, `carbs`, `date_added`) VALUES
(1, 'Sandwich', 'Bread', 'Tomato', 'Butter', 'Gherkin Pickles', '1. Butter the bread on one side and place the bread butter-side down on a hot skillet.\r\n2. Top with cheese, then place another slice of bread on top (butter-side up).\r\n3. Cook until the bottom slice is lightly browned, then flip.\r\n4. Continue cooking until the cheese is melted.', 15, 'https://www.youtube.com/watch?v=eD2GEGjrCjI&pp=ygUSI3ZlZ3RhYmxlc3NhbmR3aWNo', 'Raj', 'Veg', 'Breakfast', 'Sandwich.png', '250.0', '13.2', '10.0', '38.20', '09/05/2026'),
(2, 'French Toast', 'Butter', 'Sugar', 'Eggs', 'Bacon', 'Sep1:Preheat the oven to 350 degrees F (175 degrees C). Line a baking sheet with aluminum foil, and lay bacon strips in a single layer on the sheet.\r\nSep2:Bake in the preheated oven until browned and crisp, about 15 minutes. Drain bacon slices on paper towels. \r\nSep3:Reduce the oven temperature to 325 degrees F (160 degrees C). Slice rolls in half lengthwise. Spread 2 tablespoons butter over the cut side of bottom half of rolls. Top evenly with brown sugar and cayenne pepper. Arrange bacon slices over brown sugar mixture.\r\nSep4:Spread 1 tablespoon butter evenly into the bottom of a 9x13-inch casserole dish. Place the prepared sandwich half in the buttered pan.\r\nSep5:Whisk eggs, half-and-half, vanilla, salt, and syrup together in a separate 9x13-inch baking dish. Add top half of rolls to egg mixture and turn a couple times to coat and lightly soak the bread. Allow the excess egg mixture to drip off and place top half of rolls over bacon layer. Cover with foil. Discard any excess egg mixture.\r\nSep6:Bake in the preheated oven for 15 minutes. Uncover and bake until golden brown and lightly toasted, 5 to 10 minutes more.\r\nSep7:Spread remaining butter over the tops. Cut into 12 servings. Dust with confectioner\'s sugar. Serve with syrup for dipping.', 35, 'https://www.youtube.com/watch?v=r1ZLSbQ0r0I', 'Raj', 'Non-Veg', 'Breakfast', 'Toast.png', '320.0', '11.2', '16.3', '37.21', '09/05/2026'),
(3, 'Kheer', 'Milk', 'Water', 'Sugar', 'Rice', '1.Boil The water\r\n2.Add The Rice \r\n3.Boil water and Milk\r\n4.Add the Sugar\r\n5.Boil within 30minute', 30, 'https://www.youtube.com/shorts/SsbA8TSrdFQ', 'Gauri Tawale', 'Veg Sweet', 'Lunch', 'kheer.jpg', '260.5', '7.1', '12.0', '44.0', '09/05/2026'),
(4, 'Khichdi', 'rice', 'water', 'oil', 'mix vegetables', '1.Add oil\r\n2.Add Mix Vegetables\r\n3.Mix Rice And Vegetables\r\n4.Add Some Masala\r\n5.Add Water\r\n', 30, 'https://www.youtube.com/watch?v=8FYIrSjgZGc', 'Gauri Tawale', 'veg', 'Dinner', 'khichdi.jpg', '235.3', '8.0', '6.2', '32.0', '09/05/2026'),
(5, 'Potato Sabzi', 'Potatoes', 'Oil', 'Mustard seeds', 'Turmeric', '1.Peel and chop potatoes into cubes.\r\n2.Heat oil in a pan and add mustard seeds.\r\n3.Once they splutter, add turmeric.\r\n4.Add potatoes and mix well.\r\n5.Cover and cook for 8â€“10 minutes until soft.\r\n6.salt and optional carom seeds (ajwain) if desired.', 60, 'https://www.youtube.com/watch?v=F6Wixsl4P0M', 'Tawale Gauri Kailas', 'veg', 'Lunch', 'potato sabji.jpg', '210.0', '4.2', '9.0', '28.0', '09/05/2026'),
(6, 'Tomato Saar', 'Tomatoes', 'Garlic', 'Red chili powder', 'Cumin seeds', '1.Boil tomatoes and blend them into a paste.\r\n2.Heat oil, add cumin seeds and crushed garlic.\r\n3.Pour in the tomato paste.\r\n4.Add chili powder, salt, and let it boil.\r\n5.Serve hot with rice.', 20, 'https://www.youtube.com/watch?v=Kshn-0utUiQ', 'Tawale Gauri Kailas', 'veg', 'Dinner', 'tomato.jpg', '110.0', '3.0', '5.0', '12.5', '09/05/2026'),
(7, 'Kanda Poha', 'Flattened rice (Poha)', 'Onion', 'Mustard seeds', 'Curry leaves', '1.Wash poha and keep it aside.\r\n2.Heat oil, add mustard seeds and curry leaves.\r\n3.Add chopped onions and sautÃ©.\r\n4.Add poha, salt, sugar, and lemon juice.\r\n5.Mix well and garnish with coriander.', 25, 'https://www.youtube.com/shorts/D_PZdH0ixTw', 'Tawale Gauri Kailas', 'veg', 'Breakfast', 'knda poha.jpg', '280.5', '5.6', '8.5', '38.25', '09/05/2026'),
(8, 'Egg Bhurji', 'Eggs', 'Onion', 'Green chili', 'Salt', '1.Finely chop onion and green chili.\r\n2.Heat oil and sautÃ© the onion and chili.\r\n3.Crack eggs into the pan and scramble.\r\n4.Add salt and cook till done.', 30, 'https://www.youtube.com/shorts/iPHNWc6i4Ok', 'Tawale Gauri Kailas', 'Non-veg', 'Breakfast', 'egg burzi.jpg', '224.6', '15.0', '16.1', '5.3', '09/05/2026'),
(9, 'creamroll', 'maida', 'sugar', 'ghee', 'cream', 'gtgrth', 20, 'https://www.youtube.com/shorts/SsbA8TSrdFQ', 'Gauri Tawale', 'veg', 'Breakfast', 'cream.jpg', '278.39', '4.5', '19.32', '30.2', '09/05/2026'),
(10, 'Chicken', 'Water', 'Chicken', 'oil', 'Cumin seeds', '1.Heat oil in a pan and sautÃ© chopped onions until golden brown.\r\n\r\n2.Add ginger-garlic paste and fry for a minute.\r\n\r\n3.Add chopped tomatoes and cook until they turn soft.\r\n\r\n4.Add turmeric, red chili powder, coriander powder, cumin powder, and a little salt. Mix well.\r\n\r\n5.Add chicken pieces and coat them well with the masala.\r\n\r\n6.Cover and cook for 5 minutes on medium flame.\r\n\r\n7.Add water, sprinkle garam masala, and cover again. Cook for 15â€“20 minutes until chicken is fully cooked.\r\n\r\n8.Garnish with fresh coriander leaves.\r\n\r\n', 50, 'https://www.youtube.com/watch?v=3A8IOEHyFtY', 'Gauri Tawale', 'Non-veg', 'Lunch', 'chicken.jpg', '555.20', '32.20', '22.4', '45.23', '09/05/2026'),
(11, 'Matar Paneer', '200 to 250 g paneer (cut into cubes)', '1 cup green peas (fresh or frozen)', '2 medium onions (finely chopped)', '2 medium tomatoes (pureed) & 1 tbsp ginger-garlic paste', '1. Heat oil and add cumin seeds; saut chopped onions until golden brown.\n2. Add ginger-garlic paste and tomato puree; cook until oil separates.\n3. Mix in turmeric, chili powder, coriander powder, and salt.\n4. Add green peas and a little water; cook until peas are soft.\n5. Add paneer cubes and simmer for a few minutes.\n6. Finish with garam masala and garnish with fresh coriander leaves.', 15, 'https://www.youtube.com/watch?v=U-I4KFZXjeg', 'Raj', 'Indian', 'Dinner', 'matar-paneer.jpg', '380.6', '18.0', '20.0', '22.20', '09/05/2026'),
(12, 'Garlic Chicken Recipe', '250 to 300 g chicken (boneless or with bone), 8 to 10 garlic cloves (finely chopped or crushed)', '1 medium onion (finely chopped), 2 tbsp oil or butter', '1 tsp ginger paste, 1 to 2 green chilies (optional), 1 tsp black pepper powder', '1 tsp red chili powder, 1 tbsp soy sauce (optional for flavor), Salt (to taste)', 'Heat oil in a pan and sautÃ© garlic until fragrant (light golden, donâ€™t burn).\r\nAdd chopped onions and cook until soft.\r\nAdd ginger paste and green chilies; sautÃ© for a minute.\r\nAdd chicken pieces and cook until they turn white and slightly browned.\r\nAdd salt, black pepper, red chili powder, and soy sauce; mix well.\r\nCover and cook on low flame until chicken is fully cooked (add little water if needed).\r\nOptional: Add cornflour slurry for thicker gravy.\r\nGarnish with spring onions or coriander and serve hot.', 30, 'https://www.youtube.com/watch?v=j1Jq8JjvSMc', 'Raj', 'Indian', 'Dinner', 'garlic_chicken.png', '340.0', '23.4', '12.40', '8.5', '09/05/2026');

-- --------------------------------------------------------

--
-- Table structure for table `remedies`
--

CREATE TABLE `remedies` (
  `id` int(11) NOT NULL,
  `remedy_name` varchar(255) NOT NULL,
  `category` varchar(50) NOT NULL,
  `ingredients` text NOT NULL,
  `instructions` text NOT NULL,
  `youtube` varchar(255) DEFAULT NULL,
  `username` varchar(255) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `image_url` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `remedies`
--

INSERT INTO `remedies` (`id`, `remedy_name`, `category`, `ingredients`, `instructions`, `youtube`, `username`, `created_at`, `image_url`) VALUES
(1, 'Aloe Vera Hair Mask', 'Hair Care', 'Fresh aloe vera gel (2 tbsp), Coconut oil (1 tbsp)', 'Mix aloe vera gel with coconut oil, apply to scalp and hair. Leave for 30 minutes and wash with mild shampoo.', 'https://www.youtube.com/watch?v=cz8KE39I-fo', 'Raj', '2025-09-23 11:30:20', 'dandruff.jpg'),
(2, 'Turmeric & Honey Face Pack', 'Face Masks', 'Turmeric powder (Â½ tsp), Honey (1 tbsp), Yogurt (1 tbsp), etc.', 'Mix turmeric with honey and yogurt. Apply evenly on face, leave for 15 minutes, and rinse with lukewarm water. Helps brighten skin and reduce acne.', 'https://www.youtube.com/watch?v=ivd4LNG3B-U', 'Raj', '2025-09-23 11:36:36', 'Turmeric.png'),
(3, 'Lemon & Sugar Scrub', 'Skin Care', 'Lemon juice (1 tbsp), Sugar (2 tbsp), Olive oil (Â½ tsp), etc.', 'Mix all ingredients. Gently scrub on skin in circular motion for 5 minutes, then rinse. Works as a natural exfoliator.', 'https://www.youtube.com/watch?v=6phnnzno8m4', 'Raj', '2025-09-23 11:42:08', 'Lemon.png'),
(4, 'Ginger & Honey Tea (for immunity and sore throat)', 'Wellness', 'Fresh ginger (1-inch piece), Honey (1 tbsp), Lemon juice (Â½ tbsp), Water (1 cup), etc.', 'Boil water with crushed ginger for 5 minutes. Strain, add honey and lemon juice. Drink warm to soothe throat and boost immunity.', 'https://www.youtube.com/watch?v=69Yw36oSILQ', 'Raj', '2025-09-23 12:04:47', 'Tea.jpg'),
(5, 'Golden Turmeric Milk (Haldi Doodh) (for better sleep & healing)', 'Wellness', 'Milk (1 cup), Turmeric powder (Â½ tsp), Black pepper (pinch), Honey (1 tsp), etc.', 'Warm the milk, add turmeric and black pepper, stir well. Add honey before drinking. Boosts immunity, reduces inflammation, and improves sleep.', 'https://www.youtube.com/watch?v=L_F8VeK8VPQ', 'Raj', '2025-09-23 12:08:02', 'Milk.jpg');

-- --------------------------------------------------------

--
-- Table structure for table `statistics`
--

CREATE TABLE `statistics` (
  `id` int(11) NOT NULL,
  `p_id` varchar(255) DEFAULT NULL,
  `category` varchar(255) DEFAULT NULL,
  `p_name` varchar(255) DEFAULT NULL,
  `base_price` varchar(255) DEFAULT NULL,
  `quantity` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `statistics`
--

INSERT INTO `statistics` (`id`, `p_id`, `category`, `p_name`, `base_price`, `quantity`) VALUES
(4, '3', 'Panjabi', 'Panjab Mix Veg', '280', '1'),
(5, '2', 'Rajasthani', 'Khakara Puri', '260', '2'),
(6, '4', 'Gujarathi', 'Dhokala Roll', '220', '3');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `admin_details`
--
ALTER TABLE `admin_details`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `comment`
--
ALTER TABLE `comment`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `contact_msgs`
--
ALTER TABLE `contact_msgs`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `customer_details`
--
ALTER TABLE `customer_details`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `product_details`
--
ALTER TABLE `product_details`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `recipes`
--
ALTER TABLE `recipes`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `remedies`
--
ALTER TABLE `remedies`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `statistics`
--
ALTER TABLE `statistics`
  ADD PRIMARY KEY (`id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `admin_details`
--
ALTER TABLE `admin_details`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `comment`
--
ALTER TABLE `comment`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `contact_msgs`
--
ALTER TABLE `contact_msgs`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `customer_details`
--
ALTER TABLE `customer_details`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `product_details`
--
ALTER TABLE `product_details`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=12;

--
-- AUTO_INCREMENT for table `recipes`
--
ALTER TABLE `recipes`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=13;

--
-- AUTO_INCREMENT for table `remedies`
--
ALTER TABLE `remedies`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `statistics`
--
ALTER TABLE `statistics`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=19;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
