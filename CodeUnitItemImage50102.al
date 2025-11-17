codeunit 50102 CodeunitItemImage
{
    procedure ImportItemPicture(Item: Record Item)
    var
        PicInStream: InStream;
        FromFileName: Text;
        OverrideImageQst: Label 'The existing record will be replaced. Do you want to continue ?';
    begin
        with Item do begin
            if Picture.Count > 0 then
                if not Confirm(OverrideImageQst) then
                    exit;
            if UploadIntoStream('Import', '', 'All Files (*.*)|*.*', FromFileName, PicInStream) then begin
                Clear(Picture);
                Picture.ImportStream(PicInStream, FromFileName);
                Modify(true);
            end;
        end;
    end;

    procedure ExportItemPicture(Item: Record Item)
    var
        PicInStrem: InStream;
        Index: Integer;
        TenantMedia: Record "Tenant Media";
        FileName: Text;
    begin
        with Item do begin
            if Picture.Count = 0 then
                exit;

            for Index := 1 to Picture.Count do begin
                if TenantMedia.Get(Picture.Item(Index)) then begin
                    TenantMedia.CalcFields(Content);
                    if TenantMedia.Content.HasValue then begin
                        FileName := TableCaption + '_Image' + Format(Index) + GetTenantMediaFileExtension(TenantMedia);
                        TenantMedia.Content.CreateInStream(PicInStrem);
                        DownloadFromStream(PicInStrem, '', '', '', FileName);
                    end;
                end;
            end;
        end;
    end;

    local procedure GetTenantMediaFileExtension(var TenantMedia: Record "Tenant Media"): Text;
    var
        myInt: Integer;
    begin
        case TenantMedia."Mime Type" of
            'image/jpeg':
                exit('.jpeg');
            'image/jpg':
                exit('.jpg');
            'image/png':
                exit('.png');
            'image/bmp':
                exit('.bmp');
            'image/gif':
                exit('.gif');
            'image/tiff':
                exit('.tiff');
            'image/wmf':
                exit('.wmf');
        end;
    end;

    trigger OnRun()
    begin

    end;

    var
        myInt: Integer;
}