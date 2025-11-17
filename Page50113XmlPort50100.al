pageextension 50113 MyExtensionItemList extends "Item List"
{

    actions
    {
        addafter(History)
        {

            action(ImportItem)
            {
                Caption = 'Import Item New';
                Promoted = true;
                PromotedCategory = Process;
                Image = Import;
                ApplicationArea = All;
                trigger OnAction()
                begin
                    Xmlport.Run(50101, false, true);
                end;
            }
            action(ExportItem)
            {
                Caption = 'Export Item';
                Promoted = true;
                PromotedCategory = Process;
                Image = Export;
                ApplicationArea = All;
                trigger OnAction()
                begin
                    Xmlport.Run(50100, false, false);
                end;
            }

            action("Set Filter")
            {
                ApplicationArea = All;
                Caption = 'Set Filter';
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                trigger OnAction()
                begin
                    Rec.SetFilter("No.", '%1..%2|%3', '1000', '1700', '1800');
                    // Rec.SetFilter("No.", '10000');
                end;
            }
            action("Set Range")
            {
                ApplicationArea = All;
                Caption = 'Set Range';
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                trigger OnAction()
                begin
                    Rec.SetRange("Unit Price", 5000, 15000);
                    // Rec.SetFilter("No.", '10000');
                end;
            }
        }
        // Add changes to page actions here
    }

    var
        myInt: Integer;
}