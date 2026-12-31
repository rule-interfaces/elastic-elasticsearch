import Coder_Macros
public import Elastic_Elasticsearch_Types
public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_2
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
    public struct SimulateIndex: SimulateIndex.Interface, Sendable {
        public protocol Interface {
            func callAsFunction(
                name: String,
                _ query: ElasticElasticsearchContracts3.IndexTemplate.SimulateIndex.RequestValues.CallAsFunctionQuery,
                _ request: ElasticElasticsearchContracts3.IndexTemplate.SimulateIndex.RequestValues.CallAsFunction
            ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts3.IndexTemplate.SimulateIndex.Reply.CallAsFunction
        }
    }
}

extension ElasticElasticsearchContracts3.IndexTemplate.SimulateIndex: HTTP.Interface {}

extension ElasticElasticsearchContracts3.IndexTemplate.SimulateIndex.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "_index_template/_simulate_index"
        \.name
        HTTP.Query.form(ElasticElasticsearchContracts3.IndexTemplate.SimulateIndex.RequestValues.CallAsFunctionQuery.self)
        HTTP.Body.json(ElasticElasticsearchContracts3.IndexTemplate.SimulateIndex.RequestValues.CallAsFunction.self)
    }
}

extension ElasticElasticsearchContracts3.IndexTemplate.SimulateIndex {
    public enum RequestValues {}
}

extension ElasticElasticsearchContracts3.IndexTemplate.SimulateIndex.RequestValues {
    @Form(keys: .snake, arrays: .repeated)
    public struct CallAsFunctionQuery: Hashable, Sendable, Form.Coded {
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

extension ElasticElasticsearchContracts3.IndexTemplate.SimulateIndex.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunction: Hashable, Sendable, JSON.Coded {
        public var indexPatterns: Elastic.Elasticsearch.Names
        public var composedOf: [String]
        public var template: Elastic.Elasticsearch.IndicesIndexTemplateSummary?
        public var version: Int64?
        public var priority: Int64?
        @Named("_meta")
        public var meta: [String: JSON]?
        public var allowAutoCreate: Bool?
        public var dataStream: Elastic.Elasticsearch.IndicesIndexTemplateDataStreamConfiguration?
        public var deprecated: Bool?
        public var ignoreMissingComponentTemplates: Elastic.Elasticsearch.Names?
        public var createdDate: Elastic.Elasticsearch.DateTime?
        public var createdDateMillis: Int64?
        public var modifiedDate: Elastic.Elasticsearch.DateTime?
        public var modifiedDateMillis: Int64?

        @inline(never)
        public init(
            indexPatterns: Elastic.Elasticsearch.Names,
            composedOf: [String],
            template: Elastic.Elasticsearch.IndicesIndexTemplateSummary? = nil,
            version: Int64? = nil,
            priority: Int64? = nil,
            meta: [String: JSON]? = nil,
            allowAutoCreate: Bool? = nil,
            dataStream: Elastic.Elasticsearch.IndicesIndexTemplateDataStreamConfiguration? = nil,
            deprecated: Bool? = nil,
            ignoreMissingComponentTemplates: Elastic.Elasticsearch.Names? = nil,
            createdDate: Elastic.Elasticsearch.DateTime? = nil,
            createdDateMillis: Int64? = nil,
            modifiedDate: Elastic.Elasticsearch.DateTime? = nil,
            modifiedDateMillis: Int64? = nil
        ) {
            self.indexPatterns = indexPatterns
            self.composedOf = composedOf
            self.template = template
            self.version = version
            self.priority = priority
            self.meta = meta
            self.allowAutoCreate = allowAutoCreate
            self.dataStream = dataStream
            self.deprecated = deprecated
            self.ignoreMissingComponentTemplates = ignoreMissingComponentTemplates
            self.createdDate = createdDate
            self.createdDateMillis = createdDateMillis
            self.modifiedDate = modifiedDate
            self.modifiedDateMillis = modifiedDateMillis
        }
    }
}

extension ElasticElasticsearchContracts3.IndexTemplate.SimulateIndex {
    public enum Reply {}
}

extension ElasticElasticsearchContracts3.IndexTemplate.SimulateIndex.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunction: Hashable, Sendable, JSON.Coded {
        public var template: Elastic.Elasticsearch.IndicesSimulateTemplateTemplate
        public var overlapping: [Elastic.Elasticsearch.IndicesSimulateTemplateOverlapping]?

        @inline(never)
        public init(template: Elastic.Elasticsearch.IndicesSimulateTemplateTemplate, overlapping: [Elastic.Elasticsearch.IndicesSimulateTemplateOverlapping]? = nil) {
            self.template = template
            self.overlapping = overlapping
        }
    }
}
