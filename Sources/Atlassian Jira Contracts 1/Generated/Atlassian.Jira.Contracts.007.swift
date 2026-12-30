public import HTTP
public import HTTP_Router_Interface
public import Interface

extension AtlassianJiraContracts1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Agents: Agents.Interface, Sendable {
        public protocol Interface {
            var bulk: AtlassianJiraContracts1.Agents.Bulk { get }
            var sessions: AtlassianJiraContracts1.Agents.Sessions { get }
        }
    }
}

extension AtlassianJiraContracts1.Agents: HTTP.Interface {}
