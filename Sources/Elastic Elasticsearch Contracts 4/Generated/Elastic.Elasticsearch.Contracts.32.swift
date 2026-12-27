import Coder_Macros
public import Elastic_Elasticsearch_Types
public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_2
public import Elastic_Elasticsearch_Types_3
public import Elastic_Elasticsearch_Types_4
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

extension ElasticElasticsearchContracts4 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Mget: Mget.Interface, Sendable {
        public protocol Interface {
            func get(
                _ query: ElasticElasticsearchContracts4.Mget.RequestValues.GetQuery2,
                _ request: ElasticElasticsearchContracts4.Mget.RequestValues.GetQuery
            ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts4.Mget.Reply.GetQuery
            func callAsFunction(
                _ query: ElasticElasticsearchContracts4.Mget.RequestValues.CallAsFunctionQuery2,
                _ request: ElasticElasticsearchContracts4.Mget.RequestValues.CallAsFunctionQuery
            ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts4.Mget.Reply.CallAsFunctionQuery
            func get(
                index: String,
                _ query: ElasticElasticsearchContracts4.Mget.RequestValues.GetIndexQuery,
                _ request: ElasticElasticsearchContracts4.Mget.RequestValues.GetIndex
            ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts4.Mget.Reply.GetIndex
            func callAsFunction(
                index: String,
                _ query: ElasticElasticsearchContracts4.Mget.RequestValues.CallAsFunctionIndexQuery,
                _ request: ElasticElasticsearchContracts4.Mget.RequestValues.CallAsFunctionIndex
            ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts4.Mget.Reply.CallAsFunctionIndex
        }
    }
}

extension ElasticElasticsearchContracts4.Mget: HTTP.Interface {}

extension ElasticElasticsearchContracts4.Mget.GetQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "_mget"
        HTTP.Query.form(ElasticElasticsearchContracts4.Mget.RequestValues.GetQuery2.self)
        HTTP.Body.json(ElasticElasticsearchContracts4.Mget.RequestValues.GetQuery.self)
    }
}

extension ElasticElasticsearchContracts4.Mget.Query: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "_mget"
        HTTP.Query.form(ElasticElasticsearchContracts4.Mget.RequestValues.CallAsFunctionQuery2.self)
        HTTP.Body.json(ElasticElasticsearchContracts4.Mget.RequestValues.CallAsFunctionQuery.self)
    }
}

extension ElasticElasticsearchContracts4.Mget.GetIndex: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except(
            "_alias/{}",
            "_async_search/{}",
            "_component_template/{}",
            "_connector/{}",
            "_data_stream/{}",
            "_health_report/{}",
            "_index_template/{}",
            "_inference/{}",
            "_info/{}",
            "_nodes/{}",
            "_query_rules/{}",
            "_reindex/{}",
            "_scripts/{}",
            "_settings/{}",
            "_snapshot/{}",
            "_stats/{}",
            "_synonyms/{}",
            "_tasks/{}",
            "_template/{}",
            "_transform/{}"
        )
        \.index
        "_mget"
        HTTP.Query.form(ElasticElasticsearchContracts4.Mget.RequestValues.GetIndexQuery.self)
        HTTP.Body.json(ElasticElasticsearchContracts4.Mget.RequestValues.GetIndex.self)
    }
}

extension ElasticElasticsearchContracts4.Mget.Index: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Segments.Except("_component_template/{}", "_dangling/{}", "_index_template/{}", "_inference/{}", "_scripts/{}", "_snapshot/{}", "_template/{}")
        \.index
        "_mget"
        HTTP.Query.form(ElasticElasticsearchContracts4.Mget.RequestValues.CallAsFunctionIndexQuery.self)
        HTTP.Body.json(ElasticElasticsearchContracts4.Mget.RequestValues.CallAsFunctionIndex.self)
    }
}

extension ElasticElasticsearchContracts4.Mget {
    public enum RequestValues {}
}

extension ElasticElasticsearchContracts4.Mget.RequestValues {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery2: Hashable, Sendable, Form.Coded {
        public var preference: String?
        public var realtime: Bool?
        public var refresh: Bool?
        public var routing: Elastic.Elasticsearch.TypesRoutingForm?
        @Named("_source")
        public var source: Elastic.Elasticsearch.GlobalSearchTypesSourceConfigParamForm?
        @Named("_source_excludes")
        public var sourceExcludes: Elastic.Elasticsearch.FieldsForm?
        @Named("_source_includes")
        public var sourceIncludes: Elastic.Elasticsearch.FieldsForm?
        public var storedFields: Elastic.Elasticsearch.FieldsForm?

