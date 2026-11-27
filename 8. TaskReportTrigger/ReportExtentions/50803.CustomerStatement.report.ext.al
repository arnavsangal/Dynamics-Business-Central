reportextension 50803 MyExtension extends "Standard Statement"
{
    WordLayout = './ReportLayouts/StandardStatmentDS.docx';     

    dataset
    {
        // Add changes to dataitems and columns here
    }

    requestpage
    {
        // Add changes to the requestpage here
    }

    // rendering
    // {
    // layout(StandardStatmentDS)
    // {
    //     Type = Word;
    //     LayoutFile = './ReportLayouts/StandardStatmentDS.docx';
    // }

}