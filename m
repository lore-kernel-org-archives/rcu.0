Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796776933;
	b=TGa9J9vO3cF4nAG1nJu7sgEq5f8GSs1RhJCvdrOSHdgoQSy8IHsAyq6HCMgIbr5en5jS
	 NxFQPyVIizV+J9rQW8Xf5SW+M4RBDPpDxw1MBEzith2VQF6dOvLHfKrSYQz8BEYtn46VK
	 dQ+uLhEuufwaffGFVOIQezF6BEeb8Nz8vzAbmY8j2VaZtaJiJGUiqv8yWiXNDLqE+rjHW
	 qsABRgsL0wmz3bbDDSDxza664hu1FmILCaR2eI8sWbomYuE5duEOC27xwrB0vTfg7mQyt
	 aUdJKBTC+/uFdGKB4gC9+sz0hVaIxFOv74jepCtlY0fT0ugnu3NfaMVrdMZkhcw78Jg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796776933;
	h=Received:DKIM-Signature:Received:Date:From:To:Cc:Subject:Message-ID:
	 Reply-To:References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=8DnOsE8hFaMjsifAJ4tfOLUJVg072oIJ9vJw288tCpc=;
	b=vkbPnn8wLV3dyk/LUEgsFYBAwwQhaMKBEG3vsPp7cxoE/Bv6UQud05M/SUtyVHoR4sJ/
	 CzKqpMzCpud2FkLgV+Jqc3O+NcF+UP4T5kv7TD+SeMaYAIsQehV//9LVLA5HvA2Oc8IIo
	 KYXRP4KX8g3wD3BCuGO+mm+npnZ6T1Xr30hXI9yas4PwYadwKTP9beayxj4VUV10/7HVO
	 b3wXQtnckhqrp76Wi3Agb21WMeey9+7ONzdwXG5H+Gvnsrf67elyMTVqAow+W27tfjK6u
	 9fwp0KlplCjUNKFL8Mf84HSXjm5FJUeDuw9w1EInJmX0IdNPTOaJUAF8bof6wDR6V8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=J1t0hAS7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ABB5E606A31D;
	Wed,  9 Dec 2026 00:42:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=J1t0hAS7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 37E061F0092B;
	Wed,  9 Dec 2026 00:42:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796776933;
	bh=8DnOsE8hFaMjsifAJ4tfOLUJVg072oIJ9vJw288tCpc=;
	h=Date:From:To:Cc:Subject:Reply-To:References:In-Reply-To;
	b=J1t0hAS7McuZ8q+02U7kIGR9yg13Egu3rgxhtU7qv1zU0ZpW4mSS4v7nEZhlrWHM/
	 qCU/0os/75H214OoQedLiw5dtXJFlLw8+2OH3ukfx5QCeaW1ojc+gpAk2s6hz+EkMv
	 QfCkOtUuGJTNmK1Dd0xgFFbsVQDTQ8Ds+hMU0Xuv0XFdl+6Wq8yfs/pRqZSXwlcC4D
	 tLl26kkJIxocbKo9zZjFwV6bh6G1+eHry6lI/kyFLyU4+rM6mf0xPFGjyEoB/a7Bxw
	 4Sz0fDcIAxXjfRVOUfwN8xBOWkyOqEEZ2nvkUJc+gsKdbsEpUEDFlFvEMsucCl26Ty
	 2eMNOjky81QZw==
Received: by paulmck-ThinkPad-P17-Gen-1.home (Postfix, from userid 1000)
	id 0ED32CE0503; Tue,  8 Dec 2026 16:42:13 -0800 (PST)
Date: Tue, 8 Dec 2026 16:42:13 -0800
From: "Paul E. McKenney" <paulmck@kernel.org>
To: KunWu Chan <kunwu.chan@gmail.com>
Cc: rcu@vger.kernel.org, dwmw2@infradead.org, jiangshanlai@gmail.com,
	josh@joshtriplett.org, work@onurozkan.dev, rostedt@goodmis.org,
	mathieu.desnoyers@efficios.com, dave@stgolabs.net, jfern@kernel.org,
	frederic@kernel.org, neeraj.upadhyay@kernel.org, boqun@kernel.org,
	urezki@gmail.com, qiang.zhang@linux.dev, puranjay@kernel.org,
	shuah@kernel.org, linux-kernel@vger.kernel.org,
	linux-kselftest@vger.kernel.org
Subject: Re: [PATCH 05/17] rcutorture: Add selftests for console writer
 progress
Message-ID: <d6d1e1c3-25ad-48c1-92e4-f9f9b3b01dea@paulmck-laptop>
Reply-To: paulmck@kernel.org
References: <20261201161815.1637481-1-kunwu.chan@gmail.com>
 <20261201161815.1637481-6-kunwu.chan@gmail.com>
 <4bf8cc09-20a9-42af-a04d-b640b785a32d@paulmck-laptop>
 <CAN_Opa-P3Gv3z4OWpQ-8Duzx3oyZORoAsXYQLwWqLKfScaYauA@mail.gmail.com>
X-Mailing-List: rcu@vger.kernel.org
List-Id: <rcu.vger.kernel.org>
List-Post: <mailto:rcu@vger.kernel.org>
List-Help: <mailto:rcu+help@vger.kernel.org>
List-Subscribe: <mailto:rcu+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:rcu+unsubscribe@vger.kernel.org>
List-Owner: <mailto:rcu+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <CAN_Opa-P3Gv3z4OWpQ-8Duzx3oyZORoAsXYQLwWqLKfScaYauA@mail.gmail.com>

