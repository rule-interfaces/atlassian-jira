public import HTTP
public import HTTP_Router_Interface
public import Interface

extension AtlassianJiraContracts4.User {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Permission: Permission.Interface, Sendable {
        public protocol Interface {
            var search: AtlassianJiraContracts4.User.Permission.Search { get }
        }
    }
}

extension AtlassianJiraContracts4.User.Permission: HTTP.Interface {}
