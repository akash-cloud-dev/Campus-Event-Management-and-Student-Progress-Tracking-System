public without sharing class EventProgressController {
    public class EventProgressView {
        @AuraEnabled public Id eventId { get; set; }
        @AuraEnabled public String eventName { get; set; }
        @AuraEnabled public Decimal progressPercent { get; set; }
        @AuraEnabled public Integer totalActivities { get; set; }
        @AuraEnabled public Integer completedActivities { get; set; }
        @AuraEnabled public Integer inProgressActivities { get; set; }
        @AuraEnabled public Integer notStartedActivities { get; set; }
        @AuraEnabled public Integer cancelledActivities { get; set; }
        @AuraEnabled public DateTime eventStart { get; set; }
        @AuraEnabled public DateTime eventEnd { get; set; }
        @AuraEnabled public String eventResults { get; set; }
    }

    @AuraEnabled(cacheable=true)
    public static List<EventProgressView> getMyEventProgress() {
        List<EventProgressView> results = new List<EventProgressView>();
        String loginEmail = UserInfo.getUserEmail();

        if (String.isBlank(loginEmail)) {
            return results;
        }

        for (Registrations__c registration : [
            SELECT Event__c,
                   Event__r.Name,
                   Event__r.Progress_Percent__c,
                   Event__r.Total_Activities__c,
                   Event__r.Completed_Activities__c,
                   Event__r.In_Progress_Activities__c,
                   Event__r.Not_Started_Activities__c,
                   Event__r.Cancelled_Activities__c,
                   Event__r.Event_Start__c,
                   Event__r.Event_End__c,
                   Event__r.Event_Results__c
            FROM Registrations__c
            WHERE Student_Email__c = :loginEmail
              AND Registration_Status__c = 'Registered'
              AND Event__c != null
            ORDER BY Event__r.Event_Start__c ASC
        ]) {
            College_Event__c eventRecord = registration.Event__r;
            EventProgressView view = new EventProgressView();

            view.eventId = registration.Event__c;
            view.eventName = eventRecord.Name;
            view.progressPercent = eventRecord.Progress_Percent__c == null
                ? 0 : eventRecord.Progress_Percent__c;
            view.totalActivities = asInteger(eventRecord.Total_Activities__c);
            view.completedActivities = asInteger(eventRecord.Completed_Activities__c);
            view.inProgressActivities = asInteger(eventRecord.In_Progress_Activities__c);
            view.notStartedActivities = asInteger(eventRecord.Not_Started_Activities__c);
            view.cancelledActivities = asInteger(eventRecord.Cancelled_Activities__c);
            view.eventStart = eventRecord.Event_Start__c;
            view.eventEnd = eventRecord.Event_End__c;
            view.eventResults = eventRecord.Event_Results__c;

            results.add(view);
        }

        return results;
    }

    private static Integer asInteger(Decimal value) {
        return value == null ? 0 : value.intValue();
    }
}