namespace ALLocalProject.ALLocalProject;

using Microsoft.Purchases.Document;
using Microsoft.Purchases.Vendor;
using Microsoft.FixedAssets.FixedAsset;
using Microsoft.FixedAssets.Depreciation;
using Microsoft.Purchases.History;
using Microsoft.FixedAssets.Ledger;
report 50119 "FA Acquisition Report Sum"
{
    Caption = 'FA Acquisition Report';
    UsageCategory = ReportsAndAnalysis;
    ExcelLayout = 'FA_Acquisition_Sum_Layout.xlsx';
    DefaultLayout = Excel;
    dataset
    {
        // ==============================
        // Level 1: Fixed Asset
        // ==============================
        dataitem(FixedAsset; "Fixed Asset")
        {
            RequestFilterFields = "No.", "FA Subclass Code";

            column(FA_Subclass_Code; "FA Subclass Code") { }
            column(FA_No; "No.") { }
            column(Description; Description) { }
            column(DOT_FA_Current_Location; "FA Location Code") { }
            column(Serial_No; "Serial No.") { } // Optional, only if field exists in Fixed Asset table

            // ==============================
            // Level 2: FA Depreciation Book
            // ==============================
            dataitem(FADepBook; "FA Depreciation Book")
            {
                DataItemLink = "FA No." = field("No.");
                DataItemLinkReference = FixedAsset;
                RequestFilterFields = "Acquisition Date";

                column(Acquisition_Date; "Acquisition Date") { }
                // column(Acquisition_Cost; "Acquisition Cost") { }

                column(Acquisition_Cost; AcquisitionCostTotal) { }

                trigger OnAfterGetRecord()
                var
                    TempFADeprBook: Record "FA Depreciation Book";
                begin
                    // Sum semua Acquisition Cost untuk FA ini
                    Clear(AcquisitionCostTotal);
                    TempFADeprBook.Reset();
                    TempFADeprBook.SetRange("FA No.", "FA No.");
                    if TempFADeprBook.FindSet() then
                        repeat
                            AcquisitionCostTotal += TempFADeprBook."Acquisition Cost";
                        until TempFADeprBook.Next() = 0;
                end;

            }


            // ==============================
            // Level 3: FA Ledger Entry
            // ==============================
            dataitem(FALedger; "FA Ledger Entry")
            {
                DataItemLink = "FA No." = field("No.");
                DataItemLinkReference = FixedAsset;

                column(FALedger_Document_No; "Document No.") { }
                column(FALedger_External_Document_No; "External Document No.") { }
                column(Posting_Date; "Posting Date") { }

                column(Bal_Account_Type; "Bal. Account Type") { }
                column(Bal_Account_No; "Bal. Account No.") { }

                column(DOT_Vendor_Name; VendorName) { }
                column(DOT_PO_No; PO_No) { }
                column(DOT_Reference_No; ReferenceNo) { }
                column(DOT_Item_No; Item_No) { }

                // ------------------------------
                // Get related data
                // ------------------------------
                trigger OnAfterGetRecord()
                var
                    Vendor: Record Vendor;
                    PurchInvHeader: Record "Purch. Inv. Header";
                    PurchInvLine: Record "Purch. Inv. Line";
                    PurchRcptHeader: Record "Purch. Rcpt. Header";
                    PurchRcptLine: Record "Purch. Rcpt. Line";
                begin
                    Clear(VendorName);
                    Clear(Item_No);
                    Clear(PO_No);
                    Clear(ReferenceNo);

                    // 1️⃣ Ambil Vendor Name
                    if ("Bal. Account Type" = "Bal. Account Type"::Vendor) then begin
                        if Vendor.Get("Bal. Account No.") then
                            VendorName := Vendor.Name;
                    end else begin
                        if PurchInvHeader.Get("Document No.") then begin
                            if Vendor.Get(PurchInvHeader."Buy-from Vendor No.") then
                                VendorName := Vendor.Name;
                        end else if PurchRcptHeader.Get("Document No.") then begin
                            if Vendor.Get(PurchRcptHeader."Buy-from Vendor No.") then
                                VendorName := Vendor.Name;
                        end;
                    end;

                    // 2️⃣ Ambil PO No.
                    if PurchInvHeader.Get("Document No.") then begin
                        PO_No := PurchInvHeader."Order No.";
                        ReferenceNo := PurchInvHeader."Vendor Order No.";
                        if PurchInvLine.Get(PurchInvHeader."No.", 1) then // ambil line pertama contoh
                            Item_No := PurchInvLine."No.";
                    end
                    else if PurchRcptHeader.Get("Document No.") then begin
                        PO_No := PurchRcptHeader."Order No.";
                        ReferenceNo := "External Document No.";
                        if PurchRcptLine.Get(PurchRcptHeader."No.", 1) then
                            Item_No := PurchRcptLine."No.";
                    end;
                end;
            }
        }
    }

    var
        VendorName: Text[100];
        Item_No: Code[20];
        PO_No: Code[20];
        ReferenceNo: Code[35];
        AcquisitionCostTotal: Decimal;
}


