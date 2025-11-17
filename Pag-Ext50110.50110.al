namespace DefaultPublisher.ALLocalProject;

using Microsoft.Sales.Customer;

pageextension 50110 "Social Media Card" extends "Customer Card"
{
    layout
    {
        // Add changes to page layout here
        addfirst(General)
        {
            field(Facebook; rec.Facebook)
            {
                ApplicationArea = All;
            }
            field(Instagram; rec.Instagram)
            {
                ApplicationArea = All;
            }
            field(Twitter; rec.Twitter)
            {
                ApplicationArea = All;
            }
            field(Linkedln; rec.Linkedln)
            {
                ApplicationArea = All;
            }
        }
    }

    actions
    {
        // Add changes to page actions here
    }

    var
        myInt: Integer;
}