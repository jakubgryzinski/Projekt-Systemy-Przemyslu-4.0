pageextension 50000 "Seminar Sales Setup" extends "Sales & Receivables Setup"
{
    layout
    {
        addlast(content)
        {
            group(SeminarModule)
            {
                Caption = 'Seminar Module', Comment = 'pl-PL=Moduł szkoleń';
                field("G/L Account No."; Rec."G/L Account No.")
                {
                    ApplicationArea = All;
                }
            }
        }
    }
}
