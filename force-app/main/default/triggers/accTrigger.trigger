trigger accTrigger on Account (after update) {

    List<Contact> contactList = new List<Contact>();

    for(Account acc : Trigger.new){

        Account oldAcc = Trigger.oldMap.get(acc.Id);

        if(acc.OwnerId != oldAcc.OwnerId){

            List<Contact> contacts = [
                SELECT Id, OwnerId
                FROM Contact
                WHERE AccountId = :acc.Id
            ];

            for(Contact con : contacts){

                con.OwnerId = acc.OwnerId;

                contactList.add(con);
            }
        }
    }

    if(!contactList.isEmpty()){

        update contactList;

    }
}