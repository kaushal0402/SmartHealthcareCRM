import { LightningElement, wire } from 'lwc';

import getPatientCount
  from '@salesforce/apex/DashboardService.getPatientCount';

import getDoctorCount
  from '@salesforce/apex/DashboardService.getDoctorCount';

import getAppointmentCount
  from '@salesforce/apex/DashboardService.getAppointmentCount';

import getBillingCount
  from '@salesforce/apex/DashboardService.getBillingCount';

export default class Dashboard extends LightningElement {

  patientCount = 0;
  doctorCount = 0;
  appointmentCount = 0;
  billingCount = 0;

  @wire(getPatientCount)
  wiredPatientCount({ data, error }) {
    if (data !== undefined) {
      this.patientCount = data;
    } else if (error) {
      console.error('Patient count error:', error);
    }
  }

  @wire(getDoctorCount)
  wiredDoctorCount({ data, error }) {
    if (data !== undefined) {
      this.doctorCount = data;
    } else if (error) {
      console.error('Doctor count error:', error);
    }
  }

  @wire(getAppointmentCount)
  wiredAppointmentCount({ data, error }) {
    if (data !== undefined) {
      this.appointmentCount = data;
    } else if (error) {
      console.error('Appointment count error:', error);
    }
  }

  @wire(getBillingCount)
  wiredBillingCount({ data, error }) {
    if (data !== undefined) {
      this.billingCount = data;
    } else if (error) {
      console.error('Billing count error:', error);
    }
  }
}