public import HTTP
public import HTTP_Router_Interface
public import Interface

extension AtlassianJiraContracts1.Agents.Bulk {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Invoke: Invoke.Interface, Sendable {
        public protocol Interface {
            var batch: AtlassianJiraContracts1.Agents.Bulk.Invoke.Batch { get }
            var uniform: AtlassianJiraContracts1.Agents.Bulk.Invoke.Uniform { get }
        }
    }
}

extension AtlassianJiraContracts1.Agents.Bulk.Invoke: HTTP.Interface {}
