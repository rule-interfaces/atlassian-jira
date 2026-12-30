public import HTTP
public import HTTP_Router_Interface
public import Interface

extension AtlassianJiraContracts1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct App: App.Interface, Sendable {
        public protocol Interface {
            var field: AtlassianJiraContracts1.App.Field { get }
        }
    }
}

extension AtlassianJiraContracts1.App: HTTP.Interface {}
