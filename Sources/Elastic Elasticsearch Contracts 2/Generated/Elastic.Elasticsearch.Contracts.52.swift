public import Elastic_Elasticsearch_Types
public import Elastic_Elasticsearch_Types_1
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
    public struct FieldCaps: FieldCaps.Interface, Sendable {
        public protocol Interface {
            func get(
                _ query: ElasticElasticsearchContracts2.FieldCaps.RequestValues.GetQuery2,
                _ request: ElasticElasticsearchContracts2.FieldCaps.RequestValues.GetQuery
            ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts2.FieldCaps.Reply.GetQuery
            func callAsFunction(
                _ query: ElasticElasticsearchContracts2.FieldCaps.RequestValues.CallAsFunctionQuery2,
                _ request: ElasticElasticsearchContracts2.FieldCaps.RequestValues.CallAsFunctionQuery
            ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts2.FieldCaps.Reply.CallAsFunctionQuery
            func get(
                index: String,
                _ query: ElasticElasticsearchContracts2.FieldCaps.RequestValues.GetIndexQuery,
                _ request: ElasticElasticsearchContracts2.FieldCaps.RequestValues.GetIndex
            ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts2.FieldCaps.Reply.GetIndex
            func callAsFunction(
                index: String,
                _ query: ElasticElasticsearchContracts2.FieldCaps.RequestValues.CallAsFunctionIndexQuery,
                _ request: ElasticElasticsearchContracts2.FieldCaps.RequestValues.CallAsFunctionIndex
            ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts2.FieldCaps.Reply.CallAsFunctionIndex
        }
    }
}

extension ElasticElasticsearchContracts2.FieldCaps: HTTP.Interface {}

extension ElasticElasticsearchContracts2.FieldCaps.GetQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "_field_caps"
        HTTP.Query.form(ElasticElasticsearchContracts2.FieldCaps.RequestValues.GetQuery2.self)
        HTTP.Body.json(ElasticElasticsearchContracts2.FieldCaps.RequestValues.GetQuery.self)
    }
}

extension ElasticElasticsearchContracts2.FieldCaps.Query: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "_field_caps"
        HTTP.Query.form(ElasticElasticsearchContracts2.FieldCaps.RequestValues.CallAsFunctionQuery2.self)
        HTTP.Body.json(ElasticElasticsearchContracts2.FieldCaps.RequestValues.CallAsFunctionQuery.self)
    }
}

extension ElasticElasticsearchContracts2.FieldCaps.GetIndex: HTTP.Operation {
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
        "_field_caps"
        HTTP.Query.form(ElasticElasticsearchContracts2.FieldCaps.RequestValues.GetIndexQuery.self)
        HTTP.Body.json(ElasticElasticsearchContracts2.FieldCaps.RequestValues.GetIndex.self)
    }
}

extension ElasticElasticsearchContracts2.FieldCaps.Index: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Segments.Except("_component_template/{}", "_dangling/{}", "_index_template/{}", "_inference/{}", "_scripts/{}", "_snapshot/{}", "_template/{}")
        \.index
        "_field_caps"
        HTTP.Query.form(ElasticElasticsearchContracts2.FieldCaps.RequestValues.CallAsFunctionIndexQuery.self)
        HTTP.Body.json(ElasticElasticsearchContracts2.FieldCaps.RequestValues.CallAsFunctionIndex.self)
    }
}

extension ElasticElasticsearchContracts2.FieldCaps {
    public enum RequestValues {}
}

extension ElasticElasticsearchContracts2.FieldCaps.RequestValues {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery2: Hashable, Sendable, Form.Coded {
        public var allowNoIndices: Bool?
        public var expandWildcards: Elastic.Elasticsearch.ExpandWildcardsForm?
        public var fields: Elastic.Elasticsearch.FieldsForm?
        public var ignoreUnavailable: Bool?
        public var includeUnmapped: Bool?
        public var filters: ElasticElasticsearchContracts2.FieldCaps.RequestValues.GetQuery2.Filters?
        public var types: [String]?
        public var includeEmptyFields: Bool?

