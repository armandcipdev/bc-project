#pragma warning disable AL0789
using System.Evaluate;
#pragma warning restore AL0789
page 50121 PageInteraction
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
                field(InputData; InputData)
                {

                }
            }
            group(Result)
            {
                field(ResultData; ResultData)
                {

                }
            }
        }
    }

    actions
    {
        area(Processing)
        {
            action(Message)
            {
                ApplicationArea = All;
                trigger OnAction()
                var
                    MyInt: Integer;
                    OK: Boolean;
                begin
                    OK := Evaluate(MyInt, InputData);
                    Message(TEXT01, 'MyInt', MyInt);
                end;
            }
            action(Confirm)
            {

                trigger OnAction()
                var
                    Result: Text[10];
                begin
                    if Confirm('Are u sure want to delete ?') then
                        Result := 'OK'
                    else
                        Result := 'Not OK';
                    ResultData := Result;
                    Message(ResultData);
                end;
            }
            action(StrMenu)
            {
                ApplicationArea = All;
                trigger OnAction()
                var
                    myInt: Integer;
                    OK: Boolean;
                begin
                    Days := 'Monday,Tuesday,Wednesday,Thursday,Friday,Saturday,Sunday';
                    Selection := StrMenu(Days, 1, 'Which day is today ?');
                    ResultData := Format(Selection);
                    Message('You selected %1', Selection);
                end;
            }
            action(Error)
            {
                ApplicationArea = All;
                trigger OnAction()
                begin
                    Message('1');
                    Error('Oops');
                    Message('2');
                end;
            }
        }
    }

    var
        Days, InputData, ResultData : Text[100];
        Selection: Integer;
        TEXT01: Label 'The value of %1 is %2 ';
}