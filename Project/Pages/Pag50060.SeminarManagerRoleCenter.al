page 50060 "Seminar Manager Role Center"
{
    PageType = RoleCenter;
    ApplicationArea = All;
    Caption = 'Seminar Manager', Comment = 'pl-PL=Manager szkoleń';

    actions
    {
        area(Sections)
        {
            group(SeminarManagement)
            {
                Caption = 'Seminar Management', Comment = 'pl-PL=Zarządzanie szkoleniami';
                action(Seminars)
                {
                    ApplicationArea = All;
                    Caption = 'Seminars', Comment = 'pl-PL=Szkolenia';
                    RunObject = page "Seminar List";
                }
                action(Instructors)
                {
                    ApplicationArea = All;
                    Caption = 'Instructors', Comment = 'pl-PL=Instruktorzy';
                    RunObject = page "Instructor List";
                }
                action(SeminarRooms)
                {
                    ApplicationArea = All;
                    Caption = 'Seminar Rooms', Comment = 'pl-PL=Sale szkoleniowe';
                    RunObject = page "Seminar Room List";
                }
                action(SeminarRegistrations)
                {
                    ApplicationArea = All;
                    Caption = 'Seminar Registrations', Comment = 'pl-PL=Rejestracje szkoleń';
                    RunObject = page "Seminar Registration List";
                }
            }
        }
    }
}
