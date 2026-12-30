public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_3986
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TaskProgress: Hashable, Sendable, JSON.Coded {
        @Named("elapsedRuntime")
        public var elapsedRuntime: Int64
        public var id: String
        @Named("lastUpdate")
        public var lastUpdate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var progress: Int64
        public var `self`: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        public var status: Atlassian.Jira.TaskProgress.Status
        @Named("submittedBy")
        public var submittedBy: Int64
        public var description: String?
        public var finished: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var message: String?
        public var result: JSON?
        public var started: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var submitted: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            elapsedRuntime: Int64,
            id: String,
            lastUpdate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            progress: Int64,
            self _self: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
            status: Atlassian.Jira.TaskProgress.Status,
            submittedBy: Int64,
            description: String? = nil,
            finished: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            message: String? = nil,
            result: JSON? = nil,
            started: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            submitted: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.elapsedRuntime = elapsedRuntime
            self.id = id
            self.lastUpdate = lastUpdate
            self.progress = progress
            self.`self` = _self
            self.status = status
            self.submittedBy = submittedBy
            self.description = description
            self.finished = finished
            self.message = message
            self.result = result
            self.started = started
            self.submitted = submitted
        }
    }
}

extension Atlassian.Jira.TaskProgress.Status {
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

extension Atlassian.Jira.TaskProgress {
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
