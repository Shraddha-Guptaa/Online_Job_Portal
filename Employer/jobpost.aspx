<%@ Page Title="" Language="C#" MasterPageFile="~/Employer/employmaster.Master" AutoEventWireup="true" CodeBehind="jobpost.aspx.cs" Inherits="Online_Job_Portal.Employer.jobpost" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">




    <section>
        <div class="container-xxl">
            <div class="container">
                <%--               <span> <h6 class=" fadeInDownBig text-lg-start mt-4 wow me-5" data-wow-delay="0.1s">Register/Login to Post a job !</h6></span>--%>
                <div class="pt-2">
                    <h3 class="text-center mb-5 wow fadeInUp mt-3" data-wow-delay="0.1s">Create a Job Post</h3>
                                                        <asp:Label ID="lblMsg" runat="server" CssClass="alert-primary pb-2" Visible="false"></asp:Label>

                    <div class="row p-1 pt-2">
                        <div class="col-4">
                            <asp:Label ID="lbljobtitle" Text="Job Title" runat="server" Font-Bold="true"></asp:Label>
                            <asp:TextBox ID="txtjobtitle" runat="server" CssClass="form-control" placeholder="job title"></asp:TextBox>
                            <asp:RequiredFieldValidator ID="RequiredFieldValidator4" runat="server" ErrorMessage="job title is required" ForeColor="Red" Display="Dynamic" SetFocusOnError="true"
                                Font-Size="Small" ControlToValidate="txtjobtitle"></asp:RequiredFieldValidator>
                        </div>
                        <div class="col-4">
                            <asp:Label ID="lbllocation" Text="Job Location" runat="server" Font-Bold="true"></asp:Label>
                <asp:DropDownList ID="ddllocation" runat="server" placeholder="Location" CssClass="form-select border-1">
                                    <asp:ListItem Text=" Select Location" Value="0"></asp:ListItem>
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
                            <asp:RequiredFieldValidator ID="RequiredFieldValidator5" runat="server" ErrorMessage="job location is required" ForeColor="Red" Display="Dynamic" SetFocusOnError="true"
                                Font-Size="Small" InitialValue="0" ControlToValidate="ddllocation"></asp:RequiredFieldValidator>
                        </div>
                 
                     
                        <div class="col-4 ">
                        <asp:Label ID="lblcategory" Text="Job Category" runat="server" Font-Bold="true"></asp:Label>
                              <asp:DropDownList ID="ddlcategory" runat="server" placeholder="Category" CssClass="form-select border-1">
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
                              <asp:RequiredFieldValidator ID="RequiredFieldValidator19" runat="server" ErrorMessage="job Category is required" ForeColor="Red" Display="Dynamic" SetFocusOnError="true"
                                Font-Size="Small" InitialValue="0" ControlToValidate="ddlcategory"></asp:RequiredFieldValidator>
                            </div>
                        </div>
                    <div class="row p-1 pt-4">
                        <div class="col-4 ">
                            <asp:Label ID="lbljobtype" runat="server" Text="Job Type" Font-Bold="true"></asp:Label>
                            <asp:DropDownList ID="ddljobtype" CssClass="form-select" BackColor="White" runat="server">
                                <asp:ListItem Value="0">Select</asp:ListItem>
                                <asp:ListItem Value="1" Text="FullTime"></asp:ListItem>
                                <asp:ListItem Value="2" Text="PartTime"></asp:ListItem>
                                <asp:ListItem Value="3" Text="Internship"></asp:ListItem>
                            </asp:DropDownList>
                            <asp:RequiredFieldValidator ID="RequiredFieldValidator3" runat="server" ErrorMessage="Job Type is required" ForeColor="Red" Display="Dynamic" SetFocusOnError="true"
                                Font-Size="Small" InitialValue="0" ControlToValidate="ddljobtype"></asp:RequiredFieldValidator>
                        </div>
                        <div class="col-4">
                            <asp:Label ID="lblvacancy" runat="server" Text="Vacancy" Font-Bold="true"></asp:Label>

                            <asp:TextBox ID="txtvacancy" runat="server" CssClass="form-control" placeholder="No. of vacancy"></asp:TextBox>
                            <asp:RequiredFieldValidator ID="RequiredFieldValidator6" runat="server" ErrorMessage="Vacancy is required" ForeColor="Red" Display="Dynamic" SetFocusOnError="true"
                                Font-Size="Small" ControlToValidate="txtvacancy"></asp:RequiredFieldValidator>
                        </div>
                        <div class="row col-4 pt-0 ">
                            <asp:Label ID="lblsalary" runat="server" Text="Salary" Font-Bold="true"></asp:Label>
                            <div class="col-4 pe-0">
                                <asp:DropDownList ID="ddlcurrency" CssClass="form-select " BackColor="White" runat="server">
                                    <asp:ListItem Value="0" Text="INR"></asp:ListItem>
                                </asp:DropDownList>
                                
                            </div>
                            <div class="col-8 ps-1">
                                <asp:TextBox ID="txtsalary" runat="server" CssClass="form-control " placeholder="salary" required></asp:TextBox>
                                <asp:RequiredFieldValidator ID="RequiredFieldValidator7" runat="server" ErrorMessage="salary is required" ForeColor="Red" Display="Dynamic" SetFocusOnError="true"
                                    Font-Size="Small" ControlToValidate="txtsalary"></asp:RequiredFieldValidator>
                                <asp:RegularExpressionValidator ID="RegularExpressionValidator1" runat="server" ErrorMessage="salary must be in digit" ControlToValidate="txtsalary" ValidationExpression="^[0-9]+$" ForeColor="Red" Display="Dynamic" SetFocusOnError="true"
                                    Font-Size="Small"></asp:RegularExpressionValidator>
                            </div>
                        </div>

                    </div>
                    <div class="row p-1 pt-4">
                        <div class="col-4">
                            <asp:Label ID="lbldateline" Text="Last Date to Apply" runat="server" Font-Bold="true"></asp:Label>
                            <asp:TextBox ID="txtdateline" runat="server" CssClass="form-control" TextMode="Date" required></asp:TextBox>
                             <asp:RequiredFieldValidator ID="RequiredFieldValidator8" runat="server" ErrorMessage="last date is required" ForeColor="Red" Display="Dynamic" SetFocusOnError="true"
                                    Font-Size="Small" ControlToValidate="txtdateline"></asp:RequiredFieldValidator>

                        </div>
                        <div class="col-4">
                                  <asp:Label ID="lblexperienc" Text="Experience Level" runat="server" Font-Bold="true"></asp:Label>
                                   <asp:DropDownList ID="ddlexperience" runat="server"  placeholder="Experience level" CssClass="form-select border-1" required>
                                    <asp:ListItem Text="select Experience " Value="0"></asp:ListItem>
                                    <asp:ListItem Text="Entry Level" Value="1"></asp:ListItem>
                                    <asp:ListItem Text="Internships" Value="2"></asp:ListItem>
                                    <asp:ListItem Text="Intermediate Level" Value="3"></asp:ListItem>
                                    <asp:ListItem Text="Associate" Value="4"></asp:ListItem>
                                    <asp:ListItem Text="Mid-Senior Level" Value="5"></asp:ListItem>
                                    <asp:ListItem Text="Director" Value="6"></asp:ListItem>
                                    <asp:ListItem Text="Executive" Value="7"></asp:ListItem>
                                </asp:DropDownList>
                                <asp:RequiredFieldValidator ID="RequiredFieldValidator12" runat="server" ErrorMessage="Experience Level is required" ForeColor="Red" Display="Dynamic" SetFocusOnError="true"
                                    Font-Size="Small" InitialValue="0" ControlToValidate="ddlexperience"></asp:RequiredFieldValidator>
                                  </div>
                       
                        <div class="col-4">
                            <asp:Label ID="lblcomapny" Text="Company Name" runat="server" Font-Bold="true"></asp:Label>
                            <asp:TextBox ID="txtcompany" runat="server" CssClass="form-control" placeholder="Enter company name" required></asp:TextBox>
                             <asp:RequiredFieldValidator ID="RequiredFieldValidator9" runat="server" ErrorMessage="company name is required" ForeColor="Red" Display="Dynamic" SetFocusOnError="true"
                                    Font-Size="Small" ControlToValidate="txtcompany"></asp:RequiredFieldValidator>
                        </div>
                    </div>
                    <div class="row p-1 pt-4">
                        <div class="col-6">
                            <asp:Label ID="lblwebsite" Text="Company Website" runat="server" Font-Bold="true"></asp:Label>
                            <asp:TextBox ID="txtwebsite" runat="server" placeholder="https://www...." CssClass="form-control" required></asp:TextBox>
                             <asp:RequiredFieldValidator ID="RequiredFieldValidator10" runat="server" ErrorMessage="website is required" ForeColor="Red" Display="Dynamic" SetFocusOnError="true"
                                    Font-Size="Small" ControlToValidate="txtwebsite"></asp:RequiredFieldValidator>
                        </div>
                        <div class="col-6">
                            <asp:Label ID="lbllogo" Text="Company Logo" runat="server" Font-Bold="true"></asp:Label>
                            <asp:FileUpload ID="file"  runat="server" BackColor="White" placeholder="choose a Logo" CssClass="form-control"  required />
                             <asp:RequiredFieldValidator ID="RequiredFieldValidator11" runat="server" ErrorMessage="Logo img is required" ForeColor="Red" Display="Dynamic" SetFocusOnError="true"
                                    Font-Size="Small" ControlToValidate="file"></asp:RequiredFieldValidator>
                        </div>
                    </div>
                    <div class="row p-1 pt-4">
                        <div class="col-6">
                            <asp:Label ID="lblrequire" Text="Requirements" runat="server" Font-Bold="true"></asp:Label>
                            <asp:TextBox ID="txtrequire" runat="server" TextMode="MultiLine" CssClass="form-control" placeholder="Enter if required Requirements.."></asp:TextBox>
                            <asp:RequiredFieldValidator ID="RequiredFieldValidator2" runat="server" ErrorMessage="Requirements is required" ForeColor="Red" Display="Dynamic" SetFocusOnError="true"
                                     Font-Size="Small" ControlToValidate="txtrequire"></asp:RequiredFieldValidator>
                        </div>
                        <div class="col-6">
                            <asp:Label ID="lblQualification" Text="Qualification" runat="server" Font-Bold="true"></asp:Label>
                            <asp:TextBox ID="txtQuali" runat="server" TextMode="MultiLine" CssClass="form-control"  placeholder="Enter if have any required Qualification.."></asp:TextBox>
                         
                        </div>
                    </div>

                    <div class="row p-1 pt-4">
                        <div class="col-6">
                            <asp:Label ID="lblemail" Text="Email" runat="server" Font-Bold="true"></asp:Label>
                            <asp:TextBox ID="txtemail" runat="server" CssClass="form-control" TextMode="Email" placeholder="Ex. abc@gmail.com..." required></asp:TextBox>
                             <asp:RequiredFieldValidator ID="RequiredFieldValidator13" runat="server" ErrorMessage="email is required" ForeColor="Red" Display="Dynamic" SetFocusOnError="true"
                                    Font-Size="Small" ControlToValidate="txtemail"></asp:RequiredFieldValidator>
                        </div>
                        <div class="col-6">
                            <asp:Label ID="lbladdress" Text="Address" runat="server" Font-Bold="true"></asp:Label>
                            <asp:TextBox ID="txtaddress" runat="server" CssClass="form-control" placeholder="Enter Company Address.." required></asp:TextBox>
                             <asp:RequiredFieldValidator ID="RequiredFieldValidator14" runat="server" ErrorMessage="Address is required" ForeColor="Red" Display="Dynamic" SetFocusOnError="true"
                                    Font-Size="Small" ControlToValidate="txtaddress"></asp:RequiredFieldValidator>
                        </div>
                    </div>
                    <div class="row p-1 pt-4">
                        <div class="col-6">
                            <asp:Label ID="lblCountry" Text="Country" runat="server" Font-Bold="true"></asp:Label>
                            <asp:DropDownList ID="ddlcountry" runat="server" CssClass="form-select" aria-label="Country">
                                <%--CssClass="form-control" BackColor="White">--%>
                                <asp:ListItem Value="0" Text="select"></asp:ListItem>
                                <asp:ListItem Value="1" Text="India"></asp:ListItem>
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
                            <asp:RequiredFieldValidator ID="RequiredFieldValidator1" runat="server" ErrorMessage="Contry is required" ForeColor="Red" Display="Dynamic" SetFocusOnError="true"
                                Font-Size="Small" InitialValue="0" ControlToValidate="ddlcountry"></asp:RequiredFieldValidator>
                        </div>

                      
                   
                        <div class="col-6">
                            <asp:Label ID="lblResponsiblity" Text="Responsibility" runat="server" Font-Bold="true"></asp:Label>
                            <asp:TextBox ID="txtresponsible"  runat="server" CssClass="form-control" TextMode="MultiLine" placeholder="Enter responsibilities.."></asp:TextBox>
                         <asp:RequiredFieldValidator ID="RequiredFieldValidator16" runat="server" ErrorMessage="responisibility is required" ForeColor="Red" Display="Dynamic" SetFocusOnError="true"
                                    Font-Size="Small" ControlToValidate="txtresponsible"></asp:RequiredFieldValidator>
                        </div>
                    </div>
                    <div class="row p-1 pt-3">
                        <div class="col-12">
                            <asp:Label ID="lblcompanydetail" Text="Company Details" runat="server" Font-Bold="true"></asp:Label>
                            <asp:TextBox ID="txtcompanydetail" runat="server" CssClass="form-control" TextMode="MultiLine" placeholder="Enter company Details.." required></asp:TextBox>
                        <asp:RequiredFieldValidator ID="RequiredFieldValidator17" runat="server" ErrorMessage="company details is required" ForeColor="Red" Display="Dynamic" SetFocusOnError="true"
                                    Font-Size="Small" ControlToValidate="txtcompanydetail"></asp:RequiredFieldValidator>
                            </div>
                    </div>
                </div>

                <div class="row p-1 pt-4">
                    <div class="col-12">
                        <asp:Label ID="lbldescr" Text="Job Description" runat="server" Font-Bold="true"></asp:Label>
                        <asp:TextBox ID="txtdes" runat="server" TextMode="MultiLine" CssClass="form-control" placeholder="Job Description" required></asp:TextBox>
                         <asp:RequiredFieldValidator ID="RequiredFieldValidator18" runat="server" ErrorMessage="description is required" ForeColor="Red" Display="Dynamic" SetFocusOnError="true"
                                    Font-Size="Small" ControlToValidate="txtdes"></asp:RequiredFieldValidator>
                    </div>
                </div>


                <div class=" pt-4 d-flex justify-content-center">
                    <asp:Button ID="Btnsave" runat="server" OnClick="Btnsave_Click" Width="350px" Text="Submit" CssClass=" btn btn-secondary" />
                </div>







            </div>
        </div>

    </section>
</asp:Content>
