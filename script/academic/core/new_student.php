<?php
error_reporting(E_ALL);
ini_set('display_errors', 1);

chdir('../../');
session_start();
require_once('db/config.php');

if ($_SERVER['REQUEST_METHOD'] === 'POST') {

    // Basic input sanitation (you can improve this)
    $reg_no = trim($_POST['regno']);
    $fname = ucfirst(trim($_POST['fname']));
    $lname = ucfirst(trim($_POST['lname']));
    $email = trim($_POST['email']);
    $gender = trim($_POST['gender']);
    $class = trim($_POST['class']);
    $pass = password_hash($_POST['password'], PASSWORD_DEFAULT);

    // Serialize the uploaded file array for safer unserializing later
    $photo = serialize($_FILES["image"]);

    try {
        $conn = new PDO('mysql:host='.DBHost.';dbname='.DBName.';charset='.DBCharset.';collation='.DBCollation.';prefix='.DBPrefix.'', DBUser, DBPass);
        $conn->setAttribute(PDO::ATTR_ERRMODE, PDO::ERRMODE_EXCEPTION);

        // Check if email or reg_no already used
        $stmt = $conn->prepare("SELECT id FROM tbl_staff WHERE email = ? OR id = ? 
                                UNION 
                                SELECT id FROM tbl_students WHERE email = ? OR id = ?");
        $stmt->execute([$email, $reg_no, $email, $reg_no]);
        $result = $stmt->fetchAll();

        if (count($result) > 0) {
            $_SESSION['reply'] = [['error', 'Email or registration number is already used']];
            header("Location: ../register_students");
            exit;
        }

        // Handle image upload
        if (empty($_FILES['image']['name'])) {
            $img = 'DEFAULT';
        } else {
            $target_dir = "images/students/";
            $img_ = unserialize($photo);
            $target_file = $target_dir . basename($img_["name"]);
            $imageFileType = strtolower(pathinfo($target_file, PATHINFO_EXTENSION));
            $destn_file = 'avatar_' . time() . '.' . $imageFileType;
            $destn_upload = $target_dir . $destn_file;

            if (!in_array($imageFileType, ['jpg', 'jpeg', 'png'])) {
                $img = 'DEFAULT';
            } else {
                if (move_uploaded_file($img_["tmp_name"], $destn_upload)) {
                    $img = $destn_file;
                } else {
                    $img = 'DEFAULT';
                }
            }
        }

        // Insert student data
        $stmt = $conn->prepare("INSERT INTO tbl_students (id, fname, lname, gender, email, class, password, display_image) VALUES (?, ?, ?, ?, ?, ?, ?, ?)");
        $stmt->execute([$reg_no, $fname, $lname, $gender, $email, $class, $pass, $img]);

        // Insert extra custom info if exists
        if (isset($_POST['custom']) && is_array($_POST['custom'])) {
            $stmtExtra = $conn->prepare("INSERT INTO student_extra_info (student_id, label, value) VALUES (?, ?, ?)");
            foreach ($_POST['custom'] as $label => $value) {
                $label = trim($label);
                $value = trim($value);
                if ($label !== '' && $value !== '') {
                    $stmtExtra->execute([$reg_no, $label, $value]);
                }
            }
        }

        $_SESSION['reply'] = [['success', 'Student registered successfully']];
        header("Location: ../register_students");
        exit;

    } catch (PDOException $e) {
        echo "Connection failed: " . $e->getMessage();
    }

} else {
    header("Location: ../");
    exit;
}
