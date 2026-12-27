public import Elastic_Elasticsearch_Types
public import Elastic_Elasticsearch_Types_2
public import Elastic_Elasticsearch_Types_5
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension ElasticElasticsearchContracts3 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Shrink: Shrink.Interface, Sendable {
        public protocol Interface {
            func callAsFunction(
                index: String,
                target: String,
                _ query: ElasticElasticsearchContracts3.Shrink.RequestValues.CallAsFunctionQuery,
                _ request: ElasticElasticsearchContracts3.Shrink.RequestValues.CallAsFunction
            ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts3.Shrink.Reply.CallAsFunction
            func put(
                index: String,
                target: String,
                _ query: ElasticElasticsearchContracts3.Shrink.RequestValues.PutQuery,
                _ request: ElasticElasticsearchContracts3.Shrink.RequestValues.Put
            ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts3.Shrink.Reply.Put
        }
    }
}

extension ElasticElasticsearchContracts3.Shrink: HTTP.Interface {}

extension ElasticElasticsearchContracts3.Shrink.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Segments.Except(
            "_create_from/{}/{}",
            "_delete_by_query/{}/_rethrottle",
            "_inference/{}/{}",
            "_ingest/{}/_simulate",
            "_nodes/{}/reload_secure_settings",
            "_query_rules/{}/_test",
            "_reindex/{}/_cancel",
            "_reindex/{}/_rethrottle",
            "_scripts/{}/{}",
            "_snapshot/{}/_analyze",
            "_snapshot/{}/_cleanup",
            "_snapshot/{}/_verify",
            "_snapshot/{}/_verify_integrity",
            "_snapshot/{}/{}",
            "_streams/{}/_disable",
            "_streams/{}/_enable",
            "_tasks/{}/_cancel",
            "_transform/{}/_preview",
            "_transform/{}/_reset",
            "_transform/{}/_schedule_now",
            "_transform/{}/_start",
            "_transform/{}/_stop",
            "_transform/{}/_update",
            "_update_by_query/{}/_rethrottle"
        )
        \.index
        "_shrink"
        \.target
        HTTP.Query.form(ElasticElasticsearchContracts3.Shrink.RequestValues.CallAsFunctionQuery.self)
        HTTP.Body.json(ElasticElasticsearchContracts3.Shrink.RequestValues.CallAsFunction.self)
    }
}

extension ElasticElasticsearchContracts3.Shrink.Put: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        HTTP.Segments.Except(
            "_connector/{}/_api_key_id",
            "_connector/{}/_check_in",
            "_connector/{}/_configuration",
            "_connector/{}/_error",
            "_connector/{}/_features",
            "_connector/{}/_filtering",
            "_connector/{}/_index_name",
            "_connector/{}/_name",
            "_connector/{}/_native",
            "_connector/{}/_pipeline",
            "_connector/{}/_scheduling",
            "_connector/{}/_service_type",
            "_connector/{}/_status",
            "_create_from/{}/{}",
            "_data_stream/{}/_lifecycle",
            "_data_stream/{}/_mappings",
            "_data_stream/{}/_options",
            "_data_stream/{}/_settings",
            "_inference/{}/_update",
            "_inference/{}/{}",
            "_scripts/{}/{}",
            "_snapshot/{}/{}",
            "_synonyms/{}/{}"
        )
        \.index
        "_shrink"
        \.target
        HTTP.Query.form(ElasticElasticsearchContracts3.Shrink.RequestValues.PutQuery.self)
        HTTP.Body.json(ElasticElasticsearchContracts3.Shrink.RequestValues.Put.self)
    }
}

extension ElasticElasticsearchContracts3.Shrink {
    public enum RequestValues {}
}

extension ElasticElasticsearchContracts3.Shrink.RequestValues {
    @Form(keys: .snake, arrays: .repeated)
    public struct CallAsFunctionQuery: Hashable, Sendable, Form.Coded {
        public var masterTimeout: String?
        public var timeout: String?
        public var waitForActiveShards: Elastic.Elasticsearch.TypesWaitForActiveShardsForm?

        public init(masterTimeout: String? = nil, timeout: String? = nil, waitForActiveShards: Elastic.Elasticsearch.TypesWaitForActiveShardsForm? = nil) {
            self.masterTimeout = masterTimeout
            self.timeout = timeout
            self.waitForActiveShards = waitForActiveShards
        }
    }
}

extension ElasticElasticsearchContracts3.Shrink.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunction: Hashable, Sendable, JSON.Coded {
        public var aliases: [String: Elastic.Elasticsearch.IndicesAlias]?
        public var settings: [String: JSON]?

        public init(aliases: [String: Elastic.Elasticsearch.IndicesAlias]? = nil, settings: [String: JSON]? = nil) {
            self.aliases = aliases
            self.settings = settings
        }
    }
}

extension ElasticElasticsearchContracts3.Shrink.RequestValues {
    @Form(keys: .snake, arrays: .repeated)
    public struct PutQuery: Hashable, Sendable, Form.Coded {
        public var masterTimeout: String?
        public var timeout: String?
        public var waitForActiveShards: Elastic.Elasticsearch.TypesWaitForActiveShardsForm?

        public init(masterTimeout: String? = nil, timeout: String? = nil, waitForActiveShards: Elastic.Elasticsearch.TypesWaitForActiveShardsForm? = nil) {
            self.masterTimeout = masterTimeout
            self.timeout = timeout
            self.waitForActiveShards = waitForActiveShards
        }
    }
}

extension ElasticElasticsearchContracts3.Shrink.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Put: Hashable, Sendable, JSON.Coded {
        public var aliases: [String: Elastic.Elasticsearch.IndicesAlias]?
        public var settings: [String: JSON]?

        public init(aliases: [String: Elastic.Elasticsearch.IndicesAlias]? = nil, settings: [String: JSON]? = nil) {
            self.aliases = aliases
            self.settings = settings
        }
    }
}

extension ElasticElasticsearchContracts3.Shrink {
    public enum Reply {}
}

extension ElasticElasticsearchContracts3.Shrink.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunction: Hashable, Sendable, JSON.Coded {
        public var acknowledged: Bool
        public var shardsAcknowledged: Bool
        public var index: String

        public init(acknowledged: Bool, shardsAcknowledged: Bool, index: String) {
            self.acknowledged = acknowledged
            self.shardsAcknowledged = shardsAcknowledged
            self.index = index
        }
    }
}

extension ElasticElasticsearchContracts3.Shrink.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Put: Hashable, Sendable, JSON.Coded {
        public var acknowledged: Bool
        public var shardsAcknowledged: Bool
        public var index: String

        public init(acknowledged: Bool, shardsAcknowledged: Bool, index: String) {
            self.acknowledged = acknowledged
            self.shardsAcknowledged = shardsAcknowledged
            self.index = index
        }
    }
}
