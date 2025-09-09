1. Introduction
1.1 Purpose
This document outlines the business requirements for the Interaction Portal / App that will automate the idea conceptualization process from submission to JIRA CR creation and tracking. The portal will offer stage-wise visibility, strict date tracking for each stage, and role-specific dashboards showing only relevant data for the logged-in user.
1.2 Objectives
•	Standardize and digitize the conceptualization workflow.
•	Provide real-time tracking from idea creation to JIRA CR deployment.
•	Maintain both start date and end date for every workflow stage.
•	Enable iteration handling without losing original stage start date.
•	Deliver role-based dashboards to enhance focus and reduce clutter.
1.3 Scope
•	The portal will include:
•	AD-based user authentication.
•	Idea creation and submission functionality.
•	Business PMO review and approach note preparation.
•	Sales Account Manager signoff/rework request functionality.
•	JIRA CR tracking with ageing and status updates.
•	Notification system for workflow events.
________________________________________
2. Stakeholders
Role								Responsibilities
Sales Account Manager (SAM)	Creates and submits ideas to Business PMO, reviews approach notes, approves or requests rework.
Business PMO	Reviews ideas, prepares approach notes, sends for SAM signoff, raises JIRA CRs post-approval.
System Admin					Manages user roles, permissions, and configurations.
 
________________________________________
3. Workflow Overview
3.1 Stages
•	Idea Creation → SAM enters details and submits.
•	Review & Approach Note Creation → Business PMO drafts approach note.
•	Signoff → SAM approves or requests rework.
•	JIRA CR Creation → PMO raises CR after SAM approval.
•	CR Tracking → Status monitored until deployment completion.
 
3.2 Date Tracking Rules
•	Start Date – Captured only once when stage first starts.
•	End Date – Overwritten each time stage completion occurs.
________________________________________
4. Functional Requirements
4.1 Login Page
•	Authentication: AD-based (user ID & password).
•	Access Control: Role-based feature visibility.
•	Security: HTTPS, encrypted credentials, session timeouts.
________________________________________
4.2 Dashboard (Only for logged-in user’s data)
•	Ideas in Conceptualization – Created but not yet moved to approach note stage.
•	Approach Notes Awaited – Sent to PMO, note pending.
•	Approval Pending (Pending with Me for Review) – Requires action by logged-in user.
•	Conceptualization Completed – Ideas finalized and CR created.
•	Activity Details – Latest 5 items (descending order) with full stage history; older items in “View More” page.
•	New Idea – Opens Idea Creation Page.
________________________________________
4.3 Idea Creation Page
Fields:
•	Idea Title – Provided by SAM.
•	Category – Dropdown with predefined values: 
•	Process Integration with Partner
•	Configuration Changes
•	Product Configuration
•	Compliance & KYC Requirements
•	Policy Issuance & Claims
•	Payments & Finance
•	Customer Service & CRM (BALIC & Partner)
•	MIS, Data Requirement & Reporting Parameters
•	Document Handling
•	UI / UX / Wireframe / VD
•	UAT, SIT & Prod Deployment
•	Issues & Bugs
•	Partner Name – Dropdown to select partner.
•	Benefit Description – High-level benefits and outcomes.
•	Detailed Description – Full background and scope.
•	Additional Requirements – Optional supporting details.
•	Expected End Date – Estimated completion date for conceptualization phase.
•	System Action: Generates Interaction ID upon save/submit.
________________________________________
 
4.4 Approval Flow
•	PMO sends approach note to SAM for signoff.
•	SAM Actions:
•	Approve → PMO creates JIRA CR.
•	Request Rework → 
•	Select “Reason for Rework” from dropdown (e.g., Missing Details, Incorrect Data, Scope Clarification Needed, Others).
•	Enter comments in free-text Rework Details box.
•	Sends back to PMO for revision.
________________________________________
4.5 JIRA & CR Tracking Page
•	For each Interaction ID, display:
•	JIRA ID
•	Header (Summary)
•	Partner Name
•	Status (e.g., BRD Walkthrough, SIT in Progress, Ready for Deployment)
•	Assignee
•	Create Date
•	Ageing (Days in Current Stage) – Auto-calculated based on current date minus stage start date.
•	Functionalities:
•	Search by Interaction ID, Partner, Status.
•	Filter by date range.
•	Sort by ageing to highlight overdue items.
•	Real-time sync with JIRA API.
________________________________________
4.6 Profile & Notifications
•	Profile management for user details.
•	Configurable notifications for: 
•	Idea submission confirmation
•	Approach note creation
•	Signoff request
•	CR creation
•	JIRA status updates
•	Option to enable/disable specific notification types.
________________________________________
5. Non-Functional Requirements
•	Security: AD-based login, encrypted API calls, strict role-based access.
•	Performance: Load dashboard in ≤3 seconds for up to 10,000 records.
•	Scalability: Handle 500+ concurrent sessions without noticeable delay.
•	Integration: Seamless JIRA API integration for status sync.
•	Usability: Intuitive UI with minimal clicks to complete tasks.
________________________________________
 
6. Reporting & Analytics
•	Stage-wise turnaround time based on Start & End Dates.
•	Ageing reports to identify bottlenecks.
•	Category & partner-wise CR performance statistics.
•	Iteration tracking for rework cycles.
________________________________________
7. Assumptions & Dependencies
•	AD and JIRA integrations will be available before deployment.
•	Role definitions remain unchanged during build.
•	API access to JIRA has required scopes.
