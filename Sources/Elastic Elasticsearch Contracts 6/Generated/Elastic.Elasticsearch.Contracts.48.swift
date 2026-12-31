public import Elastic_Elasticsearch_Types
public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_2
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

extension ElasticElasticsearchContracts6 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Snapshot: Snapshot.Interface, Sendable {
        public protocol Interface {
            var clone: ElasticElasticsearchContracts6.Snapshot.Clone { get }
            var status: ElasticElasticsearchContracts6.Snapshot.Status { get }
            func mount(
                repository: String,
                snapshot: String,
                _ query: ElasticElasticsearchContracts6.Snapshot.Request.MountQuery,
                _ request: ElasticElasticsearchContracts6.Snapshot.Request.Mount
            ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts6.Snapshot.Reply.Mount
            func cleanup(
                repository: String,
                _ query: ElasticElasticsearchContracts6.Snapshot.Request.CleanupQuery
            ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts6.Snapshot.Reply.Cleanup
            func get(
                repository: String,
                snapshot: String,
                _ query: ElasticElasticsearchContracts6.Snapshot.Request.GetRepositorySnapshotQuery
            ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts6.Snapshot.Reply.GetRepositorySnapshot
            func post(
                repository: String,
                snapshot: String,
                _ query: ElasticElasticsearchContracts6.Snapshot.Request.PostRepositorySnapshotQuery,
                _ request: ElasticElasticsearchContracts6.Snapshot.Request.PostRepositorySnapshot
            ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts6.Snapshot.Reply.PostRepositorySnapshot
            func replace(
                repository: String,
                snapshot: String,
                _ query: ElasticElasticsearchContracts6.Snapshot.Request.ReplaceRepositorySnapshotQuery,
                _ request: ElasticElasticsearchContracts6.Snapshot.Request.ReplaceRepositorySnapshot
            ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts6.Snapshot.Reply.ReplaceRepositorySnapshot
            func delete(
                repository: String,
                snapshot: String,
                _ query: ElasticElasticsearchContracts6.Snapshot.Request.DeleteRepositorySnapshotQuery
            ) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.AcknowledgedResponseBase
            func get(
                repository: String,
                _ query: ElasticElasticsearchContracts6.Snapshot.Request.GetRepositoryQuery
            ) async throws(Elastic.Elasticsearch.Failure) -> [String: Elastic.Elasticsearch.SnapshotRepository]
            func post(
                repository: String,
                _ query: ElasticElasticsearchContracts6.Snapshot.Request.PostRepositoryQuery,
                _ request: Elastic.Elasticsearch.SnapshotRepository
            ) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.AcknowledgedResponseBase
            func replace(
                repository: String,
                _ query: ElasticElasticsearchContracts6.Snapshot.Request.ReplaceRepositoryQuery,
                _ request: Elastic.Elasticsearch.SnapshotRepository
            ) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.AcknowledgedResponseBase
            func delete(
                repository: String,
                _ query: ElasticElasticsearchContracts6.Snapshot.Request.DeleteRepositoryQuery
            ) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.AcknowledgedResponseBase
            func get(_ query: ElasticElasticsearchContracts6.Snapshot.Request.GetQuery) async throws(Elastic.Elasticsearch.Failure) -> [String: Elastic.Elasticsearch.SnapshotRepository]
            func analyze(
                repository: String,
                _ query: ElasticElasticsearchContracts6.Snapshot.Request.AnalyzeQuery
            ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts6.Snapshot.Reply.Analyze
            func verifyIntegrity(repository: String, _ query: ElasticElasticsearchContracts6.Snapshot.Request.VerifyIntegrityQuery) async throws(Elastic.Elasticsearch.Failure) -> JSON
            func restore(
                repository: String,
                snapshot: String,
                _ query: ElasticElasticsearchContracts6.Snapshot.Request.RestoreQuery,
                _ request: ElasticElasticsearchContracts6.Snapshot.Request.Restore
            ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts6.Snapshot.Reply.Restore
            func verify(
                repository: String,
                _ query: ElasticElasticsearchContracts6.Snapshot.Request.VerifyQuery
            ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts6.Snapshot.Reply.Verify
        }
    }
}

extension ElasticElasticsearchContracts6.Snapshot: HTTP.Interface {}

extension ElasticElasticsearchContracts6.Snapshot.Mount: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "_snapshot"
        \.repository
        \.snapshot
        "_mount"
        HTTP.Query.form(ElasticElasticsearchContracts6.Snapshot.Request.MountQuery.self)
        HTTP.Body.json(ElasticElasticsearchContracts6.Snapshot.Request.Mount.self)
    }
}

extension ElasticElasticsearchContracts6.Snapshot.Cleanup: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "_snapshot"
        \.repository
        "_cleanup"
        HTTP.Query.form(ElasticElasticsearchContracts6.Snapshot.Request.CleanupQuery.self)
    }
}

extension ElasticElasticsearchContracts6.Snapshot.GetRepositorySnapshot: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("_snapshot/{}/_status")
        "_snapshot"
        \.repository
        \.snapshot
        HTTP.Query.form(ElasticElasticsearchContracts6.Snapshot.Request.GetRepositorySnapshotQuery.self)
    }
}

extension ElasticElasticsearchContracts6.Snapshot.PostRepositorySnapshot: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Segments.Except("_snapshot/{}/_analyze", "_snapshot/{}/_cleanup", "_snapshot/{}/_verify", "_snapshot/{}/_verify_integrity")
        "_snapshot"
        \.repository
        \.snapshot
        HTTP.Query.form(ElasticElasticsearchContracts6.Snapshot.Request.PostRepositorySnapshotQuery.self)
        HTTP.Body.json(ElasticElasticsearchContracts6.Snapshot.Request.PostRepositorySnapshot.self)
    }
}

