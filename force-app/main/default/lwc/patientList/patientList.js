import { LightningElement, wire } from 'lwc';
import getPatients from '@salesforce/apex/PatientService.getPatients';

const COLUMNS = [
  {
    label: 'Patient Name',
    fieldName: 'Name'
  },
  {
    label: 'Phone',
    fieldName: 'Phone__c'
  },
  {
    label: 'Email',
    fieldName: 'Email__c'
  }
];

export default class PatientList extends LightningElement {

  patients;
  error;

  columns = COLUMNS;

  @wire(getPatients)
  wiredPatients({ data, error }) {

    if (data) {
      this.patients = data;
      this.error = undefined;
    } else if (error) {
      this.error = error;
      this.patients = undefined;
    }
  }
}