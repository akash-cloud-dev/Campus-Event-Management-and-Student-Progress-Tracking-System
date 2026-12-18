global class EventMarketingEmailBatch
    implements Database.Batchable<SObject>, Database.Stateful {

    private Id eventId;
    private College_Event__c eventRecord;

    global EventMarketingEmailBatch(Id eventId) {
        this.eventId = eventId;
    }

    global Database.QueryLocator start(Database.BatchableContext context) {
        eventRecord = [
            SELECT Id, Name, Eligible_Year__c, Event_Description__c,
                   Club__r.Name, Event_Start__c, Event_End__c,
                   Maximum_Capacity__c, Registration_Deadline__c, Venue__c
            FROM College_Event__c
            WHERE Id = :eventId
            LIMIT 1
        ];

        if (eventRecord.Eligible_Year__c == 'All Years') {
            return Database.getQueryLocator([
                SELECT Id, Name, Academic_Year__c, College_Email__c
                FROM Student__c
                WHERE College_Email__c != null
            ]);
        }

        return Database.getQueryLocator([
            SELECT Id, Name, Academic_Year__c, College_Email__c
            FROM Student__c
            WHERE College_Email__c != null
              AND Academic_Year__c = :eventRecord.Eligible_Year__c
        ]);
    }

    global void execute(Database.BatchableContext context, List<SObject> scope) {
        List<Messaging.SingleEmailMessage> messages =
            new List<Messaging.SingleEmailMessage>();

        for (SObject row : scope) {
            Student__c student = (Student__c) row;
            Messaging.SingleEmailMessage message =
                new Messaging.SingleEmailMessage();

            message.setToAddresses(new String[] { student.College_Email__c });
            message.setSubject('Upcoming event: ' + eventRecord.Name);
            message.setPlainTextBody(
                'Hello ' + student.Name + ',\n\n' +
                'We are from ' + eventRecord.Club__r.Name + '.\n\n' +
                'Event: ' + eventRecord.Name + '\n' +
                'Description and restrictions: ' + eventRecord.Event_Description__c + '\n' +
                'Starts: ' + String.valueOf(eventRecord.Event_Start__c) + '\n' +
                'Ends: ' + String.valueOf(eventRecord.Event_End__c) + '\n' +
                'Venue: ' + eventRecord.Venue__c + '\n' +
                'Registration capacity: ' + String.valueOf(eventRecord.Maximum_Capacity__c) + '\n' +
                'Registration deadline: ' + String.valueOf(eventRecord.Registration_Deadline__c) + '\n\n' +
                'Register here: https://orgfarm-c6af6128fe-dev-ed.develop.my.site.com/vbitevents'
            );

            messages.add(message);
        }

        if (!messages.isEmpty()) {
            Messaging.sendEmail(messages, false);
        }
    }

    global void finish(Database.BatchableContext context) {
    update new College_Event__c(
        Id = eventId,
        Reminder_Sent__c = true,
        Reminder_Sent_At__c = System.now()
    );
}
}