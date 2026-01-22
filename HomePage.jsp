<!DOCTYPE html>
<html lang="en">

<head>
  <meta charset="UTF-8">
  
  <meta charset="utf-8"
          name="viewport"
          content="width=device-width,
                   initial-scale=1.0" />
  <title>HomePage</title>
  <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/5.15.3/css/all.min.css">
  <style>
  
 
    body{
        margin: 0;
        box-sizing: border-box;
    }
   .header {
  
      display: flex;
      flex-wrap: wrap;
      justify-content: left;
      justify-content: space-between;
  align-items: center;
  background-color:white;
  padding: 10px 20px;
}
.header .logo{
    font-size: 25px;
    font-family: 'Sriracha',cursive;
    color: #3E362E;
    text-decoration: none;
    margin-left:30px ;

}

.nav-items {
  display: flex;
  justify-content: space-around;
  align-items: center;
  background-color:white;
  margin-right: 20px;
}
.nav-items a {
  text-decoration: none;
  color: #3E362E;
  padding: 35px 20px;
  font-size: 25px;
}



/* CSS for main element */
.intro {
  height: 100vh;
  /*background: linear-gradient(to bottom, rgba(0, 0, 0, 0.5) 0%, rgba(0, 0, 0, 0.5) 100%), url("https://images.pexels.com/photos/3184360/pexels-photo-3184360.jpeg?auto=compress&cs=tinysrgb&w=1260&h=750&dpr=1");*/
  text-align: center;
  padding: 50px;

  display: flex;
  flex-direction: column;
  justify-content: center;
  align-items: center;
  width: 100%;
  height: 520px;
  background: linear-gradient(to bottom, rgba(0, 0, 0, 0.5) 0%, rgba(0, 0, 0, 0.5) 100%),  url("https://images.pexels.com/photos/3184360/pexels-photo-3184360.jpeg?auto=compress&cs=tinysrgb&w=1260&h=750&dpr=1" );

  background-size: cover;
  background-position: center;
  background-repeat: no-repeat;
}
.intro h1 {
  font-family: sans-serif;
  font-size: 40px;
  color:#e8d0b8;
  font-weight: bold;
  text-transform: uppercase;
  margin: 0;
  text-align: center;
  font-style: ;
}

.intro p {
  font-size: 20px;
  color: #d1d1d1;
  text-transform: uppercase;
  margin: 20px 0;
}

.intro a {
  background-color: #865D36;
  color:#e8d0b8;
  padding: 10px 25px;
  border: none;
  border-radius: 5px;
  border-color:#514132;
  font-size: 20px;
  font-weight: bold;
  cursor: pointer;
  box-shadow: 0px 0px 20px rgba(255, 255, 255, 0.4)
}
.about_wrapper .container .row {
      display: flex;
      flex-wrap: wrap; 
  justify-content: center;
  align-items: center;
  margin-top: 20px;
  display: flex;
  
}
    

    .about_wrapper .container .row .col-sm-4 {
      flex: 0 0 0 auto;
      margin: 0 15px;
    }
    .firstHeading{
      text-align: center;
    }

.achievements {
  display: flex;
  flex-wrap: wrap;
  justify-content: space-around;
  align-items: center;
  padding: 20px;
  background-color:#e8d0b8;
}
.achievements .work {
  display: flex;
  flex-direction: column;
  justify-content: center;
  align-items: center;
  padding: 0 40px;
}

.achievements .work i {
  width: fit-content;
  font-size: 50px;
  color: #3E362E;
  border-radius: 50%;
  border: 2px solid #333333;
  padding: 12px;
}

.achievements .work .work-heading {
  font-size: 20px;
  color: #3E362E;
  text-transform: uppercase;
  margin: 10px 0;
}

.achievements .work .work-text {
  font-size: 15px;
  color:#3E362E;
  margin: 10px 0;
}


.about-me {
  display: flex;
  flex-direction: column-reverse;
  justify-content: center;
  align-items: center;
  padding: 20px;
  border-top: 2px solid #eeeeee;
  background-color: #edeae8;

}
.about-me img {
  width: 500px;
  max-width: 100%;
  height: auto;
  border-radius: 10px;
}

.about-me-text h2 {
  font-size: 30px;
  color:#3E362E;
  text-transform: uppercase;
  margin: 0;
}

.about-me-text p {
  font-size: 15px;
  color: #3E362E;
  margin: 10px 0;
}


/* CSS for footer */
.footer {
  display: flex;
  flex-direction: column;
  justify-content: center;
  align-items: center;
  background-color: #AC8968;
  padding: 20px;
}
.footer .copy {
  color:  #3E362E;
}

.bottom-links {
  display: flex;
  justify-content: space-around;
  align-items: center;
  padding: 40px 0;
}

.bottom-links .links {
  display: flex;
  flex-direction: column;
  justify-content: center;
  align-items: center;
  padding: 0 40px;
}

.bottom-links .links span {
  font-size: 20px;
  color: #514132;
  text-transform: uppercase;
  margin: 10px 0;
}

.bottom-links .links a {
  text-decoration: none;
  color:  #3E362E;
  padding: 10px 20px;
}
/* Media Queries */
@media only screen and (max-width: 768px) {
  .nav-items {
    display: none;
  }

  .header {
    justify-content: center;
  }

  .header .logo {
    margin-left: 0;
  }

  .achievements .work {
    padding: 20px;
  }

  .about-me img {
    width: 100%;
  }
}
.footer_wrapper .footer_credits {
  color: var(--text-white);
  border-top: 1px solid var(--text-white);
  padding-top: 20px;
  margin-top: 30px;
}
.footer_wrapper .footer_credits a {
  color: var(--text-yellow);
  text-decoration: none;
  font-size: 16px;
  font-weight: 600;
}

