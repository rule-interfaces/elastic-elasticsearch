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

extension ElasticElasticsearchContracts5.Ml {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct AnomalyDetectors: AnomalyDetectors.Interface, Sendable {
        public protocol Interface {
            var forecast: ElasticElasticsearchContracts5.Ml.AnomalyDetectors.Forecast { get }
            var modelSnapshots: ElasticElasticsearchContracts5.Ml.AnomalyDetectors.ModelSnapshots { get }
            var estimateModelMemory: ElasticElasticsearchContracts5.Ml.AnomalyDetectors.EstimateModelMemory { get }
            var results: ElasticElasticsearchContracts5.Ml.AnomalyDetectors.Results { get }
            var stats: ElasticElasticsearchContracts5.Ml.AnomalyDetectors.Stats { get }
            func close(
                jobId: String,
                _ query: ElasticElasticsearchContracts5.Ml.AnomalyDetectors.Request.CloseQuery,
                _ request: ElasticElasticsearchContracts5.Ml.AnomalyDetectors.Request.Close
            ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts5.Ml.AnomalyDetectors.Reply.Close
            func get(
                jobId: String,
                _ query: ElasticElasticsearchContracts5.Ml.AnomalyDetectors.Request.GetJobIdQuery
            ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts5.Ml.AnomalyDetectors.Reply.GetJobId
            func replace(
                jobId: String,
                _ query: ElasticElasticsearchContracts5.Ml.AnomalyDetectors.Request.ReplaceQuery,
                _ request: ElasticElasticsearchContracts5.Ml.AnomalyDetectors.Request.Replace
            ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts5.Ml.AnomalyDetectors.Reply.Replace
            func delete(
                jobId: String,
                _ query: ElasticElasticsearchContracts5.Ml.AnomalyDetectors.Request.DeleteQuery
            ) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.AcknowledgedResponseBase
            func flush(
                jobId: String,
                _ query: ElasticElasticsearchContracts5.Ml.AnomalyDetectors.Request.FlushQuery,
                _ request: ElasticElasticsearchContracts5.Ml.AnomalyDetectors.Request.Flush
            ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts5.Ml.AnomalyDetectors.Reply.Flush
            func get(
                _ query: ElasticElasticsearchContracts5.Ml.AnomalyDetectors.Request.GetQuery
            ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts5.Ml.AnomalyDetectors.Reply.GetQuery
            func open(
                jobId: String,
                _ query: ElasticElasticsearchContracts5.Ml.AnomalyDetectors.Request.OpenQuery,
                _ request: ElasticElasticsearchContracts5.Ml.AnomalyDetectors.Request.Open
            ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts5.Ml.AnomalyDetectors.Reply.Open
            func data(
                jobId: String,
                _ query: ElasticElasticsearchContracts5.Ml.AnomalyDetectors.Request.DataQuery,
                _ request: [JSON]
            ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts5.Ml.AnomalyDetectors.Reply.Data
            func reset(
                jobId: String,
                _ query: ElasticElasticsearchContracts5.Ml.AnomalyDetectors.Request.ResetQuery
            ) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.AcknowledgedResponseBase
            func update(
                jobId: String,
                _ request: ElasticElasticsearchContracts5.Ml.AnomalyDetectors.Request.Update
            ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts5.Ml.AnomalyDetectors.Reply.Update
        }
    }
}

extension ElasticElasticsearchContracts5.Ml.AnomalyDetectors: HTTP.Interface {}

extension ElasticElasticsearchContracts5.Ml.AnomalyDetectors.Close: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "_ml/anomaly_detectors"
        \.jobId
        "_close"
        HTTP.Query.form(ElasticElasticsearchContracts5.Ml.AnomalyDetectors.Request.CloseQuery.self)
        HTTP.Body.json(ElasticElasticsearchContracts5.Ml.AnomalyDetectors.Request.Close.self)
    }
}

extension ElasticElasticsearchContracts5.Ml.AnomalyDetectors.GetJobId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("_ml/anomaly_detectors/_stats")
        "_ml/anomaly_detectors"
        \.jobId
        HTTP.Query.form(ElasticElasticsearchContracts5.Ml.AnomalyDetectors.Request.GetJobIdQuery.self)
    }
}

extension ElasticElasticsearchContracts5.Ml.AnomalyDetectors.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "_ml/anomaly_detectors"
        \.jobId
        HTTP.Query.form(ElasticElasticsearchContracts5.Ml.AnomalyDetectors.Request.ReplaceQuery.self)
        HTTP.Body.json(ElasticElasticsearchContracts5.Ml.AnomalyDetectors.Request.Replace.self)
    }
}

extension ElasticElasticsearchContracts5.Ml.AnomalyDetectors.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "_ml/anomaly_detectors"
        \.jobId
        HTTP.Query.form(ElasticElasticsearchContracts5.Ml.AnomalyDetectors.Request.DeleteQuery.self)
    }
}

