-- ==========================================
-- SUPABASE DATABASE SCHEMA SETUP
-- Target: Ankit Kumar Portfolio (Independent)
-- ==========================================

-- Enable UUID extension if not present
CREATE EXTENSION IF NOT EXISTS "uuid-ossp";

-- Drop existing tables if they exist (clean reset)
DROP TABLE IF EXISTS messages CASCADE;
DROP TABLE IF EXISTS projects CASCADE;
DROP TABLE IF EXISTS certificates CASCADE;
DROP TABLE IF EXISTS experience CASCADE;
DROP TABLE IF EXISTS skills CASCADE;
DROP TABLE IF EXISTS services CASCADE;
DROP TABLE IF EXISTS social_links CASCADE;
DROP TABLE IF EXISTS about CASCADE;
DROP TABLE IF EXISTS profile CASCADE;

-- 1. Profile Table (Single Row)
CREATE TABLE profile (
    id SERIAL PRIMARY KEY,
    image_url TEXT,
    role TEXT DEFAULT 'Full-stack Web Developer'
);

-- 2. About Table (Single Row)
CREATE TABLE about (
    id SERIAL PRIMARY KEY,
    title TEXT,
    description TEXT,
    email TEXT,
    resume_url TEXT,
    updated_at TIMESTAMPTZ DEFAULT now()
);

-- 3. Social Links Table (Single Row)
CREATE TABLE social_links (
    id SERIAL PRIMARY KEY,
    twitter TEXT,
    github TEXT,
    linkedin TEXT,
    email TEXT,
    created_at TIMESTAMPTZ DEFAULT now()
);

-- 4. Services Table (Multiple Rows)
CREATE TABLE services (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    title TEXT NOT NULL,
    description TEXT,
    icon TEXT DEFAULT 'Code',
    created_at TIMESTAMPTZ DEFAULT now()
);

-- 5. Skills Table (Multiple Rows)
CREATE TABLE skills (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    name TEXT NOT NULL,
    category TEXT DEFAULT 'Frontend',
    percentage INTEGER DEFAULT 80,
    created_at TIMESTAMPTZ DEFAULT now()
);

-- 6. Experience Table (Multiple Rows)
CREATE TABLE experience (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    role TEXT NOT NULL,
    company TEXT NOT NULL,
    duration TEXT NOT NULL,
    description TEXT,
    logo_url TEXT,
    created_at TIMESTAMPTZ DEFAULT now()
);

-- 7. Certificates Table (Multiple Rows)
CREATE TABLE certificates (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    title TEXT NOT NULL,
    issuer TEXT NOT NULL,
    date TEXT NOT NULL,
    image_url TEXT,
    verify_link TEXT,
    created_at TIMESTAMPTZ DEFAULT now()
);

-- 8. Projects Table (Multiple Rows)
CREATE TABLE projects (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    title TEXT NOT NULL,
    description TEXT,
    image_url TEXT,
    live_url TEXT,
    github_url TEXT,
    tech_stack TEXT,
    created_at TIMESTAMPTZ DEFAULT now()
);

-- 9. Messages Table (Inbox Log)
CREATE TABLE messages (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    name TEXT NOT NULL,
    email TEXT NOT NULL,
    subject TEXT,
    message TEXT NOT NULL,
    created_at TIMESTAMPTZ DEFAULT now()
);

-- ==========================================
-- ROW LEVEL SECURITY (RLS) ACTIVATION
-- ==========================================

ALTER TABLE profile ENABLE ROW LEVEL SECURITY;
ALTER TABLE about ENABLE ROW LEVEL SECURITY;
ALTER TABLE social_links ENABLE ROW LEVEL SECURITY;
ALTER TABLE services ENABLE ROW LEVEL SECURITY;
ALTER TABLE skills ENABLE ROW LEVEL SECURITY;
ALTER TABLE experience ENABLE ROW LEVEL SECURITY;
ALTER TABLE certificates ENABLE ROW LEVEL SECURITY;
ALTER TABLE projects ENABLE ROW LEVEL SECURITY;
ALTER TABLE messages ENABLE ROW LEVEL SECURITY;

-- ==========================================
-- SECURITY POLICIES (AUTHENTICATED WRITE)
-- ==========================================

-- Profile Policies
CREATE POLICY "Public Read Profile" ON profile FOR SELECT USING (true);
CREATE POLICY "Admin All Profile" ON profile FOR ALL TO authenticated USING (true);

-- About Policies
CREATE POLICY "Public Read About" ON about FOR SELECT USING (true);
CREATE POLICY "Admin All About" ON about FOR ALL TO authenticated USING (true);

-- Social Links Policies
CREATE POLICY "Public Read Social Links" ON social_links FOR SELECT USING (true);
CREATE POLICY "Admin All Social Links" ON social_links FOR ALL TO authenticated USING (true);

-- Services Policies
CREATE POLICY "Public Read Services" ON services FOR SELECT USING (true);
CREATE POLICY "Admin All Services" ON services FOR ALL TO authenticated USING (true);

-- Skills Policies
CREATE POLICY "Public Read Skills" ON skills FOR SELECT USING (true);
CREATE POLICY "Admin All Skills" ON skills FOR ALL TO authenticated USING (true);

-- Experience Policies
CREATE POLICY "Public Read Experience" ON experience FOR SELECT USING (true);
CREATE POLICY "Admin All Experience" ON experience FOR ALL TO authenticated USING (true);

-- Certificates Policies
CREATE POLICY "Public Read Certificates" ON certificates FOR SELECT USING (true);
CREATE POLICY "Admin All Certificates" ON certificates FOR ALL TO authenticated USING (true);

-- Projects Policies
CREATE POLICY "Public Read Projects" ON projects FOR SELECT USING (true);
CREATE POLICY "Admin All Projects" ON projects FOR ALL TO authenticated USING (true);

-- Messages Policies
CREATE POLICY "Public Insert Messages" ON messages FOR INSERT WITH CHECK (true);
CREATE POLICY "Admin Manage Messages" ON messages FOR ALL TO authenticated USING (true);

-- ==========================================
-- SEED INITIAL EMPTY RECORDS FOR SINGLE-ROW VIEWS
-- (Required to prevent client .single() exceptions)
-- ==========================================

INSERT INTO profile (id, image_url, role) 
VALUES (1, NULL, 'Full-stack Web Developer') 
ON CONFLICT (id) DO NOTHING;

INSERT INTO about (id, title, description, email, resume_url) 
VALUES (1, 'Ankit Kumar', NULL, NULL, NULL) 
ON CONFLICT (id) DO NOTHING;

INSERT INTO social_links (id, twitter, github, linkedin, email) 
VALUES (1, NULL, NULL, NULL, NULL) 
ON CONFLICT (id) DO NOTHING;

-- Reset serial sequences for IDs
SELECT setval('profile_id_seq', 1, true);
SELECT setval('about_id_seq', 1, true);
SELECT setval('social_links_id_seq', 1, true);
