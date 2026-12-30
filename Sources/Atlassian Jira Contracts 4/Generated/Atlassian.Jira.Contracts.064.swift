public import HTTP
public import HTTP_Router_Interface
public import Interface

extension AtlassianJiraContracts4.Workflow {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Project: Project.Interface, Sendable {
        public protocol Interface {
            var issueTypeUsages: AtlassianJiraContracts4.Workflow.Project.IssueTypeUsages { get }
        }
    }
}

extension AtlassianJiraContracts4.Workflow.Project: HTTP.Interface {}
