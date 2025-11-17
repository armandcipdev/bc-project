xmlport 50101 MyXmlportImportItem2
{
    Format = FixedText;
    Direction = Import;
    TextEncoding = UTF8;
    UseRequestPage = false;
    TableSeparator = '';
    // bawaan baru belum dikotak katik
    schema
    {
        textelement(Root)
        {
            tableelement(Item; Item)
            {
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