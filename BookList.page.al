page 50103 "BookList.page.al"
{
    ApplicationArea = All;
    Caption = 'Book';
    PageType = List;
    UsageCategory = Administration;
    SourceTable = "Book.Table.al";
    CardPageId = "BookCard.page.al";
    Editable = false;

    layout
    {
        area(Content)
        {
            repeater(General)
            {

                field("číslo "; Rec."číslo ")
                {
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
                field(SystemCreatedAt; Rec.SystemCreatedAt)
                {
                    ToolTip = 'Specifies the value of the SystemCreatedAt field.', Comment = '%';
                }
                field(SystemCreatedBy; Rec.SystemCreatedBy)
                {
                    ToolTip = 'Specifies the value of the SystemCreatedBy field.', Comment = '%';
                }
                field(SystemId; Rec.SystemId)
                {
                    ToolTip = 'Specifies the value of the SystemId field.', Comment = '%';
                }
                field(SystemModifiedAt; Rec.SystemModifiedAt)
                {
                    ToolTip = 'Specifies the value of the SystemModifiedAt field.', Comment = '%';
                }
                field(SystemModifiedBy; Rec.SystemModifiedBy)
                {
                    ToolTip = 'Specifies the value of the SystemModifiedBy field.', Comment = '%';
                }
            }
        }
    }
}