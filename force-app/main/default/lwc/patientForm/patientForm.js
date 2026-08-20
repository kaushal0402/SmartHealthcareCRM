import { LightningElement } from 'lwc';
import createPatient from '@salesforce/apex/PatientService.createPatient';
import { ShowToastEvent } from 'lightning/platformShowToastEvent';

export default class PatientForm extends LightningElement {

    patientName = '';
    phone = '';
    email = '';

    handleNameChange(event) {
        this.patientName = event.target.value;
    }

    handlePhoneChange(event) {
        this.phone = event.target.value;
    }

    handleEmailChange(event) {
        this.email = event.target.value;
    }

    handleSave() {

        if (!this.patientName) {
            this.showToast(
                'Error',
                'Patient Name is required.',
                'error'
            );
            return;
        }

        createPatient({
            patientName: this.patientName,
            phone: this.phone,
            email: this.email
        })
        .then(() => {

            this.showToast(
                'Success',
                'Patient created successfully.',
                'success'
            );

            this.patientName = '';
            this.phone = '';
            this.email = '';

        })
        .catch(error => {

            this.showToast(
                'Error',
                error.body?.message || 'Unable to create patient.',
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