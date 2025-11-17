xmlport 50100 MyXmlportImportItem
{
    Format = VariableText;
    Direction = Both;
    TextEncoding = UTF8;
    UseRequestPage = false;
    // FieldDelimiter = '","';
    // FieldSeparator = ',';
    TableSeparator = '';
    // TableSeparator = '<NewLine><NewLine\>';
    // RecordSeparator = '<NewLine\>';
    // bawaan daru sudah diubah
    schema
    {
        textelement(Root)
        {
            tableelement(Item; Item)
            {
                // AutoSave = true;
                XmlName = 'Item';
                fieldelement(No; Item."No.") { }
                fieldelement(Description; Item.Description) { }
                fieldelement(Type; Item."Type") { }
                fieldelement(Inventory; Item.Inventory) { }
                fieldelement(BaseUnitofMeasure; Item."Base Unit of Measure") { }
                fieldelement(CostisAdjusted; Item."Cost is Adjusted") { }
                fieldelement(UnitCost; Item."Unit Cost") { }
                fieldelement(UnitPrice; Item."Unit Price") { }
                fieldelement(VendorNo; Item."Vendor No.") { }
            }
        }
    }

    var
        myInt: Integer;
}