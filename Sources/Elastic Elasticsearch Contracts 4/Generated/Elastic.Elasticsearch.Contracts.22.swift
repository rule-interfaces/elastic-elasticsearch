public import Elastic_Elasticsearch_Types
public import Elastic_Elasticsearch_Types_1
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

extension ElasticElasticsearchContracts4.Ingest {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Simulate: Simulate.Interface, Sendable {
        public protocol Interface {
            func get(
                _ query: ElasticElasticsearchContracts4.Ingest.Simulate.RequestValues.GetQuery2,
                _ request: ElasticElasticsearchContracts4.Ingest.Simulate.RequestValues.GetQuery
            ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts4.Ingest.Simulate.Reply.GetQuery
            func callAsFunction(
                _ query: ElasticElasticsearchContracts4.Ingest.Simulate.RequestValues.CallAsFunctionQuery2,
                _ request: ElasticElasticsearchContracts4.Ingest.Simulate.RequestValues.CallAsFunctionQuery
            ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts4.Ingest.Simulate.Reply.CallAsFunctionQuery
            func get(
                index: String,
                _ query: ElasticElasticsearchContracts4.Ingest.Simulate.RequestValues.GetIndexQuery,
                _ request: ElasticElasticsearchContracts4.Ingest.Simulate.RequestValues.GetIndex
            ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts4.Ingest.Simulate.Reply.GetIndex
            func callAsFunction(
                index: String,
                _ query: ElasticElasticsearchContracts4.Ingest.Simulate.RequestValues.CallAsFunctionIndexQuery,
                _ request: ElasticElasticsearchContracts4.Ingest.Simulate.RequestValues.CallAsFunctionIndex
            ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts4.Ingest.Simulate.Reply.CallAsFunctionIndex
        }
    }
}

extension ElasticElasticsearchContracts4.Ingest.Simulate: HTTP.Interface {}

extension ElasticElasticsearchContracts4.Ingest.Simulate.GetQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "_ingest/_simulate"
        HTTP.Query.form(ElasticElasticsearchContracts4.Ingest.Simulate.RequestValues.GetQuery2.self)
        HTTP.Body.json(ElasticElasticsearchContracts4.Ingest.Simulate.RequestValues.GetQuery.self)
    }
}

extension ElasticElasticsearchContracts4.Ingest.Simulate.Query: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "_ingest/_simulate"
        HTTP.Query.form(ElasticElasticsearchContracts4.Ingest.Simulate.RequestValues.CallAsFunctionQuery2.self)
        HTTP.Body.json(ElasticElasticsearchContracts4.Ingest.Simulate.RequestValues.CallAsFunctionQuery.self)
    }
}

extension ElasticElasticsearchContracts4.Ingest.Simulate.GetIndex: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("_ingest/pipeline/_simulate", "_ingest/pipeline/{}")
        "_ingest"
        \.index
        "_simulate"
        HTTP.Query.form(ElasticElasticsearchContracts4.Ingest.Simulate.RequestValues.GetIndexQuery.self)
        HTTP.Body.json(ElasticElasticsearchContracts4.Ingest.Simulate.RequestValues.GetIndex.self)
    }
}

extension ElasticElasticsearchContracts4.Ingest.Simulate.Index: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Segments.Except("_ingest/pipeline/_simulate")
        "_ingest"
        \.index
        "_simulate"
        HTTP.Query.form(ElasticElasticsearchContracts4.Ingest.Simulate.RequestValues.CallAsFunctionIndexQuery.self)
        HTTP.Body.json(ElasticElasticsearchContracts4.Ingest.Simulate.RequestValues.CallAsFunctionIndex.self)
    }
}

extension ElasticElasticsearchContracts4.Ingest.Simulate {
    public enum RequestValues {}
}

extension ElasticElasticsearchContracts4.Ingest.Simulate.RequestValues {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery2: Hashable, Sendable, Form.Coded {
        public var pipeline: String?
        public var mergeType: ElasticElasticsearchContracts4.Ingest.Simulate.RequestValues.GetQuery2.MergeType?

        public init(pipeline: String? = nil, mergeType: ElasticElasticsearchContracts4.Ingest.Simulate.RequestValues.GetQuery2.MergeType? = nil) {
            self.pipeline = pipeline
            self.mergeType = mergeType
        }
    }
}

extension ElasticElasticsearchContracts4.Ingest.Simulate.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetQuery: Hashable, Sendable, JSON.Coded {
        public var docs: [Elastic.Elasticsearch.IngestDocument]
        public var componentTemplateSubstitutions: [String: Elastic.Elasticsearch.ClusterComponentTemplateNode]?
        public var indexTemplateSubstitutions: [String: Elastic.Elasticsearch.IndicesIndexTemplate]?
        public var mappingAddition: Elastic.Elasticsearch.MappingTypeMapping?
        public var pipelineSubstitutions: [String: Elastic.Elasticsearch.IngestPipeline]?

