class cw_modelgetapi {
  String? status;
  int? code;
  String? timestamp;
  Data? data;
  Meta? meta;

  cw_modelgetapi(
      {this.status, this.code, this.timestamp, this.data, this.meta});

  cw_modelgetapi.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    code = json['code'];
    timestamp = json['timestamp'];
    data = json['data'] != null ? new Data.fromJson(json['data']) : null;
    meta = json['meta'] != null ? new Meta.fromJson(json['meta']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['status'] = this.status;
    data['code'] = this.code;
    data['timestamp'] = this.timestamp;
    if (this.data != null) {
      data['data'] = this.data!.toJson();
    }
    if (this.meta != null) {
      data['meta'] = this.meta!.toJson();
    }
    return data;
  }
}

class Data {
  Profile? profile;
  Preferences? preferences;
  Stats? stats;
  List<Gallery>? gallery;
  List<Activities>? activities;
  List<Modules>? modules;
  Alerts? alerts;

  Data(
      {this.profile,
        this.preferences,
        this.stats,
        this.gallery,
        this.activities,
        this.modules,
        this.alerts});

  Data.fromJson(Map<String, dynamic> json) {
    profile =
    json['profile'] != null ? new Profile.fromJson(json['profile']) : null;
    preferences = json['preferences'] != null
        ? new Preferences.fromJson(json['preferences'])
        : null;
    stats = json['stats'] != null ? new Stats.fromJson(json['stats']) : null;
    if (json['gallery'] != null) {
      gallery = <Gallery>[];
      json['gallery'].forEach((v) {
        gallery!.add(new Gallery.fromJson(v));
      });
    }
    if (json['activities'] != null) {
      activities = <Activities>[];
      json['activities'].forEach((v) {
        activities!.add(new Activities.fromJson(v));
      });
    }
    if (json['modules'] != null) {
      modules = <Modules>[];
      json['modules'].forEach((v) {
        modules!.add(new Modules.fromJson(v));
      });
    }
    alerts =
    json['alerts'] != null ? new Alerts.fromJson(json['alerts']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    if (this.profile != null) {
      data['profile'] = this.profile!.toJson();
    }
    if (this.preferences != null) {
      data['preferences'] = this.preferences!.toJson();
    }
    if (this.stats != null) {
      data['stats'] = this.stats!.toJson();
    }
    if (this.gallery != null) {
      data['gallery'] = this.gallery!.map((v) => v.toJson()).toList();
    }
    if (this.activities != null) {
      data['activities'] = this.activities!.map((v) => v.toJson()).toList();
    }
    if (this.modules != null) {
      data['modules'] = this.modules!.map((v) => v.toJson()).toList();
    }
    if (this.alerts != null) {
      data['alerts'] = this.alerts!.toJson();
    }
    return data;
  }
}

class Profile {
  int? userId;
  String? fullName;
  String? username;
  String? email;
  int? age;
  String? joinedDate;
  bool? isActive;
  bool? premiumMember;
  String? profileImage;
  Address? address;

  Profile(
      {this.userId,
        this.fullName,
        this.username,
        this.email,
        this.age,
        this.joinedDate,
        this.isActive,
        this.premiumMember,
        this.profileImage,
        this.address});

  Profile.fromJson(Map<String, dynamic> json) {
    userId = json['user_id'];
    fullName = json['full_name'];
    username = json['username'];
    email = json['email'];
    age = json['age'];
    joinedDate = json['joined_date'];
    isActive = json['is_active'];
    premiumMember = json['premium_member'];
    profileImage = json['profile_image'];
    address =
    json['address'] != null ? new Address.fromJson(json['address']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['user_id'] = this.userId;
    data['full_name'] = this.fullName;
    data['username'] = this.username;
    data['email'] = this.email;
    data['age'] = this.age;
    data['joined_date'] = this.joinedDate;
    data['is_active'] = this.isActive;
    data['premium_member'] = this.premiumMember;
    data['profile_image'] = this.profileImage;
    if (this.address != null) {
      data['address'] = this.address!.toJson();
    }
    return data;
  }
}

class Address {
  String? country;
  String? city;
  int? zipCode;
  Coordinates? coordinates;

