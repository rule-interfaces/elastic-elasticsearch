import Coder_Macros
public import Elastic_Elasticsearch_Types
public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_6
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

extension ElasticElasticsearchContracts3.IndexTemplate {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Simulate: Simulate.Interface, Sendable {
        public protocol Interface {
            func callAsFunction(
                _ query: ElasticElasticsearchContracts3.IndexTemplate.Simulate.RequestValues.CallAsFunctionQuery2,
                _ request: ElasticElasticsearchContracts3.IndexTemplate.Simulate.RequestValues.CallAsFunctionQuery
            ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts3.IndexTemplate.Simulate.Reply.CallAsFunctionQuery
            func callAsFunction(
                name: String,
                _ query: ElasticElasticsearchContracts3.IndexTemplate.Simulate.RequestValues.CallAsFunctionNameQuery,
                _ request: ElasticElasticsearchContracts3.IndexTemplate.Simulate.RequestValues.CallAsFunctionName
            ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts3.IndexTemplate.Simulate.Reply.CallAsFunctionName
        }
    }
}

extension ElasticElasticsearchContracts3.IndexTemplate.Simulate: HTTP.Interface {}

extension ElasticElasticsearchContracts3.IndexTemplate.Simulate.Query: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "_index_template/_simulate"
        HTTP.Query.form(ElasticElasticsearchContracts3.IndexTemplate.Simulate.RequestValues.CallAsFunctionQuery2.self)
        HTTP.Body.json(ElasticElasticsearchContracts3.IndexTemplate.Simulate.RequestValues.CallAsFunctionQuery.self)
    }
}

extension ElasticElasticsearchContracts3.IndexTemplate.Simulate.Name: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "_index_template/_simulate"
        \.name
        HTTP.Query.form(ElasticElasticsearchContracts3.IndexTemplate.Simulate.RequestValues.CallAsFunctionNameQuery.self)
        HTTP.Body.json(ElasticElasticsearchContracts3.IndexTemplate.Simulate.RequestValues.CallAsFunctionName.self)
    }
}

extension ElasticElasticsearchContracts3.IndexTemplate.Simulate {
    public enum RequestValues {}
}

extension ElasticElasticsearchContracts3.IndexTemplate.Simulate.RequestValues {
    @Form(keys: .snake, arrays: .repeated)
    public struct CallAsFunctionQuery2: Hashable, Sendable, Form.Coded {
        public var create: Bool?
        public var cause: String?
        public var masterTimeout: String?
        public var includeDefaults: Bool?

        public init(create: Bool? = nil, cause: String? = nil, masterTimeout: String? = nil, includeDefaults: Bool? = nil) {
            self.create = create
            self.cause = cause
            self.masterTimeout = masterTimeout
            self.includeDefaults = includeDefaults
        }
    }
}

extension ElasticElasticsearchContracts3.IndexTemplate.Simulate.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunctionQuery: Hashable, Sendable, JSON.Coded {
        public var allowAutoCreate: Bool?
        public var indexPatterns: Elastic.Elasticsearch.Indices?
        public var composedOf: [String]?
        public var template: Elastic.Elasticsearch.IndicesPutIndexTemplateIndexTemplateMapping?
        public var dataStream: Elastic.Elasticsearch.IndicesDataStreamVisibility?
        public var priority: Int64?
        public var version: Int64?
        @Named("_meta")
        public var meta: [String: JSON]?
        public var ignoreMissingComponentTemplates: [String]?
        public var deprecated: Bool?

        @inline(never)
        public init(
            allowAutoCreate: Bool? = nil,
            indexPatterns: Elastic.Elasticsearch.Indices? = nil,
            composedOf: [String]? = nil,
            template: Elastic.Elasticsearch.IndicesPutIndexTemplateIndexTemplateMapping? = nil,
            dataStream: Elastic.Elasticsearch.IndicesDataStreamVisibility? = nil,
            priority: Int64? = nil,
            version: Int64? = nil,
            meta: [String: JSON]? = nil,
            ignoreMissingComponentTemplates: [String]? = nil,
            deprecated: Bool? = nil
        ) {
            self.allowAutoCreate = allowAutoCreate
            self.indexPatterns = indexPatterns
            self.composedOf = composedOf
            self.template = template
            self.dataStream = dataStream
            self.priority = priority
            self.version = version
            self.meta = meta
            self.ignoreMissingComponentTemplates = ignoreMissingComponentTemplates
            self.deprecated = deprecated
        }
    }
}

