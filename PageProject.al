page 50100 Project
{
    PageType = List;
    ApplicationArea = All;
    UsageCategory = Administration;
    SourceTable = Project;

    layout
    {
        area(Content)
        {
            group(General)
            {
                field("project code"; Rec."project code")
                {
                    ApplicationArea = All;
                }
                field("project name"; Rec."project name")
                {
                    ApplicationArea = All;
                }
                field("line of business"; Rec."line of business")
                {
                    ApplicationArea = All;
                }
            }

            group("Other Information")
            {

                field("phone number"; Rec."phone number")
                {
                    ApplicationArea = All;
                }
                field(address; Rec.address)
                {
                    ApplicationArea = All;
                }
                field("start busniness"; Rec."start busniness")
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
            action(Testing)
            {

                trigger OnAction()
                begin
                    Message('Data saved in the table');
                end;
            }
            action(First)
            {

                trigger OnAction()
                begin
                    Rec.FindFirst();
                end;
            }

            action(Next)
            {

                trigger OnAction()
                begin
                    Rec.Next();
                end;
            }

            action(Prior)
            {

                trigger OnAction()
                begin
                    Rec.Next(-1);
                end;
            }

            action(Last)
            {

                trigger OnAction()
                begin
                    Rec.FindLast();
                end;
            }
        }
    }

    var
        myInt: Integer;
}