public import HTTP
public import HTTP_Router_Interface
public import Interface

extension AtlassianJiraContracts2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Instance: Instance.Interface, Sendable {
        public protocol Interface {
            var license: AtlassianJiraContracts2.Instance.License { get }
        }
    }
}

extension AtlassianJiraContracts2.Instance: HTTP.Interface {}
