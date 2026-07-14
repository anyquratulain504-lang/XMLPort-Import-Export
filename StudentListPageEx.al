pageextension 50125 MyExportPageExtension extends "StudentListPage"
{
    actions
    {
        addlast(Processing)
        {
            action(ImportStudents)
            {
                Caption = 'Import Students';
                Image = Import;
                Promoted = true;
                PromotedCategory = Process;
                ApplicationArea = All;
                trigger OnAction()
                begin
                    XmlPort.Run(XmlPort::"Student XML Import");
                end;
            }
        }
    }
}
