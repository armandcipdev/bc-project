query 50101 "Top 3 Customers"
{
    QueryType = Normal;
    Caption = 'Top 3 Customers';
    TopNumberOfRows = 3;
    OrderBy = descending(Sales__LCY_);
    QueryCategory = 'Customer List';

    elements
    {
        dataitem(Cust_Ledg_Entry; "Cust. Ledger Entry")
        {
            column(Customer_No; "Customer No.")
            {

            }
            column(Customer_Name; "Customer Name")
            {

            }
            column(Sales__LCY_; "Sales (LCY)")
            {
                Method = Sum;
            }
            column(Amount; Amount)
            {
                Method = Sum;
            }
            filter(Posting_Date; "Posting Date")
            {

            }
        }
    }

    var
        myInt: Integer;

    trigger OnBeforeOpen()
    begin

    end;
}