page 50040 "Seminar Registration List"
{
    PageType = List;
    SourceTable = "Seminar Registration Header";
    ApplicationArea = All;
    UsageCategory = Lists;
    Caption = 'Seminar Registrations', Comment = 'pl-PL=Rejestracje szkoleń';
    CardPageId = "Seminar Registration Card";
    Editable = false;

    layout
    {
        area(Content)
        {
            repeater(Registrations)
            {
                field("No."; Rec."No.")
                {
                    ApplicationArea = All;
                }
                field("Starting Date"; Rec."Starting Date")
                {
                    ApplicationArea = All;
                }
                field("Seminar Code"; Rec."Seminar Code")
                {
                    ApplicationArea = All;
                }
                field("Seminar Name"; Rec."Seminar Name")
                {
                    ApplicationArea = All;
                }
                field(Status; Rec.Status)
                {
                    ApplicationArea = All;
                }
                field("Instructor Code"; Rec."Instructor Code")
                {
                    ApplicationArea = All;
                }
                field("Instructor Name"; Rec."Instructor Name")
                {
                    ApplicationArea = All;
                }
                field("Seminar Room Code"; Rec."Seminar Room Code")
                {
                    ApplicationArea = All;
                }
                field(Amount; Rec.Amount)
                {
                    ApplicationArea = All;
                }
            }
        }
    }
}