extension ElasticElasticsearchContracts6.Snapshot.ReplaceRepositorySnapshot: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "_snapshot"
        \.repository
        \.snapshot
        HTTP.Query.form(ElasticElasticsearchContracts6.Snapshot.Request.ReplaceRepositorySnapshotQuery.self)
        HTTP.Body.json(ElasticElasticsearchContracts6.Snapshot.Request.ReplaceRepositorySnapshot.self)
    }
}

extension ElasticElasticsearchContracts6.Snapshot.DeleteRepositorySnapshot: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "_snapshot"
        \.repository
        \.snapshot
        HTTP.Query.form(ElasticElasticsearchContracts6.Snapshot.Request.DeleteRepositorySnapshotQuery.self)
    }
}

extension ElasticElasticsearchContracts6.Snapshot.GetRepositoryQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("_snapshot/_status")
        "_snapshot"
        \.repository
        HTTP.Query.form(ElasticElasticsearchContracts6.Snapshot.Request.GetRepositoryQuery.self)
    }
}

extension ElasticElasticsearchContracts6.Snapshot.PostRepositoryQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "_snapshot"
        \.repository
        HTTP.Query.form(ElasticElasticsearchContracts6.Snapshot.Request.PostRepositoryQuery.self)
        HTTP.Body.json(Elastic.Elasticsearch.SnapshotRepository.self)
    }
}

extension ElasticElasticsearchContracts6.Snapshot.ReplaceRepositoryQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "_snapshot"
        \.repository
        HTTP.Query.form(ElasticElasticsearchContracts6.Snapshot.Request.ReplaceRepositoryQuery.self)
        HTTP.Body.json(Elastic.Elasticsearch.SnapshotRepository.self)
    }
}

extension ElasticElasticsearchContracts6.Snapshot.DeleteRepositoryQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "_snapshot"
        \.repository
        HTTP.Query.form(ElasticElasticsearchContracts6.Snapshot.Request.DeleteRepositoryQuery.self)
    }
}

extension ElasticElasticsearchContracts6.Snapshot.GetQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "_snapshot"
        HTTP.Query.form(ElasticElasticsearchContracts6.Snapshot.Request.GetQuery.self)
    }
}

extension ElasticElasticsearchContracts6.Snapshot.Analyze: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "_snapshot"
        \.repository
        "_analyze"
        HTTP.Query.form(ElasticElasticsearchContracts6.Snapshot.Request.AnalyzeQuery.self)
    }
}

extension ElasticElasticsearchContracts6.Snapshot.VerifyIntegrity: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "_snapshot"
        \.repository
        "_verify_integrity"
        HTTP.Query.form(ElasticElasticsearchContracts6.Snapshot.Request.VerifyIntegrityQuery.self)
    }
}

