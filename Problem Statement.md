# Campus Event Management and Student Progress Tracking System

## Project overview
This Salesforce project provides a student-facing Experience Cloud site for discovering campus events, registering with college details, and checking progress for events they joined. Event organizers manage events, activities, registration status, results, winners, and event photos in Salesforce.

## Problem statement
Campus event information, sign-ups, activity updates, and results can be spread across separate forms, messages, and spreadsheets. This makes it harder for students to find current event information, confirm a registration, and follow event activities. Organizers also need a central way to manage registrations, prevent duplicate sign-ups, communicate event progress, and publish winners and photos. The project addresses this by bringing these tasks together in Salesforce, with student-facing pages and organizer-managed records.

## Objectives
1. Provide a clear Experience Cloud site for campus event information.
2. Let students register and sign in to the site.
3. Capture student identity details and validate them against the student roster.
4. Let students register for events and prevent duplicate active registrations.
5. Support registration status and waitlist/cancellation processes.
6. Show a logged-in student the progress and activities for selected events they registered for.
7. Let organizers maintain event activities, statuses, results, winners, and photos.
8. Keep event-related records and files visible to the intended site audience through Salesforce access settings.

## Epics and user stories

### Epic 1 — Student access
- **As a student,** I want to create a site account with my name, college email, and roll number so I can use the event portal.
- **As a student,** I want to sign in and sign out securely so my event information is associated with my account.
- **Acceptance:** registration creates an external user with the intended student profile; duplicate or invalid account details show a clear message.

### Epic 2 — Event discovery and registration
- **As a student,** I want to view available events and their dates, venue, club, and capacity so I can choose an event.
- **As a student,** I want to register for an event and receive a clear confirmation or waitlist outcome.
- **As an organizer,** I want duplicate active registrations prevented so capacity and attendee lists stay accurate.
- **As a student,** I want to cancel my registration when plans change so the organizer can update availability.
- **Acceptance:** registration is linked to the correct student and event; duplicate check considers non-cancelled registrations; status is visible to organizers.

### Epic 3 — Event activity progress
- **As a student,** I want to select an event I registered for and see its activities and statuses so I know what is complete or upcoming.
- **As a student,** I want a progress summary and chart for the selected event so I can understand overall completion quickly.
- **As an organizer,** I want to update activity statuses so student progress reflects the latest event plan.
- **Acceptance:** site checks the signed-in student's roster identity; event progress is limited to a selected registered event; activity counts and progress reflect Salesforce data.

### Epic 4 — Event results and photos
- **As an organizer,** I want to publish winners and event photos after an event so students can see its outcomes.
- **As a student,** I want to see results and photos for a completed event so I can review the outcome.
- **Acceptance:** results are shown only when present and the event is completed; site users have the necessary record and file access.

### Epic 5 — Organizer administration
- **As an organizer,** I want to manage College, Club, College Event, Student, Registration, and Event Activity records in Salesforce so the site uses a single source of information.
- **As an administrator,** I want profiles, flow access, object access, and record/file sharing configured for the student audience so students can use only intended features.

## Scope and assumptions
The current implementation is a Salesforce Developer Edition project. The student roster and event data are maintained in Salesforce. Exact availability, validation rules, and site access depend on the org’s configured profiles, flows, fields, sharing settings, and Experience Cloud publication state.
