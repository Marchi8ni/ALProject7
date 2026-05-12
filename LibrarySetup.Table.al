table 50100 "Library Setup"
{
    Caption = 'Library Setup';
    DataClassification = ToBeClassified;
    DrillDownPageID = "Library Setup";
    LookupPageID = "Library Setup";

    fields
    {
        field(1; "Code"; Code[10])
        {
            Caption = 'Code';
        }
        field(2; "No. Series"; Code[20])
        {
            Caption = 'No. Series';
            TableRelation = "No. Series";
        }
        field(3; "Book No. Series"; Code[20])
        {
            Caption = 'Book No. Series';
            TableRelation = "No. Series";
        }
        field(4; "Loan No. Series"; Code[20])
        {
            Caption = 'Loan No. Series';
            TableRelation = "No. Series";
        }
        field(5; "Reader No. Series"; Code[20])
        {
            Caption = 'Reader No. Series';
            TableRelation = "No. Series";
        }

    }
    keys
    {
        key(PK; "Code")
        {
            Clustered = true;
        }
    }
}
