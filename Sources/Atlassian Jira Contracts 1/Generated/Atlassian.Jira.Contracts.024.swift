public import Atlassian_Jira_Types
public import HTTP
import HTTP_Router
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension AtlassianJiraContracts1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Attachment: Attachment.Interface, Sendable {
        public protocol Interface {
            var content: AtlassianJiraContracts1.Attachment.Content { get }
            var meta: AtlassianJiraContracts1.Attachment.Meta { get }
            var thumbnail: AtlassianJiraContracts1.Attachment.Thumbnail { get }
            var expand: AtlassianJiraContracts1.Attachment.Expand { get }
            func get(id: String) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.AttachmentMetadata
            func delete(id: String) async throws(Atlassian.Jira.Failure)
        }
    }
}

extension AtlassianJiraContracts1.Attachment: HTTP.Interface {}

extension AtlassianJiraContracts1.Attachment.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("rest/api/3/attachment/meta")
        "rest/api/3/attachment"
        \.id
    }
}

extension AtlassianJiraContracts1.Attachment.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "rest/api/3/attachment"
        \.id
    }
}