On Tue, Dec 08, 2026 at 10:28:31AM +0800, KunWu Chan wrote:
> On Tue, Dec 8, 2026 at 2:46 AM Paul E. McKenney <paulmck@kernel.org> wrote:
> >
> > On Wed, Dec 02, 2026 at 12:18:03AM +0800, Kunwu Chan wrote:
> > > Cover legacy writer-progress detection in parse-console.sh before
> > > changing how it compares or interprets counters.
> > >
> > > Require each parser invocation to exit successfully, then check the
> > > diagnostic generated for that case.  Clear any previous diagnostic so a
> > > reused result directory cannot supply a stale expected failure.
> > >
> > > Signed-off-by: Kunwu Chan <kunwu.chan@gmail.com>
> > > ---
> > >  .../bin/parse-console-progress-test.sh        | 72 +++++++++++++++++++
> > >  1 file changed, 72 insertions(+)
> > >  create mode 100755 tools/testing/selftests/rcutorture/bin/parse-console-progress-test.sh
> > >
> > > diff --git a/tools/testing/selftests/rcutorture/bin/parse-console-progress-test.sh b/tools/testing/selftests/rcutorture/bin/parse-console-progress-test.sh
> > > new file mode 100755
> > > index 000000000000..bc51b598291c
> > > --- /dev/null
> > > +++ b/tools/testing/selftests/rcutorture/bin/parse-console-progress-test.sh
> > > @@ -0,0 +1,72 @@
> > > +#!/bin/bash
> > > +# SPDX-License-Identifier: GPL-2.0-only
> > > +#
> > > +# Check writer progress through parse-console.sh and its diagnostic files.
> > > +# Usage: parse-console-progress-test.sh [parse-console.sh [result-directory]]
> > > +#
> > > +# Author: Kunwu Chan <kunwu.chan@gmail.com>
> > > +
> > > +set -u
> > > +
> > > +bindir="$(cd -- "$(dirname -- "$0")" && pwd)"
> > > +parser="${1:-$bindir/parse-console.sh}"
> > > +if test "$#" -gt 1
> > > +then
> > > +     t="$2"
> > > +     mkdir -p "$t"
> > > +else
> > > +     t="$(mktemp -d "${TMPDIR-/tmp}/parse-console-progress-test.XXXXXX")" || exit 1
> > > +     trap 'rm -rf "$t"' EXIT
> > > +fi
> > > +mkdir -p "$t/tmp"
> > > +t="$(cd -- "$t" && pwd)"
> > > +nchecks=0
> > > +nfailed=0
> > > +
> > > +stats () {
> > > +     printf '[   %s] srcud-torture: rtc: ffff888012345678 ver: %s tfle: 0 %s\n' \
> > > +             "${3:-5.000000}" "$1" "$2"
> >
> > The point of this is to generate fake console.log data to test the
> > torture-tests' console-progress checks?
> 
> Yes. Each call to stats() generates one writer-stat line for a synthetic
> console.log. For example, legacy-stall gives parse-console.sh two samples
> with "ver: 106" followed by the SUCCESS line, then checks for "GP HANG"
> in console.log.diags.

Whew!  ;-)

							Thanx, Paul

> Thanks,
> Kunwu
> 
> >                                                         Thanx, Paul
> >
> > > +}
> > > +
> > > +check () {
> > > +     local name="$1" expected="$2" pattern="${3:-.}" actual status
> > > +     local dir="$t/$name"
> > > +
> > > +     mkdir -p "$dir"
> > > +     cat > "$dir/console.log"
> > > +     printf 'srcud-torture: End of test: SUCCESS\n' >> "$dir/console.log"
> > > +     rm -f -- "$dir/console.log.diags" || exit 1
> > > +     # The parser reports these console failures through its diagnostics.
> > > +     TORTURE_SUITE=rcu LC_ALL=C TMPDIR="$t/tmp" PATH="$bindir:$PATH" \
> > > +             bash "$parser" "$dir/console.log" "$name" > "$dir/output" 2>&1
> > > +     status=$?
> > > +     printf '%s\n' "$status" > "$dir/exit-status"
> > > +     actual=pass
> > > +     if test -s "$dir/console.log.diags"
> > > +     then
> > > +             actual=fail
> > > +     fi
> > > +     nchecks=$((nchecks + 1))
> > > +     if test "$status" -eq 0 && test "$actual" = "$expected" &&
> > > +        { test "$expected" = pass || grep -Eq "$pattern" "$dir/console.log.diags"; }
> > > +     then
> > > +             echo "ok $nchecks - $name"
> > > +     else
> > > +             echo "not ok $nchecks - $name (parser exit $status, $actual, expected $expected)"
> > > +             cat "$dir/output"
> > > +             if test -f "$dir/console.log.diags"
> > > +             then
> > > +                     cat "$dir/console.log.diags"
> > > +             fi
> > > +             nfailed=$((nfailed + 1))
> > > +     fi
> > > +}
> > > +
> > > +check legacy-progress pass < <(stats 106 ''; stats 107 '')
> > > +check legacy-stall fail 'GP HANG' < <(stats 106 ''; stats 106 '')
> > > +check legacy-regression fail 'BAD SEQ' < <(stats 107 ''; stats 106 '')
> > > +check legacy-nonnumeric fail 'BAD SEQ' < <(stats 106 ''; stats broken '')
> > > +check legacy-initial-zero fail 'BAD SEQ|GP HANG' < <(stats 0 ''; stats 1 '')
> > > +
> > > +echo "1..$nchecks"
> > > +test "$nfailed" -eq 0
> > > --
> > > 2.43.0
> > >
