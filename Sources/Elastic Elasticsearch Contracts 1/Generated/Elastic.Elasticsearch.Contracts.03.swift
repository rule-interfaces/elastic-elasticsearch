import Coder_Macros
public import Elastic_Elasticsearch_Types
public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_2
public import Elastic_Elasticsearch_Types_3
public import Elastic_Elasticsearch_Types_4
public import Elastic_Elasticsearch_Types_6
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

extension ElasticElasticsearchContracts1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Bulk: Bulk.Interface, Sendable {
        public protocol Interface {
            func callAsFunction(
                _ query: ElasticElasticsearchContracts1.Bulk.RequestValues.CallAsFunctionQuery,
                _ request: [Elastic.Elasticsearch.BulkLine]
            ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts1.Bulk.Reply.CallAsFunctionQuery
            func put(
                _ query: ElasticElasticsearchContracts1.Bulk.RequestValues.PutQuery,
                _ request: [Elastic.Elasticsearch.BulkLine]
            ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts1.Bulk.Reply.PutQuery
            func callAsFunction(
                index: String,
                _ query: ElasticElasticsearchContracts1.Bulk.RequestValues.CallAsFunctionIndexQuery,
                _ request: [Elastic.Elasticsearch.BulkLine]
            ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts1.Bulk.Reply.CallAsFunctionIndex
            func put(
                index: String,
                _ query: ElasticElasticsearchContracts1.Bulk.RequestValues.PutIndexQuery,
                _ request: [Elastic.Elasticsearch.BulkLine]
            ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts1.Bulk.Reply.PutIndex
        }
    }
}

extension ElasticElasticsearchContracts1.Bulk: HTTP.Interface {}

extension ElasticElasticsearchContracts1.Bulk.Query: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "_bulk"
        HTTP.Query.form(ElasticElasticsearchContracts1.Bulk.RequestValues.CallAsFunctionQuery.self)
        HTTP.Body.lines(Elastic.Elasticsearch.BulkLine.self)
    }
}

extension ElasticElasticsearchContracts1.Bulk.PutQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "_bulk"
        HTTP.Query.form(ElasticElasticsearchContracts1.Bulk.RequestValues.PutQuery.self)
        HTTP.Body.lines(Elastic.Elasticsearch.BulkLine.self)
    }
}

extension ElasticElasticsearchContracts1.Bulk.Index: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Segments.Except("_component_template/{}", "_dangling/{}", "_index_template/{}", "_inference/{}", "_scripts/{}", "_snapshot/{}", "_template/{}")
        \.index
        "_bulk"
        HTTP.Query.form(ElasticElasticsearchContracts1.Bulk.RequestValues.CallAsFunctionIndexQuery.self)
        HTTP.Body.lines(Elastic.Elasticsearch.BulkLine.self)
    }
}

extension ElasticElasticsearchContracts1.Bulk.PutIndex: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        HTTP.Segments.Except(
            "_component_template/{}",
            "_connector/{}",
            "_data_stream/{}",
            "_index_template/{}",
            "_inference/{}",
            "_query_rules/{}",
            "_scripts/{}",
            "_snapshot/{}",
            "_synonyms/{}",
            "_template/{}",
            "_transform/{}"
        )
        \.index
        "_bulk"
        HTTP.Query.form(ElasticElasticsearchContracts1.Bulk.RequestValues.PutIndexQuery.self)
        HTTP.Body.lines(Elastic.Elasticsearch.BulkLine.self)
    }
}

extension ElasticElasticsearchContracts1.Bulk {
    public enum RequestValues {}
}

extension ElasticElasticsearchContracts1.Bulk.RequestValues {
    @Form(keys: .snake, arrays: .repeated)
    public struct CallAsFunctionQuery: Hashable, Sendable, Form.Coded {
        public var includeSourceOnError: Bool?
        public var listExecutedPipelines: Bool?
        public var pipeline: String?
        public var refresh: ElasticElasticsearchContracts1.Bulk.RequestValues.CallAsFunctionQuery.Refresh?
        public var routing: Elastic.Elasticsearch.TypesRoutingForm?
        @Named("_source")
        public var source: Elastic.Elasticsearch.GlobalSearchTypesSourceConfigParamForm?
        @Named("_source_excludes")
        public var sourceExcludes: Elastic.Elasticsearch.FieldsForm?
        @Named("_source_includes")
        public var sourceIncludes: Elastic.Elasticsearch.FieldsForm?
        public var timeout: String?
        public var waitForActiveShards: Elastic.Elasticsearch.TypesWaitForActiveShardsForm?
        public var requireAlias: Bool?
        public var requireDataStream: Bool?

