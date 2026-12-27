public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ClusterRerouteCommand: Hashable, Sendable, JSON.Coded {
        public var cancel: Elastic.Elasticsearch.ClusterRerouteCommandCancelAction?
        public var move: Elastic.Elasticsearch.ClusterRerouteCommandMoveAction?
        public var allocateReplica: Elastic.Elasticsearch.ClusterRerouteCommandAllocateReplicaAction?
        public var allocateStalePrimary: Elastic.Elasticsearch.ClusterRerouteCommandAllocatePrimaryAction?
        public var allocateEmptyPrimary: Elastic.Elasticsearch.ClusterRerouteCommandAllocatePrimaryAction?

        public init(
            cancel: Elastic.Elasticsearch.ClusterRerouteCommandCancelAction? = nil,
            move: Elastic.Elasticsearch.ClusterRerouteCommandMoveAction? = nil,
            allocateReplica: Elastic.Elasticsearch.ClusterRerouteCommandAllocateReplicaAction? = nil,
            allocateStalePrimary: Elastic.Elasticsearch.ClusterRerouteCommandAllocatePrimaryAction? = nil,
            allocateEmptyPrimary: Elastic.Elasticsearch.ClusterRerouteCommandAllocatePrimaryAction? = nil
        ) {
            self.cancel = cancel
            self.move = move
            self.allocateReplica = allocateReplica
            self.allocateStalePrimary = allocateStalePrimary
            self.allocateEmptyPrimary = allocateEmptyPrimary
        }
    }
}
