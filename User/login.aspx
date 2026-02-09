<%@ Page Title="" Language="C#" MasterPageFile="~/User/usermaster.Master" AutoEventWireup="true" CodeBehind="login.aspx.cs" Inherits="Online_Job_Portal.User.login" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">

    <section>
         <div class="container-xxl m-auto">
             <div class="container mb-auto">
                 <div></div>
                 <div></div>
                 <h2 class="text-center mt-3 wow fadeInUp"  data-wow-delay="0.1s">User Login</h2>
                 <div class="row justify-content-center">
                 <div class="col-12 mx-auto text-center p-4">
                                    <asp:Label ID="lblMsg" runat="server" Visible="false"></asp:Label>
                                </div>
                    </div>
                    <div class="col-10 mx-auto mb-5">
                        <div class="wow fadeInUp mb-5 mb-5" data-wow-delay="0.5s">
                                 <div class="row justify-content-center">
                                    <div class="col-6">
                                        <div class="form-floating mb-3">
                                          <%--  <asp:Label ID="lbluser" runat="server" Text="Username" CssClass="alert-light" ForeColor="Black" ></asp:Label>--%>
                                            <asp:TextBox ID="txtUsername" runat="server" CssClass="form-control" placeholder="Username" required ></asp:TextBox>
                                            <label for="txtUsername">Username</label>
                                        </div>
                                    </div>
                                     </div>
                          <%--  <div class="row justify-content-center">
                               <div class="col-6">
                                        <div class="form-floating mb-3">
                                            <asp:TextBox ID="txtEmail" runat="server" CssClass="form-control" placeholder="Email" TextMode="Email" required></asp:TextBox>
                                            <label for="txtEmail">Email</label>
                                        </div>
                                    </div>
                                </div>--%>
                           
                                <div class="row justify-content-center">
                                    <div class="col-6">
                                        <div class="form-floating mb-3"> 
                                            <asp:TextBox ID="txtPassword" runat="server" CssClass="form-control" placeholder="Password" TextMode="Password" required></asp:TextBox>
                                            <label for="txtPassword">Password</label>
                                        </div>
                                    </div>
                                </div>
                            <div class="row">
                                    <div class="col-6 mx-auto">
                                        <asp:Button ID="btnlogin" runat="server" CssClass="btn btn-secondary w-100 py-3" Text="login" OnClick="btnlogin_Click" />
                                        <span><a href="../user/Register.aspx" class="link-danger"> New User? Click Here..</a></span>
                                    </div>
                                </div>        
                            </div>
                        </div>
                    </div>
             </div>
    </section>
</asp:Content>
