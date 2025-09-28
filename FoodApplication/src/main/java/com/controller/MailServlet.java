//package com.controller;
//
//import java.io.IOException;
//import java.util.Properties;
//
//import javax.mail.PasswordAuthentication;
//import javax.mail.internet.*;
//import javax.mail.*;
//import javax.servlet.ServletException;
//import javax.servlet.annotation.WebServlet;
//import javax.servlet.http.HttpServlet;
//import javax.servlet.http.HttpServletRequest;
//import javax.servlet.http.HttpServletResponse;
//
//import com.dto.Branch;
//import com.dto.Customer;
//
//@WebServlet("/mail")
//public class MainServlet extends HttpServlet {
//
//	@Override
//	protected void doGet(HttpServletRequest request, HttpServletResponse response)
//			throws ServletException, IOException {
//		
//		Customer customerObject = (Customer) request.getSession().getAttribute("customer");
//		System.out.println(customerObject.getEmail());
//		Branch b = (Branch) request.getSession().getAttribute("branch");
//
//		String content = " <style>\r\n"
//				+ "        body {\r\n"
//				+ "            font-family: Arial, sans-serif;\r\n"
//				+ "            display: flex;\r\n"
//				+ "            justify-content: center;\r\n"
//				+ "            align-items: center;\r\n"
//				+ "            height: 100vh;\r\n"
//				+ "            margin: 0;\r\n"
//				+ "            background-color: #f8f9fa;\r\n"
//				+ "        }\r\n"
//				+ "        .banner {\r\n"
//				+ "            background-color: #4CAF50; /* Green background */\r\n"
//				+ "            color: white; /* White text */\r\n"
//				+ "            padding: 20px 40px;\r\n"
//				+ "            border-radius: 10px;\r\n"
//				+ "            box-shadow: 0 4px 8px rgba(0, 0, 0, 0.2);\r\n"
//				+ "            text-align: center;\r\n"
//				+ "            font-size: 24px;\r\n"
//				+ "        }\r\n"
//				+ "        .banner h1 {\r\n"
//				+ "            margin: 0;\r\n"
//				+ "            font-size: 2.5em;\r\n"
//				+ "        }\r\n"
//				+ "        .banner p {\r\n"
//				+ "            margin: 10px 0 0;\r\n"
//				+ "            font-size: 1.2em;\r\n"
//				+ "        }\r\n"
//				+ "    </style>\r\n"
//				+ "</head>\r\n"
//				+ "<body>\r\n"
//				+ "\r\n"
//				+ "    <div class=\"banner\">\r\n"
//				+ " <h1>Woohoo!</h1>\r\n"
//				+ "     <h3>Thank you "+customerObject.getName()+"\n ! You paid rs:"+(double)request.getSession().getAttribute("pay")+"</h2>"
//				+ "        <p>Thanks for your order from"+ b.getBranchname()+" branch Resturant! You should receive a deliver email within a few min. </p>\r\n"
//				+ "    </div>\r\n"
//				+ "\r\n"
//				+ "</body>";
//
//		String name = customerObject.getName();
//		long mob =customerObject.getMob();
//		
//		String from = "abhisheklayek57@gmail.com"; // Replace with your email
//		String password = "cvulekelqdtoxryc"; // Replace with your email password
//
//		Properties props = new Properties();
//		props.put("mail.smtp.auth", "true");
//		props.put("mail.smtp.starttls.enable", "true");
//		props.put("mail.smtp.host", "smtp.gmail.com");
//		props.put("mail.smtp.port", "587");
//
//		Session session = Session.getInstance(props, new Authenticator() {
//			protected PasswordAuthentication getPasswordAuthentication() {
//				return new PasswordAuthentication(from, password);
//			}
//		});
//		try {
//			Message message = new MimeMessage(session);
//			message.setFrom(new InternetAddress(from));
//			message.setRecipients(Message.RecipientType.TO, InternetAddress.parse(customerObject.getEmail()));
//			message.setSubject("THANKU");
//			message.setContent(content, "text/html");//
//			Transport.send(message);
//			request.getRequestDispatcher("userSignup.jsp").include(request, response);
//
//		} catch (MessagingException e) {
//			e.printStackTrace();
//			response.getWriter().write("Failed to send email: " + e.getMessage());
//		}
//	}
//}
//




package com.controller;

import java.io.ByteArrayOutputStream;
import java.io.IOException;
import java.time.LocalDate;
import java.util.List;
import java.util.Properties;

import javax.activation.DataHandler;
import javax.activation.DataSource;
import javax.activation.MimetypesFileTypeMap;
import javax.mail.PasswordAuthentication;
import javax.mail.Session;
import javax.mail.Transport;
import javax.mail.internet.InternetAddress;
import javax.mail.internet.MimeBodyPart;
import javax.mail.internet.MimeMessage;
import javax.mail.internet.MimeMultipart;
import javax.mail.util.ByteArrayDataSource;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import com.dto.Branch;
import com.dto.Customer;
import com.dto.Item;
import com.itextpdf.html2pdf.HtmlConverter;

