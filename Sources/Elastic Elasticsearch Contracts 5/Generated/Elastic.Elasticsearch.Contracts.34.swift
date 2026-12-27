public import Elastic_Elasticsearch_Types
public import Elastic_Elasticsearch_Types_4
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension ElasticElasticsearchContracts5.Ml.Datafeeds {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Stats: Stats.Interface, Sendable {
        public protocol Interface {
            func get(
                datafeedId: String,
                _ query: ElasticElasticsearchContracts5.Ml.Datafeeds.Stats.Request.GetDatafeedIdQuery
            ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts5.Ml.Datafeeds.Stats.Reply.GetDatafeedId
            func get(
                _ query: ElasticElasticsearchContracts5.Ml.Datafeeds.Stats.Request.GetQuery
            ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts5.Ml.Datafeeds.Stats.Reply.GetQuery
        }
    }
}

extension ElasticElasticsearchContracts5.Ml.Datafeeds.Stats: HTTP.Interface {}

extension ElasticElasticsearchContracts5.Ml.Datafeeds.Stats.GetDatafeedId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "_ml/datafeeds"
        \.datafeedId
        "_stats"
        HTTP.Query.form(ElasticElasticsearchContracts5.Ml.Datafeeds.Stats.Request.GetDatafeedIdQuery.self)
    }
}

extension ElasticElasticsearchContracts5.Ml.Datafeeds.Stats.GetQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "_ml/datafeeds/_stats"
        HTTP.Query.form(ElasticElasticsearchContracts5.Ml.Datafeeds.Stats.Request.GetQuery.self)
    }
}

extension ElasticElasticsearchContracts5.Ml.Datafeeds.Stats {
    public enum Request {}
}

extension ElasticElasticsearchContracts5.Ml.Datafeeds.Stats.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetDatafeedIdQuery: Hashable, Sendable, Form.Coded {
        public var allowNoMatch: Bool?

        public init(allowNoMatch: Bool? = nil) {
            self.allowNoMatch = allowNoMatch
        }
    }
}

extension ElasticElasticsearchContracts5.Ml.Datafeeds.Stats.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var allowNoMatch: Bool?

        public init(allowNoMatch: Bool? = nil) {
            self.allowNoMatch = allowNoMatch
        }
    }
}

extension ElasticElasticsearchContracts5.Ml.Datafeeds.Stats {
    public enum Reply {}
}

extension ElasticElasticsearchContracts5.Ml.Datafeeds.Stats.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetDatafeedId: Hashable, Sendable, JSON.Coded {
        public var count: Int64
        public var datafeeds: [Elastic.Elasticsearch.MlDatafeedStats]

        public init(count: Int64, datafeeds: [Elastic.Elasticsearch.MlDatafeedStats]) {
            self.count = count
            self.datafeeds = datafeeds
        }
    }
}

extension ElasticElasticsearchContracts5.Ml.Datafeeds.Stats.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetQuery: Hashable, Sendable, JSON.Coded {
        public var count: Int64
        public var datafeeds: [Elastic.Elasticsearch.MlDatafeedStats]

        public init(count: Int64, datafeeds: [Elastic.Elasticsearch.MlDatafeedStats]) {
            self.count = count
            self.datafeeds = datafeeds
        }
    }
}
