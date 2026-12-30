public import HTTP
public import HTTP_Router_Interface
public import Interface

extension AtlassianJiraContracts4.Rest {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct AtlassianConnect: AtlassianConnect.Interface, Sendable {
        public protocol Interface {
            var v1: AtlassianJiraContracts4.Rest.AtlassianConnect.V1 { get }
        }
    }
}

extension AtlassianJiraContracts4.Rest.AtlassianConnect: HTTP.Interface {}