        public init(
            allowNoIndices: Bool? = nil,
            expandWildcards: Elastic.Elasticsearch.ExpandWildcardsForm? = nil,
            fields: Elastic.Elasticsearch.FieldsForm? = nil,
            ignoreUnavailable: Bool? = nil,
            includeUnmapped: Bool? = nil,
            filters: ElasticElasticsearchContracts2.FieldCaps.RequestValues.GetQuery2.Filters? = nil,
            types: [String]? = nil,
            includeEmptyFields: Bool? = nil
        ) {
            self.allowNoIndices = allowNoIndices
            self.expandWildcards = expandWildcards
            self.fields = fields
            self.ignoreUnavailable = ignoreUnavailable
            self.includeUnmapped = includeUnmapped
            self.filters = filters
            self.types = types
            self.includeEmptyFields = includeEmptyFields
        }
    }
}

extension ElasticElasticsearchContracts2.FieldCaps.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetQuery: Hashable, Sendable, JSON.Coded {
        public var fields: Elastic.Elasticsearch.Fields?
        public var indexFilter: Elastic.Elasticsearch.Indirect<Elastic.Elasticsearch.QueryDslQueryContainer>?
        public var runtimeMappings: [String: Elastic.Elasticsearch.MappingRuntimeField]?

        public init(
            fields: Elastic.Elasticsearch.Fields? = nil,
            indexFilter: Elastic.Elasticsearch.Indirect<Elastic.Elasticsearch.QueryDslQueryContainer>? = nil,
            runtimeMappings: [String: Elastic.Elasticsearch.MappingRuntimeField]? = nil
        ) {
            self.fields = fields
            self.indexFilter = indexFilter
            self.runtimeMappings = runtimeMappings
        }
    }
}

extension ElasticElasticsearchContracts2.FieldCaps.RequestValues {
    @Form(keys: .snake, arrays: .repeated)
    public struct CallAsFunctionQuery2: Hashable, Sendable, Form.Coded {
        public var allowNoIndices: Bool?
        public var expandWildcards: Elastic.Elasticsearch.ExpandWildcardsForm?
        public var fields: Elastic.Elasticsearch.FieldsForm?
        public var ignoreUnavailable: Bool?
        public var includeUnmapped: Bool?
        public var filters: ElasticElasticsearchContracts2.FieldCaps.RequestValues.CallAsFunctionQuery2.Filters?
        public var types: [String]?
        public var includeEmptyFields: Bool?

        public init(
            allowNoIndices: Bool? = nil,
            expandWildcards: Elastic.Elasticsearch.ExpandWildcardsForm? = nil,
            fields: Elastic.Elasticsearch.FieldsForm? = nil,
            ignoreUnavailable: Bool? = nil,
            includeUnmapped: Bool? = nil,
            filters: ElasticElasticsearchContracts2.FieldCaps.RequestValues.CallAsFunctionQuery2.Filters? = nil,
            types: [String]? = nil,
            includeEmptyFields: Bool? = nil
        ) {
            self.allowNoIndices = allowNoIndices
            self.expandWildcards = expandWildcards
            self.fields = fields
            self.ignoreUnavailable = ignoreUnavailable
            self.includeUnmapped = includeUnmapped
            self.filters = filters
            self.types = types
            self.includeEmptyFields = includeEmptyFields
        }
    }
}

extension ElasticElasticsearchContracts2.FieldCaps.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunctionQuery: Hashable, Sendable, JSON.Coded {
        public var fields: Elastic.Elasticsearch.Fields?
        public var indexFilter: Elastic.Elasticsearch.Indirect<Elastic.Elasticsearch.QueryDslQueryContainer>?
        public var runtimeMappings: [String: Elastic.Elasticsearch.MappingRuntimeField]?

