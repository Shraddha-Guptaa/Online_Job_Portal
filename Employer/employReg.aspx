<%@ Page Title="" Language="C#" MasterPageFile="~/Employer/employmaster.Master" AutoEventWireup="true" CodeBehind="employReg.aspx.cs" Inherits="Online_Job_Portal.Employer.employReg" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    
    <style>
    /* Custom CSS for label */
    .custom-label {
        font-size: 18px; /* Adjust the font size as needed */
        font-family: Arial, sans-serif;
        color: #333; 
        /* Change the font family */
        /* You can add more styles like color, etc. here */
    }
</style>
   
    <section>
         <div class="container-xxl">
             <div class="container">
               <span> <h6 class=" fadeInDownBig text-lg-start mt-4 wow me-5" data-wow-delay="0.1s">Register/Login to Post a job !</h6></span>
                 <div class="pt-2">
                 <h3 class="text-center mb-5 wow fadeInUp" data-wow-delay="0.1s">Employer Register</h3>
                     </div>
                 <div class="row justify-content-center">
                 <div class="col-12 mx-auto text-center">
                                    <asp:Label ID="lblMsg" runat="server" Visible="false"></asp:Label>
                                </div>
                    </div>
                    <div class="col-10 mx-auto">
                        <div class="wow fadeInUp" data-wow-delay="0.5s">
               
                        <div class="col-10 mx-auto">
                            <h6>Login Information</h6>
                        </div>
                  
                                 <div class="row justify-content-center">
                                    <div class="col-5">
                                        <div class="form-floating mb-3">
                                          <%--  <asp:Label ID="lbluser" runat="server" Text="Username" CssClass="alert-light" ForeColor="Black" ></asp:Label>--%>
                                            <asp:TextBox ID="txtcompany" runat="server" CssClass="form-control" placeholder="companyname" required ></asp:TextBox>
                                            <label for="txtcompany">Company Name</label>
                                        </div>
                                    </div>
                                    <div class="col-5">
                                        <div class="form-floating mb-3">
                                            <asp:TextBox ID="txtEmail" runat="server" CssClass="form-control" placeholder="Email" TextMode="Email" required></asp:TextBox>
                                            <label for="txtEmail">Email</label>
                                        </div>
                                    </div>
                                </div>
                             
                                <div class="row justify-content-center">
                                    <div class="col-5 ">
                                        <div class="form-floating mb-3"> 
                                            <asp:TextBox ID="txtPassword" runat="server" CssClass="form-control" placeholder="Password" TextMode="Password" required></asp:TextBox>
                                            <label for="txtPassword">Password</label>
                                          
                                        </div>
                                    </div>
                                    <div class="col-5">
                                        <div class="form-floating mb-3">
                                            <asp:TextBox ID="txtConfirmPassword" runat="server" CssClass="form-control" placeholder="Confirm Password" TextMode="Password" required ></asp:TextBox>
                                            <label for="txtConfirmPassword">Confirm Password</label>
                                              <asp:CompareValidator ID="CompareValidator1" runat="server" ErrorMessage="Password does not match"
                                                 ControlToCompare="txtPassword" ControlToValidate="txtConfirmPassword" ForeColor="Red"  Display="Dynamic" SetFocusOnError="true"
                                                   Font-Size="Small"></asp:CompareValidator>
                                        </div>
                                    </div>
                                </div>
                               <div class="col-10 mx-auto">
                            <h6>Personal Information</h6>
                        </div>
                                    <div class="col-10 mx-auto">
                                        <div class="form-floating mb-3">
                                            <asp:TextBox ID="txtName" runat="server" CssClass="form-control" placeholder="Name" required></asp:TextBox>
                                            <label for="txtName">FullName</label>
                                            <asp:RegularExpressionValidator ID="RegularExpressionValidator1" runat="server" ErrorMessage="Name must be in characters." ForeColor="Red"  Display="Dynamic" SetFocusOnError="true"
                                                   Font-Size="Small" ValidationExpression="^[a-zA-Z\s]+$" ControlToValidate="txtName"></asp:RegularExpressionValidator>
                                        </div>
                                    </div>
                                    <div class="col-10 mx-auto">
                                        <div class="form-floating mb-3">
                                            <asp:TextBox ID="txtMobile" runat="server" CssClass="form-control" placeholder="Mobile" required></asp:TextBox>
                                            <label for="txtMobile">Mobile</label>
                                            <asp:RegularExpressionValidator ID="RegularExpressionValidator2" runat="server" ErrorMessage="Mobile No.Must have 10 digits.."  ForeColor="Red"  Display="Dynamic" SetFocusOnError="true"
                                                   Font-Size="Small" ValidationExpression="^[0-9]{10}$" ControlToValidate="txtMobile"></asp:RegularExpressionValidator>
                                        </div>
                                    </div>

                                    <div class="col-10 mx-auto">
                                        <div class="form-floating mb-3">
