public import Elastic_Elasticsearch_Types_1
public import IETF_RFC_9110

extension Elastic.Elasticsearch {
    @frozen public enum Failure: Swift.Error, Hashable, Sendable {
        case refused(IETF.RFC.`9110`.Status, type: String?, reason: String?)
        case unreachable
        case unreadable
    }
}