        public init(
            includeSourceOnError: Bool? = nil,
            listExecutedPipelines: Bool? = nil,
            pipeline: String? = nil,
            refresh: ElasticElasticsearchContracts1.Bulk.RequestValues.CallAsFunctionQuery.Refresh? = nil,
            routing: Elastic.Elasticsearch.TypesRoutingForm? = nil,
            source: Elastic.Elasticsearch.GlobalSearchTypesSourceConfigParamForm? = nil,
            sourceExcludes: Elastic.Elasticsearch.FieldsForm? = nil,
            sourceIncludes: Elastic.Elasticsearch.FieldsForm? = nil,
            timeout: String? = nil,
            waitForActiveShards: Elastic.Elasticsearch.TypesWaitForActiveShardsForm? = nil,
            requireAlias: Bool? = nil,
            requireDataStream: Bool? = nil
        ) {
            self.includeSourceOnError = includeSourceOnError
            self.listExecutedPipelines = listExecutedPipelines
            self.pipeline = pipeline
            self.refresh = refresh
            self.routing = routing
            self.source = source
            self.sourceExcludes = sourceExcludes
            self.sourceIncludes = sourceIncludes
            self.timeout = timeout
            self.waitForActiveShards = waitForActiveShards
            self.requireAlias = requireAlias
            self.requireDataStream = requireDataStream
        }
    }
}

extension ElasticElasticsearchContracts1.Bulk.RequestValues {
    @Form(keys: .snake, arrays: .repeated)
    public struct PutQuery: Hashable, Sendable, Form.Coded {
        public var includeSourceOnError: Bool?
        public var listExecutedPipelines: Bool?
        public var pipeline: String?
        public var refresh: ElasticElasticsearchContracts1.Bulk.RequestValues.PutQuery.Refresh?
        public var routing: Elastic.Elasticsearch.TypesRoutingForm?
        @Named("_source")
        public var source: Elastic.Elasticsearch.GlobalSearchTypesSourceConfigParamForm?
        @Named("_source_excludes")
        public var sourceExcludes: Elastic.Elasticsearch.FieldsForm?
        @Named("_source_includes")
        public var sourceIncludes: Elastic.Elasticsearch.FieldsForm?
        public var timeout: String?
        public var waitForActiveShards: Elastic.Elasticsearch.TypesWaitForActiveShardsForm?
        public var requireAlias: Bool?
        public var requireDataStream: Bool?

        public init(
            includeSourceOnError: Bool? = nil,
            listExecutedPipelines: Bool? = nil,
            pipeline: String? = nil,
            refresh: ElasticElasticsearchContracts1.Bulk.RequestValues.PutQuery.Refresh? = nil,
            routing: Elastic.Elasticsearch.TypesRoutingForm? = nil,
            source: Elastic.Elasticsearch.GlobalSearchTypesSourceConfigParamForm? = nil,
            sourceExcludes: Elastic.Elasticsearch.FieldsForm? = nil,
            sourceIncludes: Elastic.Elasticsearch.FieldsForm? = nil,
            timeout: String? = nil,
            waitForActiveShards: Elastic.Elasticsearch.TypesWaitForActiveShardsForm? = nil,
            requireAlias: Bool? = nil,
            requireDataStream: Bool? = nil
        ) {
            self.includeSourceOnError = includeSourceOnError
            self.listExecutedPipelines = listExecutedPipelines
            self.pipeline = pipeline
            self.refresh = refresh
            self.routing = routing
            self.source = source
            self.sourceExcludes = sourceExcludes
            self.sourceIncludes = sourceIncludes
            self.timeout = timeout
            self.waitForActiveShards = waitForActiveShards
            self.requireAlias = requireAlias
            self.requireDataStream = requireDataStream
        }
    }
}

