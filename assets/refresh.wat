;; BariStoreTV: `refresh`. Refreshes the apps of every Apple TV paired with this module, one TV after the
;; other, and says what BariStore said of each. One TV that is off does not stop the others.
;;
;; Memory: the answer is built at 65536 and moved to 0 at the end. The devices' list is read at 262144, the answer
;; about one device at 196608. The table at 40960 has 12 bytes for a TV that has apps: where its id is, where its name
;; is, how long that is. Both stay as JSON wrote them, so they go into JSON again as they are.
(module
  (import "baristore" "call" (func $call (param i32 i32 i32 i32) (result i32)))
  (import "baristore" "take" (func $take (param i32 i32) (result i32)))
  (memory (export "memory") 16 16)
  (global $out (mut i32) (i32.const 65536))
  (global $left (mut i32) (i32.const 1900))     ;; characters: BariStore takes 2000
  (global $tvs (mut i32) (i32.const 0))         ;; how many are paired
  (global $rows (mut i32) (i32.const 0))        ;; how many of them have apps
  (data (i32.const 32768) "{\"op\":\"devices\"}")
  (data (i32.const 32800) "{\"op\":\"device_refresh\",\"device\":\"................\"}")
  (data (i32.const 32864) "{\"message\":\"")
  (data (i32.const 32880) "Pair an Apple TV in a module's settings first.")
  (data (i32.const 32944) "No apps to refresh.")

  (func $byte (param $b i32)
    (i32.store8 (global.get $out) (local.get $b))
    (global.set $out (i32.add (global.get $out) (i32.const 1))))

  (func $bytes (param $at i32) (param $size i32)
    (block $done
      (loop $next
        (br_if $done (i32.eqz (local.get $size)))
        (call $byte (i32.load8_u (local.get $at)))
        (local.set $at (i32.add (local.get $at) (i32.const 1)))
        (local.set $size (i32.sub (local.get $size) (i32.const 1)))
        (br $next))))

  ;; Whether $c is one of $from to $to.
  (func $in (param $c i32) (param $from i32) (param $to i32) (result i32)
    (i32.le_u (i32.sub (local.get $c) (local.get $from)) (i32.sub (local.get $to) (local.get $from))))

  ;; What becomes of a character: 0 it stays, 1 a space, 2 nothing. BariStore refuses an answer with one that is not
  ;; printable, and names of apps have such marks, as French has its own spaces.
  (func $kind (param $c i32) (result i32)
    (if (i32.or (i32.or (i32.or (i32.lt_u (local.get $c) (i32.const 32))
                                (call $in (local.get $c) (i32.const 0x7f) (i32.const 0xa0)))
                        (i32.or (call $in (local.get $c) (i32.const 0x2000) (i32.const 0x200a))
                                (call $in (local.get $c) (i32.const 0x2028) (i32.const 0x2029))))
                (i32.or (i32.or (i32.eq (local.get $c) (i32.const 0x202f)) (i32.eq (local.get $c) (i32.const 0x205f)))
                        (i32.or (i32.eq (local.get $c) (i32.const 0x3000)) (i32.eq (local.get $c) (i32.const 0x1680)))))
      (then (return (i32.const 1))))
    (if (i32.or (i32.or (i32.or (i32.eq (local.get $c) (i32.const 0xad))
                                (call $in (local.get $c) (i32.const 0x600) (i32.const 0x605)))
                        (i32.or (i32.eq (local.get $c) (i32.const 0x61c)) (i32.eq (local.get $c) (i32.const 0x6dd))))
                (i32.or (i32.or (i32.or (i32.eq (local.get $c) (i32.const 0x70f))
                                        (i32.eq (local.get $c) (i32.const 0x180e)))
                                (i32.or (call $in (local.get $c) (i32.const 0x200b) (i32.const 0x200f))
                                        (call $in (local.get $c) (i32.const 0x202a) (i32.const 0x202e))))
                        (i32.or (i32.or (call $in (local.get $c) (i32.const 0x2060) (i32.const 0x206f))
                                        (call $in (local.get $c) (i32.const 0xd800) (i32.const 0xf8ff)))
                                (i32.or (i32.or (i32.eq (local.get $c) (i32.const 0xfeff))
                                                (call $in (local.get $c) (i32.const 0xfff0) (i32.const 0xfffb)))
                                        (i32.ge_u (local.get $c) (i32.const 0xe0000))))))
      (then (return (i32.const 2))))
    (i32.const 0))

  ;; Adds text to the answer, whole characters only, until there is no room. $json: it is the inside of a JSON
  ;; string; else it is plain and is written as one.
  (func $text (param $at i32) (param $size i32) (param $json i32)
    (local $end i32) (local $c i32) (local $n i32) (local $i i32) (local $kind i32)
    (local.set $end (i32.add (local.get $at) (local.get $size)))
    (block $done
      (loop $next
        (br_if $done (i32.ge_u (local.get $at) (local.get $end)))
        (br_if $done (i32.eqz (global.get $left)))
        (local.set $c (i32.load8_u (local.get $at)))
        (local.set $n (i32.const 1))
        (local.set $kind (i32.const 3))
        (if (i32.eq (local.get $c) (i32.const 92))
          (then
            (if (local.get $json)
              (then
                ;; \" \\ \/ \n stay, any other is a control character.
                (local.set $c (i32.load8_u offset=1 (local.get $at)))
                (local.set $n (i32.const 2))
                (if (i32.eqz (i32.or (i32.or (i32.eq (local.get $c) (i32.const 34)) (i32.eq (local.get $c) (i32.const 92)))
                                     (i32.or (i32.eq (local.get $c) (i32.const 47)) (i32.eq (local.get $c) (i32.const 110)))))
                  (then
                    (local.set $kind (i32.const 1))
                    (if (i32.eq (local.get $c) (i32.const 117)) (then (local.set $n (i32.const 6)))))))
              (else (call $byte (i32.const 92)))))
          (else
            (if (i32.eq (local.get $c) (i32.const 34)) (then (call $byte (i32.const 92))))
            (if (i32.ge_u (local.get $c) (i32.const 0xc0))
              (then
                (local.set $n (i32.const 2))
                (if (i32.ge_u (local.get $c) (i32.const 0xe0)) (then (local.set $n (i32.const 3))))
                (if (i32.ge_u (local.get $c) (i32.const 0xf0)) (then (local.set $n (i32.const 4))))
                (br_if $done (i32.gt_u (i32.add (local.get $at) (local.get $n)) (local.get $end)))
                (local.set $c (i32.and (local.get $c) (i32.shr_u (i32.const 0x7f) (local.get $n))))
                (local.set $i (i32.const 1))
                (loop $more
                  (local.set $c (i32.or (i32.shl (local.get $c) (i32.const 6))
                                        (i32.and (i32.load8_u (i32.add (local.get $at) (local.get $i))) (i32.const 63))))
                  (local.set $i (i32.add (local.get $i) (i32.const 1)))
                  (br_if $more (i32.lt_u (local.get $i) (local.get $n))))))
            (local.set $kind (call $kind (local.get $c)))))
        (if (i32.eq (local.get $kind) (i32.const 1)) (then (call $byte (i32.const 32))))
        (if (i32.or (i32.eqz (local.get $kind)) (i32.eq (local.get $kind) (i32.const 3)))
          (then (call $bytes (local.get $at) (local.get $n))))
        (if (i32.ne (local.get $kind) (i32.const 2))
          (then (global.set $left (i32.sub (global.get $left) (i32.const 1)))))
        (local.set $at (i32.add (local.get $at) (local.get $n)))
        (br $next))))

  ;; Where the JSON string that begins at $at (after its quote) ends.
  (func $close (param $at i32) (param $end i32) (result i32) (local $c i32)
    (loop $next
      (if (i32.ge_u (local.get $at) (local.get $end)) (then (unreachable)))
      (local.set $c (i32.load8_u (local.get $at)))
      (if (i32.eq (local.get $c) (i32.const 34)) (then (return (local.get $at))))
      (local.set $at (i32.add (local.get $at) (i32.add (i32.const 1) (i32.eq (local.get $c) (i32.const 92)))))
      (br $next))
    (unreachable))

  ;; {"devices":[{"id","name","kind","apps":[{…}]}]} into the table: 3 deep is a device, 5 deep one of its apps.
  (func $read (param $at i32) (param $end i32)
    (local $c i32) (local $deep i32) (local $key i32) (local $to i32) (local $size i32)
    (local $id i32) (local $name i32) (local $long i32) (local $apps i32) (local $row i32)
    (block $done
      (loop $next
        (br_if $done (i32.ge_u (local.get $at) (local.get $end)))
        (local.set $c (i32.load8_u (local.get $at)))
        (local.set $at (i32.add (local.get $at) (i32.const 1)))
        (if (i32.eq (local.get $c) (i32.const 34))
          (then
            (local.set $to (call $close (local.get $at) (local.get $end)))
            (local.set $size (i32.sub (local.get $to) (local.get $at)))
            (if (i32.eq (local.get $deep) (i32.const 3))
              (then
                (if (i32.eqz (local.get $key))
                  (then
                    ;; A key: its length and its first letter are enough to tell "id" and "name".
                    (local.set $key (i32.add (i32.shl (local.get $size) (i32.const 8)) (i32.load8_u (local.get $at)))))
                  (else
                    (if (i32.eq (local.get $key) (i32.const 0x269))
                      (then
                        (if (i32.ne (local.get $size) (i32.const 16)) (then (unreachable)))
                        (local.set $id (local.get $at))))
                    (if (i32.eq (local.get $key) (i32.const 0x46e))
                      (then (local.set $name (local.get $at)) (local.set $long (local.get $size))))))))
            (local.set $at (i32.add (local.get $to) (i32.const 1)))
            (br $next)))
        (if (i32.and (i32.eq (local.get $c) (i32.const 44)) (i32.eq (local.get $deep) (i32.const 3)))
          (then (local.set $key (i32.const 0))))
        (if (i32.or (i32.eq (local.get $c) (i32.const 123)) (i32.eq (local.get $c) (i32.const 91)))
          (then
            (local.set $deep (i32.add (local.get $deep) (i32.const 1)))
            (if (i32.eq (local.get $deep) (i32.const 3))
              (then
                (local.set $key (i32.const 0)) (local.set $id (i32.const 0)) (local.set $name (i32.const 0))
                (local.set $long (i32.const 0)) (local.set $apps (i32.const 0))))
            (if (i32.eq (local.get $deep) (i32.const 5)) (then (local.set $apps (i32.const 1))))))
        (if (i32.or (i32.eq (local.get $c) (i32.const 125)) (i32.eq (local.get $c) (i32.const 93)))
          (then
            (if (i32.eq (local.get $deep) (i32.const 3))
              (then
                (global.set $tvs (i32.add (global.get $tvs) (i32.const 1)))
                (if (i32.and (i32.and (local.get $apps) (i32.ne (local.get $id) (i32.const 0)))
                             (i32.lt_u (global.get $rows) (i32.const 256)))
                  (then
                    (local.set $row (i32.add (i32.const 40960) (i32.mul (global.get $rows) (i32.const 12))))
                    (i32.store (local.get $row) (local.get $id))
                    (i32.store offset=4 (local.get $row) (local.get $name))
                    (i32.store offset=8 (local.get $row) (local.get $long))
                    (global.set $rows (i32.add (global.get $rows) (i32.const 1)))))))
            (local.set $deep (i32.sub (local.get $deep) (i32.const 1)))))
        (br $next))))

  ;; Whether what is at $a begins with the $size bytes at $b.
  (func $begins (param $a i32) (param $b i32) (param $size i32) (result i32)
    (loop $next
      (if (i32.eqz (local.get $size)) (then (return (i32.const 1))))
      (if (i32.ne (i32.load8_u (local.get $a)) (i32.load8_u (local.get $b))) (then (return (i32.const 0))))
      (local.set $a (i32.add (local.get $a) (i32.const 1)))
      (local.set $b (i32.add (local.get $b) (i32.const 1)))
      (local.set $size (i32.sub (local.get $size) (i32.const 1)))
      (br $next))
    (unreachable))

  ;; The answer to a request, at $to: its size. One that does not fit ends the program.
  (func $answer (param $to i32) (param $size i32) (param $room i32) (result i32)
    (if (i32.gt_u (local.get $size) (local.get $room)) (then (unreachable)))
    (drop (call $take (local.get $to) (local.get $room)))
    (local.get $size))

  ;; The name of a TV before what is said of it, where there are several.
  (func $named (param $name i32) (param $long i32)
    (if (i32.gt_u (global.get $rows) (i32.const 1))
      (then
        (call $text (local.get $name) (local.get $long) (i32.const 1))
        (call $text (i32.const 40000) (i32.const 2) (i32.const 0)))))
  (data (i32.const 40000) ": ")

  ;; Refreshes the TV of $row. Whether it answered.
  (func $refresh (param $row i32) (result i32)
    (local $name i32) (local $long i32) (local $size i32) (local $at i32)
    (local.set $name (i32.load offset=4 (local.get $row)))
    (local.set $long (i32.load offset=8 (local.get $row)))
    (loop $next
      (i32.store8 (i32.add (i32.const 32833) (local.get $at))
                  (i32.load8_u (i32.add (i32.load (local.get $row)) (local.get $at))))
      (local.set $at (i32.add (local.get $at) (i32.const 1)))
      (br_if $next (i32.lt_u (local.get $at) (i32.const 16))))
    (local.set $size (call $call (i32.const 32800) (i32.const 51) (i32.const 0) (i32.const 0)))
    (if (i32.lt_s (local.get $size) (i32.const 0))
      (then
        ;; Why not, as plain text.
        (local.set $size (call $answer (i32.const 196608) (i32.sub (i32.const 0) (local.get $size)) (i32.const 65536)))
        (if (i32.eqz (i32.and (i32.ge_u (local.get $size) (local.get $long))
                              (call $begins (i32.const 196608) (local.get $name) (local.get $long))))
          (then (call $named (local.get $name) (local.get $long))))
        (call $text (i32.const 196608) (local.get $size) (i32.const 0))
        (return (i32.const 0))))
    ;; {"message": "…"}: the second string.
    (local.set $size (i32.add (i32.const 196608) (call $answer (i32.const 196608) (local.get $size) (i32.const 65536))))
    (local.set $at (call $quote (i32.const 196608) (local.get $size)))
    (local.set $at (call $quote (i32.add (call $close (local.get $at) (local.get $size)) (i32.const 1)) (local.get $size)))
    (call $named (local.get $name) (local.get $long))
    (call $text (local.get $at) (i32.sub (call $close (local.get $at) (local.get $size)) (local.get $at)) (i32.const 1))
    (i32.const 1))

  ;; What is after the next quote.
  (func $quote (param $at i32) (param $end i32) (result i32)
    (loop $next
      (if (i32.ge_u (local.get $at) (local.get $end)) (then (unreachable)))
      (local.set $at (i32.add (local.get $at) (i32.const 1)))
      (br_if $next (i32.ne (i32.load8_u (i32.sub (local.get $at) (i32.const 1))) (i32.const 34))))
    (local.get $at))

  (func (export "run") (param $given i32) (result i32)
    (local $size i32) (local $n i32) (local $done i32) (local $at i32)
    (local.set $size (call $call (i32.const 32768) (i32.const 16) (i32.const 0) (i32.const 0)))
    ;; Refused: the user did not allow it. A program that stops here has BariStore say why.
    (if (i32.lt_s (local.get $size) (i32.const 0)) (then (unreachable)))
    (local.set $size (call $answer (i32.const 262144) (local.get $size) (i32.const 786432)))
    (call $read (i32.const 262144) (i32.add (i32.const 262144) (local.get $size)))
    (call $bytes (i32.const 32864) (i32.const 12))
    (if (i32.eqz (global.get $rows))
      (then
        (if (global.get $tvs)
          (then (call $text (i32.const 32944) (i32.const 19) (i32.const 0)))
          (else (call $text (i32.const 32880) (i32.const 46) (i32.const 0)))))
      (else
        (loop $next
          (if (local.get $n) (then (call $bytes (i32.const 40008) (i32.const 2))))
          (local.set $done (i32.or (local.get $done)
            (call $refresh (i32.add (i32.const 40960) (i32.mul (local.get $n) (i32.const 12))))))
          (local.set $n (i32.add (local.get $n) (i32.const 1)))
          (br_if $next (i32.lt_u (local.get $n) (global.get $rows))))
        ;; None answered: the task fails, with the reason BariStore gave.
        (if (i32.eqz (local.get $done)) (then (unreachable)))))
    (call $bytes (i32.const 40016) (i32.const 2))
    (local.set $size (i32.sub (global.get $out) (i32.const 65536)))
    (loop $move
      (i32.store8 (local.get $at) (i32.load8_u (i32.add (i32.const 65536) (local.get $at))))
      (local.set $at (i32.add (local.get $at) (i32.const 1)))
      (br_if $move (i32.lt_u (local.get $at) (local.get $size))))
    (local.get $size))
  (data (i32.const 40008) "\\n")
  (data (i32.const 40016) "\"}"))