  Address({this.country, this.city, this.zipCode, this.coordinates});

  Address.fromJson(Map<String, dynamic> json) {
    country = json['country'];
    city = json['city'];
    zipCode = json['zip_code'];
    coordinates = json['coordinates'] != null
        ? new Coordinates.fromJson(json['coordinates'])
        : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['country'] = this.country;
    data['city'] = this.city;
    data['zip_code'] = this.zipCode;
    if (this.coordinates != null) {
      data['coordinates'] = this.coordinates!.toJson();
    }
    return data;
  }
}

class Coordinates {
  double? lat;
  double? lng;

  Coordinates({this.lat, this.lng});

  Coordinates.fromJson(Map<String, dynamic> json) {
    lat = json['lat'];
    lng = json['lng'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['lat'] = this.lat;
    data['lng'] = this.lng;
    return data;
  }
}

class Preferences {
  String? theme;
  String? language;
  Notifications? notifications;

  Preferences({this.theme, this.language, this.notifications});

  Preferences.fromJson(Map<String, dynamic> json) {
    theme = json['theme'];
    language = json['language'];
    notifications = json['notifications'] != null
        ? new Notifications.fromJson(json['notifications'])
        : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['theme'] = this.theme;
    data['language'] = this.language;
    if (this.notifications != null) {
      data['notifications'] = this.notifications!.toJson();
    }
    return data;
  }
}

class Notifications {
  bool? email;
  bool? sms;
  bool? push;

  Notifications({this.email, this.sms, this.push});

  Notifications.fromJson(Map<String, dynamic> json) {
    email = json['email'];
    sms = json['sms'];
    push = json['push'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['email'] = this.email;
    data['sms'] = this.sms;
    data['push'] = this.push;
    return data;
  }
}

class Stats {
  int? followers;
  int? following;
  int? likes;
  double? rating;
  String? lastLogin;

  Stats(
      {this.followers,
        this.following,
        this.likes,
        this.rating,
        this.lastLogin});

  Stats.fromJson(Map<String, dynamic> json) {
    followers = json['followers'];
    following = json['following'];
    likes = json['likes'];
    rating = json['rating'];
    lastLogin = json['last_login'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['followers'] = this.followers;
    data['following'] = this.following;
    data['likes'] = this.likes;
    data['rating'] = this.rating;
    data['last_login'] = this.lastLogin;
    return data;
  }
}

class Gallery {
  String? imgId;
  String? title;
  String? url;
  String? uploadedAt;
  Dimensions? dimensions;
  List<String>? tags;

  Gallery(
      {this.imgId,
        this.title,
        this.url,
        this.uploadedAt,
        this.dimensions,
        this.tags});

  Gallery.fromJson(Map<String, dynamic> json) {
    imgId = json['img_id'];
    title = json['title'];
    url = json['url'];
    uploadedAt = json['uploaded_at'];
    dimensions = json['dimensions'] != null
        ? new Dimensions.fromJson(json['dimensions'])
        : null;
    tags = json['tags'].cast<String>();
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['img_id'] = this.imgId;
    data['title'] = this.title;
    data['url'] = this.url;
    data['uploaded_at'] = this.uploadedAt;
    if (this.dimensions != null) {
      data['dimensions'] = this.dimensions!.toJson();
    }
    data['tags'] = this.tags;
    return data;
  }
}

class Dimensions {
  int? width;
  int? height;

  Dimensions({this.width, this.height});