        public init(
            preference: String? = nil,
            realtime: Bool? = nil,
            refresh: Bool? = nil,
            routing: Elastic.Elasticsearch.TypesRoutingForm? = nil,
            source: Elastic.Elasticsearch.GlobalSearchTypesSourceConfigParamForm? = nil,
            sourceExcludes: Elastic.Elasticsearch.FieldsForm? = nil,
            sourceIncludes: Elastic.Elasticsearch.FieldsForm? = nil,
            storedFields: Elastic.Elasticsearch.FieldsForm? = nil
        ) {
            self.preference = preference
            self.realtime = realtime
            self.refresh = refresh
            self.routing = routing
            self.source = source
            self.sourceExcludes = sourceExcludes
            self.sourceIncludes = sourceIncludes
            self.storedFields = storedFields
        }
    }
}

extension ElasticElasticsearchContracts4.Mget.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetQuery: Hashable, Sendable, JSON.Coded {
        public var docs: [Elastic.Elasticsearch.MgetOperation]?
        public var ids: Elastic.Elasticsearch.Ids?

        public init(docs: [Elastic.Elasticsearch.MgetOperation]? = nil, ids: Elastic.Elasticsearch.Ids? = nil) {
            self.docs = docs
            self.ids = ids
        }
    }
}

extension ElasticElasticsearchContracts4.Mget.RequestValues {
    @Form(keys: .snake, arrays: .repeated)
    public struct CallAsFunctionQuery2: Hashable, Sendable, Form.Coded {
        public var preference: String?
        public var realtime: Bool?
        public var refresh: Bool?
        public var routing: Elastic.Elasticsearch.TypesRoutingForm?
        @Named("_source")
        public var source: Elastic.Elasticsearch.GlobalSearchTypesSourceConfigParamForm?
        @Named("_source_excludes")
        public var sourceExcludes: Elastic.Elasticsearch.FieldsForm?
        @Named("_source_includes")
        public var sourceIncludes: Elastic.Elasticsearch.FieldsForm?
        public var storedFields: Elastic.Elasticsearch.FieldsForm?

        public init(
            preference: String? = nil,
            realtime: Bool? = nil,
            refresh: Bool? = nil,
            routing: Elastic.Elasticsearch.TypesRoutingForm? = nil,
            source: Elastic.Elasticsearch.GlobalSearchTypesSourceConfigParamForm? = nil,
            sourceExcludes: Elastic.Elasticsearch.FieldsForm? = nil,
            sourceIncludes: Elastic.Elasticsearch.FieldsForm? = nil,
            storedFields: Elastic.Elasticsearch.FieldsForm? = nil
        ) {
            self.preference = preference
            self.realtime = realtime
            self.refresh = refresh
            self.routing = routing
            self.source = source
            self.sourceExcludes = sourceExcludes
            self.sourceIncludes = sourceIncludes
            self.storedFields = storedFields
        }
    }
}

extension ElasticElasticsearchContracts4.Mget.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunctionQuery: Hashable, Sendable, JSON.Coded {
        public var docs: [Elastic.Elasticsearch.MgetOperation]?
        public var ids: Elastic.Elasticsearch.Ids?

        public init(docs: [Elastic.Elasticsearch.MgetOperation]? = nil, ids: Elastic.Elasticsearch.Ids? = nil) {
            self.docs = docs
            self.ids = ids
        }
    }
}

extension ElasticElasticsearchContracts4.Mget.RequestValues {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetIndexQuery: Hashable, Sendable, Form.Coded {
        public var preference: String?
        public var realtime: Bool?
        public var refresh: Bool?
        public var routing: Elastic.Elasticsearch.TypesRoutingForm?
        @Named("_source")
        public var source: Elastic.Elasticsearch.GlobalSearchTypesSourceConfigParamForm?
        @Named("_source_excludes")
        public var sourceExcludes: Elastic.Elasticsearch.FieldsForm?
        @Named("_source_includes")
        public var sourceIncludes: Elastic.Elasticsearch.FieldsForm?
        public var storedFields: Elastic.Elasticsearch.FieldsForm?