extension ElasticElasticsearchContracts6.Snapshot.Restore: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "_snapshot"
        \.repository
        \.snapshot
        "_restore"
        HTTP.Query.form(ElasticElasticsearchContracts6.Snapshot.Request.RestoreQuery.self)
        HTTP.Body.json(ElasticElasticsearchContracts6.Snapshot.Request.Restore.self)
    }
}

extension ElasticElasticsearchContracts6.Snapshot.Verify: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "_snapshot"
        \.repository
        "_verify"
        HTTP.Query.form(ElasticElasticsearchContracts6.Snapshot.Request.VerifyQuery.self)
    }
}

extension ElasticElasticsearchContracts6.Snapshot {
    public enum Request {}
}

extension ElasticElasticsearchContracts6.Snapshot.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct MountQuery: Hashable, Sendable, Form.Coded {
        public var masterTimeout: String?
        public var waitForCompletion: Bool?
        public var storage: ElasticElasticsearchContracts6.Snapshot.Request.MountQuery.Storage?

        public init(masterTimeout: String? = nil, waitForCompletion: Bool? = nil, storage: ElasticElasticsearchContracts6.Snapshot.Request.MountQuery.Storage? = nil) {
            self.masterTimeout = masterTimeout
            self.waitForCompletion = waitForCompletion
            self.storage = storage
        }
    }
}

extension ElasticElasticsearchContracts6.Snapshot.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Mount: Hashable, Sendable, JSON.Coded {
        public var index: String
        public var renamedIndex: String?
        public var indexSettings: [String: JSON]?
        public var ignoreIndexSettings: [String]?

        public init(index: String, renamedIndex: String? = nil, indexSettings: [String: JSON]? = nil, ignoreIndexSettings: [String]? = nil) {
            self.index = index
            self.renamedIndex = renamedIndex
            self.indexSettings = indexSettings
            self.ignoreIndexSettings = ignoreIndexSettings
        }
    }
}

extension ElasticElasticsearchContracts6.Snapshot.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CleanupQuery: Hashable, Sendable, Form.Coded {
        public var masterTimeout: String?
        public var timeout: String?

        public init(masterTimeout: String? = nil, timeout: String? = nil) {
            self.masterTimeout = masterTimeout
            self.timeout = timeout
        }
    }
}

extension ElasticElasticsearchContracts6.Snapshot.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetRepositorySnapshotQuery: Hashable, Sendable, Form.Coded {
        public var after: String?
        public var fromSortValue: String?
        public var ignoreUnavailable: Bool?
        public var indexDetails: Bool?
        public var indexNames: Bool?
        public var includeRepository: Bool?
        public var masterTimeout: String?
        public var order: ElasticElasticsearchContracts6.Snapshot.Request.GetRepositorySnapshotQuery.Order?
        public var offset: Int64?
        public var size: Int64?
        public var slmPolicyFilter: String?
        public var sort: ElasticElasticsearchContracts6.Snapshot.Request.GetRepositorySnapshotQuery.Sort?
        public var state: ElasticElasticsearchContracts6.Snapshot.Request.GetRepositorySnapshotQuery.State?
        public var verbose: Bool?

        public init(
            after: String? = nil,
            fromSortValue: String? = nil,
            ignoreUnavailable: Bool? = nil,
            indexDetails: Bool? = nil,
            indexNames: Bool? = nil,
            includeRepository: Bool? = nil,
            masterTimeout: String? = nil,
            order: ElasticElasticsearchContracts6.Snapshot.Request.GetRepositorySnapshotQuery.Order? = nil,
            offset: Int64? = nil,
            size: Int64? = nil,
            slmPolicyFilter: String? = nil,
            sort: ElasticElasticsearchContracts6.Snapshot.Request.GetRepositorySnapshotQuery.Sort? = nil,
            state: ElasticElasticsearchContracts6.Snapshot.Request.GetRepositorySnapshotQuery.State? = nil,
            verbose: Bool? = nil
        ) {
            self.after = after
            self.fromSortValue = fromSortValue
            self.ignoreUnavailable = ignoreUnavailable
            self.indexDetails = indexDetails
            self.indexNames = indexNames
            self.includeRepository = includeRepository
            self.masterTimeout = masterTimeout
            self.order = order
            self.offset = offset
            self.size = size
            self.slmPolicyFilter = slmPolicyFilter
            self.sort = sort
            self.state = state
            self.verbose = verbose
        }
    }
}

extension ElasticElasticsearchContracts6.Snapshot.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct PostRepositorySnapshotQuery: Hashable, Sendable, Form.Coded {
        public var masterTimeout: String?
        public var waitForCompletion: Bool?

