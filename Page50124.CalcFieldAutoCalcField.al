page 50124 PageCalcFieldAndAutoCalcField
{
    PageType = Card;
    ApplicationArea = All;
    UsageCategory = Administration;


    layout
    {
        area(Content)
        {
            group(GroupName)
            {
                field(Result; Result)
                {
                    ApplicationArea = All;
                }
            }
        }
    }

    actions
    {
        area(Processing)
        {

            action(CalcField)
            {
                ApplicationArea = All;
                trigger OnAction()
                begin
                    if (Cust.Find('-') = true) then
                        repeat
                            Cust.CalcFields(Balance, "Net Change");
                        until Cust.Next() = 0;
                end;
            }
        }
    }

    var
        Result: Text[100];
        Cust: Record Customer;

}