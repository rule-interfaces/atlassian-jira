public import HTTP
public import HTTP_Router_Interface
public import Interface

extension AtlassianJiraContracts3 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Projects: Projects.Interface, Sendable {
        public protocol Interface {
            var fields: AtlassianJiraContracts3.Projects.Fields { get }
        }
    }
}

extension AtlassianJiraContracts3.Projects: HTTP.Interface {}
