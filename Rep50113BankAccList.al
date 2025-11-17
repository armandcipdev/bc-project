report 50113 MyBankAccList
{
    UsageCategory = ReportsAndAnalysis;
    ApplicationArea = All;
    // DefaultRenderingLayout = LayoutName;
    DefaultLayout = RDLC;
    RDLCLayout = 'Layout/bankacclist.rdl';

    dataset
    {
        dataitem(BankAccount; "Bank Account")
        {
            //RequestFilterFields = "No.", "Date Filter";
            column(BankNo; "No.")
            {

            }
            column(BankName; Name)
            {

            }
            column(BankBranchNo; "Bank Branch No.")
            {

            }
            column(BankBalance; "Balance (LCY)")
            {

            }
            column(CompanyName; CompanyName)
            {

            }
            column(CompanyPicture; CompInfo.Picture)
            {

            }
            column(Bank_Report_Title; Bank_Report_Title)
            {

            }

        }
    }

    trigger OnPreReport()
    begin
        CompInfo.Get;
        CompInfo.CalcFields(Picture);
    end;

    var
        CompInfo: Record "Company Information";
        Bank_Report_Title: Label 'Bank Account Report';


}