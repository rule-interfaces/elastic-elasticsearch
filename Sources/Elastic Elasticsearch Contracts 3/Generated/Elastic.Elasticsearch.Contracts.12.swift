public import Elastic_Elasticsearch_Types
public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_3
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

extension ElasticElasticsearchContracts3.DataStream {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Lifecycle: Lifecycle.Interface, Sendable {
        public protocol Interface {
            func get(
                name: String,
                _ query: ElasticElasticsearchContracts3.DataStream.Lifecycle.Request.GetQuery
            ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts3.DataStream.Lifecycle.Reply.Get
            func replace(
                name: String,
                _ query: ElasticElasticsearchContracts3.DataStream.Lifecycle.Request.ReplaceQuery,
                _ request: ElasticElasticsearchContracts3.DataStream.Lifecycle.Request.Replace
            ) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.AcknowledgedResponseBase
            func delete(
                name: String,
                _ query: ElasticElasticsearchContracts3.DataStream.Lifecycle.Request.DeleteQuery
            ) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.AcknowledgedResponseBase
        }
    }
}

extension ElasticElasticsearchContracts3.DataStream.Lifecycle: HTTP.Interface {}

extension ElasticElasticsearchContracts3.DataStream.Lifecycle.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "_data_stream"
        \.name
        "_lifecycle"
        HTTP.Query.form(ElasticElasticsearchContracts3.DataStream.Lifecycle.Request.GetQuery.self)
    }
}

extension ElasticElasticsearchContracts3.DataStream.Lifecycle.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "_data_stream"
        \.name
        "_lifecycle"
        HTTP.Query.form(ElasticElasticsearchContracts3.DataStream.Lifecycle.Request.ReplaceQuery.self)
        HTTP.Body.json(ElasticElasticsearchContracts3.DataStream.Lifecycle.Request.Replace.self)
    }
}

extension ElasticElasticsearchContracts3.DataStream.Lifecycle.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "_data_stream"
        \.name
        "_lifecycle"
        HTTP.Query.form(ElasticElasticsearchContracts3.DataStream.Lifecycle.Request.DeleteQuery.self)
    }
}

extension ElasticElasticsearchContracts3.DataStream.Lifecycle {
    public enum Request {}
}

extension ElasticElasticsearchContracts3.DataStream.Lifecycle.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var expandWildcards: Elastic.Elasticsearch.ExpandWildcardsForm?
        public var includeDefaults: Bool?
        public var masterTimeout: String?

        public init(expandWildcards: Elastic.Elasticsearch.ExpandWildcardsForm? = nil, includeDefaults: Bool? = nil, masterTimeout: String? = nil) {
            self.expandWildcards = expandWildcards
            self.includeDefaults = includeDefaults
            self.masterTimeout = masterTimeout
        }
    }
}

extension ElasticElasticsearchContracts3.DataStream.Lifecycle.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ReplaceQuery: Hashable, Sendable, Form.Coded {
        public var expandWildcards: Elastic.Elasticsearch.ExpandWildcardsForm?
        public var masterTimeout: String?
        public var timeout: String?

        public init(expandWildcards: Elastic.Elasticsearch.ExpandWildcardsForm? = nil, masterTimeout: String? = nil, timeout: String? = nil) {
            self.expandWildcards = expandWildcards
            self.masterTimeout = masterTimeout
            self.timeout = timeout
        }
    }
}

extension ElasticElasticsearchContracts3.DataStream.Lifecycle.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var dataRetention: String?
        public var downsampling: [Elastic.Elasticsearch.IndicesDownsamplingRound]?
        public var downsamplingMethod: ElasticElasticsearchContracts3.DataStream.Lifecycle.Request.Replace.DownsamplingMethod?
        public var enabled: Bool?

        public init(
            dataRetention: String? = nil,
            downsampling: [Elastic.Elasticsearch.IndicesDownsamplingRound]? = nil,
            downsamplingMethod: ElasticElasticsearchContracts3.DataStream.Lifecycle.Request.Replace.DownsamplingMethod? = nil,
            enabled: Bool? = nil
        ) {
            self.dataRetention = dataRetention
            self.downsampling = downsampling
            self.downsamplingMethod = downsamplingMethod
            self.enabled = enabled
        }
    }
}

extension ElasticElasticsearchContracts3.DataStream.Lifecycle.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DeleteQuery: Hashable, Sendable, Form.Coded {
        public var expandWildcards: Elastic.Elasticsearch.ExpandWildcardsForm?
        public var masterTimeout: String?
        public var timeout: String?

        public init(expandWildcards: Elastic.Elasticsearch.ExpandWildcardsForm? = nil, masterTimeout: String? = nil, timeout: String? = nil) {
            self.expandWildcards = expandWildcards
            self.masterTimeout = masterTimeout
            self.timeout = timeout
        }
    }
}

extension ElasticElasticsearchContracts3.DataStream.Lifecycle {
    public enum Reply {}
}

extension ElasticElasticsearchContracts3.DataStream.Lifecycle.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var dataStreams: [Elastic.Elasticsearch.IndicesGetDataLifecycleDataStreamWithLifecycle]
        public var globalRetention: Elastic.Elasticsearch.IndicesGetDataLifecycleGlobalRetention

        public init(dataStreams: [Elastic.Elasticsearch.IndicesGetDataLifecycleDataStreamWithLifecycle], globalRetention: Elastic.Elasticsearch.IndicesGetDataLifecycleGlobalRetention) {
            self.dataStreams = dataStreams
            self.globalRetention = globalRetention
        }
    }
}

extension ElasticElasticsearchContracts3.DataStream.Lifecycle.Request.Replace.DownsamplingMethod {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "aggregate": .aggregate
            case "last_value": .lastValue
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .aggregate: "aggregate"
        case .lastValue: "last_value"
        case .other(let value): value
        }
    }
}

extension ElasticElasticsearchContracts3.DataStream.Lifecycle.Request.Replace {
    public enum DownsamplingMethod: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case aggregate
        case lastValue
        case other(String)
    }
}
