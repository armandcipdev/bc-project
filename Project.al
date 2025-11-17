table 50100 Project
{
    Caption = 'Project';
    DataClassification = ToBeClassified;

    fields
    {
        field(1; "project code"; Code[15])
        {
            DataClassification = ToBeClassified;

        }

        field(2; "project name"; Text[50])
        {
            DataClassification = ToBeClassified;
        }

        field(3; "phone number"; Text[30])
        {
            DataClassification = ToBeClassified;
        }

        field(4; "address"; Text[100])
        {
            DataClassification = ToBeClassified;
        }

        field(5; "line of business"; Option)
        {
            OptionMembers = Undefined,Property,Mall,Education,Hotel,Hospitality;
            DataClassification = ToBeClassified;
        }
        field(6; "start busniness"; Date)
        {
            DataClassification = ToBeClassified;
        }
    }


    keys
    {
        key(Key1; "project code")
        {
            Clustered = true;
        }
        key(Key2; "project name")
        {
        }
    }

    fieldgroups
    {
        fieldgroup(Brick; "project code", "project name", "phone number")
        {
            // Add changes to field groups here
        }
    }

    var
        myInt: Integer;

    trigger OnInsert()
    begin
        Message('Data Inserted');
    end;

    trigger OnModify()
    begin
        Message('Data Modified');
    end;

    trigger OnDelete()
    begin
        Message('Date Deleted')
    end;

    trigger OnRename()
    begin
        Message('Data Renamed');
    end;

}