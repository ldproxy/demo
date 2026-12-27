# API: Vineyards in Rhineland-Palatinate

https://demo.ldproxy.net/vineyards

## Scope

Vineyard register (Weinbergsrolle) of Rhineland-Palatinate, Germany, covering the wine regions Mosel, Nahe, Rheinhessen, Pfalz, Ahr, and Mittelrhein.

Resource types: Features, Vector Tiles, Styles

## Data source

License: [Datenlizenz Deutschland - Namensnennung - Version 2.0](https://www.govdata.de/dl-de/by-2-0)

Attribution: '&copy; Landwirtschaftskammer RLP (2026), dl-de/by-2-0, [weinlagen.lwk-rlp.de](https://weinlagen.lwk-rlp.de/), [Regelungen zu Gewährleistung und Haftung](https://geodaten.lwk-rlp.de/wordpress/?page_id=866)'

To generate the GeoPackage:

```sh
curl "https://geodaten.lwk-rlp.de/cgi-bin/qgis_mapserv.fcgi?MAP=/home/qgis/projects/gg_wfslvermgeo_lokal.qgs&SERVICE=WFS&VERSION=1.1.0&REQUEST=GetFeature&TYPENAME=weinlagen_recht" -o weinlagen_recht.gml
ogr2ogr -f "GPKG" Weinlagen.gpkg weinlagen_recht.gml -nln Weinlagen -nlt MULTIPOLYGON -a_srs EPSG:25832 -lco GEOMETRY_NAME=geom -dialect SQLite -sql "
SELECT geometry, wlg_nr, datum, suchfeld, replace(replace(suchfeld_1, ' (', '('), '(', ' (') AS suchfeld_1,
  anbaugebiet AS anbaugebie, bereich, grosslage, wlg_name, gemeinde, gemarkungen AS gemarkunge,
  rebflaeche AS rebflache_, nullif(gem_info, '-') AS gem_info, id AS gid
FROM weinlagen_recht ORDER BY wlg_nr"
```

Tools:

* [curl](https://curl.se/)
* [ogr2ogr](https://gdal.org/)
