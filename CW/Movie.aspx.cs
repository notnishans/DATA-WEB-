using System;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace CW
{
    public partial class Movie : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void DeleteSelectedButton_Click(object sender, EventArgs e)
        {
            var selectedCount = 0;
            var deletedCount = 0;
            var blockedIds = new List<string>();

            foreach (GridViewRow row in GridView1.Rows)
            {
                var checkBox = row.FindControl("DeleteCheckBox") as CheckBox;
                if (checkBox != null && checkBox.Checked)
                {
                    selectedCount++;
                    var key = GridView1.DataKeys[row.RowIndex]?.Value;
                    if (key != null)
                    {
                        try
                        {
                            SqlDataSource1.DeleteParameters["MOVIEID"].DefaultValue = key.ToString();
                            SqlDataSource1.Delete();
                            deletedCount++;
                        }
                        catch (Exception ex)
                        {
                            if (ex.Message.Contains("ORA-02292"))
                            {
                                blockedIds.Add(key.ToString());
                            }
                            else
                            {
                                throw;
                            }
                        }
                    }
                }
            }

            GridView1.DataBind();
            FormView1.DataBind();

            if (selectedCount == 0)
            {
                DeleteStatusLabel.Text = "Please check at least one row to delete.";
            }
            else if (blockedIds.Count > 0)
            {
                DeleteStatusLabel.Text = "Deleted " + deletedCount + " row(s). Could not delete MovieID: " + string.Join(", ", blockedIds) + " because related child records exist.";
            }
            else
            {
                DeleteStatusLabel.Text = "Deleted " + deletedCount + " row(s).";
            }
        }
    }
}