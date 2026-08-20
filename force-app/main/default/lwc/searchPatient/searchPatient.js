import { LightningElement } from 'lwc';
import searchPatients from '@salesforce/apex/PatientService.searchPatients';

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

export default class SearchPatient extends LightningElement {

  searchTerm = '';
  patients;

  columns = COLUMNS;

  handleSearchChange(event) {
    this.searchTerm = event.target.value;
  }

  handleSearch() {

    searchPatients({
      searchTerm: this.searchTerm
    })
      .then(result => {
        this.patients = result;
      })
      .catch(error => {
        console.error(error);
        this.patients = undefined;
      });
  }
}