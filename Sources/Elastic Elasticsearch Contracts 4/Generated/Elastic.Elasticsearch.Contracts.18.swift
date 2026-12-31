public import Elastic_Elasticsearch_Types
public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_4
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

extension ElasticElasticsearchContracts4.Ingest.Pipeline {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Simulate: Simulate.Interface, Sendable {
        public protocol Interface {
            func get(
                _ query: ElasticElasticsearchContracts4.Ingest.Pipeline.Simulate.RequestValues.GetQuery2,
                _ request: ElasticElasticsearchContracts4.Ingest.Pipeline.Simulate.RequestValues.GetQuery
            ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts4.Ingest.Pipeline.Simulate.Reply.GetQuery
            func callAsFunction(
                _ query: ElasticElasticsearchContracts4.Ingest.Pipeline.Simulate.RequestValues.CallAsFunctionQuery2,
                _ request: ElasticElasticsearchContracts4.Ingest.Pipeline.Simulate.RequestValues.CallAsFunctionQuery
            ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts4.Ingest.Pipeline.Simulate.Reply.CallAsFunctionQuery
            func get(
                id: String,
                _ query: ElasticElasticsearchContracts4.Ingest.Pipeline.Simulate.RequestValues.GetIdQuery,
                _ request: ElasticElasticsearchContracts4.Ingest.Pipeline.Simulate.RequestValues.GetId
            ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts4.Ingest.Pipeline.Simulate.Reply.GetId
            func callAsFunction(
                id: String,
                _ query: ElasticElasticsearchContracts4.Ingest.Pipeline.Simulate.RequestValues.CallAsFunctionIdQuery,
                _ request: ElasticElasticsearchContracts4.Ingest.Pipeline.Simulate.RequestValues.CallAsFunctionId
            ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts4.Ingest.Pipeline.Simulate.Reply.CallAsFunctionId
        }
    }
}

extension ElasticElasticsearchContracts4.Ingest.Pipeline.Simulate: HTTP.Interface {}

extension ElasticElasticsearchContracts4.Ingest.Pipeline.Simulate.GetQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "_ingest/pipeline/_simulate"
        HTTP.Query.form(ElasticElasticsearchContracts4.Ingest.Pipeline.Simulate.RequestValues.GetQuery2.self)
        HTTP.Body.json(ElasticElasticsearchContracts4.Ingest.Pipeline.Simulate.RequestValues.GetQuery.self)
    }
}

extension ElasticElasticsearchContracts4.Ingest.Pipeline.Simulate.Query: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "_ingest/pipeline/_simulate"
        HTTP.Query.form(ElasticElasticsearchContracts4.Ingest.Pipeline.Simulate.RequestValues.CallAsFunctionQuery2.self)
        HTTP.Body.json(ElasticElasticsearchContracts4.Ingest.Pipeline.Simulate.RequestValues.CallAsFunctionQuery.self)
    }
}

extension ElasticElasticsearchContracts4.Ingest.Pipeline.Simulate.GetId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "_ingest/pipeline"
        \.id
        "_simulate"
        HTTP.Query.form(ElasticElasticsearchContracts4.Ingest.Pipeline.Simulate.RequestValues.GetIdQuery.self)
        HTTP.Body.json(ElasticElasticsearchContracts4.Ingest.Pipeline.Simulate.RequestValues.GetId.self)
    }
}

extension ElasticElasticsearchContracts4.Ingest.Pipeline.Simulate.Id: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "_ingest/pipeline"
        \.id
        "_simulate"
        HTTP.Query.form(ElasticElasticsearchContracts4.Ingest.Pipeline.Simulate.RequestValues.CallAsFunctionIdQuery.self)
        HTTP.Body.json(ElasticElasticsearchContracts4.Ingest.Pipeline.Simulate.RequestValues.CallAsFunctionId.self)
    }
}

extension ElasticElasticsearchContracts4.Ingest.Pipeline.Simulate {
    public enum RequestValues {}
}

extension ElasticElasticsearchContracts4.Ingest.Pipeline.Simulate.RequestValues {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery2: Hashable, Sendable, Form.Coded {
        public var verbose: Bool?

        public init(verbose: Bool? = nil) {
            self.verbose = verbose
        }
    }
}

extension ElasticElasticsearchContracts4.Ingest.Pipeline.Simulate.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetQuery: Hashable, Sendable, JSON.Coded {
        public var docs: [Elastic.Elasticsearch.IngestDocument]
        public var pipeline: Elastic.Elasticsearch.IngestPipeline?