extension ElasticElasticsearchContracts3.IndexTemplate.Simulate.RequestValues {
    @Form(keys: .snake, arrays: .repeated)
    public struct CallAsFunctionNameQuery: Hashable, Sendable, Form.Coded {
        public var create: Bool?
        public var cause: String?
        public var masterTimeout: String?
        public var includeDefaults: Bool?

        public init(create: Bool? = nil, cause: String? = nil, masterTimeout: String? = nil, includeDefaults: Bool? = nil) {
            self.create = create
            self.cause = cause
            self.masterTimeout = masterTimeout
            self.includeDefaults = includeDefaults
        }
    }
}

extension ElasticElasticsearchContracts3.IndexTemplate.Simulate.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunctionName: Hashable, Sendable, JSON.Coded {
        public var allowAutoCreate: Bool?
        public var indexPatterns: Elastic.Elasticsearch.Indices?
        public var composedOf: [String]?
        public var template: Elastic.Elasticsearch.IndicesPutIndexTemplateIndexTemplateMapping?
        public var dataStream: Elastic.Elasticsearch.IndicesDataStreamVisibility?
        public var priority: Int64?
        public var version: Int64?
        @Named("_meta")
        public var meta: [String: JSON]?
        public var ignoreMissingComponentTemplates: [String]?
        public var deprecated: Bool?

        @inline(never)
        public init(
            allowAutoCreate: Bool? = nil,
            indexPatterns: Elastic.Elasticsearch.Indices? = nil,
            composedOf: [String]? = nil,
            template: Elastic.Elasticsearch.IndicesPutIndexTemplateIndexTemplateMapping? = nil,
            dataStream: Elastic.Elasticsearch.IndicesDataStreamVisibility? = nil,
            priority: Int64? = nil,
            version: Int64? = nil,
            meta: [String: JSON]? = nil,
            ignoreMissingComponentTemplates: [String]? = nil,
            deprecated: Bool? = nil
        ) {
            self.allowAutoCreate = allowAutoCreate
            self.indexPatterns = indexPatterns
            self.composedOf = composedOf
            self.template = template
            self.dataStream = dataStream
            self.priority = priority
            self.version = version
            self.meta = meta
            self.ignoreMissingComponentTemplates = ignoreMissingComponentTemplates
            self.deprecated = deprecated
        }
    }
}

extension ElasticElasticsearchContracts3.IndexTemplate.Simulate {
    public enum Reply {}
}

extension ElasticElasticsearchContracts3.IndexTemplate.Simulate.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunctionQuery: Hashable, Sendable, JSON.Coded {
        public var template: Elastic.Elasticsearch.IndicesSimulateTemplateTemplate
        public var overlapping: [Elastic.Elasticsearch.IndicesSimulateTemplateOverlapping]?

        @inline(never)
        public init(template: Elastic.Elasticsearch.IndicesSimulateTemplateTemplate, overlapping: [Elastic.Elasticsearch.IndicesSimulateTemplateOverlapping]? = nil) {
            self.template = template
            self.overlapping = overlapping
        }
    }
}

extension ElasticElasticsearchContracts3.IndexTemplate.Simulate.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunctionName: Hashable, Sendable, JSON.Coded {
        public var template: Elastic.Elasticsearch.IndicesSimulateTemplateTemplate
        public var overlapping: [Elastic.Elasticsearch.IndicesSimulateTemplateOverlapping]?

        @inline(never)
        public init(template: Elastic.Elasticsearch.IndicesSimulateTemplateTemplate, overlapping: [Elastic.Elasticsearch.IndicesSimulateTemplateOverlapping]? = nil) {
            self.template = template
            self.overlapping = overlapping
        }
    }
}
