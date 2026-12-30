public import HTTP
public import HTTP_Router_Interface
public import Interface

extension AtlassianJiraContracts4.Rest.AtlassianConnect.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Addons: Addons.Interface, Sendable {
        public protocol Interface {
            var properties: AtlassianJiraContracts4.Rest.AtlassianConnect.V1.Addons.Properties { get }
        }
    }
}

extension AtlassianJiraContracts4.Rest.AtlassianConnect.V1.Addons: HTTP.Interface {}
