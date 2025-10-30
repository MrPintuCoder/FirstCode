@isTest
private class DuplicateAccountTriggerTest {

    @isTest
    static void testPreventDuplicateAccounts() {
        // Create an existing account
        Account existingAccount = new Account(Name = 'Test Account', Email = 'test@example.com');
        insert existingAccount;

        // Try to insert a duplicate account
        Account duplicateAccount = new Account(Name = 'Test Account', Email = 'test@example.com');
        try {
            insert duplicateAccount;
            System.assert(false, 'Expected a DmlException to be thrown.');
        } catch (DmlException e) {
            System.assert(e.getMessage().contains('An account with the same name and email already exists.'), e.getMessage());
        }
    }

    @isTest
    static void testAllowUniqueAccounts() {
        // Insert a unique account
        Account uniqueAccount = new Account(Name = 'Unique Account', Email = 'unique@example.com');
        try {
            insert uniqueAccount;
        } catch (DmlException e) {
            System.assert(false, 'Did not expect a DmlException to be thrown.');
        }

        // Verify the account was inserted
        List<Account> accounts = [SELECT Id FROM Account WHERE Name = 'Unique Account'];
        System.assertEquals(1, accounts.size(), 'The unique account should have been inserted.');
    }
}