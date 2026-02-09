<%@ Page Title="" Language="C#" MasterPageFile="~/User/usermaster.Master" AutoEventWireup="true" CodeBehind="search.aspx.cs" Inherits="Online_Job_Portal.User.search" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">


       <!-- Search Start -->
 
        <div class="container-fluid bg-secondary mb-5 wow fadeIn" data-wow-delay="0.1s" style="padding: 35px;">
            <div class="container">
                                                    <h1 class="text-center text-white mb-5 wow fadeInUp" data-wow-delay="0.1s">Search For Jobs</h1>

                <div class="row g-2">
                    <div class="col-md-10">
                        <div class="row g-2">
                            <div class="col-md-4">
                                <%--<input type="text" class="form-control border-0" placeholder="Keyword" />--%>
                                <%--                                <asp:textbox id="txtkeyword" runat="server" placeholder="Keyword"   CssClass="form-control border-0" ></asp:textbox>--%>
                                <asp:DropDownList ID="ddlexperience" runat="server" placeholder="Experience level" OnSelectedIndexChanged="ddlexperience_SelectedIndexChanged" CssClass="form-select border-0">
                                    <asp:ListItem Text="Experience Level" Value="0"></asp:ListItem>
                                    <asp:ListItem Text="Entry Level" Value="1"></asp:ListItem>
                                    <asp:ListItem Text="Internships" Value="2"></asp:ListItem>
                                    <asp:ListItem Text="Intermediate Level" Value="3"></asp:ListItem>
                                    <asp:ListItem Text="Associate" Value="4"></asp:ListItem>
                                    <asp:ListItem Text="Mid-Senior Level" Value="5"></asp:ListItem>
                                    <asp:ListItem Text="Director" Value="6"></asp:ListItem>
                                    <asp:ListItem Text="Executive" Value="7"></asp:ListItem>
                                </asp:DropDownList>
                            </div>
                            <div class="col-md-4">
                                <asp:DropDownList ID="ddlcate" runat="server"  OnSelectedIndexChanged="ddlcate_SelectedIndexChanged" placeholder="Category" CssClass="form-select border-0">
                                    <asp:ListItem Text="Category" Value="0"></asp:ListItem>
                                    <asp:ListItem Text="Design & Creative" Value="1"></asp:ListItem>
                                    <asp:ListItem Text="Marketing" Value="2"></asp:ListItem>
                                    <asp:ListItem Text="Customer Service" Value="3"></asp:ListItem>
                                    <asp:ListItem Text="Project Management" Value="4"></asp:ListItem>
                                    <asp:ListItem Text="Human Resource" Value="5"></asp:ListItem>
                                    <asp:ListItem Text="Business Development" Value="6"></asp:ListItem>
                                    <asp:ListItem Text="Sales & Communication" Value="7"></asp:ListItem>
                                    <asp:ListItem Text="Teaching & Education" Value="8"></asp:ListItem>
                                </asp:DropDownList>
                            </div>
                            <div class="col-md-4">

                                <asp:DropDownList ID="ddllocation" runat="server" placeholder="Location" OnSelectedIndexChanged="ddllocation_SelectedIndexChanged" CssClass="form-select border-0">
                                    <asp:ListItem Text="Location" Value="0"></asp:ListItem>
                                    <asp:ListItem Text="Bengaluru" Value="1"></asp:ListItem>
                                    <asp:ListItem Text="Mumbai" Value="2"></asp:ListItem>
                                    <asp:ListItem Text="Hyderabad" Value="3"></asp:ListItem>
                                    <asp:ListItem Text="Pune" Value="4"></asp:ListItem>
                                    <asp:ListItem Text="Gurugram" Value="5"></asp:ListItem>
                                    <asp:ListItem Text="Chennai" Value="6"></asp:ListItem>
                                    <asp:ListItem Text="Noida" Value="7"></asp:ListItem>
                                    <asp:ListItem Text="Delhi" Value="8"></asp:ListItem>
                                    <asp:ListItem Text="Chandigarh" Value="9"></asp:ListItem>
                                    <asp:ListItem Text="Ahmedabad" Value="10"></asp:ListItem>
                                </asp:DropDownList>

                            </div>
                        </div>
                    </div>
                    <div class="col-md-2">
                        <%--                        <button class="btn btn-dark border-0 w-100">Search</button>--%>
                        <asp:Button ID="Btnsearch" runat="server" Text="Search" OnClick="Btnsearch_Click" CssClass="btn btn-dark border-0 w-100" />
                    </div>
                </div>
                </div></div>
        <div class="container-xxl p-5 m-5 ">
            <div class="container">
                <div class="tab-content">
                    <div id="tab-1" class="tab-pane fade show p-0 active ">

                        <asp:DataList ID="DataList1" runat="server" CssClass="mx-auto" Width="100%" DataKeyField="jobid">
                            <ItemTemplate>
                                <div class="job-item p-4 mb-4">
                                    <div class="row g-4">
                                        <div class="col-sm-12 col-md-8 d-flex align-content-lg-center">
                                            <a href="Jobdetail.aspx?id=<%# Eval("jobid") %>"></a>
                                            <img class="flex-shrink-0 img-fluid border rounded" src='<%# Eval("CompanyLogo") %>' alt="" style="width: 80px; height: 80px;" />
                                            <div class="text-start ps-4">
                                                <h5 class="mb-3"><%# Eval("JobTitle") %></h5>
                                                <span class="text-truncate me-3"><i class="fa fa-map-marker-alt text-secondary me-2"></i><%# Eval("JobLocation")%></span>
                                                <span class="text-truncate me-3"><i class="far fa-clock text-secondary me-2"></i><%# Eval("JobType")%></span>
                                                <span class="text-truncate me-0"><i class="far fa-money-bill-alt text-secondary me-2"></i><%# Eval("currency")+" "+Eval("salary")%></span>
                                            </div>
                                        </div>
                                        <div class="col-sm-12 col-md-4 d-flex flex-column align-items-start align-items-md-end justify-content-center">
                                            <div class="d-flex mb-3">
                                                <a class="btn btn-light btn-square me-3" href="Jobdetail.aspx"><i class="far fa-heart text-secondary"></i></a>
                                                <asp:Button ID="Btn_apply" class="btn btn-secondary" runat="server" CommandArgument='<%# Eval("jobid") %>' Text="ApplyNow" OnClick="Btn_apply_Click"/>
                                            </div>
                                            <small class="text-truncate"><i class="far fa-calendar-alt text-secondary me-2"></i><%# Eval("Lastdate","{0:dd/MM/yyyy}")%></small>
                                        </div>
                                    </div>
                                </div>
                            </ItemTemplate>
                        </asp:DataList>
                    </div>
                </div>
            </div>
        </div>
        <!-- Search End -->
       <div class="row justify-content-center">
                 <div class="col-12 mx-auto text-center p-0">
                                    <asp:Label ID="lblmsg" runat="server" Font-Size="Large" Visible="false"></asp:Label>
                                </div>
           </div>




   






</asp:Content>