        public init(
            docs: [Elastic.Elasticsearch.IngestDocument],
            componentTemplateSubstitutions: [String: Elastic.Elasticsearch.ClusterComponentTemplateNode]? = nil,
            indexTemplateSubstitutions: [String: Elastic.Elasticsearch.IndicesIndexTemplate]? = nil,
            mappingAddition: Elastic.Elasticsearch.MappingTypeMapping? = nil,
            pipelineSubstitutions: [String: Elastic.Elasticsearch.IngestPipeline]? = nil
        ) {
            self.docs = docs
            self.componentTemplateSubstitutions = componentTemplateSubstitutions
            self.indexTemplateSubstitutions = indexTemplateSubstitutions
            self.mappingAddition = mappingAddition
            self.pipelineSubstitutions = pipelineSubstitutions
        }
    }
}

extension ElasticElasticsearchContracts4.Ingest.Simulate.RequestValues {
    @Form(keys: .snake, arrays: .repeated)
    public struct CallAsFunctionQuery2: Hashable, Sendable, Form.Coded {
        public var pipeline: String?
        public var mergeType: ElasticElasticsearchContracts4.Ingest.Simulate.RequestValues.CallAsFunctionQuery2.MergeType?

        public init(pipeline: String? = nil, mergeType: ElasticElasticsearchContracts4.Ingest.Simulate.RequestValues.CallAsFunctionQuery2.MergeType? = nil) {
            self.pipeline = pipeline
            self.mergeType = mergeType
        }
    }
}

extension ElasticElasticsearchContracts4.Ingest.Simulate.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunctionQuery: Hashable, Sendable, JSON.Coded {
        public var docs: [Elastic.Elasticsearch.IngestDocument]
        public var componentTemplateSubstitutions: [String: Elastic.Elasticsearch.ClusterComponentTemplateNode]?
        public var indexTemplateSubstitutions: [String: Elastic.Elasticsearch.IndicesIndexTemplate]?
        public var mappingAddition: Elastic.Elasticsearch.MappingTypeMapping?
        public var pipelineSubstitutions: [String: Elastic.Elasticsearch.IngestPipeline]?

        public init(
            docs: [Elastic.Elasticsearch.IngestDocument],
            componentTemplateSubstitutions: [String: Elastic.Elasticsearch.ClusterComponentTemplateNode]? = nil,
            indexTemplateSubstitutions: [String: Elastic.Elasticsearch.IndicesIndexTemplate]? = nil,
            mappingAddition: Elastic.Elasticsearch.MappingTypeMapping? = nil,
            pipelineSubstitutions: [String: Elastic.Elasticsearch.IngestPipeline]? = nil
        ) {
            self.docs = docs
            self.componentTemplateSubstitutions = componentTemplateSubstitutions
            self.indexTemplateSubstitutions = indexTemplateSubstitutions
            self.mappingAddition = mappingAddition
            self.pipelineSubstitutions = pipelineSubstitutions
        }
    }
}

extension ElasticElasticsearchContracts4.Ingest.Simulate.RequestValues {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetIndexQuery: Hashable, Sendable, Form.Coded {
        public var pipeline: String?
        public var mergeType: ElasticElasticsearchContracts4.Ingest.Simulate.RequestValues.GetIndexQuery.MergeType?

        public init(pipeline: String? = nil, mergeType: ElasticElasticsearchContracts4.Ingest.Simulate.RequestValues.GetIndexQuery.MergeType? = nil) {
            self.pipeline = pipeline
            self.mergeType = mergeType
        }
    }
}

extension ElasticElasticsearchContracts4.Ingest.Simulate.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetIndex: Hashable, Sendable, JSON.Coded {
        public var docs: [Elastic.Elasticsearch.IngestDocument]
        public var componentTemplateSubstitutions: [String: Elastic.Elasticsearch.ClusterComponentTemplateNode]?
        public var indexTemplateSubstitutions: [String: Elastic.Elasticsearch.IndicesIndexTemplate]?
        public var mappingAddition: Elastic.Elasticsearch.MappingTypeMapping?
        public var pipelineSubstitutions: [String: Elastic.Elasticsearch.IngestPipeline]?

        public init(
            docs: [Elastic.Elasticsearch.IngestDocument],
            componentTemplateSubstitutions: [String: Elastic.Elasticsearch.ClusterComponentTemplateNode]? = nil,
            indexTemplateSubstitutions: [String: Elastic.Elasticsearch.IndicesIndexTemplate]? = nil,
            mappingAddition: Elastic.Elasticsearch.MappingTypeMapping? = nil,
            pipelineSubstitutions: [String: Elastic.Elasticsearch.IngestPipeline]? = nil
        ) {
            self.docs = docs
            self.componentTemplateSubstitutions = componentTemplateSubstitutions
            self.indexTemplateSubstitutions = indexTemplateSubstitutions
            self.mappingAddition = mappingAddition
            self.pipelineSubstitutions = pipelineSubstitutions
        }
    }
}

