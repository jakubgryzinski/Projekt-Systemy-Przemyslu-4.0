tableextension 50000 "Seminar Sales Setup" extends "Sales & Receivables Setup"
{
    fields
    {
        field(50000; "G/L Account No."; Code[20])
        {
            Caption = 'G/L Account No.', Comment = 'pl-PL=Nr konta K/G';
            DataClassification = CustomerContent;
            TableRelation = "G/L Account";
        }
    }
}
