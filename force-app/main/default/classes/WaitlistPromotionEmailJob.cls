public with sharing class WaitlistPromotionEmailJob
    implements Queueable {

    private Set<Id> registrationIds;

    public WaitlistPromotionEmailJob(Set<Id> registrationIds) {
        this.registrationIds = registrationIds;
    }

    public void execute(QueueableContext context) {
        if (registrationIds == null || registrationIds.isEmpty()) {
            return;
        }

        List<Registrations__c> registrations = [
            SELECT Id, Name, Student_Email__c, Event__r.Name
            FROM Registrations__c
            WHERE Id IN :registrationIds
              AND Registration_Status__c = 'Registered'
        ];

        List<Messaging.SingleEmailMessage> messages =
            new List<Messaging.SingleEmailMessage>();

        for (Registrations__c registration : registrations) {
            if (String.isBlank(registration.Student_Email__c)) {
                continue;
            }

            Messaging.SingleEmailMessage message =
                new Messaging.SingleEmailMessage();
            message.setToAddresses(
                new String[] { registration.Student_Email__c }
            );
            message.setSubject('Your event seat is confirmed');
            message.setPlainTextBody(
                'A seat opened, and your waitlisted registration for '
                + registration.Event__r.Name
                + ' is now confirmed.'
            );
            messages.add(message);
        }

        if (!messages.isEmpty()) {
            Messaging.sendEmail(messages, false);
        }
    }
}