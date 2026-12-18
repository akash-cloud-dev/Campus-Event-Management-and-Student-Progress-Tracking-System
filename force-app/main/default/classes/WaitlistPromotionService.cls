public without sharing class WaitlistPromotionService {
    public static void promote(
        List<Registrations__c> newRecords,
        Map<Id, Registrations__c> oldMap
    ) {
        Map<Id, Integer> vacanciesByEvent = new Map<Id, Integer>();

        for (Registrations__c currentRecord : newRecords) {
            Registrations__c oldRecord = oldMap.get(currentRecord.Id);

            if (oldRecord != null
                && oldRecord.Registration_Status__c == 'Registered'
                && currentRecord.Registration_Status__c == 'Cancelled'
                && currentRecord.Event__c != null) {
                Integer vacancies = vacanciesByEvent.containsKey(currentRecord.Event__c)
                    ? vacanciesByEvent.get(currentRecord.Event__c)
                    : 0;
                vacanciesByEvent.put(currentRecord.Event__c, vacancies + 1);
            }
        }

        if (vacanciesByEvent.isEmpty()) {
            return;
        }

        List<Registrations__c> waitlisted = [
            SELECT Id, Event__c
            FROM Registrations__c
            WHERE Event__c IN :vacanciesByEvent.keySet()
              AND Registration_Status__c = 'Waitlisted'
            WITH SYSTEM_MODE
            ORDER BY CreatedDate ASC
        ];

        Map<Id, Integer> promotedByEvent = new Map<Id, Integer>();
        List<Registrations__c> toPromote = new List<Registrations__c>();

        for (Registrations__c registration : waitlisted) {
            Integer target = vacanciesByEvent.get(registration.Event__c);
            Integer promoted = promotedByEvent.containsKey(registration.Event__c)
                ? promotedByEvent.get(registration.Event__c)
                : 0;

            if (promoted < target) {
                registration.Registration_Status__c = 'Registered';
                toPromote.add(registration);
                promotedByEvent.put(registration.Event__c, promoted + 1);
            }
        }

        if (!toPromote.isEmpty()) {
            Database.update(toPromote, AccessLevel.SYSTEM_MODE);

            Set<Id> promotedRegistrationIds = new Set<Id>();
            for (Registrations__c registration : toPromote) {
                promotedRegistrationIds.add(registration.Id);
            }

            System.enqueueJob(
                new WaitlistPromotionEmailJob(promotedRegistrationIds)
            );
        }
    }
}