public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ExportArchivedIssuesTaskProgressResponse: Hashable, Sendable, JSON.Coded {
        @Named("fileUrl")
        public var fileUrl: String?
        public var payload: String?
        public var progress: Int64?
        public var status: String?
        @Named("submittedTime")
        public var submittedTime: Atlassian.Jira.ExportArchivedIssuesTaskProgressResponse.SubmittedTime?
        @Named("taskId")
        public var taskId: String?

        public init(
            fileUrl: String? = nil,
            payload: String? = nil,
            progress: Int64? = nil,
            status: String? = nil,
            submittedTime: Atlassian.Jira.ExportArchivedIssuesTaskProgressResponse.SubmittedTime? = nil,
            taskId: String? = nil
        ) {
            self.fileUrl = fileUrl
            self.payload = payload
            self.progress = progress
            self.status = status
            self.submittedTime = submittedTime
            self.taskId = taskId
        }
    }
}

extension Atlassian.Jira.ExportArchivedIssuesTaskProgressResponse.SubmittedTime {
    public static var coder: Atlassian.Jira.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try Coder::Coder.Text<IETF.RFC.`3339`.DateTime>.coder.parse(json: json)) }
                if json.isNumber { return .integer(try Int64.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try Coder::Coder.Text<IETF.RFC.`3339`.DateTime>.coder.json(value)
                case .integer(let value): try Int64.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Atlassian.Jira.ExportArchivedIssuesTaskProgressResponse {
    public enum SubmittedTime: Hashable, Sendable, JSON.Coded {
        indirect case text(Coder::Coder.Text<IETF.RFC.`3339`.DateTime>)
        indirect case integer(Int64)
        case other(JSON)
    }
}
