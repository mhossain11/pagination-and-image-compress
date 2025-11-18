abstract class NetworkConstants{
  static const headers = {
    'Content-Type': 'application/json; charset=UTF-8',
    "Accept": "application/json",
    "Connection": "keep-alive",
    "Keep-Alive": "timeout=30",
    "Cache-Control": "max-age=3600",
  };

  static const baseUrl = 'https://adhprodev.adhunikprokashoni.com';
  static const getProduct = '/books';
  static const getProduct_Pagination = '/books/pagi/?limit=10&page=1';
}