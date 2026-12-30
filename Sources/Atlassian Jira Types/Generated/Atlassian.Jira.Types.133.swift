public import Atlassian_Jira_Types_1
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdatePrioritiesInSchemeRequest: Hashable, Sendable, JSON.Coded {
        public var add: Atlassian.Jira.PrioritySchemeChangesWithoutMappings?
        public var remove: Atlassian.Jira.PrioritySchemeChangesWithoutMappings?
        @JSON_Macros::Rest
        public var additional: [String: JSON]

        public init(add: Atlassian.Jira.PrioritySchemeChangesWithoutMappings? = nil, remove: Atlassian.Jira.PrioritySchemeChangesWithoutMappings? = nil, additional: [String: JSON] = [:]) {
            self.add = add
            self.remove = remove
            self.additional = additional
        }
    }
}
