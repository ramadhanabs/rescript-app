@module("date-fns") external format: (Date.t, string) => string = "format"
@module("date-fns") external formatDistance: (Date.t, Date.t) => string = "formatDistance"
@module("date-fns") external addDays: (Date.t, int) => Date.t = "addDays"
@module("date-fns") external subDays: (Date.t, int) => Date.t = "subDays"
