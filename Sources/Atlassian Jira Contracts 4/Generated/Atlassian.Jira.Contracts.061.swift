public import HTTP
public import HTTP_Router_Interface
public import Interface

extension AtlassianJiraContracts4.Workflow {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Rule: Rule.Interface, Sendable {
        public protocol Interface {
            var config: AtlassianJiraContracts4.Workflow.Rule.Config { get }
        }
    }
}

extension AtlassianJiraContracts4.Workflow.Rule: HTTP.Interface {}
