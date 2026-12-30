public import Atlassian_Jira_Types
public import Atlassian_Jira_Types_1
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension AtlassianJiraContracts1.Attachment {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Meta: Meta.Interface, Sendable {
        public protocol Interface {
            func get() async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.AttachmentSettings
        }
    }
}

extension AtlassianJiraContracts1.Attachment.Meta: HTTP.Interface {}

extension AtlassianJiraContracts1.Attachment.Meta.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "rest/api/3/attachment/meta"
    }
}
