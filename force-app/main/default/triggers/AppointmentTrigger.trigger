trigger AppointmentTrigger on Appointment__c (before insert) {

    Set<Id> patientIds = new Set<Id>();
    Set<Id> doctorIds = new Set<Id>();
    Set<Date> appointmentDates = new Set<Date>();

    for (Appointment__c appointment : Trigger.new) {

        if (appointment.Patient__c != null &&
            appointment.Doctor__c != null &&
            appointment.Appointment_Date__c != null) {

            patientIds.add(appointment.Patient__c);
            doctorIds.add(appointment.Doctor__c);
            appointmentDates.add(appointment.Appointment_Date__c);
        }
    }

    if (patientIds.isEmpty()) {
        return;
    }

    List<Appointment__c> existingAppointments = [
        SELECT Id,
               Patient__c,
               Doctor__c,
               Appointment_Date__c
        FROM Appointment__c
        WHERE Patient__c IN :patientIds
        AND Doctor__c IN :doctorIds
        AND Appointment_Date__c IN :appointmentDates
    ];

    for (Appointment__c newAppointment : Trigger.new) {

        for (Appointment__c existingAppointment : existingAppointments) {

            if (newAppointment.Patient__c ==
                    existingAppointment.Patient__c
                &&
                newAppointment.Doctor__c ==
                    existingAppointment.Doctor__c
                &&
                newAppointment.Appointment_Date__c ==
                    existingAppointment.Appointment_Date__c) {

                newAppointment.addError(
                    'Duplicate appointment is not allowed.'
                );
            }
        }
    }
}