public import HTTP
public import HTTP_Router_Interface
public import Interface

extension AtlassianJiraContracts1.Dashboard {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Bulk: Bulk.Interface, Sendable {
        public protocol Interface {
            var edit: AtlassianJiraContracts1.Dashboard.Bulk.Edit { get }
        }
    }
}

extension AtlassianJiraContracts1.Dashboard.Bulk: HTTP.Interface {}