extension ElasticElasticsearchContracts4.Ingest.Simulate.RequestValues {
    @Form(keys: .snake, arrays: .repeated)
    public struct CallAsFunctionIndexQuery: Hashable, Sendable, Form.Coded {
        public var pipeline: String?
        public var mergeType: ElasticElasticsearchContracts4.Ingest.Simulate.RequestValues.CallAsFunctionIndexQuery.MergeType?

        public init(pipeline: String? = nil, mergeType: ElasticElasticsearchContracts4.Ingest.Simulate.RequestValues.CallAsFunctionIndexQuery.MergeType? = nil) {
            self.pipeline = pipeline
            self.mergeType = mergeType
        }
    }
}

extension ElasticElasticsearchContracts4.Ingest.Simulate.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunctionIndex: Hashable, Sendable, JSON.Coded {
        public var docs: [Elastic.Elasticsearch.IngestDocument]
        public var componentTemplateSubstitutions: [String: Elastic.Elasticsearch.ClusterComponentTemplateNode]?
        public var indexTemplateSubstitutions: [String: Elastic.Elasticsearch.IndicesIndexTemplate]?
        public var mappingAddition: Elastic.Elasticsearch.MappingTypeMapping?
        public var pipelineSubstitutions: [String: Elastic.Elasticsearch.IngestPipeline]?

        public init(
            docs: [Elastic.Elasticsearch.IngestDocument],
            componentTemplateSubstitutions: [String: Elastic.Elasticsearch.ClusterComponentTemplateNode]? = nil,
            indexTemplateSubstitutions: [String: Elastic.Elasticsearch.IndicesIndexTemplate]? = nil,
            mappingAddition: Elastic.Elasticsearch.MappingTypeMapping? = nil,
            pipelineSubstitutions: [String: Elastic.Elasticsearch.IngestPipeline]? = nil
        ) {
            self.docs = docs
            self.componentTemplateSubstitutions = componentTemplateSubstitutions
            self.indexTemplateSubstitutions = indexTemplateSubstitutions
            self.mappingAddition = mappingAddition
            self.pipelineSubstitutions = pipelineSubstitutions
        }
    }
}

extension ElasticElasticsearchContracts4.Ingest.Simulate {
    public enum Reply {}
}

extension ElasticElasticsearchContracts4.Ingest.Simulate.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetQuery: Hashable, Sendable, JSON.Coded {
        public var docs: [Elastic.Elasticsearch.SimulateIngestSimulateIngestDocumentResult]

        public init(docs: [Elastic.Elasticsearch.SimulateIngestSimulateIngestDocumentResult]) {
            self.docs = docs
        }
    }
}

extension ElasticElasticsearchContracts4.Ingest.Simulate.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunctionQuery: Hashable, Sendable, JSON.Coded {
        public var docs: [Elastic.Elasticsearch.SimulateIngestSimulateIngestDocumentResult]

        public init(docs: [Elastic.Elasticsearch.SimulateIngestSimulateIngestDocumentResult]) {
            self.docs = docs
        }
    }
}

extension ElasticElasticsearchContracts4.Ingest.Simulate.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetIndex: Hashable, Sendable, JSON.Coded {
        public var docs: [Elastic.Elasticsearch.SimulateIngestSimulateIngestDocumentResult]

        public init(docs: [Elastic.Elasticsearch.SimulateIngestSimulateIngestDocumentResult]) {
            self.docs = docs
        }
    }
}

extension ElasticElasticsearchContracts4.Ingest.Simulate.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunctionIndex: Hashable, Sendable, JSON.Coded {
        public var docs: [Elastic.Elasticsearch.SimulateIngestSimulateIngestDocumentResult]

        public init(docs: [Elastic.Elasticsearch.SimulateIngestSimulateIngestDocumentResult]) {
            self.docs = docs
        }
    }
}

extension ElasticElasticsearchContracts4.Ingest.Simulate.RequestValues.GetQuery2.MergeType {
    public var description: String { rawValue }
}

extension ElasticElasticsearchContracts4.Ingest.Simulate.RequestValues.GetQuery2 {
    public enum MergeType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case index
        case template
    }
}

extension ElasticElasticsearchContracts4.Ingest.Simulate.RequestValues.CallAsFunctionQuery2.MergeType {
    public var description: String { rawValue }
}

extension ElasticElasticsearchContracts4.Ingest.Simulate.RequestValues.CallAsFunctionQuery2 {
    public enum MergeType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case index
        case template
    }
}

extension ElasticElasticsearchContracts4.Ingest.Simulate.RequestValues.GetIndexQuery.MergeType {
    public var description: String { rawValue }
}

extension ElasticElasticsearchContracts4.Ingest.Simulate.RequestValues.GetIndexQuery {
    public enum MergeType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case index
        case template
    }
}

extension ElasticElasticsearchContracts4.Ingest.Simulate.RequestValues.CallAsFunctionIndexQuery.MergeType {
    public var description: String { rawValue }
}

extension ElasticElasticsearchContracts4.Ingest.Simulate.RequestValues.CallAsFunctionIndexQuery {
    public enum MergeType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case index
        case template
    }
}
