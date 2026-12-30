public import HTTP
public import HTTP_Router_Interface
public import Interface

extension AtlassianJiraContracts4.Rest.AtlassianConnect.V1.Migration.Workflow {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Rule: Rule.Interface, Sendable {
        public protocol Interface {
            var search: AtlassianJiraContracts4.Rest.AtlassianConnect.V1.Migration.Workflow.Rule.Search { get }
        }
    }
}

extension AtlassianJiraContracts4.Rest.AtlassianConnect.V1.Migration.Workflow.Rule: HTTP.Interface {}
