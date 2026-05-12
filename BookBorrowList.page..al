page 50108 "Book Borrow List"
{
    Caption = 'Book Borrow List';
    PageType = List;
    SourceTable = "Book Borrow Header";
    CardPageId = "Book Borrow";
    RefreshOnActivate = true;
    usagecategory = Lists;

    layout
    {
        area(Content)
        {
            repeater(lines)
            {
                field("No."; Rec."No.")
                {
                    ApplicationArea = All;
                }
                field("Reader No."; Rec."Reader No.")
                {
                    ApplicationArea = All;
                }
                field("Reader Name"; Rec."Reader Name")
                {
                    ApplicationArea = All;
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
        }
    }
    actions
    {
        area(Processing)
        {
            action(NewBorrow)
            {
                Caption = 'New';
                ApplicationArea = All;
                Image = New;
                RunObject = page "Book Borrow"; // <- otevře prázdný doklad
            }
        }
    }
}
