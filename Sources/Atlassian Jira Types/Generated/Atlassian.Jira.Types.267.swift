public import Atlassian_Jira_Types_1
public import Coder
import Coder_Macros
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProjectIssueTypesHierarchyLevel: Hashable, Sendable, JSON.Coded {
        @Named("entityId")
        public var entityId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        @Named("issueTypes")
        public var issueTypes: [Atlassian.Jira.IssueTypeInfo]?
        public var level: Int32?
        public var name: String?

        public init(entityId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil, issueTypes: [Atlassian.Jira.IssueTypeInfo]? = nil, level: Int32? = nil, name: String? = nil) {
            self.entityId = entityId
            self.issueTypes = issueTypes
            self.level = level
            self.name = name
        }
    }
}
