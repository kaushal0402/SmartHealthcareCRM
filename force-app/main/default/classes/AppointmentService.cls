public with sharing class AppointmentService {

    @AuraEnabled(cacheable=true)
    public static List<Appointment__c> getAppointments() {

        return [
            SELECT Id,
                   Name,
                   Patient__c,
                   Doctor__c,
                   Appointment_Date__c,
                   Status__c
            FROM Appointment__c
            ORDER BY Appointment_Date__c DESC
        ];
    }


    @AuraEnabled
    public static Appointment__c createAppointment(
        Id patientId,
        Id doctorId,
        Date appointmentDate,
        String status
    ) {

        Appointment__c appointment = new Appointment__c();

        appointment.Patient__c = patientId;
        appointment.Doctor__c = doctorId;
        appointment.Appointment_Date__c = appointmentDate;
        appointment.Status__c = status;

        insert appointment;

        return appointment;
    }
}