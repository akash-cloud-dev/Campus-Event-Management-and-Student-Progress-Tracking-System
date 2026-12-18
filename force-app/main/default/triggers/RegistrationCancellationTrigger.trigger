trigger RegistrationCancellationTrigger on Registrations__c (after update) {
    WaitlistPromotionService.promote(Trigger.new, Trigger.oldMap);
}