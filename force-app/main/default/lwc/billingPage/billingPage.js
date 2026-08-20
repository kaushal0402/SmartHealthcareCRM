import { LightningElement } from 'lwc';
import createBill from '@salesforce/apex/BillingService.createBill';
import { ShowToastEvent } from 'lightning/platformShowToastEvent';

export default class BillingPage extends LightningElement {

  patientId = '';
  amount;
  status = 'Pending';

  statusOptions = [
    { label: 'Pending', value: 'Pending' },
    { label: 'Paid', value: 'Paid' },
    { label: 'Overdue', value: 'Overdue' }
  ];

  handlePatientChange(event) {
    this.patientId = event.target.value;
  }

  handleAmountChange(event) {
    this.amount = event.target.value;
  }

  handleStatusChange(event) {
    this.status = event.target.value;
  }

  handleCreateBill() {

    createBill({
      patientId: this.patientId,
      amount: this.amount,
      status: this.status
    })
      .then(() => {

        this.showToast(
          'Success',
          'Bill created successfully.',
          'success'
        );

      })
      .catch(error => {

        this.showToast(
          'Error',
          error.body?.message || 'Unable to create bill.',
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