  Dimensions.fromJson(Map<String, dynamic> json) {
    width = json['width'];
    height = json['height'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['width'] = this.width;
    data['height'] = this.height;
    return data;
  }
}

class Activities {
  String? activityId;
  String? type;
  String? description;
  String? ipAddress;
  String? device;
  String? location;
  String? timestamp;
  double? fileSizeMb;
  String? status;
  List<String>? changedFields;

  Activities(
      {this.activityId,
        this.type,
        this.description,
        this.ipAddress,
        this.device,
        this.location,
        this.timestamp,
        this.fileSizeMb,
        this.status,
        this.changedFields});

  Activities.fromJson(Map<String, dynamic> json) {
    activityId = json['activity_id'];
    type = json['type'];
    description = json['description'];
    ipAddress = json['ip_address'];
    device = json['device'];
    location = json['location'];
    timestamp = json['timestamp'];
    fileSizeMb = json['file_size_mb'];
    status = json['status'];
    changedFields = json['changed_fields'].cast<String>();
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['activity_id'] = this.activityId;
    data['type'] = this.type;
    data['description'] = this.description;
    data['ip_address'] = this.ipAddress;
    data['device'] = this.device;
    data['location'] = this.location;
    data['timestamp'] = this.timestamp;
    data['file_size_mb'] = this.fileSizeMb;
    data['status'] = this.status;
    data['changed_fields'] = this.changedFields;
    return data;
  }
}

class Modules {
  String? moduleId;
  String? name;
  String? version;
  bool? enabled;
  List<Dependencies>? dependencies;

  Modules(
      {this.moduleId,
        this.name,
        this.version,
        this.enabled,
        this.dependencies});

  Modules.fromJson(Map<String, dynamic> json) {
    moduleId = json['module_id'];
    name = json['name'];
    version = json['version'];
    enabled = json['enabled'];
    if (json['dependencies'] != null) {
      dependencies = <Dependencies>[];
      json['dependencies'].forEach((v) {
        dependencies!.add(new Dependencies.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['module_id'] = this.moduleId;
    data['name'] = this.name;
    data['version'] = this.version;
    data['enabled'] = this.enabled;
    if (this.dependencies != null) {
      data['dependencies'] = this.dependencies!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class Dependencies {
  String? name;
  String? version;

  Dependencies({this.name, this.version});

  Dependencies.fromJson(Map<String, dynamic> json) {
    name = json['name'];
    version = json['version'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['name'] = this.name;
    data['version'] = this.version;
    return data;
  }
}

class Alerts {
  int? unreadCount;
  List<Latest>? latest;

  Alerts({this.unreadCount, this.latest});

  Alerts.fromJson(Map<String, dynamic> json) {
    unreadCount = json['unread_count'];
    if (json['latest'] != null) {
      latest = <Latest>[];
      json['latest'].forEach((v) {
        latest!.add(new Latest.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['unread_count'] = this.unreadCount;
    if (this.latest != null) {
      data['latest'] = this.latest!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class Latest {
  String? alertId;
  String? title;
  String? message;
  String? severity;
  String? createdAt;

  Latest(
      {this.alertId, this.title, this.message, this.severity, this.createdAt});

  Latest.fromJson(Map<String, dynamic> json) {
    alertId = json['alert_id'];
    title = json['title'];
    message = json['message'];
    severity = json['severity'];
    createdAt = json['created_at'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['alert_id'] = this.alertId;
    data['title'] = this.title;
    data['message'] = this.message;
    data['severity'] = this.severity;
    data['created_at'] = this.createdAt;
    return data;
  }
}

class Meta {
  String? apiVersion;
  String? requestId;
  String? serverRegion;

  Meta({this.apiVersion, this.requestId, this.serverRegion});

  Meta.fromJson(Map<String, dynamic> json) {
    apiVersion = json['api_version'];
    requestId = json['request_id'];
    serverRegion = json['server_region'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['api_version'] = this.apiVersion;
    data['request_id'] = this.requestId;
    data['server_region'] = this.serverRegion;
    return data;
  }
}