public import Atlassian_Jira_Types_1
import Coder_Macros
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PrioritySchemeWithPaginatedPrioritiesAndProjects: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var name: String
        public var `default`: Bool?
        @Named("defaultPriorityId")
        public var defaultPriorityId: String?
        public var description: String?
        @Named("isDefault")
        public var isDefault: Bool?
        public var priorities: Atlassian.Jira.PriorityWithSequencePage?
        public var projects: Atlassian.Jira.ProjectDetailsPage?
        public var `self`: String?
        @JSON_Macros::Rest
        public var additional: [String: JSON]

        public init(
            id: String,
            name: String,
            default: Bool? = nil,
            defaultPriorityId: String? = nil,
            description: String? = nil,
            isDefault: Bool? = nil,
            priorities: Atlassian.Jira.PriorityWithSequencePage? = nil,
            projects: Atlassian.Jira.ProjectDetailsPage? = nil,
            self _self: String? = nil,
            additional: [String: JSON] = [:]
        ) {
            self.id = id
            self.name = name
            self.`default` = `default`
            self.defaultPriorityId = defaultPriorityId
            self.description = description
            self.isDefault = isDefault
            self.priorities = priorities
            self.projects = projects
            self.`self` = _self
            self.additional = additional
        }
    }
}
