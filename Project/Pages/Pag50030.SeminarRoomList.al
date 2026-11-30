page 50030 "Seminar Room List"
{
    PageType = List;
    SourceTable = "Seminar Room";
    ApplicationArea = All;
    UsageCategory = Lists;
    Caption = 'Seminar Rooms', Comment = 'pl-PL=Sale szkoleniowe';
    CardPageId = "Seminar Room Card";
    Editable = false;

    layout
    {
        area(Content)
        {
            repeater(SeminarRooms)
            {
                field(Code; Rec.Code)
                {
                    ApplicationArea = All;
                }
                field(Name; Rec.Name)
                {
                    ApplicationArea = All;
                }
                field("Internal/External"; Rec."Internal/External")
                {
                    ApplicationArea = All;
                }
                field("Maximum Participants"; Rec."Maximum Participants")
                {
                    ApplicationArea = All;
                }
                field(City; Rec.City)
                {
                    ApplicationArea = All;
                }
                field("Phone No."; Rec."Phone No.")
                {
                    ApplicationArea = All;
                }
            }
        }
    }
}
