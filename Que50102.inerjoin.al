query 50102 "Customer Sales By Quantity"
{
    QueryType = Normal;
    OrderBy = descending(Quantity);

    elements
    {
        dataitem(Cus; Customer)
        {
            column(CustNo; "No.")
            {

            }
            column(CustName; Name)
            {

            }
            dataitem(SalesLine; "Sales Line")
            {
                DataItemLink = "Sell-to Customer No." = Cus."No.";
                SQLjointype = innerjoin;
                column(Quantity; Quantity)
                {
                    Method = Sum;
                }
                // column(Item_Category_Code; "Item Category Code")
                // {

                // }
                // column(Purchase_Order_No; "Purchase Order No.")
                // {

                // }
                // column(ItemNo; "No.")
                // {

                // }
            }
        }
    }

    var
        myInt: Integer;

    trigger OnBeforeOpen()
    begin

    end;
}