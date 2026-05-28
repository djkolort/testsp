import "@typespec/http";
import "@typespec/openapi3";
import "@microsoft/typespec-m365-copilot";

using TypeSpec.Http;
using TypeSpec.M365.Copilot.Actions;

@service
namespace SharePointActions {

  const ACTIONS_METADATA = #{
    nameForHuman: "SharePoint File Upload",
    descriptionForHuman: "Upload files to SharePoint",
    descriptionForModel: "Uploads files to SharePoint document libraries via Microsoft Graph"
  };

  @route("/uploadFile")
  @post
  @doc("Uploads a file to a SharePoint document library")
  op UploadFile(
    siteId: string,
    folderPath: string,
    fileName: string,
    fileContent: bytes
  ): {
    success: boolean;
    fileUrl?: string;
    message: string;
  };
}