        public init(docs: [Elastic.Elasticsearch.IngestDocument], pipeline: Elastic.Elasticsearch.IngestPipeline? = nil) {
            self.docs = docs
            self.pipeline = pipeline
        }
    }
}

extension ElasticElasticsearchContracts4.Ingest.Pipeline.Simulate.RequestValues {
    @Form(keys: .snake, arrays: .repeated)
    public struct CallAsFunctionQuery2: Hashable, Sendable, Form.Coded {
        public var verbose: Bool?

        public init(verbose: Bool? = nil) {
            self.verbose = verbose
        }
    }
}

extension ElasticElasticsearchContracts4.Ingest.Pipeline.Simulate.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunctionQuery: Hashable, Sendable, JSON.Coded {
        public var docs: [Elastic.Elasticsearch.IngestDocument]
        public var pipeline: Elastic.Elasticsearch.IngestPipeline?

        public init(docs: [Elastic.Elasticsearch.IngestDocument], pipeline: Elastic.Elasticsearch.IngestPipeline? = nil) {
            self.docs = docs
            self.pipeline = pipeline
        }
    }
}

extension ElasticElasticsearchContracts4.Ingest.Pipeline.Simulate.RequestValues {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetIdQuery: Hashable, Sendable, Form.Coded {
        public var verbose: Bool?

        public init(verbose: Bool? = nil) {
            self.verbose = verbose
        }
    }
}

extension ElasticElasticsearchContracts4.Ingest.Pipeline.Simulate.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetId: Hashable, Sendable, JSON.Coded {
        public var docs: [Elastic.Elasticsearch.IngestDocument]
        public var pipeline: Elastic.Elasticsearch.IngestPipeline?

        public init(docs: [Elastic.Elasticsearch.IngestDocument], pipeline: Elastic.Elasticsearch.IngestPipeline? = nil) {
            self.docs = docs
            self.pipeline = pipeline
        }
    }
}

extension ElasticElasticsearchContracts4.Ingest.Pipeline.Simulate.RequestValues {
    @Form(keys: .snake, arrays: .repeated)
    public struct CallAsFunctionIdQuery: Hashable, Sendable, Form.Coded {
        public var verbose: Bool?

        public init(verbose: Bool? = nil) {
            self.verbose = verbose
        }
    }
}

extension ElasticElasticsearchContracts4.Ingest.Pipeline.Simulate.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunctionId: Hashable, Sendable, JSON.Coded {
        public var docs: [Elastic.Elasticsearch.IngestDocument]
        public var pipeline: Elastic.Elasticsearch.IngestPipeline?

        public init(docs: [Elastic.Elasticsearch.IngestDocument], pipeline: Elastic.Elasticsearch.IngestPipeline? = nil) {
            self.docs = docs
            self.pipeline = pipeline
        }
    }
}

extension ElasticElasticsearchContracts4.Ingest.Pipeline.Simulate {
    public enum Reply {}
}

extension ElasticElasticsearchContracts4.Ingest.Pipeline.Simulate.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetQuery: Hashable, Sendable, JSON.Coded {
        public var docs: [Elastic.Elasticsearch.IngestSimulateDocumentResult]

        public init(docs: [Elastic.Elasticsearch.IngestSimulateDocumentResult]) {
            self.docs = docs
        }
    }
}

extension ElasticElasticsearchContracts4.Ingest.Pipeline.Simulate.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunctionQuery: Hashable, Sendable, JSON.Coded {
        public var docs: [Elastic.Elasticsearch.IngestSimulateDocumentResult]

        public init(docs: [Elastic.Elasticsearch.IngestSimulateDocumentResult]) {
            self.docs = docs
        }
    }
}

extension ElasticElasticsearchContracts4.Ingest.Pipeline.Simulate.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetId: Hashable, Sendable, JSON.Coded {
        public var docs: [Elastic.Elasticsearch.IngestSimulateDocumentResult]

        public init(docs: [Elastic.Elasticsearch.IngestSimulateDocumentResult]) {
            self.docs = docs
        }
    }
}

extension ElasticElasticsearchContracts4.Ingest.Pipeline.Simulate.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunctionId: Hashable, Sendable, JSON.Coded {
        public var docs: [Elastic.Elasticsearch.IngestSimulateDocumentResult]

        public init(docs: [Elastic.Elasticsearch.IngestSimulateDocumentResult]) {
            self.docs = docs
        }
    }
}
