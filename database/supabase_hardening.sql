/**
 * SUPABASE SECURITY SCHEMA - PRODUCTION LEVEL AUTHENTICATION LOCK
 * INSTRUCTIONS: Replace 'YOUR_ADMIN_EMAIL' with your actual administrator email before execution.
 */

-- 1. DROP EXISTING RELAXED POLICIES
DROP POLICY IF EXISTS "Admin All Projects" ON projects;
DROP POLICY IF EXISTS "Admin All Services" ON services;
DROP POLICY IF EXISTS "Admin All Skills" ON skills;
DROP POLICY IF EXISTS "Admin All Messages" ON messages;
DROP POLICY IF EXISTS "Admin All Social Links" ON social_links;
DROP POLICY IF EXISTS "Admin All About" ON about;
DROP POLICY IF EXISTS "Admin All Profile" ON profile;
DROP POLICY IF EXISTS "Admin All Experience" ON experience;
DROP POLICY IF EXISTS "Admin All Certificates" ON certificates;

-- 2. CREATE RIGID EMAIL-BACKED POLICIES
-- Only the authenticated administrator (matching YOUR_ADMIN_EMAIL) can modify data.

-- Projects
CREATE POLICY "Strict Email Owner Projects" ON projects
FOR ALL TO authenticated
USING (auth.jwt() ->> 'email' = 'YOUR_ADMIN_EMAIL')
WITH CHECK (auth.jwt() ->> 'email' = 'YOUR_ADMIN_EMAIL');

-- Services
CREATE POLICY "Strict Email Owner Services" ON services
FOR ALL TO authenticated
USING (auth.jwt() ->> 'email' = 'YOUR_ADMIN_EMAIL')
WITH CHECK (auth.jwt() ->> 'email' = 'YOUR_ADMIN_EMAIL');

-- Skills
CREATE POLICY "Strict Email Owner Skills" ON skills
FOR ALL TO authenticated
USING (auth.jwt() ->> 'email' = 'YOUR_ADMIN_EMAIL')
WITH CHECK (auth.jwt() ->> 'email' = 'YOUR_ADMIN_EMAIL');

-- About
CREATE POLICY "Strict Email Owner About" ON about
FOR ALL TO authenticated
USING (auth.jwt() ->> 'email' = 'YOUR_ADMIN_EMAIL')
WITH CHECK (auth.jwt() ->> 'email' = 'YOUR_ADMIN_EMAIL');

-- Social Links
CREATE POLICY "Strict Email Owner Socials" ON social_links
FOR ALL TO authenticated
USING (auth.jwt() ->> 'email' = 'YOUR_ADMIN_EMAIL')
WITH CHECK (auth.jwt() ->> 'email' = 'YOUR_ADMIN_EMAIL');

-- Messages
CREATE POLICY "Strict Email Owner Messages" ON messages
FOR ALL TO authenticated
USING (auth.jwt() ->> 'email' = 'YOUR_ADMIN_EMAIL');

-- Profile
CREATE POLICY "Strict Email Owner Profile" ON profile
FOR ALL TO authenticated
USING (auth.jwt() ->> 'email' = 'YOUR_ADMIN_EMAIL')
WITH CHECK (auth.jwt() ->> 'email' = 'YOUR_ADMIN_EMAIL');

-- Experience
CREATE POLICY "Strict Email Owner Experience" ON experience
FOR ALL TO authenticated
USING (auth.jwt() ->> 'email' = 'YOUR_ADMIN_EMAIL')
WITH CHECK (auth.jwt() ->> 'email' = 'YOUR_ADMIN_EMAIL');

-- Certificates
CREATE POLICY "Strict Email Owner Certificates" ON certificates
FOR ALL TO authenticated
USING (auth.jwt() ->> 'email' = 'YOUR_ADMIN_EMAIL')
WITH CHECK (auth.jwt() ->> 'email' = 'YOUR_ADMIN_EMAIL');

-- 3. STORAGE BUCKET LOCKDOWN
-- Ensure all buckets (profile-images, project-images, resumes, certificates, company-logos, gallery)
-- utilize identical email restriction policies for write operations.
