<%@ Page Title="" Language="C#" MasterPageFile="~/User/usermaster.Master" AutoEventWireup="true" CodeBehind="Jobdetail.aspx.cs" Inherits="Online_Job_Portal.User.Jobdetail" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <asp:ScriptManager ID="sciptmanager1" runat="server" ></asp:ScriptManager>
    <div class="container-xxl bg-white p-0">

        <!-- Header End -->
        <div class="container-xxl py-5 bg-dark page-header mb-5">
            <div class="container my-5 pt-5 pb-4">
                <h1 class="display-3 text-white mb-3 animated slideInDown">Job Detail</h1>
                <nav aria-label="breadcrumb">
                    <ol class="breadcrumb text-uppercase">
                        <li class="breadcrumb-item"><a href="#">Home</a></li>
                        <li class="breadcrumb-item"><a href="#">Pages</a></li>
                        <li class="breadcrumb-item text-white active" aria-current="page">Job Detail</li>
                    </ol>
                </nav>
            </div>
        </div>
        <!-- Header End -->


        <!-- Job Detail Start -->
     <div class="tab-content">
        <asp:DataList ID="DATALst" runat="server"  Width="100%" DataKeyField="jobid">
            <ItemTemplate>
        <div class="container-xxl py-5 wow fadeInUp" data-wow-delay="0.1s">
            <div class="container">
                <div class="row gy-5 gx-4">
                    <div class="col-lg-8">
                        <div class="d-flex align-items-center mb-5">
                            
                            <a href="Jobdetail.aspx?id=<%# Eval("jobid") %>"></a>
                            <img class="flex-shrink-0 img-fluid border rounded" src='<%# Eval("CompanyLogo") %>'; alt="" style="width: 80px; height: 80px" />
                            <div class="text-start ps-4">
                                <h3 class="mb-3"><%# Eval("jobtitle") %></h3>
                                <span class="text-truncate me-3"><i class="fa fa-map-marker-alt text-secondary me-2"></i><%# Eval("Joblocation") %></span>
                                <span class="text-truncate me-3"><i class="far fa-clock text-secondary me-2"></i><%# Eval("JobType") %></span>
                                <span class="text-truncate me-0"><i class="far fa-money-bill-alt text-secondary me-2"></i><%# Eval("currency")+" "+Eval("salary") %></span>
                            </div>
                        </div>
                        <div class="row d-inline mb-3">
                        <h6 class="d-inline">Experience Level :</h6><span class="d-inline"><%# Eval("ExperienceLevel") %></span>
                        </div>
                        <div class="mb-5">
                            <h4 class="mb-3">Job description</h4>
                            <p><%# Eval("JobDescription") %></p>
                            <h4 class="mb-3">Responsibility</h4>
                            <p><%# Eval("Responsibility") %></p>
                           <h4 class="mb-3">Requirements</h4>
                            <p><%# Eval("Requirement") %></p>
                            <%--<ul class="list-unstyled">
                                <li><i class="fa fa-angle-right text-secondary me-2"></i>Dolor justo tempor duo ipsum accusam</li>
                                <li><i class="fa fa-angle-right text-secondary me-2"></i>Elitr stet dolor vero clita labore gubergren</li>
                                <li><i class="fa fa-angle-right text-secondary me-2"></i>Rebum vero dolores dolores elitr</li>
                                <li><i class="fa fa-angle-right text-secondary me-2"></i>Est voluptua et sanctus at sanctus erat</li>
                                <li><i class="fa fa-angle-right text-secondary me-2"></i>Diam diam stet erat no est est</li>
                            </ul>--%>
                           
                            <asp:label ID="lblquali" runat="server" Text="Qualifications" Font-Bold="true" ForeColor="#333333" Font-Size="X-Large" cssclass="mb-3"
                                Visible='<%# Eval("Qualification").ToString()!=""%>'>

                            </asp:label>
                            <p><%# Eval("Qualification") %></p>
                            
                           <%-- <ul class="list-unstyled">
                                secondary
                                <li><i class="fa fa-angle-right text-secondary me-2"></i>Dolor justo tempor duo ipsum accusam</li>
                                <li><i class="fa fa-angle-right text-secondary me-2"></i>Elitr stet dolor vero clita labore gubergren</li>
                                <li><i class="fa fa-angle-right text-secondary me-2"></i>Rebum vero dolores dolores elitr</li>
                                <li><i class="fa fa-angle-right text-secondary me-2"></i>Est voluptua et sanctus at sanctus erat</li>
                                <li><i class="fa fa-angle-right text-secondary me-2"></i>Diam diam stet erat no est est</li>
                            </ul>--%>
                        </div>

                        <div class="">
                            <h4 class="mb-4">Apply For The Job</h4>
                            <form>
                                <div class="row g-3">
                                    <div class="col-12 col-sm-6">
                                        <asp:Label ID="lblname" Text="Name" BackColor="White" Font-Bold="true" runat="server" ></asp:Label>
                                       <asp:TextBox ID="txtname" runat="server" class="form-control" placeholder="Your Name" required></asp:TextBox>
                                    </div>
                                    <div class="col-12 col-sm-6">
                                 <asp:Label ID="lblemail" runat="server" BackColor="White" Font-Bold="true" Text="Email" ></asp:Label>
                                       <asp:TextBox ID="txtemail" runat="server"  TextMode="Email" class="form-control" placeholder="Your Email" required></asp:TextBox>
                                                                      </div>
                                    <div class="col-12 col-sm-6">
                                         <asp:Label ID="lblport" runat="server" BackColor="White" Font-Bold="true" Text="Portfolio" ></asp:Label>
                                       <asp:TextBox ID="txtport" runat="server"  TextMode="Url" class="form-control" placeholder="Your Portfolio website" required></asp:TextBox>
                                        
                                    </div>
                                   
                                    <div class="col-12 col-sm-6">
                                    <asp:Label ID="lblresume" runat="server" BackColor="White" Font-Bold="true" Text="Resume" ></asp:Label>                                       
                                        <asp:FileUpload ID="file" runat="server"  class="form-control bg-white" required/>                                  
                                        </div>
                                    <div class="col-12">
                                        <asp:Label ID="lblcover" runat="server" BackColor="White" Font-Bold="true" Text="Coverletter" ></asp:Label>
                                       <asp:TextBox ID="txtcover" runat="server"  TextMode="MultiLine" class="form-control" placeholder="Write Coverletter" required></asp:TextBox>
                                        
                                    </div>
                                    <div class="col-12">