extension ElasticElasticsearchContracts1.Bulk.RequestValues {
    @Form(keys: .snake, arrays: .repeated)
    public struct CallAsFunctionIndexQuery: Hashable, Sendable, Form.Coded {
        public var includeSourceOnError: Bool?
        public var listExecutedPipelines: Bool?
        public var pipeline: String?
        public var refresh: ElasticElasticsearchContracts1.Bulk.RequestValues.CallAsFunctionIndexQuery.Refresh?
        public var routing: Elastic.Elasticsearch.TypesRoutingForm?
        @Named("_source")
        public var source: Elastic.Elasticsearch.GlobalSearchTypesSourceConfigParamForm?
        @Named("_source_excludes")
        public var sourceExcludes: Elastic.Elasticsearch.FieldsForm?
        @Named("_source_includes")
        public var sourceIncludes: Elastic.Elasticsearch.FieldsForm?
        public var timeout: String?
        public var waitForActiveShards: Elastic.Elasticsearch.TypesWaitForActiveShardsForm?
        public var requireAlias: Bool?
        public var requireDataStream: Bool?

        public init(
            includeSourceOnError: Bool? = nil,
            listExecutedPipelines: Bool? = nil,
            pipeline: String? = nil,
            refresh: ElasticElasticsearchContracts1.Bulk.RequestValues.CallAsFunctionIndexQuery.Refresh? = nil,
            routing: Elastic.Elasticsearch.TypesRoutingForm? = nil,
            source: Elastic.Elasticsearch.GlobalSearchTypesSourceConfigParamForm? = nil,
            sourceExcludes: Elastic.Elasticsearch.FieldsForm? = nil,
            sourceIncludes: Elastic.Elasticsearch.FieldsForm? = nil,
            timeout: String? = nil,
            waitForActiveShards: Elastic.Elasticsearch.TypesWaitForActiveShardsForm? = nil,
            requireAlias: Bool? = nil,
            requireDataStream: Bool? = nil
        ) {
            self.includeSourceOnError = includeSourceOnError
            self.listExecutedPipelines = listExecutedPipelines
            self.pipeline = pipeline
            self.refresh = refresh
            self.routing = routing
            self.source = source
            self.sourceExcludes = sourceExcludes
            self.sourceIncludes = sourceIncludes
            self.timeout = timeout
            self.waitForActiveShards = waitForActiveShards
            self.requireAlias = requireAlias
            self.requireDataStream = requireDataStream
        }
    }
}

extension ElasticElasticsearchContracts1.Bulk.RequestValues {
    @Form(keys: .snake, arrays: .repeated)
    public struct PutIndexQuery: Hashable, Sendable, Form.Coded {
        public var includeSourceOnError: Bool?
        public var listExecutedPipelines: Bool?
        public var pipeline: String?
        public var refresh: ElasticElasticsearchContracts1.Bulk.RequestValues.PutIndexQuery.Refresh?
        public var routing: Elastic.Elasticsearch.TypesRoutingForm?
        @Named("_source")
        public var source: Elastic.Elasticsearch.GlobalSearchTypesSourceConfigParamForm?
        @Named("_source_excludes")
        public var sourceExcludes: Elastic.Elasticsearch.FieldsForm?
        @Named("_source_includes")
        public var sourceIncludes: Elastic.Elasticsearch.FieldsForm?
        public var timeout: String?
        public var waitForActiveShards: Elastic.Elasticsearch.TypesWaitForActiveShardsForm?
        public var requireAlias: Bool?
        public var requireDataStream: Bool?

        public init(
            includeSourceOnError: Bool? = nil,
            listExecutedPipelines: Bool? = nil,
            pipeline: String? = nil,
            refresh: ElasticElasticsearchContracts1.Bulk.RequestValues.PutIndexQuery.Refresh? = nil,
            routing: Elastic.Elasticsearch.TypesRoutingForm? = nil,
            source: Elastic.Elasticsearch.GlobalSearchTypesSourceConfigParamForm? = nil,
            sourceExcludes: Elastic.Elasticsearch.FieldsForm? = nil,
            sourceIncludes: Elastic.Elasticsearch.FieldsForm? = nil,
            timeout: String? = nil,
            waitForActiveShards: Elastic.Elasticsearch.TypesWaitForActiveShardsForm? = nil,
            requireAlias: Bool? = nil,
            requireDataStream: Bool? = nil
        ) {
            self.includeSourceOnError = includeSourceOnError
            self.listExecutedPipelines = listExecutedPipelines
            self.pipeline = pipeline
            self.refresh = refresh
            self.routing = routing
            self.source = source
            self.sourceExcludes = sourceExcludes
            self.sourceIncludes = sourceIncludes
            self.timeout = timeout
            self.waitForActiveShards = waitForActiveShards
            self.requireAlias = requireAlias
            self.requireDataStream = requireDataStream
        }
    }
}

