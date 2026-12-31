public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct HealthReportIndicators: Hashable, Sendable, JSON.Coded {
        public var masterIsStable: Elastic.Elasticsearch.HealthReportMasterIsStableIndicator?
        public var shardsAvailability: Elastic.Elasticsearch.HealthReportShardsAvailabilityIndicator?
        public var disk: Elastic.Elasticsearch.HealthReportDiskIndicator?
        public var repositoryIntegrity: Elastic.Elasticsearch.HealthReportRepositoryIntegrityIndicator?
        public var dataStreamLifecycle: Elastic.Elasticsearch.HealthReportDataStreamLifecycleIndicator?
        public var ilm: Elastic.Elasticsearch.HealthReportIlmIndicator?
        public var slm: Elastic.Elasticsearch.HealthReportSlmIndicator?
        public var shardsCapacity: Elastic.Elasticsearch.HealthReportShardsCapacityIndicator?
        public var fileSettings: Elastic.Elasticsearch.HealthReportFileSettingsIndicator?
        public var clusterStateEncryption: Elastic.Elasticsearch.HealthReportProjectEncryptionKeyIndicator?
        public var dlmFrozenTransitions: Elastic.Elasticsearch.HealthReportDlmFrozenTransitionsIndicator?

        @inline(never)
        public init(
            masterIsStable: Elastic.Elasticsearch.HealthReportMasterIsStableIndicator? = nil,
            shardsAvailability: Elastic.Elasticsearch.HealthReportShardsAvailabilityIndicator? = nil,
            disk: Elastic.Elasticsearch.HealthReportDiskIndicator? = nil,
            repositoryIntegrity: Elastic.Elasticsearch.HealthReportRepositoryIntegrityIndicator? = nil,
            dataStreamLifecycle: Elastic.Elasticsearch.HealthReportDataStreamLifecycleIndicator? = nil,
            ilm: Elastic.Elasticsearch.HealthReportIlmIndicator? = nil,
            slm: Elastic.Elasticsearch.HealthReportSlmIndicator? = nil,
            shardsCapacity: Elastic.Elasticsearch.HealthReportShardsCapacityIndicator? = nil,
            fileSettings: Elastic.Elasticsearch.HealthReportFileSettingsIndicator? = nil,
            clusterStateEncryption: Elastic.Elasticsearch.HealthReportProjectEncryptionKeyIndicator? = nil,
            dlmFrozenTransitions: Elastic.Elasticsearch.HealthReportDlmFrozenTransitionsIndicator? = nil
        ) {
            self.masterIsStable = masterIsStable
            self.shardsAvailability = shardsAvailability
            self.disk = disk
            self.repositoryIntegrity = repositoryIntegrity
            self.dataStreamLifecycle = dataStreamLifecycle
            self.ilm = ilm
            self.slm = slm
            self.shardsCapacity = shardsCapacity
            self.fileSettings = fileSettings
            self.clusterStateEncryption = clusterStateEncryption
            self.dlmFrozenTransitions = dlmFrozenTransitions
        }
    }
}
