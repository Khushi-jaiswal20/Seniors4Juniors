DROP DATABASE IF EXISTS seniors4juniors;
CREATE DATABASE seniors4juniors;
USE seniors4juniors;

-- -------------------------------
-- USERS TABLE
-- -------------------------------
CREATE TABLE users (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(60) NOT NULL,
    email VARCHAR(120) NOT NULL UNIQUE,
    password VARCHAR(255) NOT NULL,
    role ENUM('junior','senior') NOT NULL DEFAULT 'junior',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- -------------------------------
-- QUESTIONS TABLE (Juniors ask)
-- -------------------------------
CREATE TABLE questions (
    id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT NOT NULL,
    title VARCHAR(255) NOT NULL,
    body TEXT NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE CASCADE
);

-- -------------------------------
-- ANSWERS TABLE (Seniors answer)
-- -------------------------------
CREATE TABLE answers (
    id INT AUTO_INCREMENT PRIMARY KEY,
    question_id INT NOT NULL,
    user_id INT NOT NULL,
    body TEXT NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (question_id) REFERENCES questions(id) ON DELETE CASCADE,
    FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE CASCADE
);

-- -------------------------------
-- POSTS TABLE (Seniors post experiences)
-- -------------------------------
CREATE TABLE posts (
    id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT NOT NULL,
    body TEXT NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE CASCADE
);

-- --------------------------------------------------
-- OPTIONAL: SAMPLE USERS (test account)
-- --------------------------------------------------
INSERT INTO users (name, email, password, role)
VALUES
('Test Junior', 'junior@test.com', 
 '$pbkdf2-sha256$29000$AaBbCcDdEeFf$TYuyMqULpUElguxETh2.oFTpHNfjYCZ2bLruHivVj0g', 'junior'),

('Test Senior', 'senior@test.com',
 '$pbkdf2-sha256$29000$AaBbCcDdEeFf$TYuyMqULpUElguxETh2.oFTpHNfjYCZ2bLruHivVj0g', 'senior');

-- password for both = 123456

-- --------------------------------------------------
-- SAMPLE POSTS (from senior)
-- --------------------------------------------------
INSERT INTO posts (user_id, body)
VALUES 
(2, 'College hostel me adjust hone ke liye pehle 10 din thode uneasy lagte hain. But trust me, sab set ho jata hai.'),
(2, 'DSA start karna hai? Pehle 30 days array + string karo. Baaki sab automatically easy ho jayega.');

-- --------------------------------------------------
-- SAMPLE QUESTIONS (from junior)
-- --------------------------------------------------
INSERT INTO questions (user_id, title, body)
VALUES
(1, 'Bhopal me girls hostel kaisa hota hai?', 'Safety aur mess ka review de do. First year hu.'),
(1, 'CSE first sem me kaun kaun se subjects tough hote hain?', 'Please seniors guide me.');

-- --------------------------------------------------
-- SAMPLE ANSWERS (from senior)
-- --------------------------------------------------
INSERT INTO answers (question_id, user_id, body)
VALUES
(1, 2, 'Girls hostels are generally safe near LNCT. Mess average hota hai. Cleanliness depends on hostel.'),
(2, 2, 'C programming thoda tough lag sakta hai, but basics strong kar logi to easy ho jayega.');
