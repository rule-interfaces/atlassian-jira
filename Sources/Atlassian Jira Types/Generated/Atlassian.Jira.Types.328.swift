public import Atlassian_Jira_Types_1
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WorkflowStatusPayload: Hashable, Sendable, JSON.Coded {
        public var layout: Atlassian.Jira.WorkflowStatusLayoutPayload?
        public var pcri: String?
        public var properties: [String: String]?

        public init(layout: Atlassian.Jira.WorkflowStatusLayoutPayload? = nil, pcri: String? = nil, properties: [String: String]? = nil) {
            self.layout = layout
            self.pcri = pcri
            self.properties = properties
        }
    }
}
