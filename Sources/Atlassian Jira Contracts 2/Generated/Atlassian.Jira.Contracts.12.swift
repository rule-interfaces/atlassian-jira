public import HTTP
public import HTTP_Router_Interface
public import Interface

extension AtlassianJiraContracts2.Forge.Panel {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Action: Action.Interface, Sendable {
        public protocol Interface {
            var bulk: AtlassianJiraContracts2.Forge.Panel.Action.Bulk { get }
        }
    }
}

extension AtlassianJiraContracts2.Forge.Panel.Action: HTTP.Interface {}
