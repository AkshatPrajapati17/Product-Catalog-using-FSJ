-- ============================================
-- Furniture Product Catalog — Database Schema
-- ============================================

CREATE DATABASE IF NOT EXISTS furniture_catalog;
USE furniture_catalog;

-- Drop table if it exists (for clean re-runs)
DROP TABLE IF EXISTS products;

CREATE TABLE products (
    id          INT AUTO_INCREMENT PRIMARY KEY,
    name        VARCHAR(150)   NOT NULL,
    category    VARCHAR(50)    NOT NULL,
    description TEXT,
    price       DECIMAL(10, 2) NOT NULL,
    image_url   VARCHAR(500),
    material    VARCHAR(50),
    in_stock    BOOLEAN        DEFAULT TRUE,
    created_at  TIMESTAMP      DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- ============================================
-- Seed Data — 10 Sample Furniture Products
-- ============================================

INSERT INTO products (name, category, description, price, image_url, material, in_stock) VALUES
('Velvet Lounge Chair',    'Chair',   'A plush velvet armchair with solid walnut legs. Perfect for reading corners and living rooms.', 349.99, 'https://images.unsplash.com/photo-1567538096630-e0c55bd6374c?w=600', 'Fabric',   TRUE),
('Scandinavian Dining Table', 'Table', 'Minimalist oak dining table seating 6. Clean lines inspired by Nordic design.', 899.00, 'https://images.unsplash.com/photo-1611269154421-4e27233ac5c7?w=600', 'Wood',    TRUE),
('Modern L-Shaped Sofa',  'Sofa',    'Spacious L-shaped sectional in charcoal grey linen. Includes reversible chaise.', 1299.00, 'https://images.unsplash.com/photo-1555041469-a586c61ea9bc?w=600', 'Fabric',   TRUE),
('King Platform Bed',     'Bed',     'Low-profile king bed frame in solid acacia wood with integrated headboard.', 1149.00, 'https://images.unsplash.com/photo-1505693416388-ac5ce068fe85?w=600', 'Wood',    TRUE),
('Industrial Bookshelf',  'Shelf',   'Five-tier bookshelf with reclaimed wood shelves and black steel frame.', 459.00, 'https://images.unsplash.com/photo-1594620302200-9a762244a156?w=600', 'Metal',   TRUE),
('Walnut Credenza',       'Cabinet', 'Mid-century modern credenza with sliding doors and adjustable shelving.', 789.00, 'https://images.unsplash.com/photo-1532372576444-dda954194ad0?w=600', 'Wood',    FALSE),
('Ergonomic Office Chair','Chair',   'Mesh-back ergonomic chair with lumbar support, adjustable height and armrests.', 549.00, 'https://images.unsplash.com/photo-1580480055273-228ff5388ef8?w=600', 'Metal',   TRUE),
('Marble Coffee Table',   'Table',   'Round coffee table with genuine Carrara marble top and brass-finished legs.', 679.00, 'https://images.unsplash.com/photo-1533090481720-856c6e3c1fdc?w=600', 'Metal',   TRUE),
('Leather Recliner Sofa', 'Sofa',    'Three-seat recliner sofa in top-grain Italian leather with power recline.', 2199.00, 'https://images.unsplash.com/photo-1493663284031-b7e3aefcae8e?w=600', 'Leather', FALSE),
('Floating Wall Shelf Set','Shelf',  'Set of 3 floating shelves in matte black finish. Easy wall-mount installation.', 129.99, 'https://images.unsplash.com/photo-1532372576444-dda954194ad0?w=600', 'Wood',    TRUE);
