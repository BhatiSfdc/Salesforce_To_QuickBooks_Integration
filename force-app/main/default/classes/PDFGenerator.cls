public class PDFGenerator {
    public static void generateAndAttachPDF(Id accountId) {
        // Bind your Visualforce page and pass the Account ID
        PageReference pdfPage = Page.InvoicePDF;
        pdfPage.getParameters().put('id', accountId);

        // Generate PDF content
        Blob pdfBlob = pdfPage.getContentAsPDF();

        // Create an Attachment or ContentDocumentLink
        Attachment attach = new Attachment();
        attach.ParentId = accountId; // Link to Account
        attach.Name = 'Invoice.pdf';
        attach.Body = pdfBlob;
        attach.ContentType = 'application/pdf';
        insert attach;
    }
}