        public init(masterTimeout: String? = nil, waitForCompletion: Bool? = nil) {
            self.masterTimeout = masterTimeout
            self.waitForCompletion = waitForCompletion
        }
    }
}

extension ElasticElasticsearchContracts6.Snapshot.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PostRepositorySnapshot: Hashable, Sendable, JSON.Coded {
        public var expandWildcards: Elastic.Elasticsearch.ExpandWildcards?
        public var featureStates: [String]?
        public var ignoreUnavailable: Bool?
        public var includeGlobalState: Bool?
        public var indices: Elastic.Elasticsearch.Indices?
        public var metadata: [String: JSON]?
        public var partial: Bool?

        public init(
            expandWildcards: Elastic.Elasticsearch.ExpandWildcards? = nil,
            featureStates: [String]? = nil,
            ignoreUnavailable: Bool? = nil,
            includeGlobalState: Bool? = nil,
            indices: Elastic.Elasticsearch.Indices? = nil,
            metadata: [String: JSON]? = nil,
            partial: Bool? = nil
        ) {
            self.expandWildcards = expandWildcards
            self.featureStates = featureStates
            self.ignoreUnavailable = ignoreUnavailable
            self.includeGlobalState = includeGlobalState
            self.indices = indices
            self.metadata = metadata
            self.partial = partial
        }
    }
}

extension ElasticElasticsearchContracts6.Snapshot.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ReplaceRepositorySnapshotQuery: Hashable, Sendable, Form.Coded {
        public var masterTimeout: String?
        public var waitForCompletion: Bool?

        public init(masterTimeout: String? = nil, waitForCompletion: Bool? = nil) {
            self.masterTimeout = masterTimeout
            self.waitForCompletion = waitForCompletion
        }
    }
}

extension ElasticElasticsearchContracts6.Snapshot.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ReplaceRepositorySnapshot: Hashable, Sendable, JSON.Coded {
        public var expandWildcards: Elastic.Elasticsearch.ExpandWildcards?
        public var featureStates: [String]?
        public var ignoreUnavailable: Bool?
        public var includeGlobalState: Bool?
        public var indices: Elastic.Elasticsearch.Indices?
        public var metadata: [String: JSON]?
        public var partial: Bool?

        public init(
            expandWildcards: Elastic.Elasticsearch.ExpandWildcards? = nil,
            featureStates: [String]? = nil,
            ignoreUnavailable: Bool? = nil,
            includeGlobalState: Bool? = nil,
            indices: Elastic.Elasticsearch.Indices? = nil,
            metadata: [String: JSON]? = nil,
            partial: Bool? = nil
        ) {
            self.expandWildcards = expandWildcards
            self.featureStates = featureStates
            self.ignoreUnavailable = ignoreUnavailable
            self.includeGlobalState = includeGlobalState
            self.indices = indices
            self.metadata = metadata
            self.partial = partial
        }
    }
}

extension ElasticElasticsearchContracts6.Snapshot.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DeleteRepositorySnapshotQuery: Hashable, Sendable, Form.Coded {
        public var masterTimeout: String?
        public var waitForCompletion: Bool?

        public init(masterTimeout: String? = nil, waitForCompletion: Bool? = nil) {
            self.masterTimeout = masterTimeout
            self.waitForCompletion = waitForCompletion
        }
    }
}

extension ElasticElasticsearchContracts6.Snapshot.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetRepositoryQuery: Hashable, Sendable, Form.Coded {
        public var local: Bool?
        public var masterTimeout: String?

        public init(local: Bool? = nil, masterTimeout: String? = nil) {
            self.local = local
            self.masterTimeout = masterTimeout
        }
    }
}

extension ElasticElasticsearchContracts6.Snapshot.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct PostRepositoryQuery: Hashable, Sendable, Form.Coded {
        public var masterTimeout: String?
        public var timeout: String?
        public var verify: Bool?

        public init(masterTimeout: String? = nil, timeout: String? = nil, verify: Bool? = nil) {
            self.masterTimeout = masterTimeout
            self.timeout = timeout
            self.verify = verify
        }
    }
}

extension ElasticElasticsearchContracts6.Snapshot.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ReplaceRepositoryQuery: Hashable, Sendable, Form.Coded {
        public var masterTimeout: String?
        public var timeout: String?
        public var verify: Bool?

