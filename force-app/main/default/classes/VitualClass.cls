public virtual class VitualClass {
    protected decimal baseamount;
    protected boolean isHoli;
    public VitualClass(decimal amount, boolean isHoliday) {
        this.baseamount = amount;
        this.isHoli = isHoliday;
    }

    public virtual decimal getdiscount(){
        if(this.isHoli){
            return 0.10;
        }
        return 0.05;
    }

    public decimal calculate(){
        return this.baseamount * getdiscount();
    }
}