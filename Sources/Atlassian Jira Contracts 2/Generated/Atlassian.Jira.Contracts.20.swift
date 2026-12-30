public import HTTP
public import HTTP_Router_Interface
public import Interface

extension AtlassianJiraContracts2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Groups: Groups.Interface, Sendable {
        public protocol Interface {
            var picker: AtlassianJiraContracts2.Groups.Picker { get }
        }
    }
}

extension AtlassianJiraContracts2.Groups: HTTP.Interface {}
