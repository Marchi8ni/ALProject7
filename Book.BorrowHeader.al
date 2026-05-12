table 50103 "Book Borrow Header"
{
    Caption = 'Book Borrow Header';
    DataClassification = ToBeClassified;
    //LookupPageId = "Book Borrow List";
    //DrillDownPageId = "Book Borrow";

    fields
    {
        field(1; "No."; Code[20])
        {
            Caption = 'No.';
            trigger OnValidate()
            var
                LibrarySetup: Record "Library Setup";
                NoSeries: Codeunit "No. Series";
            begin
                // Pokud uživatel zadá číslo ručně, ověříme že smí
                if "No." <> xRec."No." then
                    NoSeries.TestManual(LibrarySetup."Loan No. Series");
            end;
        }
        field(2; "Reader No."; Code[20])
        {
            Caption = 'Reader No.';
            TableRelation = Reader;

            trigger OnValidate()
            var
                Reader: Record Reader;
            begin
                // Jakmile vybereme čtenáře, zkopírujeme jeho jméno do headeru
                if Reader.Get("Reader No.") then
                    "Reader Name" := Reader."Full Name"
                else
                    "Reader Name" := '';
            end;
        }
        field(3; "Reader Name"; Text[100])
        {
            Caption = 'Reader Name';
            Editable = false; // jen pro zobrazení, plní se z Reader
        }
        field(4; "Borrow Date"; Date)
        {
            Caption = 'Borrow Date';
        }
        field(5; "Due Date"; Date)
        {
            Caption = 'Due Date';
        }
        field(6; "No. Series"; Code[20])
        {
            Caption = 'No. Series';
            Editable = false;
            TableRelation = "No. Series";
        }
    }
    keys
    {
        key(PK; "No.")
        {
            Clustered = true;
        }
    }
    trigger OnInsert()
    var
        LibrarySetup: Record "Library Setup";
        NoSeries: Codeunit "No. Series";
    begin
        if "No." = '' then begin
            LibrarySetup.Get('LIB');
            "No." := NoSeries.GetNextNo(LibrarySetup."Loan No. Series", Today, true);
        end;
        // Výchozí datum výpůjčky = dnes
        if "Borrow Date" = 0D then
            "Borrow Date" := Today();

        // Výchozí splatnost = 30 dní
        if "Due Date" = 0D then
            "Due Date" := CalcDate('<+30D>', "Borrow Date");
    end;

    trigger OnDelete()
    var
        BorrowLine: Record "Book Borrow Line";
    begin
        BorrowLine.SetRange("Document No.", "No.");
        BorrowLine.DeleteAll(true);
    end;
}
