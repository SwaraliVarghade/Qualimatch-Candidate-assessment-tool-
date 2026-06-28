<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1.0"/>
  <title>Multi-step Form</title>
  <link
	href="https://cdn.jsdelivr.net/npm/bootstrap@5.0.2/dist/css/bootstrap.min.css"
	rel="stylesheet"
	integrity="sha384-EVSTQN3/azprG1Anm3QDgpJLIm9Nao0Yz1ztcQTwFspd3yD65VohhpuuCOmLASjC"
	crossorigin="anonymous">
  <style>
    body {
      background-image: url('https://i.pinimg.com/736x/70/88/b9/7088b972839207f1d08584706fc18de9.jpg');
      background-size: cover;
      background-repeat: repeat;
      font-family: Arial, sans-serif;
    }

    #msform {
      width: 500px;
      margin: 50px auto;
      text-align: center;
      position: relative;
    }

    fieldset {
      background: white;
      border: none;
      border-radius: 3px;
      padding: 20px 30px;
      box-sizing: border-box;
      width: 80%;
      margin-left: 55px;
      position: relative;
      display: none;
    }

    fieldset:first-of-type {
      display: block;
    }

    input, textarea, select {
      padding: 10px;
      margin-bottom: 10px;
      border: 1px solid #ccc;
      border-radius: 3px;
      width: 100%;
      font-size: 15px;
      box-sizing: border-box;
    }

    .action-button {
      width: 100px;
      background: #27AE60;
      color: white;
      border: none;
      border-radius: 3px;
      cursor: pointer;
      padding: 10px;
      margin: 10px 5px;
      font-size: 14px;
    }

    .action-button:hover {
      box-shadow: 0 0 0 2px white, 0 0 0 3px #27AE60;
    }

    .fs-title {
      font-size: 20px;
      text-transform: uppercase;
      color: #2C3E50;
      margin-bottom: 10px;
    }

    .fs-subtitle {
      font-size: 18px;
      color: #666;
      margin-bottom: 20px;
    }

    select {
      padding: 10px;
      margin-bottom: 10px;
      border: 1px solid #ccc;
      border-radius: 3px;
      width: 100%;
      font-size: 13px;
      box-sizing: border-box;
      color: #2C3E50;
      font-family: Arial, sans-serif;
      background-color: white;
      appearance: none;
    }

    #progressbar {
      margin-bottom: 30px;
      counter-reset: step;
      display: flex;
      justify-content: space-between;
      padding: 0;
    }

    #progressbar li {
      list-style: none;
      text-transform: uppercase;
      font-size: 15px;
      color: white;
      position: relative;
      width: 100%;
      text-align: center;
    }

    #progressbar li:before {
      content: counter(step);
      counter-increment: step;
      width: 20px;
      line-height: 20px;
      background: white;
      color: #333;
      display: block;
      margin: 0 auto 5px;
      border-radius: 3px;
    }

    #progressbar li:after {
      content: '';
      position: absolute;
      width: 100%;
      height: 2px;
      background: white;
      top: 9px;
      left: -50%;
      z-index: -1;
    }

    #progressbar li:first-child:after {
      content: none;
    }

    #progressbar li.active:before,
    #progressbar li.active:after {
      background: #27AE60;
      color: white;
    }
  </style>
  
</head>
<body>
<%@ include file = "candidatenav.jsp" %>
  <form id="msform" action="registeruser" method="post">
    <ul id="progressbar">
      <li class="active">Account Setup</li>
      <li>Personal Details</li>
    </ul>

    <fieldset>
      <h2 class="fs-title">Create your account</h2>
      <h3 class="fs-subtitle">This is step 1</h3>
      <input type="text" name="email" placeholder="Email" required />
      <input type="password" name="password" placeholder="Password" required />
      <input type="button" name="next" class="next action-button" value="Next" />
    </fieldset>

    <fieldset>
      <h2 class="fs-title">Personal Details</h2>
      <h3 class="fs-subtitle">This is step 2</h3>
      <input type="text" name="user_name" placeholder="Full Name" />
      <input type="text" name="mobile" placeholder="Contact no." />
      <input type="text" name="qualification" placeholder="Qualification" />
      <select name="gender" required>
        <option value="">Select Gender</option>
        <option value="male">Male</option>
        <option value="female">Female</option>
        <option value="other">Other</option>
      </select>

      <textarea name="address" placeholder="Address"></textarea>
      <input type="button" name="previous" class="previous action-button" value="Previous" />
      <input type="submit" class="submit action-button" value="Submit" />
    </fieldset>
  </form>

  <script src="https://code.jquery.com/jquery-3.6.0.min.js"></script>
  <script src="https://cdnjs.cloudflare.com/ajax/libs/jquery-easing/1.4.1/jquery.easing.min.js"></script>
  <script>
    var current_fs, next_fs, previous_fs;
    var animating;

    $(".next").click(function () {
      if (animating) return false;
      animating = true;

      current_fs = $(this).parent();
      next_fs = $(this).parent().next();

      $("#progressbar li").eq($("fieldset").index(next_fs)).addClass("active");

      next_fs.show();
      current_fs.animate({ opacity: 0 }, {
        step: function (now, mx) {
          var scale = 1 - (1 - now) * 0.2;
          var left = (now * 50) + "%";
          var opacity = 1 - now;
          current_fs.css({ transform: "scale(" + scale + ")", position: "absolute" });
          next_fs.css({ left: left, opacity: opacity });
        },
        duration: 800,
        complete: function () {
          current_fs.hide();
          animating = false;
        },
        easing: "easeInOutBack"
      });
    });

    $(".previous").click(function () {
      if (animating) return false;
      animating = true;

      current_fs = $(this).parent();
      previous_fs = $(this).parent().prev();

      $("#progressbar li").eq($("fieldset").index(current_fs)).removeClass("active");

      previous_fs.show();
      current_fs.animate({ opacity: 0 }, {
        step: function (now, mx) {
          var scale = 0.8 + (1 - now) * 0.2;
          var left = ((1 - now) * 50) + "%";
          var opacity = 1 - now;
          current_fs.css({ left: left });
          previous_fs.css({ transform: "scale(" + scale + ")", opacity: opacity });
        },
        duration: 800,
        complete: function () {
          current_fs.hide();
          animating = false;
        },
        easing: "easeInOutBack"
      });
    });
  </script>
</body>
</html>