extension ElasticElasticsearchContracts5.Ml.AnomalyDetectors.Flush: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "_ml/anomaly_detectors"
        \.jobId
        "_flush"
        HTTP.Query.form(ElasticElasticsearchContracts5.Ml.AnomalyDetectors.Request.FlushQuery.self)
        HTTP.Body.json(ElasticElasticsearchContracts5.Ml.AnomalyDetectors.Request.Flush.self)
    }
}

extension ElasticElasticsearchContracts5.Ml.AnomalyDetectors.GetQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "_ml/anomaly_detectors"
        HTTP.Query.form(ElasticElasticsearchContracts5.Ml.AnomalyDetectors.Request.GetQuery.self)
    }
}

extension ElasticElasticsearchContracts5.Ml.AnomalyDetectors.Open: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "_ml/anomaly_detectors"
        \.jobId
        "_open"
        HTTP.Query.form(ElasticElasticsearchContracts5.Ml.AnomalyDetectors.Request.OpenQuery.self)
        HTTP.Body.json(ElasticElasticsearchContracts5.Ml.AnomalyDetectors.Request.Open.self)
    }
}

extension ElasticElasticsearchContracts5.Ml.AnomalyDetectors.Data: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "_ml/anomaly_detectors"
        \.jobId
        "_data"
        HTTP.Query.form(ElasticElasticsearchContracts5.Ml.AnomalyDetectors.Request.DataQuery.self)
        HTTP.Body.lines(JSON.self)
    }
}

extension ElasticElasticsearchContracts5.Ml.AnomalyDetectors.Reset: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "_ml/anomaly_detectors"
        \.jobId
        "_reset"
        HTTP.Query.form(ElasticElasticsearchContracts5.Ml.AnomalyDetectors.Request.ResetQuery.self)
    }
}

extension ElasticElasticsearchContracts5.Ml.AnomalyDetectors.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "_ml/anomaly_detectors"
        \.jobId
        "_update"
        HTTP.Body.json(ElasticElasticsearchContracts5.Ml.AnomalyDetectors.Request.Update.self)
    }
}

extension ElasticElasticsearchContracts5.Ml.AnomalyDetectors {
    public enum Request {}
}

extension ElasticElasticsearchContracts5.Ml.AnomalyDetectors.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CloseQuery: Hashable, Sendable, Form.Coded {
        public var allowNoMatch: Bool?
        public var force: Bool?
        public var timeout: String?

        public init(allowNoMatch: Bool? = nil, force: Bool? = nil, timeout: String? = nil) {
            self.allowNoMatch = allowNoMatch
            self.force = force
            self.timeout = timeout
        }
    }
}

extension ElasticElasticsearchContracts5.Ml.AnomalyDetectors.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Close: Hashable, Sendable, JSON.Coded {
        public var allowNoMatch: Bool?
        public var force: Bool?
        public var timeout: Elastic.Elasticsearch.Duration?

