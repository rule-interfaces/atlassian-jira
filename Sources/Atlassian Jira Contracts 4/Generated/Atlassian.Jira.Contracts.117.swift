public import HTTP
public import HTTP_Router_Interface
public import Interface

extension AtlassianJiraContracts4.Rest.Internal.Api.Latest {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Worklog: Worklog.Interface, Sendable {
        public protocol Interface {
            var bulk: AtlassianJiraContracts4.Rest.Internal.Api.Latest.Worklog.Bulk { get }
        }
    }
}

extension AtlassianJiraContracts4.Rest.Internal.Api.Latest.Worklog: HTTP.Interface {}
