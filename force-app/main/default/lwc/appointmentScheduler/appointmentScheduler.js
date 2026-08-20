import { LightningElement } from 'lwc';
import createAppointment from '@salesforce/apex/AppointmentService.createAppointment';
import { ShowToastEvent } from 'lightning/platformShowToastEvent';

export default class AppointmentScheduler extends LightningElement {

  patientId = '';
  doctorId = '';
  appointmentDate = '';

  handlePatientChange(event) {
    this.patientId = event.target.value;
  }

  handleDoctorChange(event) {
    this.doctorId = event.target.value;
  }

  handleDateChange(event) {
    this.appointmentDate = event.target.value;
  }

  handleSchedule() {

    createAppointment({
      patientId: this.patientId,
      doctorId: this.doctorId,
      appointmentDate: this.appointmentDate
    })
      .then(() => {

        this.showToast(
          'Success',
          'Appointment scheduled successfully.',
          'success'
        );

      })
      .catch(error => {

        this.showToast(
          'Error',
          error.body?.message || 'Unable to schedule appointment.',
          'error'
        );

      });
  }

  showToast(title, message, variant) {

    this.dispatchEvent(
      new ShowToastEvent({
        title,
        message,
        variant
      })
    );
  }
}