@WebServlet("/mail")
public class MailServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        Customer customerObject = (Customer) request.getSession().getAttribute("customer");
        Branch branch = (Branch) request.getSession().getAttribute("branch");
        List<Item> orderItems = (List<Item>) request.getSession().getAttribute("orderitems");
        double totalPayment = (Double) request.getSession().getAttribute("pay");

        // Create the PDF invoice content
        String pdfContent = generatePdfContent(customerObject, branch, orderItems, totalPayment);
        byte[] pdfBytes = createPdf(pdfContent);

        // Send the email with the PDF attachment
        sendEmailWithAttachment(customerObject.getEmail(), pdfBytes);
        
        request.getRequestDispatcher("home.jsp").include(request, response);
    }

    private String generatePdfContent(Customer customer, Branch branch, List<Item> items, double total) {
        StringBuilder content = new StringBuilder();
        content.append("<html><head>")
               .append("<style>")
               .append("body { font-family: Arial, sans-serif; color: #333; }")
               .append(".container { width: 100%; max-width: 800px; margin: auto; padding: 20px; border: 1px solid #ddd; border-radius: 10px; }")
               .append(".header { background-color: #333; color: white; padding: 20px; text-align: left; border-radius: 10px 10px 0 0; display: flex; align-items: center; }")
               .append(".header img { width: 50px; margin-right: 20px; }")
               .append(".header h1 { margin: 0; font-size: 24px; }")
               .append(".branch-info { margin: 20px 0; text-align: right; font-size: 14px; color: #666; }")
               .append(".invoice-info { display: flex; justify-content: space-between; margin-top: 20px; }")
               .append(".invoice-info div { margin: 10px 0; }")
               .append(".invoice-info h2, .invoice-info p { margin: 0; font-size: 16px; }")
               .append(".table { width: 100%; margin-top: 20px; border-collapse: collapse; }")
               .append(".table th, .table td { padding: 10px; border: 1px solid #ddd; text-align: left; }")
               .append(".table th { background-color: #f5f5f5; font-weight: bold; }")
               .append(".totals { display: flex; justify-content: flex-end; margin-top: 20px; }")
               .append(".totals div { text-align: right; margin-right: 20px; }")
               .append(".totals h3, .totals p { margin: 0; }")
               .append(".footer { text-align: center; margin-top: 20px; font-size: 14px; color: #888; }")
               .append("</style></head><body>")

               .append("<div class='container'>")
               .append("<div class='header'><img src='https://example.com/logo.png' alt='Logo'><h1>Digital Invoice</h1></div>")
               .append("<div class='branch-info'>")
               .append("<p><strong>").append(branch.getBranchname()).append("</strong><br>")
               .append(branch.getAddress()).append("<br>")
               .append("Contact: ").append(branch.getPhonenumber()).append("</p>")
               .append("</div>")
               .append("<div class='invoice-info'>")
               .append("<div><h2>Invoice To:</h2><p>")
               .append(customer.getName()).append("<br>")
               .append(customer.getEmail()).append("<br>+1 234 567 889</p></div>")
               .append("<div><h2>Invoice Details:</h2><p>Invoice #: #D56789<br>Date: ")
               .append(LocalDate.now()).append("</p></div>")
               .append("</div>")
               .append("<table class='table'>")
               .append("<tr><th>S.No.</th><th>Description</th><th>Price</th><th>Qty</th><th>Total</th></tr>");

        int serialNo = 1;
        for (Item item : items) {
            double totalPrice = item.getPrice() * item.getQuantity();
            content.append("<tr>")
                   .append("<td>").append(serialNo++).append("</td>")
                   .append("<td>").append(item.getProductName()).append("</td>")
                   .append("<td>Rs. ").append(item.getPrice()).append("</td>")
                   .append("<td>").append(item.getQuantity()).append("</td>")
                   .append("<td>Rs. ").append(totalPrice).append("</td>")
                   .append("</tr>");
        }

        content.append("</table>")
               .append("<div class='totals'>")
               .append("<div><p>Grand Total: Rs. ").append(total).append("</p></div>")
               .append("</div>")
               .append("<div class='footer'>")
               .append("<p>Thank you for choosing to dine with us. See you soon 😊</p>")
               .append("</div>")
               .append("</div></body></html>");

        return content.toString();
    }

    private byte[] createPdf(String htmlContent) throws IOException {
        ByteArrayOutputStream outputStream = new ByteArrayOutputStream();
        HtmlConverter.convertToPdf(htmlContent, outputStream);
        return outputStream.toByteArray();
    }

    private void sendEmailWithAttachment(String recipientEmail, byte[] pdfBytes) {
        String from = "abhisheklayek57@gmail.com"; // Replace with your email
        String password = "cvulekelqdtoxryc"; // Replace with your email password

        Properties props = new Properties();
        props.put("mail.smtp.auth", "true");
        props.put("mail.smtp.starttls.enable", "true");
        props.put("mail.smtp.host", "smtp.gmail.com");
        props.put("mail.smtp.port", "587");

        Session session = Session.getInstance(props, new javax.mail.Authenticator() {
            protected PasswordAuthentication getPasswordAuthentication() {
                return new PasswordAuthentication(from, password);
            }
        });

        try {
            MimeMessage message = new MimeMessage(session);
            message.setFrom(new InternetAddress(from));
            message.setRecipients(MimeMessage.RecipientType.TO, InternetAddress.parse(recipientEmail));
            message.setSubject("Thank You for Your Order - Invoice Attached");

            MimeBodyPart textBodyPart = new MimeBodyPart();
            textBodyPart.setText("Thank you for your order! Please find the attached invoice.");

            MimeBodyPart pdfBodyPart = new MimeBodyPart();
            DataSource pdfDataSource = new ByteArrayDataSource(pdfBytes, "application/pdf");
            pdfBodyPart.setDataHandler(new DataHandler(pdfDataSource));
            pdfBodyPart.setFileName("Invoice.pdf");

            MimeMultipart multipart = new MimeMultipart();
            multipart.addBodyPart(textBodyPart);
            multipart.addBodyPart(pdfBodyPart);

            message.setContent(multipart);
            Transport.send(message);
        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}

