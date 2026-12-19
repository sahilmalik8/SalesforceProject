public class ExtendedVirtualClass extends VitualClass{
    protected boolean isVIP;
    public ExtendedVirtualClass(decimal amount, boolean vip, boolean isholi) {
            super(amount, isholi);
            this.isVIP = vip;
    }

    public override decimal getdiscount(){
        if(this.isVIP){
            return 0.25;
        }
        return super.getdiscount();
    }
}