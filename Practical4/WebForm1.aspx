<%@ Page Language="C#" AutoEventWireup="true"
    CodeBehind="WebForm1.aspx.cs"
    Inherits="Practical_4.WebForm1"
    UnobtrusiveValidationMode="None" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">

<head runat="server">

    <title>Online Event Registration</title>

    <style>

        body {
            font-family: "Times New Roman";
            font-size: 20px;
            background-color: white;
        }

        .form-box {
            width: 550px;
            margin: 30px auto;
            border: 2px solid black;
            padding: 15px;
        }

        .form-title {
            font-size: 30px;
            font-weight: bold;
            margin-bottom: 25px;
        }

        .row {
            margin-bottom: 8px;
        }

        .label {
            display: inline-block;
            width: 105px;
            vertical-align: top;
        }

        .textbox {
            width: 210px;
            height: 25px;
        }

        .radio-group {
            margin-left: 105px;
            margin-top: -5px;
        }

        .event {
            width: 130px;
            height: 27px;
        }

        .address {
            width: 245px;
            height: 80px;
        }

        .submit-btn {
            margin-left: 105px;
            font-size: 16px;
            padding: 4px 12px;
        }

        .error {
            color: red;
            font-size: 15px;
        }

        .message {
            display: block;
            margin-left: 105px;
            margin-top: 10px;
            font-weight: bold;
        }

        .summary {
            color: red;
            font-size: 16px;
            margin-top: 10px;
        }

        .user-info {
            margin-top: 30px;
            border-top: 2px solid black;
            padding-top: 15px;
        }

        .user-info h2 {
            font-size: 24px;
            margin-bottom: 15px;
        }

        .user-info table {
            border-collapse: collapse;
            width: 100%;
        }

        .user-info td {
            border: 1px solid black;
            padding: 7px;
        }

        .user-info td:first-child {
            width: 140px;
            font-weight: bold;
        }

    </style>

</head>

<body>

<form id="form1" runat="server">

