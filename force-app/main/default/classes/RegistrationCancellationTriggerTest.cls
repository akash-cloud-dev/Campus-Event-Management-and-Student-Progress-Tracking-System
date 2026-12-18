@IsTest
private class RegistrationCancellationTriggerTest {
    @IsTest
    static void promotesWaitlistedRegistrationWhenSeatIsCancelled() {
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
            Name = 'Test Event',
            Club__c = club.Id,
            Venue__c = 'Test Venue',
            Seat_Availability__c = 'Available',
            Eligible_Year__c = 'All Years'
        );
        insert eventRecord;

        Registrations__c registered = new Registrations__c(
            Event__c = eventRecord.Id,
            Student_Name__c = 'Registered Student',
            Student_Email__c = 'registered@example.invalid',
            Registration_Status__c = 'Registered',
            Waitlist_Status__c = 'Not Sent',
            Waitlist_Availability_Expires_At__c = System.now().addDays(1)
        );

        Registrations__c waitlisted = new Registrations__c(
            Event__c = eventRecord.Id,
            Student_Name__c = 'Waitlisted Student',
            Student_Email__c = 'waitlisted@example.invalid',
            Registration_Status__c = 'Waitlisted',
            Waitlist_Status__c = 'Not Sent',
            Waitlist_Availability_Expires_At__c = System.now().addDays(1)
        );

        insert new List<Registrations__c>{ registered, waitlisted };

        Test.startTest();
        registered.Registration_Status__c = 'Cancelled';
        Database.update(registered, AccessLevel.SYSTEM_MODE);
        Test.stopTest();

        Registrations__c promoted = [
            SELECT Registration_Status__c
            FROM Registrations__c
            WHERE Id = :waitlisted.Id
        ];

        System.assertEquals(
            'Registered',
            promoted.Registration_Status__c,
            'The waitlisted registration should be promoted when a seat is cancelled.'
        );
    }
}