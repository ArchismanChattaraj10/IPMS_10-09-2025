-- Stored Procedure: Save Idea
CREATE OR REPLACE FUNCTION ipms.save_idea(
    p_title TEXT,
    p_benefit_description TEXT,
    p_interaction_id VARCHAR,
    p_partner_name TEXT,
    p_created_by VARCHAR,
    p_expected_end_date DATE,
    p_category TEXT,
    p_status TEXT,
    p_current_stage TEXT,
    p_assigned_to_pmo VARCHAR,
    p_approach_note TEXT
) RETURNS VOID AS $$
BEGIN
    INSERT INTO ipms.ideas (
        title, benefit_description, interaction_id, partner_name, created_by, expected_end_date, category, status, current_stage, assigned_to_pmo, approach_note
    ) VALUES (
        p_title, p_benefit_description, p_interaction_id, p_partner_name, p_created_by, p_expected_end_date, p_category, p_status, p_current_stage, p_assigned_to_pmo, p_approach_note
    );
END;
$$ LANGUAGE plpgsql;

-- Stored Procedure: Add Stage History
CREATE OR REPLACE FUNCTION ipms.add_stage_history(
    p_idea_id INTEGER,
    p_stage_name TEXT,
    p_start_date DATE,
    p_end_date DATE
) RETURNS VOID AS $$
BEGIN
    INSERT INTO ipms.stage_history (idea_id, stage_name, start_date, end_date)
    VALUES (p_idea_id, p_stage_name, p_start_date, p_end_date);
END;
$$ LANGUAGE plpgsql;

-- Stored Procedure: Add Comment
CREATE OR REPLACE FUNCTION ipms.add_comment(
    p_idea_id INTEGER,
    p_text TEXT,
    p_created_by VARCHAR,
    p_type TEXT
) RETURNS VOID AS $$
BEGIN
    INSERT INTO ipms.comments (idea_id, text, created_by, type)
    VALUES (p_idea_id, p_text, p_created_by, p_type);
END;
$$ LANGUAGE plpgsql;

-- Stored Procedure: Add Approval History
CREATE OR REPLACE FUNCTION ipms.add_approval_history(
    p_idea_id INTEGER,
    p_action TEXT,
    p_comment TEXT,
    p_created_by VARCHAR,
    p_approach_note_version INTEGER
) RETURNS VOID AS $$
BEGIN
    INSERT INTO ipms.approval_history (idea_id, action, comment, created_by, approach_note_version)
    VALUES (p_idea_id, p_action, p_comment, p_created_by, p_approach_note_version);
END;
$$ LANGUAGE plpgsql;
