public import HTTP
public import HTTP_Router_Interface
public import Interface

extension AtlassianJiraContracts1.App {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Field: Field.Interface, Sendable {
        public protocol Interface {
            var context: AtlassianJiraContracts1.App.Field.Context { get }
            var value: AtlassianJiraContracts1.App.Field.Value { get }
        }
    }
}

extension AtlassianJiraContracts1.App.Field: HTTP.Interface {}
