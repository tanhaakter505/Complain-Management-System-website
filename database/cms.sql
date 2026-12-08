CREATE DATABASE IF NOT EXISTS cms_db CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE cms_db;
CREATE TABLE IF NOT EXISTS users (
 id INT AUTO_INCREMENT PRIMARY KEY, name VARCHAR(100) NOT NULL, email VARCHAR(190) NOT NULL UNIQUE,
 password VARCHAR(255) NOT NULL, role ENUM('User','Support Staff','Department Manager','Admin') NOT NULL DEFAULT 'User',
 status ENUM('Pending','Approved','Rejected','Blocked') NOT NULL DEFAULT 'Pending', security_answer VARCHAR(255) NOT NULL,
 reset_count INT NOT NULL DEFAULT 0, failed_attempts INT NOT NULL DEFAULT 0, lock_until DATETIME NULL,
 created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB;
CREATE TABLE IF NOT EXISTS complaints (
 id INT AUTO_INCREMENT PRIMARY KEY, title VARCHAR(150) NOT NULL, description TEXT NOT NULL,
 category ENUM('Technical','Billing','Service','Facility','Other') NOT NULL DEFAULT 'Other',
 priority ENUM('Low','Medium','High') NOT NULL DEFAULT 'Medium',
 status ENUM('Pending','Assigned','In Progress','Resolved','Closed','Rejected') NOT NULL DEFAULT 'Pending',
 user_id INT NOT NULL, manager_id INT NULL, staff_id INT NULL, anonymous TINYINT(1) NOT NULL DEFAULT 0,
 rating TINYINT UNSIGNED NULL, feedback VARCHAR(500) NULL, remark TEXT NULL, escalated TINYINT(1) NOT NULL DEFAULT 0,
 created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP, updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
 CONSTRAINT fk_complaint_user FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE CASCADE,
 CONSTRAINT fk_complaint_manager FOREIGN KEY (manager_id) REFERENCES users(id) ON DELETE SET NULL,
 CONSTRAINT fk_complaint_staff FOREIGN KEY (staff_id) REFERENCES users(id) ON DELETE SET NULL,
 INDEX idx_complaint_status(status), INDEX idx_complaint_manager(manager_id), INDEX idx_complaint_staff(staff_id)
) ENGINE=InnoDB;
CREATE TABLE IF NOT EXISTS complaint_votes (
 complaint_id INT NOT NULL, user_id INT NOT NULL, created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
 PRIMARY KEY (complaint_id,user_id), FOREIGN KEY (complaint_id) REFERENCES complaints(id) ON DELETE CASCADE,
 FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE CASCADE
) ENGINE=InnoDB;
CREATE TABLE IF NOT EXISTS notifications (
 id INT AUTO_INCREMENT PRIMARY KEY, user_id INT NOT NULL, message VARCHAR(500) NOT NULL,
 is_read TINYINT(1) NOT NULL DEFAULT 0, created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
 FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE CASCADE, INDEX idx_notifications_user(user_id,is_read)
) ENGINE=InnoDB;
-- Demo admin: email admin@gmail.com, password ChangeMe123!, security answer purple
INSERT INTO users(name,email,password,role,status,security_answer)
SELECT 'System Administrator','admin@gmail.com','$2y$12$A02EBZhEuZKnwPPHeoaSWOALqFfxyDgiZNJEiMYSy.8XpYmYgKLyK','Admin','Approved','$2y$12$r5HK55zmGYsuBE0vkEpXZ.TGwjtxX.RBqfGIZ.Oz1nCBCpOXVa93O'
WHERE NOT EXISTS(SELECT 1 FROM users WHERE email='admin@gmail.com');
