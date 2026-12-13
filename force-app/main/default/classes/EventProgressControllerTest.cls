@IsTest
private class EventProgressControllerTest {
    @TestSetup
    static void createTestData() {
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
            Name = 'Progress Test Event',
            Club__c = club.Id,
            Venue__c = 'Test Hall',
            Seat_Availability__c = 'Available',
            Eligible_Year__c = '2nd Year'
        );
        insert eventRecord;

        insert new Registrations__c(
            Event__c = eventRecord.Id,
            Student_Name__c = 'Test Student',
            Student_Email__c = UserInfo.getUserEmail(),
            Registration_Status__c = 'Registered',
            Waitlist_Status__c = 'Not Sent',
            Waitlist_Availability_Expires_At__c = System.now().addDays(7)
        );
    }

    @IsTest
    static void returnsCurrentUsersRegisteredEvent() {
        List<EventProgressController.EventProgressView> results =
            EventProgressController.getMyEventProgress();

        System.assertEquals(1, results.size());
        System.assertEquals('Progress Test Event', results[0].eventName);
        System.assertEquals(0, results[0].totalActivities);
        System.assertEquals(Decimal.valueOf('0'), results[0].progressPercent);
    }

    @IsTest
    static void excludesRegistrationWithDifferentEmail() {
        Registrations__c registration = [
            SELECT Id, Student_Email__c
            FROM Registrations__c
            LIMIT 1
        ];
        registration.Student_Email__c = 'different@example.test';
        update registration;

        List<EventProgressController.EventProgressView> results =
            EventProgressController.getMyEventProgress();

        System.assertEquals(0, results.size());
    }
}