public import HTTP
public import HTTP_Router_Interface
public import Interface

extension AtlassianJiraContracts4.Statuses {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Project: Project.Interface, Sendable {
        public protocol Interface {
            var issueTypeUsages: AtlassianJiraContracts4.Statuses.Project.IssueTypeUsages { get }
        }
    }
}

extension AtlassianJiraContracts4.Statuses.Project: HTTP.Interface {}
