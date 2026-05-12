page 50106 "My new Page"
{
    Caption = 'My new Page';
    PageType = List;
    ApplicationArea = All;
    UsageCategory = Lists;
    SourceTable = "Moje tabulka";

    layout
    {
        area(Content)
        {
            repeater(Group)
            {
                field(Code; Rec.Code)
                {

                }
                field(Description; Rec.Description)
                {

                }
                field("Item no."; Rec."Item no.")
                {

                }
                field("Created at"; Rec."Created at")
                {

                }
                field("Changed At"; Rec."Changed At")
                {

                }
            }
        }
    }


}