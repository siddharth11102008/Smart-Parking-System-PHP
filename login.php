
<?php
session_start();

$conn = mysqli_connect("localhost", "root", "", "parking_db");

if (!$conn) {
    die("Database connection failed: " . mysqli_connect_error());
}

$error = "";

if (isset($_POST['login'])) {

    $username = trim($_POST['username'] ?? '');
    $password = $_POST['password'] ?? '';

    if ($username === "" || $password === "") {
        $error = "Please enter email and password.";
    } else {

        // Secure database query
        $stmt = mysqli_prepare(
            $conn,
            "SELECT * FROM users WHERE email = ? AND status = 'active' LIMIT 1"
        );

        mysqli_stmt_bind_param($stmt, "s", $username);
        mysqli_stmt_execute($stmt);

        $result = mysqli_stmt_get_result($stmt);

        if ($result && mysqli_num_rows($result) === 1) {

            $row = mysqli_fetch_assoc($result);

            // Password check (matches your existing login code)
            if ($password === $row['password']) {

                // Admin login
                if ($row['role'] === 'admin') {

                    $_SESSION['admin_id'] = $row['user_id'];
                    $_SESSION['admin'] = $row['name'];

                    header("Location: admin/admin-dashboard.php");
                    exit();

                }

                // Security login
                elseif ($row['role'] === 'security') {

                    $_SESSION['security_id'] = $row['user_id'];
                    $_SESSION['security_name'] = $row['name'];

                    header("Location: security/security-dashboard.php");
                    exit();

                } else {
                    $error = "You are not authorized to login.";
                }

            } else {
                $error = "Invalid email or password.";
            }

        } else {
            $error = "Invalid email or inactive account.";
        }

        mysqli_stmt_close($stmt);
    }
}
?>

<!DOCTYPE html>
<html>
<head>
    <title>Smart Parking - Login</title>

    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
            font-family: 'Segoe UI', sans-serif;
        }

        body {
            min-height: 100vh;
            background: linear-gradient(135deg, #1f2c3a, #2c3e50);
            display: flex;
            justify-content: center;
            align-items: center;
            padding: 20px;
        }

        .login {
            width: 100%;
            max-width: 380px;
            background: white;
            padding: 35px;
            border-radius: 12px;
            box-shadow: 0 10px 30px rgba(0,0,0,0.3);
            text-align: center;
        }

        .login h2 {
            color: #2c3e50;
            margin-bottom: 10px;
        }

        .login p {
            color: #777;
            margin-bottom: 20px;
            font-size: 14px;
        }

        input {
            width: 100%;
            padding: 13px;
            margin: 10px 0;
            border: 1px solid #ccc;
            border-radius: 6px;
            outline: none;
        }

        input:focus {
            border-color: #2c3e50;
            box-shadow: 0 0 5px rgba(44,62,80,0.3);
        }

        button {
            width: 100%;
            padding: 13px;
            margin-top: 12px;
            background: #2c3e50;
            color: white;
            border: none;
            border-radius: 6px;
            cursor: pointer;
            font-size: 16px;
            transition: 0.3s;
        }

        button:hover {
            background: #34495e;
        }

        .error {
            background: #ffe5e5;
            color: #c0392b;
            padding: 10px;
            border-radius: 5px;
            margin-bottom: 12px;
            font-size: 14px;
        }

        .footer {
            margin-top: 20px;
            color: #888;
            font-size: 13px;
        }

        .back {
            display: inline-block;
            margin-top: 15px;
            color: #2c3e50;
            text-decoration: none;
            font-size: 14px;
        }
    </style>
</head>

<body>

<div class="login">

    <h2>🔐 Welcome Back</h2>
    <p>Smart Parking System Login</p>

    <?php if ($error !== ""): ?>
        <div class="error">
            <?php echo htmlspecialchars($error); ?>
        </div>
    <?php endif; ?>

    <form method="POST">
        <input
            type="email"
            name="username"
            placeholder="Email Address"
            required
        >

        <input
            type="password"
            name="password"
            placeholder="Password"
            required
        >

        <button type="submit" name="login">Login</button>
    </form>

    <a href="index.php" class="back">← Back to Home</a>

    <div class="footer">
        © 2026 Smart Parking System 🚗
    </div>

</div>

</body>
</html>
