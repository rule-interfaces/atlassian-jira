public import HTTP
public import HTTP_Router_Interface
public import Interface

extension AtlassianJiraContracts2.Issue.Agents {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Sessions: Sessions.Interface, Sendable {
        public protocol Interface {
            var repositories: AtlassianJiraContracts2.Issue.Agents.Sessions.Repositories { get }
        }
    }
}

extension AtlassianJiraContracts2.Issue.Agents.Sessions: HTTP.Interface {}
