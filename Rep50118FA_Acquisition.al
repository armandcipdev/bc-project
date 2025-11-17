namespace ALLocalProject.ALLocalProject;

using Microsoft.Purchases.Document;
using Microsoft.Purchases.Vendor;
using Microsoft.FixedAssets.FixedAsset;
using Microsoft.FixedAssets.Depreciation;
using Microsoft.Purchases.History;
using Microsoft.FixedAssets.Ledger;
report 50100 "FA Acquisition Report"
{
    Caption = 'FA Acquisition Report';
    UsageCategory = ReportsAndAnalysis;
    ExcelLayout = 'FA_Acquisition_Layout.xlsx';
    DefaultLayout = Excel;
    dataset
    {
        // Level 1: Fixed Asset
        dataitem(FixedAsset; "Fixed Asset")
        {
            RequestFilterFields = "No.", "FA Subclass Code";

            column(FA_Subclass; "FA Subclass Code") { }
            column(FA_No; "No.") { }
            column(Description; Description) { }

            // Level 2: FA Depreciation Book (linked to Fixed Asset)
            dataitem(FADepBook; "FA Depreciation Book")
            {
                DataItemLink = "FA No." = field("No.");
                DataItemLinkReference = FixedAsset;

                RequestFilterFields = "Acquisition Date";

                column(Acquisition_Date; "Acquisition Date") { }
                column(Acquisition_Cost; "Acquisition Cost") { }


                // Level 3: FA Ledger Entry (linked to FA Depreciation Book)
                dataitem(FALedger; "FA Ledger Entry")
                {
                    DataItemLink = "FA No." = field("FA No.");
                    DataItemLinkReference = FADepBook;

                    column(Document_No; "Document No.") { }
                    column(External_Doc_No; "External Document No.") { }
                    column(Posting_Date; "Posting Date") { }
                    column(VendorName; VendorName) { }

                    trigger OnAfterGetRecord()
                    var
                        Vendor: Record Vendor;
                        PurchInvHeader: Record "Purch. Inv. Header";
                        PurchRcptHeader: Record "Purch. Rcpt. Header";
                    begin
                        Clear(VendorName);
                        Clear(PurchInvHeader);
                        Clear(PurchRcptHeader);

                        // 1️⃣ Langsung dari Bal. Account jika vendor
                        if ("Bal. Account Type" = "Bal. Account Type"::Vendor) then begin
                            if Vendor.Get("Bal. Account No.") then
                                VendorName := Vendor.Name;
                        end
                        else begin
                            // 2️⃣ Coba dari Purchase Invoice Header
                            if PurchInvHeader.Get("Document No.") then begin
                                if Vendor.Get(PurchInvHeader."Buy-from Vendor No.") then
                                    VendorName := Vendor.Name;
                            end
                            else begin
                                // 3️⃣ Coba dari Purchase Receipt Header
                                if PurchRcptHeader.Get("Document No.") then begin
                                    if Vendor.Get(PurchRcptHeader."Buy-from Vendor No.") then
                                        VendorName := Vendor.Name;
                                end;
                            end;
                        end;
                    end;
                }
            }
        }
    }

    var
        VendorName: Text[100];
}
