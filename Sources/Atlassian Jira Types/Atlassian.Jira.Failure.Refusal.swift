public import Atlassian_Jira_Types_1
import Byte
public import Coder
public import HTTP
public import HTTP_Router
public import IETF_RFC_9110
import JSON

extension Atlassian.Jira.Failure {
    @frozen public struct Refusal: Sendable {
        public init() {}
    }
}

extension Atlassian.Jira.Failure.Refusal: Coding {
    public typealias Input = HTTP.Router.Response
    public typealias Output = Atlassian.Jira.Failure
    public typealias Buffer = HTTP.Router.Response
    public typealias Failure = HTTP.Router.Error
    public typealias Body = Never

    public func parse(_ input: inout HTTP.Router.Response) throws(HTTP.Router.Error) -> Atlassian.Jira.Failure {
        guard input.status.isClientError || input.status.isServerError else { throw .mismatch }
        var explanation: Atlassian.Jira.Failure.Explanation?
        if let content = input.content, !content.isEmpty {
            do throws(JSON.Error) {
                explanation = try Atlassian.Jira.Failure.Explanation.coder.parse(content.span)
            } catch {
                explanation = nil
            }
        }
        input.content = nil
        let messages = explanation?.messages ?? explanation?.message.map { [$0] } ?? []
        return .refused(input.status, messages: messages, fields: explanation?.fields ?? [:])
    }

    public func serialize(_ output: Atlassian.Jira.Failure, into buffer: inout HTTP.Router.Response) throws(HTTP.Router.Error) {
        guard case .refused(let status, let messages, let fields) = output else { throw .unprintable }
        buffer.status = status
        var text: [UInt8] = []
        do throws(JSON.Error) {
            try Atlassian.Jira.Failure.Explanation.coder.serialize(Atlassian.Jira.Failure.Explanation(messages: messages, fields: fields), into: &text)
        } catch {
            throw .unprintable
        }
        buffer.content = text.map(Byte.init(bitPattern:))
    }
}

extension Atlassian.Jira.Failure.Refusal: Swift.Equatable {}
extension Atlassian.Jira.Failure.Refusal: Swift.Hashable {}
