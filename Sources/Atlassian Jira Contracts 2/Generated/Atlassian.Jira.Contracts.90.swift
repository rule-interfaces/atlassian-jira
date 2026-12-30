public import HTTP
public import HTTP_Router_Interface
public import Interface

extension AtlassianJiraContracts2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Jql: Jql.Interface, Sendable {
        public protocol Interface {
            var autocompletedata: AtlassianJiraContracts2.Jql.Autocompletedata { get }
            var function: AtlassianJiraContracts2.Jql.Function { get }
            var match: AtlassianJiraContracts2.Jql.Match { get }
            var parse: AtlassianJiraContracts2.Jql.Parse { get }
            var pdcleaner: AtlassianJiraContracts2.Jql.Pdcleaner { get }
            var sanitize: AtlassianJiraContracts2.Jql.Sanitize { get }
        }
    }
}

extension AtlassianJiraContracts2.Jql: HTTP.Interface {}
