<?php
declare(strict_types=1);
if (session_status() === PHP_SESSION_NONE) session_start();
const DB_HOST='127.0.0.1';
const DB_PORT='3307';
const DB_NAME='careerconnect_db';
const DB_USER='root';
const DB_PASS='';
try {
 $pdo=new PDO('mysql:host='.DB_HOST.';port='.DB_PORT.';dbname='.DB_NAME.';charset=utf8mb4',DB_USER,DB_PASS,[
  PDO::ATTR_ERRMODE=>PDO::ERRMODE_EXCEPTION,
  PDO::ATTR_DEFAULT_FETCH_MODE=>PDO::FETCH_ASSOC,
  PDO::ATTR_EMULATE_PREPARES=>false
 ]);
} catch(PDOException $e) {
 http_response_code(500);
 exit('Database connection failed. Check MySQL is running, setup.sql was imported, and DB_PORT in db.php matches XAMPP.');
}
function e(?string $v): string { return htmlspecialchars($v??'',ENT_QUOTES,'UTF-8'); }
function is_logged_in(): bool { return isset($_SESSION['user']); }
function require_login(): void { if(!is_logged_in()){header('Location: login.php');exit;} }
function require_role(string $role): void { require_login(); if(($_SESSION['user']['role']??'')!==$role){http_response_code(403);exit('Access denied.');} }
function flash(string $message,string $type='success'): void { $_SESSION['flash']=['message'=>$message,'type'=>$type]; }