        public init(allowNoMatch: Bool? = nil, force: Bool? = nil, timeout: Elastic.Elasticsearch.Duration? = nil) {
            self.allowNoMatch = allowNoMatch
            self.force = force
            self.timeout = timeout
        }
    }
}

extension ElasticElasticsearchContracts5.Ml.AnomalyDetectors.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetJobIdQuery: Hashable, Sendable, Form.Coded {
        public var allowNoMatch: Bool?
        public var excludeGenerated: Bool?

        public init(allowNoMatch: Bool? = nil, excludeGenerated: Bool? = nil) {
            self.allowNoMatch = allowNoMatch
            self.excludeGenerated = excludeGenerated
        }
    }
}

extension ElasticElasticsearchContracts5.Ml.AnomalyDetectors.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ReplaceQuery: Hashable, Sendable, Form.Coded {
        public var allowNoIndices: Bool?
        public var expandWildcards: Elastic.Elasticsearch.ExpandWildcardsForm?
        public var ignoreThrottled: Bool?
        public var ignoreUnavailable: Bool?

        public init(allowNoIndices: Bool? = nil, expandWildcards: Elastic.Elasticsearch.ExpandWildcardsForm? = nil, ignoreThrottled: Bool? = nil, ignoreUnavailable: Bool? = nil) {
            self.allowNoIndices = allowNoIndices
            self.expandWildcards = expandWildcards
            self.ignoreThrottled = ignoreThrottled
            self.ignoreUnavailable = ignoreUnavailable
        }
    }
}

extension ElasticElasticsearchContracts5.Ml.AnomalyDetectors.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var analysisConfig: Elastic.Elasticsearch.MlAnalysisConfig
        public var dataDescription: Elastic.Elasticsearch.MlDataDescription
        public var allowLazyOpen: Bool?
        public var analysisLimits: Elastic.Elasticsearch.MlAnalysisLimits?
        public var backgroundPersistInterval: Elastic.Elasticsearch.Duration?
        public var customSettings: JSON?
        public var dailyModelSnapshotRetentionAfterDays: Int64?
        public var datafeedConfig: Elastic.Elasticsearch.MlDatafeedConfig?
        public var description: String?
        public var jobId: String?
        public var groups: [String]?
        public var modelPlotConfig: Elastic.Elasticsearch.MlModelPlotConfig?
        public var modelSnapshotRetentionDays: Int64?
        public var renormalizationWindowDays: Int64?
        public var resultsIndexName: String?
        public var resultsRetentionDays: Int64?

        @inline(never)
        public init(
            analysisConfig: Elastic.Elasticsearch.MlAnalysisConfig,
            dataDescription: Elastic.Elasticsearch.MlDataDescription,
            allowLazyOpen: Bool? = nil,
            analysisLimits: Elastic.Elasticsearch.MlAnalysisLimits? = nil,
            backgroundPersistInterval: Elastic.Elasticsearch.Duration? = nil,
            customSettings: JSON? = nil,
            dailyModelSnapshotRetentionAfterDays: Int64? = nil,
            datafeedConfig: Elastic.Elasticsearch.MlDatafeedConfig? = nil,
            description: String? = nil,
            jobId: String? = nil,
            groups: [String]? = nil,
            modelPlotConfig: Elastic.Elasticsearch.MlModelPlotConfig? = nil,
            modelSnapshotRetentionDays: Int64? = nil,
            renormalizationWindowDays: Int64? = nil,
            resultsIndexName: String? = nil,
            resultsRetentionDays: Int64? = nil
        ) {
            self.analysisConfig = analysisConfig
            self.dataDescription = dataDescription
            self.allowLazyOpen = allowLazyOpen
            self.analysisLimits = analysisLimits
            self.backgroundPersistInterval = backgroundPersistInterval
            self.customSettings = customSettings
            self.dailyModelSnapshotRetentionAfterDays = dailyModelSnapshotRetentionAfterDays
            self.datafeedConfig = datafeedConfig
            self.description = description
            self.jobId = jobId
            self.groups = groups
            self.modelPlotConfig = modelPlotConfig
            self.modelSnapshotRetentionDays = modelSnapshotRetentionDays
            self.renormalizationWindowDays = renormalizationWindowDays
            self.resultsIndexName = resultsIndexName
            self.resultsRetentionDays = resultsRetentionDays
        }
    }
}

