public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IngestGeoIpStatsGeoIpDownloadStatistics: Hashable, Sendable, JSON.Coded {
        public var successfulDownloads: Int64
        public var failedDownloads: Int64
        public var totalDownloadTime: Int64
        public var databasesCount: Int64
        public var skippedUpdates: Int64
        public var expiredDatabases: Int64

        public init(successfulDownloads: Int64, failedDownloads: Int64, totalDownloadTime: Int64, databasesCount: Int64, skippedUpdates: Int64, expiredDatabases: Int64) {
            self.successfulDownloads = successfulDownloads
            self.failedDownloads = failedDownloads
            self.totalDownloadTime = totalDownloadTime
            self.databasesCount = databasesCount
            self.skippedUpdates = skippedUpdates
            self.expiredDatabases = expiredDatabases
        }
    }
}
