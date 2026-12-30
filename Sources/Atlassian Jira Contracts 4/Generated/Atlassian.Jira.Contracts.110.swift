public import HTTP
public import HTTP_Router_Interface
public import Interface

extension AtlassianJiraContracts4.Rest.AtlassianConnect {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct V1: V1.Interface, Sendable {
        public protocol Interface {
            var addons: AtlassianJiraContracts4.Rest.AtlassianConnect.V1.Addons { get }
            var app: AtlassianJiraContracts4.Rest.AtlassianConnect.V1.App { get }
            var migration: AtlassianJiraContracts4.Rest.AtlassianConnect.V1.Migration { get }
            var serviceRegistry: AtlassianJiraContracts4.Rest.AtlassianConnect.V1.ServiceRegistry { get }
        }
    }
}

extension AtlassianJiraContracts4.Rest.AtlassianConnect.V1: HTTP.Interface {}
