public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IndicesExplainDataLifecycleDataStreamLifecycleExplain: Hashable, Sendable, JSON.Coded {
        public var index: String
        public var managedByLifecycle: Bool
        public var indexCreationDateMillis: Int64?
        public var timeSinceIndexCreation: Elastic.Elasticsearch.Duration?
        public var rolloverDateMillis: Int64?
        public var timeSinceRollover: Elastic.Elasticsearch.Duration?
        public var lifecycle: Elastic.Elasticsearch.IndicesDataStreamLifecycleWithRollover?
        public var generationTime: Elastic.Elasticsearch.Duration?
        public var error: String?
        public var frozenTransitionStatus: String?
        public var tailMergeDateMillis: Int64?
        public var tailMergeDate: Elastic.Elasticsearch.DateTime?
        public var unmanagedReason: String?
        public var minimumLifecycleEnabled: Bool?

        public init(
            index: String,
            managedByLifecycle: Bool,
            indexCreationDateMillis: Int64? = nil,
            timeSinceIndexCreation: Elastic.Elasticsearch.Duration? = nil,
            rolloverDateMillis: Int64? = nil,
            timeSinceRollover: Elastic.Elasticsearch.Duration? = nil,
            lifecycle: Elastic.Elasticsearch.IndicesDataStreamLifecycleWithRollover? = nil,
            generationTime: Elastic.Elasticsearch.Duration? = nil,
            error: String? = nil,
            frozenTransitionStatus: String? = nil,
            tailMergeDateMillis: Int64? = nil,
            tailMergeDate: Elastic.Elasticsearch.DateTime? = nil,
            unmanagedReason: String? = nil,
            minimumLifecycleEnabled: Bool? = nil
        ) {
            self.index = index
            self.managedByLifecycle = managedByLifecycle
            self.indexCreationDateMillis = indexCreationDateMillis
            self.timeSinceIndexCreation = timeSinceIndexCreation
            self.rolloverDateMillis = rolloverDateMillis
            self.timeSinceRollover = timeSinceRollover
            self.lifecycle = lifecycle
            self.generationTime = generationTime
            self.error = error
            self.frozenTransitionStatus = frozenTransitionStatus
            self.tailMergeDateMillis = tailMergeDateMillis
            self.tailMergeDate = tailMergeDate
            self.unmanagedReason = unmanagedReason
            self.minimumLifecycleEnabled = minimumLifecycleEnabled
        }
    }
}
