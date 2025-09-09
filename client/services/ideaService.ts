import { Idea } from '../../shared/types';

// Type for idea creation request (fields required to create an idea)
export type CreateIdeaRequest = {
  title: string;
  category: string;
  partnerName: string;
  roi: string;
  roiOfIdea: string;
  specialNotes?: string;
  freezePoint?: string;
  expectedDateOfDelivery: Date;
  expectedEndDate: Date;
  createdBy: string;
};

// API helpers
export async function createIdeaAPI(data: any): Promise<Idea> {
  // Only send backend-compatible fields
  // Map camelCase fields to backend snake_case
  console.log('Service payload data:', data);
  const payload = {
    title: data.title || '',
    benefit_description: data.benefitDescription || data.roi || '',
    roi: data.roi || '',
    roi_of_idea: data.roiOfIdea || '',
    special_notes: data.specialNotes || '',
    freeze_point: data.freezePoint || '',
    interaction_id: data.interaction_id || '',
    partner_name: data.partnerName || '',
    created_by: data.created_by || '',
    expected_date_of_delivery: data.expectedDateOfDelivery || new Date(),
    expected_end_date: data.expectedEndDate || data.expectedDateOfDelivery || new Date(),
    category: data.category || '',
    status: data.status || 'Ideas in Conceptualization',
    current_stage: data.currentStage || 'Idea Creation',
    assigned_to_pmo: data.assignedToPMO || null,
    approach_note: data.approachNote ? JSON.stringify(data.approachNote) : null,
    team_id: data.teamId || null,
  };
  console.log('Creating idea with payload:',payload);

  const response = await fetch('/api/ideas', {
    method: 'POST',
    headers: { 'Content-Type': 'application/json' },
    body: JSON.stringify(payload),
  });
  if (!response.ok) {
    throw new Error('Failed to create idea');
  }
  console.log('RESPONSE ABC: ', response.json);
  return await response.json();
}

export async function fetchIdeasAPI(userId?: string): Promise<Idea[]> {
  const url = userId ? `/api/ideas?userId=${userId}` : '/api/ideas';
  const response = await fetch(url);
  if (!response.ok) {
    throw new Error('Failed to fetch ideas');
  }
  return await response.json();
}

export async function updateIdeaAPI(interactionId: string, updates: Partial<Idea>): Promise<Idea> {
  // Map camelCase fields to backend snake_case
  const payload = {
    title: updates.title || '',
    benefit_description: updates.benefitDescription || updates.roi || '',
    roi: updates.roi || '',
    roi_of_idea: updates.roiOfIdea || '',
    special_notes: updates.specialNotes || '',
    freeze_point: updates.freezePoint || '',
    partner_name: updates.partnerName || '',
    created_by: updates.createdBy || '',
    expected_date_of_delivery: updates.expectedDateOfDelivery || new Date(),
    expected_end_date: updates.expectedEndDate || updates.expectedDateOfDelivery || new Date(),
    category: updates.category || '',
    status: updates.status || '',
    current_stage: updates.currentStage || '',
    assigned_to_pmo: updates.assignedToPMO || null,
    approach_note: updates.approachNote ? JSON.stringify(updates.approachNote) : null,
    stageHistory: updates.stageHistory || undefined,
  };
  const response = await fetch(`/api/ideas/${interactionId}`, {
    method: 'PUT',
    headers: { 'Content-Type': 'application/json' },
    body: JSON.stringify(payload),
  });
  if (!response.ok) {
    throw new Error('Failed to update idea');
  }
  return await response.json();
}









