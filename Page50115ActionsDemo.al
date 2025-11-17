page 50115 ActionsDemo
{
    PageType = Card;
    ApplicationArea = All;
    UsageCategory = Documents;

    layout
    {
        area(Content)
        {
            group(Input)
            {
                field(InitialAmount; InitialAmount)
                {
                    ApplicationArea = All;
                    ToolTip = 'Pleas input your Initial Amount';
                    Caption = 'Initial Amount';
                }
                field(NoOfYears; NoOfYears)
                {
                    ApplicationArea = All;
                    ToolTip = 'Pleas input the Number of Years';
                    Caption = 'Number Of Years';
                }
                field(RateOfInterest; RateOfInterest)
                {
                    ApplicationArea = All;
                    ToolTip = 'Pleas input Rate Of Interest';
                    Caption = 'Rate Of Interest';
                }
            }
            group(Output)
            {
                Caption = 'Output Calculation';
                field(FinalAmount; FinalAmount)
                {
                    ApplicationArea = All;
                    ToolTip = 'This is the result from the calculate intererst final amount';
                    Editable = false;
                }
            }
        }
    }

    actions
    {
        area(Processing)
        {
            action("Calculate Simple Interest")
            {
                ApplicationArea = All;
                Caption = 'Calculate Interest';
                Image = ExecuteBatch;
                ToolTip = 'Interest Calculation';
                trigger OnAction()
                begin
                    FinalAmount := InitialAmount * (1 + RateOfInterest * NoOfYears);
                end;
            }
        }
        area(Navigation)
        {
            // group("More Information")
            // {
            //     Caption = 'More Data';
            //     group("More Details")
            //     {
            action("Customer")
            {
                ApplicationArea = All;
                Caption = 'Customer Details';
                RunObject = page "Customer Card";
            }
            action("Sales")
            {
                ApplicationArea = All;
                Caption = 'Sales Details';
                RunObject = page "Sales Analysis View Card";
            }
            //     }
            // }
        }
        area(Creation)
        {
            action("New Customer")
            {
                ApplicationArea = All;
                Image = Post;
                RunObject = page "Customer Card";
            }
        }
        area(Reporting)
        {
            group(TopNCustomer)
            {
                Caption = 'Top N Customer';
                action("Top N Customer")
                {
                    ApplicationArea = All;
                    Image = Report2;
                    RunObject = report "Customer - Top 10 List";
                }
                action("Customer Order Detail")
                {
                    ApplicationArea = All;
                    Image = Report2;
                    RunObject = report "Customer - Order Detail";
                }
            }
        }
    }

    var
        InitialAmount: Decimal;
        NoOfYears: Integer;
        RateOfInterest: Decimal;
        FinalAmount: Decimal;
}