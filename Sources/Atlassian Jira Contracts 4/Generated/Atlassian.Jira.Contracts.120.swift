public import HTTP
public import HTTP_Router_Interface
public import Interface

extension AtlassianJiraContracts4.Rest {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Internal: Internal.Interface, Sendable {
        public protocol Interface {
            var api: AtlassianJiraContracts4.Rest.Internal.Api { get }
        }
    }
}

extension AtlassianJiraContracts4.Rest.Internal: HTTP.Interface {}