<%--                                        <button class="btn btn-secondary w-100"  type="submit">Apply Now</button>--%>
                                        <asp:Button ID="BtnApply" OnClick="BtnApply_Click" runat="server" Text="Apply Now" CssClass="btn btn-secondary w-100" />
                                    </div>
                                </div>
                            </form>
                        </div>
                    </div>

                    <div class="col-lg-4">
                        <div class="bg-light rounded p-5 mb-4 wow slideInUp" data-wow-delay="0.1s">
                            <h4 class="mb-4">Job Summery</h4>
                            <p><i class="fa fa-angle-right text-secondary me-2"></i>Published On:<%# Eval(" Todaydate","{0:dd/MM/yyy}") %></p>
                            <p><i class="fa fa-angle-right text-secondary me-2"></i>Vacancy:<%# Eval(" vacancy") %></p>
                            <p><i class="fa fa-angle-right text-secondary me-2"></i>Job Nature:<%# Eval(" JobType") %></p>
                            <p><i class="fa fa-angle-right text-secondary me-2"></i>Salary:<%# Eval(" currency ")+""+Eval("salary") %></p>
                            <p><i class="fa fa-angle-right text-secondary me-2"></i>Location:<%# Eval(" JobLocation") %></p>
                            <p class="m-0"><i class="fa fa-angle-right text-secondary me-2"></i>Date Line:<%# Eval(" Lastdate","{0:dd/MM/yyyy}") %></p>
                        </div>
                        <div class="bg-light rounded p-5 wow slideInUp" data-wow-delay="0.1s">
                            <h4 class="mb-4">Company Detail</h4>
                            <p class="m-0"><%# Eval("CompanyDetails") %></p>
                        </div>
                    </div>
                </div>
            </div>
        </div>
                </ItemTemplate>
           </asp:DataList>
  </div>
    <!-- Job Detail End -->
        </div>
</asp:Content>
