public import Elastic_Elasticsearch_Types
public import Elastic_Elasticsearch_Types_2
public import Elastic_Elasticsearch_Types_4
public import Elastic_Elasticsearch_Types_6
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension ElasticElasticsearchContracts5.Ml.DataFrame.Analytics {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Explain: Explain.Interface, Sendable {
        public protocol Interface {
            func get(
                _ request: ElasticElasticsearchContracts5.Ml.DataFrame.Analytics.Explain.RequestValues.GetRequest
            ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts5.Ml.DataFrame.Analytics.Explain.Reply.GetRequest
            func callAsFunction(
                _ request: ElasticElasticsearchContracts5.Ml.DataFrame.Analytics.Explain.RequestValues.CallAsFunctionRequest
            ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts5.Ml.DataFrame.Analytics.Explain.Reply.CallAsFunctionRequest
            func get(
                id: String,
                _ request: ElasticElasticsearchContracts5.Ml.DataFrame.Analytics.Explain.RequestValues.GetId
            ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts5.Ml.DataFrame.Analytics.Explain.Reply.GetId
            func callAsFunction(
                id: String,
                _ request: ElasticElasticsearchContracts5.Ml.DataFrame.Analytics.Explain.RequestValues.CallAsFunctionId
            ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts5.Ml.DataFrame.Analytics.Explain.Reply.CallAsFunctionId
        }
    }
}

extension ElasticElasticsearchContracts5.Ml.DataFrame.Analytics.Explain: HTTP.Interface {}

extension ElasticElasticsearchContracts5.Ml.DataFrame.Analytics.Explain.GetRequest: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "_ml/data_frame/analytics/_explain"
        HTTP.Body.json(ElasticElasticsearchContracts5.Ml.DataFrame.Analytics.Explain.RequestValues.GetRequest.self)
    }
}

extension ElasticElasticsearchContracts5.Ml.DataFrame.Analytics.Explain.Request: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "_ml/data_frame/analytics/_explain"
        HTTP.Body.json(ElasticElasticsearchContracts5.Ml.DataFrame.Analytics.Explain.RequestValues.CallAsFunctionRequest.self)
    }
}

extension ElasticElasticsearchContracts5.Ml.DataFrame.Analytics.Explain.GetId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "_ml/data_frame/analytics"
        \.id
        "_explain"
        HTTP.Body.json(ElasticElasticsearchContracts5.Ml.DataFrame.Analytics.Explain.RequestValues.GetId.self)
    }
}

extension ElasticElasticsearchContracts5.Ml.DataFrame.Analytics.Explain.Id: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "_ml/data_frame/analytics"
        \.id
        "_explain"
        HTTP.Body.json(ElasticElasticsearchContracts5.Ml.DataFrame.Analytics.Explain.RequestValues.CallAsFunctionId.self)
    }
}

extension ElasticElasticsearchContracts5.Ml.DataFrame.Analytics.Explain {
    public enum RequestValues {}
}

extension ElasticElasticsearchContracts5.Ml.DataFrame.Analytics.Explain.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetRequest: Hashable, Sendable, JSON.Coded {
        public var source: Elastic.Elasticsearch.MlDataframeAnalyticsSource?
        public var dest: Elastic.Elasticsearch.MlDataframeAnalyticsDestination?
        public var analysis: Elastic.Elasticsearch.MlDataframeAnalysisContainer?
        public var description: String?
        public var modelMemoryLimit: String?
        public var maxNumThreads: Int64?
        public var analyzedFields: Elastic.Elasticsearch.MlDataframeAnalysisAnalyzedFields?
        public var allowLazyStart: Bool?

