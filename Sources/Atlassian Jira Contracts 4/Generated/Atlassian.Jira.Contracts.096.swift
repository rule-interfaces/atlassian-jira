public import HTTP
public import HTTP_Router_Interface
public import Interface

extension AtlassianJiraContracts4 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Worklog: Worklog.Interface, Sendable {
        public protocol Interface {
            var deleted: AtlassianJiraContracts4.Worklog.Deleted { get }
            var list: AtlassianJiraContracts4.Worklog.List { get }
            var updated: AtlassianJiraContracts4.Worklog.Updated { get }
        }
    }
}

extension AtlassianJiraContracts4.Worklog: HTTP.Interface {}
