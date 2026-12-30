public import HTTP
public import HTTP_Router_Interface
public import Interface

extension AtlassianJiraContracts1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Config: Config.Interface, Sendable {
        public protocol Interface {
            var fieldschemes: AtlassianJiraContracts1.Config.Fieldschemes { get }
        }
    }
}

extension AtlassianJiraContracts1.Config: HTTP.Interface {}
