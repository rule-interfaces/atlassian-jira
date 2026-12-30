public import HTTP
public import HTTP_Router_Interface
public import Interface

extension AtlassianJiraContracts1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Bulk: Bulk.Interface, Sendable {
        public protocol Interface {
            var issues: AtlassianJiraContracts1.Bulk.Issues { get }
            var queue: AtlassianJiraContracts1.Bulk.Queue { get }
        }
    }
}

extension AtlassianJiraContracts1.Bulk: HTTP.Interface {}
