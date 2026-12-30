public import Atlassian_Jira_Types_1
import Coder_Macros
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RedactionJobStatusResponse: Hashable, Sendable, JSON.Coded {
        @Named("bulkRedactionResponse")
        public var bulkRedactionResponse: Atlassian.Jira.BulkRedactionResponse?
        @Named("jobStatus")
        public var jobStatus: Atlassian.Jira.RedactionJobStatusResponse.JobStatus?

        public init(bulkRedactionResponse: Atlassian.Jira.BulkRedactionResponse? = nil, jobStatus: Atlassian.Jira.RedactionJobStatusResponse.JobStatus? = nil) {
            self.bulkRedactionResponse = bulkRedactionResponse
            self.jobStatus = jobStatus
        }
    }
}

extension Atlassian.Jira.RedactionJobStatusResponse.JobStatus {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "PENDING": .pending
            case "IN_PROGRESS": .inProgress
            case "COMPLETED": .completed
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .pending: "PENDING"
        case .inProgress: "IN_PROGRESS"
        case .completed: "COMPLETED"
        case .other(let value): value
        }
    }
}

extension Atlassian.Jira.RedactionJobStatusResponse {
    public enum JobStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case pending
        case inProgress
        case completed
        case other(String)
    }
}
