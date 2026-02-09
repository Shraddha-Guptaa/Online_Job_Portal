<%@ Page Title="" Language="C#" MasterPageFile="~/Admin/Adminmaster.Master" AutoEventWireup="true" CodeBehind="ApproveJob.aspx.cs" Inherits="Online_Job_Portal.Admin.ApproveJob" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">


      
            <div class="container">
            <h2 class="text-center mb-3 mt-2 wow fadeInUp" data-wow-delay="0.1s">Approve Jobs</h2>
                </div>

            <div class=" table border-5 fa-black-tie ">
            <div class="col" style="overflow: auto; height: 700px;  ">

                <asp:GridView ID="gvapprovejob" runat="server" AutoGenerateColumns="false" CssClass="table table-bordered m-3 table-hover mb-0" HeaderStyle-BackColor="#999999"
                    ForeColor="Black"  HeaderStyle-ForeColor="black" >

                    <Columns>
                        <asp:TemplateField HeaderText="sr.no.">
                            <ItemTemplate>
                                <asp:Label ID="lblsrno" runat="server" Text='<%#Container.DataItemIndex+1%>'></asp:Label>
                                <asp:Label ID="lblregid" runat="server" Text='<%# Bind("jobid") %>' Visible="false"></asp:Label>
                            </ItemTemplate>
                        </asp:TemplateField>
                        <asp:TemplateField HeaderText="Job Title">
                            <ItemTemplate>
                                <asp:Label ID="lbljtitle" runat="server" Text='<%# Bind("JobTitle") %>'></asp:Label>
                            </ItemTemplate>
                        </asp:TemplateField>
                        <asp:TemplateField HeaderText="Job Location">
                            <ItemTemplate>
                                <asp:Label ID="lbljlocation" runat="server" Text='<%# Bind("JobLocation") %>'></asp:Label>
                            </ItemTemplate>
                        </asp:TemplateField>
                        <asp:TemplateField HeaderText="Job Type">
                            <ItemTemplate>
                                <asp:Label ID="lbljtype" runat="server" Text='<%# Bind("JobType") %>'></asp:Label>
                            </ItemTemplate>
                        </asp:TemplateField>  <asp:TemplateField HeaderText="Experience Level">
                            <ItemTemplate>
                                <asp:Label ID="lblexp" runat="server" Text='<%# Bind("ExperienceLevel") %>'></asp:Label>
                            </ItemTemplate>
                        </asp:TemplateField>  <asp:TemplateField HeaderText="Job Category">
                            <ItemTemplate>
                                <asp:Label ID="lblcategory" runat="server" Text='<%# Bind("Jobcategory") %>'></asp:Label>
                            </ItemTemplate>
                        </asp:TemplateField>
                        <asp:TemplateField HeaderText="Vacancy">
                            <ItemTemplate>
                                <asp:Label ID="lblvacancy" runat="server" Text='<%# Bind("vacancy") %>'></asp:Label>
                            </ItemTemplate>
                        </asp:TemplateField>
                        <asp:TemplateField HeaderText="Salary">
                            <ItemTemplate>
                                <asp:Label ID="lblSalary" runat="server" Text='<%# Eval("currency")+" "+Eval("salary") %>'></asp:Label>
                            </ItemTemplate>
                        </asp:TemplateField>
                        <asp:TemplateField HeaderText="Last Date to Apply">
                            <ItemTemplate>
                                <asp:Label ID="lbllastdate" runat="server" Text='<%# Bind("Lastdate","{0:dd/MM/yyyy}") %>'></asp:Label>
                            </ItemTemplate>
                        </asp:TemplateField>
                        <asp:TemplateField HeaderText="CompanyName">
                            <ItemTemplate>
                                <asp:Label ID="lblcoName" runat="server" Text='<%# Bind("CompanyName") %>'></asp:Label>
                            </ItemTemplate>
                        </asp:TemplateField>
                        <asp:TemplateField HeaderText="CompanyWebsite">
                            <ItemTemplate>
                                <asp:Label ID="lblwebsite" runat="server" Text='<%# Bind("CompanyWebsite") %>'></asp:Label>
                            </ItemTemplate>
                        </asp:TemplateField>
                        <asp:TemplateField HeaderText="CompanyLogo">
                            <ItemTemplate>
                                <asp:Image ID="imglogo" runat="server" Width="100px" Height="100px" ImageUrl='<%# Bind("CompanyLogo") %>' />
                            </ItemTemplate>
                        </asp:TemplateField>
                        <asp:TemplateField HeaderText="Experience">
                            <ItemTemplate>
                                <asp:Label ID="lblExperience" runat="server" Text='<%# Bind("Requirement") %>' Width="250px"></asp:Label>
                            </ItemTemplate>
                        </asp:TemplateField>
                        <asp:TemplateField HeaderText="Qualification">
                            <ItemTemplate>
                                <asp:Label ID="lblQuali" runat="server" Text='<%# Bind("Qualification") %>' Width="250px"></asp:Label>
                            </ItemTemplate>
                        </asp:TemplateField>
                        <asp:TemplateField HeaderText="Email">
                            <ItemTemplate>
                                <asp:Label ID="lblEmail" runat="server" Text='<%# Bind("Email") %>'></asp:Label>
                            </ItemTemplate>
                        </asp:TemplateField>
                        <asp:TemplateField HeaderText="company Address">
                            <ItemTemplate>
                                <asp:Label ID="lblcomp_Address" runat="server" Text='<%# Bind("comp_Address") %>'></asp:Label>
                            </ItemTemplate>
                        </asp:TemplateField>
                        <asp:TemplateField HeaderText="company Country">
                            <ItemTemplate>
                                <asp:Label ID="lblcompcountry" runat="server" Text='<%# Eval("Country")%>'></asp:Label>
                            </ItemTemplate>
                        </asp:TemplateField>
                        <asp:TemplateField HeaderText="Responsibilitys">
                            <ItemTemplate>
                                <asp:Label ID="lblResponsibility" runat="server" Text='<%# Bind("Responsibility") %>' Width="250px"></asp:Label>
                            </ItemTemplate>
                        </asp:TemplateField>
                        <asp:TemplateField HeaderText="company Address">
                            <ItemTemplate>
                                <asp:Label ID="lblCompanyDetails" runat="server" Text='<%# Bind("CompanyDetails") %>' Width="250px"></asp:Label>
                            </ItemTemplate>
                        </asp:TemplateField>
                        <asp:TemplateField HeaderText="JobDescription ">
                            <ItemTemplate>
                                <asp:Label ID="lblJobDescription" runat="server" Text='<%# Bind("JobDescription") %>' Width="250px"></asp:Label>
                            </ItemTemplate>
                        </asp:TemplateField>
                        <asp:TemplateField HeaderText="Job Post Date">
                            <ItemTemplate>
                                <asp:Label ID="lblTodaydate" runat="server" Text='<%# Bind("Todaydate","{0:dd/MM/yyyy}") %>'></asp:Label>
                            </ItemTemplate>
                        </asp:TemplateField>
                        <asp:TemplateField HeaderText="">
                            <ItemTemplate>
                                <asp:Button ID="btnApprove" runat="server" Font-Bold="true" CommandArgument='<%# Eval("jobid" )%>' CssClass=" alert btn-warning" OnClick="btnApprove_Click" Text="Approve" />
                              
                            </ItemTemplate>
                        </asp:TemplateField>
                    </Columns>
                </asp:GridView>
            </div>
        </div>
        
    

</asp:Content>
