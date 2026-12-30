public import HTTP
public import HTTP_Router_Interface
public import Interface

extension AtlassianJiraContracts2.Issue {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Limit: Limit.Interface, Sendable {
        public protocol Interface {
            var adf: AtlassianJiraContracts2.Issue.Limit.Adf { get }
            var report: AtlassianJiraContracts2.Issue.Limit.Report { get }
        }
    }
}

extension AtlassianJiraContracts2.Issue.Limit: HTTP.Interface {}
