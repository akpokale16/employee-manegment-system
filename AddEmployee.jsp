

 <!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">

<title>Employee Information Form</title>
<style>
    body {
        font-family: Arial, sans-serif;
        margin: 0;
        padding: 0;
        background-color: #f4f4f4;
        display:flex;
        
    }
    .container {
        max-width: 600px;
        width:50%;
        margin: 50px auto;
        padding: 25px 30px;
        background-color: #fff;
        border-radius: 5px;
        box-shadow: 0 2px 5px rgba(0, 0, 0, 0.1);
       
    }
    .container {
    max-width: 80%;
    margin: 50px auto;
    padding: 25px 20px;
}
    
   .container .title{
  font-size: 25px;
  font-weight: 500;
  position: relative;
}
.container .title::before{
  content: "";
  position: absolute;
  left: 0;
  bottom: 0;
  height: 3px;
  width: 30px;
  border-radius: 5px;
 background: linear-gradient(135deg, #9e7650,  #ebccae);

}
.content form .user-details{
  display: flex;
  flex-wrap: wrap;
  justify-content: space-between;
  margin: 20px 0 12px 0;
}
form .user-details .input-box{
  margin-bottom: 15px;
  width: calc(100% / 2 - 20px);
}
form .input-box span.details{
  display: block;
  font-weight: 500;
  margin-bottom: 5px;
}
.user-details .input-box input{
  height: 45px;
  width: 100%;
  outline: none;
  font-size: 16px;
  border-radius: 5px;
  padding-left: 15px;
  border: 1px solid #ccc;
  border-bottom-width: 2px;
  transition: all 0.3s ease;
}
.user-details .input-box textarea{
width:100%;
height:90px;

}
.user-details .input-box input:focus,
.user-details .input-box input:valid{
  border-color: #9e7650;
}
 form .gender-details .gender-title{
  font-size: 20px;
  font-weight: 500;
 }
 form .category{
   display: flex;
   width: 80%;
   margin: 14px 0 ;
   justify-content: space-between;
 }
 form .category label{
   display: flex;
   align-items: center;
   cursor: pointer;
 }
 form .category label .dot{
  height: 18px;
  width: 18px;
  border-radius: 50%;
  margin-right: 10px;
  background: #d9d9d9;
  border: 5px solid transparent;
  transition: all 0.3s ease;
}
 #dot-1:checked ~ .category label .one,
 #dot-2:checked ~ .category label .two,
 #dot-3:checked ~ .category label .three{
   background:  #9e7650;
   border-color: #d9d9d9;
 }
 form input[type="radio"]{
   display: none;
 }
 form .button{
   height: 45px;
   margin: 35px 0
 }
 form .button input{
   height: 100%;
   width: 100%;
   border-radius: 5px;
   border: none;
   color: black;
   font-size: 18px;
   font-weight: 500;
   letter-spacing: 1px;
   cursor: pointer;
   transition: all 0.3s ease;
   background: -webkit-linear-gradient(left, #9e7650,  #ebccae);
 
 }
 form .button input:hover{
  /* transform: scale(0.99); */
  background: linear-gradient(-135deg,#9e7650,  #ebccae);
  
  }
 @media(max-width: 584px){
 .container{
  max-width: 100%;
}
form .user-details .input-box{
    margin-bottom: 15px;
    width: 100%;
  }
  form .category{
    width: 100%;
  }
  .content form .user-details{
    max-height: 300px;
    overflow-y: scroll;
  }
  .user-details::-webkit-scrollbar{
    width: 5px;
  }
  } .user-details {
    display: flex;
    flex-wrap: wrap;
    justify-content: space-between;
}

.input-box {
    width: calc(50% - 20px); /* Adjust as needed */
    margin-bottom: 15px;
}

@media (max-width: 768px) {
    .input-box {
        width: 100%;
    }
}
  
  @media(max-width: 459px){
  .container .content .category{
    flex-direction: column;
  }
}
     </style>
     <script type='text/javascript'>
     function nameValidate(str)
     {   var flag=false;
         var spanElement;
        for(var i=0;i<str.length;i++)
        {        var ascii=str.charCodeAt(i);
 	  if(!((ascii>=65 && ascii<=90) ||(ascii>=97 && ascii<=122) ||ascii==32))
 	  { flag=true;
 	     break;
                 }
        }  
        if(flag)
        { spanElement=document.getElementById("s");
 	 spanElement.innerHTML="invalid name";
 	 spanElement.style.color="red";
          spanElement.style.backgroundColor="white";
        }
        else{
          spanElement=document.getElementById("s");
 	 spanElement.innerHTML="";
 	 spanElement.style.color="white";
          spanElement.style.backgroundColor="white";

        }   
     }
     function validateEmail(str)
     {     var span=document.getElementById("s");
   	 let pattern=/^[a-z0-9.-]+@[a-z0-9.-]+\.[a-z]{2,3}$/g;
            let result=str.match(pattern);
           document.getElementById("s").innerHTML=result;
           if(result!=null)
           {  span.innerHTML="valid email address";
              span.style.color="green";
           }
   	else{
              span.innerHTML="invalid email address";
   	   span.style.color="red";
   	}
     }
     function validNumber(str)
     {
    	 var span=document.getElementById("ss");
    	 let pattern =/\d{10}/g;
    	let result =str.match(pattern);
    	document.getElementById("ss").innerHTML=result;
        if(result!=null && str.length==10)
        {  span.innerHTML="valid";
           span.style.color="green";
        }
	else{
           span.innerHTML="invalid contact";
	   span.style.color="red";
	}
     }
     </script>
   
</head>
<body>
<%@include file="adminDashboard.jsp" %>
<div class="container">
    <div class="title"><h3>Add Employee Details</h3></div>
    <div class="content">
      <form action="addemployee" method="POST">
        <div class="user-details">
          <div class="input-box">
            <span class="details"> Name</span>
            <input type="text" name="name" value="" onkeyup="nameValidate(this.value)" placeholder="Enter name" required>
            <span id='s'></span>
          </div>
          <div class="input-box">
            <span class="details">  Email Id</span>
            <input type="text" name="email" onkeyup="validateEmail(this.value)"placeholder="Enter your email" required>
            <span id='s'></span>
          </div>
          <div class="input-box">
            <span class="details">  Primary Contact No</span>
            <input type="number" name="parimary_contact" placeholder="Enter primary no" onkeyup="validNumber(this.value)"required>
            <span id='ss'></span>
          </div>
          <div class="input-box">
            <span class="details"> Salary</span>
            <input type="text" name="slary" placeholder=" " required>
          </div>
          <div class="input-box">
            <span class="details">Department</span>
            <input type="text" name="department" placeholder="Enter  department" required>
          </div>
          <div class="input-box">
            <span class="details">Employee Date of Birth</span>
            <input type="date" name="dob" placeholder="Enter dob" required>
          </div>
          <div class="input-box">
            <span class="details">Employee Join_Date</span>
            <input type="date" name="join_date" placeholder="Enter joining date" required>
          </div>
          <div class="input-box">
            <span class="details">Employee Address</span>
            <textarea id="address" name="address" type="address" rows="3" placeholder="Enter address" required></textarea>
          </div>
        </div>
        <div class="gender-details">
          <input type="radio" name="gender" id="dot-1">
          <input type="radio" name="gender" id="dot-2">
          <input type="radio" name="gender" id="dot-3">
          <span class="gender-title">Gender</span>
          <div class="category">
            <label for="dot-1">
            <span class="dot one"></span>
            <span class="gender">Male</span>
          </label>
          <label for="dot-2">  
            <span class="dot two"></span>
            <span class="gender">Female</span>
          </label>
          <label for="dot-3">
            <span class="dot three"></span>
            <span class="gender">Prefer not to say</span>
            </label>
          </div>
        </div>
        <div class="button">
          <input type="submit" value="Add Emmployee">
        </div>
      </form>
    </div>
 
</div>
</body>
</html>
 