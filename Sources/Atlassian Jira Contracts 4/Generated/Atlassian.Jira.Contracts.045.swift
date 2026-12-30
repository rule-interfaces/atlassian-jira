public import HTTP
public import HTTP_Router_Interface
public import Interface

extension AtlassianJiraContracts4.User {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Viewissue: Viewissue.Interface, Sendable {
        public protocol Interface {
            var search: AtlassianJiraContracts4.User.Viewissue.Search { get }
        }
    }
}

extension AtlassianJiraContracts4.User.Viewissue: HTTP.Interface {}
