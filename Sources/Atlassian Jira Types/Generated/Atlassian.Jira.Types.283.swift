public import Atlassian_Jira_Types_1
import Coder_Macros
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WorkflowDocumentStatus: Hashable, Sendable, JSON.Coded {
        public var description: String?
        public var id: String?
        public var name: String?
        public var scope: Atlassian.Jira.WorkflowScope?
        @Named("statusCategory")
        public var statusCategory: String?
        @Named("statusReference")
        public var statusReference: String?

        public init(description: String? = nil, id: String? = nil, name: String? = nil, scope: Atlassian.Jira.WorkflowScope? = nil, statusCategory: String? = nil, statusReference: String? = nil) {
            self.description = description
            self.id = id
            self.name = name
            self.scope = scope
            self.statusCategory = statusCategory
            self.statusReference = statusReference
        }
    }
}
