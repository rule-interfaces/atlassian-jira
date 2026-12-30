public import HTTP
public import HTTP_Router_Interface
public import Interface

extension AtlassianJiraContracts1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Avatar: Avatar.Interface, Sendable {
        public protocol Interface {
            var system: AtlassianJiraContracts1.Avatar.System { get }
        }
    }
}

extension AtlassianJiraContracts1.Avatar: HTTP.Interface {}
