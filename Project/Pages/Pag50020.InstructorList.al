page 50020 "Instructor List"
{
    PageType = List;
    SourceTable = Instructor;
    ApplicationArea = All;
    UsageCategory = Lists;
    Caption = 'Instructors', Comment = 'pl-PL=Instruktorzy';
    Editable = true;

    layout
    {
        area(Content)
        {
            repeater(Instructors)
            {
                field(Code; Rec.Code)
                {
                    ApplicationArea = All;
                }
                field(Name; Rec.Name)
                {
                    ApplicationArea = All;
                }
                field("Worker/Subcontractor"; Rec."Worker/Subcontractor")
                {
                    ApplicationArea = All;
                }
                field("Resource No."; Rec."Resource No.")
                {
                    ApplicationArea = All;
                }
                field("Vendor No."; Rec."Vendor No.")
                {
                    ApplicationArea = All;
                }
            }
        }
    }
}
