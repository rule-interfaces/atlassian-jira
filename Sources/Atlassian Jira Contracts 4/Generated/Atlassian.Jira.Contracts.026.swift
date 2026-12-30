public import HTTP
public import HTTP_Router_Interface
public import Interface

extension AtlassianJiraContracts4.UniversalAvatar {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct View: View.Interface, Sendable {
        public protocol Interface {
            var typeValue: AtlassianJiraContracts4.UniversalAvatar.View.TypeValue { get }
        }
    }
}

extension AtlassianJiraContracts4.UniversalAvatar.View: HTTP.Interface {}
