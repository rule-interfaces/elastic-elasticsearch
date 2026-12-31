public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_3
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IlmActions: Hashable, Sendable, JSON.Coded {
        public var allocate: Elastic.Elasticsearch.IlmAllocateAction?
        public var delete: Elastic.Elasticsearch.IlmDeleteAction?
        public var downsample: Elastic.Elasticsearch.IlmDownsampleAction?
        public var freeze: JSON?
        public var forcemerge: Elastic.Elasticsearch.IlmForceMergeAction?
        public var migrate: Elastic.Elasticsearch.IlmMigrateAction?
        public var readonly: JSON?
        public var rollover: Elastic.Elasticsearch.IlmRolloverAction?
        public var setPriority: Elastic.Elasticsearch.IlmSetPriorityAction?
        public var searchableSnapshot: Elastic.Elasticsearch.IlmSearchableSnapshotAction?
        public var shrink: Elastic.Elasticsearch.IlmShrinkAction?
        public var unfollow: JSON?
        public var waitForSnapshot: Elastic.Elasticsearch.IlmWaitForSnapshotAction?

        public init(
            allocate: Elastic.Elasticsearch.IlmAllocateAction? = nil,
            delete: Elastic.Elasticsearch.IlmDeleteAction? = nil,
            downsample: Elastic.Elasticsearch.IlmDownsampleAction? = nil,
            freeze: JSON? = nil,
            forcemerge: Elastic.Elasticsearch.IlmForceMergeAction? = nil,
            migrate: Elastic.Elasticsearch.IlmMigrateAction? = nil,
            readonly: JSON? = nil,
            rollover: Elastic.Elasticsearch.IlmRolloverAction? = nil,
            setPriority: Elastic.Elasticsearch.IlmSetPriorityAction? = nil,
            searchableSnapshot: Elastic.Elasticsearch.IlmSearchableSnapshotAction? = nil,
            shrink: Elastic.Elasticsearch.IlmShrinkAction? = nil,
            unfollow: JSON? = nil,
            waitForSnapshot: Elastic.Elasticsearch.IlmWaitForSnapshotAction? = nil
        ) {
            self.allocate = allocate
            self.delete = delete
            self.downsample = downsample
            self.freeze = freeze
            self.forcemerge = forcemerge
            self.migrate = migrate
            self.readonly = readonly
            self.rollover = rollover
            self.setPriority = setPriority
            self.searchableSnapshot = searchableSnapshot
            self.shrink = shrink
            self.unfollow = unfollow
            self.waitForSnapshot = waitForSnapshot
        }
    }
}
