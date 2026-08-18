<?php
/**
 * RentEase - Mailer Helper
 * Reusable wrapper to initialize and configure PHPMailer instances.
 */

if (file_exists(__DIR__ . '/config.php')) {
    require_once __DIR__ . '/config.php';
}

use PHPMailer\PHPMailer\PHPMailer;
use PHPMailer\PHPMailer\Exception;

if (!function_exists('getRentEaseMailer')) {
    /**
     * Initializes and returns a configured PHPMailer instance.
     *
     * @param bool $exceptions Whether to throw exceptions on errors.
     * @return PHPMailer
     */
    function getRentEaseMailer($exceptions = true) {
        $mail = new PHPMailer($exceptions);
        $mail->isSMTP();
        $mail->Host       = defined('SMTP_HOST') ? SMTP_HOST : 'smtp.gmail.com';
        $mail->SMTPAuth   = true;
        $mail->Username   = defined('SMTP_USER') ? SMTP_USER : '';
        $mail->Password   = defined('SMTP_PASS') ? SMTP_PASS : '';
        $mail->SMTPSecure = defined('SMTP_SECURE') ? SMTP_SECURE : 'tls';
        $mail->Port       = defined('SMTP_PORT') ? SMTP_PORT : 587;
        
        $fromEmail = defined('SMTP_FROM_EMAIL') ? SMTP_FROM_EMAIL : (defined('SMTP_USER') ? SMTP_USER : 'admin@rentease.com');
        $fromName  = defined('SMTP_FROM_NAME') ? SMTP_FROM_NAME : 'RentEase';
        $mail->setFrom($fromEmail, $fromName);

        return $mail;
    }
}
