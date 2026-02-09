<%@ Page Title="" Language="C#" MasterPageFile="~/User/usermaster.Master" AutoEventWireup="true" CodeBehind="Joblisting.aspx.cs" Inherits="Online_Job_Portal.User.Joblisting" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div class="container-xxl bg-white p-0">

        <!-- Header End -->
        <div class="container-xxl py-5 bg-dark page-header mb-5">
            <div class="container my-5 pt-5 pb-4">
                <h1 class="display-3 text-white mb-3 animated slideInDown">Job List</h1>
                <nav aria-label="breadcrumb">
                    <ol class="breadcrumb text-uppercase">
                        <li class="breadcrumb-item"><a href="#">Home</a></li>
                        <li class="breadcrumb-item"><a href="#">Pages</a></li>
                        <li class="breadcrumb-item text-white active" aria-current="page">Job List</li>
                    </ol>
                </nav>
            </div>
        </div>
        <!-- Header End -->


        <!-- Jobs Start -->
        <div class="container-xxl py-5">
            <div class="container">
                <h1 class="text-center mb-5 wow fadeInUp" data-wow-delay="0.1s">Job Listing</h1>
                <div class="tab-class text-center wow fadeInUp" data-wow-delay="0.3s">
                    <ul class="nav nav-pills d-inline-flex justify-content-center border-bottom mb-5">
                        <li class="nav-item">
                            <a class="d-flex align-items-center text-start mx-3 ms-0 pb-3 active" data-bs-toggle="pill" href="#tab-1" runat="server">
                                <h6 class="mt-n1 mb-0">Featured</h6> 
                            </a>
                        </li>
                        <li class="nav-item">
                            <a class="d-flex align-items-center text-start mx-3 pb-3" data-bs-toggle="pill" href="#tab-2">
                                <h6 class="mt-n1 mb-0">Full Time</h6>
                            </a>
                        </li>
                        <li class="nav-item">
                            <a class="d-flex align-items-center text-start mx-3 me-0 pb-3" data-bs-toggle="pill" href="#tab-3">
                                <h6 class="mt-n1 mb-0">Part Time</h6>
                            </a>
                        </li>
                    </ul>
                    <div class="tab-content">
                        <div id="tab-1" class="tab-pane fade show p-0 active ">
                            <asp:DataList ID="DataList1" runat="server" CssClass="mx-auto" Width="100%" DataKeyField="jobid">
                                <ItemTemplate>
                                    <div class="job-item p-4 mb-4">
                                        <div class="row g-4">
                                            <div class="col-sm-12 col-md-8 d-flex align-content-lg-center">
                                                <a href="Jobdetail.aspx?id=<%# Eval("jobid") %>"></a>
                                                    <img  class="flex-shrink-0 img-fluid border rounded" src='<%# Eval("CompanyLogo") %>' alt="" style="width: 80px; height: 80px;" />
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
                                                    <asp:Button ID="Btn_apply" class="btn btn-secondary" runat="server" CommandArgument='<%# Eval("jobid") %>' Text="ApplyNow" OnClick="Btn_apply_Click" />
                                                </div>
                                                <small class="text-truncate"><i class="far fa-calendar-alt text-secondary me-2"></i><%# Eval("Lastdate","{0:dd/MM/yyyy}")%></small>
                                            </div>
                                        </div>
                                    </div>
                                </ItemTemplate>
                            </asp:DataList>
                           

                            <a class="btn btn-secondary py-3 px-5" href="#">Browse More Jobs</a>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>
    <!-- Jobs End -->
 

</asp:Content>
