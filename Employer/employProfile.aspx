<%@ Page Title="" Language="C#" MasterPageFile="~/Employer/employmaster.Master" AutoEventWireup="true" CodeBehind="employProfile.aspx.cs" Inherits="Online_Job_Portal.Employer.employProfile" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">

    <div class="container-xxl alert alert-success">
        <div class="container pt-5 mx-auto">
            <h2 class=" text-black animated text-center slideInDown">Employer Profile</h2>



            <div class="card-body col-8 mx-auto shadow  alert-light active px-3">
                <div class=" row p-2 mx-auto col-12">

                    <div class="col-4">
                        <asp:Image ID="imgprofile" runat="server" Height="150px" Width="150px" src="..\Assests\img\profilelogo.png" />
                    </div>
                    <div class="col-7  pe-5 pt-5">
                        <i class=" link-secondary bi bi-person-fill"></i>
                        <asp:Label ID="lblUsername" runat="server" Font-Bold="true" ForeColor="Black" Text="Username :"></asp:Label>
                        <div class="row col-10">
                            <div class="col-8">
                                <i class=" link-secondary bi bi-geo-alt-fill"></i>
                                <asp:Label ID="lblcountry" runat="server" Font-Bold="true" ForeColor="Black" Text="Country :"></asp:Label>
                            </div>
                        </div>

                    </div>
                    <div class="row p-1 mx-auto">
                        <div class="col-6">
                            <asp:Label ID="lblname" runat="server" Font-Bold="true" ForeColor="Black" Text="Full Name"></asp:Label>

                            <asp:TextBox ID="txtname" runat="server" CssClass="form-control" Enabled="false"></asp:TextBox>
                            <asp:RegularExpressionValidator ID="RegularExpressionValidator1" runat="server" ErrorMessage="Name must be in characters." ForeColor="Red" Display="Dynamic" SetFocusOnError="true"
                                Font-Size="Small" ValidationExpression="^[a-zA-Z\s]+$" ControlToValidate="txtname"></asp:RegularExpressionValidator>
                        </div>

                        <div class="col-6">
                            <asp:Label ID="lblemail" runat="server" CssClass=" text-center" Font-Bold="true" ForeColor="Black" Text="E-mail"></asp:Label>

                            <asp:TextBox ID="txtemail" runat="server" Enabled="false" CssClass="form-control"></asp:TextBox>
                        </div>
                    </div>

                    <div class="row p-2 mx-auto">
                        <div class="col-6">
                            <asp:Label ID="lblMobile" runat="server" Font-Bold="true" ForeColor="Black" Text="Mobile No."></asp:Label>
                            <asp:TextBox ID="txtmobile" runat="server" Enabled="false" CssClass="form-control"></asp:TextBox>
                            <asp:RegularExpressionValidator ID="RegularExpressionValidator2" runat="server" ErrorMessage="Mobile No.Must have 10 digits.." ForeColor="Red" Display="Dynamic" SetFocusOnError="true"
                                Font-Size="Small" ValidationExpression="^[0-9]{10}$" ControlToValidate="txtmobile"></asp:RegularExpressionValidator>
                        </div>

                        <div class="col-6">
                            <asp:Label ID="lbladdress" runat="server" Font-Bold="true" ForeColor="Black" Text="Address"></asp:Label>

                            <asp:TextBox ID="txtaddress" runat="server" Enabled="false" TextMode="MultiLine" CssClass="form-control"></asp:TextBox>

                        </div>
                    </div>
                    <div class="row p-2 mx-auto">
                        <div class="col-6">
                            <asp:Label ID="lblcomapny" runat="server" Font-Bold="true" ForeColor="Black" Text="Company"></asp:Label>

                            <asp:TextBox ID="txtcompany" runat="server" Enabled="false" CssClass="form-control"></asp:TextBox>
                            <%--                            <asp:HyperLink ID="hyresume" runat="server" ImageUrl="~/Assests/img/img1.jpg" ImageHeight="20px" ImageWidth="20px" ></asp:HyperLink>--%>
                        </div>
                       
                    </div>
                  
                    <div class="row mt-5 justify-content-end">
                        <div class="col-3">
                            <asp:Button ID="BtnUpdate" OnClick="BtnUpdate_Click" runat="server"  Visible="false" Text="Update" CssClass="btn btn-outline-warning h-100 w-100" />
                        </div>
                        <div class="col-3">
                            <asp:Button ID="Btncancel" OnClick="Btncancel_Click"  runat="server" Visible="false" Text="Cancel" CssClass="btn btn-outline-secondary h-100 w-100" />

                            <asp:Button ID="Btnedit" runat="server" OnClick="Btnedit_Click" Text="Edit" CssClass="btn btn-outline-danger h-100 w-100" />


                        </div>
                    </div>
                </div>
            
            </div>
            

                        <div class="card-body col-10 mb-5 mt-5 m-auto shadow alert-light active px-3">
                <h4 class=" text-black animated  text-center">Job Posted</h4>
                <asp:GridView ID="gvprofile" runat="server" AutoGenerateColumns="false" Height="100%" Font-Bold="true" ForeColor="Black" Width="100%" CssClass=" row-cols-lg-auto  table">
                    <Columns>
                        <asp:TemplateField HeaderText="Sr. No.">
                            <ItemTemplate>
                                <asp:Label ID="lblsrno" runat="server" Text='<%#Container.DataItemIndex+1%>'></asp:Label>
                                <asp:Label ID="lbluserid" runat="server" Text='<%# Bind("jobid") %>' Visible="false"></asp:Label>
                            </ItemTemplate>
                        </asp:TemplateField>
                        <asp:TemplateField HeaderText="Job Title">
                            <ItemTemplate>
                                <asp:Label ID="lbljd" runat="server" Text='<%# Bind("JobTitle") %>'></asp:Label>
                            </ItemTemplate>
                        </asp:TemplateField>
                        <asp:TemplateField HeaderText="Application Date">
                            <ItemTemplate>
                                <asp:Label ID="lbldate" runat="server" Text='<%# Eval("Todaydate","{0:dd/MM/yyyy}") %>'></asp:Label>
                            </ItemTemplate>
                        </asp:TemplateField>
                          <asp:TemplateField HeaderText="Job Status">
                            <ItemTemplate>
                                <asp:Label ID="lblapprove" runat="server" Text='<%# Bind("status") %>'></asp:Label>
                            </ItemTemplate>
                        </asp:TemplateField>

                    </Columns>
                </asp:GridView>
                            </div>
       </div> 
        </div>
</asp:Content>


