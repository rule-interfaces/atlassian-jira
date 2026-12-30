public import HTTP
public import HTTP_Router_Interface
public import Interface

extension AtlassianJiraContracts1.Attachment {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Expand: Expand.Interface, Sendable {
        public protocol Interface {
            var human: AtlassianJiraContracts1.Attachment.Expand.Human { get }
            var raw: AtlassianJiraContracts1.Attachment.Expand.Raw { get }
        }
    }
}

extension AtlassianJiraContracts1.Attachment.Expand: HTTP.Interface {}
