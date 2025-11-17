page 50123 PageRegexExpression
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
                field(Input; Input)
                {
                    ApplicationArea = All;
                    trigger OnValidate()
                    var
                        IsMatchPattern: Boolean;
                    begin
                        Pattern := '[A-Z]{3}\-[0-9,A-Z]{3}';
                        IsMatchPattern := CURegex.IsMatch(Input, Pattern, 0);
                        if IsMatchPattern then
                            Output := 'Match'
                        else
                            Output := 'Not Match';
                    end;
                }
                field(Email; Email)
                {
                    ApplicationArea = All;
                    trigger OnValidate()
                    var
                        IsMatchPattern: Boolean;
                    begin
                        Pattern := '^[a-zA-Z0-9+_.-]+@[a-zA-Z0-9.-]+$';
                        IsMatchPattern := CURegex.IsMatch(Email, Pattern, 0);
                        if IsMatchPattern then
                            Output := 'Match'
                        else
                            Output := 'Not Match';
                    end;
                }
                field(Output; Output)
                {
                    Editable = false;
                }
            }
        }
    }

    actions
    {
        area(Processing)
        {
            action(ActionName)
            {

                trigger OnAction()
                begin

                end;
            }
        }
    }

    var
        Input: Text[90];
        Output: Text[20];
        Pattern: Text;
        CURegex: Codeunit Regex;
        Email: Text[100];
}