        public init(masterTimeout: String? = nil, timeout: String? = nil, verify: Bool? = nil) {
            self.masterTimeout = masterTimeout
            self.timeout = timeout
            self.verify = verify
        }
    }
}

extension ElasticElasticsearchContracts6.Snapshot.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DeleteRepositoryQuery: Hashable, Sendable, Form.Coded {
        public var masterTimeout: String?
        public var timeout: String?

        public init(masterTimeout: String? = nil, timeout: String? = nil) {
            self.masterTimeout = masterTimeout
            self.timeout = timeout
        }
    }
}

extension ElasticElasticsearchContracts6.Snapshot.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var local: Bool?
        public var masterTimeout: String?

        public init(local: Bool? = nil, masterTimeout: String? = nil) {
            self.local = local
            self.masterTimeout = masterTimeout
        }
    }
}

extension ElasticElasticsearchContracts6.Snapshot.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct AnalyzeQuery: Hashable, Sendable, Form.Coded {
        public var blobCount: Int64?
        public var checkOverwriteProtection: Bool?
        public var concurrency: Int64?
        public var detailed: Bool?
        public var earlyReadNodeCount: Int64?
        public var maxBlobSize: Elastic.Elasticsearch.ByteSizeForm?
        public var maxTotalDataSize: Elastic.Elasticsearch.ByteSizeForm?
        public var rareActionProbability: Double?
        public var rarelyAbortWrites: Bool?
        public var readNodeCount: Int64?
        public var registerOperationCount: Int64?
        public var seed: Int64?
        public var timeout: String?

        public init(
            blobCount: Int64? = nil,
            checkOverwriteProtection: Bool? = nil,
            concurrency: Int64? = nil,
            detailed: Bool? = nil,
            earlyReadNodeCount: Int64? = nil,
            maxBlobSize: Elastic.Elasticsearch.ByteSizeForm? = nil,
            maxTotalDataSize: Elastic.Elasticsearch.ByteSizeForm? = nil,
            rareActionProbability: Double? = nil,
            rarelyAbortWrites: Bool? = nil,
            readNodeCount: Int64? = nil,
            registerOperationCount: Int64? = nil,
            seed: Int64? = nil,
            timeout: String? = nil
        ) {
            self.blobCount = blobCount
            self.checkOverwriteProtection = checkOverwriteProtection
            self.concurrency = concurrency
            self.detailed = detailed
            self.earlyReadNodeCount = earlyReadNodeCount
            self.maxBlobSize = maxBlobSize
            self.maxTotalDataSize = maxTotalDataSize
            self.rareActionProbability = rareActionProbability
            self.rarelyAbortWrites = rarelyAbortWrites
            self.readNodeCount = readNodeCount
            self.registerOperationCount = registerOperationCount
            self.seed = seed
            self.timeout = timeout
        }
    }
}

extension ElasticElasticsearchContracts6.Snapshot.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct VerifyIntegrityQuery: Hashable, Sendable, Form.Coded {
        public var blobThreadPoolConcurrency: Int64?
        public var indexSnapshotVerificationConcurrency: Int64?
        public var indexVerificationConcurrency: Int64?
        public var maxBytesPerSec: String?
        public var maxFailedShardSnapshots: Int64?
        public var metaThreadPoolConcurrency: Int64?
        public var snapshotVerificationConcurrency: Int64?
        public var verifyBlobContents: Bool?

        public init(
            blobThreadPoolConcurrency: Int64? = nil,
            indexSnapshotVerificationConcurrency: Int64? = nil,
            indexVerificationConcurrency: Int64? = nil,
            maxBytesPerSec: String? = nil,
            maxFailedShardSnapshots: Int64? = nil,
            metaThreadPoolConcurrency: Int64? = nil,
            snapshotVerificationConcurrency: Int64? = nil,
            verifyBlobContents: Bool? = nil
        ) {
            self.blobThreadPoolConcurrency = blobThreadPoolConcurrency
            self.indexSnapshotVerificationConcurrency = indexSnapshotVerificationConcurrency
            self.indexVerificationConcurrency = indexVerificationConcurrency
            self.maxBytesPerSec = maxBytesPerSec
            self.maxFailedShardSnapshots = maxFailedShardSnapshots
            self.metaThreadPoolConcurrency = metaThreadPoolConcurrency
            self.snapshotVerificationConcurrency = snapshotVerificationConcurrency
            self.verifyBlobContents = verifyBlobContents
        }
    }
}

