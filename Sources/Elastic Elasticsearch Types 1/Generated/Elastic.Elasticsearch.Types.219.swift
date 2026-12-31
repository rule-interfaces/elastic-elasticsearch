public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct HealthReportDiskIndicatorDetails: Hashable, Sendable, JSON.Coded {
        public var indicesWithReadonlyBlock: Int64
        public var nodesWithEnoughDiskSpace: Int64
        public var nodesOverHighWatermark: Int64
        public var nodesOverFloodStageWatermark: Int64
        public var nodesWithUnknownDiskStatus: Int64

        public init(indicesWithReadonlyBlock: Int64, nodesWithEnoughDiskSpace: Int64, nodesOverHighWatermark: Int64, nodesOverFloodStageWatermark: Int64, nodesWithUnknownDiskStatus: Int64) {
            self.indicesWithReadonlyBlock = indicesWithReadonlyBlock
            self.nodesWithEnoughDiskSpace = nodesWithEnoughDiskSpace
            self.nodesOverHighWatermark = nodesOverHighWatermark
            self.nodesOverFloodStageWatermark = nodesOverFloodStageWatermark
            self.nodesWithUnknownDiskStatus = nodesWithUnknownDiskStatus
        }
    }
}
