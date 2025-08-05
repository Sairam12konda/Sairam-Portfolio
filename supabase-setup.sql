-- Supabase Database Setup for Sairam's Portfolio
-- Run these SQL commands in your Supabase SQL Editor

-- 1. Create Projects Table
CREATE TABLE IF NOT EXISTS projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    image_url VARCHAR(500),
    github_url VARCHAR(500),
    live_url VARCHAR(500),
    technologies TEXT[],
    category VARCHAR(100),
    featured BOOLEAN DEFAULT false,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);

-- 2. Create Certificates Table
CREATE TABLE IF NOT EXISTS certificates (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    issuer VARCHAR(255),
    image_url VARCHAR(500),
    certificate_url VARCHAR(500),
    issue_date DATE,
    expiry_date DATE,
    category VARCHAR(100),
    featured BOOLEAN DEFAULT false,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);

-- 3. Enable Row Level Security (RLS)
ALTER TABLE projects ENABLE ROW LEVEL SECURITY;
ALTER TABLE certificates ENABLE ROW LEVEL SECURITY;

-- 4. Create Policies for Public Read Access
CREATE POLICY "Allow public read access to projects" ON projects
    FOR SELECT USING (true);

CREATE POLICY "Allow public read access to certificates" ON certificates
    FOR SELECT USING (true);

-- 5. Insert Sample Backend-Focused Projects
INSERT INTO projects (title, description, image_url, github_url, live_url, technologies, category, featured) VALUES
(
    'RESTful API for E-commerce',
    'Built a comprehensive REST API for an e-commerce platform using Node.js, Express, and PostgreSQL. Features include user authentication, product management, order processing, and payment integration.',
    '/api-project.jpg',
    'https://github.com/Sairam12konda/ecommerce-api',
    'https://ecommerce-api-demo.vercel.app',
    ARRAY['Node.js', 'Express.js', 'PostgreSQL', 'JWT', 'Stripe API'],
    'Backend Development',
    true
),
(
    'Microservices Architecture',
    'Developed a microservices-based application with separate services for user management, product catalog, and order processing. Used Docker for containerization and Redis for caching.',
    '/microservices.jpg',
    'https://github.com/Sairam12konda/microservices-demo',
    'https://microservices-demo.vercel.app',
    ARRAY['Node.js', 'Docker', 'Redis', 'MongoDB', 'RabbitMQ'],
    'Backend Development',
    true
),
(
    'Database Optimization Project',
    'Optimized database performance for a large-scale application by implementing proper indexing, query optimization, and caching strategies. Improved query response time by 70%.',
    '/database-opt.jpg',
    'https://github.com/Sairam12konda/db-optimization',
    NULL,
    ARRAY['PostgreSQL', 'Redis', 'SQL Optimization', 'Indexing'],
    'Database Management',
    false
),
(
    'Authentication System',
    'Built a secure authentication system with JWT tokens, password hashing, role-based access control, and OAuth integration with Google and GitHub.',
    '/auth-system.jpg',
    'https://github.com/Sairam12konda/auth-system',
    'https://auth-demo.vercel.app',
    ARRAY['Node.js', 'JWT', 'bcrypt', 'OAuth', 'MongoDB'],
    'Backend Development',
    false
),
(
    'Real-time Chat API',
    'Developed a real-time chat application backend using WebSockets, Node.js, and Redis for message persistence and real-time communication.',
    '/chat-api.jpg',
    'https://github.com/Sairam12konda/chat-api',
    'https://chat-demo.vercel.app',
    ARRAY['Node.js', 'Socket.io', 'Redis', 'MongoDB'],
    'Backend Development',
    false
),
(
    'Cloud Deployment Pipeline',
    'Created a CI/CD pipeline for automated deployment to AWS using GitHub Actions, Docker, and AWS ECS with load balancing and auto-scaling.',
    '/devops.jpg',
    'https://github.com/Sairam12konda/devops-pipeline',
    NULL,
    ARRAY['AWS', 'Docker', 'GitHub Actions', 'Terraform', 'ECS'],
    'DevOps',
    false
);

-- 6. Insert Sample Certificates
INSERT INTO certificates (title, issuer, image_url, certificate_url, issue_date, category, featured) VALUES
(
    'AWS Certified Developer Associate',
    'Amazon Web Services',
    '/aws-cert.jpg',
    'https://aws.amazon.com/verification',
    '2024-01-15',
    'Cloud Computing',
    true
),
(
    'MongoDB Database Administrator',
    'MongoDB University',
    '/mongodb-cert.jpg',
    'https://university.mongodb.com/course_completion',
    '2023-11-20',
    'Database Management',
    true
),
(
    'Node.js Backend Development',
    'Udemy',
    '/nodejs-cert.jpg',
    'https://udemy.com/certificate',
    '2023-09-10',
    'Backend Development',
    false
),
(
    'Docker and Kubernetes',
    'Coursera',
    '/docker-cert.jpg',
    'https://coursera.org/verify',
    '2023-08-05',
    'DevOps',
    false
),
(
    'PostgreSQL Database Design',
    'PostgreSQL University',
    '/postgresql-cert.jpg',
    'https://postgresql.org/certificate',
    '2023-07-15',
    'Database Management',
    false
);

-- 7. Create indexes for better performance
CREATE INDEX IF NOT EXISTS idx_projects_category ON projects(category);
CREATE INDEX IF NOT EXISTS idx_projects_featured ON projects(featured);
CREATE INDEX IF NOT EXISTS idx_certificates_category ON certificates(category);
CREATE INDEX IF NOT EXISTS idx_certificates_featured ON certificates(featured); 