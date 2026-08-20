public with sharing class EmailService {

    @AuraEnabled
    public static void sendEmail(
        String recipientEmail,
        String subject,
        String body
    ) {

        if (String.isBlank(recipientEmail)) {
            throw new AuraHandledException(
                'Recipient email cannot be blank.'
            );
        }

        Messaging.SingleEmailMessage email =
            new Messaging.SingleEmailMessage();

        email.setToAddresses(
            new String[] { recipientEmail }
        );

        email.setSubject(subject);
        email.setPlainTextBody(body);

        Messaging.sendEmail(
            new Messaging.SingleEmailMessage[] { email }
        );
    }
}