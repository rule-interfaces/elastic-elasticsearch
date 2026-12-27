public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_2
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WatcherScheduleContainer: Hashable, Sendable, JSON.Coded {
        public var timezone: String?
        public var cron: String?
        public var daily: Elastic.Elasticsearch.WatcherDailySchedule?
        public var hourly: Elastic.Elasticsearch.WatcherHourlySchedule?
        public var interval: Elastic.Elasticsearch.Duration?
        public var monthly: Elastic.Elasticsearch.WatcherScheduleContainer.Monthly?
        public var weekly: Elastic.Elasticsearch.WatcherScheduleContainer.Weekly?
        public var yearly: Elastic.Elasticsearch.WatcherScheduleContainer.Yearly?

        public init(
            timezone: String? = nil,
            cron: String? = nil,
            daily: Elastic.Elasticsearch.WatcherDailySchedule? = nil,
            hourly: Elastic.Elasticsearch.WatcherHourlySchedule? = nil,
            interval: Elastic.Elasticsearch.Duration? = nil,
            monthly: Elastic.Elasticsearch.WatcherScheduleContainer.Monthly? = nil,
            weekly: Elastic.Elasticsearch.WatcherScheduleContainer.Weekly? = nil,
            yearly: Elastic.Elasticsearch.WatcherScheduleContainer.Yearly? = nil
        ) {
            self.timezone = timezone
            self.cron = cron
            self.daily = daily
            self.hourly = hourly
            self.interval = interval
            self.monthly = monthly
            self.weekly = weekly
            self.yearly = yearly
        }
    }
}

extension Elastic.Elasticsearch.WatcherScheduleContainer.Monthly {
    public static var coder: Elastic.Elasticsearch.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Elastic.Elasticsearch.has(json, ["at", "on"]) { return .watcherTimeOfMonth(try Elastic.Elasticsearch.WatcherTimeOfMonth.coder.parse(json: json)) }
                if json.isArray { return .list(try JSON.Array(Elastic.Elasticsearch.WatcherTimeOfMonth.coder).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .watcherTimeOfMonth(let value): try Elastic.Elasticsearch.WatcherTimeOfMonth.coder.json(value)
                case .list(let value): try JSON.Array(Elastic.Elasticsearch.WatcherTimeOfMonth.coder).json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Elastic.Elasticsearch.WatcherScheduleContainer.Weekly {
    public static var coder: Elastic.Elasticsearch.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Elastic.Elasticsearch.has(json, ["at", "on"]) { return .watcherTimeOfWeek(try Elastic.Elasticsearch.WatcherTimeOfWeek.coder.parse(json: json)) }
                if json.isArray { return .list(try JSON.Array(Elastic.Elasticsearch.WatcherTimeOfWeek.coder).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .watcherTimeOfWeek(let value): try Elastic.Elasticsearch.WatcherTimeOfWeek.coder.json(value)
                case .list(let value): try JSON.Array(Elastic.Elasticsearch.WatcherTimeOfWeek.coder).json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Elastic.Elasticsearch.WatcherScheduleContainer.Yearly {
    public static var coder: Elastic.Elasticsearch.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Elastic.Elasticsearch.has(json, ["at", "int", "on"]) { return .watcherTimeOfYear(try Elastic.Elasticsearch.WatcherTimeOfYear.coder.parse(json: json)) }
                if json.isArray { return .list(try JSON.Array(Elastic.Elasticsearch.WatcherTimeOfYear.coder).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .watcherTimeOfYear(let value): try Elastic.Elasticsearch.WatcherTimeOfYear.coder.json(value)
                case .list(let value): try JSON.Array(Elastic.Elasticsearch.WatcherTimeOfYear.coder).json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Elastic.Elasticsearch.WatcherScheduleContainer {
    public enum Monthly: Hashable, Sendable, JSON.Coded {
        indirect case watcherTimeOfMonth(Elastic.Elasticsearch.WatcherTimeOfMonth)
        indirect case list([Elastic.Elasticsearch.WatcherTimeOfMonth])
        case other(JSON)
    }
}

extension Elastic.Elasticsearch.WatcherScheduleContainer {
    public enum Weekly: Hashable, Sendable, JSON.Coded {
        indirect case watcherTimeOfWeek(Elastic.Elasticsearch.WatcherTimeOfWeek)
        indirect case list([Elastic.Elasticsearch.WatcherTimeOfWeek])
        case other(JSON)
    }
}

extension Elastic.Elasticsearch.WatcherScheduleContainer {
    public enum Yearly: Hashable, Sendable, JSON.Coded {
        indirect case watcherTimeOfYear(Elastic.Elasticsearch.WatcherTimeOfYear)
        indirect case list([Elastic.Elasticsearch.WatcherTimeOfYear])
        case other(JSON)
    }
}
