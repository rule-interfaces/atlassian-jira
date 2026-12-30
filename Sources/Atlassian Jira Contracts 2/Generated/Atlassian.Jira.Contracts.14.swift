public import HTTP
public import HTTP_Router_Interface
public import Interface

extension AtlassianJiraContracts2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Forge: Forge.Interface, Sendable {
        public protocol Interface {
            var panel: AtlassianJiraContracts2.Forge.Panel { get }
        }
    }
}

extension AtlassianJiraContracts2.Forge: HTTP.Interface {}
