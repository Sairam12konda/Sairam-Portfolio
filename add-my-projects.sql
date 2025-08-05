-- Add Your Projects to Supabase Database
-- Run this in your Supabase SQL Editor

-- First, let's clear any existing sample data (optional)
-- DELETE FROM projects WHERE id > 0;

-- Add your actual projects here
-- Replace the placeholder values with your real project information

INSERT INTO projects (title, description, image_url, github_url, live_url, technologies, category, featured) VALUES
(
    'Your Project 1 Title',
    'Describe your first project here. What technologies did you use? What problems did you solve? What did you learn?',
    '/project1-image.jpg',  -- Add your project image to public folder
    'https://github.com/Sairam12konda/your-repo-1',
    'https://your-live-demo-1.com',  -- or NULL if no live demo
    ARRAY['Node.js', 'Express', 'PostgreSQL'],  -- List all technologies used
    'Backend Development',  -- Category: Backend Development, Database Management, DevOps, etc.
    true  -- Set to true for featured projects
),
(
    'Your Project 2 Title',
    'Describe your second project here. Focus on backend aspects like API design, database optimization, etc.',
    '/project2-image.jpg',
    'https://github.com/Sairam12konda/your-repo-2',
    NULL,  -- No live demo
    ARRAY['Python', 'Django', 'MongoDB', 'Redis'],
    'Backend Development',
    false
),
(
    'Your Project 3 Title',
    'Describe your third project here. Maybe a database optimization project or API development.',
    '/project3-image.jpg',
    'https://github.com/Sairam12konda/your-repo-3',
    'https://your-live-demo-3.com',
    ARRAY['Java', 'Spring Boot', 'MySQL', 'Docker'],
    'Backend Development',
    true
);

-- Add more projects as needed...
-- Copy and paste the INSERT statement above for each additional project 