extension ElasticElasticsearchContracts1.Bulk {
    public enum Reply {}
}

extension ElasticElasticsearchContracts1.Bulk.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunctionQuery: Hashable, Sendable, JSON.Coded {
        public var errors: Bool
        public var items: [[String: Elastic.Elasticsearch.BulkResponseItem]]
        public var took: Int64
        public var ingestTook: Int64?

        public init(errors: Bool, items: [[String: Elastic.Elasticsearch.BulkResponseItem]], took: Int64, ingestTook: Int64? = nil) {
            self.errors = errors
            self.items = items
            self.took = took
            self.ingestTook = ingestTook
        }
    }
}

extension ElasticElasticsearchContracts1.Bulk.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PutQuery: Hashable, Sendable, JSON.Coded {
        public var errors: Bool
        public var items: [[String: Elastic.Elasticsearch.BulkResponseItem]]
        public var took: Int64
        public var ingestTook: Int64?

        public init(errors: Bool, items: [[String: Elastic.Elasticsearch.BulkResponseItem]], took: Int64, ingestTook: Int64? = nil) {
            self.errors = errors
            self.items = items
            self.took = took
            self.ingestTook = ingestTook
        }
    }
}

extension ElasticElasticsearchContracts1.Bulk.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunctionIndex: Hashable, Sendable, JSON.Coded {
        public var errors: Bool
        public var items: [[String: Elastic.Elasticsearch.BulkResponseItem]]
        public var took: Int64
        public var ingestTook: Int64?

        public init(errors: Bool, items: [[String: Elastic.Elasticsearch.BulkResponseItem]], took: Int64, ingestTook: Int64? = nil) {
            self.errors = errors
            self.items = items
            self.took = took
            self.ingestTook = ingestTook
        }
    }
}

extension ElasticElasticsearchContracts1.Bulk.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PutIndex: Hashable, Sendable, JSON.Coded {
        public var errors: Bool
        public var items: [[String: Elastic.Elasticsearch.BulkResponseItem]]
        public var took: Int64
        public var ingestTook: Int64?

        public init(errors: Bool, items: [[String: Elastic.Elasticsearch.BulkResponseItem]], took: Int64, ingestTook: Int64? = nil) {
            self.errors = errors
            self.items = items
            self.took = took
            self.ingestTook = ingestTook
        }
    }
}

extension ElasticElasticsearchContracts1.Bulk.RequestValues.CallAsFunctionQuery.Refresh {
    public var description: String { rawValue }
}

extension ElasticElasticsearchContracts1.Bulk.RequestValues.CallAsFunctionQuery {
    public enum Refresh: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case `true`
        case `false`
        case waitFor = "wait_for"
    }
}

extension ElasticElasticsearchContracts1.Bulk.RequestValues.PutQuery.Refresh {
    public var description: String { rawValue }
}

extension ElasticElasticsearchContracts1.Bulk.RequestValues.PutQuery {
    public enum Refresh: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case `true`
        case `false`
        case waitFor = "wait_for"
    }
}

extension ElasticElasticsearchContracts1.Bulk.RequestValues.CallAsFunctionIndexQuery.Refresh {
    public var description: String { rawValue }
}

extension ElasticElasticsearchContracts1.Bulk.RequestValues.CallAsFunctionIndexQuery {
    public enum Refresh: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case `true`
        case `false`
        case waitFor = "wait_for"
    }
}

extension ElasticElasticsearchContracts1.Bulk.RequestValues.PutIndexQuery.Refresh {
    public var description: String { rawValue }
}

extension ElasticElasticsearchContracts1.Bulk.RequestValues.PutIndexQuery {
    public enum Refresh: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case `true`
        case `false`
        case waitFor = "wait_for"
    }
}
