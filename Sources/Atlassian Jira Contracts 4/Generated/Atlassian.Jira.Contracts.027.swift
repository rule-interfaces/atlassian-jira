public import HTTP
public import HTTP_Router_Interface
public import Interface

extension AtlassianJiraContracts4 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct UniversalAvatar: UniversalAvatar.Interface, Sendable {
        public protocol Interface {
            var typeValue: AtlassianJiraContracts4.UniversalAvatar.TypeValue { get }
            var view: AtlassianJiraContracts4.UniversalAvatar.View { get }
        }
    }
}

extension AtlassianJiraContracts4.UniversalAvatar: HTTP.Interface {}
