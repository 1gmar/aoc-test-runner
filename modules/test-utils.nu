use std/assert

export def "test part" [part: closure]: table<input: string, expected: int> -> nothing {
  for it in ($in | enumerate) {
    let log_line = {|t|
      [
        $"├✔️ (ansi green)Test case ($it.index + 1):"
        $"⏱️(ansi bo)(ansi u)(if $t > 5sec { ansi red } else { ansi green })"
        $"($t)(ansi reset)(if $t > 5sec { '🥲' })"
      ] | str join
    }
    let build_required = $it.item.build? != null
    if $build_required { run-external ...$it.item.build }
    let result = timeit -o { $it.item.input | do $part $it.item.param? }
    assert equal $result.output $it.item.expected
    if $build_required { rm exe }
    $result.time | print (do $log_line $in)
  }
}
