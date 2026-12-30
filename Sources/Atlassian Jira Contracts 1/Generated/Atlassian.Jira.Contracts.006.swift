public import HTTP
public import HTTP_Router_Interface
public import Interface

extension AtlassianJiraContracts1.Agents {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Sessions: Sessions.Interface, Sendable {
        public protocol Interface {
            var search: AtlassianJiraContracts1.Agents.Sessions.Search { get }
        }
    }
}

extension AtlassianJiraContracts1.Agents.Sessions: HTTP.Interface {}
