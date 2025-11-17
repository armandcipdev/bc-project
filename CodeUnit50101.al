codeunit 50101 MyCodeunit
{
    trigger OnRun()
    begin
        CustQuery.SetFilter(Quantity, '>10');
        CustQuery.Open();
        while CustQuery.Read() do begin
            Message(TextBox, CustQuery.CustName, CustQuery.Quantity);
        end;
        CustQuery.Close();
    end;

    var
        CustQuery: Query "Customer Sales By Quantity";
        TextBox: TextConst ENU = 'Customer Name = %1, Quantity = %2';
}