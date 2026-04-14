<!DOCTYPE html>
<html>
<head>
  <title>Login</title>

  <style>

    body {
      font-family: Arial, Helvetica, sans-serif;
      background: linear-gradient(135deg, #4facfe, #00f2fe);
      height: 100vh;
      display: flex;
      justify-content: center;
      align-items: center;
      margin: 0;
    }

    .login-container {
      background: #ffffff;
      padding: 40px;
      width: 340px;
      border-radius: 12px;
      box-shadow: 0px 10px 25px rgba(0,0,0,0.2);
      text-align: center;
      animation: fadeIn 0.6s ease-in-out;
    }

    h2 {
      color: #333;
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
      border-color: #4facfe;
      outline: none;
      box-shadow: 0 0 6px #4facfe;
    }

    input[type="submit"] {
      width: 100%;
      padding: 12px;
      margin-top: 15px;
      border: none;
      border-radius: 6px;
      background: #4facfe;
      color: white;
      font-size: 16px;
      cursor: pointer;
      transition: 0.3s;
    }

    input[type="submit"]:hover {
      background: #2d8cf0;
      transform: scale(1.04);
    }

    .error {
      color: red;
      margin-top: 12px;
      font-weight: bold;
    }

    a {
      display: block;
      margin-top: 18px;
      text-decoration: none;
      color: #4facfe;
      font-weight: bold;
    }

    a:hover {
      text-decoration: underline;
    }

    @keyframes fadeIn {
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

<div class="login-container">

  <h2>User Login</h2>

  <form action="/login" method="post">

    <input type="text"
           name="username"
           placeholder="Enter Username"
           required/>

    <input type="password"
           name="password"
           placeholder="Enter Password"
           required/>

    <input type="submit" value="Login"/>

  </form>

  <!-- Error Message From Controller -->
  <p class="error">${error}</p>

  <a href="/register">Create New Account</a>

</div>

</body>
</html>