<div class="form-box">


    <div class="form-title">
        ONLINE EVENT REGISTRATION
    </div>


    <div class="row">

        <span class="label">
            Full Name
        </span>

        <asp:TextBox
            ID="txtFullName"
            runat="server"
            CssClass="textbox">
        </asp:TextBox>

        <asp:RequiredFieldValidator
            ID="rfvFullName"
            runat="server"
            ControlToValidate="txtFullName"
            ErrorMessage="* Required"
            CssClass="error"
            Display="Dynamic">
        </asp:RequiredFieldValidator>

    </div>


    <div class="row">

        <span class="label">
            Email Id
        </span>

        <asp:TextBox
            ID="txtEmail"
            runat="server"
            CssClass="textbox">
        </asp:TextBox>

        <asp:RequiredFieldValidator
            ID="rfvEmail"
            runat="server"
            ControlToValidate="txtEmail"
            ErrorMessage="* Required"
            CssClass="error"
            Display="Dynamic">
        </asp:RequiredFieldValidator>

        <asp:RegularExpressionValidator
            ID="revEmail"
            runat="server"
            ControlToValidate="txtEmail"
            ValidationExpression="^[^@\s]+@[^@\s]+\.[^@\s]+$"
            ErrorMessage="* Invalid Email"
            CssClass="error"
            Display="Dynamic">
        </asp:RegularExpressionValidator>

    </div>


    <div class="row">

        <span class="label">
            Contact No.
        </span>

        <asp:TextBox
            ID="txtContact"
            runat="server"
            CssClass="textbox"
            MaxLength="10">
        </asp:TextBox>

        <asp:RequiredFieldValidator
            ID="rfvContact"
            runat="server"
            ControlToValidate="txtContact"
            ErrorMessage="* Required"
            CssClass="error"
            Display="Dynamic">
        </asp:RequiredFieldValidator>

        <asp:RegularExpressionValidator
            ID="revContact"
            runat="server"
            ControlToValidate="txtContact"
            ValidationExpression="^[0-9]{10}$"
            ErrorMessage="* Enter 10 digit number"
            CssClass="error"
            Display="Dynamic">
        </asp:RegularExpressionValidator>

    </div>


    <div class="row">

        <span class="label">
            College
        </span>

        <asp:TextBox
            ID="txtCollege"
            runat="server"
            CssClass="textbox">
        </asp:TextBox>

        <asp:RequiredFieldValidator
            ID="rfvCollege"
            runat="server"
            ControlToValidate="txtCollege"
            ErrorMessage="* Required"
            CssClass="error"
            Display="Dynamic">
        </asp:RequiredFieldValidator>

    </div>


    <div class="row">

        <span class="label">
            Department
        </span>

        <div class="radio-group">

            <asp:RadioButton
                ID="rbComputer"
                runat="server"
                Text="Computer"
                GroupName="Department" />

            <br />

            <asp:RadioButton
                ID="rbMechanical"
                runat="server"
                Text="Mechanical"
                GroupName="Department" />

            <br />

            <asp:RadioButton
                ID="rbChemical"
                runat="server"
                Text="Chemical"
                GroupName="Department" />

            <br />

            <asp:RadioButton
                ID="rbCivil"
                runat="server"
                Text="Civil"
                GroupName="Department" />

        </div>

        <asp:CustomValidator
            ID="cvDepartment"
            runat="server"
            ErrorMessage="* Select Department"
            CssClass="error"
            Display="Dynamic"
            OnServerValidate="cvDepartment_ServerValidate">
        </asp:CustomValidator>

    </div>


    <div class="row">

        <span class="label">
            Event
        </span>

        <asp:DropDownList
            ID="ddlEvent"
            runat="server"
            CssClass="event">

            <asp:ListItem
                Text="Select Event"
                Value="">
            </asp:ListItem>

            <asp:ListItem
                Text="Tech Fest"
                Value="Tech Fest">
            </asp:ListItem>

            <asp:ListItem
                Text="Hackathon"
                Value="Hackathon">
            </asp:ListItem>

            <asp:ListItem
                Text="Workshop"
                Value="Workshop">
            </asp:ListItem>

            <asp:ListItem
                Text="Seminar"
                Value="Seminar">
            </asp:ListItem>

        </asp:DropDownList>

        <asp:RequiredFieldValidator
            ID="rfvEvent"
            runat="server"
            ControlToValidate="ddlEvent"
            InitialValue=""
            ErrorMessage="* Select Event"
            CssClass="error"
            Display="Dynamic">
        </asp:RequiredFieldValidator>

    </div>


    <div class="row">

        <span class="label">
            Gender
        </span>

        <asp:RadioButton
            ID="rbMale"
            runat="server"
            Text="Male"
            GroupName="Gender" />

        &nbsp;

        <asp:RadioButton
            ID="rbFemale"
            runat="server"
            Text="Female"
            GroupName="Gender" />

        <asp:CustomValidator
            ID="cvGender"
            runat="server"
            ErrorMessage="* Select Gender"
            CssClass="error"
            Display="Dynamic"
            OnServerValidate="cvGender_ServerValidate">
        </asp:CustomValidator>

    </div>


    <div class="row">

        <span class="label">
            Skills
        </span>

        <asp:CheckBox
            ID="chkCSharp"
            runat="server"
            Text="C#" />

        &nbsp;

        <asp:CheckBox
            ID="chkPython"
            runat="server"
            Text="Python" />

        &nbsp;

        <asp:CheckBox
            ID="chkAI"
            runat="server"
            Text="AI" />

        <asp:CustomValidator
            ID="cvSkills"
            runat="server"
            ErrorMessage="* Select at least one skill"
            CssClass="error"
            Display="Dynamic"
            OnServerValidate="cvSkills_ServerValidate">
        </asp:CustomValidator>

    </div>


    <div class="row">

        <span class="label">
            Address
        </span>

        <asp:TextBox
            ID="txtAddress"
            runat="server"
            TextMode="MultiLine"
            CssClass="address">
        </asp:TextBox>

        <asp:RequiredFieldValidator
            ID="rfvAddress"
            runat="server"
            ControlToValidate="txtAddress"
            ErrorMessage="* Required"
            CssClass="error"
            Display="Dynamic">
        </asp:RequiredFieldValidator>

    </div>


    <div class="row">

        <span class="label">
            Terms
        </span>

        <asp:CheckBox
            ID="chkTerms"
            runat="server"
            Text="I accept Terms &amp; Conditions" />

        <asp:CustomValidator
            ID="cvTerms"
            runat="server"
            ErrorMessage="* Accept Terms &amp; Conditions"
            CssClass="error"
            Display="Dynamic"
            OnServerValidate="cvTerms_ServerValidate">
        </asp:CustomValidator>

    </div>


    <div class="row">

        <asp:Button
            ID="btnSubmit"
            runat="server"
            Text="Submit"
            CssClass="submit-btn"
            OnClick="btnSubmit_Click" />

    </div>


    <asp:ValidationSummary
        ID="ValidationSummary1"
        runat="server"
        CssClass="summary"
        HeaderText="Please correct the following:"
        DisplayMode="BulletList" />


    <asp:Label
        ID="lblMessage"
        runat="server"
        CssClass="message">
    </asp:Label>


    <asp:Panel
        ID="pnlUserInfo"
        runat="server"
        Visible="false"
        CssClass="user-info">

        <h2>
            Submitted User Information
        </h2>

        <table>

            <tr>
                <td>Full Name</td>
                <td>
                    <asp:Label
                        ID="lblFullName"
                        runat="server">
                    </asp:Label>
                </td>
            </tr>

            <tr>
                <td>Email Id</td>
                <td>
                    <asp:Label
                        ID="lblEmail"
                        runat="server">
                    </asp:Label>
                </td>
            </tr>

            <tr>
                <td>Contact No.</td>
                <td>
                    <asp:Label
                        ID="lblContact"
                        runat="server">
                    </asp:Label>
                </td>
            </tr>

            <tr>
                <td>College</td>
                <td>
                    <asp:Label
                        ID="lblCollege"
                        runat="server">
                    </asp:Label>
                </td>
            </tr>

            <tr>
                <td>Department</td>
                <td>
                    <asp:Label
                        ID="lblDepartment"
                        runat="server">
                    </asp:Label>
                </td>
            </tr>

            <tr>
                <td>Event</td>
                <td>
                    <asp:Label
                        ID="lblEvent"
                        runat="server">
                    </asp:Label>
                </td>
            </tr>

            <tr>
                <td>Gender</td>
                <td>
                    <asp:Label
                        ID="lblGender"
                        runat="server">
                    </asp:Label>
                </td>
            </tr>

            <tr>
                <td>Skills</td>
                <td>
                    <asp:Label
                        ID="lblSkills"
                        runat="server">
                    </asp:Label>
                </td>
            </tr>

            <tr>
                <td>Address</td>
                <td>
                    <asp:Label
                        ID="lblAddress"
                        runat="server">
                    </asp:Label>
                </td>
            </tr>

            <tr>
                <td>Terms</td>
                <td>
                    <asp:Label
                        ID="lblTerms"
                        runat="server">
                    </asp:Label>
                </td>
            </tr>
        </table>
    </asp:Panel>
</div>
</form>
</body>
</html>