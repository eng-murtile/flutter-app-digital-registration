-- Insert Dummy Users (Password is 'password123' hashed with bcrypt cost 10 roughly)
-- Note: In real scenarios, use the app to create users to get proper hashes. 
-- These are just placeholders assuming you might manually test or replace the hash.
-- For simplicity, let's just insert one user and assume we register via API.

INSERT INTO users (full_name, email, password, role) VALUES 
('Admin User', 'admin@example.com', '$2a$10$YourHashedPasswordHere', 'admin'),
('John Doe', 'john@example.com', '$2a$10$YourHashedPasswordHere', 'user');

INSERT INTO birth_records (user_id, child_full_name, date_of_birth, place_of_birth, gender, parent_names, status) VALUES
(2, 'Baby Doe', '2023-01-01', 'City Hospital', 'Male', 'John Doe & Jane Doe', 'Approved');

INSERT INTO id_requests (user_id, full_name, date_of_birth, gender, phone_number, status) VALUES
(2, 'John Doe', '1990-05-15', 'Male', '1234567890', 'Pending');
