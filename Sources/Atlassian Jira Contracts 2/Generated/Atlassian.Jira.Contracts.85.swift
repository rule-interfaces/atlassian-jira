public import HTTP
public import HTTP_Router_Interface
public import Interface

extension AtlassianJiraContracts2.Jql {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Function: Function.Interface, Sendable {
        public protocol Interface {
            var computation: AtlassianJiraContracts2.Jql.Function.Computation { get }
        }
    }
}

extension AtlassianJiraContracts2.Jql.Function: HTTP.Interface {}
