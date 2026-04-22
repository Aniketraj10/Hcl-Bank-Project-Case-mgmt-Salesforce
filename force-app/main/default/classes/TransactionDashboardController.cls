public with sharing class TransactionDashboardController {

    @AuraEnabled (cacheable=true)
    public static Map<String,Integer> getTransactionSummary(){

        Map<String, Integer> summaryMap = new Map<String, Integer>();

        AggregateResult[] results = [SELECT Status__c status, count(Id) cnt FROM Transaction__c GROUP BY Status__c];

        Integer total = 0;
        Integer success = 0;
        Integer failed = 0;
        Integer pending = 0;

        for(AggregateResult ar : results) {
            Integer cnt = (Integer)ar.get('cnt');
            total += cnt;
            if(ar.get('status') == 'Success') success = cnt;
            if(ar.get('status') == 'Failed') failed = cnt;
            if(ar.get('status') == 'Pending') pending = cnt;
    }

        summaryMap.put('total', total);
        summaryMap.put('success', success);
        summaryMap.put('failed', failed);
        summaryMap.put('pending', pending);

        return summaryMap;
    }

    @AuraEnabled (cacheable=true)
    public static Decimal  getTotalAmount(){
        AggregateResult[] result = [SELECT SUM(Amount__c) FROM Transaction__c];
         
        Decimal sum = (Decimal)result[0].get('expr0');
        return sum;
    }

    @AuraEnabled (cacheable=true)
    public static List<Transaction__c> getRecentTransactions(){

        return [SELECT Name, Amount__c, Status__c, 
       Customer_Name__c, Customer_Email__c, 
       Customer_Phone__c, Transaction_Date__c from Transaction__c ORDER By CreatedDate DESC LIMIT 5];
    }

    @AuraEnabled (cacheable=true)
    public static List<Case> getOpenCases(){
        return [SELECT CaseNumber, Subject, Status, CreatedDate, SuppliedName, SuppliedEmail, SuppliedPhone from Case Where Status != 'Closed' ORDER BY CreatedDate DESC LIMIT 100];
    }
}