.footer_wrapper {
  ul {
    list-style: none;
    margin: 0;
  }


/* CSS for desktop screens */
@media  (min-width: 768px) {
  /* Adjustments for header */
  .header {
    justify-content: space-between;
  }
  .nav-items {
    display: flex;
    justify-content: flex-end;
    margin-right: 0;
  }
  .nav-items a {
    padding: 10px 20px;
  }

  /* Adjustments for intro section */
  .intro {
    padding: 100px;
  }

  /* Adjustments for about section */
  .about_wrapper .container .row {
    margin-top: 50px;
  }
}

/* CSS for mobile screens */
@media only screen and (max-width: 767px) {
  /* Adjustments for header */
  .header {
    flex-direction: column;
    align-items: center;
  }
  .nav-items {
    display: none;
  }
  .header .logo {
    margin-left: 0;
    margin-bottom: 20px;
  }

  /* Adjustments for intro section */
  .intro {
    padding: 50px;
  }

  /* Adjustments for about section */
  .about_wrapper .container .row {
    flex-direction: column;
    align-items: center;
  }
}
.about-me img {
  max-width: 100%;
  height: auto;
}


  </style>
</head>

<body>

  <header class="header">
    <a href="#" class="logo">Employee Management</a>
    <nav class="nav-items">
      <a href="HomePage.jsp">Home</a>
      <a href="#">About</a>
      <a href="#">Contact</a>
    </nav>
  </header>
  <main>
    <div class="intro">
      <h1>Employee Salary Management System</h1>
      <p></p>
      <a href="LoginPage.jsp">Get Start</a>
    </div>
    
    <section id="about" class="about_wrapper">
  
      <div class="container">
        <h1 class="firstHeading mt-md-5">Employee Management Services</h1>

        <div class="row">
          <div class="col-sm-12 text-lg-center text-center mt-5">
           
          </div>

          
          <div class="col-sm-4 mt-5 mt-5 mt-lg-5 mt-md-5">
            <div class="card" style="width: 18rem">
              <img
                src="https://st3.depositphotos.com/1092019/12596/i/600/depositphotos_125962494-stock-photo-training-development-on-golden-gears.jpg"
                class="card-img-top img-fluid img-thumbnai"
                alt="..."
                style="height: 200px; width: 100%"
              />
              <div class="card-body">
                <h3 class="card-title">Training and Development</h3>
                <p class="card-text">
                  Invest in employee growth with training and development solution.
                  Enhance skills and knowledge for organizattional success.
                </p>
              </div>
            </div>
          </div>

          <div class="col-sm-4 mt-5 mt-5 mt-lg-5 mt-md-5">
            <div class="card" style="width: 18rem">
              <img   src="https://pick-kart.com/wp-content/uploads/2021/10/employee-performance.jpg"
                class="card-img-top img-fluid img-thumbnail"
                alt="..."
                style="height: 200px; width: 100%"
              />
              <div class="card-body">
                <h3 class="card-title">Performance Evaluation</h3>
                <p class="card-text">
                 Evaluate employee performance and estamblish clear goals. Our tools and in identifying strengths and areas 
                 for improvement.
                </p>
              </div>
            </div>
          </div>

          <div class="col-sm-4 mt-5 mt-5 mt-lg-5 mt-md-5">
            <div class="card" style="width: 18rem">
              <img src="https://akriviahcm.com/blog/wp-content/uploads/2024/03/Features-of-time-and-attendance-system.jpg"
                class="card-img-top img-fluid img-thumbnail"
                alt="..."
                style="height: 200px; width: 100%"
              />
              <div class="card-body">
                <h3 class="card-title">Attendance Tracking</h3>
                <p class="card-text">
                  Simplify attendance monitoring and work hours management.
                  Our System ensure accuate date for smoth payroll processsing.
                </p>
              </div>
            </div>
          </div>
        </div>
      </div>
    </section>

    <div class="about-me">
      <div class="about-me-text">
        <h2>Employee Management</h2>
        <p>Efficiently manage your workforce with our comprehensive employee management solution.
          Our tools and services empower you to oversee employees and optimize productivity.
        </p>
      </div>
      <img src="https://blogger.googleusercontent.com/img/b/R29vZ2xl/AVvXsEiSz-l4jEaioUmplfsHHWSkIVzdljJURHQfx_zIgUXJrHhURbnYG_ctj_ywdBZ06dSbRi21EnqsRn0qvEYk71qbFN_Q5BltcivQzhl5SludhY2KXGStxDaikrQzqrv6YCiEZTRph8rY1Cw/s600/Employee+Management+System+Project.webp" alt="me">
    </div>
  </main>
  <footer class="footer">
    <div class="copy">&copy; 2022 Developer</div>
    <div class="bottom-links">
      <div class="links">
        <span>More Info</span>
        <a href="#">Home</a>
        <a href="#">About</a>
        <a href="#">Contact</a>
      </div>
      <div class="links">
        <span>Social Links</span>
        <a href="#"><i class="fab fa-facebook"></i></a>
        <a href="#"><i class="fab fa-twitter"></i></a>
        <a href="#"><i class="fab fa-instagram"></i></a>
      </div>

      
    </div>
  </footer>
  
</body>

</html>
 