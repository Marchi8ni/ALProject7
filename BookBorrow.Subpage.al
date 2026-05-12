page 50105 "Book Borrow Subpage"
{
    ApplicationArea = All;
    Caption = 'Lines';
    PageType = ListPart;
    SourceTable = "Book Borrow Line";
    AutoSplitKey = true;  // <- automatické přidělení č. řádku

    layout
    {
        area(Content)
        {
            repeater(lines)
            {
                field("Book No."; Rec."Book No.")
                {
                    applicationArea = All;
                }
                field("Book Name"; Rec."Book Name")
                {
                    applicationArea = All;
                    Editable = false;
                }
                field(ISBN; Rec.ISBN)
                {
                    applicationArea = All;
                    Editable = false;
                }
                field("Return Date"; Rec."Return Date")
                {
                    applicationArea = All;
                }
                field(Note; Rec.Note)
                {
                    applicationArea = All;
                }
            }
        }
    }
}
