public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_3
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WatcherDailySchedule: Hashable, Sendable, JSON.Coded {
        public var at: [Elastic.Elasticsearch.WatcherScheduleTimeOfDay]

        public init(at: [Elastic.Elasticsearch.WatcherScheduleTimeOfDay]) {
            self.at = at
        }
    }
}
