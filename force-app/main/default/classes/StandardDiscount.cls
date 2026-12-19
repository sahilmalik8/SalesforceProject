public virtual class StandardDiscount {
    protected decimal baseAmount;
    public StandardDiscount(decimal amount) {
        this.baseAmount = amount;
    }

    public virtual decimal getDiscount(){
        return 0.05;
    }

    public virtual string getmessage(){
        return 'hello virtual method one';
    }

    // public decimal calculateFinalPrize(){
    //     Decimal discount = this.baseAmount * getDiscount();
    //     return discount;
    // }
}