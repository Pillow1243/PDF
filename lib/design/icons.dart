import 'package:flutter/material.dart';

/// Custom icon set: 1.5 dp stroke on a 24 dp optical grid. No Material
/// defaults, no emoji, no two-tone illustration.
///
/// Each icon is a list of SVG-style path strings in a 24x24 box, stroked with
/// round caps and joins. Icons are added as their tools land; the toolkit
/// index is typographic (no per-row icon) by design.
class InkIconData {
  const InkIconData(this.paths);
  final List<String> paths;
}

abstract final class Ink {
  static const double stroke = 1.5;

  static const library = InkIconData([
    'M5 4.5h11L19 7.5v12H5z',
    'M5 4.5L8.5 8H16',
    'M8.5 12h7M8.5 15.5h5',
  ]);
  static const toolkit = InkIconData([
    'M4.5 4.5h6.5v6.5H4.5zM13 4.5h6.5v6.5H13zM4.5 13h6.5v6.5H4.5zM13 13h6.5v6.5H13z',
  ]);
  static const recents = InkIconData([
    'M12 4.5a7.5 7.5 0 1 1 0 15 7.5 7.5 0 0 1 0-15z',
    'M12 8v4.2l3 1.8',
  ]);
  static const settings = InkIconData([
    'M12 15.2a3.2 3.2 0 1 0 0-6.4 3.2 3.2 0 0 0 0 6.4z',
    'M12 4.5v2.4M12 17.1v2.4M4.5 12h2.4M17.1 12h2.4M6.7 6.7l1.7 1.7M15.6 15.6l1.7 1.7M17.3 6.7l-1.7 1.7M8.4 15.6l-1.7 1.7',
  ]);
  static const search = InkIconData([
    'M10.5 5a5.5 5.5 0 1 0 0 11 5.5 5.5 0 0 0 0-11z',
    'M14.8 14.8L19.5 19.5',
  ]);
  static const folder = InkIconData([
    'M4 6.5h5l2 2.5h9v9.5H4z',
  ]);
  static const folderOpen = InkIconData([
    'M4 6.5h5l2 2.5h9l-1.5 9.5H4z',
    'M4 6.5l1.5 12h13L20 9',
  ]);
  static const file = InkIconData([
    'M6 4h8l4 4v12H6z',
    'M14 4v4h4',
  ]);
  static const page = InkIconData([
    'M6 4h8l4 4v12H6z',
    'M14 4v4h4M9 12h6M9 15.5h4',
  ]);
  static const share = InkIconData([
    'M12 4v11',
    'M8.5 7.5L12 4l3.5 3.5',
    'M5 12v7.5h14V12',
  ]);
  static const back = InkIconData([
    'M15 5.5L8.5 12l6.5 6.5',
  ]);
  static const close = InkIconData([
    'M6 6l12 12M18 6L6 18',
  ]);
  static const check = InkIconData([
    'M5 12.5l4.5 4.5L19 7.5',
  ]);
  static const chevronRight = InkIconData([
    'M9 5.5l6.5 6.5L9 18.5',
  ]);
  static const star = InkIconData([
    'M12 4.5l2.2 4.6 5 .6-3.7 3.5 1 5-4.5-2.5-4.5 2.5 1-5L4.8 9.7l5-.6z',
  ]);
  static const sort = InkIconData([
    'M8 5v14M8 19l-3-3M8 19l3-3',
    'M16 19V5M16 5l-3 3M16 5l3 3',
  ]);
  static const grid = InkIconData([
    'M4.5 4.5h6.5v6.5H4.5zM13 4.5h6.5v6.5H13zM4.5 13h6.5v6.5H4.5zM13 13h6.5v6.5H13z',
  ]);
  static const list = InkIconData([
    'M9 6h10.5M9 12h10.5M9 18h10.5',
    'M4.5 6h.01M4.5 12h.01M4.5 18h.01',
  ]);
  static const telegram = InkIconData([
    'M4.5 12L19.5 5.5l-4 13-4-4.5-3.5 2 .5-4z',
    'M11.5 14L19.5 5.5',
  ]);
  static const info = InkIconData([
    'M12 4.5a7.5 7.5 0 1 0 0 15 7.5 7.5 0 0 0 0-15z',
    'M12 11v5M12 7.8h.01',
  ]);
  static const lock = InkIconData([
    'M6.5 10.5h11V19h-11z',
    'M9 10.5V8a3 3 0 0 1 6 0v2.5',
  ]);
  static const trash = InkIconData([
    'M5 6.5h14M9.5 6.5V4.5h5v2M7 6.5l1 13h8l1-13',
    'M10.5 10.5v5.5M13.5 10.5v5.5',
  ]);
  static const plus = InkIconData([
    'M12 5v14M5 12h14',
  ]);
  static const rotate = InkIconData([
    'M19 12a7 7 0 1 1-2-4.9',
    'M19 4.5v3.5h-3.5',
  ]);
  static const zoomIn = InkIconData([
    'M10.5 5a5.5 5.5 0 1 0 0 11 5.5 5.5 0 0 0 0-11z',
    'M14.8 14.8L19.5 19.5M10.5 8v5M8 10.5h5',
  ]);
  static const bookmark = InkIconData([
    'M7 4.5h10V19.5L12 16l-5 3.5z',
  ]);
  static const more = InkIconData([
    'M5 12h.01M12 12h.01M19 12h.01',
  ]);
  static const edit = InkIconData([
    'M5 19l1-4L16.5 4.5a2.1 2.1 0 0 1 3 3L9 18z',
    'M14.5 6.5l3 3',
  ]);
  static const eye = InkIconData([
    'M3.5 12S6 5.5 12 5.5 20.5 12 20.5 12 18 18.5 12 18.5 3.5 12 3.5 12z',
    'M12 15a3 3 0 1 0 0-6 3 3 0 0 0 0 6z',
  ]);
  static const download = InkIconData([
    'M12 4v10M8.5 10.5L12 14l3.5-3.5',
    'M5 16.5V19h14v-2.5',
  ]);
  static const upload = InkIconData([
    'M12 14V4M8.5 7.5L12 4l3.5 3.5',
    'M5 16.5V19h14v-2.5',
  ]);
  static const filter = InkIconData([
    'M4.5 5.5h15l-5.8 7v6l-3.4-1.8v-4.2z',
  ]);
  static const tag = InkIconData([
    'M4.5 4.5H11l8.5 8.5-6.5 6.5L4.5 11z',
    'M8 8h.01',
  ]);
  static const heart = InkIconData([
    'M12 19.5S4.5 15 4.5 9.8A3.8 3.8 0 0 1 12 7.4a3.8 3.8 0 0 1 7.5 2.4c0 5.2-7.5 9.7-7.5 9.7z',
  ]);
  static const play = InkIconData([
    'M8 5.5l11 6.5-11 6.5z',
  ]);
  static const pause = InkIconData([
    'M8 5.5v13M16 5.5v13',
  ]);
  static const moon = InkIconData([
    'M19.5 14.5A8 8 0 1 1 9.5 4.5a6.5 6.5 0 0 0 10 10z',
  ]);
  static const sun = InkIconData([
    'M12 16.5a4.5 4.5 0 1 0 0-9 4.5 4.5 0 0 0 0 9z',
    'M12 4.5V2.8M12 21.2v-1.7M4.5 12H2.8M21.2 12h-1.7M6.7 6.7L5.5 5.5M18.5 18.5l-1.2-1.2M17.3 6.7l1.2-1.2M5.5 18.5l1.2-1.2',
  ]);
  static const globe = InkIconData([
    'M12 4.5a7.5 7.5 0 1 0 0 15 7.5 7.5 0 0 0 0-15z',
    'M4.5 12h15M12 4.5c-4.5 5-4.5 10 0 15 4.5-5 4.5-10 0-15z',
  ]);
  static const help = InkIconData([
    'M12 4.5a7.5 7.5 0 1 0 0 15 7.5 7.5 0 0 0 0-15z',
    'M9.5 9.5A2.6 2.6 0 0 1 12 7.5c1.4 0 2.5 1 2.5 2.2 0 1.7-2.4 2-2.4 3.6M12 16.8h.01',
  ]);
  static const external = InkIconData([
    'M9.5 5H5v14h14v-4.5',
    'M13.5 5H19v5.5M19 5l-7.5 7.5',
  ]);
  static const copy = InkIconData([
    'M9 9.5h10.5V19H9z',
    'M5 14.5H4.5v-10H15v.5',
  ]);
  static const shield = InkIconData([
    'M12 4l7 2.5v5.5c0 4.5-3 7.5-7 8.5-4-1-7-4-7-8.5V6.5z',
  ]);
  static const key = InkIconData([
    'M14.5 5.5a4.5 4.5 0 1 0 3.4 7.4L20 15v4h-4v-3h-3v-3l-2.1-2.1a4.5 4.5 0 0 0 3.6-5.4z',
  ]);
  static const home = InkIconData([
    'M4.5 11L12 4.5 19.5 11M6.5 9.5V19.5h11V9.5',
  ]);
  static const menu = InkIconData([
    'M4.5 6.5h15M4.5 12h15M4.5 17.5h15',
  ]);
  static const dotsVertical = InkIconData([
    'M12 5.5h.01M12 12h.01M12 18.5h.01',
  ]);
  static const undo = InkIconData([
    'M8.5 6.5L5 10l3.5 3.5',
    'M5 10h8a6 6 0 0 1 0 12h-3',
  ]);
  static const redo = InkIconData([
    'M15.5 6.5L19 10l-3.5 3.5',
    'M19 10h-8a6 6 0 0 0 0 12h3',
  ]);
  static const scissors = InkIconData([
    'M6 6.5a2.5 2.5 0 1 0 0 5 2.5 2.5 0 0 0 0-5zM6 12.5a2.5 2.5 0 1 0 0 5 2.5 2.5 0 0 0 0-5z',
    'M8 8l11 9.5M8 16l11-9.5',
  ]);
  static const merge = InkIconData([
    'M6 4.5v6a4 4 0 0 0 4 4h8M18 4.5v6a4 4 0 0 1-4 4',
    'M15 11l3 3.5-3 3.5',
  ]);
  static const split = InkIconData([
    'M12 4.5v15',
    'M12 8L6 5.5M12 8l6-2.5M12 16l-6 2.5M12 16l6 2.5',
  ]);
  static const compress = InkIconData([
    'M5 5l5 5M19 5l-5 5M5 19l5-5M19 19l-5-5',
    'M9.5 9.5h5v5h-5z',
  ]);
  static const sign = InkIconData([
    'M5 19c4-1 3-6 7-8s5-2 7-5',
    'M14 4.5l5.5 5.5M5 19h14',
  ]);
  static const scan = InkIconData([
    'M4.5 8V4.5H8M16 4.5h3.5V8M19.5 16v3.5H16M8 19.5H4.5V16',
    'M4.5 12h15',
  ]);
  static const camera = InkIconData([
    'M4.5 8h3l2-2.5h5l2 2.5h3V19h-15z',
    'M12 15.5a3.2 3.2 0 1 0 0-6.4 3.2 3.2 0 0 0 0 6.4z',
  ]);
  static const image = InkIconData([
    'M4.5 5.5h15v13h-15z',
    'M4.5 15.5l4.5-4 3.5 3 3-2.5 4 3.5M8.5 8.5h.01',
  ]);
  static const text = InkIconData([
    'M5 6.5h14M12 6.5v12M9.5 18.5h5',
  ]);
  static const link = InkIconData([
    'M10 14a4 4 0 0 0 5.7 0l3-3a4 4 0 0 0-5.7-5.7l-1.5 1.5',
    'M14 10a4 4 0 0 0-5.7 0l-3 3a4 4 0 0 0 5.7 5.7l1.5-1.5',
  ]);
  static const attach = InkIconData([
    'M19 12.5l-7.5 7.5a5 5 0 0 1-7-7l8-8a3.3 3.3 0 0 1 4.7 4.7l-8 8a1.7 1.7 0 0 1-2.4-2.4l7-7',
  ]);
  static const layers = InkIconData([
    'M12 4.5l8 4-8 4-8-4z',
    'M4.5 12.5l7.5 3.7 7.5-3.7M4.5 16.5l7.5 3.7 7.5-3.7',
  ]);
  static const ruler = InkIconData([
    'M3.5 15.5L15.5 3.5l5 5L8.5 20.5z',
    'M8 12l1.5 1.5M11 9l1.5 1.5M14 6l1.5 1.5',
  ]);
  static const stamp = InkIconData([
    'M12 4.5c-2 0-3 1.5-3 3 0 2 1.5 2.5 1.5 4.5H8a3.5 3.5 0 0 0-3.5 3.5V17h15v-1.5A3.5 3.5 0 0 0 16 12h-2.5c0-2 1.5-2.5 1.5-4.5 0-1.5-1-3-3-3z',
    'M4.5 19.5h15',
  ]);
  static const note = InkIconData([
    'M6 4.5h12V19H6z',
    'M9 8.5h6M9 12h6M9 15.5h3.5',
  ]);
  static const highlight = InkIconData([
    'M5 19l1-4L16.5 4.5a2.1 2.1 0 0 1 3 3L9 18z',
    'M4.5 21h15',
  ]);
  static const shapes = InkIconData([
    'M6 5.5h7v7H6z',
    'M16.5 12.5a3.5 3.5 0 1 0 0 7 3.5 3.5 0 0 0 0-7z',
  ]);
  static const ink = InkIconData([
    'M6 18c5 0 4-7 8-9l4-3',
    'M14 4.5l5.5 5.5M4.5 19.5h15',
  ]);
  static const eraser = InkIconData([
    'M7 19l-2.5-2.5L14 7l5.5 5.5-7 7z',
    'M9 19.5h10.5',
  ]);
  static const measure = InkIconData([
    'M3.5 15.5L15.5 3.5l5 5L8.5 20.5z',
    'M8 12l1.5 1.5M11 9l1.5 1.5M14 6l1.5 1.5M6.5 13.5l1.5 1.5',
  ]);
  static const watermark = InkIconData([
    'M12 4.5S6.5 11 6.5 14.5a5.5 5.5 0 0 0 11 0C17.5 11 12 4.5 12 4.5z',
  ]);
  static const header = InkIconData([
    'M4.5 5.5h15v4h-15zM4.5 14.5h15v4h-15z',
  ]);
  static const footer = InkIconData([
    'M4.5 5.5h15v4h-15zM4.5 14.5h15v4h-15z',
  ]);
  static const number = InkIconData([
    'M7 5.5h10M12 5.5v13M9.5 18.5h5',
    'M6 12h.01M18 12h.01',
  ]);
  static const background = InkIconData([
    'M4.5 4.5h15v15h-15z',
    'M4.5 9.5h15M9.5 9.5v10',
  ]);
  static const form = InkIconData([
    'M4.5 5.5h15v13h-15z',
    'M7.5 9h9M7.5 12.5h9M7.5 16h5',
  ]);
  static const signature = InkIconData([
    'M4.5 17c3-6 4-8 5-8s1 5 3 5 3-7 5-7',
    'M4.5 19.5h15',
  ]);
  static const convert = InkIconData([
    'M5 8h12M14 5l3 3-3 3M19 16H7M10 13l-3 3 3 3',
  ]);
  static const ocr = InkIconData([
    'M4.5 8V4.5H8M16 4.5h3.5V8M19.5 16v3.5H16M8 19.5H4.5V16',
    'M7.5 12h9M7.5 15h6',
  ]);
  static const compare = InkIconData([
    'M12 4.5v15',
    'M5 6.5h5v11H5zM14 6.5h5v11h-5z',
  ]);
  static const recipe = InkIconData([
    'M5 6.5h14M5 12h14M5 17.5h9',
    'M17.5 15.5l2 2-2 2',
  ]);
  static const batch = InkIconData([
    'M6 4.5h12v15H6z',
    'M9 8h6M9 11.5h6M9 15h4',
  ]);
  static const preset = InkIconData([
    'M7 4.5h10V19.5L12 16l-5 3.5z',
    'M9.5 10l2 2 3.5-3.5',
  ]);
  static const widget = InkIconData([
    'M4.5 4.5h6.5v6.5H4.5zM13 4.5h6.5v6.5H13zM4.5 13h6.5v6.5H4.5zM13 13h3v3h-3z',
  ]);
  static const palette = InkIconData([
    'M12 4.5a7.5 7.5 0 1 0 0 15c1.5 0 2-1 2-2s-1-1.5-1-2.5 1-1.5 2.5-1.5H17a5 5 0 0 0 5-5c0-4.4-4.5-7.5-10-7.5z',
    'M8 10h.01M12 8h.01M16 10h.01',
  ]);
  static const translate = InkIconData([
    'M5 6.5h9M9.5 4.5v2c0 4-2 7.5-4.5 9.5M7 9c1 3 3.5 5.5 6.5 6.5',
    'M14 19.5l3.5-8 3.5 8M15.5 16h4',
  ]);
  static const dictionary = InkIconData([
    'M6 4.5h11v15H6z',
    'M6 4.5c2-1 4-1 6 0v15c-2-1-4-1-6 0zM12 4.5c2-1 4-1 6 0',
  ]);
  static const qr = InkIconData([
    'M4.5 4.5h6v6h-6zM13.5 4.5h6v6h-6zM4.5 13.5h6v6h-6z',
    'M13.5 13.5h2.5v2.5h-2.5zM17 17h2.5v2.5H17z',
  ]);
  static const calendar = InkIconData([
    'M4.5 6h15v13.5h-15z',
    'M4.5 9.5h15M8 4.5v3M16 4.5v3',
  ]);
  static const font = InkIconData([
    'M5 18.5L9.5 5.5 14 18.5M6.8 14h5.4',
  ]);
  static const network = InkIconData([
    'M5 10a10 10 0 0 1 14 0M8 13.5a6 6 0 0 1 8 0M10.8 16.8a2.5 2.5 0 0 1 2.4 0',
    'M12 19.5h.01',
  ]);
  static const privacy = InkIconData([
    'M12 4l7 2.5v5.5c0 4.5-3 7.5-7 8.5-4-1-7-4-7-8.5V6.5z',
    'M9.5 12l2 2 3.5-3.5',
  ]);
  static const storage = InkIconData([
    'M5 5.5h14v4H5zM5 14.5h14v4H5z',
    'M8 7.5h.01M8 16.5h.01',
  ]);
  static const properties = InkIconData([
    'M5 5.5h14v13H5z',
    'M8.5 9h7M8.5 12.5h7M8.5 16h4',
  ]);
  static const vault = InkIconData([
    'M4.5 8h15v11h-15z',
    'M12 8V6a2.5 2.5 0 0 1 5 0v2M12 13.5h.01',
  ]);
  static const pin = InkIconData([
    'M9 4.5h6l-1 6 3 3v2H7v-2l3-3z',
    'M12 15.5V19.5',
  ]);
  static const duplicate = InkIconData([
    'M9 9.5h10.5V19H9z',
    'M5 14.5H4.5v-10H15v.5',
  ]);
  static const restore = InkIconData([
    'M5 12a7 7 0 1 0 2-4.9',
    'M5 4.5V8h3.5M12 8.5V12l3 1.8',
  ]);
  static const export = InkIconData([
    'M12 4v10M8.5 7.5L12 4l3.5 3.5',
    'M5 14v5.5h14V14',
  ]);
  static const import = InkIconData([
    'M12 14V4M8.5 7.5L12 4l3.5 3.5',
    'M5 14v5.5h14V14',
  ]);
  static const rename = InkIconData([
    'M5 19l1-4L16.5 4.5a2.1 2.1 0 0 1 3 3L9 18z',
    'M4.5 21h15',
  ]);
  static const move = InkIconData([
    'M12 4.5v15M4.5 12h15',
    'M12 4.5L9.5 7M12 4.5l2.5 2.5M12 19.5l-2.5-2.5M12 19.5l2.5-2.5M4.5 12L7 9.5M4.5 12L7 14.5M19.5 12L17 9.5M19.5 12L17 14.5',
  ]);
  static const dashboard = InkIconData([
    'M4.5 19.5a8.5 8.5 0 1 1 15 0',
    'M12 15l4-5',
  ]);
  static const optimize = InkIconData([
    'M5 7.5h14M5 12h14M5 16.5h14',
    'M8.5 5.5v4M15.5 10v4M11 14.5v4',
  ]);
  static const repair = InkIconData([
    'M14.5 5.5a4.5 4.5 0 0 0-5.6 5.6L4 16v4h4l4.9-4.9a4.5 4.5 0 0 0 5.6-5.6l-3 3-2.5-.5-.5-2.5z',
  ]);
  static const sanitize = InkIconData([
    'M12 4.5S6.5 11 6.5 14.5a5.5 5.5 0 0 0 11 0C17.5 11 12 4.5 12 4.5z',
    'M9.5 14.5l2 2 3.5-3.5',
  ]);
  static const linearize = InkIconData([
    'M4.5 19.5h15',
    'M7 19.5V9M12 19.5V5M17 19.5V12',
    'M5.5 9h3M10.5 5h3M15.5 12h3',
  ]);
  static const pdfa = InkIconData([
    'M12 4.5l6 2v4c0 4-2.5 7-6 8.5-3.5-1.5-6-4.5-6-8.5v-4z',
    'M9.5 11.5l2 2 3.5-3.5',
  ]);
  static const pdfx = InkIconData([
    'M12 4.5l6 2v4c0 4-2.5 7-6 8.5-3.5-1.5-6-4.5-6-8.5v-4z',
    'M9 12.5l2 2 4-4',
  ]);
  static const flatten = InkIconData([
    'M12 4.5l8 4-8 4-8-4z',
    'M4.5 12.5l7.5 3.7 7.5-3.7M12 19.5v-6',
  ]);
  static const dedupe = InkIconData([
    'M9 9.5h10.5V19H9z',
    'M5 14.5H4.5v-10H15v.5',
    'M11 13l2 2 3.5-3.5',
  ]);
  static const email = InkIconData([
    'M4.5 6h15v12h-15z',
    'M4.5 7l7.5 6 7.5-6',
  ]);
  static const print = InkIconData([
    'M7 8V4.5h10V8M7 16.5H5V9h14v7.5h-2',
    'M7 13.5h10v6H7z',
  ]);
  static const screen = InkIconData([
    'M4.5 5.5h15v10h-15z',
    'M9 19.5h6M12 15.5v4',
  ]);
  static const archive = InkIconData([
    'M4.5 5.5h15v4h-15zM6 9.5v9h12v-9',
    'M10 13h4',
  ]);
  static const password = InkIconData([
    'M14.5 5.5a4.5 4.5 0 1 0 3.4 7.4L20 15v4h-4v-3h-3v-3l-2.1-2.1a4.5 4.5 0 0 0 3.6-5.4z',
    'M15.5 8.5h.01',
  ]);
  static const permissions = InkIconData([
    'M6.5 10.5h11V19h-11z',
    'M9 10.5V8a3 3 0 0 1 6 0v2.5M9.5 14.5h5M9.5 17h3',
  ]);
  static const redact = InkIconData([
    'M5 6.5h14v11H5z',
    'M8 10h8M8 13.5h8',
  ]);
  static const metadata = InkIconData([
    'M5 5.5h14v13H5z',
    'M8.5 9h7M8.5 12.5h7M8.5 16h4',
  ]);
  static const pades = InkIconData([
    'M12 4.5l6 2v4c0 4-2.5 7-6 8.5-3.5-1.5-6-4.5-6-8.5v-4z',
    'M12 8v4M12 15h.01',
  ]);
  static const keystore = InkIconData([
    'M4.5 8h15v11h-15z',
    'M14.5 5.5a4.5 4.5 0 1 0 3.4 7.4L20 15v4h-4v-3h-3v-3l-2.1-2.1a4.5 4.5 0 0 0 3.6-5.4z',
  ]);
  static const killswitch = InkIconData([
    'M12 4.5v7',
    'M7 8a7.5 7.5 0 1 0 10 0',
  ]);
  static const textEdit = InkIconData([
    'M5 6.5h14M12 6.5v12M9.5 18.5h5',
    'M15.5 15.5l3.5 3.5',
  ]);
  static const imageEdit = InkIconData([
    'M4.5 5.5h15v13h-15z',
    'M4.5 15.5l4.5-4 3.5 3 3-2.5 4 3.5',
    'M15.5 15.5l3.5 3.5',
  ]);
  static const callouts = InkIconData([
    'M5 5.5h14v9H12l-4 4v-4H5z',
    'M8.5 9h7',
  ]);
  static const bates = InkIconData([
    'M7 5.5h10M12 5.5v13M9.5 18.5h5',
    'M5 12h.01M19 12h.01',
  ]);
  static const autodetect = InkIconData([
    'M4.5 8V4.5H8M16 4.5h3.5V8M19.5 16v3.5H16M8 19.5H4.5V16',
    'M8 8h8v8H8z',
  ]);
  static const imagesPdf = InkIconData([
    'M6 4h8l4 4v12H6z',
    'M14 4v4h4M9 16l2.5-2.5 2 2 1.5-1.5 2 2',
  ]);
  static const textPdf = InkIconData([
    'M6 4h8l4 4v12H6z',
    'M14 4v4h4M9 11h6M9 14.5h6',
  ]);
  static const officePdf = InkIconData([
    'M6 4h8l4 4v12H6z',
    'M14 4v4h4M9 11h6M9 14.5h4',
  ]);
  static const scanPdf = InkIconData([
    'M6 4h8l4 4v12H6z',
    'M14 4v4h4M9 11h6M9 14.5h6',
  ]);
  static const clipboardPdf = InkIconData([
    'M9 9.5h10.5V19H9z',
    'M5 14.5H4.5v-10H15v.5',
  ]);
  static const webPdf = InkIconData([
    'M12 4.5a7.5 7.5 0 1 0 0 15 7.5 7.5 0 0 0 0-15z',
    'M4.5 12h15M12 4.5c-4.5 5-4.5 10 0 15 4.5-5 4.5-10 0-15z',
  ]);
  static const drivePdf = InkIconData([
    'M12 4.5l7 12H5z',
    'M12 9.5v4M12 16h.01',
  ]);
  static const stationery = InkIconData([
    'M6 4.5h12V19H6z',
    'M9 8h6M9 11.5h6M9 15h4',
  ]);
  static const template = InkIconData([
    'M4.5 5.5h15v13h-15z',
    'M4.5 9.5h15M9.5 9.5v9',
  ]);
  static const images = InkIconData([
    'M4.5 5.5h15v13h-15z',
    'M4.5 15.5l4.5-4 3.5 3 3-2.5 4 3.5M8.5 8.5h.01',
  ]);
  static const docx = InkIconData([
    'M6 4h8l4 4v12H6z',
    'M14 4v4h4M9 11h6M9 14.5h6',
  ]);
  static const xlsx = InkIconData([
    'M6 4h8l4 4v12H6z',
    'M14 4v4h4M9 11h6M9 14.5h6',
  ]);
  static const pptx = InkIconData([
    'M6 4h8l4 4v12H6z',
    'M14 4v4h4M9 11h6M9 14.5h6',
  ]);
  static const epub = InkIconData([
    'M6 4.5h11v15H6z',
    'M6 4.5c2-1 4-1 6 0v15c-2-1-4-1-6 0zM12 4.5c2-1 4-1 6 0',
  ]);
  static const json = InkIconData([
    'M8 5.5c-2 0-2.5 1.5-2.5 3.5v2c0 1.5-.5 2.5-2 3 1.5.5 2 1.5 2 3v2c0 2 .5 3.5 2.5 3.5',
    'M16 5.5c2 0 2.5 1.5 2.5 3.5v2c0 1.5.5 2.5 2 3-1.5.5-2 1.5-2 3v2c0 2-.5 3.5-2.5 3.5',
  ]);
  static const svg = InkIconData([
    'M6 4h8l4 4v12H6z',
    'M14 4v4h4M12 10l2 3-2 3-2-3z',
  ]);
  static const extract = InkIconData([
    'M5 14v5.5h14V14',
    'M12 4v10M8.5 10.5L12 14l3.5-3.5',
  ]);
  static const region = InkIconData([
    'M4.5 8V4.5H8M16 4.5h3.5V8M19.5 16v3.5H16M8 19.5H4.5V16',
    'M8 8h8v8H8z',
  ]);
  static const gallery = InkIconData([
    'M4.5 5.5h15v13h-15z',
    'M4.5 15.5l4.5-4 3.5 3 3-2.5 4 3.5M8.5 8.5h.01',
  ]);
  static const idcard = InkIconData([
    'M4.5 6.5h15v11h-15z',
    'M8 10a2 2 0 1 0 0 4 2 2 0 0 0 0-4zM6.5 16.5c.5-1.5 1.5-2 3-2s2.5.5 3 2M14 10h3.5M14 13.5h3.5',
  ]);
  static const signatureCapture = InkIconData([
    'M5 19c4-1 3-6 7-8s5-2 7-5',
    'M14 4.5l5.5 5.5M5 19h14',
  ]);
  static const autorotate = InkIconData([
    'M19 12a7 7 0 1 1-2-4.9',
    'M19 4.5v3.5h-3.5',
  ]);
  static const duplicates = InkIconData([
    'M9 9.5h10.5V19H9z',
    'M5 14.5H4.5v-10H15v.5',
    'M11 13l2 2 3.5-3.5',
  ]);
  static const quickactions = InkIconData([
    'M13 4.5L6 13h4.5L9.5 19.5 18 11h-4.5z',
  ]);
  static const sharetarget = InkIconData([
    'M12 4v11',
    'M8.5 7.5L12 4l3.5 3.5',
    'M5 12v7.5h14V12',
  ]);
  static const settingsExport = InkIconData([
    'M12 15.2a3.2 3.2 0 1 0 0-6.4 3.2 3.2 0 0 0 0 6.4z',
    'M12 4.5v2.4M12 17.1v2.4M4.5 12h2.4M17.1 12h2.4',
  ]);
  static const changelog = InkIconData([
    'M6 4.5h12V19H6z',
    'M9 8.5h6M9 12h6M9 15.5h3.5',
  ]);
  static const feedback = InkIconData([
    'M4.5 6h15v12h-15z',
    'M4.5 7l7.5 6 7.5-6',
  ]);
  static const onboarding = InkIconData([
    'M12 4.5l1.8 4.7 4.7 1.8-4.7 1.8L12 17.5l-1.8-4.7L5.5 11l4.7-1.8z',
  ]);
  static const fingerprint = InkIconData([
    'M12 5.5a6.5 6.5 0 0 1 6.5 6.5c0 2.5-.5 4.5-1.5 6.5M12 9a3 3 0 0 1 3 3c0 2-.3 3.5-1 5',
    'M12 12.5c0 2.5-.5 4.5-1.5 6M5.5 12a6.5 6.5 0 0 1 1-3.5M6 15c-.3 1-.5 2-.5 3',
  ]);
  static const keyboard = InkIconData([
    'M4.5 7h15v10h-15z',
    'M7.5 10h.01M11 10h.01M14.5 10h.01M7.5 13.5h.01M16.5 13.5h.01M9.5 13.5h5',
  ]);
  static const minus = InkIconData([
    'M5 12h14',
  ]);
  static const alert = InkIconData([
    'M12 4.5L2.8 19.5h18.4z',
    'M12 10v4M12 17h.01',
  ]);
  static const checkCircle = InkIconData([
    'M12 4.5a7.5 7.5 0 1 0 0 15 7.5 7.5 0 0 0 0-15z',
    'M8.5 12.5l2.5 2.5 4.5-5',
  ]);
  static const eyeOff = InkIconData([
    'M4.5 4.5l15 15',
    'M9.5 6C10.3 5.7 11.1 5.5 12 5.5c6 0 8.5 6.5 8.5 6.5a17 17 0 0 1-3 3.7M6.5 8A16.5 16.5 0 0 0 3.5 12S6 18.5 12 18.5c1.2 0 2.3-.2 3.3-.6',
  ]);
  static const unlock = InkIconData([
    'M6.5 10.5h11V19h-11z',
    'M9 10.5V8a3 3 0 0 1 5.8-1.2',
  ]);
  static const crop = InkIconData([
    'M6 6V3.5h12V6M6 6v12h12M6 6h12',
    'M18 18v2.5H6V18',
  ]);
  static const resize = InkIconData([
    'M4.5 4.5h15v15h-15z',
    'M4.5 9.5h15M9.5 9.5v10',
  ]);
  static const nup = InkIconData([
    'M4.5 4.5h6.5v6.5H4.5zM13 4.5h6.5v6.5H13zM4.5 13h6.5v6.5H4.5zM13 13h6.5v6.5H13z',
  ]);
  static const booklet = InkIconData([
    'M12 5.5c-2-1-4-1-6 0v13c2-1 4-1 6 0 2-1 4-1 6 0v-13c-2-1-4-1-6 0z',
    'M12 5.5v13',
  ]);
  static const poster = InkIconData([
    'M4.5 4.5h15v15h-15z',
    'M12 4.5v15M4.5 12h15',
  ]);
  static const insert = InkIconData([
    'M12 4.5v15M4.5 12h15',
  ]);
  static const deletePage = InkIconData([
    'M6 4h8l4 4v12H6z',
    'M14 4v4h4M9.5 12.5l5 5M14.5 12.5l-5 5',
  ]);
  static const duplicatePage = InkIconData([
    'M9 9.5h10.5V19H9z',
    'M5 14.5H4.5v-10H15v.5',
  ]);
  static const movePage = InkIconData([
    'M6 4h8l4 4v12H6z',
    'M14 4v4h4M8.5 12h7M13 9.5L15.5 12 13 14.5',
  ]);
  static const reorder = InkIconData([
    'M8 5.5h10M8 12h10M8 18.5h10',
    'M5 5.5h.01M5 12h.01M5 18.5h.01',
  ]);
  static const reverse = InkIconData([
    'M5 8h12M14 5l3 3-3 3M19 16H7M10 13l-3 3 3 3',
  ]);
  static const interleave = InkIconData([
    'M5 6.5h6v11H5zM13 6.5h6v11h-6z',
    'M8 12h8',
  ]);
  static const sortSize = InkIconData([
    'M5 6.5h14M5 12h9M5 17.5h5',
  ]);
  static const sortText = InkIconData([
    'M5 6.5h14M12 6.5v12M9.5 18.5h5',
  ]);
  static const labels = InkIconData([
    'M7 5.5h10M12 5.5v13M9.5 18.5h5',
    'M5 12h.01M19 12h.01',
  ]);
  static const toc = InkIconData([
    'M6 4.5h12V19H6z',
    'M9 8.5h6M9 12h4M9 15.5h5',
  ]);
  static const portfolio = InkIconData([
    'M4.5 8h15v11h-15z',
    'M8 8V6a2.5 2.5 0 0 1 5 0v2',
  ]);
  static const unpack = InkIconData([
    'M12 14V4M8.5 7.5L12 4l3.5 3.5',
    'M5 14v5.5h14V14',
  ]);
  static const target = InkIconData([
    'M12 19.5a7.5 7.5 0 1 0 0-15 7.5 7.5 0 0 0 0 15z',
    'M12 16a4 4 0 1 0 0-8 4 4 0 0 0 0 8zM12 12.5h.01',
  ]);
  static const perObject = InkIconData([
    'M5 5.5h6v6H5zM13 12.5h6v6h-6z',
    'M11 8.5h4a2 2 0 0 1 2 2v2M13 15.5H9a2 2 0 0 1-2-2v-2',
  ]);
  static const repairReport = InkIconData([
    'M14.5 5.5a4.5 4.5 0 0 0-5.6 5.6L4 16v4h4l4.9-4.9a4.5 4.5 0 0 0 5.6-5.6l-3 3-2.5-.5-.5-2.5z',
    'M14 14l5.5 5.5',
  ]);
  static const sanitizeList = InkIconData([
    'M5 5.5h14v13H5z',
    'M8.5 9l1.5 1.5L13 7.5M8.5 13l1.5 1.5L13 11.5M8.5 17l1.5 1.5L13 15.5',
  ]);
  static const linearizeOpt = InkIconData([
    'M4.5 19.5h15',
    'M7 19.5V9M12 19.5V5M17 19.5V12',
  ]);
  static const pdfaConvert = InkIconData([
    'M12 4.5l6 2v4c0 4-2.5 7-6 8.5-3.5-1.5-6-4.5-6-8.5v-4z',
    'M5 8h12M14 5l3 3-3 3',
  ]);
  static const pdfxConvert = InkIconData([
    'M12 4.5l6 2v4c0 4-2.5 7-6 8.5-3.5-1.5-6-4.5-6-8.5v-4z',
    'M5 8h12M14 5l3 3-3 3',
  ]);
  static const flattenAll = InkIconData([
    'M12 4.5l8 4-8 4-8-4z',
    'M4.5 12.5l7.5 3.7 7.5-3.7M12 19.5v-6',
  ]);
  static const dedupeChart = InkIconData([
    'M5 19.5V5M5 19.5h14',
    'M8.5 16v-4M12 16V8M15.5 16v-6',
  ]);
  static const recipeEmail = InkIconData([
    'M4.5 6h15v12h-15z',
    'M4.5 7l7.5 6 7.5-6',
  ]);
  static const recipePrint = InkIconData([
    'M7 8V4.5h10V8M7 16.5H5V9h14v7.5h-2',
    'M7 13.5h10v6H7z',
  ]);
  static const recipeScreen = InkIconData([
    'M4.5 5.5h15v10h-15z',
    'M9 19.5h6M12 15.5v4',
  ]);
  static const recipeArchive = InkIconData([
    'M4.5 5.5h15v4h-15zM6 9.5v9h12v-9',
    'M10 13h4',
  ]);
  static const aes = InkIconData([
    'M14.5 5.5a4.5 4.5 0 1 0 3.4 7.4L20 15v4h-4v-3h-3v-3l-2.1-2.1a4.5 4.5 0 0 0 3.6-5.4z',
  ]);
  static const permissionsList = InkIconData([
    'M6.5 10.5h11V19h-11z',
    'M9 10.5V8a3 3 0 0 1 6 0v2.5M9.5 14.5h5M9.5 17h3',
  ]);
  static const removePassword = InkIconData([
    'M14.5 5.5a4.5 4.5 0 1 0 3.4 7.4L20 15v4h-4v-3h-3v-3l-2.1-2.1a4.5 4.5 0 0 0 3.6-5.4z',
    'M4.5 4.5l15 15',
  ]);
  static const changeEncryption = InkIconData([
    'M14.5 5.5a4.5 4.5 0 1 0 3.4 7.4L20 15v4h-4v-3h-3v-3l-2.1-2.1a4.5 4.5 0 0 0 3.6-5.4z',
    'M8 8l2 2 3.5-3.5',
  ]);
  static const redactSearch = InkIconData([
    'M5 6.5h14v11H5z',
    'M8 10h8M8 13.5h8M10.5 5.5l3 3',
  ]);
  static const redactPreset = InkIconData([
    'M5 6.5h14v11H5z',
    'M8 10h8M8 13.5h8M9.5 15.5l2 2 3.5-3.5',
  ]);
  static const metadataEdit = InkIconData([
    'M5 5.5h14v13H5z',
    'M8.5 9h7M8.5 12.5h7M8.5 16h4M15.5 15.5l3.5 3.5',
  ]);
  static const metadataWipe = InkIconData([
    'M5 5.5h14v13H5z',
    'M8.5 9h7M8.5 12.5h7M8.5 16h4M4.5 4.5l15 15',
  ]);
  static const signCert = InkIconData([
    'M12 4.5l6 2v4c0 4-2.5 7-6 8.5-3.5-1.5-6-4.5-6-8.5v-4z',
    'M5 19c4-1 3-6 7-8s5-2 7-5',
  ]);
  static const signAppearance = InkIconData([
    'M12 4.5l6 2v4c0 4-2.5 7-6 8.5-3.5-1.5-6-4.5-6-8.5v-4z',
    'M9.5 12l2 2 3.5-3.5',
  ]);
  static const verifyStates = InkIconData([
    'M12 4.5l6 2v4c0 4-2.5 7-6 8.5-3.5-1.5-6-4.5-6-8.5v-4z',
    'M9.5 12l2 2 3.5-3.5M15 8.5h.01',
  ]);
  static const timestampLimit = InkIconData([
    'M12 4.5a7.5 7.5 0 1 0 0 15 7.5 7.5 0 0 0 0-15z',
    'M12 8v4.2l3 1.8M9 4.5h6',
  ]);
  static const sha256 = InkIconData([
    'M7 5.5h10M12 5.5v13M9.5 18.5h5',
    'M5 12h.01M19 12h.01',
  ]);
  static const keystoreEnc = InkIconData([
    'M4.5 8h15v11h-15z',
    'M12 8V6a2.5 2.5 0 0 1 5 0v2M12 13.5h.01',
  ]);
  static const privacyPanel = InkIconData([
    'M12 4l7 2.5v5.5c0 4.5-3 7.5-7 8.5-4-1-7-4-7-8.5V6.5z',
    'M9.5 12l2 2 3.5-3.5',
  ]);
  static const killSwitch = InkIconData([
    'M12 4.5v7',
    'M7 8a7.5 7.5 0 1 0 10 0',
  ]);
  static const whiteout = InkIconData([
    'M5 19l1-4L16.5 4.5a2.1 2.1 0 0 1 3 3L9 18z',
    'M4.5 21h15',
  ]);
  static const retype = InkIconData([
    'M5 6.5h14M12 6.5v12M9.5 18.5h5',
    'M15.5 15.5l3.5 3.5',
  ]);
  static const imageMove = InkIconData([
    'M4.5 5.5h15v13h-15z',
    'M4.5 15.5l4.5-4 3.5 3 3-2.5 4 3.5M12 8.5v5M9.5 11L12 8.5 14.5 11',
  ]);
  static const imageScale = InkIconData([
    'M4.5 5.5h15v13h-15z',
    'M4.5 15.5l4.5-4 3.5 3 3-2.5 4 3.5M15.5 4.5h4v4M19.5 4.5L15 9',
  ]);
  static const imageRotate = InkIconData([
    'M4.5 5.5h15v13h-15z',
    'M4.5 15.5l4.5-4 3.5 3 3-2.5 4 3.5M19 12a7 7 0 1 1-2-4.9M19 4.5v3.5h-3.5',
  ]);
  static const imageCrop = InkIconData([
    'M4.5 5.5h15v13h-15z',
    'M6 6V3.5h12V6M6 6v12h12M6 6h12',
  ]);
  static const imageOpacity = InkIconData([
    'M4.5 5.5h15v13h-15z',
    'M4.5 15.5l4.5-4 3.5 3 3-2.5 4 3.5M7 8.5h.01M11 8.5h.01M15 8.5h.01',
  ]);
  static const zorder = InkIconData([
    'M12 4.5l8 4-8 4-8-4z',
    'M4.5 12.5l7.5 3.7 7.5-3.7M4.5 16.5l7.5 3.7 7.5-3.7',
  ]);
  static const shapeFill = InkIconData([
    'M6 5.5h7v7H6z',
    'M16.5 12.5a3.5 3.5 0 1 0 0 7 3.5 3.5 0 0 0 0-7z',
  ]);
  static const shapeStroke = InkIconData([
    'M6 5.5h7v7H6z',
    'M16.5 12.5a3.5 3.5 0 1 0 0 7 3.5 3.5 0 0 0 0-7zM9.5 9h.01',
  ]);
  static const shapeDash = InkIconData([
    'M6 5.5h7v7H6z',
    'M16.5 12.5a3.5 3.5 0 1 0 0 7 3.5 3.5 0 0 0 0-7zM9.5 9h.01M13 9h.01',
  ]);
  static const snap = InkIconData([
    'M5 5.5h6v6H5zM13 12.5h6v6h-6z',
    'M11 8.5h4a2 2 0 0 1 2 2v2M13 15.5H9a2 2 0 0 1-2-2v-2',
  ]);
  static const inkToShape = InkIconData([
    'M6 18c5 0 4-7 8-9l4-3',
    'M14 4.5l5.5 5.5M4.5 19.5h15M6 5.5h7v7H6z',
  ]);
  static const highlightPrecision = InkIconData([
    'M5 19l1-4L16.5 4.5a2.1 2.1 0 0 1 3 3L9 18z',
    'M4.5 21h15M8 8h8v8H8z',
  ]);
  static const commentThread = InkIconData([
    'M5 5.5h14v9H12l-4 4v-4H5z',
    'M8.5 9h7M8.5 11.5h4',
  ]);
  static const commentExport = InkIconData([
    'M5 5.5h14v9H12l-4 4v-4H5z',
    'M12 4v10M8.5 10.5L12 14l3.5-3.5',
  ]);
  static const stampCustom = InkIconData([
    'M12 4.5c-2 0-3 1.5-3 3 0 2 1.5 2.5 1.5 4.5H8a3.5 3.5 0 0 0-3.5 3.5V17h15v-1.5A3.5 3.5 0 0 0 16 12h-2.5c0-2 1.5-2.5 1.5-4.5 0-1.5-1-3-3-3z',
    'M4.5 19.5h15M9.5 8h.01',
  ]);
  static const stampPreset = InkIconData([
    'M12 4.5c-2 0-3 1.5-3 3 0 2 1.5 2.5 1.5 4.5H8a3.5 3.5 0 0 0-3.5 3.5V17h15v-1.5A3.5 3.5 0 0 0 16 12h-2.5c0-2 1.5-2.5 1.5-4.5 0-1.5-1-3-3-3z',
    'M4.5 19.5h15M9.5 12l2 2 3.5-3.5',
  ]);
  static const calloutArrow = InkIconData([
    'M5 5.5h14v9H12l-4 4v-4H5z',
    'M8.5 9h7M15 15.5l4 4',
  ]);
  static const measureDistance = InkIconData([
    'M3.5 15.5L15.5 3.5l5 5L8.5 20.5z',
    'M8 12l1.5 1.5M11 9l1.5 1.5M14 6l1.5 1.5',
  ]);
  static const measurePerimeter = InkIconData([
    'M6 6.5h12v11H6z',
    'M6 6.5l3-3h12l-3 3M18 17.5l3 3H9l-3-3',
  ]);
  static const measureArea = InkIconData([
    'M6 6.5h12v11H6z',
    'M6 6.5l3-3h12l-3 3M18 17.5l3 3H9l-3-3M9 12h6',
  ]);
  static const measureAngle = InkIconData([
    'M4.5 19.5h15M4.5 19.5V5.5',
    'M4.5 19.5L17 8M10 19.5a5.5 5.5 0 0 0-5.5-5.5',
  ]);
  static const watermarkTiled = InkIconData([
    'M12 4.5S6.5 11 6.5 14.5a5.5 5.5 0 0 0 11 0C17.5 11 12 4.5 12 4.5z',
    'M4.5 4.5h15v15h-15z',
  ]);
  static const watermarkPosition = InkIconData([
    'M12 4.5S6.5 11 6.5 14.5a5.5 5.5 0 0 0 11 0C17.5 11 12 4.5 12 4.5z',
    'M4.5 19.5h15',
  ]);
  static const watermarkOpacity = InkIconData([
    'M12 4.5S6.5 11 6.5 14.5a5.5 5.5 0 0 0 11 0C17.5 11 12 4.5 12 4.5z',
    'M7 8.5h.01M11 8.5h.01M15 8.5h.01',
  ]);
  static const headerTokens = InkIconData([
    'M4.5 5.5h15v4h-15zM4.5 14.5h15v4h-15z',
    'M7.5 7.5h.01M12 7.5h.01M16.5 7.5h.01',
  ]);
  static const headerOddEven = InkIconData([
    'M4.5 5.5h15v4h-15zM4.5 14.5h15v4h-15z',
    'M7.5 7.5h4M12.5 7.5h4M7.5 16.5h4M12.5 16.5h4',
  ]);
  static const headerCover = InkIconData([
    'M4.5 5.5h15v4h-15zM4.5 14.5h15v4h-15z',
    'M7.5 7.5h4M12.5 7.5h4M7.5 16.5h4M12.5 16.5h4M4.5 4.5l15 15',
  ]);
  static const pageNumbering = InkIconData([
    'M7 5.5h10M12 5.5v13M9.5 18.5h5',
    'M5 12h.01M19 12h.01',
  ]);
  static const batesNumbering = InkIconData([
    'M7 5.5h10M12 5.5v13M9.5 18.5h5',
    'M5 12h.01M19 12h.01M5 8h.01M19 8h.01',
  ]);
  static const backgroundColor = InkIconData([
    'M4.5 4.5h15v15h-15z',
    'M4.5 9.5h15M9.5 9.5v10',
  ]);
  static const borderStyle = InkIconData([
    'M4.5 4.5h15v15h-15z',
    'M7 7h10v10H7z',
  ]);
  static const hyperlinkAdd = InkIconData([
    'M10 14a4 4 0 0 0 5.7 0l3-3a4 4 0 0 0-5.7-5.7l-1.5 1.5',
    'M14 10a4 4 0 0 0-5.7 0l-3 3a4 4 0 0 0 5.7 5.7l1.5-1.5',
  ]);
  static const hyperlinkRemove = InkIconData([
    'M10 14a4 4 0 0 0 5.7 0l3-3a4 4 0 0 0-5.7-5.7l-1.5 1.5',
    'M14 10a4 4 0 0 0-5.7 0l-3 3a4 4 0 0 0 5.7 5.7l1.5-1.5M4.5 4.5l15 15',
  ]);
  static const urlDetect = InkIconData([
    'M10 14a4 4 0 0 0 5.7 0l3-3a4 4 0 0 0-5.7-5.7l-1.5 1.5',
    'M14 10a4 4 0 0 0-5.7 0l-3 3a4 4 0 0 0 5.7 5.7l1.5-1.5M8 8l2 2 3.5-3.5',
  ]);
  static const attachFile = InkIconData([
    'M19 12.5l-7.5 7.5a5 5 0 0 1-7-7l8-8a3.3 3.3 0 0 1 4.7 4.7l-8 8a1.7 1.7 0 0 1-2.4-2.4l7-7',
  ]);
  static const extractFile = InkIconData([
    'M5 14v5.5h14V14',
    'M12 4v10M8.5 10.5L12 14l3.5-3.5',
  ]);
  static const replaceIcon = InkIconData([
    'M6 4h8l4 4v12H6z',
    'M14 4v4h4M9 12h6M9 15.5h4',
  ]);
  static const ocgShow = InkIconData([
    'M12 4.5l8 4-8 4-8-4z',
    'M4.5 12.5l7.5 3.7 7.5-3.7M4.5 16.5l7.5 3.7 7.5-3.7M9.5 12l2 2 3.5-3.5',
  ]);
  static const ocgHide = InkIconData([
    'M12 4.5l8 4-8 4-8-4z',
    'M4.5 12.5l7.5 3.7 7.5-3.7M4.5 16.5l7.5 3.7 7.5-3.7M4.5 4.5l15 15',
  ]);
  static const ocgRename = InkIconData([
    'M12 4.5l8 4-8 4-8-4z',
    'M4.5 12.5l7.5 3.7 7.5-3.7M4.5 16.5l7.5 3.7 7.5-3.7M15.5 15.5l3.5 3.5',
  ]);
  static const ocgDelete = InkIconData([
    'M12 4.5l8 4-8 4-8-4z',
    'M4.5 12.5l7.5 3.7 7.5-3.7M4.5 16.5l7.5 3.7 7.5-3.7M5 6.5h14M9.5 6.5V4.5h5v2',
  ]);
  static const ocgFlatten = InkIconData([
    'M12 4.5l8 4-8 4-8-4z',
    'M4.5 12.5l7.5 3.7 7.5-3.7M12 19.5v-6',
  ]);
  static const ocgExport = InkIconData([
    'M12 4.5l8 4-8 4-8-4z',
    'M4.5 12.5l7.5 3.7 7.5-3.7M4.5 16.5l7.5 3.7 7.5-3.7M12 4v10M8.5 10.5L12 14l3.5-3.5',
  ]);
  static const sessionRestore = InkIconData([
    'M5 12a7 7 0 1 0 2-4.9',
    'M5 4.5V8h3.5M12 8.5V12l3 1.8',
  ]);
  static const fillField = InkIconData([
    'M4.5 5.5h15v13h-15z',
    'M7.5 9h9M7.5 12.5h9M7.5 16h5',
  ]);
  static const createField = InkIconData([
    'M4.5 5.5h15v13h-15z',
    'M7.5 9h9M7.5 12.5h9M12 14.5v4M10 16.5h4',
  ]);
  static const validation = InkIconData([
    'M4.5 5.5h15v13h-15z',
    'M7.5 9h9M7.5 12.5h9M9.5 16l2 2 3.5-3.5',
  ]);
  static const calculation = InkIconData([
    'M7 5.5h10M12 5.5v13M9.5 18.5h5',
    'M5 12h.01M19 12h.01',
  ]);
  static const flattenForms = InkIconData([
    'M4.5 5.5h15v13h-15z',
    'M7.5 9h9M7.5 12.5h9M12 19.5v-6',
  ]);
  static const exportData = InkIconData([
    'M5 14v5.5h14V14',
    'M12 4v10M8.5 10.5L12 14l3.5-3.5',
  ]);
  static const importData = InkIconData([
    'M5 14v5.5h14V14',
    'M12 14V4M8.5 7.5L12 4l3.5 3.5',
  ]);
  static const autodetectFields = InkIconData([
    'M4.5 8V4.5H8M16 4.5h3.5V8M19.5 16v3.5H16M8 19.5H4.5V16',
    'M8 8h8v8H8z',
  ]);
  static const reusableSignature = InkIconData([
    'M5 19c4-1 3-6 7-8s5-2 7-5',
    'M14 4.5l5.5 5.5M5 19h14M9.5 12l2 2 3.5-3.5',
  ]);
  static const imagesToPdf = InkIconData([
    'M6 4h8l4 4v12H6z',
    'M14 4v4h4M9 16l2.5-2.5 2 2 1.5-1.5 2 2',
  ]);
  static const textToPdf = InkIconData([
    'M6 4h8l4 4v12H6z',
    'M14 4v4h4M9 11h6M9 14.5h6',
  ]);
  static const docxToPdf = InkIconData([
    'M6 4h8l4 4v12H6z',
    'M14 4v4h4M9 11h6M9 14.5h6',
  ]);
  static const xlsxToPdf = InkIconData([
    'M6 4h8l4 4v12H6z',
    'M14 4v4h4M9 11h6M9 14.5h6',
  ]);
  static const pptxToPdf = InkIconData([
    'M6 4h8l4 4v12H6z',
    'M14 4v4h4M9 11h6M9 14.5h6',
  ]);
  static const scanToPdf = InkIconData([
    'M6 4h8l4 4v12H6z',
    'M14 4v4h4M9 11h6M9 14.5h6',
  ]);
  static const clipboardToPdf = InkIconData([
    'M9 9.5h10.5V19H9z',
    'M5 14.5H4.5v-10H15v.5',
  ]);
  static const shareToPdf = InkIconData([
    'M12 4v11',
    'M8.5 7.5L12 4l3.5 3.5',
    'M5 12v7.5h14V12',
  ]);
  static const webToPdf = InkIconData([
    'M12 4.5a7.5 7.5 0 1 0 0 15 7.5 7.5 0 0 0 0-15z',
    'M4.5 12h15M12 4.5c-4.5 5-4.5 10 0 15 4.5-5 4.5-10 0-15z',
  ]);
  static const driveToPdf = InkIconData([
    'M12 4.5l7 12H5z',
    'M12 9.5v4M12 16h.01',
  ]);
  static const stationeryPdf = InkIconData([
    'M6 4.5h12V19H6z',
    'M9 8h6M9 11.5h6M9 15h4',
  ]);
  static const templatePdf = InkIconData([
    'M4.5 5.5h15v13h-15z',
    'M4.5 9.5h15M9.5 9.5v9',
  ]);
  static const pdfToImages = InkIconData([
    'M6 4h8l4 4v12H6z',
    'M14 4v4h4M9 16l2.5-2.5 2 2 1.5-1.5 2 2',
  ]);
  static const pdfToText = InkIconData([
    'M6 4h8l4 4v12H6z',
    'M14 4v4h4M9 11h6M9 14.5h6',
  ]);
  static const pdfToMarkdown = InkIconData([
    'M6 4h8l4 4v12H6z',
    'M14 4v4h4M9 11h6M9 14.5h6',
  ]);
  static const pdfToHtml = InkIconData([
    'M6 4h8l4 4v12H6z',
    'M14 4v4h4M9 11h6M9 14.5h6',
  ]);
  static const pdfToCsv = InkIconData([
    'M6 4h8l4 4v12H6z',
    'M14 4v4h4M9 11h6M9 14.5h6',
  ]);
  static const pdfToDocx = InkIconData([
    'M6 4h8l4 4v12H6z',
    'M14 4v4h4M9 11h6M9 14.5h6',
  ]);
  static const pdfToXlsx = InkIconData([
    'M6 4h8l4 4v12H6z',
    'M14 4v4h4M9 11h6M9 14.5h6',
  ]);
  static const pdfToPptx = InkIconData([
    'M6 4h8l4 4v12H6z',
    'M14 4v4h4M9 11h6M9 14.5h6',
  ]);
  static const pdfToEpub = InkIconData([
    'M6 4.5h11v15H6z',
    'M6 4.5c2-1 4-1 6 0v15c-2-1-4-1-6 0zM12 4.5c2-1 4-1 6 0',
  ]);
  static const pdfToJson = InkIconData([
    'M8 5.5c-2 0-2.5 1.5-2.5 3.5v2c0 1.5-.5 2.5-2 3 1.5.5 2 1.5 2 3v2c0 2 .5 3.5 2.5 3.5',
    'M16 5.5c2 0 2.5 1.5 2.5 3.5v2c0 1.5.5 2.5 2 3-1.5.5-2 1.5-2 3v2c0 2-.5 3.5-2.5 3.5',
  ]);
  static const pdfToSvg = InkIconData([
    'M6 4h8l4 4v12H6z',
    'M14 4v4h4M12 10l2 3-2 3-2-3z',
  ]);
  static const extractImages = InkIconData([
    'M5 14v5.5h14V14',
    'M12 4v10M8.5 10.5L12 14l3.5-3.5M9 16l2.5-2.5 2 2 1.5-1.5 2 2',
  ]);
  static const extractFonts = InkIconData([
    'M5 14v5.5h14V14',
    'M12 4v10M8.5 10.5L12 14l3.5-3.5M5 18.5L9.5 5.5 14 18.5',
  ]);
  static const extractAttachments = InkIconData([
    'M5 14v5.5h14V14',
    'M12 4v10M8.5 10.5L12 14l3.5-3.5M19 12.5l-7.5 7.5a5 5 0 0 1-7-7l8-8a3.3 3.3 0 0 1 4.7 4.7l-8 8a1.7 1.7 0 0 1-2.4-2.4l7-7',
  ]);
  static const extractLinks = InkIconData([
    'M5 14v5.5h14V14',
    'M12 4v10M8.5 10.5L12 14l3.5-3.5M10 14a4 4 0 0 0 5.7 0l3-3a4 4 0 0 0-5.7-5.7l-1.5 1.5',
  ]);
  static const extractBookmarks = InkIconData([
    'M5 14v5.5h14V14',
    'M12 4v10M8.5 10.5L12 14l3.5-3.5M7 4.5h10V19.5L12 16l-5 3.5z',
  ]);
  static const textRegion = InkIconData([
    'M4.5 8V4.5H8M16 4.5h3.5V8M19.5 16v3.5H16M8 19.5H4.5V16',
    'M8 8h8v8H8zM10.5 12h3',
  ]);
  static const searchableCompanion = InkIconData([
    'M6 4h8l4 4v12H6z',
    'M14 4v4h4M9 11h6M9 14.5h6M9.5 16.5l2 2 3.5-3.5',
  ]);
  static const tesseract = InkIconData([
    'M4.5 8V4.5H8M16 4.5h3.5V8M19.5 16v3.5H16M8 19.5H4.5V16',
    'M7.5 12h9M7.5 15h6',
  ]);
  static const ocrPages = InkIconData([
    'M6 4h8l4 4v12H6z',
    'M14 4v4h4M9 11h6M9 14.5h6M9.5 16.5l2 2 3.5-3.5',
  ]);
  static const ocrConfidence = InkIconData([
    'M4.5 8V4.5H8M16 4.5h3.5V8M19.5 16v3.5H16M8 19.5H4.5V16',
    'M7.5 12h9M7.5 15h6M9.5 16.5l2 2 3.5-3.5',
  ]);
  static const ocrPreview = InkIconData([
    'M4.5 5.5h15v13h-15z',
    'M4.5 15.5l4.5-4 3.5 3 3-2.5 4 3.5M7.5 12h9M7.5 15h6',
  ]);
  static const edgeDetect = InkIconData([
    'M4.5 8V4.5H8M16 4.5h3.5V8M19.5 16v3.5H16M8 19.5H4.5V16',
    'M7 7l3 3M17 7l-3 3M7 17l3-3M17 17l-3-3',
  ]);
  static const perspective = InkIconData([
    'M6 6l12 2-2 12H4z',
    'M6 6l2 2M18 8l-2 2M16 20l-2-2M4 20l2-2',
  ]);
  static const shadowRemove = InkIconData([
    'M4.5 5.5h15v13h-15z',
    'M4.5 15.5l4.5-4 3.5 3 3-2.5 4 3.5M4.5 4.5l15 15',
  ]);
  static const colorModes = InkIconData([
    'M12 4.5a7.5 7.5 0 1 0 0 15c1.5 0 2-1 2-2s-1-1.5-1-2.5 1-1.5 2.5-1.5H17a5 5 0 0 0 5-5c0-4.4-4.5-7.5-10-7.5z',
    'M8 10h.01M12 8h.01M16 10h.01',
  ]);
  static const autoCapture = InkIconData([
    'M4.5 8h3l2-2.5h5l2 2.5h3V19h-15z',
    'M12 15.5a3.2 3.2 0 1 0 0-6.4 3.2 3.2 0 0 0 0 6.4zM4.5 4.5l15 15',
  ]);
  static const batchSplit = InkIconData([
    'M12 4.5v15',
    'M12 8L6 5.5M12 8l6-2.5M12 16l-6 2.5M12 16l6 2.5',
  ]);
  static const blankRemove = InkIconData([
    'M6 4h8l4 4v12H6z',
    'M14 4v4h4M4.5 4.5l15 15',
  ]);
  static const pageCrop = InkIconData([
    'M6 4h8l4 4v12H6z',
    'M14 4v4h4M6 6V3.5h12V6M6 6v12h12M6 6h12',
  ]);
  static const pageRotate = InkIconData([
    'M6 4h8l4 4v12H6z',
    'M14 4v4h4M19 12a7 7 0 1 1-2-4.9M19 4.5v3.5h-3.5',
  ]);
  static const pageReorder = InkIconData([
    'M6 4h8l4 4v12H6z',
    'M14 4v4h4M8 5.5h10M8 12h10M8 18.5h10',
  ]);
  static const galleryImport = InkIconData([
    'M4.5 5.5h15v13h-15z',
    'M4.5 15.5l4.5-4 3.5 3 3-2.5 4 3.5M8.5 8.5h.01M12 4v10M8.5 10.5L12 14l3.5-3.5',
  ]);
  static const idPreset = InkIconData([
    'M4.5 6.5h15v11h-15z',
    'M8 10a2 2 0 1 0 0 4 2 2 0 0 0 0-4zM6.5 16.5c.5-1.5 1.5-2 3-2s2.5.5 3 2M14 10h3.5M14 13.5h3.5',
  ]);
  static const passportPreset = InkIconData([
    'M6 4.5h11v15H6z',
    'M6 4.5c2-1 4-1 6 0v15c-2-1-4-1-6 0zM12 4.5c2-1 4-1 6 0M9 10a2 2 0 1 0 0 4 2 2 0 0 0 0-4z',
  ]);
  static const receiptPreset = InkIconData([
    'M6 4.5h12v15l-2-1.5-2 1.5-2-1.5-2 1.5-2-1.5z',
    'M9 8h6M9 11.5h6M9 15h4',
  ]);
  static const signaturePaper = InkIconData([
    'M5 19c4-1 3-6 7-8s5-2 7-5',
    'M14 4.5l5.5 5.5M5 19h14M4.5 4.5l15 15',
  ]);
  static const batchEnhance = InkIconData([
    'M6 4.5h12v15H6z',
    'M9 8h6M9 11.5h6M9 15h4M9.5 16.5l2 2 3.5-3.5',
  ]);
  static const textDiff = InkIconData([
    'M12 4.5v15',
    'M5 6.5h5v11H5zM14 6.5h5v11h-5z',
  ]);
  static const visualOverlay = InkIconData([
    'M12 4.5l8 4-8 4-8-4z',
    'M4.5 12.5l7.5 3.7 7.5-3.7M4.5 16.5l7.5 3.7 7.5-3.7',
  ]);
  static const syncScroll = InkIconData([
    'M5 8h12M14 5l3 3-3 3M19 16H7M10 13l-3 3 3 3',
  ]);
  static const changeList = InkIconData([
    'M6 4.5h12V19H6z',
    'M9 8.5h6M9 12h4M9 15.5h5',
  ]);
  static const reportExport = InkIconData([
    'M5 14v5.5h14V14',
    'M12 4v10M8.5 10.5L12 14l3.5-3.5',
  ]);
  static const pageCompare = InkIconData([
    'M12 4.5v15',
    'M5 6.5h5v11H5zM14 6.5h5v11h-5z',
  ]);
  static const hashDup = InkIconData([
    'M9 9.5h10.5V19H9z',
    'M5 14.5H4.5v-10H15v.5M11 13l2 2 3.5-3.5',
  ]);
  static const recipeChain = InkIconData([
    'M5 6.5h14M5 12h14M5 17.5h9',
    'M17.5 15.5l2 2-2 2',
  ]);
  static const recipeRun = InkIconData([
    'M5 6.5h14M5 12h14M5 17.5h9',
    'M8 15.5l11 6.5-11 6.5z',
  ]);
  static const recipeCancel = InkIconData([
    'M5 6.5h14M5 12h14M5 17.5h9',
    'M6 6l12 12M18 6L6 18',
  ]);
  static const batchQueue = InkIconData([
    'M6 4.5h12v15H6z',
    'M9 8h6M9 11.5h6M9 15h4',
  ]);
  static const batchRetry = InkIconData([
    'M5 12a7 7 0 1 0 2-4.9',
    'M5 4.5V8h3.5M12 8.5V12l3 1.8',
  ]);
  static const batchSummary = InkIconData([
    'M6 4.5h12V19H6z',
    'M9 8.5h6M9 12h4M9 15.5h5M9.5 16.5l2 2 3.5-3.5',
  ]);
  static const presetSave = InkIconData([
    'M7 4.5h10V19.5L12 16l-5 3.5z',
    'M9.5 10l2 2 3.5-3.5',
  ]);
  static const quickAction = InkIconData([
    'M13 4.5L6 13h4.5L9.5 19.5 18 11h-4.5z',
  ]);
  static const widgetAdd = InkIconData([
    'M4.5 4.5h6.5v6.5H4.5zM13 4.5h6.5v6.5H13zM4.5 13h6.5v6.5H4.5zM13 13h3v3h-3z',
  ]);
  static const openWith = InkIconData([
    'M9.5 5H5v14h14v-4.5',
    'M13.5 5H19v5.5M19 5l-7.5 7.5',
  ]);
  static const settingsJson = InkIconData([
    'M12 15.2a3.2 3.2 0 1 0 0-6.4 3.2 3.2 0 0 0 0 6.4z',
    'M12 4.5v2.4M12 17.1v2.4M4.5 12h2.4M17.1 12h2.4M8 8l2 2 3.5-3.5',
  ]);
  static const noLimits = InkIconData([
    'M12 4.5a7.5 7.5 0 1 0 0 15 7.5 7.5 0 0 0 0-15z',
    'M8.5 12.5l2.5 2.5 4.5-5',
  ]);
  static const keyboardNav = InkIconData([
    'M4.5 7h15v10h-15z',
    'M7.5 10h.01M11 10h.01M14.5 10h.01M7.5 13.5h.01M16.5 13.5h.01M9.5 13.5h5',
  ]);
  static const stylus = InkIconData([
    'M5 19l1-4L16.5 4.5a2.1 2.1 0 0 1 3 3L9 18z',
    'M4.5 21h15',
  ]);
  static const talkback = InkIconData([
    'M12 4.5a7.5 7.5 0 1 0 0 15 7.5 7.5 0 0 0 0-15z',
    'M9.5 9.5A2.6 2.6 0 0 1 12 7.5c1.4 0 2.5 1 2.5 2.2 0 1.7-2.4 2-2.4 3.6M12 16.8h.01',
  ]);
  static const focusOrder = InkIconData([
    'M5 6.5h14M5 12h14M5 17.5h14',
    'M16 4.5l3 2-3 2M16 10.5l3 2-3 2M16 15.5l3 2-3 2',
  ]);
  static const targets48 = InkIconData([
    'M12 19.5a7.5 7.5 0 1 0 0-15 7.5 7.5 0 0 0 0 15z',
    'M12 16a4 4 0 1 0 0-8 4 4 0 0 0 0 8zM12 12.5h.01',
  ]);
  static const contrastAA = InkIconData([
    'M12 4.5a7.5 7.5 0 1 0 0 15 7.5 7.5 0 0 0 0-15z',
    'M12 4.5v15a7.5 7.5 0 0 0 0-15z',
  ]);
  static const text200 = InkIconData([
    'M5 6.5h14M12 6.5v12M9.5 18.5h5',
    'M5 12h.01M19 12h.01',
  ]);
  static const reducedMotion = InkIconData([
    'M12 4.5a7.5 7.5 0 1 0 0 15 7.5 7.5 0 0 0 0-15z',
    'M12 8v4.2l3 1.8M4.5 4.5l15 15',
  ]);
  static const helpSearch = InkIconData([
    'M10.5 5a5.5 5.5 0 1 0 0 11 5.5 5.5 0 0 0 0-11z',
    'M14.8 14.8L19.5 19.5M9.5 9.5A2.6 2.6 0 0 1 12 7.5c1.4 0 2.5 1 2.5 2.2 0 1.7-2.4 2-2.4 3.6',
  ]);
  static const changelogView = InkIconData([
    'M6 4.5h12V19H6z',
    'M9 8.5h6M9 12h6M9 15.5h3.5',
  ]);
  static const feedbackMail = InkIconData([
    'M4.5 6h15v12h-15z',
    'M4.5 7l7.5 6 7.5-6',
  ]);
  static const onboardingFlow = InkIconData([
    'M12 4.5l1.8 4.7 4.7 1.8-4.7 1.8L12 17.5l-1.8-4.7L5.5 11l4.7-1.8z',
  ]);
  static const firstSuccess = InkIconData([
    'M12 4.5a7.5 7.5 0 1 0 0 15 7.5 7.5 0 0 0 0-15z',
    'M8.5 12.5l2.5 2.5 4.5-5',
  ]);
  static const translateSel = InkIconData([
    'M5 6.5h9M9.5 4.5v2c0 4-2 7.5-4.5 9.5M7 9c1 3 3.5 5.5 6.5 6.5',
    'M14 19.5l3.5-8 3.5 8M15.5 16h4',
  ]);
  static const dictionaryLookup = InkIconData([
    'M6 4.5h11v15H6z',
    'M6 4.5c2-1 4-1 6 0v15c-2-1-4-1-6 0zM12 4.5c2-1 4-1 6 0M9.5 10l2 2 3.5-3.5',
  ]);
  static const urlFallback = InkIconData([
    'M12 4.5a7.5 7.5 0 1 0 0 15 7.5 7.5 0 0 0 0-15z',
    'M4.5 12h15M12 4.5c-4.5 5-4.5 10 0 15 4.5-5 4.5-10 0-15zM9.5 5H5v14h14v-4.5',
  ]);
  static const langDetect = InkIconData([
    'M5 6.5h9M9.5 4.5v2c0 4-2 7.5-4.5 9.5M7 9c1 3 3.5 5.5 6.5 6.5',
    'M14 19.5l3.5-8 3.5 8M15.5 16h4',
  ]);
  static const fontDiscover = InkIconData([
    'M5 18.5L9.5 5.5 14 18.5M6.8 14h5.4',
    'M16 4.5l1.8 4.7 4.7 1.8-4.7 1.8L16 17.5l-1.8-4.7L9.5 11l4.7-1.8z',
  ]);
  static const convertFallback = InkIconData([
    'M5 8h12M14 5l3 3-3 3M19 16H7M10 13l-3 3 3 3',
  ]);
  static const holidayCal = InkIconData([
    'M4.5 6h15v13.5h-15z',
    'M4.5 9.5h15M8 4.5v3M16 4.5v3M9 13.5l2 2 3.5-3.5',
  ]);
  static const qrFallback = InkIconData([
    'M4.5 4.5h6v6h-6zM13.5 4.5h6v6h-6zM4.5 13.5h6v6h-6z',
    'M13.5 13.5h2.5v2.5h-2.5zM17 17h2.5v2.5H17z',
  ]);
  static const onlineLabel = InkIconData([
    'M5 10a10 10 0 0 1 14 0M8 13.5a6 6 0 0 1 8 0M10.8 16.8a2.5 2.5 0 0 1 2.4 0',
    'M12 19.5h.01',
  ]);
  static const offlineDegrade = InkIconData([
    'M5 10a10 10 0 0 1 14 0M8 13.5a6 6 0 0 1 8 0M10.8 16.8a2.5 2.5 0 0 1 2.4 0',
    'M12 19.5h.01M4.5 4.5l15 15',
  ]);
}

