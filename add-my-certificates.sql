-- Add Your Certificates to Supabase Database
-- Run this in your Supabase SQL Editor

-- First, let's clear any existing sample data (optional)
-- DELETE FROM certificates WHERE id > 0;

-- Add your actual certificates here
-- Replace the placeholder values with your real certificate information

INSERT INTO certificates (title, issuer, image_url, certificate_url, issue_date, category, featured) VALUES
(
    'Your Certificate 1 Title',
    'Issuing Organization (e.g., AWS, MongoDB, Coursera)',
    '/cert1-image.jpg',  -- Add certificate image to public folder
    'https://certificate-verification-url.com',  -- URL to verify certificate
    '2024-01-15',  -- Date in YYYY-MM-DD format
    'Backend Development',  -- Category: Backend Development, Database Management, DevOps, Cloud Computing, etc.
    true  -- Set to true for featured certificates
),
(
    'Your Certificate 2 Title',
    'Another Issuing Organization',
    '/cert2-image.jpg',
    'https://another-verification-url.com',
    '2023-11-20',
    'Database Management',
    false
),
(
    'Your Certificate 3 Title',
    'Third Issuing Organization',
    '/cert3-image.jpg',
    'https://third-verification-url.com',
    '2023-09-10',
    'DevOps',
    true
);

-- Add more certificates as needed...
-- Copy and paste the INSERT statement above for each additional certificate 