extension ElasticElasticsearchContracts5.Ml.AnomalyDetectors.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DeleteQuery: Hashable, Sendable, Form.Coded {
        public var force: Bool?
        public var deleteUserAnnotations: Bool?
        public var waitForCompletion: Bool?

        public init(force: Bool? = nil, deleteUserAnnotations: Bool? = nil, waitForCompletion: Bool? = nil) {
            self.force = force
            self.deleteUserAnnotations = deleteUserAnnotations
            self.waitForCompletion = waitForCompletion
        }
    }
}

extension ElasticElasticsearchContracts5.Ml.AnomalyDetectors.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct FlushQuery: Hashable, Sendable, Form.Coded {
        public var advanceTime: Elastic.Elasticsearch.DateTimeForm?
        public var calcInterim: Bool?
        public var end: Elastic.Elasticsearch.DateTimeForm?
        public var skipTime: Elastic.Elasticsearch.DateTimeForm?
        public var start: Elastic.Elasticsearch.DateTimeForm?

        public init(
            advanceTime: Elastic.Elasticsearch.DateTimeForm? = nil,
            calcInterim: Bool? = nil,
            end: Elastic.Elasticsearch.DateTimeForm? = nil,
            skipTime: Elastic.Elasticsearch.DateTimeForm? = nil,
            start: Elastic.Elasticsearch.DateTimeForm? = nil
        ) {
            self.advanceTime = advanceTime
            self.calcInterim = calcInterim
            self.end = end
            self.skipTime = skipTime
            self.start = start
        }
    }
}

extension ElasticElasticsearchContracts5.Ml.AnomalyDetectors.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Flush: Hashable, Sendable, JSON.Coded {
        public var advanceTime: Elastic.Elasticsearch.DateTime?
        public var calcInterim: Bool?
        public var end: Elastic.Elasticsearch.DateTime?
        public var skipTime: Elastic.Elasticsearch.DateTime?
        public var start: Elastic.Elasticsearch.DateTime?

        public init(
            advanceTime: Elastic.Elasticsearch.DateTime? = nil,
            calcInterim: Bool? = nil,
            end: Elastic.Elasticsearch.DateTime? = nil,
            skipTime: Elastic.Elasticsearch.DateTime? = nil,
            start: Elastic.Elasticsearch.DateTime? = nil
        ) {
            self.advanceTime = advanceTime
            self.calcInterim = calcInterim
            self.end = end
            self.skipTime = skipTime
            self.start = start
        }
    }
}

extension ElasticElasticsearchContracts5.Ml.AnomalyDetectors.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var allowNoMatch: Bool?
        public var excludeGenerated: Bool?

        public init(allowNoMatch: Bool? = nil, excludeGenerated: Bool? = nil) {
            self.allowNoMatch = allowNoMatch
            self.excludeGenerated = excludeGenerated
        }
    }
}

extension ElasticElasticsearchContracts5.Ml.AnomalyDetectors.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct OpenQuery: Hashable, Sendable, Form.Coded {
        public var timeout: String?

        public init(timeout: String? = nil) {
            self.timeout = timeout
        }
    }
}

extension ElasticElasticsearchContracts5.Ml.AnomalyDetectors.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Open: Hashable, Sendable, JSON.Coded {
        public var timeout: Elastic.Elasticsearch.Duration?

        public init(timeout: Elastic.Elasticsearch.Duration? = nil) {
            self.timeout = timeout
        }
    }
}

