public import HTTP
public import HTTP_Router_Interface
public import Interface

extension AtlassianJiraContracts4.Rest.Internal {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Api: Api.Interface, Sendable {
        public protocol Interface {
            var latest: AtlassianJiraContracts4.Rest.Internal.Api.Latest { get }
        }
    }
}

extension AtlassianJiraContracts4.Rest.Internal.Api: HTTP.Interface {}