extension ElasticElasticsearchContracts6.Snapshot.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct RestoreQuery: Hashable, Sendable, Form.Coded {
        public var masterTimeout: String?
        public var waitForCompletion: Bool?

        public init(masterTimeout: String? = nil, waitForCompletion: Bool? = nil) {
            self.masterTimeout = masterTimeout
            self.waitForCompletion = waitForCompletion
        }
    }
}

extension ElasticElasticsearchContracts6.Snapshot.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Restore: Hashable, Sendable, JSON.Coded {
        public var featureStates: [String]?
        public var ignoreIndexSettings: [String]?
        public var ignoreUnavailable: Bool?
        public var includeAliases: Bool?
        public var includeGlobalState: Bool?
        public var indexSettings: Elastic.Elasticsearch.IndicesIndexSettings?
        public var indices: Elastic.Elasticsearch.Indices?
        public var partial: Bool?
        public var renamePattern: String?
        public var renameReplacement: String?
        public var restoreOverExisting: Bool?

        @inline(never)
        public init(
            featureStates: [String]? = nil,
            ignoreIndexSettings: [String]? = nil,
            ignoreUnavailable: Bool? = nil,
            includeAliases: Bool? = nil,
            includeGlobalState: Bool? = nil,
            indexSettings: Elastic.Elasticsearch.IndicesIndexSettings? = nil,
            indices: Elastic.Elasticsearch.Indices? = nil,
            partial: Bool? = nil,
            renamePattern: String? = nil,
            renameReplacement: String? = nil,
            restoreOverExisting: Bool? = nil
        ) {
            self.featureStates = featureStates
            self.ignoreIndexSettings = ignoreIndexSettings
            self.ignoreUnavailable = ignoreUnavailable
            self.includeAliases = includeAliases
            self.includeGlobalState = includeGlobalState
            self.indexSettings = indexSettings
            self.indices = indices
            self.partial = partial
            self.renamePattern = renamePattern
            self.renameReplacement = renameReplacement
            self.restoreOverExisting = restoreOverExisting
        }
    }
}

extension ElasticElasticsearchContracts6.Snapshot.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct VerifyQuery: Hashable, Sendable, Form.Coded {
        public var masterTimeout: String?
        public var timeout: String?

        public init(masterTimeout: String? = nil, timeout: String? = nil) {
            self.masterTimeout = masterTimeout
            self.timeout = timeout
        }
    }
}

extension ElasticElasticsearchContracts6.Snapshot {
    public enum Reply {}
}

extension ElasticElasticsearchContracts6.Snapshot.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Mount: Hashable, Sendable, JSON.Coded {
        public var snapshot: Elastic.Elasticsearch.SearchableSnapshotsMountMountedSnapshot

        public init(snapshot: Elastic.Elasticsearch.SearchableSnapshotsMountMountedSnapshot) {
            self.snapshot = snapshot
        }
    }
}

extension ElasticElasticsearchContracts6.Snapshot.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Cleanup: Hashable, Sendable, JSON.Coded {
        public var results: Elastic.Elasticsearch.SnapshotCleanupRepositoryCleanupRepositoryResults

        public init(results: Elastic.Elasticsearch.SnapshotCleanupRepositoryCleanupRepositoryResults) {
            self.results = results
        }
    }
}

extension ElasticElasticsearchContracts6.Snapshot.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetRepositorySnapshot: Hashable, Sendable, JSON.Coded {
        public var remaining: Int64
        public var total: Int64
        public var next: String?
        public var responses: [Elastic.Elasticsearch.SnapshotGetSnapshotResponseItem]?
        public var snapshots: [Elastic.Elasticsearch.SnapshotSnapshotInfo]?

        public init(
            remaining: Int64,
            total: Int64,
            next: String? = nil,
            responses: [Elastic.Elasticsearch.SnapshotGetSnapshotResponseItem]? = nil,
            snapshots: [Elastic.Elasticsearch.SnapshotSnapshotInfo]? = nil
        ) {
            self.remaining = remaining
            self.total = total
            self.next = next
            self.responses = responses
            self.snapshots = snapshots
        }
    }
}

