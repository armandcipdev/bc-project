page 50118 PageStatementCard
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
                Caption = 'Input';
                field(Difficulty; Difficultys)
                {
                    ApplicationArea = All;
                    trigger OnValidate()
                    begin
                        GetSuggestions();
                    end;
                }
            }
            group(Output)
            {
                Caption = 'Output';
                field(Suggestion; Suggestions)
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field(Level; Levels)
                {
                    ApplicationArea = All;
                    Editable = false;
                }
            }
        }
    }

    actions
    {
        area(Processing)
        {
            action(Execute)
            {

            }
        }
    }

    var
        Difficultys: Integer;
        Levels: Text[20];
        Suggestions: Text[50];

    procedure GetSuggestions()
    begin
        Levels := '';
        Suggestions := '';
        Case Difficultys of
            1 .. 5:
                begin
                    Levels := 'Beginner';
                    Suggestions := 'Take a learning or remote training';
                end;
            6 .. 8:
                begin
                    Levels := 'Intermediate';
                    Suggestions := 'Attend Instructure lead';
                end;
            9 .. 10:
                begin
                    Levels := 'Advanced';
                    Suggestions := 'Attend Instructure lead and self study';
                end;
        End;
    end;
}