        @inline(never)
        public init(
            source: Elastic.Elasticsearch.MlDataframeAnalyticsSource? = nil,
            dest: Elastic.Elasticsearch.MlDataframeAnalyticsDestination? = nil,
            analysis: Elastic.Elasticsearch.MlDataframeAnalysisContainer? = nil,
            description: String? = nil,
            modelMemoryLimit: String? = nil,
            maxNumThreads: Int64? = nil,
            analyzedFields: Elastic.Elasticsearch.MlDataframeAnalysisAnalyzedFields? = nil,
            allowLazyStart: Bool? = nil
        ) {
            self.source = source
            self.dest = dest
            self.analysis = analysis
            self.description = description
            self.modelMemoryLimit = modelMemoryLimit
            self.maxNumThreads = maxNumThreads
            self.analyzedFields = analyzedFields
            self.allowLazyStart = allowLazyStart
        }
    }
}

extension ElasticElasticsearchContracts5.Ml.DataFrame.Analytics.Explain.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunctionRequest: Hashable, Sendable, JSON.Coded {
        public var source: Elastic.Elasticsearch.MlDataframeAnalyticsSource?
        public var dest: Elastic.Elasticsearch.MlDataframeAnalyticsDestination?
        public var analysis: Elastic.Elasticsearch.MlDataframeAnalysisContainer?
        public var description: String?
        public var modelMemoryLimit: String?
        public var maxNumThreads: Int64?
        public var analyzedFields: Elastic.Elasticsearch.MlDataframeAnalysisAnalyzedFields?
        public var allowLazyStart: Bool?

        @inline(never)
        public init(
            source: Elastic.Elasticsearch.MlDataframeAnalyticsSource? = nil,
            dest: Elastic.Elasticsearch.MlDataframeAnalyticsDestination? = nil,
            analysis: Elastic.Elasticsearch.MlDataframeAnalysisContainer? = nil,
            description: String? = nil,
            modelMemoryLimit: String? = nil,
            maxNumThreads: Int64? = nil,
            analyzedFields: Elastic.Elasticsearch.MlDataframeAnalysisAnalyzedFields? = nil,
            allowLazyStart: Bool? = nil
        ) {
            self.source = source
            self.dest = dest
            self.analysis = analysis
            self.description = description
            self.modelMemoryLimit = modelMemoryLimit
            self.maxNumThreads = maxNumThreads
            self.analyzedFields = analyzedFields
            self.allowLazyStart = allowLazyStart
        }
    }
}

extension ElasticElasticsearchContracts5.Ml.DataFrame.Analytics.Explain.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetId: Hashable, Sendable, JSON.Coded {
        public var source: Elastic.Elasticsearch.MlDataframeAnalyticsSource?
        public var dest: Elastic.Elasticsearch.MlDataframeAnalyticsDestination?
        public var analysis: Elastic.Elasticsearch.MlDataframeAnalysisContainer?
        public var description: String?
        public var modelMemoryLimit: String?
        public var maxNumThreads: Int64?
        public var analyzedFields: Elastic.Elasticsearch.MlDataframeAnalysisAnalyzedFields?
        public var allowLazyStart: Bool?

        @inline(never)
        public init(
            source: Elastic.Elasticsearch.MlDataframeAnalyticsSource? = nil,
            dest: Elastic.Elasticsearch.MlDataframeAnalyticsDestination? = nil,
            analysis: Elastic.Elasticsearch.MlDataframeAnalysisContainer? = nil,
            description: String? = nil,
            modelMemoryLimit: String? = nil,
            maxNumThreads: Int64? = nil,
            analyzedFields: Elastic.Elasticsearch.MlDataframeAnalysisAnalyzedFields? = nil,
            allowLazyStart: Bool? = nil
        ) {
            self.source = source
            self.dest = dest
            self.analysis = analysis
            self.description = description
            self.modelMemoryLimit = modelMemoryLimit
            self.maxNumThreads = maxNumThreads
            self.analyzedFields = analyzedFields
            self.allowLazyStart = allowLazyStart
        }
    }
}

extension ElasticElasticsearchContracts5.Ml.DataFrame.Analytics.Explain.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunctionId: Hashable, Sendable, JSON.Coded {
        public var source: Elastic.Elasticsearch.MlDataframeAnalyticsSource?
        public var dest: Elastic.Elasticsearch.MlDataframeAnalyticsDestination?
        public var analysis: Elastic.Elasticsearch.MlDataframeAnalysisContainer?
        public var description: String?
        public var modelMemoryLimit: String?
        public var maxNumThreads: Int64?
        public var analyzedFields: Elastic.Elasticsearch.MlDataframeAnalysisAnalyzedFields?
        public var allowLazyStart: Bool?

