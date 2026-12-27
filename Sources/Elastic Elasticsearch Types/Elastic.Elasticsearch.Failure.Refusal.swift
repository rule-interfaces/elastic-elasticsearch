import Byte
public import Coder
public import Elastic_Elasticsearch_Types_1
public import HTTP
public import HTTP_Router
public import IETF_RFC_9110
import JSON

extension Elastic.Elasticsearch.Failure {
    @frozen public struct Refusal: Sendable {
        public init() {}
    }
}

extension Elastic.Elasticsearch.Failure.Refusal: Coding {
    public typealias Input = HTTP.Router.Response
    public typealias Output = Elastic.Elasticsearch.Failure
    public typealias Buffer = HTTP.Router.Response
    public typealias Failure = HTTP.Router.Error
    public typealias Body = Never

    public func parse(_ input: inout HTTP.Router.Response) throws(HTTP.Router.Error) -> Elastic.Elasticsearch.Failure {
        guard input.status.isClientError || input.status.isServerError else { throw .mismatch }
        var explanation: Elastic.Elasticsearch.Failure.Explanation?
        if let content = input.content, !content.isEmpty {
            do throws(JSON.Error) {
                explanation = try Elastic.Elasticsearch.Failure.Explanation.coder.parse(content.span)
            } catch {
                explanation = nil
            }
        }
        input.content = nil
        return .refused(input.status, type: explanation?.type, reason: explanation?.reason)
    }

    public func serialize(_ output: Elastic.Elasticsearch.Failure, into buffer: inout HTTP.Router.Response) throws(HTTP.Router.Error) {
        guard case .refused(let status, let type, let reason) = output else { throw .unprintable }
        buffer.status = status
        guard type != nil || reason != nil else {
            buffer.content = nil
            return
        }
        var text: [UInt8] = []
        do throws(JSON.Error) {
            try Elastic.Elasticsearch.Failure.Explanation.coder.serialize(.init(type: type, reason: reason), into: &text)
        } catch {
            throw .unprintable
        }
        buffer.content = text.map(Byte.init(bitPattern:))
    }
}

extension Elastic.Elasticsearch.Failure.Refusal: Swift.Equatable {}
extension Elastic.Elasticsearch.Failure.Refusal: Swift.Hashable {}