        public init(
            fields: Elastic.Elasticsearch.Fields? = nil,
            indexFilter: Elastic.Elasticsearch.Indirect<Elastic.Elasticsearch.QueryDslQueryContainer>? = nil,
            runtimeMappings: [String: Elastic.Elasticsearch.MappingRuntimeField]? = nil
        ) {
            self.fields = fields
            self.indexFilter = indexFilter
            self.runtimeMappings = runtimeMappings
        }
    }
}

extension ElasticElasticsearchContracts2.FieldCaps.RequestValues {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetIndexQuery: Hashable, Sendable, Form.Coded {
        public var allowNoIndices: Bool?
        public var expandWildcards: Elastic.Elasticsearch.ExpandWildcardsForm?
        public var fields: Elastic.Elasticsearch.FieldsForm?
        public var ignoreUnavailable: Bool?
        public var includeUnmapped: Bool?
        public var filters: ElasticElasticsearchContracts2.FieldCaps.RequestValues.GetIndexQuery.Filters?
        public var types: [String]?
        public var includeEmptyFields: Bool?

        public init(
            allowNoIndices: Bool? = nil,
            expandWildcards: Elastic.Elasticsearch.ExpandWildcardsForm? = nil,
            fields: Elastic.Elasticsearch.FieldsForm? = nil,
            ignoreUnavailable: Bool? = nil,
            includeUnmapped: Bool? = nil,
            filters: ElasticElasticsearchContracts2.FieldCaps.RequestValues.GetIndexQuery.Filters? = nil,
            types: [String]? = nil,
            includeEmptyFields: Bool? = nil
        ) {
            self.allowNoIndices = allowNoIndices
            self.expandWildcards = expandWildcards
            self.fields = fields
            self.ignoreUnavailable = ignoreUnavailable
            self.includeUnmapped = includeUnmapped
            self.filters = filters
            self.types = types
            self.includeEmptyFields = includeEmptyFields
        }
    }
}

extension ElasticElasticsearchContracts2.FieldCaps.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetIndex: Hashable, Sendable, JSON.Coded {
        public var fields: Elastic.Elasticsearch.Fields?
        public var indexFilter: Elastic.Elasticsearch.Indirect<Elastic.Elasticsearch.QueryDslQueryContainer>?
        public var runtimeMappings: [String: Elastic.Elasticsearch.MappingRuntimeField]?

        public init(
            fields: Elastic.Elasticsearch.Fields? = nil,
            indexFilter: Elastic.Elasticsearch.Indirect<Elastic.Elasticsearch.QueryDslQueryContainer>? = nil,
            runtimeMappings: [String: Elastic.Elasticsearch.MappingRuntimeField]? = nil
        ) {
            self.fields = fields
            self.indexFilter = indexFilter
            self.runtimeMappings = runtimeMappings
        }
    }
}

extension ElasticElasticsearchContracts2.FieldCaps.RequestValues {
    @Form(keys: .snake, arrays: .repeated)
    public struct CallAsFunctionIndexQuery: Hashable, Sendable, Form.Coded {
        public var allowNoIndices: Bool?
        public var expandWildcards: Elastic.Elasticsearch.ExpandWildcardsForm?
        public var fields: Elastic.Elasticsearch.FieldsForm?
        public var ignoreUnavailable: Bool?
        public var includeUnmapped: Bool?
        public var filters: ElasticElasticsearchContracts2.FieldCaps.RequestValues.CallAsFunctionIndexQuery.Filters?
        public var types: [String]?
        public var includeEmptyFields: Bool?

