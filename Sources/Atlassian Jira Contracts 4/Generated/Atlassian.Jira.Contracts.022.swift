public import HTTP
public import HTTP_Router_Interface
public import Interface

extension AtlassianJiraContracts4.UniversalAvatar {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct TypeValue: TypeValue.Interface, Sendable {
        public protocol Interface {
            var owner: AtlassianJiraContracts4.UniversalAvatar.TypeValue.Owner { get }
        }
    }
}

extension AtlassianJiraContracts4.UniversalAvatar.TypeValue: HTTP.Interface {}
