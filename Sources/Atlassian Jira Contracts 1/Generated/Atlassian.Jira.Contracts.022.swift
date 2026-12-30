public import Atlassian_Jira_Types
public import Atlassian_Jira_Types_1
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension AtlassianJiraContracts1.Attachment.Expand {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Raw: Raw.Interface, Sendable {
        public protocol Interface {
            func get(id: String) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.AttachmentArchiveImpl
        }
    }
}

extension AtlassianJiraContracts1.Attachment.Expand.Raw: HTTP.Interface {}

extension AtlassianJiraContracts1.Attachment.Expand.Raw.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "rest/api/3/attachment"
        \.id
        "expand/raw"
    }
}
