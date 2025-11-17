page 50111 PageExecCodeUnit
{
    PageType = Card;
    ApplicationArea = All;
    UsageCategory = Administration;

    // layout
    // {
    //     area(Content)
    //     {
    //         group(GroupName)
    //         {
    //             field(Name; NameSource)
    //             {

    //             }
    //         }
    //     }
    // }

    actions
    {
        area(Processing)
        {
            action(Addition)
            {
                ApplicationArea = All;
                trigger OnAction()
                begin
                    myCode.Run();
                end;
            }
        }
    }

    var
        myCode: Codeunit MyNewCodeunit;
}