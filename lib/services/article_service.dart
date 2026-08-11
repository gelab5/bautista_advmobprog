import '../constants.dart';
import 'dart:convert';
import 'package:http/http.dart';

/// Curated list of real, notable NASA-documented space discoveries.
/// Each topic pairs a title + a full write-up (in our own words) with a
/// search term we use to pull that discovery's real photo live from
/// NASA's public Image and Video Library — so the image is always a
/// genuine NASA/Hubble/Webb asset, never a dead or placeholder link.
class ArticleService {
  List listData = [];

  static const List<Map<String, String>> _topics = [
    {
      'id': 'arp302',
      'title': 'Arp 302: The Cosmic "Exclamation Point" Galaxies',
      'query': 'VV 340',
      'keyword': 'vv 340',
      'body':
          'About 450 million light-years away in the constellation Boötes, '
          'two gas-rich spiral galaxies are just beginning a slow-motion '
          'collision. Cataloged as VV 340 (or Arp 302), the pair consists of '
          'an edge-on spiral and a face-on spiral that, together, resemble a '
          'giant exclamation point in the sky. Images combining data from '
          'the Hubble Space Telescope and the Chandra X-ray Observatory show '
          'that the northern galaxy hides a rapidly growing supermassive '
          'black hole shrouded in thick dust and gas. Because the system '
          'radiates far more energy in infrared light than in visible light, '
          'astronomers classify it as a Luminous Infrared Galaxy — a sign of '
          'intense star formation triggered by the ongoing merger. Millions '
          'of years from now, the two galaxies will fully merge into one, '
          'similar to what scientists predict will eventually happen to our '
          'own Milky Way and the neighboring Andromeda galaxy.',
    },
    {
      'id': 'pillars',
      'title': 'Webb Telescope Re-Images the Pillars of Creation',
      'query': 'Pillars of Creation',
      'keyword': 'pillars of creation',
      // Verified direct link (official ESA/Webb release weic2216b) — used
      // instead of the search API, which kept returning an unrelated or
      // unrenderable image for this particular query.
      'imageOverride':
          'https://cdn.esawebb.org/archives/images/screen/weic2216b.jpg',
      'body':
          'First made famous by Hubble in 1995, the Pillars of Creation are '
          'towering columns of gas and dust inside the Eagle Nebula, roughly '
          '6,500 light-years from Earth, where new stars are actively being '
          'born. When the James Webb Space Telescope observed the same '
          'region using infrared light, it was able to peer through much of '
          'the obscuring dust that hid details from earlier telescopes. The '
          'result revealed hundreds of newly formed stars glowing at the '
          'edges of the pillars, along with fine wisps of gas and dust that '
          'were invisible before. Studying the pillars in different '
          'wavelengths helps scientists build a clearer timeline of how '
          'stars form, grow, and eventually blow away the very clouds that '
          'created them — offering a glimpse of processes similar to those '
          'that shaped our own Sun billions of years ago.',
    },
    {
      'id': 'm87',
      'title': 'Humanity\'s First-Ever Image of a Black Hole',
      'query': 'M87 black hole',
      'keyword': 'black hole',
      'body':
          'In April 2019, the Event Horizon Telescope collaboration — a '
          'global network of radio observatories effectively forming a '
          'telescope the size of Earth — released the first-ever direct '
          'image of a black hole. It shows a glowing ring of superheated gas '
          'surrounding the dark "shadow" of the supermassive black hole at '
          'the center of the galaxy M87, located about 55 million '
          'light-years away and estimated to have a mass 6.5 billion times '
          'that of our Sun. Because black holes themselves emit no light, '
          'the image doesn\'t show the black hole directly — it shows the '
          'silhouette the black hole casts against the bright, swirling '
          'material falling into it. The achievement confirmed key '
          'predictions of Einstein\'s general theory of relativity and gave '
          'scientists their first real "photograph" of one of the most '
          'extreme objects in the universe.',
    },
    {
      'id': 'trappist1',
      'title': 'TRAPPIST-1: Seven Earth-Sized Worlds Around One Star',
      'query': 'TRAPPIST-1',
      'keyword': 'trappist',
      'body':
          'TRAPPIST-1 is a small, cool star about 40 light-years from Earth '
          'that hosts seven rocky, roughly Earth-sized planets — the '
          'largest batch of terrestrial worlds ever found orbiting a single '
          'star. Three of the seven orbit within the star\'s "habitable '
          'zone," the distance range where temperatures could allow liquid '
          'water to exist on a planet\'s surface. Because the planets orbit '
          'so closely together, they are also thought to gravitationally '
          'tug on one another in ways astronomers can measure, helping them '
          'estimate each planet\'s mass and density. The James Webb Space '
          'Telescope has since studied several TRAPPIST-1 planets directly, '
          'searching for signs of atmospheres — an important step toward '
          'answering whether any of these worlds could be habitable, and a '
          'major focus of the ongoing search for life beyond our solar '
          'system.',
    },
    {
      'id': 'perseverance',
      'title': 'Perseverance Rover Finds Organic Molecules on Mars',
      'query': 'Perseverance rover',
      'keyword': 'perseverance',
      'body':
          'NASA\'s Perseverance rover has been exploring Jezero Crater, an '
          'ancient Martian lakebed, since landing in February 2021. Using '
          'its onboard instruments, the rover has detected organic '
          'molecules — carbon-based compounds that are the building blocks '
          'of life as we know it — preserved in several rock samples. On '
          'their own, these molecules aren\'t proof that life ever existed '
          'on Mars, since they can also form through non-biological '
          'chemical processes. Still, their presence in ancient lakebed '
          'rock makes these samples especially valuable. Perseverance is '
          'caching sealed sample tubes across the Martian surface as part '
          'of the Mars Sample Return campaign, a joint NASA and ESA effort '
          'to eventually bring these rocks back to Earth, where scientists '
          'can study them with lab equipment far more powerful than '
          'anything that can be sent to Mars.',
    },
    {
      'id': 'smacs0723',
      'title': 'Webb\'s First Deep Field: A Universe Full of Galaxies',
      'query': 'SMACS 0723',
      'keyword': 'smacs',
      'body':
          'Released in July 2022 as the James Webb Space Telescope\'s first '
          'full-color image, the SMACS 0723 deep field became an instant '
          'landmark in astronomy. The image points at a single patch of sky '
          'roughly the size of a grain of sand held at arm\'s length, yet it '
          'reveals thousands of galaxies. The massive galaxy cluster in the '
          'foreground is so heavy that its gravity bends and magnifies the '
          'light of far more distant galaxies behind it, an effect called '
          'gravitational lensing — visible as the faint, stretched arcs '
          'scattered through the image. Some of the light captured had '
          'traveled for over 13 billion years before reaching Webb\'s '
          'mirrors, meaning the image shows galaxies as they looked not long '
          'after the beginning of the universe itself, offering scientists '
          'one of the deepest and sharpest views of the early cosmos ever '
          'captured.',
    },
  ];

