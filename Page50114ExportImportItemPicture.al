pageextension 50114 CardItemPictureManagement extends "Item Card"
{
    layout
    {
        // Add changes to page layout here
    }

    actions
    {
        addafter(Functions)
        {
            action(ImportItemPicture)
            {
                Caption = 'Import Item Picture';
                Promoted = true;
                PromotedCategory = Process;
                Image = Import;
                ApplicationArea = All;
                trigger OnAction()
                var
                    CUItemImage: Codeunit CodeunitItemImage;
                begin
                    CUItemImage.ImportItemPicture(Rec);
                end;
            }
            action(ExportItemPicture)
            {
                Caption = 'Export Item Picture';
                Promoted = true;
                PromotedCategory = Process;
                Image = Import;
                ApplicationArea = All;
                trigger OnAction()
                var
                    CUItemImage: Codeunit CodeunitItemImage;
                begin
                    CUItemImage.ExportItemPicture(Rec);
                end;
            }
        }
        // Add changes to page actions here
    }

    var
        myInt: Integer;
}