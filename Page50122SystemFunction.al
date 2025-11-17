page 50122 "System Function"
{
    PageType = Card;
    ApplicationArea = All;
    UsageCategory = Administration;


    layout
    {
        area(Content)
        {
            group("Variable Function")
            {
                field(UserID; UsrId)
                {

                }
                field(CompanyName; CompanyName)
                {

                }
                field(UserSecurityID; UsrSecurityID)
                {

                }
                field(Todays; Todays)
                {

                }
                field(Times; Times)
                {

                }
                field(WorkDate; WorkDate)
                {

                }
            }
        }
    }

    actions
    {
        area(Processing)
        {

            action("User ID")
            {
                ApplicationArea = All;
                trigger OnAction()
                begin
                    UsrID := UserID;
                    Message(MsgUsr, UsrID);
                end;
            }
            action("Company Name")
            {
                ApplicationArea = All;
                trigger OnAction()
                begin
                    Company.Find('-');
                    CompanyName := Company.Name;
                    Message(MsgCompanyName, CompanyName);
                end;
            }
            action("User Security ID")
            {
                ApplicationArea = All;
                trigger OnAction()
                begin
                    UsrSecurityID := UserSecurityId();
                    Message(MsgUsrSecID, UsrSecurityID);
                end;
            }
            action("To Days")
            {
                ApplicationArea = All;
                trigger OnAction()
                begin
                    Todays := Today;
                    Message(MsgTodays, Todays);
                end;
            }
            action("Work Dates")
            {
                ApplicationArea = All;
                trigger OnAction()
                begin
                    WorkDate := WorkDate();
                    Message(MsgWorkDate, WorkDate);
                end;
            }
            action("Current Times")
            {
                ApplicationArea = All;
                trigger OnAction()
                begin
                    Times := Time();
                    Message(MsgTimes, Times);
                end;
            }
        }
    }

    var
        UsrID, CompanyName, UsrSecurityID : Text[100];
        Todays, WorkDate : Date;
        Times: Time;
        Company: Record Company;
        MsgUsr: Label 'User ID is %1 ';
        MsgCompanyName: Label 'Company Name is %1 ';
        MsgUsrSecID: Label 'User Security ID is %1 ';
        MsgTodays: Label 'Todays is %1 ';
        MsgTimes: Label 'Times is %1 ';
        MsgWorkDate: Label 'Work Date is %1 ';
}