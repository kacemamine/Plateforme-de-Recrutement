package com.recrutement.util;

import java.util.Properties;
import jakarta.mail.*;
import jakarta.mail.internet.*;

public class EmailUtility {

    // ⚠️ Configurez vos identifiants ici (ou mieux, dans un fichier de config)
    private static final String EMAIL_FROM = "votre.email@gmail.com";
    private static final String APP_PASSWORD = "xxxx xxxx xxxx xxxx"; // Votre Mot de passe d'application Google

    public static void sendEmail(String toAddress, String subject, String messageContent) throws MessagingException {
        
        // 1. Configuration du serveur SMTP (Gmail)
        Properties properties = new Properties();
        properties.put("mail.smtp.host", "smtp.gmail.com");
        properties.put("mail.smtp.port", "587");
        properties.put("mail.smtp.auth", "true");
        properties.put("mail.smtp.starttls.enable", "true");

        // 2. Authentification
        Authenticator auth = new Authenticator() {
            public PasswordAuthentication getPasswordAuthentication() {
                return new PasswordAuthentication(EMAIL_FROM, APP_PASSWORD);
            }
        };

        // 3. Création de la session
        Session session = Session.getInstance(properties, auth);

        // 4. Création du message
        Message msg = new MimeMessage(session);
        msg.setFrom(new InternetAddress(EMAIL_FROM));
        InternetAddress[] toAddresses = { new InternetAddress(toAddress) };
        msg.setRecipients(Message.RecipientType.TO, toAddresses);
        msg.setSubject(subject);
        msg.setSentDate(new java.util.Date());
        
        // Contenu du message
        msg.setText(messageContent);

        // 5. Envoi
        Transport.send(msg);
        System.out.println("✅ Email envoyé avec succès à " + toAddress);
    }
}