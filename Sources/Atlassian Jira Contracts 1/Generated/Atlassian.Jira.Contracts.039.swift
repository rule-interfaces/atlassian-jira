public import HTTP
public import HTTP_Router_Interface
public import Interface

extension AtlassianJiraContracts1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Changelog: Changelog.Interface, Sendable {
        public protocol Interface {
            var bulkfetch: AtlassianJiraContracts1.Changelog.Bulkfetch { get }
        }
    }
}

extension AtlassianJiraContracts1.Changelog: HTTP.Interface {}