        @inline(never)
        public init(
            source: Elastic.Elasticsearch.MlDataframeAnalyticsSource? = nil,
            dest: Elastic.Elasticsearch.MlDataframeAnalyticsDestination? = nil,
            analysis: Elastic.Elasticsearch.MlDataframeAnalysisContainer? = nil,
            description: String? = nil,
            modelMemoryLimit: String? = nil,
            maxNumThreads: Int64? = nil,
            analyzedFields: Elastic.Elasticsearch.MlDataframeAnalysisAnalyzedFields? = nil,
            allowLazyStart: Bool? = nil
        ) {
            self.source = source
            self.dest = dest
            self.analysis = analysis
            self.description = description
            self.modelMemoryLimit = modelMemoryLimit
            self.maxNumThreads = maxNumThreads
            self.analyzedFields = analyzedFields
            self.allowLazyStart = allowLazyStart
        }
    }
}

extension ElasticElasticsearchContracts5.Ml.DataFrame.Analytics.Explain {
    public enum Reply {}
}

extension ElasticElasticsearchContracts5.Ml.DataFrame.Analytics.Explain.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetRequest: Hashable, Sendable, JSON.Coded {
        public var fieldSelection: [Elastic.Elasticsearch.MlDataframeAnalyticsFieldSelection]
        public var memoryEstimation: Elastic.Elasticsearch.MlDataframeAnalyticsMemoryEstimation

        public init(fieldSelection: [Elastic.Elasticsearch.MlDataframeAnalyticsFieldSelection], memoryEstimation: Elastic.Elasticsearch.MlDataframeAnalyticsMemoryEstimation) {
            self.fieldSelection = fieldSelection
            self.memoryEstimation = memoryEstimation
        }
    }
}

extension ElasticElasticsearchContracts5.Ml.DataFrame.Analytics.Explain.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunctionRequest: Hashable, Sendable, JSON.Coded {
        public var fieldSelection: [Elastic.Elasticsearch.MlDataframeAnalyticsFieldSelection]
        public var memoryEstimation: Elastic.Elasticsearch.MlDataframeAnalyticsMemoryEstimation

        public init(fieldSelection: [Elastic.Elasticsearch.MlDataframeAnalyticsFieldSelection], memoryEstimation: Elastic.Elasticsearch.MlDataframeAnalyticsMemoryEstimation) {
            self.fieldSelection = fieldSelection
            self.memoryEstimation = memoryEstimation
        }
    }
}

extension ElasticElasticsearchContracts5.Ml.DataFrame.Analytics.Explain.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetId: Hashable, Sendable, JSON.Coded {
        public var fieldSelection: [Elastic.Elasticsearch.MlDataframeAnalyticsFieldSelection]
        public var memoryEstimation: Elastic.Elasticsearch.MlDataframeAnalyticsMemoryEstimation

        public init(fieldSelection: [Elastic.Elasticsearch.MlDataframeAnalyticsFieldSelection], memoryEstimation: Elastic.Elasticsearch.MlDataframeAnalyticsMemoryEstimation) {
            self.fieldSelection = fieldSelection
            self.memoryEstimation = memoryEstimation
        }
    }
}

extension ElasticElasticsearchContracts5.Ml.DataFrame.Analytics.Explain.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunctionId: Hashable, Sendable, JSON.Coded {
        public var fieldSelection: [Elastic.Elasticsearch.MlDataframeAnalyticsFieldSelection]
        public var memoryEstimation: Elastic.Elasticsearch.MlDataframeAnalyticsMemoryEstimation

        public init(fieldSelection: [Elastic.Elasticsearch.MlDataframeAnalyticsFieldSelection], memoryEstimation: Elastic.Elasticsearch.MlDataframeAnalyticsMemoryEstimation) {
            self.fieldSelection = fieldSelection
            self.memoryEstimation = memoryEstimation
        }
    }
}
