@IsTest
private class WaitlistPromotionServiceTest {
    @TestSetup
    static void createTestRecords() {
        College__c college = new College__c(
            Name = 'Test College',
            Location__c = 'Test Location'
        );
        insert college;

        Club__c club = new Club__c(
            Name = 'Test Club',
            College__c = college.Id
        );
        insert club;

        College_Event__c eventRecord = new College_Event__c(
            Name = 'Test Event for Waitlist',
            Club__c = club.Id,
            Venue__c = 'Test Hall',
            Seat_Availability__c = 'Available',
            Eligible_Year__c = '2nd Year'
        );
        insert eventRecord;

        List<Registrations__c> registrations =
            new List<Registrations__c>();

        registrations.add(new Registrations__c(
            Event__c = eventRecord.Id,
            Student_Name__c = 'Registered Test Student',
            Student_Email__c = 'registered@example.test',
            Registration_Status__c = 'Registered',
            Waitlist_Status__c = 'Not Sent',
            Waitlist_Availability_Expires_At__c = System.now().addDays(30)
        ));

        registrations.add(new Registrations__c(
            Event__c = eventRecord.Id,
            Student_Name__c = 'Oldest Waitlisted Student',
            Student_Email__c = 'oldest@example.test',
            Registration_Status__c = 'Waitlisted',
            Waitlist_Status__c = 'Not Sent',
            Waitlist_Availability_Expires_At__c = System.now().addDays(30)
        ));

        registrations.add(new Registrations__c(
            Event__c = eventRecord.Id,
            Student_Name__c = 'Newer Waitlisted Student',
            Student_Email__c = 'newer@example.test',
            Registration_Status__c = 'Waitlisted',
            Waitlist_Status__c = 'Not Sent',
            Waitlist_Availability_Expires_At__c = System.now().addDays(30)
        ));

        insert registrations;
    }

    @IsTest
    static void cancellationPromotesOldestWaitlistedStudent() {
        Map<String, Registrations__c> registrationsByName =
            new Map<String, Registrations__c>();

        for (Registrations__c registration : [
            SELECT Id, Student_Name__c, Registration_Status__c
            FROM Registrations__c
        ]) {
            registrationsByName.put(
                registration.Student_Name__c,
                registration
            );
        }

        Registrations__c oldest =
            registrationsByName.get('Oldest Waitlisted Student');
        Registrations__c newer =
            registrationsByName.get('Newer Waitlisted Student');
        Registrations__c registered =
            registrationsByName.get('Registered Test Student');

        Test.setCreatedDate(
            oldest.Id,
            DateTime.newInstance(2026, 1, 1, 0, 0, 0)
        );
        Test.setCreatedDate(
            newer.Id,
            DateTime.newInstance(2026, 1, 2, 0, 0, 0)
        );

        registered.Registration_Status__c = 'Cancelled';

        Test.startTest();
        update registered;
        Test.stopTest();

        Map<Id, Registrations__c> updatedRegistrations =
            new Map<Id, Registrations__c>([
                SELECT Id, Registration_Status__c
                FROM Registrations__c
                WHERE Id IN :new Set<Id>{oldest.Id, newer.Id}
            ]);

        System.assertEquals(
            'Registered',
            updatedRegistrations.get(oldest.Id).Registration_Status__c,
            'The oldest waitlisted student should be promoted.'
        );
        System.assertEquals(
            'Waitlisted',
            updatedRegistrations.get(newer.Id).Registration_Status__c,
            'The newer waitlisted student should remain waitlisted.'
        );
    }
}