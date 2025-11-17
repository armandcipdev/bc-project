namespace ALLocalProject.ALLocalProject;

using Microsoft.Sales.Customer;
using Microsoft.Sales.Document;
using Microsoft.Sales.Receivables;

report 50116 "Report Customer Ledger Table"
{
    ApplicationArea = All;
    Caption = 'Report Customer Ledger Table';
    UsageCategory = ReportsAndAnalysis;
    DefaultLayout = RDLC;
    RDLCLayout = 'Layout/RCustLedgerTable.rdl';
    dataset
    {
        dataitem(Customer; Customer)
        {
            PrintOnlyIfDetail = true;
            RequestFilterFields = "No.";
            column(Group_No; Group_No)
            {

            }
            column(Group_Name; Group_Name)
            {

            }
            column(No; "No.")
            {
                IncludeCaption = true;
            }
            column(Name; Name)
            {
                IncludeCaption = true;
            }
            column(PhoneNo; "Phone No.")
            {
                IncludeCaption = true;
            }
            column(Address; Address)
            {
                IncludeCaption = true;
            }
            column(EMail; "E-Mail")
            {
                IncludeCaption = true;
            }
            dataitem(Cust_Ledger_Entry; "Cust. Ledger Entry")
            {
                DataItemLinkReference = Customer;
                DataItemTableView = sorting("Customer No.");
                DataItemLink = "Customer No." = field("No.");
                column(Entry_No; "Entry No.")
                {
                    IncludeCaption = true;
                }
                column(Customer_No; "Customer No.")
                {
                    IncludeCaption = true;
                }
                column(Posting_Date; "Posting Date")
                {
                    IncludeCaption = true;
                }
                column(Document_Type; "Document Type")
                {
                    IncludeCaption = true;
                }
                column(Document_No; "Document No.")
                {
                    IncludeCaption = true;
                }
                column(Description; Description)
                {
                    IncludeCaption = true;
                }
                column(Currency_Code; "Currency Code")
                {
                    IncludeCaption = true;
                }
                column(Amount; Amount)
                {
                    IncludeCaption = true;
                }
                column(Original_Amt___LCY; "Original Amt. (LCY)")
                {
                    IncludeCaption = true;
                }
                column(Remaining_Amt___LCY; "Remaining Amt. (LCY)")
                {
                    IncludeCaption = true;
                }
                trigger OnAfterGetRecord()
                begin
                    // Cek apakah ini customer baru dibanding record sebelumnya
                    if ("Customer No." <> PrevCustomerNo) then begin
                        Group_No := Customer."No.";
                        Group_Name := Customer.Name;
                        PrevCustomerNo := "Customer No.";
                    end else begin
                        // Kalau masih di group customer yang sama, kosongkan
                        Clear(Group_No);
                        Clear(Group_Name);
                    end;
                end;
                // dataitem(Detailed_Cust_Ledg_Entry; "Detailed Cust. Ledg. Entry")
                // {
                //     DataItemTableView = sorting("Cust. Ledger Entry No.", "Entry No.");
                //     DataItemLink = "Cust. Ledger Entry No." = field("Entry No."), "Customer No." = field("Customer No.");

                //     column(Detail_Entry_No; "Entry No.")
                //     {
                //         IncludeCaption = true;
                //     }
                //     column(Detail_Entry_Type; "Entry Type")
                //     {
                //         IncludeCaption = true;
                //     }
                //     column(Detail_Posting_Date; "Posting Date")
                //     {
                //         IncludeCaption = true;
                //     }
                //     column(Detail_Document_Type; "Document Type")
                //     {
                //         IncludeCaption = true;
                //     }
                //     column(Detail_Document_No; "Document No.")
                //     {
                //         IncludeCaption = true;
                //     }
                //     column(Detail_Amount_LCY; "Amount (LCY)")
                //     {
                //         IncludeCaption = true;
                //     }
                //     column(Detail_Transaction_No; "Transaction No.")
                //     {
                //         IncludeCaption = true;
                //     }
                //     column(Detail_Journal_Batch_Name; "Journal Batch Name")
                //     {
                //         IncludeCaption = true;
                //     }
                //     column(Detail_Debit_Amount_LCY; "Debit Amount (LCY)")
                //     {
                //         IncludeCaption = true;
                //     }
                //     column(Detail_Creadit_Amount_LCY; "Credit Amount (LCY)")
                //     {
                //         IncludeCaption = true;
                //     }
                // }
            }
            // dataitem(Sales_Header; "Sales Header")
            // {
            //     DataItemTableView = sorting("No.", "Document Type");
            //     column(Sales_Header_Doc_Type; "Document Type")
            //     {
            //         IncludeCaption = true;
            //     }
            //     column(Sales_Header_No; "No.")
            //     {
            //         IncludeCaption = true;
            //     }
            //     column(Sales_Header_Posting_Date; "Posting Date")
            //     {
            //         IncludeCaption = true;
            //     }
            //     column(Sales_Header_Prices_Inc_VAT; "Prices Including VAT")
            //     {
            //         IncludeCaption = true;
            //     }
            //     column(Sales_header_Amount; Amount)
            //     {
            //         IncludeCaption = true;
            //     }
            // }
        }
    }
    requestpage
    {
        layout
        {
            area(Content)
            {
                group(GroupName)
                {
                    field(Customer_No; Cust_Ledger_Entry."Customer No.") { }
                }
            }
        }
        actions
        {
            area(Processing)
            {
            }
        }
    }
    labels
    {
        Sales_Document_Caption = 'Sales Documents';
        Total_Caption = 'Total';
    }

    var
        Group_No: Code[20];
        Group_Name: Text;
        PrevCustomerNo: Code[20];
}
