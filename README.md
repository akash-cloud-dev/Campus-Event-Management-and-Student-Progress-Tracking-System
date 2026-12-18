# Campus Event Management and Student Progress Tracking System

A Salesforce Experience Cloud application for campus event discovery, student registration, event activity tracking, and publishing event results.

## Project at a glance

- **Platform:** Salesforce Developer Edition, Salesforce DX, Experience Cloud
- **Primary users:** students and event organizers
- **Repository:** [Campus Event Management and Student Progress Tracking System](https://github.com/akash-cloud-dev/Campus-Event-Management-and-Student-Progress-Tracking-System)
- **Project documentation:** [Problem Statement](Problem%20Statement.md) · [Implementation Documentation](Project%20Implementation%20Documentation.md)

## Features
- Student self-registration and sign-in through the Experience Cloud site.
- Student verification using college email and roll number.
- Event discovery and registration, including duplicate-registration checks.
- Registration cancellation and waitlist offer handling.
- Event activities, status summaries, and student progress through screen flows and the eventProgressCard Lightning Web Component backed by Apex.
- Event results, winners, and photos managed by organizers.
- Event capacity and registration deadline automation.
- Scheduled event reminder emails for students eligible by academic year.
  
## Architecture
Area	Salesforce components
Data	College__c, Club__c, Club_Member__c, College_Event__c, Student__c, Registrations__c, College_Event_Activity__c
Student experience	Experience Cloud pages; Student_Event_Registration, Event_Progress_Activities, and Cancel_My_Registration screen flows; eventProgressCard LWC
Progress	EventProgressController supplies event progress data to the LWC
Registration and waitlist	RegistrationCancellationTrigger, WaitlistPromotionService, WaitlistPromotionEmailJob, and waitlist flows
Event reminders	EventMarketingEmailScheduler selects eligible events; EventMarketingEmailBatch processes students by academic year
Other automation	Close_Registration_at_Deadline and Update_Event_Seat_Availability flows

## Repository layout
force-app/main/default/
  classes/       Apex classes and test classes
  flows/         Student, registration, waitlist, deadline, and seat-availability flows
  lwc/           Event progress Lightning Web Component and Jest test
  objects/       Custom objects, fields, and list views
config/          Salesforce DX scratch-org definition
scripts/         Example Apex and SOQL scripts
Problem Statement.md
Project Implementation Documentation.md
The Experience Cloud site label observed during implementation was VBIT Events, with the URL path /vbitevents/. Site publication, page assignments, external-user access, and sample records may require configuration in the target org.

## Setup and review

1. Install Salesforce CLI and authenticate to a Salesforce development org:
   ```sh
   sf org login web --alias vbit-events-dev
   ```
2. Review the source and org-specific dependencies before deploying. This repository contains Salesforce metadata, but Experience Builder publication, external-user profiles/permissions, site configuration, and sample data may need to be configured separately in the target org.
3. To deploy after reviewing dependencies:
   ```sh
   sf project deploy start --source-dir force-app/main/default --target-org vbit-events-dev
   ```
4. In Experience Builder, verify the site page assignments, flow versions, audience access, and publication state. Test with a dedicated student account and non-sensitive sample data.

The source was retrieved from a development org. Treat it as a project implementation snapshot, not a one-click production deployment package. Do not deploy to production without reviewing access settings, dependencies, and test coverage.

## Security and data handling

- Never commit Salesforce credentials, tokens, `.sf`/`.sfdx` authentication data, or real student records.
- Use synthetic student and event data in screenshots and demos; hide personal details in browser captures.
- Review guest and authenticated external-user access before publishing. The implementation documentation records sharing settings observed during development. Verify the current organization-wide defaults, permission sets, profiles, and file access in the target org before deployment.

## Testing

The repository includes Apex test classes and a Jest test for the LWC. Run the relevant tests in a configured development org before presenting or deploying changes. Test results are not claimed in this README; see the implementation documentation for the project’s recorded test results.

## License

No open-source license has been selected. All rights remain with the repository owner unless a license is added.