        public init(
            allowNoIndices: Bool? = nil,
            expandWildcards: Elastic.Elasticsearch.ExpandWildcardsForm? = nil,
            fields: Elastic.Elasticsearch.FieldsForm? = nil,
            ignoreUnavailable: Bool? = nil,
            includeUnmapped: Bool? = nil,
            filters: ElasticElasticsearchContracts2.FieldCaps.RequestValues.CallAsFunctionIndexQuery.Filters? = nil,
            types: [String]? = nil,
            includeEmptyFields: Bool? = nil
        ) {
            self.allowNoIndices = allowNoIndices
            self.expandWildcards = expandWildcards
            self.fields = fields
            self.ignoreUnavailable = ignoreUnavailable
            self.includeUnmapped = includeUnmapped
            self.filters = filters
            self.types = types
            self.includeEmptyFields = includeEmptyFields
        }
    }
}

extension ElasticElasticsearchContracts2.FieldCaps.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunctionIndex: Hashable, Sendable, JSON.Coded {
        public var fields: Elastic.Elasticsearch.Fields?
        public var indexFilter: Elastic.Elasticsearch.Indirect<Elastic.Elasticsearch.QueryDslQueryContainer>?
        public var runtimeMappings: [String: Elastic.Elasticsearch.MappingRuntimeField]?

        public init(
            fields: Elastic.Elasticsearch.Fields? = nil,
            indexFilter: Elastic.Elasticsearch.Indirect<Elastic.Elasticsearch.QueryDslQueryContainer>? = nil,
            runtimeMappings: [String: Elastic.Elasticsearch.MappingRuntimeField]? = nil
        ) {
            self.fields = fields
            self.indexFilter = indexFilter
            self.runtimeMappings = runtimeMappings
        }
    }
}

extension ElasticElasticsearchContracts2.FieldCaps {
    public enum Reply {}
}

extension ElasticElasticsearchContracts2.FieldCaps.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetQuery: Hashable, Sendable, JSON.Coded {
        public var indices: Elastic.Elasticsearch.Indices
        public var fields: [String: [String: Elastic.Elasticsearch.FieldCapsFieldCapability]]

        public init(indices: Elastic.Elasticsearch.Indices, fields: [String: [String: Elastic.Elasticsearch.FieldCapsFieldCapability]]) {
            self.indices = indices
            self.fields = fields
        }
    }
}

extension ElasticElasticsearchContracts2.FieldCaps.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunctionQuery: Hashable, Sendable, JSON.Coded {
        public var indices: Elastic.Elasticsearch.Indices
        public var fields: [String: [String: Elastic.Elasticsearch.FieldCapsFieldCapability]]

        public init(indices: Elastic.Elasticsearch.Indices, fields: [String: [String: Elastic.Elasticsearch.FieldCapsFieldCapability]]) {
            self.indices = indices
            self.fields = fields
        }
    }
}

extension ElasticElasticsearchContracts2.FieldCaps.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetIndex: Hashable, Sendable, JSON.Coded {
        public var indices: Elastic.Elasticsearch.Indices
        public var fields: [String: [String: Elastic.Elasticsearch.FieldCapsFieldCapability]]

        public init(indices: Elastic.Elasticsearch.Indices, fields: [String: [String: Elastic.Elasticsearch.FieldCapsFieldCapability]]) {
            self.indices = indices
            self.fields = fields
        }
    }
}

extension ElasticElasticsearchContracts2.FieldCaps.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunctionIndex: Hashable, Sendable, JSON.Coded {
        public var indices: Elastic.Elasticsearch.Indices
        public var fields: [String: [String: Elastic.Elasticsearch.FieldCapsFieldCapability]]

        public init(indices: Elastic.Elasticsearch.Indices, fields: [String: [String: Elastic.Elasticsearch.FieldCapsFieldCapability]]) {
            self.indices = indices
            self.fields = fields
        }
    }
}