extension ElasticElasticsearchContracts5.Ml.AnomalyDetectors.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DataQuery: Hashable, Sendable, Form.Coded {
        public var resetEnd: Elastic.Elasticsearch.DateTimeForm?
        public var resetStart: Elastic.Elasticsearch.DateTimeForm?

        public init(resetEnd: Elastic.Elasticsearch.DateTimeForm? = nil, resetStart: Elastic.Elasticsearch.DateTimeForm? = nil) {
            self.resetEnd = resetEnd
            self.resetStart = resetStart
        }
    }
}

extension ElasticElasticsearchContracts5.Ml.AnomalyDetectors.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ResetQuery: Hashable, Sendable, Form.Coded {
        public var waitForCompletion: Bool?
        public var deleteUserAnnotations: Bool?

        public init(waitForCompletion: Bool? = nil, deleteUserAnnotations: Bool? = nil) {
            self.waitForCompletion = waitForCompletion
            self.deleteUserAnnotations = deleteUserAnnotations
        }
    }
}

extension ElasticElasticsearchContracts5.Ml.AnomalyDetectors.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var allowLazyOpen: Bool?
        public var analysisLimits: Elastic.Elasticsearch.MlAnalysisMemoryLimit?
        public var backgroundPersistInterval: Elastic.Elasticsearch.Duration?
        public var customSettings: [String: JSON]?
        public var categorizationFilters: [String]?
        public var description: String?
        public var modelPlotConfig: Elastic.Elasticsearch.MlModelPlotConfig?
        public var modelPruneWindow: Elastic.Elasticsearch.Duration?
        public var dailyModelSnapshotRetentionAfterDays: Int64?
        public var modelSnapshotRetentionDays: Int64?
        public var renormalizationWindowDays: Int64?
        public var resultsRetentionDays: Int64?
        public var groups: [String]?
        public var detectors: ElasticElasticsearchContracts5.Ml.AnomalyDetectors.Request.Update.Detectors?
        public var perPartitionCategorization: Elastic.Elasticsearch.MlPerPartitionCategorization?

        public init(
            allowLazyOpen: Bool? = nil,
            analysisLimits: Elastic.Elasticsearch.MlAnalysisMemoryLimit? = nil,
            backgroundPersistInterval: Elastic.Elasticsearch.Duration? = nil,
            customSettings: [String: JSON]? = nil,
            categorizationFilters: [String]? = nil,
            description: String? = nil,
            modelPlotConfig: Elastic.Elasticsearch.MlModelPlotConfig? = nil,
            modelPruneWindow: Elastic.Elasticsearch.Duration? = nil,
            dailyModelSnapshotRetentionAfterDays: Int64? = nil,
            modelSnapshotRetentionDays: Int64? = nil,
            renormalizationWindowDays: Int64? = nil,
            resultsRetentionDays: Int64? = nil,
            groups: [String]? = nil,
            detectors: ElasticElasticsearchContracts5.Ml.AnomalyDetectors.Request.Update.Detectors? = nil,
            perPartitionCategorization: Elastic.Elasticsearch.MlPerPartitionCategorization? = nil
        ) {
            self.allowLazyOpen = allowLazyOpen
            self.analysisLimits = analysisLimits
            self.backgroundPersistInterval = backgroundPersistInterval
            self.customSettings = customSettings
            self.categorizationFilters = categorizationFilters
            self.description = description
            self.modelPlotConfig = modelPlotConfig
            self.modelPruneWindow = modelPruneWindow
            self.dailyModelSnapshotRetentionAfterDays = dailyModelSnapshotRetentionAfterDays
            self.modelSnapshotRetentionDays = modelSnapshotRetentionDays
            self.renormalizationWindowDays = renormalizationWindowDays
            self.resultsRetentionDays = resultsRetentionDays
            self.groups = groups
            self.detectors = detectors
            self.perPartitionCategorization = perPartitionCategorization
        }
    }
}

extension ElasticElasticsearchContracts5.Ml.AnomalyDetectors {
    public enum Reply {}
}

