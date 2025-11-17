reportextension 50111 CustomerCExt extends "Customer - List"
{
    dataset
    {
        add(customer)
        {
            column(DisplayMessage; DisplayMessage)
            {

            }
            column(Address; Customer.Address)
            {

            }
            column(Facebook; Customer.Facebook)
            {

            }
            column(Instagram; Customer.Instagram)
            {

            }
            column(Twitter; Customer.Twitter)
            {

            }
            column(Linkedln; Customer.Linkedln)
            {

            }


        }
    }

    rendering
    {
        layout(LayoutName)
        {
            Type = RDLC;
            LayoutFile = 'CustomerList.rdlc';
        }
    }
    var
        DisplayMessage: Label 'Extended Report Version';
}