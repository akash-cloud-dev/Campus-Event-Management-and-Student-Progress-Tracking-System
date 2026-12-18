# Project Implementation Documentation

## Project
**Campus Event Management and Student Progress Tracking System**

## Purpose and status
This document records the implementation and is intended to be updated as the Salesforce org changes. The repository contains Salesforce DX source retrieved from a development org, including the custom data model, flows, Apex, and an LWC. It does not fully package the Experience Builder site configuration, external-user access setup, or sample data. Verify those in the target org before a deployment or demo.

Capture dated screenshots as the project evolves. Use synthetic data and crop browser account details, student emails, roll numbers, and other personal information.

## Platform
- Salesforce Developer Edition and Salesforce DX source format.
- Experience Cloud site label observed during implementation: **VBIT Events**; URL path: `/vbitevents/`.
- Salesforce API version in the project metadata: **68.0**.
- Authenticate to your own development org before deploying. Never commit `.sf`, `.sfdx`, credentials, or local secrets.

## Data model

| Object | Purpose / key relationships |
| --- | --- |
| `College__c` | Parent record for clubs. |
| `Club__c` | Club record associated with a college. |
| `Club_Member__c` | Club membership and role details. |
| `College_Event__c` | Event dates, venue, status, capacity, results, progress metrics, and club relationship. |
| `Student__c` | Student roster used to verify college email and roll number. |
| `Registrations__c` | Student/event registration and registration status. |
| `College_Event_Activity__c` | Child activity records with status, description, and start/end times. |

Confirm field-level requirements and relationships in the target org before using this document as a deployment specification.

## Application architecture

### Experience Cloud
Students use the site to sign up or sign in, discover events, register, and review event progress. The Home page and Event Progress page use separate screen flows. Site login, self-registration, page assignments, navigation, publication, and user profiles are configured in Experience Workspaces / Experience Builder and are not fully represented by the source currently in this repository.

### Screen flows included in source
- `Student_Event_Registration` — student/event registration and duplicate checks.
- `Event_Progress_Activities` — roster verification, event selection, registration lookup, event activities, and progress display.
- `Cancel_My_Registration` — registration cancellation.
- `Waitlist_Seat_Offer`, `Waitlist_Offer_Response`, `Waitlist_Offer_Declined`, and `Waitlist_Offer_Expiry` — waitlist offer lifecycle.
- `Close_Registration_at_Deadline` — registration deadline handling.
- `Update_Event_Seat_Availability` — seat availability updates.

Check each flow's active version and profile access in the target org. The retrieved metadata may reference org-specific fields, formulas, and configuration.

### Progress component
- `EventProgressController` queries registered events for the signed-in user's email and returns event progress and activity counts.
- `eventProgressCard` renders the progress summary and can be configured with a selected event ID when used as a flow screen component.
- Keep the page-level component separate from the flow screen component. A page-level instance does not automatically receive the selected event from a screen flow.

### Event results and photos
Organizers maintain winners/results on the College Event record in the rich-text `Event_Results__c` field. Images added to Salesforce Files must be linked to the event and have suitable customer access to display for site users. Verify access using a signed-in student account, not only as an administrator.

## Sharing and access notes
Observed in the provided Salesforce setup screenshots:
- College Event and Club organization-wide defaults were **Controlled by Parent**.
- College organization-wide defaults showed **Internal: Public Read/Write** and **External: public Read only**, with hierarchy access enabled.
- File sharing showed Customer Access enabled with Viewer access for the College Event record.

These are org-specific settings, not security recommendations. Verify actual profile/permission-set access and test as an external student user. Do not broaden external access simply to make an image visible; grant the minimum access required.

## Local source contents
- `classes/` — Apex progress controller and test class.
- `flows/` — the student-facing and event lifecycle flows listed above.
- `lwc/eventProgressCard/` — progress-card component and Jest test.
- `objects/` — object definitions, custom fields, and list views for the project data model.
- `scripts/` — example Apex and SOQL files.

The source was retrieved from a development org. Experience Builder configuration, profiles/permission sets, community publication settings, and records may still need separate setup or retrieval.

## Verification checklist
- [ ] Confirm the intended Experience Cloud site is published and its Home and Event Progress pages are assigned correctly.
- [ ] Confirm self-registration creates the intended external user and that a test student can sign in.
- [ ] Verify a student roster entry using synthetic email and roll-number values.
- [ ] Submit an event registration; confirm the record is created and linked to the intended event.
- [ ] Try a duplicate active registration and confirm the expected duplicate message.
- [ ] Select a registered event on Event Progress; confirm the activity list and progress summary match Salesforce data.
- [ ] Test cancellation and waitlist outcomes.
- [ ] Confirm event results and a linked image display to a signed-in student when the event is completed.
- [ ] Review external-user permissions and file visibility after any access changes.
- [ ] Run the Apex and LWC tests in the development org before presenting or deploying.

## Known follow-up
The earlier tmpVar1 error in the page-level My Event Progress component was resolved. The student Event Progress experience uses the Event Progress screen flow and the event progress component as configured in the site.

## Screenshot log
Screenshots
Dated, privacy-safe screenshots are included in Project Implementation Documentation.md. They show the student registration experience, event progress, completed-event results and photos, Experience Builder page placement, and relevant sharing settings. Student email addresses, roll numbers, and browser account details are hidden.

Self-registration 
<img width="959" height="574" alt="Screenshot 2026-12-18 111318" src="https://github.com/user-attachments/assets/16b1bc8d-4e0e-4b9a-b072-e72ab8ed2c79" />
Registration confirmation and Salesforce registration record using sample data
<img width="960" height="600" alt="Screenshot 2026-12-18 111445" src="https://github.com/user-attachments/assets/f9be13ce-4c08-4a0f-9240-bed1ed365b0b" />
<img width="959" height="536" alt="Screenshot 2026-12-13 222120" src="https://github.com/user-attachments/assets/5454ef79-3140-4f1f-b8a6-d3224991c747" />
Event Progress with selected event, chart, and activities
<img width="960" height="600" alt="Screenshot 2026-12-18 111712" src="https://github.com/user-attachments/assets/eef762fc-04a9-49db-8031-0562d482240d" />
Completed-event results and photo
<img width="960" height="600" alt="Screenshot 2026-12-13 220226" src="https://github.com/user-attachments/assets/88159069-bd17-44c7-98a8-a4162afe23c6" />
<img width="960" height="600" alt="Screenshot 2026-12-13 220237" src="https://github.com/user-attachments/assets/4cb6ed4f-cb83-4fcf-8d9d-62601a15711a" />
<img width="960" height="600" alt="image" src="https://github.com/user-attachments/assets/656956bb-6f1f-4dfe-84b5-fe0cc1b54933" />
Experience Builder page placement
<img width="960" height="600" alt="Screenshot 2026-12-18 111840" src="https://github.com/user-attachments/assets/a716dcdf-5ec9-43f7-9ab1-acd174197bd6" />
Relevant sharing and access settings
<img width="763" height="124" alt="Screenshot 2026-12-13 214828" src="https://github.com/user-attachments/assets/7bf2002d-8d1c-44f4-a91e-25d97fe5cc25" />
      
Flow element descriptions and canvas screenshots are documented in the implementation steps of Project Implementation Documentation.md.
