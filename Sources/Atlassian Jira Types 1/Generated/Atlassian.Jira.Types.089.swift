import Coder_Macros
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateSchedulingRequest: Hashable, Sendable, JSON.Coded {
        public var estimation: Atlassian.Jira.CreateSchedulingRequest.Estimation
        public var dependencies: Atlassian.Jira.CreateSchedulingRequest.Dependencies?
        @Named("endDate")
        public var endDate: Atlassian.Jira.CreateDateFieldRequest?
        @Named("inferredDates")
        public var inferredDates: Atlassian.Jira.CreateSchedulingRequest.InferredDates?
        @Named("startDate")
        public var startDate: Atlassian.Jira.CreateDateFieldRequest?

        public init(
            estimation: Atlassian.Jira.CreateSchedulingRequest.Estimation,
            dependencies: Atlassian.Jira.CreateSchedulingRequest.Dependencies? = nil,
            endDate: Atlassian.Jira.CreateDateFieldRequest? = nil,
            inferredDates: Atlassian.Jira.CreateSchedulingRequest.InferredDates? = nil,
            startDate: Atlassian.Jira.CreateDateFieldRequest? = nil
        ) {
            self.estimation = estimation
            self.dependencies = dependencies
            self.endDate = endDate
            self.inferredDates = inferredDates
            self.startDate = startDate
        }
    }
}

extension Atlassian.Jira.CreateSchedulingRequest.Dependencies {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "Sequential": .sequential
            case "Concurrent": .concurrent
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .sequential: "Sequential"
        case .concurrent: "Concurrent"
        case .other(let value): value
        }
    }
}

extension Atlassian.Jira.CreateSchedulingRequest.Estimation {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "StoryPoints": .storyPoints
            case "Days": .days
            case "Hours": .hours
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .storyPoints: "StoryPoints"
        case .days: "Days"
        case .hours: "Hours"
        case .other(let value): value
        }
    }
}

extension Atlassian.Jira.CreateSchedulingRequest.InferredDates {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "None": .none
            case "SprintDates": .sprintDates
            case "ReleaseDates": .releaseDates
            case "AnySprintDates": .anySprintDates
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .none: "None"
        case .sprintDates: "SprintDates"
        case .releaseDates: "ReleaseDates"
        case .anySprintDates: "AnySprintDates"
        case .other(let value): value
        }
    }
}

extension Atlassian.Jira.CreateSchedulingRequest {
    public enum Dependencies: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case sequential
        case concurrent
        case other(String)
    }
}

extension Atlassian.Jira.CreateSchedulingRequest {
    public enum Estimation: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case storyPoints
        case days
        case hours
        case other(String)
    }
}

extension Atlassian.Jira.CreateSchedulingRequest {
    public enum InferredDates: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case none
        case sprintDates
        case releaseDates
        case anySprintDates
        case other(String)
    }
}
