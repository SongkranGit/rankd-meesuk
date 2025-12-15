import 'package:rankdmeesuk/app/middleware/api/api_response.dart';

class NewsDetail extends ApiResponse {
  NewsDetail(
    int? statusCode,
    String? message, {
    this.newsId,
    this.newsTitle,
    this.newsDateTimeLaunch,
    this.newsAuthor,
    this.newsView,
    this.newsCoverImage,
    this.newContent,
    this.postGalleryId,
    this.newsPdf,
    this.newsImages,
  });

  NewsDetail.fromJson(dynamic json) {
    var data = json.data;
    statusCode = json.statusCode;
    newsId = data['news_id'];
    newsTitle = data['news_title'];
    newsDateTimeLaunch = data['news_date_time_launch'];
    newsAuthor = data['news_author'];
    newsView = data['news_view'];
    newsCoverImage = data['news_cover_image'];
    newContent = data['new_content'];
    postGalleryId = data['post_gallery_id'];
    if (data['news_pdf'] != null) {
      newsPdf = [];
      data['news_pdf'].forEach((v) {
        newsPdf?.add(NewsPdf.fromJson(v));
      });
    }
    if (data['news_images'] != null) {
      newsImages = [];
      data['news_images'].forEach((v) {
        newsImages?.add(NewsImage.fromJson(v));
      });
    }
  }
  String? newsId;
  String? newsTitle;
  String? newsDateTimeLaunch;
  String? newsAuthor;
  String? newsView;
  String? newsCoverImage;
  String? newContent;
  String? postGalleryId;
  List<NewsPdf>? newsPdf;
  List<NewsImage>? newsImages;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['news_id'] = newsId;
    map['news_title'] = newsTitle;
    map['news_date_time_launch'] = newsDateTimeLaunch;
    map['news_author'] = newsAuthor;
    map['news_view'] = newsView;
    map['news_cover_image'] = newsCoverImage;
    map['new_content'] = newContent;
    map['post_gallery_id'] = postGalleryId;
    if (newsPdf != null) {
      map['news_pdf'] = newsPdf?.map((v) => v.toJson()).toList();
    }
    if (newsImages != null) {
      map['news_images'] = newsImages?.map((v) => v.toJson()).toList();
    }
    return map;
  }
}

class NewsPdf {
  NewsPdf({
    this.pdfId,
    this.pdfName,
    this.pdfPath,
  });

  NewsPdf.fromJson(dynamic json) {
    pdfId = json['pdf_id'];
    pdfName = json['pdf_name'];
    pdfPath = json['pdf_path'];
  }
  String? pdfId;
  String? pdfName;
  String? pdfPath;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['pdf_id'] = pdfId;
    map['pdf_name'] = pdfName;
    map['pdf_path'] = pdfPath;
    return map;
  }
}

class NewsImage {
  NewsImage({
    this.imageId,
    this.imageFile,
  });

  NewsImage.fromJson(dynamic json) {
    imageId = json['image_id'];
    imageFile = json['image_file'];
  }
  String? imageId;
  String? imageFile;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['image_id'] = imageId;
    map['image_file'] = imageFile;
    return map;
  }
}
