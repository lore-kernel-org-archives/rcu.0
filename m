Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796777067;
	b=olxkj4mKDaqJbvc95KCgBtL2WfX0b232L1+WibzJgNVL2wt/PtIjw9+OnVAE1Yif0EHz
	 2oGnn9C5fIL89u8B/8TNUW2qtvybMWsOvkY2bOEA/HpNxAnzH8a91kV/KVzAQ+T02mM7L
	 jfd3n6jM3596hi4S57YHIbEKjZiR2Tuavkie5lHXf4ocEViemW8RQmM/xf16dzeuSXc6a
	 8yOK3+mM7UKlDdnh5KOKG0zo30oCsm7uMVtkN909l/LPJrxCFRcXpWvjPm8rN3VewmAIw
	 F2+uXP4LExuRRIQhY0R7NIXbsNeN8e1I6MLbeJDH6jm0dVackvgyuvGvth7gJ+F3Xvg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796777067;
	h=Received:DKIM-Signature:Received:Date:From:To:Cc:Subject:Message-ID:
	 Reply-To:References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=Z8SLgJ2SmF3hDCiumri5xXmycqPBY2yDbW6Ri4Aszlo=;
	b=N2Eau+pY2UqDUI3bQENJMnQVFg7mA48ZXPz+OQTLbyR3c/DjpbG8pyp95VgYPW9FomRJ
	 cBdLgJD04IeQU+5Y4gMy+gd2LgeMWROqXhQgJu8ixekG3oU07cW7GM+jNG6shKMi+1aXs
	 GKmwFsp1Ts/3Q1Z5//mS8W+ke12r84Z3CxZx8Uxiprl+SwvhYo+gHctA5rVbNPrZQy1fZ
	 OGNvsLS68PJ2wTkesXnR+Pb8QHWR6oQi49Jon2nqJl+ybYDYPVrwXnumx40qr+Vx0NY7f
	 rL2EdluZTDaJcDnHZdYoO2H3VtwQfocXAZlyFmft6ENYk8FHnsyUvE0VMCvqo9dE77g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dCfGH9FO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA788606A31D;
	Wed,  9 Dec 2026 00:44:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dCfGH9FO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 55A7A1F00936;
	Wed,  9 Dec 2026 00:44:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796777067;
	bh=Z8SLgJ2SmF3hDCiumri5xXmycqPBY2yDbW6Ri4Aszlo=;
	h=Date:From:To:Cc:Subject:Reply-To:References:In-Reply-To;
	b=dCfGH9FOKN27MqKUojxNGJY3oSEbFqeRY1XiiFN7GN+v1s/gWtzW2f7gSmX383/43
	 dL7YQrWMhflS9BNCMqKBGitskDv93cUrsWuJx4bji8sjgAz2i1YfUFxuF2QBU2n17N
	 hN+H6AM2wKoYmoUCc25vtF/BX656rZCqz8xPJCXn2m81GWJa/HBSURF0VId/w5sVbA
	 3rfhNEfOmEk8W7Fai22njlI4Z0W2PHcz/5Ue3F4pNn0TRGCL9qYyL04bXw2C/E18j8
	 FVhC2naO+GGMSbdkYbMtburzclNrppg+5Ayxok0THVjw+Hf+WYqXOYe03sg35r+Z9v
	 /gknOpy27HwMA==
Received: by paulmck-ThinkPad-P17-Gen-1.home (Postfix, from userid 1000)
	id 28AABCE0503; Tue,  8 Dec 2026 16:44:27 -0800 (PST)
Date: Tue, 8 Dec 2026 16:44:27 -0800
From: "Paul E. McKenney" <paulmck@kernel.org>
To: KunWu Chan <kunwu.chan@gmail.com>
Cc: rcu@vger.kernel.org, dwmw2@infradead.org, jiangshanlai@gmail.com,
	josh@joshtriplett.org, work@onurozkan.dev, rostedt@goodmis.org,
	mathieu.desnoyers@efficios.com, dave@stgolabs.net, jfern@kernel.org,
	frederic@kernel.org, neeraj.upadhyay@kernel.org, boqun@kernel.org,
	urezki@gmail.com, qiang.zhang@linux.dev, puranjay@kernel.org,
	shuah@kernel.org, linux-kernel@vger.kernel.org,
	linux-kselftest@vger.kernel.org
Subject: Re: [PATCH 12/17] rcutorture: Check NMI coverage
Message-ID: <eb59d006-05ec-4d4a-8623-dd438b6b94c2@paulmck-laptop>
Reply-To: paulmck@kernel.org
References: <20261201161815.1637481-1-kunwu.chan@gmail.com>
 <20261201161815.1637481-13-kunwu.chan@gmail.com>
 <186505af-83ed-4a4d-9c6f-27bc8257181f@paulmck-laptop>
 <CAN_Opa-hQHR1HBVG1_2AB2a_BYaOJpfo=_EhKSFn=Nwz955org@mail.gmail.com>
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
In-Reply-To: <CAN_Opa-hQHR1HBVG1_2AB2a_BYaOJpfo=_EhKSFn=Nwz955org@mail.gmail.com>

