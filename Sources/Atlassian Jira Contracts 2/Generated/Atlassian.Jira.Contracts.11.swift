public import HTTP
public import HTTP_Router_Interface
public import Interface

extension AtlassianJiraContracts2.Forge.Panel.Action {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Bulk: Bulk.Interface, Sendable {
        public protocol Interface {
            var async: AtlassianJiraContracts2.Forge.Panel.Action.Bulk.Async { get }
            var status: AtlassianJiraContracts2.Forge.Panel.Action.Bulk.Status { get }
        }
    }
}

extension AtlassianJiraContracts2.Forge.Panel.Action.Bulk: HTTP.Interface {}
