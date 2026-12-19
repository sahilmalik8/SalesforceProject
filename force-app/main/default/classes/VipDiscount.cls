public class VipDiscount extends StandardDiscount{
    private boolean isHoliday;
    public VipDiscount(decimal amount, boolean isHoliday) {
        super(amount);
        this.isHoliday = isHoliday;

    }

    public override decimal getDiscount(){
        if(this.isHoliday){
            return 0.25;
        }
        return super.getDiscount() + 0.10;
    }

    public override string getmessage(){
        return 'Called from child class';
    }
}