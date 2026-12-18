global class EventMarketingEmailScheduler implements Schedulable {
    global void execute(SchedulableContext context) {
        Date targetDate = Date.today().addDays(2);

        Datetime startOfDay = Datetime.newInstance(
            targetDate, Time.newInstance(0, 0, 0, 0)
        );
        Datetime startOfNextDay = startOfDay.addDays(1);

        List<College_Event__c> events = [
    SELECT Id
    FROM College_Event__c
    WHERE Event_Start__c >= :startOfDay
      AND Event_Start__c < :startOfNextDay
      AND Reminder_Sent__c = false
      AND Registration_Status__c = 'Open'
];

        for (College_Event__c eventRecord : events) {
            Database.executeBatch(
                new EventMarketingEmailBatch(eventRecord.Id),
                50
            );
        }
    }
}