public import HTTP
public import HTTP_Router_Interface
public import Interface

extension AtlassianJiraContracts1.App.Field {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Context: Context.Interface, Sendable {
        public protocol Interface {
            var configuration: AtlassianJiraContracts1.App.Field.Context.Configuration { get }
        }
    }
}

extension AtlassianJiraContracts1.App.Field.Context: HTTP.Interface {}
