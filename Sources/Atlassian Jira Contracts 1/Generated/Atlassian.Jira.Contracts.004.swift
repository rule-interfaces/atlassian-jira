public import HTTP
public import HTTP_Router_Interface
public import Interface

extension AtlassianJiraContracts1.Agents {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Bulk: Bulk.Interface, Sendable {
        public protocol Interface {
            var invoke: AtlassianJiraContracts1.Agents.Bulk.Invoke { get }
        }
    }
}

extension AtlassianJiraContracts1.Agents.Bulk: HTTP.Interface {}
