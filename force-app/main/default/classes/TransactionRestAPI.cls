@RestResource(urlMapping = '/transactions/*')
global class TransactionRestAPI {//ApexRestEndPoint class
    
    Public class TransactionRequest {//wrapper class
        public Decimal amount;
        public String status;
        public String accountNumber;
        public String transactionDate;
        private String customerName;
        private String customerEmail;
        private String customerPhone;
    }
    @HttpPost 
    global static String receiveTransaction(){//recive the request from the from Java 
         try{
            
             //read incoming Json Into Wrapper
            TransactionRequest reqData = (TransactionRequest) JSON.deserialize(
                RestContext.request.requestBody.toString(),
                TransactionRequest.class
            );
            //create Transaction__record
            Transaction__c txn = new Transaction__c();
            txn.Amount__c = reqData.amount;
            txn.Status__c = reqData.status;
            txn.Account_Number__c = reqData.accountNumber;
            txn.Transaction_Date__c = DateTime.valueOf(reqData.transactionDate);
            txn.Customer_Name__c    = reqData.customerName;
            txn.Customer_Email__c   = reqData.customerEmail;
            txn.Customer_Phone__c   = reqData.customerPhone;

            //insert into record
            insert txn;
            //Return Sucess Message 
            return 'Success';
            
            
        }catch(Exception e){
            
            return 'Error: ' + e.getMessage();
        }

        
    }
}