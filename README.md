# Campus Event Management and Student Progress Tracking System

A Salesforce Experience Cloud application for campus event discovery, student registration, event activity tracking, and publishing event results.

## Project at a glance

- **Platform:** Salesforce Developer Edition, Salesforce DX, Experience Cloud
- **Primary users:** students and event organizers
- **Repository:** [Campus Event Management and Student Progress Tracking System](https://github.com/akash-cloud-dev/Campus-Event-Management-and-Student-Progress-Tracking-System)
- **Project documentation:** [Problem Statement](Problem%20Statement.md) · [Implementation Documentation](Project%20Implementation%20Documentation.md)

## Features

- Student self-registration and sign-in through an Experience Cloud site.
- Event registration with checks for student identity and duplicate registrations.
- Registration cancellation and waitlist handling.
- Event activity lists, status summaries, and student progress through a screen flow and Lightning Web Component backed by Apex.
- Organizer-managed event results, winners, and event images.
- Event capacity and registration deadline automation.

## Architecture

| Area | Salesforce components |
| --- | --- |
| Data | `College__c`, `Club__c`, `Club_Member__c`, `College_Event__c`, `Student__c`, `Registrations__c`, `College_Event_Activity__c` |
| Student experience | Experience Cloud site pages, screen flows, `eventProgressCard` LWC |
| Server-side progress | `EventProgressController` Apex class |
| Automation | Registration, progress, cancellation, waitlist, deadline, and seat-availability flows |

## Repository layout

```text
force-app/main/default/
  classes/       Apex controller and test class
  flows/         Student and event process flows
  lwc/           Event progress Lightning Web Component and Jest test
  objects/       Custom objects, fields, and list views
config/          Salesforce DX scratch-org definition
scripts/         Example Apex and SOQL scripts
Problem Statement.md
Project Implementation Documentation.md
```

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
- Review guest and authenticated external-user access before publishing. The included implementation notes record observed sharing settings and call out org-specific access decisions.

## Testing

The repository includes an Apex test class and a Jest test for the LWC. Run the relevant Salesforce Apex and LWC tests in a configured development org before presenting or deploying changes. Test results are not claimed here.

## License

No open-source license has been selected. All rights remain with the repository owner unless a license is added.
