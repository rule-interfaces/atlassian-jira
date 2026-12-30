public import HTTP
public import HTTP_Router_Interface
public import Interface

extension AtlassianJiraContracts2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Issues: Issues.Interface, Sendable {
        public protocol Interface {
            var archive: AtlassianJiraContracts2.Issues.Archive { get }
        }
    }
}

extension AtlassianJiraContracts2.Issues: HTTP.Interface {}
