public import HTTP
public import HTTP_Router_Interface
public import Interface

extension AtlassianJiraContracts2.Issues {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Archive: Archive.Interface, Sendable {
        public protocol Interface {
            var export: AtlassianJiraContracts2.Issues.Archive.Export { get }
        }
    }
}

extension AtlassianJiraContracts2.Issues.Archive: HTTP.Interface {}
