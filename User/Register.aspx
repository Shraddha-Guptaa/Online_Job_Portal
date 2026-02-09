<%@ Page Title="" Language="C#" MasterPageFile="~/User/usermaster.Master" AutoEventWireup="true" CodeBehind="Register.aspx.cs" Inherits="Online_Job_Portal.User.Register" %>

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
                <div></div>
                <div></div>
                <h2 class="text-center mb-5 mt-2 wow fadeInUp" data-wow-delay="0.1s">Register User</h2>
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
                                    <asp:TextBox ID="txtUsername" runat="server" CssClass="form-control" placeholder="Username" required></asp:TextBox>
                                    <label for="txtUsername">Username</label>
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
                                    <asp:TextBox ID="txtConfirmPassword" runat="server" CssClass="form-control" placeholder="Confirm Password" TextMode="Password" required></asp:TextBox>
                                    <label for="txtConfirmPassword">Confirm Password</label>
                                    <asp:CompareValidator ID="CompareValidator1" runat="server" ErrorMessage="Password does not match"
                                        ControlToCompare="txtPassword" ControlToValidate="txtConfirmPassword" ForeColor="Red" Display="Dynamic" SetFocusOnError="true"
                                        Font-Size="Small"></asp:CompareValidator>
                                </div>
                            </div>
                        </div>
                        <div class="col-10 mx-auto">
                            <h6>Personal Information</h6>
                        </div>
                        <div class="row justify-content-center">
                            <div class="col-5">
                                <div class="form-floating mb-3">
                                    <asp:TextBox ID="txtName" runat="server" CssClass="form-control" placeholder="Name" required></asp:TextBox>
                                    <label for="txtName">FullName</label>
                                    <asp:RegularExpressionValidator ID="RegularExpressionValidator1" runat="server" ErrorMessage="Name must be in characters." ForeColor="Red" Display="Dynamic" SetFocusOnError="true"
                                        Font-Size="Small" ValidationExpression="^[a-zA-Z\s]+$" ControlToValidate="txtName"></asp:RegularExpressionValidator>
                                </div>
                            </div>

                            <div class="col-5">
                                <div class="form-floating mb-3">
                                    <asp:TextBox ID="txtMobile" runat="server" CssClass="form-control" placeholder="Mobile" required></asp:TextBox>
                                    <label for="txtMobile">Mobile</label>
                                    <asp:RegularExpressionValidator ID="RegularExpressionValidator2" runat="server" ErrorMessage="Mobile No.Must have 10 digits.." ForeColor="Red" Display="Dynamic" SetFocusOnError="true"
                                        Font-Size="Small" ValidationExpression="^[0-9]{10}$" ControlToValidate="txtMobile"></asp:RegularExpressionValidator>
                                </div>
                            </div>
                        </div>
                        <div class="row justify-content-center">
                            <div class="col-5 ">
                                <div class="form-floating ps-0 mb-3">
                                    <%--                                            <asp:TextBox ID="Txtcountry" runat="server" Type="dropdown" CssClass="form-control" placeholder="Country" required></asp:TextBox>--%>
                                    <asp:DropDownList ID="ddlcountry" runat="server" CssClass="form-select" aria-label="Country">
                                        <%--CssClass="form-control" BackColor="White">--%>
                                        <asp:ListItem Value="0" Text=""></asp:ListItem>
                                        <asp:ListItem Value="1" Text="India">India</asp:ListItem>
                                        <asp:ListItem Value="2" Text="United States"></asp:ListItem>
                                        <asp:ListItem Value="3" Text="Canada"></asp:ListItem>
                                        <asp:ListItem Value="4" Text="Brazil"></asp:ListItem>
                                        <asp:ListItem Value="5" Text="France"></asp:ListItem>
                                        <asp:ListItem Value="6" Text=" Germany"></asp:ListItem>
                                        <asp:ListItem Value="7" Text="Italy"></asp:ListItem>
                                        <asp:ListItem Value="7" Text=" Spain"></asp:ListItem>
                                        <asp:ListItem Value="8" Text="Russia"></asp:ListItem>
                                        <asp:ListItem Value="9" Text="China"></asp:ListItem>
                                        <asp:ListItem Value="10" Text="Mexico"></asp:ListItem>
                                        <asp:ListItem Value="11" Text="Australia"></asp:ListItem>
                                        <asp:ListItem Value="12" Text="South Africa"></asp:ListItem>
                                        <asp:ListItem Value="13" Text="Singapore"></asp:ListItem>
                                        <asp:ListItem Value="14" Text="Vietnam"></asp:ListItem>
                                        <asp:ListItem Value="15" Text="Turkey"></asp:ListItem>
                                        <asp:ListItem Value="16" Text="Thailand"></asp:ListItem>
                                        <asp:ListItem Value="17" Text="Malaysia"></asp:ListItem>
                                        <asp:ListItem Value="18" Text="Indonesia"></asp:ListItem>
                                        <asp:ListItem Value="19" Text="Singapore"></asp:ListItem>
                                        <asp:ListItem Value="20" Text="Saudi Arabia"></asp:ListItem>
                                        <asp:ListItem Value="21" Text="Philippines"></asp:ListItem>
                                        <asp:ListItem Value="22" Text="Israel"></asp:ListItem>
                                        <asp:ListItem Value="23" Text="Greece"></asp:ListItem>
                                    </asp:DropDownList>
                                    <label for="ddlcountry" class="custom-label">Country</label>
                                    <asp:RequiredFieldValidator ID="RequiredFieldValidator1" runat="server" ErrorMessage="Contry is required" ForeColor="Red" Display="Dynamic" SetFocusOnError="true"
                                        Font-Size="Small" InitialValue="0" ControlToValidate="ddlcountry"></asp:RequiredFieldValidator>
                                </div>
                            </div>


                            <div class="col-5">
                                <div class="form-floating mb-3">
                                    <asp:TextBox ID="txtstate" runat="server" CssClass="form-control" placeholder="State" required></asp:TextBox>
                                    <label for="txtstate">State</label>
                                </div>
                            </div>
                        </div>
                        <div class="row">
                            <div class="col-10 mx-auto">
                                <div class="form-floating mb-3">
                                    <asp:TextBox ID="txtAddress" runat="server" CssClass="form-control" TextMode="MultiLine" placeholder="Address" required></asp:TextBox>
                                    <label for="txtAddress">Address</label>
                                </div>
                            </div>
                                                
                        </div>
                        
                            <div class="col-10 mx-auto">
                                <h6>Educational information</h6>
                            </div>
                        <div class="row justify-content-center">
                            <div class="col-5">
                                <div class="form-floating mb-3">
                                    <asp:TextBox ID="txttenth" runat="server" CssClass="form-control" placeholder="Xth Score" required></asp:TextBox>
                                    <label for="txttenth">Xth Score</label>
                                    <asp:RegularExpressionValidator ID="RegularExpressionValidator3" runat="server" ErrorMessage="Score Must in Be in Percentage" ForeColor="Red" Display="Dynamic" SetFocusOnError="true"
                                        Font-Size="Small" ValidationExpression="^(100\.00|100\.0|100)|([0-9]{1,2}){0,1}(\.[0-9]{1,2}){0,1}$" ControlToValidate="txttenth"></asp:RegularExpressionValidator>
                                </div>
                            </div>

                            <div class="col-5">
                                <div class="form-floating mb-3">
                                    <asp:TextBox ID="txttwelth" runat="server" CssClass="form-control" placeholder="XIIth Score" required></asp:TextBox>
                                    <label for="txttwelth">XIIth Score</label>
                                    <asp:RegularExpressionValidator ID="RegularExpressionValidator4" runat="server" ErrorMessage="Score Must in Be in Percentage" ForeColor="Red" Display="Dynamic" SetFocusOnError="true"
                                        Font-Size="Small" ValidationExpression="^(100\.00|100\.0|100)|([0-9]{1,2}){0,1}(\.[0-9]{1,2}){0,1}$" ControlToValidate="txttwelth"></asp:RegularExpressionValidator>
                                </div>
                            </div>
                        </div>
                        <div class="row justify-content-center">
                            <div class="col-5">
                                <div class="form-floating mb-3">
                                    <asp:TextBox ID="txtug" runat="server" CssClass="form-control" placeholder="Graduation Score" required></asp:TextBox>
                                    <label for="txtug">Graduation Score</label>
                                    <asp:RegularExpressionValidator ID="RegularExpressionValidator5" runat="server" ErrorMessage="Score Must in Be in Percentage" ForeColor="Red" Display="Dynamic" SetFocusOnError="true"
                                        Font-Size="Small" ValidationExpression="^(100\.00|100\.0|100)|([0-9]{1,2}){0,1}(\.[0-9]{1,2}){0,1}$" ControlToValidate="txtug"></asp:RegularExpressionValidator>
                                </div>
                            </div>

                            <div class="col-5">
                                <div class="form-floating mb-3">
                                    <asp:TextBox ID="txtpg" runat="server" CssClass="form-control" placeholder="Post Graduation Score" required></asp:TextBox>
                                    <label for="txtpg">Post Graduation Score</label>
                                    <asp:RegularExpressionValidator ID="RegularExpressionValidator6" runat="server" ErrorMessage="Score Must in Be in Percentage" ForeColor="Red" Display="Dynamic" SetFocusOnError="true"
                                        Font-Size="Small" ValidationExpression="^(100\.00|100\.0|100)|([0-9]{1,2}){0,1}(\.[0-9]{1,2}){0,1}$" ControlToValidate="txtpg"></asp:RegularExpressionValidator>
                                </div>
                            </div>
                        </div>
                        <div class="row justify-content-center">
                            <div class="col-5">
                                <div class="form-floating mb-3">
                                    <asp:TextBox ID="txtExperience" runat="server" CssClass="form-control" placeholder="txtExperience" required></asp:TextBox>
                                    <label for="txtExperience">Experience</label>
                                    <asp:RegularExpressionValidator ID="RegularExpressionValidator7" runat="server" ErrorMessage="Experience must be in numbers." ForeColor="Red" Display="Dynamic" SetFocusOnError="true"
                                        Font-Size="Small" ValidationExpression="^(100\.00|100\.0|100)|([0-9]{1,2}){0,1}(\.[0-9]{1,2}){0,1}$" ControlToValidate="txtExperience"></asp:RegularExpressionValidator>
                                </div>
                            </div>

                            <div class="col-5">
                                <div class="form-floating mb-3">
                                    <asp:FileUpload ID="fileres" runat="server"  CssClass="form-control" required />
                                    <label for="fileres" >Resume</label>
                                </div>
                            </div>
                        </div>
                        <div class="row">
                        <div class="col-10 mx-auto">
                            <div class="form-floating mb-3">
                                <asp:TextBox ID="txtProject" runat="server" CssClass="form-control" TextMode="MultiLine" placeholder="txtProject" required></asp:TextBox>
                                <label for="txtProject">Project</label>
                                <asp:RegularExpressionValidator ID="RegularExpressionValidator9" runat="server" ErrorMessage="Project must be in characters." ForeColor="Red" Display="Dynamic" SetFocusOnError="true"
                                    Font-Size="Small" ValidationExpression="^[a-zA-Z\s]+$" ControlToValidate="txtProject"></asp:RegularExpressionValidator>
                            </div>
                        </div>
                            </div>
                         <div class="row ">
                        <div class="col-10 mx-auto">
                            <div class="form-floating mb-3">
                                <asp:TextBox ID="txtwhy" runat="server" CssClass="form-control" TextMode="MultiLine" placeholder="txtwhy" required></asp:TextBox>
                                <label for="txtwhy">Summarize: Why Should We hire You ?</label>
                                <asp:RegularExpressionValidator ID="RegularExpressionValidator8" runat="server" ErrorMessage="Summary must be in characters." ForeColor="Red" Display="Dynamic" SetFocusOnError="true"
                                    Font-Size="Small" ValidationExpression="^[a-zA-Z\s]+$" ControlToValidate="txtwhy"></asp:RegularExpressionValidator>
                            </div>
                        </div>
                            </div>

























                        <div class="row">
                            <div class="col-10 mx-auto">
                                <asp:Button ID="btnRegister" runat="server" CssClass="btn btn-secondary w-100 py-3" Text="Register" OnClick="btnRegister_Click" />
                                <span><a href="../user/login.aspx" class="link-danger">Already Registered? Click Here..</a></span>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
    </section>
</asp:Content>


