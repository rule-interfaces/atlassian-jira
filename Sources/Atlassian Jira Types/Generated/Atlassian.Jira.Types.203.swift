public import Atlassian_Jira_Types_1
public import Coder
import Coder_Macros
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WorkflowRulesSearchDetails: Hashable, Sendable, JSON.Coded {
        @Named("invalidRules")
        public var invalidRules: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]?
        @Named("validRules")
        public var validRules: [Atlassian.Jira.WorkflowTransitionRules]?
        @Named("workflowEntityId")
        public var workflowEntityId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?

        public init(
            invalidRules: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]? = nil,
            validRules: [Atlassian.Jira.WorkflowTransitionRules]? = nil,
            workflowEntityId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil
        ) {
            self.invalidRules = invalidRules
            self.validRules = validRules
            self.workflowEntityId = workflowEntityId
        }
    }
}