        public init(
            preference: String? = nil,
            realtime: Bool? = nil,
            refresh: Bool? = nil,
            routing: Elastic.Elasticsearch.TypesRoutingForm? = nil,
            source: Elastic.Elasticsearch.GlobalSearchTypesSourceConfigParamForm? = nil,
            sourceExcludes: Elastic.Elasticsearch.FieldsForm? = nil,
            sourceIncludes: Elastic.Elasticsearch.FieldsForm? = nil,
            storedFields: Elastic.Elasticsearch.FieldsForm? = nil
        ) {
            self.preference = preference
            self.realtime = realtime
            self.refresh = refresh
            self.routing = routing
            self.source = source
            self.sourceExcludes = sourceExcludes
            self.sourceIncludes = sourceIncludes
            self.storedFields = storedFields
        }
    }
}

extension ElasticElasticsearchContracts4.Mget.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetIndex: Hashable, Sendable, JSON.Coded {
        public var docs: [Elastic.Elasticsearch.MgetOperation]?
        public var ids: Elastic.Elasticsearch.Ids?

        public init(docs: [Elastic.Elasticsearch.MgetOperation]? = nil, ids: Elastic.Elasticsearch.Ids? = nil) {
            self.docs = docs
            self.ids = ids
        }
    }
}

extension ElasticElasticsearchContracts4.Mget.RequestValues {
    @Form(keys: .snake, arrays: .repeated)
    public struct CallAsFunctionIndexQuery: Hashable, Sendable, Form.Coded {
        public var preference: String?
        public var realtime: Bool?
        public var refresh: Bool?
        public var routing: Elastic.Elasticsearch.TypesRoutingForm?
        @Named("_source")
        public var source: Elastic.Elasticsearch.GlobalSearchTypesSourceConfigParamForm?
        @Named("_source_excludes")
        public var sourceExcludes: Elastic.Elasticsearch.FieldsForm?
        @Named("_source_includes")
        public var sourceIncludes: Elastic.Elasticsearch.FieldsForm?
        public var storedFields: Elastic.Elasticsearch.FieldsForm?

        public init(
            preference: String? = nil,
            realtime: Bool? = nil,
            refresh: Bool? = nil,
            routing: Elastic.Elasticsearch.TypesRoutingForm? = nil,
            source: Elastic.Elasticsearch.GlobalSearchTypesSourceConfigParamForm? = nil,
            sourceExcludes: Elastic.Elasticsearch.FieldsForm? = nil,
            sourceIncludes: Elastic.Elasticsearch.FieldsForm? = nil,
            storedFields: Elastic.Elasticsearch.FieldsForm? = nil
        ) {
            self.preference = preference
            self.realtime = realtime
            self.refresh = refresh
            self.routing = routing
            self.source = source
            self.sourceExcludes = sourceExcludes
            self.sourceIncludes = sourceIncludes
            self.storedFields = storedFields
        }
    }
}

extension ElasticElasticsearchContracts4.Mget.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunctionIndex: Hashable, Sendable, JSON.Coded {
        public var docs: [Elastic.Elasticsearch.MgetOperation]?
        public var ids: Elastic.Elasticsearch.Ids?

        public init(docs: [Elastic.Elasticsearch.MgetOperation]? = nil, ids: Elastic.Elasticsearch.Ids? = nil) {
            self.docs = docs
            self.ids = ids
        }
    }
}

extension ElasticElasticsearchContracts4.Mget {
    public enum Reply {}
}

extension ElasticElasticsearchContracts4.Mget.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetQuery: Hashable, Sendable, JSON.Coded {
        public var docs: [Elastic.Elasticsearch.MgetResponseItem]

        public init(docs: [Elastic.Elasticsearch.MgetResponseItem]) {
            self.docs = docs
        }
    }
}

extension ElasticElasticsearchContracts4.Mget.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunctionQuery: Hashable, Sendable, JSON.Coded {
        public var docs: [Elastic.Elasticsearch.MgetResponseItem]

        public init(docs: [Elastic.Elasticsearch.MgetResponseItem]) {
            self.docs = docs
        }
    }
}

extension ElasticElasticsearchContracts4.Mget.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetIndex: Hashable, Sendable, JSON.Coded {
        public var docs: [Elastic.Elasticsearch.MgetResponseItem]

        public init(docs: [Elastic.Elasticsearch.MgetResponseItem]) {
            self.docs = docs
        }
    }
}

extension ElasticElasticsearchContracts4.Mget.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunctionIndex: Hashable, Sendable, JSON.Coded {
        public var docs: [Elastic.Elasticsearch.MgetResponseItem]

        public init(docs: [Elastic.Elasticsearch.MgetResponseItem]) {
            self.docs = docs
        }
    }
}
