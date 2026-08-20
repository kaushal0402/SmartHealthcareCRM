trigger CaseTrigger on Case (before insert) {
    for (Case myCase : Trigger.new) {
        if (myCase.Origin == 'Email') {
            myCase.Status = 'New';
            myCase.Priority = 'Medium';
        }
    }
}