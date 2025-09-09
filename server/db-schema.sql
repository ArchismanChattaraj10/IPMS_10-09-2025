-- Table: ipms.idea_status_history
CREATE TABLE IF NOT EXISTS ipms.idea_status_history (
    id SERIAL PRIMARY KEY,
    idea_id INTEGER REFERENCES ipms.ideas(id) ON DELETE CASCADE,
    status TEXT NOT NULL,
    changed_by VARCHAR(100) NOT NULL,
    changed_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    notes TEXT
);
-- Table: ipms.ideas
CREATE SCHEMA IF NOT EXISTS ipms;

CREATE TABLE IF NOT EXISTS ipms.ideas (
    id SERIAL PRIMARY KEY,
    title TEXT NOT NULL,
    benefit_description TEXT,
    roi TEXT,
    roi_of_idea TEXT,
    special_notes TEXT,
    freeze_point TEXT,
    interaction_id VARCHAR(100) UNIQUE NOT NULL,
    partner_name TEXT,
    created_by VARCHAR(100) NOT NULL,
    expected_date_of_delivery DATE,
    expected_end_date DATE,
    category TEXT,
    status TEXT,
    current_stage TEXT,
    assigned_to_pmo VARCHAR(100),
    approach_note TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE IF NOT EXISTS ipms.stage_history (
    id SERIAL PRIMARY KEY,
    idea_id INTEGER REFERENCES ipms.ideas(id) ON DELETE CASCADE,
    stage_name TEXT NOT NULL,
    start_date DATE,
    end_date DATE
);

-- Table: ipms.comments
CREATE TABLE IF NOT EXISTS ipms.comments (
    id SERIAL PRIMARY KEY,
    idea_id INTEGER REFERENCES ipms.ideas(id) ON DELETE CASCADE,
    text TEXT NOT NULL,
    created_by VARCHAR(100) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    type TEXT
);

-- Table: ipms.approval_history
CREATE TABLE IF NOT EXISTS ipms.approval_history (
    id SERIAL PRIMARY KEY,
    idea_id INTEGER REFERENCES ipms.ideas(id) ON DELETE CASCADE,
    action TEXT NOT NULL,
    comment TEXT,
    created_by VARCHAR(100) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    approach_note_version INTEGER
);


-- Table: ipms.users
CREATE TABLE IF NOT EXISTS ipms.users (
    id UUID PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    user_id VARCHAR(100) UNIQUE NOT NULL, -- AD-based user ID
    role VARCHAR(50) NOT NULL,
    department VARCHAR(100),
    avatar TEXT,
    is_active BOOLEAN NOT NULL DEFAULT TRUE
);
-- Demo users seed data
INSERT INTO ipms.users (id, name, email, user_id, role, department, avatar, is_active) VALUES
('user-sam-1', 'Archisman Chattaraj', 'archisman.chattaraj@company.com', 'achattaraj', 'Sales Account Manager', 'Sales - Enterprise', 'https://api.dicebear.com/7.x/avataaars/svg?seed=Archisman', TRUE),
('user-sam-2', 'Chayan Chakraborty', 'chayan.chakraborty@company.com', 'cchakraborty', 'Sales Account Manager', 'Sales - SMB', 'https://api.dicebear.com/7.x/avataaars/svg?seed=Chayan', TRUE),
('user-sam-3', 'Pradipta Ghoshal', 'pradipta.ghoshal@company.com', 'pghoshal', 'Sales Account Manager', 'Sales - Partner Relations', 'https://api.dicebear.com/7.x/avataaars/svg?seed=Pradipta', TRUE),
('user-pmo-1', 'Srilekha Reddy', 'srilekha.reddy@company.com', 'sreddy', 'Business PMO', 'Business Operations', 'https://api.dicebear.com/7.x/avataaars/svg?seed=Srilekha', TRUE),
('user-pmo-2', 'Mayur Gaikwad', 'mayur.gaikwad@company.com', 'mgaikwad', 'Business PMO', 'Business Operations', 'https://api.dicebear.com/7.x/avataaars/svg?seed=Mayur', TRUE),
('user-admin-1', 'Archisman Chattaraj', 'admin.archisman@company.com', 'admin_achattaraj', 'System Admin', 'IT Administration', 'https://api.dicebear.com/7.x/avataaars/svg?seed=AdminArchisman', TRUE);

-- TL users seed data
INSERT INTO ipms.users (id, name, email, user_id, role, department, avatar, is_active) VALUES
('user-sam-tl-1', 'Ram', 'ram.samtl@company.com', 'ram_samtl', 'Sales Account Manager TL', 'Sales - Team Lead', 'https://api.dicebear.com/7.x/avataaars/svg?seed=Ram', TRUE),
('user-pmo-tl-1', 'Ayushi', 'ayushi.pmotl@company.com', 'ayushi_pmotl', 'Business PMO TL', 'Business Operations - Team Lead', 'https://api.dicebear.com/7.x/avataaars/svg?seed=Ayushi', TRUE);

