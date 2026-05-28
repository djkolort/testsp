import "@typespec/http";
import "@typespec/openapi3";
import "@microsoft/typespec-m365-copilot";

import "./actions/sharepoints.tsp";

using TypeSpec.Http;
using TypeSpec.M365.Copilot.Agents;
using TypeSpec.M365.Copilot.Actions;

@agent("SharePointFileUploader", "Agent that uploads files to SharePoint")
@instructions("""
  You are a helpful SharePoint file upload assistant.
  When the user wants to upload a file, confirm siteId, folderPath and fileName, then use the uploadFile action.
""")
@actions(SharePointActions.ACTIONS_METADATA)

namespace MyFileUploaderAgent {

  op sharepointKnowledge is AgentCapabilities.OneDriveAndSharePoint<ItemsByUrl = [
    { url: "https://YOURTENANT.sharepoint.com" }
  ]>;
}