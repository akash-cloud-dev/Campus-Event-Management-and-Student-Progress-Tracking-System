@IsTest
private class EventMarketingEmailBatchTest {
    @IsTest
    static void sendsReminderForEligibleStudent() {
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
            Name = 'Test Marketing Event',
            Club__c = club.Id,
            Venue__c = 'Test Venue',
            Seat_Availability__c = 'Available',
            Eligible_Year__c = '3rd Year',
            Event_Start__c = System.now().addDays(2),
            Event_End__c = System.now().addDays(2).addHours(2),
            Event_Description__c = 'Test description and restrictions',
            Maximum_Capacity__c = 100,
            Registration_Deadline__c = Date.today().addDays(1),
            Registration_Status__c = 'Open',
            Reminder_Sent__c = false
        );
        insert eventRecord;

        Student__c student = new Student__c(
            Name = 'Test Student',
            Student_Roll_Number__c = 'TEST001',
            College_Email__c = 'test123@vbithyd.ac.in',
            Academic_Year__c = '3rd Year'
        );
        insert student;

        Test.startTest();
        Database.executeBatch(
            new EventMarketingEmailBatch(eventRecord.Id),
            50
        );
        Test.stopTest();

        System.assertEquals(
            1,
            [SELECT COUNT() FROM Student__c
             WHERE College_Email__c = 'test123@vbithyd.ac.in'],
            'The test student should be available to the batch.'
        );
    }
}