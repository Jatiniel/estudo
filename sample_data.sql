-- Sample Data for Database Study Project
-- This file contains INSERT statements to populate the database with example data

-- Insert sample categories
INSERT INTO categories (name, description, parent_id) VALUES
('Electronics', 'Electronic devices and accessories', NULL),
('Computers', 'Desktop and laptop computers', 1),
('Mobile Devices', 'Smartphones and tablets', 1),
('Clothing', 'Fashion and apparel', NULL),
('Men''s Clothing', 'Clothing for men', 4),
('Women''s Clothing', 'Clothing for women', 4),
('Books', 'Physical and digital books', NULL),
('Fiction', 'Fiction literature', 7),
('Non-Fiction', 'Educational and informational books', 7);

-- Insert sample users
INSERT INTO users (username, email, password_hash, first_name, last_name) VALUES
('joao_silva', 'joao.silva@email.com', '$2b$12$LQv3c1yqBWVHxkd0LHAkCOYz6TtxMQJqhN8/LewHPDTJkh9KZa4.e', 'João', 'Silva'),
('maria_santos', 'maria.santos@email.com', '$2b$12$LQv3c1yqBWVHxkd0LHAkCOYz6TtxMQJqhN8/LewHPDTJkh9KZa4.e', 'Maria', 'Santos'),
('carlos_oliveira', 'carlos.oliveira@email.com', '$2b$12$LQv3c1yqBWVHxkd0LHAkCOYz6TtxMQJqhN8/LewHPDTJkh9KZa4.e', 'Carlos', 'Oliveira'),
('ana_costa', 'ana.costa@email.com', '$2b$12$LQv3c1yqBWVHxkd0LHAkCOYz6TtxMQJqhN8/LewHPDTJkh9KZa4.e', 'Ana', 'Costa'),
('pedro_almeida', 'pedro.almeida@email.com', '$2b$12$LQv3c1yqBWVHxkd0LHAkCOYz6TtxMQJqhN8/LewHPDTJkh9KZa4.e', 'Pedro', 'Almeida');

-- Insert sample products
INSERT INTO products (name, description, price, stock_quantity, category_id, sku) VALUES
('Laptop Dell Inspiron', 'Dell Inspiron 15 with Intel i5 processor', 2499.99, 25, 2, 'DELL-INS-001'),
('iPhone 13', 'Apple iPhone 13 128GB Space Gray', 3999.99, 50, 3, 'APPLE-IP13-001'),
('Samsung Galaxy S22', 'Samsung Galaxy S22 256GB Phantom Black', 3499.99, 30, 3, 'SAMSUNG-S22-001'),
('Camiseta Polo', 'Camiseta polo masculina azul marinho', 89.99, 100, 5, 'POLO-M-001'),
('Vestido Floral', 'Vestido feminino estampado floral', 149.99, 75, 6, 'VESTIDO-F-001'),
('O Pequeno Príncipe', 'Clássico da literatura infantil', 29.99, 200, 8, 'BOOK-PP-001'),
('Sapiens', 'Uma Breve História da Humanidade', 59.99, 150, 9, 'BOOK-SAP-001'),
('MacBook Air M2', 'Apple MacBook Air com chip M2', 6999.99, 15, 2, 'APPLE-MBA-M2-001'),
('Jeans Masculino', 'Calça jeans masculina slim fit', 129.99, 80, 5, 'JEANS-M-001'),
('Blusa Feminina', 'Blusa feminina manga longa branca', 79.99, 90, 6, 'BLUSA-F-001');

-- Insert sample orders
INSERT INTO orders (user_id, total_amount, status, shipping_address, billing_address) VALUES
(1, 2589.98, 'completed', 'Rua das Flores, 123 - São Paulo, SP', 'Rua das Flores, 123 - São Paulo, SP'),
(2, 4149.98, 'shipped', 'Avenida Paulista, 456 - São Paulo, SP', 'Avenida Paulista, 456 - São Paulo, SP'),
(3, 219.98, 'pending', 'Rua da Paz, 789 - Rio de Janeiro, RJ', 'Rua da Paz, 789 - Rio de Janeiro, RJ'),
(4, 3629.97, 'processing', 'Rua do Comércio, 321 - Belo Horizonte, MG', 'Rua do Comércio, 321 - Belo Horizonte, MG'),
(5, 89.99, 'completed', 'Avenida Brasil, 654 - Brasília, DF', 'Avenida Brasil, 654 - Brasília, DF');

-- Insert sample order items
INSERT INTO order_items (order_id, product_id, quantity, unit_price, total_price) VALUES
(1, 1, 1, 2499.99, 2499.99),
(1, 4, 1, 89.99, 89.99),
(2, 2, 1, 3999.99, 3999.99),
(2, 5, 1, 149.99, 149.99),
(3, 6, 1, 29.99, 29.99),
(3, 7, 1, 59.99, 59.99),
(3, 9, 1, 129.99, 129.99),
(4, 3, 1, 3499.99, 3499.99),
(4, 10, 1, 79.99, 79.99),
(4, 6, 2, 29.99, 59.98),
(5, 4, 1, 89.99, 89.99);

-- Insert sample reviews
INSERT INTO reviews (user_id, product_id, rating, comment) VALUES
(1, 1, 5, 'Excelente laptop! Muito rápido e confiável.'),
(2, 2, 4, 'iPhone muito bom, mas achei o preço um pouco alto.'),
(3, 6, 5, 'Livro maravilhoso! Recomendo para todas as idades.'),
(4, 3, 4, 'Samsung com ótima qualidade, câmera excelente.'),
(5, 4, 3, 'Camiseta boa, mas o tecido poderia ser melhor.'),
(1, 4, 4, 'Produto de boa qualidade, entrega rápida.'),
(2, 5, 5, 'Vestido lindo! Caimento perfeito.'),
(3, 7, 5, 'Livro fascinante sobre a história da humanidade.'),
(4, 9, 4, 'Jeans confortável e de boa qualidade.'),
(5, 10, 4, 'Blusa bonita e bem acabada.');

-- Insert sample shopping cart items
INSERT INTO shopping_cart (user_id, product_id, quantity) VALUES
(1, 8, 1),
(1, 7, 2),
(2, 9, 1),
(2, 10, 1),
(3, 1, 1),
(3, 2, 1),
(4, 6, 3),
(4, 5, 1),
(5, 3, 1);

-- Insert sample user sessions
INSERT INTO user_sessions (user_id, session_token, expires_at, ip_address, user_agent) VALUES
(1, 'sess_abc123def456ghi789', '2025-09-03 13:47:34', '192.168.1.100', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36'),
(2, 'sess_jkl012mno345pqr678', '2025-09-03 14:30:00', '192.168.1.101', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36'),
(3, 'sess_stu901vwx234yzab567', '2025-09-03 15:15:22', '192.168.1.102', 'Mozilla/5.0 (X11; Linux x86_64) AppleWebKit/537.36'),
(4, 'sess_cde890fgh123ijk456', '2025-09-03 16:45:18', '192.168.1.103', 'Mozilla/5.0 (iPhone; CPU iPhone OS 15_0 like Mac OS X) AppleWebKit/605.1.15'),
(5, 'sess_lmn789opq012rst345', '2025-09-03 17:20:45', '192.168.1.104', 'Mozilla/5.0 (Android 11; Mobile; rv:68.0) Gecko/68.0 Firefox/88.0');