use std/assert

export def "test part" [part: closure]: table -> nothing {
  for it in ($in | enumerate) {
    let log_line = {|t|
      [
        $"├✔️ (ansi green)Test case ($it.index + 1):"
        $"⏱️(ansi bo)(ansi u)(if $t > 5sec { ansi red } else { ansi green })"
        $"($t)(ansi reset)(if $t > 5sec { '🥲' })"
      ] | str join
    }
    if $it.item.build? != null { run-external ...$it.item.build }
    let result = timeit -o { $it.item.input | do $part $it.item.param? }
    try {
      assert equal $result.output $it.item.expected
    } catch {|err|
      cleanup $it
      error make $err
    }
    cleanup $it
    $result.time | print (do $log_line $in)
  }
}

def cleanup [test: record] {
  if $test.item.bin? != null { rm $test.item.bin }
}
