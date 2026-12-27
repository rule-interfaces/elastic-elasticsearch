public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct HealthReportShardsAvailabilityIndicatorDetails: Hashable, Sendable, JSON.Coded {
        public var creatingPrimaries: Int64
        public var creatingReplicas: Int64
        public var initializingPrimaries: Int64
        public var initializingReplicas: Int64
        public var restartingPrimaries: Int64
        public var restartingReplicas: Int64
        public var startedPrimaries: Int64
        public var startedReplicas: Int64
        public var unassignedPrimaries: Int64
        public var unassignedReplicas: Int64

        public init(
            creatingPrimaries: Int64,
            creatingReplicas: Int64,
            initializingPrimaries: Int64,
            initializingReplicas: Int64,
            restartingPrimaries: Int64,
            restartingReplicas: Int64,
            startedPrimaries: Int64,
            startedReplicas: Int64,
            unassignedPrimaries: Int64,
            unassignedReplicas: Int64
        ) {
            self.creatingPrimaries = creatingPrimaries
            self.creatingReplicas = creatingReplicas
            self.initializingPrimaries = initializingPrimaries
            self.initializingReplicas = initializingReplicas
            self.restartingPrimaries = restartingPrimaries
            self.restartingReplicas = restartingReplicas
            self.startedPrimaries = startedPrimaries
            self.startedReplicas = startedReplicas
            self.unassignedPrimaries = unassignedPrimaries
            self.unassignedReplicas = unassignedReplicas
        }
    }
}
