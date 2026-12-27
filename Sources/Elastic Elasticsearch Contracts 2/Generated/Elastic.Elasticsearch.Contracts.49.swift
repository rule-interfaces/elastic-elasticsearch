import Coder_Macros
public import Elastic_Elasticsearch_Types
public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_2
public import Elastic_Elasticsearch_Types_3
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

extension ElasticElasticsearchContracts2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Explain: Explain.Interface, Sendable {
        public protocol Interface {
            func get(
                index: String,
                id: String,
                _ query: ElasticElasticsearchContracts2.Explain.RequestValues.GetQuery,
                _ request: ElasticElasticsearchContracts2.Explain.RequestValues.Get
            ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts2.Explain.Reply.Get
            func callAsFunction(
                index: String,
                id: String,
                _ query: ElasticElasticsearchContracts2.Explain.RequestValues.CallAsFunctionQuery,
                _ request: ElasticElasticsearchContracts2.Explain.RequestValues.CallAsFunction
            ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts2.Explain.Reply.CallAsFunction
        }
    }
}

extension ElasticElasticsearchContracts2.Explain: HTTP.Interface {}

extension ElasticElasticsearchContracts2.Explain.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except(
            "_data_stream/{}/_lifecycle",
            "_data_stream/{}/_mappings",
            "_data_stream/{}/_options",
            "_data_stream/{}/_settings",
            "_data_stream/{}/_stats",
            "_inference/{}/_all",
            "_inference/{}/{}",
            "_ingest/{}/_simulate",
            "_nodes/{}/_repositories_metering",
            "_nodes/{}/hot_threads",
            "_nodes/{}/stats",
            "_nodes/{}/usage",
            "_nodes/{}/{}",
            "_snapshot/{}/_status",
            "_snapshot/{}/{}",
            "_synonyms/{}/{}",
            "_transform/{}/_preview",
            "_transform/{}/_stats"
        )
        \.index
        "_explain"
        \.id
        HTTP.Query.form(ElasticElasticsearchContracts2.Explain.RequestValues.GetQuery.self)
        HTTP.Body.json(ElasticElasticsearchContracts2.Explain.RequestValues.Get.self)
    }
}

extension ElasticElasticsearchContracts2.Explain.Run: HTTP.Operation {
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
        "_explain"
        \.id
        HTTP.Query.form(ElasticElasticsearchContracts2.Explain.RequestValues.CallAsFunctionQuery.self)
        HTTP.Body.json(ElasticElasticsearchContracts2.Explain.RequestValues.CallAsFunction.self)
    }
}

extension ElasticElasticsearchContracts2.Explain {
    public enum RequestValues {}
}

extension ElasticElasticsearchContracts2.Explain.RequestValues {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var analyzer: String?
        public var analyzeWildcard: Bool?
        public var defaultOperator: ElasticElasticsearchContracts2.Explain.RequestValues.GetQuery.DefaultOperator?
        public var df: String?
        public var lenient: Bool?
        public var preference: String?
        public var routing: Elastic.Elasticsearch.TypesRoutingForm?
        @Named("_source")
        public var source: Elastic.Elasticsearch.GlobalSearchTypesSourceConfigParamForm?
        @Named("_source_excludes")
        public var sourceExcludes: Elastic.Elasticsearch.FieldsForm?
        @Named("_source_includes")
        public var sourceIncludes: Elastic.Elasticsearch.FieldsForm?
        public var storedFields: Elastic.Elasticsearch.FieldsForm?
        public var q: String?

        public init(
            analyzer: String? = nil,
            analyzeWildcard: Bool? = nil,
            defaultOperator: ElasticElasticsearchContracts2.Explain.RequestValues.GetQuery.DefaultOperator? = nil,
            df: String? = nil,
            lenient: Bool? = nil,
            preference: String? = nil,
            routing: Elastic.Elasticsearch.TypesRoutingForm? = nil,
            source: Elastic.Elasticsearch.GlobalSearchTypesSourceConfigParamForm? = nil,
            sourceExcludes: Elastic.Elasticsearch.FieldsForm? = nil,
            sourceIncludes: Elastic.Elasticsearch.FieldsForm? = nil,
            storedFields: Elastic.Elasticsearch.FieldsForm? = nil,
            q: String? = nil
        ) {
            self.analyzer = analyzer
            self.analyzeWildcard = analyzeWildcard
            self.defaultOperator = defaultOperator
            self.df = df
            self.lenient = lenient
            self.preference = preference
            self.routing = routing
            self.source = source
            self.sourceExcludes = sourceExcludes
            self.sourceIncludes = sourceIncludes
            self.storedFields = storedFields
            self.q = q
        }
    }
}

extension ElasticElasticsearchContracts2.Explain.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var query: Elastic.Elasticsearch.Indirect<Elastic.Elasticsearch.QueryDslQueryContainer>?

        public init(query: Elastic.Elasticsearch.Indirect<Elastic.Elasticsearch.QueryDslQueryContainer>? = nil) {
            self.query = query
        }
    }
}