On Tue, Dec 08, 2026 at 03:56:59PM +0800, KunWu Chan wrote:
> On Tue, Dec 8, 2026 at 3:20 AM Paul E. McKenney <paulmck@kernel.org> wrote:
> >
> > On Wed, Dec 02, 2026 at 12:18:10AM +0800, Kunwu Chan wrote:
> > > Periodic statistics use printk continuations and can split across
> > > console lines. Emit a single NMI coverage summary after the perf
> > > events and statistics thread stop and the callback barrier completes.
> > >
> > > Require one valid summary followed by SUCCESS from the same flavor.
> > > Return 0 if the requested coverage is present or 4 if it is absent.
> > > Return 1 if the record is invalid or missing, or the run failed.
> > >
> > > Signed-off-by: Kunwu Chan <kunwu.chan@gmail.com>
> > > ---
> > >  kernel/rcu/rcutorture.c                       | 22 ++++++
> > >  .../rcutorture/bin/kvm-recheck-nmi.sh         | 72 +++++++++++++++++++
> > >  2 files changed, 94 insertions(+)
> > >  create mode 100755 tools/testing/selftests/rcutorture/bin/kvm-recheck-nmi.sh
> > >
> > > diff --git a/kernel/rcu/rcutorture.c b/kernel/rcu/rcutorture.c
> > > index 8905abe8725e..60c2f4cdccc6 100644
> > > --- a/kernel/rcu/rcutorture.c
> > > +++ b/kernel/rcu/rcutorture.c
> > > @@ -3468,6 +3468,27 @@ rcu_torture_stats_print(void)
> > >       writer_gp_snap = writer_gp;
> > >  }
> > >
> > > +/* Print one complete record after the NMI sources stop and callbacks drain. */
> > > +static void rcu_torture_nmi_coverage_print(void)
> > > +{
> > > +     unsigned long count, samples = 0;
> > > +     unsigned int too_old = 0;
> > > +     int i;
> > > +
> > > +     for (i = 0; i < ARRAY_SIZE(rcu_torture_nmi_pipe); i++) {
> > > +             count = atomic_long_read(&rcu_torture_nmi_pipe[i]);
> > > +             samples += count;
> > > +             if (i > 1 && count)
> > > +                     too_old = 1;
> > > +     }
> > > +     pr_alert("%s%s NMI coverage: reads=%lu samples=%lu too-old=%u calls=%lu callbacks=%lu\n",
> > > +              torture_type, TORTURE_FLAG,
> > > +              (unsigned long)atomic_long_read(&n_rcu_torture_nmi_read),
> > > +              samples, too_old,
> > > +              (unsigned long)atomic_long_read(&n_rcu_torture_nmi_call),
> > > +              (unsigned long)atomic_long_read(&n_rcu_torture_nmi_cb));
> > > +}
> > > +
> > >  /*
> > >   * Periodically prints torture statistics, if periodic statistics printing
> > >   * was specified via the stat_interval module parameter.
> > > @@ -4730,6 +4751,7 @@ rcu_torture_cleanup(void)
> > >       rcu_torture_mem_dump_obj();
> > >
> > >       rcu_torture_stats_print();  /* -After- the stats thread is stopped! */
> > > +     rcu_torture_nmi_coverage_print();
> > >
> > >       if (err_segs_recorded) {
> > >               pr_alert("Failure/close-call rcutorture reader segments:\n");
> > > diff --git a/tools/testing/selftests/rcutorture/bin/kvm-recheck-nmi.sh b/tools/testing/selftests/rcutorture/bin/kvm-recheck-nmi.sh
> > > new file mode 100755
> > > index 000000000000..8a0e2fbc0660
> > > --- /dev/null
> > > +++ b/tools/testing/selftests/rcutorture/bin/kvm-recheck-nmi.sh
> > > @@ -0,0 +1,72 @@
> > > +#!/bin/bash
> > > +# SPDX-License-Identifier: GPL-2.0-only
> > > +#
> > > +# Usage: kvm-recheck-nmi.sh resdir [readers|calls|both]
> > > +# Exit codes are 0 for coverage, 1 for failure, and 4 for untested.
> >
> > Could you please expand on this?
> >
> > As I understand it, the idea is to run this after a kvm.sh run in order
> > to check for proper testing of NMIs.  Although the "resdir" above could
> > be interpreted as implying this, it would be good to let the reader know
> > the intent.
> 
> That's right. The guest can report SUCCESS even if the run didn't
> exercise the requested NMI path.
> 
> rcutorture.c could check the same counters. I kept the coverage check
> on the host so the tester can choose readers, calls, or both after the
> run and check the same log without changing the normal torture result.
> 
> The checker doesn't need a separate probe for guest NMI support. For
> example, suppose an NMI reader sampled a protected object but no
> callbacks were submitted from NMI. An otherwise clean run passes in
> readers mode and skips in both mode. The reader sample shows that an
> NMI occurred, and the missing callback submission explains the SKIP.
> 
> I'll expand the script header in v2:
> 
> # Check NMI coverage after a kvm.sh run.
> # Usage: kvm-recheck-nmi.sh resdir [readers|calls|both]
> #
> # Pass the scenario result directory containing console.log. rcutorture
> # prints the final counts after the NMI sources stop and pending callbacks
> # drain. The log must contain exactly one final NMI coverage summary
> # followed by SUCCESS from the same torture flavor.
> #
> # readers requires at least one protected object sampled from NMI.
> # calls requires at least one callback submitted from NMI and a matching
> # number of completions. both (the default) requires both.
> #
> # Exit 0 if a successful run has the requested coverage. Exit 4 (SKIP)
> # if the run succeeded with a valid summary but lacked that coverage.
> # SKIP alone does not tell us whether the guest supports NMIs. Exit 1
> # if the run failed, a required record is missing or invalid, or a
> # counter check failed.

Much better, thank you!

							Thanx, Paul

> Thanks,
> Kunwu
> 
> >
> > Also, a natural question that someone reading this might ask is "wouldn't
> > this be smaller and simpler if incorporated directly into rcutorture.c?"
> > Presumably, the difficulty is making rcutorture.c work out whether the
> > system that it is running on supports NMIs.  But either way, *something*
> > needs to make this supports-NMIs determination.  How should the person
> > reading this comment header make this determination?
> >
> > Or am I missing the purpose of this script?
> >
> >                                                         Thanx, Paul
> >
> > > +# Author: Kunwu Chan <kunwu.chan@gmail.com>
> > > +
> > > +resdir="${1-}"
> > > +mode="${2-both}"
> > > +case "$mode" in
> > > +readers|calls|both) ;;
> > > +*) echo "Usage: $0 resdir [readers|calls|both]" >&2; exit 1 ;;
> > > +esac
> > > +if test -z "$resdir" || test ! -f "$resdir/console.log" ||
> > > +   test ! -r "$resdir/console.log"
> > > +then
> > > +     echo "FAIL: unreadable console.log in $resdir" >&2
> > > +     exit 1
> > > +fi
> > > +
> > > +LC_ALL=C awk -v mode="$mode" '
> > > +function fail(message) { print "FAIL: " message; exit 1 }
> > > +function skip(message) { print "SKIP: " message; exit 4 }
> > > +{
> > > +     sub(/\r$/, "")
> > > +     sub(/^\[[[:space:]]*[0-9]+\.[0-9]+\][[:space:]]*/, "")
> > > +     sub(/^\[[[:space:]]*[CT][0-9]+\][[:space:]]*/, "")
> > > +}
> > > +/printk messages dropped/ { dropped = 1 }
> > > +/^[^[:space:]]+-torture:[[:space:]]+NMI coverage:([[:space:]]|$)/ {
> > > +     if (++summaries != 1 || results || NF != 8 ||
> > > +         $4 !~ /^reads=(0|[1-9][0-9]*)$/ ||
> > > +         $5 !~ /^samples=(0|[1-9][0-9]*)$/ ||
> > > +         $6 !~ /^too-old=[01]$/ ||
> > > +         $7 !~ /^calls=(0|[1-9][0-9]*)$/ ||
> > > +         $8 !~ /^callbacks=(0|[1-9][0-9]*)$/) {
> > > +             malformed = 1
> > > +             next
> > > +     }
> > > +     flavor = $1
> > > +     reads = substr($4, 7)
> > > +     samples = substr($5, 9)
> > > +     too_old = ($6 == "too-old=1")
> > > +     calls = substr($7, 7)
> > > +     callbacks = substr($8, 11)
> > > +}
> > > +/^[^[:space:]]+-torture:(---)?[[:space:]]+End of test:/ {
> > > +     result_flavor = $1
> > > +     sub(/---$/, "", result_flavor)
> > > +     if (++results != 1 || result_flavor != flavor || $5 !~ /^SUCCESS:?$/)
> > > +             bad_result = 1
> > > +}
> > > +END {
> > > +     if (dropped) fail("console reports dropped printk messages")
> > > +     if (!summaries) fail("missing final NMI coverage summary")
> > > +     if (malformed) fail("invalid, duplicate or misplaced NMI coverage summary")
> > > +     if (bad_result || !results) fail("missing matching successful test completion")
> > > +     if (too_old) fail("NMI reader observed a too-old object")
> > > +     # Compare decimal strings exactly, including counts beyond awk precision.
> > > +     if (length(samples) > length(reads) ||
> > > +         (length(samples) == length(reads) && "n" samples > "n" reads))
> > > +             fail("NMI object samples exceed reader count")
> > > +     if (mode != "readers" && "n" calls != "n" callbacks)
> > > +             fail("NMI callback count differs after cleanup")
> > > +     if (mode != "calls" && samples == "0")
> > > +             skip("no protected object sampled from NMI")
> > > +     if (mode != "readers" && calls == "0")
> > > +             skip("no callback submitted from NMI")
> > > +     printf "PASS: NMI reads=%s object-samples=%s calls=%s callbacks=%s\n", \
> > > +             reads, samples, calls, callbacks
> > > +}' < "$resdir/console.log"
> > > --
> > > 2.43.0
> > >
> 
