table 50102 "Book.Table.al"
{
    Caption = 'Book';
    DataClassification = ToBeClassified;
    LookupPageId = "BookList.page.al";
    DrillDownPageId = "BookCard.page.al";

    fields
    {
        field(1; "Číslo "; Code[30])
        {
            Caption = 'Číslo ';
        }
        field(2; ISBN; Text[150])
        {
            Caption = 'ISBN';
        }
        field(3; "Název"; Text[100])
        {
            Caption = 'Název';
        }
        field(4; "Počet stránek"; Integer)
        {
            Caption = 'Počet stránek';
        }
        field(5; "Rok vydání"; Integer)
        {
            Caption = 'Rok vydání';
        }
    }
    keys
    {
        key(PK; "Číslo ")
        {
            Clustered = true;
        }
    }
    trigger OnInsert()
    var
        LibrarySetup: Record "Library Setup";
        NoSeries: Codeunit "No. Series";   // ✅ lokální proměnná
    begin
        if "Číslo " = '' then begin
            LibrarySetup.Get('LIB');       // ✅ jednoduché Get
            "Číslo " := NoSeries.GetNextNo(LibrarySetup."Book No. Series", Today, true);
        end;
    end;
}
