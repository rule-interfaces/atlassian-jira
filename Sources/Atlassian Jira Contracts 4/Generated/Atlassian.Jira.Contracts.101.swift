public import HTTP
public import HTTP_Router_Interface
public import Interface

extension AtlassianJiraContracts4.Rest.AtlassianConnect.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct App: App.Interface, Sendable {
        public protocol Interface {
            var module: AtlassianJiraContracts4.Rest.AtlassianConnect.V1.App.Module { get }
        }
    }
}

extension AtlassianJiraContracts4.Rest.AtlassianConnect.V1.App: HTTP.Interface {}
