public import HTTP
public import HTTP_Router_Interface
public import Interface

extension AtlassianJiraContracts1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Auditing: Auditing.Interface, Sendable {
        public protocol Interface {
            var record: AtlassianJiraContracts1.Auditing.Record { get }
        }
    }
}

extension AtlassianJiraContracts1.Auditing: HTTP.Interface {}
