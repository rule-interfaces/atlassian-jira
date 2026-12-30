public import HTTP
public import HTTP_Router_Interface
public import Interface

extension AtlassianJiraContracts4.Rest.Internal.Api {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Latest: Latest.Interface, Sendable {
        public protocol Interface {
            var worklog: AtlassianJiraContracts4.Rest.Internal.Api.Latest.Worklog { get }
        }
    }
}

extension AtlassianJiraContracts4.Rest.Internal.Api.Latest: HTTP.Interface {}
