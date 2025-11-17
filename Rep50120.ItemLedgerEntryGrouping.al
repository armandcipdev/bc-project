namespace ALProject.ALProject;

using Microsoft.Inventory.Ledger;
using System.Reflection;

report 50120 "Item Ledger Entry Grouping"
{
    ApplicationArea = All;
    Caption = 'Item Ledger Entry Grouping';
    UsageCategory = ReportsAndAnalysis;
    DefaultLayout = RDLC;
    RDLCLayout = 'Layout/item_ledger_entry_grouping.rdl';
    dataset
    {
        dataitem(ItemLedgerEntry; "Item Ledger Entry")
        {
            column(GroupByFieldNo; GroupByFieldNo) { }
            column(GroupByFieldName; GroupByFieldName) { }
            column(EntryNo; "Entry No.")
            {
            }
            column(DocumentType; "Document Type")
            {
            }
            column(EntryType; "Entry Type")
            {
            }
            column(DocumentNo; "Document No.")
            {
            }
            column(ItemNo; "Item No.")
            {
            }
            column(PostingDate; "Posting Date")
            {
            }
            column(LocationCode; "Location Code")
            {
            }
            column(Quantity; Quantity)
            {
            }
            column(SourceType; "Source Type")
            {
            }
        }
    }
    requestpage
    {
        layout
        {
            area(Content)
            {
                group(Options)
                {
                    field(GroupBy; FieldRecord."No.")
                    {
                        ApplicationArea = All;
                        Caption = 'Group By';
                        ToolTip = 'Specifies the value of the Group By Field.';
                        trigger OnLookup(var Text: Text): Boolean
                        begin
                            FieldRecord.SetRange(TableNo, Database::"Item Ledger Entry");
                            if Page.RunModal(Page::"Fields Lookup", FieldRecord) = Action::LookupOK then begin
                                GroupByFieldNo := FieldRecord."No.";
                                GroupByFieldName := FieldRecord.FieldName;
                            end;

                        end;
                    }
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

    var
        FieldRecord: Record Field;
        GroupByFieldNo: Integer;
        GroupByFieldName: Text[100];
}
