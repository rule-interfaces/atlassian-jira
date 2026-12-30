public import HTTP
public import HTTP_Router_Interface
public import Interface

extension AtlassianJiraContracts2.Issue.Limit {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Adf: Adf.Interface, Sendable {
        public protocol Interface {
            var report: AtlassianJiraContracts2.Issue.Limit.Adf.Report { get }
        }
    }
}

extension AtlassianJiraContracts2.Issue.Limit.Adf: HTTP.Interface {}
