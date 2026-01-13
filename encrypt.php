<?php
define('ENCRYPTION_KEY', '12345678901234567890123456789012'); // exactly 32 chars
define('CIPHER_METHOD', 'AES-256-CBC');

function encrypt_username($username) {
    $iv_length = openssl_cipher_iv_length(CIPHER_METHOD);
    $iv = openssl_random_pseudo_bytes($iv_length);
    $encrypted = openssl_encrypt($username, CIPHER_METHOD, ENCRYPTION_KEY, OPENSSL_RAW_DATA, $iv);
    return base64_encode($iv . $encrypted); // store as base64
}

function decrypt_username($encrypted_data) {
    $data = base64_decode($encrypted_data);
    $iv_length = openssl_cipher_iv_length(CIPHER_METHOD);
    $iv = substr($data, 0, $iv_length);
    $encrypted = substr($data, $iv_length);
    return openssl_decrypt($encrypted, CIPHER_METHOD, ENCRYPTION_KEY, OPENSSL_RAW_DATA, $iv);
}
?>
