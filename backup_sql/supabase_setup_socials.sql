-- 1. Create Social Links table
CREATE TABLE IF NOT EXISTS social_links (
    id SERIAL PRIMARY KEY,
    twitter TEXT,
    github TEXT,
    linkedin TEXT,
    email TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT timezone('utc'::text, now()) NOT NULL
);

-- 2. Enable RLS
ALTER TABLE social_links ENABLE ROW LEVEL SECURITY;

-- 3. Define Policies
CREATE POLICY "Public Read Social Links" ON social_links FOR SELECT USING (true);
CREATE POLICY "Admin All Social Links" ON social_links FOR ALL TO authenticated USING (true);

-- 4. Initial Seed Record
INSERT INTO social_links (id, twitter, github, linkedin, email) 
VALUES (1, 'https://twitter.com/YOUR_TWITTER', 'https://github.com/YOUR_GITHUB', 'https://linkedin.com/in/YOUR_LINKEDIN', 'YOUR_ADMIN_EMAIL')
ON CONFLICT (id) DO NOTHING;
