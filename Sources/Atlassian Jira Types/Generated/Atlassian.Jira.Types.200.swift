public import Atlassian_Jira_Types_1
public import Coder
import Coder_Macros
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WorkflowScheme: Hashable, Sendable, JSON.Coded {
        @Named("defaultWorkflow")
        public var defaultWorkflow: String?
        public var description: String?
        public var draft: Bool?
        public var id: Int64?
        @Named("issueTypeMappings")
        public var issueTypeMappings: [String: String]?
        @Named("issueTypes")
        public var issueTypes: [String: Atlassian.Jira.IssueTypeDetails]?
        @Named("lastModified")
        public var lastModified: String?
        @Named("lastModifiedUser")
        public var lastModifiedUser: Atlassian.Jira.User?
        public var name: String?
        @Named("originalDefaultWorkflow")
        public var originalDefaultWorkflow: String?
        @Named("originalIssueTypeMappings")
        public var originalIssueTypeMappings: [String: String]?
        public var `self`: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        @Named("updateDraftIfNeeded")
        public var updateDraftIfNeeded: Bool?

        public init(
            defaultWorkflow: String? = nil,
            description: String? = nil,
            draft: Bool? = nil,
            id: Int64? = nil,
            issueTypeMappings: [String: String]? = nil,
            issueTypes: [String: Atlassian.Jira.IssueTypeDetails]? = nil,
            lastModified: String? = nil,
            lastModifiedUser: Atlassian.Jira.User? = nil,
            name: String? = nil,
            originalDefaultWorkflow: String? = nil,
            originalIssueTypeMappings: [String: String]? = nil,
            self _self: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            updateDraftIfNeeded: Bool? = nil
        ) {
            self.defaultWorkflow = defaultWorkflow
            self.description = description
            self.draft = draft
            self.id = id
            self.issueTypeMappings = issueTypeMappings
            self.issueTypes = issueTypes
            self.lastModified = lastModified
            self.lastModifiedUser = lastModifiedUser
            self.name = name
            self.originalDefaultWorkflow = originalDefaultWorkflow
            self.originalIssueTypeMappings = originalIssueTypeMappings
            self.`self` = _self
            self.updateDraftIfNeeded = updateDraftIfNeeded
        }
    }
}