extension ElasticElasticsearchContracts5.Ml.AnomalyDetectors.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Close: Hashable, Sendable, JSON.Coded {
        public var closed: Bool

        public init(closed: Bool) {
            self.closed = closed
        }
    }
}

extension ElasticElasticsearchContracts5.Ml.AnomalyDetectors.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetJobId: Hashable, Sendable, JSON.Coded {
        public var count: Int64
        public var jobs: [Elastic.Elasticsearch.MlJob]

        public init(count: Int64, jobs: [Elastic.Elasticsearch.MlJob]) {
            self.count = count
            self.jobs = jobs
        }
    }
}

extension ElasticElasticsearchContracts5.Ml.AnomalyDetectors.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var allowLazyOpen: Bool
        public var analysisConfig: Elastic.Elasticsearch.MlAnalysisConfigRead
        public var analysisLimits: Elastic.Elasticsearch.MlAnalysisLimits
        public var createTime: Elastic.Elasticsearch.DateTime
        public var dailyModelSnapshotRetentionAfterDays: Int64
        public var dataDescription: Elastic.Elasticsearch.MlDataDescription
        public var jobId: String
        public var jobType: String
        public var jobVersion: String
        public var modelSnapshotRetentionDays: Int64
        public var resultsIndexName: String
        public var backgroundPersistInterval: Elastic.Elasticsearch.Duration?
        public var customSettings: JSON?
        public var datafeedConfig: Elastic.Elasticsearch.MlDatafeed?
        public var description: String?
        public var groups: [String]?
        public var modelPlotConfig: Elastic.Elasticsearch.MlModelPlotConfig?
        public var modelSnapshotId: String?
        public var renormalizationWindowDays: Int64?
        public var resultsRetentionDays: Int64?

        @inline(never)
        public init(
            allowLazyOpen: Bool,
            analysisConfig: Elastic.Elasticsearch.MlAnalysisConfigRead,
            analysisLimits: Elastic.Elasticsearch.MlAnalysisLimits,
            createTime: Elastic.Elasticsearch.DateTime,
            dailyModelSnapshotRetentionAfterDays: Int64,
            dataDescription: Elastic.Elasticsearch.MlDataDescription,
            jobId: String,
            jobType: String,
            jobVersion: String,
            modelSnapshotRetentionDays: Int64,
            resultsIndexName: String,
            backgroundPersistInterval: Elastic.Elasticsearch.Duration? = nil,
            customSettings: JSON? = nil,
            datafeedConfig: Elastic.Elasticsearch.MlDatafeed? = nil,
            description: String? = nil,
            groups: [String]? = nil,
            modelPlotConfig: Elastic.Elasticsearch.MlModelPlotConfig? = nil,
            modelSnapshotId: String? = nil,
            renormalizationWindowDays: Int64? = nil,
            resultsRetentionDays: Int64? = nil
        ) {
            self.allowLazyOpen = allowLazyOpen
            self.analysisConfig = analysisConfig
            self.analysisLimits = analysisLimits
            self.createTime = createTime
            self.dailyModelSnapshotRetentionAfterDays = dailyModelSnapshotRetentionAfterDays
            self.dataDescription = dataDescription
            self.jobId = jobId
            self.jobType = jobType
            self.jobVersion = jobVersion
            self.modelSnapshotRetentionDays = modelSnapshotRetentionDays
            self.resultsIndexName = resultsIndexName
            self.backgroundPersistInterval = backgroundPersistInterval
            self.customSettings = customSettings
            self.datafeedConfig = datafeedConfig
            self.description = description
            self.groups = groups
            self.modelPlotConfig = modelPlotConfig
            self.modelSnapshotId = modelSnapshotId
            self.renormalizationWindowDays = renormalizationWindowDays
            self.resultsRetentionDays = resultsRetentionDays
        }
    }
}

