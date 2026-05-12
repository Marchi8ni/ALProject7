page 50104 "BookCard.page.al"
{
    ApplicationArea = All;
    Caption = 'Book Card';
    PageType = Card;
    UsageCategory = Administration;
    SourceTable = "Book.Table.al";

    layout
    {
        area(Content)
        {
            group(General)
            {
                Caption = 'General';

                field("číslo "; Rec."číslo ")
                {
                    editable = false;
                    ToolTip = 'Specifies the value of the Číslo field.', Comment = '%';
                }
                field(ISBN; Rec.ISBN)
                {
                    ToolTip = 'Specifies the value of the ISBN field.', Comment = '%';
                }
                field("Název"; Rec."Název")
                {
                    ToolTip = 'Specifies the value of the Název field.', Comment = '%';
                }
                field("Počet stránek"; Rec."Počet stránek")
                {
                    ToolTip = 'Specifies the value of the Počet stránek field.', Comment = '%';
                }
                field("Rok vydání"; Rec."Rok vydání")
                {
                    ToolTip = 'Specifies the value of the Rok vydání field.', Comment = '%';
                }
            }
        }
    }
}