extension ElasticElasticsearchContracts2.Explain.RequestValues {
    @Form(keys: .snake, arrays: .repeated)
    public struct CallAsFunctionQuery: Hashable, Sendable, Form.Coded {
        public var analyzer: String?
        public var analyzeWildcard: Bool?
        public var defaultOperator: ElasticElasticsearchContracts2.Explain.RequestValues.CallAsFunctionQuery.DefaultOperator?
        public var df: String?
        public var lenient: Bool?
        public var preference: String?
        public var routing: Elastic.Elasticsearch.TypesRoutingForm?
        @Named("_source")
        public var source: Elastic.Elasticsearch.GlobalSearchTypesSourceConfigParamForm?
        @Named("_source_excludes")
        public var sourceExcludes: Elastic.Elasticsearch.FieldsForm?
        @Named("_source_includes")
        public var sourceIncludes: Elastic.Elasticsearch.FieldsForm?
        public var storedFields: Elastic.Elasticsearch.FieldsForm?
        public var q: String?

        public init(
            analyzer: String? = nil,
            analyzeWildcard: Bool? = nil,
            defaultOperator: ElasticElasticsearchContracts2.Explain.RequestValues.CallAsFunctionQuery.DefaultOperator? = nil,
            df: String? = nil,
            lenient: Bool? = nil,
            preference: String? = nil,
            routing: Elastic.Elasticsearch.TypesRoutingForm? = nil,
            source: Elastic.Elasticsearch.GlobalSearchTypesSourceConfigParamForm? = nil,
            sourceExcludes: Elastic.Elasticsearch.FieldsForm? = nil,
            sourceIncludes: Elastic.Elasticsearch.FieldsForm? = nil,
            storedFields: Elastic.Elasticsearch.FieldsForm? = nil,
            q: String? = nil
        ) {
            self.analyzer = analyzer
            self.analyzeWildcard = analyzeWildcard
            self.defaultOperator = defaultOperator
            self.df = df
            self.lenient = lenient
            self.preference = preference
            self.routing = routing
            self.source = source
            self.sourceExcludes = sourceExcludes
            self.sourceIncludes = sourceIncludes
            self.storedFields = storedFields
            self.q = q
        }
    }
}

extension ElasticElasticsearchContracts2.Explain.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunction: Hashable, Sendable, JSON.Coded {
        public var query: Elastic.Elasticsearch.Indirect<Elastic.Elasticsearch.QueryDslQueryContainer>?

        public init(query: Elastic.Elasticsearch.Indirect<Elastic.Elasticsearch.QueryDslQueryContainer>? = nil) {
            self.query = query
        }
    }
}

extension ElasticElasticsearchContracts2.Explain {
    public enum Reply {}
}

extension ElasticElasticsearchContracts2.Explain.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        @Named("_index")
        public var index: String
        @Named("_id")
        public var id: String
        public var matched: Bool
        public var explanation: Elastic.Elasticsearch.ExplainExplanationDetail?
        public var get: Elastic.Elasticsearch.InlineGet?

        public init(index: String, id: String, matched: Bool, explanation: Elastic.Elasticsearch.ExplainExplanationDetail? = nil, get: Elastic.Elasticsearch.InlineGet? = nil) {
            self.index = index
            self.id = id
            self.matched = matched
            self.explanation = explanation
            self.get = get
        }
    }
}

extension ElasticElasticsearchContracts2.Explain.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunction: Hashable, Sendable, JSON.Coded {
        @Named("_index")
        public var index: String
        @Named("_id")
        public var id: String
        public var matched: Bool
        public var explanation: Elastic.Elasticsearch.ExplainExplanationDetail?
        public var get: Elastic.Elasticsearch.InlineGet?

        public init(index: String, id: String, matched: Bool, explanation: Elastic.Elasticsearch.ExplainExplanationDetail? = nil, get: Elastic.Elasticsearch.InlineGet? = nil) {
            self.index = index
            self.id = id
            self.matched = matched
            self.explanation = explanation
            self.get = get
        }
    }
}

extension ElasticElasticsearchContracts2.Explain.RequestValues.GetQuery.DefaultOperator {
    public var description: String { rawValue }
}

extension ElasticElasticsearchContracts2.Explain.RequestValues.GetQuery {
    public enum DefaultOperator: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case and
        case and2 = "AND"
        case or
        case or2 = "OR"
    }
}

extension ElasticElasticsearchContracts2.Explain.RequestValues.CallAsFunctionQuery.DefaultOperator {
    public var description: String { rawValue }
}

extension ElasticElasticsearchContracts2.Explain.RequestValues.CallAsFunctionQuery {
    public enum DefaultOperator: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case and
        case and2 = "AND"
        case or
        case or2 = "OR"
    }
}
