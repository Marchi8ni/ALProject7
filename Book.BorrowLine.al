table 50104 "Book Borrow Line"
{
    Caption = 'Book Borrow Line';
    DataClassification = ToBeClassified;

    fields
    {
        field(1; "Document No."; Code[20])
        {
            Caption = 'Document No.';
            TableRelation = "Book Borrow Header";
        }
        field(2; "Line No."; Integer)
        {
            Caption = 'Line No.';
        }
        field(3; "Book No."; Code[30])
        {
            Caption = 'Book No.';
            TableRelation = "Book.Table.al";

            trigger OnValidate()
            var
                Book: Record "Book.Table.al";
            begin
                // Stejný princip jako Reader Name v headeru
                if Book.Get("Book No.") then begin
                    "Book Name" := Book."Název";
                    ISBN := Book.ISBN;
                end else begin
                    "Book Name" := '';
                    ISBN := '';
                end;
            end;
        }
        field(4; "Book Name"; Text[100])
        {
            Caption = 'Book Name';
            Editable = false;
        }
        field(5; ISBN; Text[150])
        {
            Caption = 'ISBN';
            Editable = false;
        }
        field(6; "Return Date"; Date)
        {
            Caption = 'Return Date';
        }
        field(7; Note; Text[250])
        {
            Caption = 'Note';
        }
    }
    keys
    {
        key(PK; "Document No.", "Line No.")
        {
            Clustered = true;
        }
    }
}
