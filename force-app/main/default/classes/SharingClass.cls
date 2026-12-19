public class SharingClass {
    
    
    public static boolean shareData(){
        
        Project__Share ps = new Project__Share();
        ps.ParentId = 'a00g700002MyXhnAAF';
        ps.UserOrGroupId = '005g700000CpoiD';
        ps.AccessLevel = 'edit';
        ps.RowCause = schema.Project__Share.RowCause.Custom_Sharing__c;
        insert ps;
        
        return true;
    }

}