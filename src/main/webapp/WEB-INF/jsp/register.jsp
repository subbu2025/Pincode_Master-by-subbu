<!DOCTYPE html>
<html>
<head>
    <title>User Registration</title>

    <style>

        body {
            font-family: Arial, Helvetica, sans-serif;
            background: linear-gradient(120deg, #ff9a9e, #fad0c4);
            height: 100vh;
            display: flex;
            justify-content: center;
            align-items: center;
            margin: 0;
        }

        .register-box {
            background: #ffffff;
            padding: 40px;
            width: 350px;
            border-radius: 12px;
            box-shadow: 0px 10px 25px rgba(0,0,0,0.2);
            text-align: center;
            animation: slideUp 0.6s ease;
        }

        h2 {
            color: #444;
            margin-bottom: 20px;
        }

        input[type="text"],
        input[type="password"] {
            width: 92%;
            padding: 10px;
            margin: 10px 0;
            border-radius: 6px;
            border: 1px solid #ccc;
            transition: 0.3s;
        }

        input:focus {
            border-color: #ff758c;
            outline: none;
            box-shadow: 0 0 6px #ff758c;
        }

        input[type="submit"] {
            width: 100%;
            padding: 12px;
            margin-top: 15px;
            border: none;
            border-radius: 6px;
            background: #ff758c;
            color: white;
            font-size: 16px;
            cursor: pointer;
            transition: 0.3s;
        }

        input[type="submit"]:hover {
            background: #e8435c;
            transform: scale(1.04);
        }

        a {
            display: block;
            margin-top: 18px;
            text-decoration: none;
            color: #ff758c;
            font-weight: bold;
        }

        a:hover {
            text-decoration: underline;
        }

        @keyframes slideUp {
            from {
                opacity: 0;
                transform: translateY(25px);
            }
            to {
                opacity: 1;
                transform: translateY(0);
            }
        }

    </style>
</head>

<body>

<div class="register-box">

    <h2>Create Account</h2>

    <form action="/register" method="post">

        <input type="text" name="username"
               placeholder="Choose Username" required/>

        <input type="password" name="password"
               placeholder="Create Password" required/>

        <input type="submit" value="Register"/>

    </form>

    <a href="/">⬅ Back to Login</a>

</div>

</body>
</html>