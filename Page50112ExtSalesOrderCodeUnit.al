pageextension 50112 SalesCust extends "Sales Order"
{
    layout
    {
        // Add changes to page layout here
    }

    actions
    {
        addafter(AssemblyOrders)
        {
            action(CustomerSalesQuantity)
            {
                ApplicationArea = All;
                Promoted = true;
                PromotedCategory = New;
                trigger OnAction()
                var
                    MyCodeUnit: Codeunit 50101;
                begin
                    Clear(MyCodeUnit);
                    MyCodeUnit.Run();
                end;


            }
        }
        // Add changes to page actions here
    }

    var
        myInt: Integer;
}