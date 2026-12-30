public import HTTP
public import HTTP_Router_Interface
public import Interface

extension AtlassianJiraContracts4 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Rest: Rest.Interface, Sendable {
        public protocol Interface {
            var atlassianConnect: AtlassianJiraContracts4.Rest.AtlassianConnect { get }
            var forge: AtlassianJiraContracts4.Rest.Forge { get }
            var `internal`: AtlassianJiraContracts4.Rest.Internal { get }
        }
    }
}

extension AtlassianJiraContracts4.Rest: HTTP.Interface {}
