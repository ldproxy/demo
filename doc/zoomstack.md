# API: OS Open Zoomstack

https://demo.ldproxy.net/zoomstack

## Scope

OS Open Zoomstack is a comprehensive vector basemap showing coverage of Great Britain at a national level, right down to street-level detail.

Resource types: Features, Vector Tiles, Styles

## Notes

This API is disabled by default, because the data is too large to be included in this repository, see below.

## Data source

License: [Open Government Licence (OGL)](http://www.nationalarchives.gov.uk/doc/open-government-licence/version/3/)

Attribution: 'Contains OS data © Crown copyright and database right 2023.'

To enable the API, follow these steps:

* Go to https://osdatahub.os.uk/downloads/open/OpenZoomstack.
* Select "GeoPackage" as the data format and click the download link. Store the downloaded file at the path `resources/features/OS_Open_Zoomstack.gpkg`.
* Run `sqlite3 resources/features/OS_Open_Zoomstack.gpkg "PRAGMA journal_mode=DELETE"` once. The file is delivered in WAL mode, which does not work in the directory that is mounted read-only in the ldproxy container.
* Select "Vector Tiles (MBTiles)" as the data format and click the download link. Store the downloaded file at the path `resources/tiles/zoomstack/OS_Open_Zoomstack.mbtiles`.
* Set `enable.zoomstack` in `cfg.yml` to `true`.

Stylesheets and associated resources from https://github.com/OrdnanceSurvey/OS-Open-Zoomstack-Stylesheets are already included in `values/maplibre-styles/zoomstack`, `resources/other-styles/zoomstack` and `resources/api-resources/zoomstack`.