extension ElasticElasticsearchContracts6.Snapshot.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PostRepositorySnapshot: Hashable, Sendable, JSON.Coded {
        public var accepted: Bool?
        public var snapshot: Elastic.Elasticsearch.SnapshotSnapshotInfo?

        public init(accepted: Bool? = nil, snapshot: Elastic.Elasticsearch.SnapshotSnapshotInfo? = nil) {
            self.accepted = accepted
            self.snapshot = snapshot
        }
    }
}

extension ElasticElasticsearchContracts6.Snapshot.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ReplaceRepositorySnapshot: Hashable, Sendable, JSON.Coded {
        public var accepted: Bool?
        public var snapshot: Elastic.Elasticsearch.SnapshotSnapshotInfo?

        public init(accepted: Bool? = nil, snapshot: Elastic.Elasticsearch.SnapshotSnapshotInfo? = nil) {
            self.accepted = accepted
            self.snapshot = snapshot
        }
    }
}

extension ElasticElasticsearchContracts6.Snapshot.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Analyze: Hashable, Sendable, JSON.Coded {
        public var blobCount: Int64
        public var blobPath: String
        public var concurrency: Int64
        public var coordinatingNode: Elastic.Elasticsearch.SnapshotRepositoryAnalyzeSnapshotNodeInfo
        public var deleteElapsed: Elastic.Elasticsearch.Duration
        public var deleteElapsedNanos: Int64
        public var details: Elastic.Elasticsearch.SnapshotRepositoryAnalyzeDetailsInfo
        public var earlyReadNodeCount: Int64
        public var issuesDetected: [String]
        public var listingElapsed: Elastic.Elasticsearch.Duration
        public var listingElapsedNanos: Int64
        public var maxBlobSize: Elastic.Elasticsearch.ByteSize
        public var maxBlobSizeBytes: Int64
        public var maxTotalDataSize: Elastic.Elasticsearch.ByteSize
        public var maxTotalDataSizeBytes: Int64
        public var rareActionProbability: Double
        public var readNodeCount: Int64
        public var repository: String
        public var seed: Int64
        public var summary: Elastic.Elasticsearch.SnapshotRepositoryAnalyzeSummaryInfo

        @inline(never)
        public init(
            blobCount: Int64,
            blobPath: String,
            concurrency: Int64,
            coordinatingNode: Elastic.Elasticsearch.SnapshotRepositoryAnalyzeSnapshotNodeInfo,
            deleteElapsed: Elastic.Elasticsearch.Duration,
            deleteElapsedNanos: Int64,
            details: Elastic.Elasticsearch.SnapshotRepositoryAnalyzeDetailsInfo,
            earlyReadNodeCount: Int64,
            issuesDetected: [String],
            listingElapsed: Elastic.Elasticsearch.Duration,
            listingElapsedNanos: Int64,
            maxBlobSize: Elastic.Elasticsearch.ByteSize,
            maxBlobSizeBytes: Int64,
            maxTotalDataSize: Elastic.Elasticsearch.ByteSize,
            maxTotalDataSizeBytes: Int64,
            rareActionProbability: Double,
            readNodeCount: Int64,
            repository: String,
            seed: Int64,
            summary: Elastic.Elasticsearch.SnapshotRepositoryAnalyzeSummaryInfo
        ) {
            self.blobCount = blobCount
            self.blobPath = blobPath
            self.concurrency = concurrency
            self.coordinatingNode = coordinatingNode
            self.deleteElapsed = deleteElapsed
            self.deleteElapsedNanos = deleteElapsedNanos
            self.details = details
            self.earlyReadNodeCount = earlyReadNodeCount
            self.issuesDetected = issuesDetected
            self.listingElapsed = listingElapsed
            self.listingElapsedNanos = listingElapsedNanos
            self.maxBlobSize = maxBlobSize
            self.maxBlobSizeBytes = maxBlobSizeBytes
            self.maxTotalDataSize = maxTotalDataSize
            self.maxTotalDataSizeBytes = maxTotalDataSizeBytes
            self.rareActionProbability = rareActionProbability
            self.readNodeCount = readNodeCount
            self.repository = repository
            self.seed = seed
            self.summary = summary
        }
    }
}

extension ElasticElasticsearchContracts6.Snapshot.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Restore: Hashable, Sendable, JSON.Coded {
        public var accepted: Bool?
        public var snapshot: Elastic.Elasticsearch.SnapshotRestoreSnapshotRestore?

