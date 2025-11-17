page 50117 PageArithmaticOperator
{
    PageType = Card;
    ApplicationArea = All;
    UsageCategory = Administration;

    layout
    {
        area(Content)
        {
            group(Input)
            {
                field(Number1; Number1) { }
                field(Number2; Number2) { }

            }
            group(Output)
            {
                field(Summ; Summ) { }
                field(Diff; Diff) { }
                field(Prod; Prod) { }
                field(Quo; Quo) { }
                field(DivInt; DivInt) { }
                field(Modd; Modd) { }

            }
        }
    }

    actions
    {
        area(Processing)
        {
            action(Exectue)
            {
                trigger OnAction()
                begin
                    Summ := Number1 + Number2;
                    Diff := Number1 - Number2;
                    Prod := Number1 * Number2;
                    DivInt := Number1 DIV Number2;
                    Modd := Number1 MOD Number2;
                    Quo := Number1 / Number2;
                end;
            }
        }
    }

    var
        Number1, Number2, Summ, Diff, Prod, DivInt, Modd : Integer;
        Quo: Decimal;

}