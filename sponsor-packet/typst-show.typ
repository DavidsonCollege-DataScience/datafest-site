#show: doc => packet(
$if(title)$
  title: [$title$],
$endif$
$if(subtitle)$
  subtitle: [$subtitle$],
$endif$
$if(event-dates)$
  event-dates: [$event-dates$],
$endif$
$if(cover-image)$
  cover-image: "$cover-image$",
$endif$
  doc,
)
