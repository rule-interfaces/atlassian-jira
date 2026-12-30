public import Atlassian_Jira_Types_1
public import Coder
import Coder_Macros
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TaskProgressOfRemoveOptionFromIssuesResult: Hashable, Sendable, JSON.Coded {
        @Named("elapsedRuntime")
        public var elapsedRuntime: Int64
        public var id: String
        @Named("lastUpdate")
        public var lastUpdate: Int64
        public var progress: Int64
        public var `self`: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        public var status: Atlassian.Jira.TaskProgressOfRemoveOptionFromIssuesResult.Status
        public var submitted: Int64
        @Named("submittedBy")
        public var submittedBy: Int64
        public var description: String?
        public var finished: Int64?
        public var message: String?
        public var result: Atlassian.Jira.RemoveOptionFromIssuesResult?
        public var started: Int64?

        public init(
            elapsedRuntime: Int64,
            id: String,
            lastUpdate: Int64,
            progress: Int64,
            self _self: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
            status: Atlassian.Jira.TaskProgressOfRemoveOptionFromIssuesResult.Status,
            submitted: Int64,
            submittedBy: Int64,
            description: String? = nil,
            finished: Int64? = nil,
            message: String? = nil,
            result: Atlassian.Jira.RemoveOptionFromIssuesResult? = nil,
            started: Int64? = nil
        ) {
            self.elapsedRuntime = elapsedRuntime
            self.id = id
            self.lastUpdate = lastUpdate
            self.progress = progress
            self.`self` = _self
            self.status = status
            self.submitted = submitted
            self.submittedBy = submittedBy
            self.description = description
            self.finished = finished
            self.message = message
            self.result = result
            self.started = started
        }
    }
}

extension Atlassian.Jira.TaskProgressOfRemoveOptionFromIssuesResult.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ENQUEUED": .enqueued
            case "RUNNING": .running
            case "COMPLETE": .complete
            case "FAILED": .failed
            case "CANCEL_REQUESTED": .cancelRequested
            case "CANCELLED": .cancelled
            case "DEAD": .dead
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .enqueued: "ENQUEUED"
        case .running: "RUNNING"
        case .complete: "COMPLETE"
        case .failed: "FAILED"
        case .cancelRequested: "CANCEL_REQUESTED"
        case .cancelled: "CANCELLED"
        case .dead: "DEAD"
        case .other(let value): value
        }
    }
}

extension Atlassian.Jira.TaskProgressOfRemoveOptionFromIssuesResult {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case enqueued
        case running
        case complete
        case failed
        case cancelRequested
        case cancelled
        case dead
        case other(String)
    }
}
