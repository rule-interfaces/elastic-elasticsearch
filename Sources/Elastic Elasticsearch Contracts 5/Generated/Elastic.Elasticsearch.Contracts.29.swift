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

extension ElasticElasticsearchContracts5.Ml.DataFrame.Analytics {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Stats: Stats.Interface, Sendable {
        public protocol Interface {
            func get(
                _ query: ElasticElasticsearchContracts5.Ml.DataFrame.Analytics.Stats.Request.GetQuery
            ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts5.Ml.DataFrame.Analytics.Stats.Reply.GetQuery
            func get(
                id: String,
                _ query: ElasticElasticsearchContracts5.Ml.DataFrame.Analytics.Stats.Request.GetIdQuery
            ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts5.Ml.DataFrame.Analytics.Stats.Reply.GetId
        }
    }
}

extension ElasticElasticsearchContracts5.Ml.DataFrame.Analytics.Stats: HTTP.Interface {}

extension ElasticElasticsearchContracts5.Ml.DataFrame.Analytics.Stats.GetQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "_ml/data_frame/analytics/_stats"
        HTTP.Query.form(ElasticElasticsearchContracts5.Ml.DataFrame.Analytics.Stats.Request.GetQuery.self)
    }
}

extension ElasticElasticsearchContracts5.Ml.DataFrame.Analytics.Stats.GetId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "_ml/data_frame/analytics"
        \.id
        "_stats"
        HTTP.Query.form(ElasticElasticsearchContracts5.Ml.DataFrame.Analytics.Stats.Request.GetIdQuery.self)
    }
}

extension ElasticElasticsearchContracts5.Ml.DataFrame.Analytics.Stats {
    public enum Request {}
}

extension ElasticElasticsearchContracts5.Ml.DataFrame.Analytics.Stats.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var allowNoMatch: Bool?
        public var from: Int64?
        public var size: Int64?
        public var verbose: Bool?

        public init(allowNoMatch: Bool? = nil, from: Int64? = nil, size: Int64? = nil, verbose: Bool? = nil) {
            self.allowNoMatch = allowNoMatch
            self.from = from
            self.size = size
            self.verbose = verbose
        }
    }
}

extension ElasticElasticsearchContracts5.Ml.DataFrame.Analytics.Stats.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetIdQuery: Hashable, Sendable, Form.Coded {
        public var allowNoMatch: Bool?
        public var from: Int64?
        public var size: Int64?
        public var verbose: Bool?

        public init(allowNoMatch: Bool? = nil, from: Int64? = nil, size: Int64? = nil, verbose: Bool? = nil) {
            self.allowNoMatch = allowNoMatch
            self.from = from
            self.size = size
            self.verbose = verbose
        }
    }
}

extension ElasticElasticsearchContracts5.Ml.DataFrame.Analytics.Stats {
    public enum Reply {}
}

extension ElasticElasticsearchContracts5.Ml.DataFrame.Analytics.Stats.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetQuery: Hashable, Sendable, JSON.Coded {
        public var count: Int64
        public var dataFrameAnalytics: [Elastic.Elasticsearch.MlDataframeAnalytics]

        public init(count: Int64, dataFrameAnalytics: [Elastic.Elasticsearch.MlDataframeAnalytics]) {
            self.count = count
            self.dataFrameAnalytics = dataFrameAnalytics
        }
    }
}

extension ElasticElasticsearchContracts5.Ml.DataFrame.Analytics.Stats.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetId: Hashable, Sendable, JSON.Coded {
        public var count: Int64
        public var dataFrameAnalytics: [Elastic.Elasticsearch.MlDataframeAnalytics]

        public init(count: Int64, dataFrameAnalytics: [Elastic.Elasticsearch.MlDataframeAnalytics]) {
            self.count = count
            self.dataFrameAnalytics = dataFrameAnalytics
        }
    }
}