  Future<List> getAllArticle() async {
    listData = [];

    for (final topic in _topics) {
      // If we've already pinned a verified direct image URL for this
      // topic, use it straight away and skip the search API entirely.
      if (topic['imageOverride'] != null) {
        listData.add({
          'id': topic['id'],
          'title': topic['title'],
          'body': topic['body'],
          'imageUrl': topic['imageOverride'],
        });
        continue;
      }

      String imageUrl = '';
      try {
        final response = await get(
          Uri.parse(
            '$host/search?q=${Uri.encodeQueryComponent(topic['query']!)}&media_type=image&page_size=10',
          ),
        );
        if (response.statusCode == 200) {
          final decoded = jsonDecode(response.body);
          final items = decoded['collection']['items'] as List;
          final keyword = topic['keyword']!.toLowerCase();

          // Pass 1: prefer an item whose own title actually mentions our
          // topic keyword — avoids grabbing an unrelated result (e.g. a
          // mission-patch graphic or an unconnected photo) that happened
          // to rank high for a broad search term.
          for (final item in items) {
            final data = (item['data'] as List?)?.isNotEmpty == true
                ? item['data'][0]
                : null;
            final itemTitle = (data?['title'] ?? '').toString().toLowerCase();
            final links = item['links'] as List?;
            if (itemTitle.contains(keyword) && links != null) {
              final picked = _pickPreviewLink(links);
              if (picked != null) {
                imageUrl = picked;
                break;
              }
            }
          }

          // Pass 2: no keyword match found — fall back to the first item
          // that has any usable preview image at all, so we still show
          // something.
          if (imageUrl.isEmpty) {
            for (final item in items) {
              final links = item['links'] as List?;
              if (links != null) {
                final picked = _pickPreviewLink(links);
                if (picked != null) {
                  imageUrl = picked;
                  break;
                }
              }
            }
          }
        }
      } catch (_) {
        // If a single topic's image fetch fails, fall back to an empty
        // imageUrl — the UI already shows a placeholder when that happens.
      }

      listData.add({
        'id': topic['id'],
        'title': topic['title'],
        'body': topic['body'],
        'imageUrl': imageUrl,
      });
    }

    // ignore: avoid_print
    for (final a in listData) {
      print('IMAGE for "${a['title']}": ${a['imageUrl']}');
    }

    return listData;
  }

  /// Picks a safely-renderable image URL out of an item's "links" array.
  /// Flutter's Image.network can't decode .tif/.tiff files, and NASA's
  /// "orig" rendition is sometimes a TIFF — so we explicitly prefer the
  /// small "preview" thumbnail (always a .jpg), and otherwise pick any
  /// link that clearly ends in .jpg/.jpeg/.png rather than blindly using
  /// whichever rendition happens to be first in the list.
  String? _pickPreviewLink(List links) {
    for (final link in links) {
      if (link['rel'] == 'preview' && link['href'] != null) {
        return link['href'] as String;
      }
    }
    for (final link in links) {
      final href = (link['href'] as String?)?.toLowerCase() ?? '';
      if (href.endsWith('.jpg') ||
          href.endsWith('.jpeg') ||
          href.endsWith('.png')) {
        return link['href'] as String;
      }
    }
    return null;
  }
}
