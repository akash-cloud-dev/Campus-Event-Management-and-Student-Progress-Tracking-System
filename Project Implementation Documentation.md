# Project Implementation Documentation

## Project
**Campus Event Management and Student Progress Tracking System**

## Purpose
This is a living implementation log. Add dated screenshots and update the relevant steps whenever the Salesforce configuration changes. Screenshots should avoid showing passwords, access tokens, or unnecessary personal information.

## Platform and source
- Salesforce Developer Edition org with Salesforce DX project source.
- Experience Cloud site label: **VBIT Events**; site URL path seen during setup: `/vbitevents/`.
- Local source includes `force-app/main/default` metadata, Salesforce DX configuration, scripts, and package files.
- Do not commit `.sf` or `.sfdx` authentication/cache folders.

## Architecture and main records
- **College** — parent record for clubs.
- **Club** — master-detail child of College.
- **College Event** (`College_Event__c`) — master-detail child of Club; includes event dates, venue, status, event results, progress metrics, and event file related list.
- **Student** (`Student__c`) — roster entries include college email and student roll number.
- **Registrations** (`Registrations__c`) — links a student/email to an event and tracks registration status.
- **College Event Activities** — child activity records with activity name, status, description, start, and end times.

> Confirm API names against Object Manager before using this document as a deployment specification. The field names below reflect code and screens seen during project work.

## Experience Cloud pages and flows

### Site access and registration
- Login and self-registration are configured in Experience Workspaces Administration → Login & Registration.
- Self-registration uses the VBIT student user profile and the VBIT Students account configured in the org.
- The signup page creates a site user. Roster verification is a separate step used by event flows.

### Student Event Registration flow
- Screen flow embedded on the Home page.
- Collects student/event registration details, checks student roster or account details, lists public/available events, checks for an existing non-cancelled registration, and creates registration data or presents an appropriate outcome.
- Verify the flow is active and allowed for the student profile after edits.

### Event Progress Activities flow
- Screen flow embedded on the Event Progress page.
- Finds the current student's roster record using the signed-in user's email and roll number.
- Lets the student choose an event, retrieves registrations and event activities, and shows event progress and activity rows.
- For completed events, the event results text/rich text can display winners and photos.
- Progress is intended to be scoped to the selected event and the signed-in student's registration.

### Cancellation flow
- A separate flow is used for students to find and cancel a registration or waitlist entry. Confirm its active version and page placement in Experience Builder.

## Apex and Lightning Web Components
- `EventProgressController` supplies progress data to `eventProgressCard`.
- The controller queries `Registrations__c` records with `Registration_Status__c = 'Registered'` and a linked `Event__c`, then returns event name, progress percent, activity counts, event times, and event results.
- `eventProgressCard` displays the event summary/progress and can be configured as a Flow screen component with a selected `eventId` input.
- Keep the Flow output and the page-level component separately configured: a component added at page level may display on multiple pages or without the flow-selected event context.

## Event results and file visibility
1. Organizers edit the College Event record and add winners/results in `Event_Results__c` (Rich Text Area).
2. Images can be inserted using the rich-text editor image button.
3. Images must be linked to the College Event record and have Customer Access enabled with Viewer access for customers.
4. In the configured org, College Event and Club were Controlled by Parent; College had External Access set to Private. College access was changed to Public Read Only so signed-in external site users could access the parent chain and the event image.
5. This setting exposes College records and inherited Club/Event records to external users. Keep it only if those records are intended to be visible to all signed-in site users.

## Manual verification checklist
- [ ] Open the published site in a private/incognito window and confirm login is required.
- [ ] Register a test student and confirm the user is created with the intended profile.
- [ ] Sign in as the test student and submit an event registration.
- [ ] Confirm a Registrations record is created and linked to the intended event/student.
- [ ] Attempt a duplicate active registration and confirm the flow displays the duplicate outcome.
- [ ] Open Event Progress, select the event, and confirm only that event's progress and activities appear.
- [ ] Update an activity in Salesforce and confirm its status/count in the site.
- [ ] Mark/choose a completed event with results; confirm winners and the attached image display to a site student.
- [ ] Test cancellation and verify the registration status changes as expected.
- [ ] Check guest/student permissions and file visibility after any sharing or profile change.

## Known follow-up
A prior site screenshot showed a separate page-level **My Event Progress** component error: `Variable does not exist: tmpVar1`. Confirm that this is resolved or remove the stale page-level component if the flow-based Event Progress page is the intended experience. Recheck the current org before submission.

## Screenshot log
Add dated screenshots here (crop out browser account details when practical):
- Site Home / registration form: pending
- Student Event Registration success and Salesforce registration record: pending
- Event Progress selected event, chart, and activities: pending
- Completed event winners and photo: pending
- Experience Builder page placement: pending
- Relevant setup/access configuration: pending
