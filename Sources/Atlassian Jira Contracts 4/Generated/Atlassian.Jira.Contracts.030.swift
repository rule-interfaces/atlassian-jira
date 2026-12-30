public import HTTP
public import HTTP_Router_Interface
public import Interface

extension AtlassianJiraContracts4.User {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Assignable: Assignable.Interface, Sendable {
        public protocol Interface {
            var multiProjectSearch: AtlassianJiraContracts4.User.Assignable.MultiProjectSearch { get }
            var search: AtlassianJiraContracts4.User.Assignable.Search { get }
        }
    }
}

extension AtlassianJiraContracts4.User.Assignable: HTTP.Interface {}
