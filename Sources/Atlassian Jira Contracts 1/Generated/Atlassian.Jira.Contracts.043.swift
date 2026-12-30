public import HTTP
public import HTTP_Router_Interface
public import Interface

extension AtlassianJiraContracts1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Comment: Comment.Interface, Sendable {
        public protocol Interface {
            var list: AtlassianJiraContracts1.Comment.List { get }
            var properties: AtlassianJiraContracts1.Comment.Properties { get }
        }
    }
}

extension AtlassianJiraContracts1.Comment: HTTP.Interface {}
