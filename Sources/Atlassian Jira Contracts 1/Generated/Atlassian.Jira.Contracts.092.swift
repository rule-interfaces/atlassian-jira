public import HTTP
public import HTTP_Router_Interface
public import Interface

extension AtlassianJiraContracts1.Field.Option {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Suggestions: Suggestions.Interface, Sendable {
        public protocol Interface {
            var edit: AtlassianJiraContracts1.Field.Option.Suggestions.Edit { get }
            var search: AtlassianJiraContracts1.Field.Option.Suggestions.Search { get }
        }
    }
}

extension AtlassianJiraContracts1.Field.Option.Suggestions: HTTP.Interface {}
