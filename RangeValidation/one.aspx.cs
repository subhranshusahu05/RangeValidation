using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace RangeValidation
{
    public partial class one : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                txtname.Focus();

                RangeValidator2.MinimumValue = DateTime.Now.ToShortDateString();
                RangeValidator2.MaximumValue = DateTime.Now.AddDays(90).ToShortDateString();
            }
            ValidationSettings.UnobtrusiveValidationMode = UnobtrusiveValidationMode.None;

        }

        protected void ImageButton1_Click(object sender, ImageClickEventArgs e)
        {
            if (clddate.Visible)
            {
                clddate.Visible = false;
            }
            else
            {
                clddate.Visible = true;
            }
        }

        protected void clddate_SelectionChanged(object sender, EventArgs e)
        {
            txtdate.Text = clddate.SelectedDate.ToShortDateString();
            clddate.Visible = false;
        }
    }
}