using System;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace Practical_4
{
    public partial class WebForm1 : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
        }
        protected void cvDepartment_ServerValidate(
            object source,
            ServerValidateEventArgs args)
        {
            args.IsValid =
                rbComputer.Checked ||
                rbMechanical.Checked ||
                rbChemical.Checked ||
                rbCivil.Checked;
        }
        protected void cvGender_ServerValidate(
            object source,
            ServerValidateEventArgs args)
        {
            args.IsValid =
                rbMale.Checked ||
                rbFemale.Checked;
        }
        protected void cvSkills_ServerValidate(
            object source,
            ServerValidateEventArgs args)
        {
            args.IsValid =
                chkCSharp.Checked ||
                chkPython.Checked ||
                chkAI.Checked;
        }
        protected void cvTerms_ServerValidate(
            object source,
            ServerValidateEventArgs args)
        {
            args.IsValid = chkTerms.Checked;
        }
        protected void btnSubmit_Click(object sender, EventArgs e)
        {
            if (Page.IsValid)
            {
                
                lblFullName.Text = txtFullName.Text;

                lblEmail.Text = txtEmail.Text;

                lblContact.Text = txtContact.Text;

                lblCollege.Text = txtCollege.Text;


                if (rbComputer.Checked)
                {
                    lblDepartment.Text = "Computer";
                }
                else if (rbMechanical.Checked)
                {
                    lblDepartment.Text = "Mechanical";
                }
                else if (rbChemical.Checked)
                {
                    lblDepartment.Text = "Chemical";
                }
                else if (rbCivil.Checked)
                {
                    lblDepartment.Text = "Civil";
                }

                lblEvent.Text = ddlEvent.SelectedItem.Text;

                if (rbMale.Checked)
                {
                    lblGender.Text = "Male";
                }
                else if (rbFemale.Checked)
                {
                    lblGender.Text = "Female";
                }


                string skills = "";

                if (chkCSharp.Checked)
                {
                    skills += "C# ";
                }

                if (chkPython.Checked)
                {
                    skills += "Python ";
                }

                if (chkAI.Checked)
                {
                    skills += "AI ";
                }

                lblSkills.Text = skills.Trim();

                lblAddress.Text = txtAddress.Text;

                lblTerms.Text = "Accepted";

                lblMessage.Text =
                    "Registration Successful!";

                lblMessage.ForeColor =
                    System.Drawing.Color.Green;

                pnlUserInfo.Visible = true;
            }
            else
            {

                pnlUserInfo.Visible = false;

                lblMessage.Text =
                    "Please correct the errors.";

                lblMessage.ForeColor =
                    System.Drawing.Color.Red;
            }
        }
    }
}