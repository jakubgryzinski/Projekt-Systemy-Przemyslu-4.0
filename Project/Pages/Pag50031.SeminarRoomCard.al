page 50031 "Seminar Room Card"
{
    PageType = Card;
    SourceTable = "Seminar Room";
    ApplicationArea = All;
    Caption = 'Seminar Room Card', Comment = 'pl-PL=Kartoteka sali szkoleniowej';
    DataCaptionFields = Code, Name;

    layout
    {
        area(Content)
        {
            group(General)
            {
                Caption = 'General', Comment = 'pl-PL=Ogólne';
                field(Code; Rec.Code)
                {
                    ApplicationArea = All;
                }
                field(Name; Rec.Name)
                {
                    ApplicationArea = All;
                }
                field("Name 2"; Rec."Name 2")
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
            }
            group(AddressAndContact)
            {
                Caption = 'Address & Contact', Comment = 'pl-PL=Adres i kontakt';
                field(Address; Rec.Address)
                {
                    ApplicationArea = All;
                }
                field("Address 2"; Rec."Address 2")
                {
                    ApplicationArea = All;
                }
                field("Post Code"; Rec."Post Code")
                {
                    ApplicationArea = All;
                }
                field(City; Rec.City)
                {
                    ApplicationArea = All;
                }
                field("Country/Region Code"; Rec."Country/Region Code")
                {
                    ApplicationArea = All;
                }
                field("Phone No."; Rec."Phone No.")
                {
                    ApplicationArea = All;
                }
                field("Fax No."; Rec."Fax No.")
                {
                    ApplicationArea = All;
                }
            }
        }
    }
}
