page 50107 "Book Borrow"
{
    ApplicationArea = All;
    Caption = 'Book Borrow';
    PageType = Document;
    SourceTable = "Book Borrow Header";
    RefreshOnActivate = true;
    UsageCategory = Documents;

    layout
    {
        area(Content)
        {
            group(General)
            {
                Caption = 'General';

                field("No."; Rec."No.")
                {
                    ApplicationArea = All;
                    Editable = false;           // číslo přiděluje No. Series
                }
                field("Reader No."; Rec."Reader No.")
                {
                    ApplicationArea = All;
                    // lookup funguje díky TableRelation = Reader v header tabulce
                }
                field("Reader Name"; Rec."Reader Name")
                {
                    ApplicationArea = All;
                    Editable = false;           // plní se z OnValidate Reader No.
                }
                field("Borrow Date"; Rec."Borrow Date")
                {
                    ApplicationArea = All;
                }
                field("Due Date"; Rec."Due Date")
                {
                    ApplicationArea = All;
                }

            }
            part(BorrowLines; "Book Borrow Subpage")
            {
                // propojení header a řádků 
                SubPageLink = "Document No." = field("No.");
                ApplicationArea = All;
            }
        }
    }
}
