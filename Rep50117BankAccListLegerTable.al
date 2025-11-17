report 50117 MyBankAccListLedger
{
    UsageCategory = ReportsAndAnalysis;
    ApplicationArea = All;
    // DefaultRenderingLayout = LayoutName;
    DefaultLayout = RDLC;
    RDLCLayout = 'Layout/bankacclist_ledger.rdl';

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
            dataitem(BankAccountLedgerEntry; "Bank Account Ledger Entry")
            {
                DataItemLink = "Bank Account No." = field("No.");
                column(DocumentNo_BankAccLedgEntry; "Document No.")
                {


                }
                column(Description_BankAccLedgEntry; Description)
                {

                }
                column(PostingDate_BankAccLedgEntry; "Posting Date")
                {

                }
                column(Amount_BankAccLedgEntry; Amount)
                {

                }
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