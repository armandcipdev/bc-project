page 50116 PageGetSetFilterSalesQuantity
{
    PageType = Card;
    ApplicationArea = All;
    UsageCategory = Administration;

    actions
    {
        area(Processing)
        {
            action("GetSet Filter Quantity")
            {
                ApplicationArea = All;
                trigger OnAction()
                begin
                    MyCodeUnit.Run();
                end;
            }
        }
    }

    var
        MyCodeUnit: Codeunit GetSetFilterQuerySalesQuantity;
}