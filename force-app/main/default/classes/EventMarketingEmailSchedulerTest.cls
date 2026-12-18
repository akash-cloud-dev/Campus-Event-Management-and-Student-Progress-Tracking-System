@IsTest
private class EventMarketingEmailSchedulerTest {
    @IsTest
    static void schedulerProcessesOpenEventTwoDaysAhead() {
        College__c college = new College__c(
            Name = 'Scheduler Test College',
            Location__c = 'Test Location'
        );
        insert college;

        Club__c club = new Club__c(
            Name = 'Scheduler Test Club',
            College__c = college.Id
        );
        insert club;

        College_Event__c eventRecord = new College_Event__c(
            Name = 'Scheduler Test Event',
            Club__c = club.Id,
            Venue__c = 'Test Venue',
            Seat_Availability__c = 'Available',
            Eligible_Year__c = 'All Years',
            Event_Start__c = System.now().addDays(2),
            Event_End__c = System.now().addDays(2).addHours(2),
            Event_Description__c = 'Test event',
            Maximum_Capacity__c = 100,
            Registration_Deadline__c = Date.today().addDays(1),
            Registration_Status__c = 'Open',
            Reminder_Sent__c = false
        );
        insert eventRecord;

        Test.startTest();
        new EventMarketingEmailScheduler().execute(null);
        Test.stopTest();

        College_Event__c processedEvent = [
            SELECT Reminder_Sent__c
            FROM College_Event__c
            WHERE Id = :eventRecord.Id
        ];

        System.assertEquals(
            true,
            processedEvent.Reminder_Sent__c,
            'The scheduler should process the eligible event.'
        );
    }
}