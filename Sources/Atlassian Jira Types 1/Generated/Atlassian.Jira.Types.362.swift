import Coder_Macros
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WorkflowSchemePayload: Hashable, Sendable, JSON.Coded {
        @Named("defaultWorkflow")
        public var defaultWorkflow: String?
        public var description: String?
        @Named("explicitMappings")
        public var explicitMappings: [String: String]?
        public var name: String?
        @Named("onConflict")
        public var onConflict: Atlassian.Jira.WorkflowSchemePayload.OnConflict?
        public var pcri: String?

        public init(
            defaultWorkflow: String? = nil,
            description: String? = nil,
            explicitMappings: [String: String]? = nil,
            name: String? = nil,
            onConflict: Atlassian.Jira.WorkflowSchemePayload.OnConflict? = nil,
            pcri: String? = nil
        ) {
            self.defaultWorkflow = defaultWorkflow
            self.description = description
            self.explicitMappings = explicitMappings
            self.name = name
            self.onConflict = onConflict
            self.pcri = pcri
        }
    }
}

extension Atlassian.Jira.WorkflowSchemePayload.OnConflict {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "FAIL": .fail
            case "USE": .use
            case "NEW": .new
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .fail: "FAIL"
        case .use: "USE"
        case .new: "NEW"
        case .other(let value): value
        }
    }
}

extension Atlassian.Jira.WorkflowSchemePayload {
    public enum OnConflict: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case fail
        case use
        case new
        case other(String)
    }
}