/// Stroke-based icon painter.
class InkIcon extends StatelessWidget {
  const InkIcon(this.data, {super.key, this.size = 24, this.color, this.strokeWidth = Ink.stroke});

  final InkIconData data;
  final double size;
  final Color? color;
  final double strokeWidth;

  @override
  Widget build(BuildContext context) {
    final c = color ?? Theme.of(context).colorScheme.onSurface;
    return SizedBox(
      width: size,
      height: size,
      child: CustomPaint(painter: _InkPainter(data, c, strokeWidth)),
    );
  }
}

class _InkPainter extends CustomPainter {
  _InkPainter(this.data, this.color, this.strokeWidth);

  final InkIconData data;
  final Color color;
  final double strokeWidth;

  @override
  void paint(Canvas canvas, Size size) {
    final s = size.shortestSide / 24;
    canvas.save();
    canvas.scale(s, s);
    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;
    for (final d in data.paths) {
      canvas.drawPath(_parse(d), paint);
    }
    canvas.restore();
  }

  /// Minimal SVG path parser: M, L, H, V, C, Q, Z and implicit lineto.
  static Path _parse(String d) {
    final path = Path();
    final tokens = d.replaceAll(',', ' ').split(RegExp(r'\s+')).where((t) => t.isNotEmpty).toList();
    var i = 0;
    var cmd = '';
    var cx = 0.0, cy = 0.0;
    var sx = 0.0, sy = 0.0;
    double num() => double.parse(tokens[i++]);
    while (i < tokens.length) {
      final t = tokens[i];
      if (RegExp(r'^[MLHVCSQZmlhvcsqz]$').hasMatch(t)) {
        cmd = t;
        i++;
        if (cmd == 'Z' || cmd == 'z') {
          path.close();
          cx = sx;
          cy = sy;
          continue;
        }
      }
      switch (cmd) {
        case 'M':
          cx = num(); cy = num();
          sx = cx; sy = cy;
          path.moveTo(cx, cy);
          cmd = 'L';
          break;
        case 'm':
          cx += num(); cy += num();
          sx = cx; sy = cy;
          path.moveTo(cx, cy);
          cmd = 'l';
          break;
        case 'L':
          cx = num(); cy = num();
          path.lineTo(cx, cy);
          break;
        case 'l':
          cx += num(); cy += num();
          path.lineTo(cx, cy);
          break;
        case 'H':
          cx = num();
          path.lineTo(cx, cy);
          break;
        case 'h':
          cx += num();
          path.lineTo(cx, cy);
          break;
        case 'V':
          cy = num();
          path.lineTo(cx, cy);
          break;
        case 'v':
          cy += num();
          path.lineTo(cx, cy);
          break;
        case 'C':
          final x1 = num(), y1 = num(), x2 = num(), y2 = num();
          cx = num(); cy = num();
          path.cubicTo(x1, y1, x2, y2, cx, cy);
          break;
        case 'c':
          final x1 = cx + num(), y1 = cy + num(), x2 = cx + num(), y2 = cy + num();
          cx += num(); cy += num();
          path.cubicTo(x1, y1, x2, y2, cx, cy);
          break;
        case 'Q':
          final x1 = num(), y1 = num();
          cx = num(); cy = num();
          path.quadraticBezierTo(x1, y1, cx, cy);
          break;
        case 'q':
          final x1 = cx + num(), y1 = cy + num();
          cx += num(); cy += num();
          path.quadraticBezierTo(x1, y1, cx, cy);
          break;
        case 'S':
          final x2 = num(), y2 = num();
          cx = num(); cy = num();
          path.cubicTo(cx, cy, x2, y2, cx, cy);
          break;
        case 's':
          final x2 = cx + num(), y2 = cy + num();
          cx += num(); cy += num();
          path.cubicTo(cx, cy, x2, y2, cx, cy);
          break;
        default:
          i++;
      }
    }
    return path;
  }

  @override
  bool shouldRepaint(_InkPainter old) =>
      old.data != data || old.color != color || old.strokeWidth != strokeWidth;
}
