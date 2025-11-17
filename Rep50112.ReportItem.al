namespace ALLocalProject.ALLocalProject;

using Microsoft.Inventory.Item;

report 50112 "Report Item"
{
    ApplicationArea = All;
    Caption = 'Report Item';
    UsageCategory = ReportsAndAnalysis;
    RDLCLayout = 'ItemReport.rdl';
    dataset
    {
        dataitem(Item; Item)
        {
            column(No; "No.")
            {
            }
            column(IdentifierCode; "Identifier Code")
            {
            }
            column(BaseUnitofMeasure; "Base Unit of Measure")
            {
            }
            column(UnitPrice; "Unit Price")
            {
            }
            column(UnitVolume; "Unit Volume")
            {
            }
            column(Inventory; Inventory)
            {
            }
            column(PurchasesQty; "Purchases (Qty.)")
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
                group(GroupName)
                {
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
}
