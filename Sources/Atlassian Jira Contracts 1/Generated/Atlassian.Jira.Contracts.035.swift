public import HTTP
public import HTTP_Router_Interface
public import Interface

extension AtlassianJiraContracts1.Bulk {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Issues: Issues.Interface, Sendable {
        public protocol Interface {
            var delete: AtlassianJiraContracts1.Bulk.Issues.Delete { get }
            var fields: AtlassianJiraContracts1.Bulk.Issues.Fields { get }
            var move: AtlassianJiraContracts1.Bulk.Issues.Move { get }
            var transition: AtlassianJiraContracts1.Bulk.Issues.Transition { get }
            var unwatch: AtlassianJiraContracts1.Bulk.Issues.Unwatch { get }
            var watch: AtlassianJiraContracts1.Bulk.Issues.Watch { get }
        }
    }
}

extension AtlassianJiraContracts1.Bulk.Issues: HTTP.Interface {}
