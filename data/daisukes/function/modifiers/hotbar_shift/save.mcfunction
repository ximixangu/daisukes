# Records what we did (to undo it later) and keeps S's item aside
$data modify storage daisukes:shift p."$(u)" set value {s:$(s),t:$(t)}
$data modify storage daisukes:shift p."$(u)".item set from storage daisukes:shift a
