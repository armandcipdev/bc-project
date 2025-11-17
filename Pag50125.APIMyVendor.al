namespace ALProject.ALProject;

using Microsoft.Purchases.Vendor;

page 50125 "API MyVendor"
{
    APIGroup = 'LearningBC';
    APIPublisher = 'adj';
    APIVersion = 'v0.1';
    ApplicationArea = All;
    Caption = 'apiMyVendor';
    DelayedInsert = true;
    EntityName = 'Vendor';
    EntitySetName = 'Vendors';
    PageType = API;
    SourceTable = Vendor;
    
    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field(no; Rec."No.")
                {
                    Caption = 'No.';
                }
                field(name; Rec.Name)
                {
                    Caption = 'Name';
                }
                field(address; Rec.Address)
                {
                    Caption = 'Address';
                }
                field(city; Rec.City)
                {
                    Caption = 'City';
                }
                field(vatRegistrationNo; Rec."VAT Registration No.")
                {
                    Caption = 'VAT Registration No.';
                }
                field(mobilePhoneNo; Rec."Mobile Phone No.")
                {
                    Caption = 'Mobile Phone No.';
                }
                field(locationCode; Rec."Location Code")
                {
                    Caption = 'Location Code';
                }
                field(paymentMethodCode; Rec."Payment Method Code")
                {
                    Caption = 'Payment Method Code';
                }
            }
        }
    }
}