extension ElasticElasticsearchContracts5.Ml.AnomalyDetectors.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Flush: Hashable, Sendable, JSON.Coded {
        public var flushed: Bool
        public var lastFinalizedBucketEnd: Int64?

        public init(flushed: Bool, lastFinalizedBucketEnd: Int64? = nil) {
            self.flushed = flushed
            self.lastFinalizedBucketEnd = lastFinalizedBucketEnd
        }
    }
}

extension ElasticElasticsearchContracts5.Ml.AnomalyDetectors.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetQuery: Hashable, Sendable, JSON.Coded {
        public var count: Int64
        public var jobs: [Elastic.Elasticsearch.MlJob]

        public init(count: Int64, jobs: [Elastic.Elasticsearch.MlJob]) {
            self.count = count
            self.jobs = jobs
        }
    }
}

extension ElasticElasticsearchContracts5.Ml.AnomalyDetectors.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Open: Hashable, Sendable, JSON.Coded {
        public var opened: Bool
        public var node: String

        public init(opened: Bool, node: String) {
            self.opened = opened
            self.node = node
        }
    }
}

extension ElasticElasticsearchContracts5.Ml.AnomalyDetectors.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public var jobId: String
        public var processedRecordCount: Int64
        public var processedFieldCount: Int64
        public var inputBytes: Int64
        public var inputFieldCount: Int64
        public var invalidDateCount: Int64
        public var missingFieldCount: Int64
        public var outOfOrderTimestampCount: Int64
        public var emptyBucketCount: Int64
        public var sparseBucketCount: Int64
        public var bucketCount: Int64
        public var inputRecordCount: Int64
        public var earliestRecordTimestamp: Int64?
        public var latestRecordTimestamp: Int64?
        public var lastDataTime: Int64?
        public var latestEmptyBucketTimestamp: Int64?
        public var latestSparseBucketTimestamp: Int64?
        public var logTime: Int64?

        public init(
            jobId: String,
            processedRecordCount: Int64,
            processedFieldCount: Int64,
            inputBytes: Int64,
            inputFieldCount: Int64,
            invalidDateCount: Int64,
            missingFieldCount: Int64,
            outOfOrderTimestampCount: Int64,
            emptyBucketCount: Int64,
            sparseBucketCount: Int64,
            bucketCount: Int64,
            inputRecordCount: Int64,
            earliestRecordTimestamp: Int64? = nil,
            latestRecordTimestamp: Int64? = nil,
            lastDataTime: Int64? = nil,
            latestEmptyBucketTimestamp: Int64? = nil,
            latestSparseBucketTimestamp: Int64? = nil,
            logTime: Int64? = nil
        ) {
            self.jobId = jobId
            self.processedRecordCount = processedRecordCount
            self.processedFieldCount = processedFieldCount
            self.inputBytes = inputBytes
            self.inputFieldCount = inputFieldCount
            self.invalidDateCount = invalidDateCount
            self.missingFieldCount = missingFieldCount
            self.outOfOrderTimestampCount = outOfOrderTimestampCount
            self.emptyBucketCount = emptyBucketCount
            self.sparseBucketCount = sparseBucketCount
            self.bucketCount = bucketCount
            self.inputRecordCount = inputRecordCount
            self.earliestRecordTimestamp = earliestRecordTimestamp
            self.latestRecordTimestamp = latestRecordTimestamp
            self.lastDataTime = lastDataTime
            self.latestEmptyBucketTimestamp = latestEmptyBucketTimestamp
            self.latestSparseBucketTimestamp = latestSparseBucketTimestamp
            self.logTime = logTime
        }
    }
}

