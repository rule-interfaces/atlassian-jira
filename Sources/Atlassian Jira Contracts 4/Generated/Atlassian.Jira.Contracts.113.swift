public import HTTP
public import HTTP_Router_Interface
public import Interface

extension AtlassianJiraContracts4.Rest.Forge.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct App: App.Interface, Sendable {
        public protocol Interface {
            var properties: AtlassianJiraContracts4.Rest.Forge.V1.App.Properties { get }
        }
    }
}

extension AtlassianJiraContracts4.Rest.Forge.V1.App: HTTP.Interface {}
