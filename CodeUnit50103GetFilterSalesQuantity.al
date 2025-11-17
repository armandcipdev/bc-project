codeunit 50103 GetSetFilterQuerySalesQuantity
{
    trigger OnRun()
    begin
        // MyQuery.SetFilter(Quantity, '>10');
        MyQuery.Open();

        MyFilter := MyQuery.GetFilter(Quantity);
        Message(Text01, MyFilter);
    end;

    var
        MyQuery: Query Sales_Quantity;
        MyFilter: Text;
        Text01: Label 'The filter is %1 : ';
}