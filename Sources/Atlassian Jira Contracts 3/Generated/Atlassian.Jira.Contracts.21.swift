public import Atlassian_Jira_Types
public import HTTP
public import HTTP_Router_Interface
import IETF_RFC_9110
public import Interface

extension AtlassianJiraContracts3.Plans.Plan {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Trash: Trash.Interface, Sendable {
        public protocol Interface {
            func callAsFunction(planId: Int64) async throws(Atlassian.Jira.Failure)
        }
    }
}

extension AtlassianJiraContracts3.Plans.Plan.Trash: HTTP.Interface {}

extension AtlassianJiraContracts3.Plans.Plan.Trash.Run: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "rest/api/3/plans/plan"
        \.planId
        "trash"
    }
}