<%--                                            <asp:TextBox ID="Txtcountry" runat="server" Type="dropdown" CssClass="form-control" placeholder="Country" required></asp:TextBox>--%>
                                            <asp:DropDownList ID="ddlcountry" runat="server" CssClass="form-select" aria-label="Country" > <%--CssClass="form-control" BackColor="White">--%>
                                                <asp:ListItem Value="0" text=""></asp:ListItem>
                                                <asp:ListItem Value="1" text="India">India</asp:ListItem>
                                                <asp:ListItem Value="2" text="United States"></asp:ListItem>
                                                <asp:ListItem Value="3" text="Canada"></asp:ListItem>
                                                <asp:ListItem Value="4" text="Brazil"></asp:ListItem>
                                                <asp:ListItem Value="5" text="France"></asp:ListItem>
                                                <asp:ListItem Value="6" text=" Germany"></asp:ListItem>
                                                <asp:ListItem Value="7" text="Italy"></asp:ListItem>
                                                <asp:ListItem Value="7" text=" Spain"></asp:ListItem>
                                                <asp:ListItem Value="8" text="Russia"></asp:ListItem>
                                                <asp:ListItem Value="9" text="China"></asp:ListItem>
                                                <asp:ListItem Value="10" text="Mexico"></asp:ListItem>
                                                <asp:ListItem Value="11" text="Australia"></asp:ListItem>
                                                <asp:ListItem Value="12" text="South Africa"></asp:ListItem>
                                                <asp:ListItem Value="13" text="Singapore"></asp:ListItem>
                                                <asp:ListItem Value="14" text="Vietnam"></asp:ListItem>
                                                <asp:ListItem Value="15" text="Turkey"></asp:ListItem>
                                                <asp:ListItem Value="16" text="Thailand"></asp:ListItem>
                                                 <asp:ListItem Value="17" text="Malaysia"></asp:ListItem>
                                                 <asp:ListItem Value="18" text="Indonesia"></asp:ListItem>
                                                    <asp:ListItem Value="19" text="Singapore"></asp:ListItem>
                                                 <asp:ListItem Value="20" text="Saudi Arabia"></asp:ListItem>
                                                 <asp:ListItem Value="21" text="Philippines"></asp:ListItem>
                                                  <asp:ListItem Value="22" text="Israel"></asp:ListItem>
                                                 <asp:ListItem Value="23" text="Greece"></asp:ListItem>
                                                  </asp:DropDownList>
                                            <label for="ddlcountry" class="custom-label">Country</label>
                                            <asp:RequiredFieldValidator ID="RequiredFieldValidator1" runat="server" ErrorMessage="Contry is required" ForeColor="Red"  Display="Dynamic" SetFocusOnError="true"
                                                   Font-Size="Small"  InitialValue="0" ControlToValidate="ddlcountry"></asp:RequiredFieldValidator>
                                        </div>
                                    </div>                               
                                    <div class="col-10 mx-auto">
                                        <div class="form-floating mb-3">
                                            <asp:TextBox ID="txtstate" runat="server" CssClass="form-control" placeholder="State" required ></asp:TextBox>
                                            <label for="txtstate">State</label>
                                        </div>
                                    </div>         
                            
                                    <div class="col-10 mx-auto">
                                        <div class="form-floating mb-3">
                                            <asp:TextBox ID="txtAddress" runat="server" CssClass="form-control" TextMode="MultiLine" placeholder="Address" required ></asp:TextBox>
                                            <label for="txtAddress">Address</label>
                                        </div>
                                    </div>
                                </div>
                                <div class="row">
                                    <div class="col-10 mx-auto">
                                        <asp:Button ID="btnRegister" runat="server" CssClass="btn btn-secondary w-100 py-3" Text="Register" OnClick="btnRegister_Click"/>
                                        <span><a href="..\Employer\employlogin.aspx" class="link-danger"> Already Registered? Click Here..</a></span>
                                    </div>
                                </div>                           </div>
                        </div>
                    </div>
    </section>


</asp:Content>
