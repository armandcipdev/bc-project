table 50106 Course
{
    DataClassification = ToBeClassified;

    fields
    {
        field(1; Code; Code[10])
        {
            DataClassification = ToBeClassified;
        }
        field(2; Name; Text[30])
        {
            DataClassification = ToBeClassified;
        }
        field(3; Description; Text[50])
        {
            DataClassification = ToBeClassified;
        }
        field(4; Type; Option)
        {
            DataClassification = ToBeClassified;
            OptionMembers = "Instructure-led","e-learning","remote";
        }
        field(5; Duration; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(6; Price; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(7; Active; Boolean)
        {
            DataClassification = ToBeClassified;
        }
        field(8; Difficulty; Integer)
        {
            DataClassification = ToBeClassified;
        }
        field(9; Passingrate; Integer)
        {
            DataClassification = ToBeClassified;
        }
        field(10; InstructureNo; Code[25])
        {
            DataClassification = ToBeClassified;
            TableRelation = Resource where(Type = const(Person));
        }
        field(11; InstructureName; Text[100])
        {
            Editable = false;
            FieldClass = FlowField;
            CalcFormula = lookup(Resource.Name where("No." = field(InstructureNo)));
        }
    }

    keys
    {
        key(Key1; Code)
        {
            Clustered = true;
        }
        key("Secondary Key1"; InstructureNo)
        {

        }
        key("Secondary Key2"; Type)
        {

        }
    }

    fieldgroups
    {
        // Add changes to field groups here
    }

    var
        myInt: Integer;

    trigger OnInsert()
    begin

    end;

    trigger OnModify()
    begin

    end;

    trigger OnDelete()
    begin

    end;

    trigger OnRename()
    begin

    end;

}