public import HTTP
public import HTTP_Router_Interface
public import Interface

extension AtlassianJiraContracts4.Rest.AtlassianConnect.V1.Migration {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Workflow: Workflow.Interface, Sendable {
        public protocol Interface {
            var rule: AtlassianJiraContracts4.Rest.AtlassianConnect.V1.Migration.Workflow.Rule { get }
        }
    }
}

extension AtlassianJiraContracts4.Rest.AtlassianConnect.V1.Migration.Workflow: HTTP.Interface {}
