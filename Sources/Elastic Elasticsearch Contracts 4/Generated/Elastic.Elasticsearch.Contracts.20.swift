public import Elastic_Elasticsearch_Types
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension ElasticElasticsearchContracts4.Ingest.Processor {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Grok: Grok.Interface, Sendable {
        public protocol Interface {
            func get() async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts4.Ingest.Processor.Grok.Reply.Get
        }
    }
}

extension ElasticElasticsearchContracts4.Ingest.Processor.Grok: HTTP.Interface {}

extension ElasticElasticsearchContracts4.Ingest.Processor.Grok.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "_ingest/processor/grok"
    }
}

extension ElasticElasticsearchContracts4.Ingest.Processor.Grok {
    public enum Reply {}
}

extension ElasticElasticsearchContracts4.Ingest.Processor.Grok.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var patterns: [String: String]

        public init(patterns: [String: String]) {
            self.patterns = patterns
        }
    }
}
