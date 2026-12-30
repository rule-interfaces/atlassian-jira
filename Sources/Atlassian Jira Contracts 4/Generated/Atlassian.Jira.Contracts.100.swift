public import HTTP
public import HTTP_Router_Interface
public import Interface

extension AtlassianJiraContracts4.Rest.AtlassianConnect.V1.App {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Module: Module.Interface, Sendable {
        public protocol Interface {
            var dynamic: AtlassianJiraContracts4.Rest.AtlassianConnect.V1.App.Module.Dynamic { get }
        }
    }
}

extension AtlassianJiraContracts4.Rest.AtlassianConnect.V1.App.Module: HTTP.Interface {}
