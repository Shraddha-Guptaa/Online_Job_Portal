<%@ Page Title="" Language="C#" MasterPageFile="~/Employer/employmaster.Master" AutoEventWireup="true" CodeBehind="employlogin.aspx.cs" Inherits="Online_Job_Portal.Employer.employlogin" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">

      <section>
         <div class="container-xxl">
             <div class="container">
                 <div></div>
                 <div></div>
                 <h2 class="text-center mt-3 wow fadeInUp" data-wow-delay="0.1s">Employer Login</h2>
                 <div class="row justify-content-center">
                 <div class="col-12 mx-auto text-center p-4">
                                    <asp:Label ID="lblMsg" runat="server" Visible="false"></asp:Label>
                                </div>
                    </div>
                    <div class="col-10 mx-auto">
                        <div class="wow fadeInUp" data-wow-delay="0.5s">
                             <%--<div class="row justify-content-center">
                                    <div class="col-6">
                                        <div class="form-floating mb-3">
                                            <asp:TextBox ID="txtUsername" runat="server" CssClass="form-control" placeholder="Username" required ></asp:TextBox>
                                            <label for="txtUsername">Username</label>
                                        </div>
                                    </div>
                                     </div>--%>
                            <div class="row justify-content-center">
                               <div class="col-6">
                                        <div class="form-floating mb-3">
                                            <asp:TextBox ID="txtEmail" runat="server" CssClass="form-control" placeholder="Email" TextMode="Email" required></asp:TextBox>
                                            <label for="txtEmail">Email</label>
                                        </div>
                                    </div>
                                </div>
                           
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
                                        <span><a href="..\Employer\employReg.aspx" class="link-danger"> New User? Click Here..</a></span>
                                    </div>
                                </div>        
                            </div>
                       
                    </div>
             </div>
             </div>
    </section>
</asp:Content>
