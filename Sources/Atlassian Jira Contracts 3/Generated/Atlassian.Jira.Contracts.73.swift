public import HTTP
public import HTTP_Router_Interface
public import Interface

extension AtlassianJiraContracts3 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Projectvalidate: Projectvalidate.Interface, Sendable {
        public protocol Interface {
            var key: AtlassianJiraContracts3.Projectvalidate.Key { get }
            var validProjectKey: AtlassianJiraContracts3.Projectvalidate.ValidProjectKey { get }
            var validProjectName: AtlassianJiraContracts3.Projectvalidate.ValidProjectName { get }
        }
    }
}

extension AtlassianJiraContracts3.Projectvalidate: HTTP.Interface {}