extension ElasticElasticsearchContracts2.FieldCaps.RequestValues.GetQuery2.Filters {
    public static var fields: Elastic.Elasticsearch.Choices<Self> {
        .init(
            read: { (node: Form.Node) throws(Form.Error) in
                if let value = Elastic.Elasticsearch.read(Form.Repeated(String.fields), node) { return .list(value) }
                if let value = Elastic.Elasticsearch.read(String.fields, node) { return .text(value) }
                throw .shape(path: [], expected: "one of 2 forms")
            },
            write: { (value: Self, node: inout Form.Node) throws(Form.Error) in
                switch value {
                case .list(let value): try Form.Repeated(String.fields).serialize(value, into: &node)
                case .text(let value): try String.fields.serialize(value, into: &node)
                }
            }
        )
    }
}

extension ElasticElasticsearchContracts2.FieldCaps.RequestValues.GetQuery2 {
    public indirect enum Filters: Hashable, Sendable, Form.Coded {
        case text(String)
        case list([String])
    }
}

extension ElasticElasticsearchContracts2.FieldCaps.RequestValues.CallAsFunctionQuery2.Filters {
    public static var fields: Elastic.Elasticsearch.Choices<Self> {
        .init(
            read: { (node: Form.Node) throws(Form.Error) in
                if let value = Elastic.Elasticsearch.read(Form.Repeated(String.fields), node) { return .list(value) }
                if let value = Elastic.Elasticsearch.read(String.fields, node) { return .text(value) }
                throw .shape(path: [], expected: "one of 2 forms")
            },
            write: { (value: Self, node: inout Form.Node) throws(Form.Error) in
                switch value {
                case .list(let value): try Form.Repeated(String.fields).serialize(value, into: &node)
                case .text(let value): try String.fields.serialize(value, into: &node)
                }
            }
        )
    }
}

extension ElasticElasticsearchContracts2.FieldCaps.RequestValues.CallAsFunctionQuery2 {
    public indirect enum Filters: Hashable, Sendable, Form.Coded {
        case text(String)
        case list([String])
    }
}

extension ElasticElasticsearchContracts2.FieldCaps.RequestValues.GetIndexQuery.Filters {
    public static var fields: Elastic.Elasticsearch.Choices<Self> {
        .init(
            read: { (node: Form.Node) throws(Form.Error) in
                if let value = Elastic.Elasticsearch.read(Form.Repeated(String.fields), node) { return .list(value) }
                if let value = Elastic.Elasticsearch.read(String.fields, node) { return .text(value) }
                throw .shape(path: [], expected: "one of 2 forms")
            },
            write: { (value: Self, node: inout Form.Node) throws(Form.Error) in
                switch value {
                case .list(let value): try Form.Repeated(String.fields).serialize(value, into: &node)
                case .text(let value): try String.fields.serialize(value, into: &node)
                }
            }
        )
    }
}

extension ElasticElasticsearchContracts2.FieldCaps.RequestValues.GetIndexQuery {
    public indirect enum Filters: Hashable, Sendable, Form.Coded {
        case text(String)
        case list([String])
    }
}

extension ElasticElasticsearchContracts2.FieldCaps.RequestValues.CallAsFunctionIndexQuery.Filters {
    public static var fields: Elastic.Elasticsearch.Choices<Self> {
        .init(
            read: { (node: Form.Node) throws(Form.Error) in
                if let value = Elastic.Elasticsearch.read(Form.Repeated(String.fields), node) { return .list(value) }
                if let value = Elastic.Elasticsearch.read(String.fields, node) { return .text(value) }
                throw .shape(path: [], expected: "one of 2 forms")
            },
            write: { (value: Self, node: inout Form.Node) throws(Form.Error) in
                switch value {
                case .list(let value): try Form.Repeated(String.fields).serialize(value, into: &node)
                case .text(let value): try String.fields.serialize(value, into: &node)
                }
            }
        )
    }
}

extension ElasticElasticsearchContracts2.FieldCaps.RequestValues.CallAsFunctionIndexQuery {
    public indirect enum Filters: Hashable, Sendable, Form.Coded {
        case text(String)
        case list([String])
    }
}
