public import HTTP
public import HTTP_Router_Interface
public import Interface

extension AtlassianJiraContracts4.Rest.AtlassianConnect.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Migration: Migration.Interface, Sendable {
        public protocol Interface {
            var field: AtlassianJiraContracts4.Rest.AtlassianConnect.V1.Migration.Field { get }
            var properties: AtlassianJiraContracts4.Rest.AtlassianConnect.V1.Migration.Properties { get }
            var workflow: AtlassianJiraContracts4.Rest.AtlassianConnect.V1.Migration.Workflow { get }
            var task: AtlassianJiraContracts4.Rest.AtlassianConnect.V1.Migration.Task { get }
        }
    }
}

extension AtlassianJiraContracts4.Rest.AtlassianConnect.V1.Migration: HTTP.Interface {}
