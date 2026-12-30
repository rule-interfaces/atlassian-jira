public import HTTP
public import HTTP_Router_Interface
public import Interface

extension AtlassianJiraContracts3 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Plans: Plans.Interface, Sendable {
        public protocol Interface {
            var plan: AtlassianJiraContracts3.Plans.Plan { get }
        }
    }
}

extension AtlassianJiraContracts3.Plans: HTTP.Interface {}
