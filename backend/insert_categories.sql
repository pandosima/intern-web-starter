-- Insert sample categories data
INSERT INTO short_contents (id, origin, created_at, updated_at) VALUES 
(UUID(), 'Technology', NOW(), NOW()),
(UUID(), 'Business', NOW(), NOW()),
(UUID(), 'Lifestyle', NOW(), NOW());

-- Get the IDs of the created short_contents
SET @tech_id = (SELECT id FROM short_contents WHERE origin = 'Technology' ORDER BY created_at DESC LIMIT 1);
SET @business_id = (SELECT id FROM short_contents WHERE origin = 'Business' ORDER BY created_at DESC LIMIT 1);
SET @lifestyle_id = (SELECT id FROM short_contents WHERE origin = 'Lifestyle' ORDER BY created_at DESC LIMIT 1);

-- Insert article categories
INSERT INTO websites_article_categories (id, name_id, slug, description, created_at, updated_at) VALUES 
(UUID(), @tech_id, 'technology', 'Articles about technology and innovation', NOW(), NOW()),
(UUID(), @business_id, 'business', 'Business and entrepreneurship articles', NOW(), NOW()),
(UUID(), @lifestyle_id, 'lifestyle', 'Lifestyle and personal development articles', NOW(), NOW());
