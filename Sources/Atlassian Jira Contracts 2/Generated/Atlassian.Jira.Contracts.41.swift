public import HTTP
public import HTTP_Router_Interface
public import Interface

extension AtlassianJiraContracts2.Issue {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Agents: Agents.Interface, Sendable {
        public protocol Interface {
            var sessions: AtlassianJiraContracts2.Issue.Agents.Sessions { get }
        }
    }
}

extension AtlassianJiraContracts2.Issue.Agents: HTTP.Interface {}
