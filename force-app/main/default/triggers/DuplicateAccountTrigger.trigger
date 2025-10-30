trigger DuplicateAccountTrigger on Account (before insert) {
    Set<String> names = new Set<String>();
    Set<String> emails = new Set<String>();

    for (Account acc : Trigger.new) {
        if (acc.Name != null && acc.Email != null) {
            names.add(acc.Name.toLowerCase());
            emails.add(acc.Email.toLowerCase());
        }
    }

    List<Account> existingAccounts = [SELECT Name, Email FROM Account WHERE Name IN :names AND Email IN :emails];

    Map<String, Account> existingAccountMap = new Map<String, Account>();
    for (Account acc : existingAccounts) {
        existingAccountMap.put(acc.Name.toLowerCase() + acc.Email.toLowerCase(), acc);
    }

    for (Account acc : Trigger.new) {
        if (acc.Name != null && acc.Email != null) {
            if (existingAccountMap.containsKey(acc.Name.toLowerCase() + acc.Email.toLowerCase())) {
                acc.addError('An account with the same name and email already exists.');
            }
        }
    }
}