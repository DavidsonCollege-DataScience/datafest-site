#show: doc => flyer(
$if(title)$
  title: [$title$],
$endif$
$if(subtitle)$
  subtitle: [$subtitle$],
$endif$
$if(kicker)$
  kicker: [$kicker$],
$endif$
$if(event-dates)$
  event-dates: [$event-dates$],
$endif$
$if(hero-image)$
  hero-image: "$hero-image$",
$endif$
$if(hero-alt)$
  hero-alt: "$hero-alt$",
$endif$
  doc,
)
