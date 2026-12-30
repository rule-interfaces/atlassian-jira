public import HTTP
public import HTTP_Router_Interface
public import Interface

extension AtlassianJiraContracts3.Project {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ClassificationLevel: ClassificationLevel.Interface, Sendable {
        public protocol Interface {
            var `default`: AtlassianJiraContracts3.Project.ClassificationLevel.Default { get }
        }
    }
}

extension AtlassianJiraContracts3.Project.ClassificationLevel: HTTP.Interface {}