        public init(accepted: Bool? = nil, snapshot: Elastic.Elasticsearch.SnapshotRestoreSnapshotRestore? = nil) {
            self.accepted = accepted
            self.snapshot = snapshot
        }
    }
}

extension ElasticElasticsearchContracts6.Snapshot.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Verify: Hashable, Sendable, JSON.Coded {
        public var nodes: [String: Elastic.Elasticsearch.SnapshotVerifyRepositoryCompactNodeInfo]

        public init(nodes: [String: Elastic.Elasticsearch.SnapshotVerifyRepositoryCompactNodeInfo]) {
            self.nodes = nodes
        }
    }
}

extension ElasticElasticsearchContracts6.Snapshot.Request.MountQuery.Storage {
    public var description: String { rawValue }
}

extension ElasticElasticsearchContracts6.Snapshot.Request.MountQuery {
    public enum Storage: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case fullCopy = "full_copy"
        case sharedCache = "shared_cache"
    }
}

extension ElasticElasticsearchContracts6.Snapshot.Request.GetRepositorySnapshotQuery.Order {
    public var description: String { rawValue }
}

extension ElasticElasticsearchContracts6.Snapshot.Request.GetRepositorySnapshotQuery.Sort {
    public var description: String { rawValue }
}

extension ElasticElasticsearchContracts6.Snapshot.Request.GetRepositorySnapshotQuery.State.Choice {
    public var description: String { rawValue }
}

extension ElasticElasticsearchContracts6.Snapshot.Request.GetRepositorySnapshotQuery.State.List {
    public var description: String { rawValue }
}

extension ElasticElasticsearchContracts6.Snapshot.Request.GetRepositorySnapshotQuery.State {
    public static var fields: Elastic.Elasticsearch.Choices<Self> {
        .init(
            read: { (node: Form.Node) throws(Form.Error) in
                if let value = Elastic.Elasticsearch.read(ElasticElasticsearchContracts6.Snapshot.Request.GetRepositorySnapshotQuery.State.Choice.fields, node) { return .choice(value) }
                if let value = Elastic.Elasticsearch.read(Form.Repeated(ElasticElasticsearchContracts6.Snapshot.Request.GetRepositorySnapshotQuery.State.List.fields), node) { return .list(value) }
                throw .shape(path: [], expected: "one of 2 forms")
            },
            write: { (value: Self, node: inout Form.Node) throws(Form.Error) in
                switch value {
                case .choice(let value): try ElasticElasticsearchContracts6.Snapshot.Request.GetRepositorySnapshotQuery.State.Choice.fields.serialize(value, into: &node)
                case .list(let value): try Form.Repeated(ElasticElasticsearchContracts6.Snapshot.Request.GetRepositorySnapshotQuery.State.List.fields).serialize(value, into: &node)
                }
            }
        )
    }
}

extension ElasticElasticsearchContracts6.Snapshot.Request.GetRepositorySnapshotQuery.State {
    public enum Choice: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case inProgress = "IN_PROGRESS"
        case success = "SUCCESS"
        case failed = "FAILED"
        case partial = "PARTIAL"
        case incompatible = "INCOMPATIBLE"
    }
}

extension ElasticElasticsearchContracts6.Snapshot.Request.GetRepositorySnapshotQuery.State {
    public enum List: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case inProgress = "IN_PROGRESS"
        case success = "SUCCESS"
        case failed = "FAILED"
        case partial = "PARTIAL"
        case incompatible = "INCOMPATIBLE"
    }
}

extension ElasticElasticsearchContracts6.Snapshot.Request.GetRepositorySnapshotQuery {
    public enum Order: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case asc
        case desc
    }
}

extension ElasticElasticsearchContracts6.Snapshot.Request.GetRepositorySnapshotQuery {
    public enum Sort: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case startTime = "start_time"
        case duration
        case name
        case indexCount = "index_count"
        case repository
        case shardCount = "shard_count"
        case failedShardCount = "failed_shard_count"
    }
}

extension ElasticElasticsearchContracts6.Snapshot.Request.GetRepositorySnapshotQuery {
    public indirect enum State: Hashable, Sendable, Form.Coded {
        case choice(ElasticElasticsearchContracts6.Snapshot.Request.GetRepositorySnapshotQuery.State.Choice)
        case list([ElasticElasticsearchContracts6.Snapshot.Request.GetRepositorySnapshotQuery.State.List])
    }
}
