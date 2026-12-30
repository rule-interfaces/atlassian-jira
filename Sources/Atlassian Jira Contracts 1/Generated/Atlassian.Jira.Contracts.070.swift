public import HTTP
public import HTTP_Router_Interface
public import Interface

extension AtlassianJiraContracts1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Expression: Expression.Interface, Sendable {
        public protocol Interface {
            var analyse: AtlassianJiraContracts1.Expression.Analyse { get }
            var eval: AtlassianJiraContracts1.Expression.Eval { get }
            var evaluate: AtlassianJiraContracts1.Expression.Evaluate { get }
        }
    }
}

extension AtlassianJiraContracts1.Expression: HTTP.Interface {}