extension ElasticElasticsearchContracts5.Ml.AnomalyDetectors.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var allowLazyOpen: Bool
        public var analysisConfig: Elastic.Elasticsearch.MlAnalysisConfigRead
        public var analysisLimits: Elastic.Elasticsearch.MlAnalysisLimits
        public var createTime: Int64
        public var dailyModelSnapshotRetentionAfterDays: Int64
        public var dataDescription: Elastic.Elasticsearch.MlDataDescription
        public var jobId: String
        public var jobType: String
        public var jobVersion: String
        public var modelSnapshotRetentionDays: Int64
        public var resultsIndexName: String
        public var backgroundPersistInterval: Elastic.Elasticsearch.Duration?
        public var finishedTime: Int64?
        public var customSettings: [String: String]?
        public var datafeedConfig: Elastic.Elasticsearch.MlDatafeed?
        public var description: String?
        public var groups: [String]?
        public var modelPlotConfig: Elastic.Elasticsearch.MlModelPlotConfig?
        public var modelSnapshotId: String?
        public var renormalizationWindowDays: Int64?
        public var resultsRetentionDays: Int64?

        @inline(never)
        public init(
            allowLazyOpen: Bool,
            analysisConfig: Elastic.Elasticsearch.MlAnalysisConfigRead,
            analysisLimits: Elastic.Elasticsearch.MlAnalysisLimits,
            createTime: Int64,
            dailyModelSnapshotRetentionAfterDays: Int64,
            dataDescription: Elastic.Elasticsearch.MlDataDescription,
            jobId: String,
            jobType: String,
            jobVersion: String,
            modelSnapshotRetentionDays: Int64,
            resultsIndexName: String,
            backgroundPersistInterval: Elastic.Elasticsearch.Duration? = nil,
            finishedTime: Int64? = nil,
            customSettings: [String: String]? = nil,
            datafeedConfig: Elastic.Elasticsearch.MlDatafeed? = nil,
            description: String? = nil,
            groups: [String]? = nil,
            modelPlotConfig: Elastic.Elasticsearch.MlModelPlotConfig? = nil,
            modelSnapshotId: String? = nil,
            renormalizationWindowDays: Int64? = nil,
            resultsRetentionDays: Int64? = nil
        ) {
            self.allowLazyOpen = allowLazyOpen
            self.analysisConfig = analysisConfig
            self.analysisLimits = analysisLimits
            self.createTime = createTime
            self.dailyModelSnapshotRetentionAfterDays = dailyModelSnapshotRetentionAfterDays
            self.dataDescription = dataDescription
            self.jobId = jobId
            self.jobType = jobType
            self.jobVersion = jobVersion
            self.modelSnapshotRetentionDays = modelSnapshotRetentionDays
            self.resultsIndexName = resultsIndexName
            self.backgroundPersistInterval = backgroundPersistInterval
            self.finishedTime = finishedTime
            self.customSettings = customSettings
            self.datafeedConfig = datafeedConfig
            self.description = description
            self.groups = groups
            self.modelPlotConfig = modelPlotConfig
            self.modelSnapshotId = modelSnapshotId
            self.renormalizationWindowDays = renormalizationWindowDays
            self.resultsRetentionDays = resultsRetentionDays
        }
    }
}

extension ElasticElasticsearchContracts5.Ml.AnomalyDetectors.Request.Update.Detectors {
    public static var coder: Elastic.Elasticsearch.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Elastic.Elasticsearch.has(json, ["detector_index"]) { return .mlDetectorUpdate(try Elastic.Elasticsearch.MlDetectorUpdate.coder.parse(json: json)) }
                if json.isArray { return .list(try JSON.Array(Elastic.Elasticsearch.MlDetectorUpdate.coder).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .mlDetectorUpdate(let value): try Elastic.Elasticsearch.MlDetectorUpdate.coder.json(value)
                case .list(let value): try JSON.Array(Elastic.Elasticsearch.MlDetectorUpdate.coder).json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension ElasticElasticsearchContracts5.Ml.AnomalyDetectors.Request.Update {
    public enum Detectors: Hashable, Sendable, JSON.Coded {
        indirect case mlDetectorUpdate(Elastic.Elasticsearch.MlDetectorUpdate)
        indirect case list([Elastic.Elasticsearch.MlDetectorUpdate])
        case other(JSON)
    }
}
