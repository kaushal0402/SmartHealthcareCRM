import { LightningElement, wire } from 'lwc';
import getDoctors from '@salesforce/apex/DoctorService.getDoctors';

const COLUMNS = [
  {
    label: 'Doctor Name',
    fieldName: 'Name'
  },
  {
    label: 'Specialization',
    fieldName: 'Specialization__c'
  },
  {
    label: 'Phone',
    fieldName: 'Phone__c'
  }
];

export default class DoctorList extends LightningElement {

  doctors;
  error;

  columns = COLUMNS;

  @wire(getDoctors)
  wiredDoctors({ data, error }) {

    if (data) {
      this.doctors = data;
      this.error = undefined;
    } else if (error) {
      this.error = error;
      this.doctors = undefined;
    }
  }
}